/*
 * Streaming Blu-ray PGS (.sup) parser, indexer, and compositor worker for CloudDrive web player.
 * Supports chunked/OPFS streaming for 100+ MB files without main-thread buffering,
 * full Blu-ray PGS effects (epoch persistence, palette-only updates, PCS object cropping,
 * multi-fragment ODS, RLE EOL, BT.709 limited-range palette, Porter-Duff source-over
 * compositing, and state-only seek replay).
 */
(function (root) {
  'use strict';

  const HEADER_LEN = 13;
  const SEG_PDS = 0x14;
  const SEG_ODS = 0x15;
  const SEG_PCS = 0x16;
  const SEG_WDS = 0x17;
  const SEG_END = 0x80;

  const MAX_OBJECTS = 128;
  const MAX_PALETTES = 16;
  const MAX_OBJECT_BYTES = 4 * 1024 * 1024;
  const STREAM_BLOB_CHUNK_SIZE = 4 * 1024 * 1024;

  function isValidSegmentType(type) {
    return type === SEG_PDS || type === SEG_ODS || type === SEG_PCS || type === SEG_WDS || type === SEG_END;
  }

  function readU16(buf, pos) {
    return ((buf[pos] & 0xff) << 8) | (buf[pos + 1] & 0xff);
  }

  function readU32Unsigned(buf, pos) {
    return (
      (((buf[pos] & 0xff) << 24) >>> 0) +
      (((buf[pos + 1] & 0xff) << 16) |
        ((buf[pos + 2] & 0xff) << 8) |
        (buf[pos + 3] & 0xff))
    );
  }

  /**
   * Incremental .sup stream indexer producing compact TypedArrays (~24 B/display set).
   */
  class SupStreamIndexer {
    constructor() {
      this._tail = new Uint8Array(256 * 1024);
      this._tailLen = 0;
      this._baseOffset = 0;

      this._currentSetStart = -1;
      this._currentSetPts = 0;
      this._currentSetEpochStart = false;
      this._hasSeenPcs = false;

      this._cap = 256;
      this._count = 0;
      this._pts = new Float64Array(this._cap);
      this._offsets = new Float64Array(this._cap);
      this._lengths = new Uint32Array(this._cap);
      this._isEpoch = new Uint8Array(this._cap);
    }

    _growCapacity() {
      const nextCap = this._cap * 2;
      const nPts = new Float64Array(nextCap);
      const nOff = new Float64Array(nextCap);
      const nLen = new Uint32Array(nextCap);
      const nEpoch = new Uint8Array(nextCap);
      nPts.set(this._pts);
      nOff.set(this._offsets);
      nLen.set(this._lengths);
      nEpoch.set(this._isEpoch);
      this._pts = nPts;
      this._offsets = nOff;
      this._lengths = nLen;
      this._isEpoch = nEpoch;
      this._cap = nextCap;
    }

    _flushSet(endOffset) {
      if (!this._hasSeenPcs || this._currentSetStart < 0 || endOffset <= this._currentSetStart) {
        return;
      }
      const len = endOffset - this._currentSetStart;
      if (len <= 0 || len > 0xffffffff) return;
      if (this._count >= this._cap) this._growCapacity();
      const idx = this._count++;
      this._pts[idx] = this._currentSetPts;
      this._offsets[idx] = this._currentSetStart;
      this._lengths[idx] = len >>> 0;
      this._isEpoch[idx] = this._currentSetEpochStart ? 1 : 0;
    }

    _ensureTailSpace(needed) {
      if (this._tail.length >= needed) return;
      let next = this._tail.length * 2;
      while (next < needed) next *= 2;
      const bigger = new Uint8Array(next);
      if (this._tailLen > 0) bigger.set(this._tail.subarray(0, this._tailLen));
      this._tail = bigger;
    }

    pushChunk(chunk) {
      if (!chunk || chunk.length === 0) return;
      const needed = this._tailLen + chunk.length;
      this._ensureTailSpace(needed);
      this._tail.set(chunk, this._tailLen);
      this._tailLen = needed;

      const buf = this._tail;
      const len = this._tailLen;
      let pos = 0;

      while (pos + HEADER_LEN <= len) {
        if (buf[pos] !== 0x50 || buf[pos + 1] !== 0x47) {
          pos++;
          continue;
        }
        const segType = buf[pos + 10];
        if (!isValidSegmentType(segType)) {
          pos++;
          continue;
        }
        const segSize = readU16(buf, pos + 11);
        const totalLen = HEADER_LEN + segSize;
        if (pos + totalLen > len) break;

        const pts90k = readU32Unsigned(buf, pos + 2);
        const segPts = pts90k / 90000.0;
        const segFileOffset = this._baseOffset + pos;

        if (segType !== SEG_END && this._currentSetStart < 0) {
          this._currentSetStart = segFileOffset;
          this._currentSetEpochStart = false;
        }

        if (segType === SEG_PCS) {
          if (this._hasSeenPcs && this._currentSetStart >= 0 && segFileOffset > this._currentSetStart) {
            this._flushSet(segFileOffset);
            this._currentSetStart = segFileOffset;
            this._currentSetEpochStart = false;
          }
          this._hasSeenPcs = true;
          this._currentSetPts = segPts;
          if (segSize >= 8 && buf[pos + HEADER_LEN + 7] === 0x80) {
            this._currentSetEpochStart = true;
          }
        } else if (segType === SEG_END) {
          this._flushSet(segFileOffset + totalLen);
          this._currentSetStart = -1;
          this._hasSeenPcs = false;
          this._currentSetEpochStart = false;
        } else if (!this._hasSeenPcs && this._currentSetStart >= 0 &&
          (segFileOffset + totalLen) - this._currentSetStart > 16 * 1024 * 1024) {
          this._currentSetStart = -1;
          this._currentSetEpochStart = false;
        }

        pos += totalLen;
      }

      if (pos > 0) {
        const rem = len - pos;
        if (rem > 0) buf.copyWithin(0, pos, len);
        this._tailLen = rem;
        this._baseOffset += pos;
      }
    }

    finish() {
      this._flushSet(this._baseOffset + this._tailLen);
      this._currentSetStart = -1;
      this._hasSeenPcs = false;
      this._currentSetEpochStart = false;

      const n = this._count;
      let pts = this._pts.subarray(0, n);
      let offsets = this._offsets.subarray(0, n);
      let lengths = this._lengths.subarray(0, n);
      const isEpoch = this._isEpoch.subarray(0, n);

      let monotonic = true;
      for (let i = 1; i < n; i++) {
        if (pts[i] < pts[i - 1]) {
          monotonic = false;
          break;
        }
      }

      let epochStarts;
      if (monotonic) {
        pts = pts.slice();
        offsets = offsets.slice();
        lengths = lengths.slice();
        epochStarts = new Int32Array(n);
        let lastEpoch = 0;
        for (let i = 0; i < n; i++) {
          if (isEpoch[i]) lastEpoch = i;
          epochStarts[i] = lastEpoch;
        }
      } else {
        const order = new Int32Array(n);
        for (let i = 0; i < n; i++) order[i] = i;
        order.sort((a, b) => pts[a] - pts[b]);
        const sPts = new Float64Array(n);
        const sOff = new Float64Array(n);
        const sLen = new Uint32Array(n);
        epochStarts = new Int32Array(n);
        let lastEpoch = 0;
        for (let i = 0; i < n; i++) {
          const k = order[i];
          sPts[i] = pts[k];
          sOff[i] = offsets[k];
          sLen[i] = lengths[k];
          if (isEpoch[k]) lastEpoch = i;
          epochStarts[i] = lastEpoch;
        }
        pts = sPts;
        offsets = sOff;
        lengths = sLen;
      }

      this._tail = new Uint8Array(0);
      return { count: n, pts, offsets, lengths, epochStarts };
    }
  }

  function indexAtOrBefore(pts, count, timeSec) {
    if (!count || timeSec < pts[0]) return -1;
    let lo = 0;
    let hi = count;
    while (lo < hi) {
      const mid = (lo + hi) >>> 1;
      if (pts[mid] <= timeSec) lo = mid + 1;
      else hi = mid;
    }
    return Math.max(0, lo - 1);
  }

  function ycbcrToRgbaBt709Limited(y, cr, cb, alpha) {
    const yShift = y - 16.0;
    const cbShift = cb - 128.0;
    const crShift = cr - 128.0;
    const r = Math.max(0, Math.min(255, Math.round(1.1644 * yShift + 1.7927 * crShift)));
    const g = Math.max(0, Math.min(255, Math.round(1.1644 * yShift - 0.2132 * cbShift - 0.5329 * crShift)));
    const b = Math.max(0, Math.min(255, Math.round(1.1644 * yShift + 2.1124 * cbShift)));
    return [r, g, b, alpha & 0xff];
  }

  function tintPaletteForSecondary(palette) {
    const out = new Uint8ClampedArray(palette);
    for (let i = 0; i < out.length; i += 4) {
      const a = out[i + 3];
      if (a === 0) continue;
      const r = out[i];
      const g = out[i + 1];
      const b = out[i + 2];
      const chroma = Math.max(r, g, b) - Math.min(r, g, b);
      if (chroma <= 24) {
        out[i + 2] = 0;
      } else if (chroma < 56) {
        out[i + 2] = Math.round(b * (chroma - 24) / 32);
      }
    }
    return out;
  }

  function resamplePremultipliedRgba(src, srcStrideW, srcX, srcY, srcW, srcH, dst, dstStrideW, dstX, dstY, dstW, dstH) {
    if (srcW <= 0 || srcH <= 0 || dstW <= 0 || dstH <= 0) return;
    const scaleX = srcW / dstW;
    const scaleY = srcH / dstH;
    for (let y = 0; y < dstH; y++) {
      const syf = Math.max(0, Math.min(srcH - 1, (y + 0.5) * scaleY - 0.5));
      const y0 = Math.floor(syf);
      const y1 = Math.min(srcH - 1, y0 + 1);
      const fy = syf - y0;
      const wY0 = 1 - fy;
      const wY1 = fy;
      const row0 = (srcY + y0) * srcStrideW;
      const row1 = (srcY + y1) * srcStrideW;
      const dRow = (dstY + y) * dstStrideW;
      for (let x = 0; x < dstW; x++) {
        const sxf = Math.max(0, Math.min(srcW - 1, (x + 0.5) * scaleX - 0.5));
        const x0 = Math.floor(sxf);
        const x1 = Math.min(srcW - 1, x0 + 1);
        const fx = sxf - x0;
        const w00 = (1 - fx) * wY0;
        const w10 = fx * wY0;
        const w01 = (1 - fx) * wY1;
        const w11 = fx * wY1;

        const i00 = (row0 + srcX + x0) * 4;
        const i10 = (row0 + srcX + x1) * 4;
        const i01 = (row1 + srcX + x0) * 4;
        const i11 = (row1 + srcX + x1) * 4;

        const a00 = src[i00 + 3], a10 = src[i10 + 3], a01 = src[i01 + 3], a11 = src[i11 + 3];
        const a = a00 * w00 + a10 * w10 + a01 * w01 + a11 * w11;
        const di = (dRow + dstX + x) * 4;
        if (a <= 0.5) {
          dst[di] = dst[di + 1] = dst[di + 2] = dst[di + 3] = 0;
          continue;
        }
        const pr = src[i00] * a00 * w00 + src[i10] * a10 * w10 + src[i01] * a01 * w01 + src[i11] * a11 * w11;
        const pg = src[i00 + 1] * a00 * w00 + src[i10 + 1] * a10 * w10 + src[i01 + 1] * a01 * w01 + src[i11 + 1] * a11 * w11;
        const pb = src[i00 + 2] * a00 * w00 + src[i10 + 2] * a10 * w10 + src[i01 + 2] * a01 * w01 + src[i11 + 2] * a11 * w11;
        const invA = 1.0 / a;
        dst[di] = Math.min(255, Math.round(pr * invA));
        dst[di + 1] = Math.min(255, Math.round(pg * invA));
        dst[di + 2] = Math.min(255, Math.round(pb * invA));
        dst[di + 3] = Math.min(255, Math.round(a));
      }
    }
  }

  function touchLru(map, key, val, limit) {
    if (map.has(key)) {
      map.delete(key);
    } else {
      while (map.size >= limit) {
        const oldestKey = map.keys().next().value;
        map.delete(oldestKey);
      }
    }
    map.set(key, val);
  }

  function getLru(map, key) {
    const val = map.get(key);
    if (val !== undefined) {
      map.delete(key);
      map.set(key, val);
    }
    return val;
  }

  /**
   * Stateful Blu-ray PGS decoder and Porter-Duff compositor.
   */
  class PgsDecoder {
    constructor() {
      this.secondary = null;
      this._secScratch = null;
      this.reset();
    }

    setSecondary(cfg) {
      if (!cfg) {
        this.secondary = null;
        return;
      }
      this.secondary = {
        placement: cfg.placement === 'bottom' ? 'bottom' : 'top',
        lift: Number(cfg.lift) || 0,
        scale: Math.max(0.5, Math.min(1.2, Number(cfg.scale) || 0.9)),
      };
    }

    _getSecScratchBuffer(byteLength) {
      if (!this._secScratch || this._secScratch.length < byteLength) {
        this._secScratch = new Uint8ClampedArray(byteLength);
      }
      const view = this._secScratch.subarray(0, byteLength);
      view.fill(0);
      return view;
    }

    reset() {
      this.inDisplaySet = false;
      this.pendingPrePcsObjects = new Set();
      this.pendingPrePcsPalettes = new Set();
      this.palettes = new Map();
      this.objects = new Map();
      this.compositionWidth = 1920;
      this.compositionHeight = 1080;
      this.paletteID = 0;
      this.compositionObjects = [];
      this.lastCompositionWidth = 1920;
      this.lastCompositionHeight = 1080;
      this.lastCompositionObjects = [];
      this._canvasBuffer = null;
      this._rleDecodeBuffer = null;
    }

    _getCanvasBuffer(byteLength) {
      if (!this._canvasBuffer || this._canvasBuffer.length < byteLength) {
        this._canvasBuffer = new Uint8ClampedArray(byteLength);
      }
      const view = this._canvasBuffer.subarray(0, byteLength);
      view.fill(0);
      return view;
    }

    _getRleBuffer(byteLength) {
      if (!this._rleDecodeBuffer || this._rleDecodeBuffer.length < byteLength) {
        this._rleDecodeBuffer = new Uint8ClampedArray(byteLength);
      }
      const view = this._rleDecodeBuffer.subarray(0, byteLength);
      view.fill(0);
      return view;
    }

    _parsePDS(data, off, size) {
      if (size < 2) return;
      const pid = data[off] & 0xff;
      let palette = getLru(this.palettes, pid);
      if (!palette) {
        palette = new Uint8Array(256 * 4);
      }
      touchLru(this.palettes, pid, palette, MAX_PALETTES);
      if (!this.inDisplaySet) {
        this.pendingPrePcsPalettes.add(pid);
      }

      let p = off + 2;
      const end = off + size;
      while (p + 5 <= end) {
        const index = data[p] & 0xff;
        const y = data[p + 1] & 0xff;
        const cr = data[p + 2] & 0xff;
        const cb = data[p + 3] & 0xff;
        const alpha = data[p + 4] & 0xff;
        p += 5;

        const [r, g, b, a] = ycbcrToRgbaBt709Limited(y, cr, cb, alpha);
        const o = index * 4;
        palette[o] = r;
        palette[o + 1] = g;
        palette[o + 2] = b;
        palette[o + 3] = a;
      }
    }

    _parseODS(data, off, size) {
      if (size < 4) return;
      const objectID = readU16(data, off);
      const seq = data[off + 3] & 0xff;

      if ((seq & 0x80) !== 0) {
        if (size < 11) return;
        const width = readU16(data, off + 7);
        const height = readU16(data, off + 9);
        if (width <= 0 || height <= 0 || width > 4096 || height > 2160) return;

        const rleLen = Math.min(size - 11, MAX_OBJECT_BYTES);
        const firstChunk = rleLen > 0 ? data.slice(off + 11, off + 11 + rleLen) : new Uint8Array(0);
        const obj = {
          width,
          height,
          chunks: [firstChunk],
          bytesTotal: firstChunk.length,
          flat: null,
        };
        touchLru(this.objects, objectID, obj, MAX_OBJECTS);
        if (!this.inDisplaySet) {
          this.pendingPrePcsObjects.add(objectID);
        }
      } else {
        const obj = getLru(this.objects, objectID);
        if (!obj) return;
        const appendLen = size - 4;
        if (appendLen <= 0 || obj.bytesTotal + appendLen > MAX_OBJECT_BYTES) return;
        obj.chunks.push(data.slice(off + 4, off + size));
        obj.bytesTotal += appendLen;
        obj.flat = null;
      }
    }

    _parsePCS(data, off, size) {
      if (size < 11) return;
      this.compositionWidth = readU16(data, off);
      this.compositionHeight = readU16(data, off + 2);
      const compState = data[off + 7] & 0xff;
      const paletteUpdate = data[off + 8] & 0xff;
      this.paletteID = data[off + 9] & 0xff;
      const numObjects = data[off + 10] & 0xff;

      if (compState === 0x80) {
        if (this.pendingPrePcsObjects.size === 0) {
          this.objects.clear();
        } else {
          for (const id of Array.from(this.objects.keys())) {
            if (!this.pendingPrePcsObjects.has(id)) this.objects.delete(id);
          }
        }
        if (this.pendingPrePcsPalettes.size === 0) {
          this.palettes.clear();
        } else {
          for (const id of Array.from(this.palettes.keys())) {
            if (!this.pendingPrePcsPalettes.has(id)) this.palettes.delete(id);
          }
        }
        this.lastCompositionObjects = [];
        this.lastCompositionWidth = 0;
        this.lastCompositionHeight = 0;
      }
      this.pendingPrePcsObjects.clear();
      this.pendingPrePcsPalettes.clear();

      const objs = [];
      let p = off + 11;
      const end = off + size;
      for (let i = 0; i < numObjects; i++) {
        if (p + 8 > end) break;
        const objectID = readU16(data, p);
        const cropped = (data[p + 3] & 0x80) !== 0;
        const x = readU16(data, p + 4);
        const y = readU16(data, p + 6);
        p += 8;

        let crop = null;
        if (cropped) {
          if (p + 8 > end) break;
          crop = {
            x: readU16(data, p),
            y: readU16(data, p + 2),
            w: readU16(data, p + 4),
            h: readU16(data, p + 6),
          };
          p += 8;
        }
        objs.push({ objectID, x, y, crop });
      }

      if (paletteUpdate === 0x80 && objs.length === 0 && this.lastCompositionObjects.length > 0) {
        this.compositionObjects = this.lastCompositionObjects.slice();
        if (this.compositionWidth <= 0 || this.compositionHeight <= 0) {
          this.compositionWidth = this.lastCompositionWidth;
          this.compositionHeight = this.lastCompositionHeight;
        }
      } else {
        this.compositionObjects = objs;
      }
    }

    _getFlatRle(obj) {
      if (obj.flat) return obj.flat;
      if (obj.chunks.length === 1) {
        obj.flat = obj.chunks[0];
        return obj.flat;
      }
      const merged = new Uint8Array(obj.bytesTotal);
      let at = 0;
      for (let i = 0; i < obj.chunks.length; i++) {
        merged.set(obj.chunks[i], at);
        at += obj.chunks[i].length;
      }
      obj.flat = merged;
      obj.chunks = [merged];
      return merged;
    }

    _decodeRle(rleData, width, height, palette) {
      const out = this._getRleBuffer(width * height * 4);
      let off = 0;
      const len = rleData.length;
      let row = 0;
      let col = 0;

      while (off < len && row < height) {
        const b0 = rleData[off++] & 0xff;
        if (b0 !== 0) {
          if (col >= width) {
            row++;
            col = 0;
            if (row >= height) break;
          }
          const pi = b0 * 4;
          const di = (row * width + col) * 4;
          out[di] = palette[pi];
          out[di + 1] = palette[pi + 1];
          out[di + 2] = palette[pi + 2];
          out[di + 3] = palette[pi + 3];
          col++;
          continue;
        }

        if (off >= len) break;
        const b1 = rleData[off++] & 0xff;
        if (b1 === 0) {
          row++;
          col = 0;
          continue;
        }

        let runLength = 0;
        let colorIndex = 0;
        if (b1 < 64) {
          runLength = b1;
          colorIndex = 0;
        } else if (b1 < 128) {
          if (off >= len) break;
          runLength = ((b1 - 64) << 8) | (rleData[off++] & 0xff);
          colorIndex = 0;
        } else if (b1 < 192) {
          if (off >= len) break;
          runLength = b1 - 128;
          colorIndex = rleData[off++] & 0xff;
        } else {
          if (off + 1 >= len) break;
          runLength = ((b1 - 192) << 8) | (rleData[off++] & 0xff);
          colorIndex = rleData[off++] & 0xff;
        }

        const pi = (colorIndex & 0xff) * 4;
        const r = palette[pi];
        const g = palette[pi + 1];
        const b = palette[pi + 2];
        const a = palette[pi + 3];

        while (runLength > 0 && row < height) {
          if (col >= width) {
            row++;
            col = 0;
            if (row >= height) break;
          }
          const step = Math.min(runLength, width - col);
          let di = (row * width + col) * 4;
          for (let k = 0; k < step; k++) {
            out[di] = r;
            out[di + 1] = g;
            out[di + 2] = b;
            out[di + 3] = a;
            di += 4;
          }
          col += step;
          runLength -= step;
        }
      }

      return out;
    }

    _finishDisplaySet(decodeBitmaps) {
      if (this.compositionObjects.length === 0) {
        this.lastCompositionObjects = [];
        return null;
      }
      this.lastCompositionObjects = this.compositionObjects.slice();
      if (this.compositionWidth > 0 && this.compositionHeight > 0) {
        this.lastCompositionWidth = this.compositionWidth;
        this.lastCompositionHeight = this.compositionHeight;
      }
      if (!decodeBitmaps) return null;

      const palette = getLru(this.palettes, this.paletteID);
      if (!palette) return null;

      const canvasW = this.compositionWidth;
      const canvasH = this.compositionHeight;
      if (canvasW <= 0 || canvasH <= 0) return null;

      const sec = this.secondary;
      const activePalette = sec ? tintPaletteForSecondary(palette) : palette;
      const compRgba = sec ? this._getSecScratchBuffer(canvasW * canvasH * 4) : this._getCanvasBuffer(canvasW * canvasH * 4);
      let drewAny = false;
      let cMinX = canvasW, cMinY = canvasH, cMaxX = 0, cMaxY = 0;

      for (let i = 0; i < this.compositionObjects.length; i++) {
        const compObj = this.compositionObjects[i];
        const obj = getLru(this.objects, compObj.objectID);
        if (!obj) continue;

        let srcX = 0;
        let srcY = 0;
        let cropW = obj.width;
        let cropH = obj.height;
        if (compObj.crop) {
          srcX = Math.max(0, Math.min(obj.width, compObj.crop.x));
          srcY = Math.max(0, Math.min(obj.height, compObj.crop.y));
          cropW = Math.max(0, Math.min(obj.width - srcX, compObj.crop.w));
          cropH = Math.max(0, Math.min(obj.height - srcY, compObj.crop.h));
        }
        if (cropW <= 0 || cropH <= 0) continue;

        const clipLeft = Math.max(0, compObj.x);
        const clipTop = Math.max(0, compObj.y);
        const clipRight = Math.min(canvasW, compObj.x + cropW);
        const clipBottom = Math.min(canvasH, compObj.y + cropH);
        const visW = clipRight - clipLeft;
        const visH = clipBottom - clipTop;
        if (visW <= 0 || visH <= 0) continue;

        const adjSrcX = srcX + (clipLeft - compObj.x);
        const adjSrcY = srcY + (clipTop - compObj.y);
        const objRgba = this._decodeRle(this._getFlatRle(obj), obj.width, obj.height, activePalette);
        drewAny = true;
        if (clipLeft < cMinX) cMinX = clipLeft;
        if (clipTop < cMinY) cMinY = clipTop;
        if (clipRight > cMaxX) cMaxX = clipRight;
        if (clipBottom > cMaxY) cMaxY = clipBottom;

        // Porter-Duff source-over compositing on straight RGBA.
        for (let r = 0; r < visH; r++) {
          let si = ((adjSrcY + r) * obj.width + adjSrcX) * 4;
          let di = ((clipTop + r) * canvasW + clipLeft) * 4;
          for (let c = 0; c < visW; c++, si += 4, di += 4) {
            const sa = objRgba[si + 3];
            if (sa === 0) continue;
            const da = compRgba[di + 3];
            if (sa === 255 || da === 0) {
              compRgba[di] = objRgba[si];
              compRgba[di + 1] = objRgba[si + 1];
              compRgba[di + 2] = objRgba[si + 2];
              compRgba[di + 3] = sa;
              continue;
            }
            const saN = sa / 255.0;
            const daN = da / 255.0;
            const daRem = daN * (1.0 - saN);
            const outAN = saN + daRem;
            if (outAN <= 0) continue;
            const invOutA = 1.0 / outAN;
            compRgba[di] = Math.min(255, Math.round((objRgba[si] * saN + compRgba[di] * daRem) * invOutA));
            compRgba[di + 1] = Math.min(255, Math.round((objRgba[si + 1] * saN + compRgba[di + 1] * daRem) * invOutA));
            compRgba[di + 2] = Math.min(255, Math.round((objRgba[si + 2] * saN + compRgba[di + 2] * daRem) * invOutA));
            compRgba[di + 3] = Math.min(255, Math.round(outAN * 255.0));
          }
        }
      }

      if (!drewAny) return null;
      if (!sec) return { width: canvasW, height: canvasH, rgba: compRgba };

      let bMinX = cMaxX, bMinY = cMaxY, bMaxX = -1, bMaxY = -1;
      for (let y = cMinY; y < cMaxY; y++) {
        let di = (y * canvasW + cMinX) * 4 + 3;
        for (let x = cMinX; x < cMaxX; x++, di += 4) {
          if (compRgba[di] > 8) {
            if (x < bMinX) bMinX = x;
            if (x > bMaxX) bMaxX = x;
            if (y < bMinY) bMinY = y;
            if (y > bMaxY) bMaxY = y;
          }
        }
      }
      if (bMaxX < bMinX || bMaxY < bMinY) return null;

      const srcW = bMaxX - bMinX + 1;
      const srcH = bMaxY - bMinY + 1;
      const scale = sec.scale;
      const dstW = Math.max(1, Math.min(canvasW, Math.round(srcW * scale)));
      const dstH = Math.max(1, Math.min(canvasH, Math.round(srcH * scale)));
      const dstX = Math.max(0, Math.min(canvasW - dstW, Math.round((canvasW - dstW) / 2)));
      const liftFrac = Math.max(0, Math.min(0.4, sec.lift / 100));
      const dstY = sec.placement === 'bottom'
        ? Math.max(0, Math.min(canvasH - dstH, Math.round(canvasH * (1 - 0.032 - liftFrac) - dstH)))
        : Math.max(0, Math.min(canvasH - dstH, Math.round(canvasH * (0.032 + liftFrac))));

      const outRgba = this._getCanvasBuffer(canvasW * canvasH * 4);
      resamplePremultipliedRgba(compRgba, canvasW, bMinX, bMinY, srcW, srcH, outRgba, canvasW, dstX, dstY, dstW, dstH);
      return { width: canvasW, height: canvasH, rgba: outRgba, heightPct: (dstH / canvasH) * 100 };
    }

    feedDisplaySetBytes(bytes, decodeBitmaps) {
      let pos = 0;
      const len = bytes.length;
      let result = null;

      while (pos + HEADER_LEN <= len) {
        if (bytes[pos] !== 0x50 || bytes[pos + 1] !== 0x47) {
          pos++;
          continue;
        }
        const segType = bytes[pos + 10];
        if (!isValidSegmentType(segType)) {
          pos++;
          continue;
        }
        const segSize = readU16(bytes, pos + 11);
        const payload = pos + HEADER_LEN;
        if (payload + segSize > len) break;

        switch (segType) {
          case SEG_PCS:
            this._parsePCS(bytes, payload, segSize);
            this.inDisplaySet = true;
            break;
          case SEG_PDS:
            this._parsePDS(bytes, payload, segSize);
            break;
          case SEG_ODS:
            this._parseODS(bytes, payload, segSize);
            break;
          case SEG_WDS:
            break;
          case SEG_END:
            if (this.inDisplaySet) {
              this.inDisplaySet = false;
              const frame = this._finishDisplaySet(decodeBitmaps);
              if (decodeBitmaps) result = frame;
            }
            break;
        }

        pos = payload + segSize;
      }

      if (this.inDisplaySet) {
        this.inDisplaySet = false;
        const frame = this._finishDisplaySet(decodeBitmaps);
        if (decodeBitmaps) result = frame;
      }
      return result;
    }
  }

  // Node/CommonJS test export when loaded under Node.
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
      SupStreamIndexer,
      PgsDecoder,
      indexAtOrBefore,
      ycbcrToRgbaBt709Limited,
      tintPaletteForSecondary,
      resamplePremultipliedRgba,
    };
  }

  // Worker runtime loop when running inside a Web Worker.
  if (typeof self !== 'undefined' && typeof self.postMessage === 'function' && typeof window === 'undefined') {
    let offscreen = null;
    let offscreenCtx = null;

    let storeKind = 'none'; // 'buffer' | 'blob' | 'opfs'
    let bufferBytes = null;
    let combinedBlob = null;
    let readerSync = null;
    let opfsRoot = null;
    let opfsName = '';
    let opfsSyncHandle = null;

    let currentIndex = null;
    const decoder = new PgsDecoder();
    let lastRenderedIdx = -1;
    let loadSeq = 0;
    let isSecondary = false;
    let lastTimeSec = NaN;

    function releaseStorage() {
      bufferBytes = null;
      combinedBlob = null;
      currentIndex = null;
      lastRenderedIdx = -1;
      decoder.reset();
      if (opfsSyncHandle) {
        try { opfsSyncHandle.close(); } catch (_) {}
        opfsSyncHandle = null;
      }
      if (opfsRoot && opfsName) {
        const name = opfsName;
        opfsName = '';
        opfsRoot.removeEntry(name).catch(() => {});
      }
      storeKind = 'none';
    }

    async function readRange(offset, length) {
      if (storeKind === 'buffer' && bufferBytes) {
        return bufferBytes.subarray(offset, offset + length);
      }
      if (storeKind === 'opfs' && opfsSyncHandle) {
        const out = new Uint8Array(length);
        let done = 0;
        while (done < length) {
          const n = opfsSyncHandle.read(out.subarray(done), { at: offset + done });
          if (n <= 0) break;
          done += n;
        }
        return out;
      }
      if (storeKind === 'blob' && combinedBlob) {
        const slice = combinedBlob.slice(offset, offset + length);
        if (readerSync) {
          return new Uint8Array(readerSync.readAsArrayBuffer(slice));
        }
        return new Uint8Array(await slice.arrayBuffer());
      }
      return null;
    }

    function clearCanvas() {
      if (offscreenCtx && offscreen) {
        offscreenCtx.clearRect(0, 0, offscreen.width, offscreen.height);
      } else {
        self.postMessage({ op: 'frame', clear: true });
      }
      if (isSecondary) {
        self.postMessage({ op: 'metrics', active: false, heightPct: 0 });
      }
    }

    function drawFrame(frame) {
      if (!frame) {
        clearCanvas();
        return;
      }
      if (offscreenCtx && offscreen) {
        if (offscreen.width !== frame.width || offscreen.height !== frame.height) {
          offscreen.width = frame.width;
          offscreen.height = frame.height;
        }
        offscreenCtx.putImageData(new ImageData(frame.rgba, frame.width, frame.height), 0, 0);
      } else {
        const copy = new Uint8ClampedArray(frame.rgba);
        self.postMessage(
          { op: 'frame', clear: false, width: frame.width, height: frame.height, buffer: copy.buffer },
          [copy.buffer]
        );
      }
      if (isSecondary) {
        self.postMessage({ op: 'metrics', active: true, heightPct: frame.heightPct || 0 });
      }
    }

    async function tryOpenOpfs(seq) {
      try {
        if (!navigator.storage || !navigator.storage.getDirectory) return false;
        const dir = await navigator.storage.getDirectory();
        if (seq !== loadSeq) return false;
        const name = 'cd_pgs_' + Date.now() + '_' + Math.random().toString(36).slice(2) + '.sup';
        const fh = await dir.getFileHandle(name, { create: true });
        if (typeof fh.createSyncAccessHandle !== 'function') {
          await dir.removeEntry(name).catch(() => {});
          return false;
        }
        const handle = await fh.createSyncAccessHandle();
        if (seq !== loadSeq) {
          try { handle.close(); } catch (_) {}
          await dir.removeEntry(name).catch(() => {});
          return false;
        }
        opfsRoot = dir;
        opfsName = name;
        opfsSyncHandle = handle;
        return true;
      } catch (_) {
        return false;
      }
    }

    async function handleLoadUrl(url, seq, loadId) {
      releaseStorage();
      if (!readerSync && typeof FileReaderSync === 'function') {
        readerSync = new FileReaderSync();
      }
      try {
        const resp = await fetch(url, { credentials: 'omit' });
        if (!resp.ok) throw new Error('subtitle ' + resp.status);
        if (seq !== loadSeq) return;

        const useOpfs = await tryOpenOpfs(seq);
        if (seq !== loadSeq) {
          releaseStorage();
          return;
        }

        const indexer = new SupStreamIndexer();
        const blobs = useOpfs ? null : [];
        let staging = useOpfs ? null : new Uint8Array(STREAM_BLOB_CHUNK_SIZE);
        let stagingLen = 0;
        let opfsOffset = 0;

        if (resp.body && typeof resp.body.getReader === 'function') {
          const reader = resp.body.getReader();
          while (true) {
            const { done, value } = await reader.read();
            if (seq !== loadSeq) {
              try { await reader.cancel(); } catch (_) {}
              releaseStorage();
              return;
            }
            if (done) break;
            if (!value || value.length === 0) continue;

            indexer.pushChunk(value);

            if (useOpfs) {
              let written = 0;
              while (written < value.length) {
                const n = opfsSyncHandle.write(value.subarray(written), { at: opfsOffset });
                opfsOffset += n;
                written += n;
              }
            } else {
              let off = 0;
              while (off < value.length) {
                const room = STREAM_BLOB_CHUNK_SIZE - stagingLen;
                const take = Math.min(room, value.length - off);
                staging.set(value.subarray(off, off + take), stagingLen);
                stagingLen += take;
                off += take;
                if (stagingLen === STREAM_BLOB_CHUNK_SIZE) {
                  blobs.push(new Blob([staging]));
                  staging = new Uint8Array(STREAM_BLOB_CHUNK_SIZE);
                  stagingLen = 0;
                }
              }
            }
          }
        } else {
          const arr = new Uint8Array(await resp.arrayBuffer());
          if (seq !== loadSeq) {
            releaseStorage();
            return;
          }
          indexer.pushChunk(arr);
          if (useOpfs) {
            let written = 0;
            while (written < arr.length) {
              const n = opfsSyncHandle.write(arr.subarray(written), { at: opfsOffset });
              opfsOffset += n;
              written += n;
            }
          } else {
            blobs.push(new Blob([arr]));
          }
        }

        if (useOpfs) {
          opfsSyncHandle.flush();
          storeKind = 'opfs';
        } else {
          if (stagingLen > 0) blobs.push(new Blob([staging.subarray(0, stagingLen)]));
          staging = null;
          combinedBlob = new Blob(blobs);
          storeKind = 'blob';
        }

        currentIndex = indexer.finish();
        lastRenderedIdx = -1;
        clearCanvas();
        self.postMessage({ op: 'ready', loadId, count: currentIndex.count });
      } catch (err) {
        releaseStorage();
        throw err;
      }
    }

    function handleLoadBuffer(buffer, seq, loadId) {
      releaseStorage();
      if (seq !== loadSeq) return;
      const bytes = new Uint8Array(buffer);
      const indexer = new SupStreamIndexer();
      indexer.pushChunk(bytes);
      currentIndex = indexer.finish();
      bufferBytes = bytes;
      storeKind = 'buffer';
      lastRenderedIdx = -1;
      clearCanvas();
      self.postMessage({ op: 'ready', loadId, count: currentIndex.count });
    }

    async function handleRender(timeSec, reqSeq) {
      if (!currentIndex || currentIndex.count === 0) return;
      const idx = indexAtOrBefore(currentIndex.pts, currentIndex.count, timeSec);
      if (idx === lastRenderedIdx) return;

      if (idx < 0) {
        lastRenderedIdx = -1;
        clearCanvas();
        return;
      }

      const isJump = lastRenderedIdx < 0 || idx < lastRenderedIdx || idx - lastRenderedIdx > 8;
      if (isJump) {
        decoder.reset();
        const epochStart = currentIndex.epochStarts[idx];
        for (let i = epochStart; i < idx; i++) {
          if (reqSeq !== loadSeq) return;
          const ds = await readRange(currentIndex.offsets[i], currentIndex.lengths[i]);
          if (ds) decoder.feedDisplaySetBytes(ds, false);
        }
      } else if (idx > lastRenderedIdx + 1) {
        for (let i = lastRenderedIdx + 1; i < idx; i++) {
          if (reqSeq !== loadSeq) return;
          const ds = await readRange(currentIndex.offsets[i], currentIndex.lengths[i]);
          if (ds) decoder.feedDisplaySetBytes(ds, false);
        }
      }

      if (reqSeq !== loadSeq) return;
      const ds = await readRange(currentIndex.offsets[idx], currentIndex.lengths[idx]);
      if (reqSeq !== loadSeq) return;
      lastRenderedIdx = idx;
      const frame = ds ? decoder.feedDisplaySetBytes(ds, true) : null;
      drawFrame(frame);
    }

    let opQueue = Promise.resolve();
    let pendingRenderTime = null;
    let renderScheduled = false;

    self.onmessage = function (ev) {
      const msg = ev.data || {};
      if (msg.op === 'init') {
        if (msg.canvas) {
          offscreen = msg.canvas;
          offscreenCtx = offscreen.getContext('2d');
        }
        return;
      }
      if (msg.op === 'dispose') {
        loadSeq++;
        pendingRenderTime = null;
        opQueue = opQueue.then(() => {
          releaseStorage();
          self.close();
        }).catch(() => {
          try { self.close(); } catch (_) {}
        });
        return;
      }
      if (msg.op === 'loadUrl') {
        const seq = ++loadSeq;
        const loadId = msg.loadId;
        pendingRenderTime = null;
        opQueue = opQueue.then(() => handleLoadUrl(msg.url, seq, loadId)).catch((err) => {
          if (seq === loadSeq) self.postMessage({ op: 'error', loadId, message: String(err) });
        });
        return;
      }
      if (msg.op === 'loadBuffer') {
        const seq = ++loadSeq;
        const loadId = msg.loadId;
        const buf = msg.buffer;
        pendingRenderTime = null;
        opQueue = opQueue.then(() => handleLoadBuffer(buf, seq, loadId)).catch((err) => {
          if (seq === loadSeq) self.postMessage({ op: 'error', loadId, message: String(err) });
        });
        return;
      }
      if (msg.op === 'setSecondary') {
        isSecondary = !!msg.secondary;
        decoder.setSecondary(msg.secondary || null);
        lastRenderedIdx = -1;
        const seq = loadSeq;
        if (currentIndex && Number.isFinite(lastTimeSec)) {
          opQueue = opQueue.then(() => seq === loadSeq ? handleRender(lastTimeSec, seq) : undefined).catch(() => {});
        }
        return;
      }
      if (msg.op === 'render') {
        lastTimeSec = msg.time;
        pendingRenderTime = msg.time;
        if (!renderScheduled) {
          renderScheduled = true;
          const seq = loadSeq;
          opQueue = opQueue.then(async () => {
            renderScheduled = false;
            if (pendingRenderTime === null || seq !== loadSeq) return;
            const t = pendingRenderTime;
            pendingRenderTime = null;
            await handleRender(t, seq);
          }).catch((err) => {
            renderScheduled = false;
            if (seq === loadSeq) self.postMessage({ op: 'error', seq, message: String(err) });
          });
        }
      }
    };
  }
})(typeof globalThis !== 'undefined' ? globalThis : self);
