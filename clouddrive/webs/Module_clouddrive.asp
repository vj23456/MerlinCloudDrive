<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="Pragma" content="no-cache" />
<meta http-equiv="Expires" content="-1" />
<link rel="shortcut icon" href="/res/icon-clouddrive.png" />
<link rel="icon" href="/res/icon-clouddrive.png" />
<title>软件中心 - Cloud Drive 2</title>
<link rel="stylesheet" type="text/css" href="index_style.css" />
<link rel="stylesheet" type="text/css" href="form_style.css" />
<link rel="stylesheet" type="text/css" href="usp_style.css" />
<link rel="stylesheet" type="text/css" href="css/element.css" />
<link rel="stylesheet" type="text/css" href="/res/softcenter.css" />
<script type="text/javascript" src="/js/jquery.js"></script>
<script type="text/javascript" src="/state.js"></script>
<script type="text/javascript" src="/general.js"></script>
<script type="text/javascript" src="/popup.js"></script>
<script type="text/javascript" src="/validator.js"></script>
<script type="text/javascript" src="/res/softcenter.js"></script>
<script type="text/javascript" src="/help.js"></script>
<style type="text/css">
/* ==================== Theme Variables ==================== */
#app {
	--cd-radius: 8px;
	--cd-radius-sm: 5px;
	--cd-radius-pill: 999px;
	--cd-panel-bg: transparent;
	--cd-accent: #4cb5ff;
	--cd-accent-strong: #1b6f8a;
	--cd-accent-secondary: #4cb5ff;
	--cd-accent-soft: rgba(37, 128, 232, 0.18);
	--cd-accent-border: rgba(76, 181, 255, 0.45);
	--cd-link: #86d0ff;
	--cd-btn-bg: #1b6f8a;
	--cd-btn-border: #2992b3;
	--cd-btn-hover: #2383a1;
	--cd-btn-text: #ffffff;
	--cd-surface: rgba(0, 0, 0, 0.22);
	--cd-surface-alt: rgba(0, 0, 0, 0.28);
	--cd-border: rgba(255, 255, 255, 0.14);
	--cd-text: #f0f4f8;
	--cd-muted: #c5d3da;
	--cd-subtext: #b7c6cf;
	--cd-input-bg: rgba(15, 22, 26, 0.68);
	--cd-input-border: rgba(255, 255, 255, 0.2);
	--cd-input-text: #f8fafc;
	--cd-ok: #77e7a9;
	--cd-ok-soft: rgba(34, 197, 94, 0.16);
	--cd-warn: #ffd38a;
	--cd-warn-soft: rgba(240, 173, 78, 0.15);
	--cd-err: #ef4444;
	--cd-err-soft: rgba(239, 68, 68, 0.16);
	--cd-shadow: 0 2px 10px rgba(0, 0, 0, 0.18);
	--cd-tool-fill: #92d6ff;
	--cd-modal-bg: #263238;
	--cd-code-bg: #14191d;
	--cd-code-text: #d6e4ee;
	--cd-tool-ink: #0d2a3a;
	--cd-hero-bg: #20333f;
	--cd-halo: 77,189,255;
	--cd-switch-on: #1f8ab0;
	--cd-switch-track: #225c71;
	--cd-switch-edge: #63b4d4;
	--cd-switch-knob: #a8ddf6;
}

/* ROG Theme */
#app[skin="ROG"] {
	--cd-radius: 0px;
	--cd-radius-sm: 2px;
	--cd-radius-pill: 2px;
	--cd-panel-bg: rgba(18, 18, 22, 0.90);
	--cd-accent: #ff3535;
	--cd-accent-strong: #cf0a2c;
	--cd-accent-secondary: #00d68f;
	--cd-accent-soft: rgba(255, 53, 53, 0.12);
	--cd-accent-border: rgba(255, 53, 53, 0.48);
	--cd-link: #ff959f;
	--cd-btn-bg: #9e1b24;
	--cd-btn-border: #cf2a36;
	--cd-btn-hover: #b9202b;
	--cd-btn-text: #ffffff;
	--cd-switch-on: #cf0a2c;
	--cd-surface: rgba(255, 255, 255, 0.06);
	--cd-surface-alt: rgba(0, 0, 0, 0.36);
	--cd-border: rgba(255, 255, 255, 0.12);
	--cd-text: #f2f2f2;
	--cd-muted: #c1c1c9;
	--cd-subtext: #a1a2ae;
	--cd-input-bg: rgba(12, 12, 15, 0.85);
	--cd-input-border: rgba(255, 255, 255, 0.18);
	--cd-input-text: #ffffff;
	--cd-ok: #52dfae;
	--cd-ok-soft: rgba(0, 214, 143, 0.15);
	--cd-shadow: 0 2px 12px rgba(0, 0, 0, 0.35);
	--cd-tool-fill: #bd2335;
	--cd-modal-bg: #18181c;
	--cd-code-bg: #111114;
	--cd-code-text: #ebebeb;
	--cd-tool-ink: #fff;
	--cd-hero-bg: #19181e;
	--cd-halo: 255,62,78;
	--cd-switch-track: #592530;
	--cd-switch-edge: #b5505d;
	--cd-switch-knob: #ffbfc3;
}

/* TS 天选 / TX Theme */
#app[skin="TS"],
#app[skin="TX"] {
	--cd-radius: 4px;
	--cd-radius-sm: 3px;
	--cd-radius-pill: 999px;
	--cd-panel-bg: rgba(11, 17, 20, 0.91);
	--cd-accent: #2ed9c3;
	--cd-accent-strong: #158f80;
	--cd-accent-secondary: #27eed5;
	--cd-accent-soft: rgba(46, 217, 195, 0.14);
	--cd-accent-border: rgba(46, 217, 195, 0.45);
	--cd-link: #62e4d5;
	--cd-btn-bg: #158f80;
	--cd-btn-border: #2ed9c3;
	--cd-btn-hover: #1ba897;
	--cd-btn-text: #ffffff;
	--cd-switch-on: #2ed9c3;
	--cd-surface: rgba(0, 0, 0, 0.32);
	--cd-surface-alt: rgba(0, 0, 0, 0.44);
	--cd-border: rgba(46, 217, 195, 0.24);
	--cd-text: #eef6f7;
	--cd-muted: #b0c7ca;
	--cd-subtext: #9aafaf;
	--cd-input-bg: rgba(10, 14, 18, 0.82);
	--cd-input-border: rgba(46, 217, 195, 0.30);
	--cd-input-text: #f5fbfb;
	--cd-ok: #56e4b4;
	--cd-ok-soft: rgba(46, 217, 195, 0.16);
	--cd-shadow: 0 2px 12px rgba(0, 0, 0, 0.30);
	--cd-tool-fill: #5fe3ce;
	--cd-modal-bg: #131a20;
	--cd-code-bg: #0c1115;
	--cd-code-text: #e0f5f2;
	--cd-tool-ink: #092e2a;
	--cd-hero-bg: #0f2022;
	--cd-halo: 48,219,198;
	--cd-switch-track: #134e4a;
	--cd-switch-edge: #3c9488;
	--cd-switch-knob: #8feade;
}

/* TUF Theme */
#app[skin="TUF"] {
	--cd-radius: 0px;
	--cd-radius-sm: 2px;
	--cd-radius-pill: 2px;
	--cd-panel-bg: rgba(22, 22, 24, 0.92);
	--cd-accent: #ff9e1b;
	--cd-accent-strong: #d0982c;
	--cd-accent-secondary: #00d5ff;
	--cd-accent-soft: rgba(255, 158, 27, 0.14);
	--cd-accent-border: rgba(255, 158, 27, 0.50);
	--cd-link: #ffbf64;
	--cd-btn-bg: #a87616;
	--cd-btn-border: #ff9e1b;
	--cd-btn-hover: #be861b;
	--cd-btn-text: #ffffff;
	--cd-switch-on: #ff9e1b;
	--cd-surface: rgba(84, 86, 90, 0.22);
	--cd-surface-alt: rgba(28, 28, 29, 0.86);
	--cd-border: rgba(255, 255, 255, 0.12);
	--cd-text: #ebebeb;
	--cd-muted: #c6c6cb;
	--cd-subtext: #aaa9ad;
	--cd-input-bg: rgba(18, 18, 20, 0.90);
	--cd-input-border: rgba(255, 255, 255, 0.18);
	--cd-input-text: #ffffff;
	--cd-ok: #6edfc2;
	--cd-ok-soft: rgba(0, 213, 255, 0.14);
	--cd-shadow: 0 2px 12px rgba(0, 0, 0, 0.36);
	--cd-tool-fill: #ffc265;
	--cd-modal-bg: #1c1c1d;
	--cd-code-bg: #141416;
	--cd-code-text: #ebebeb;
	--cd-tool-ink: #271c0c;
	--cd-hero-bg: #1a1918;
	--cd-halo: 255,165,58;
	--cd-switch-track: #594121;
	--cd-switch-edge: #a88147;
	--cd-switch-knob: #ffd08a;
}

/* UI4 Light Theme */
#app.cd-ui-light {
	--cd-panel-bg: transparent;
	--cd-accent: #006ce1;
	--cd-accent-strong: #0058b8;
	--cd-accent-secondary: #006ce1;
	--cd-accent-soft: rgba(0, 108, 225, 0.10);
	--cd-accent-border: rgba(0, 108, 225, 0.36);
	--cd-link: #0757a6;
	--cd-btn-bg: #006ce1;
	--cd-btn-border: #0058b8;
	--cd-btn-hover: #0058b8;
	--cd-btn-text: #ffffff;
	--cd-switch-on: #006ce1;
	--cd-surface: rgba(255, 255, 255, 0.96);
	--cd-surface-alt: #f5f7fa;
	--cd-border: #dcdcdc;
	--cd-text: #1e293b;
	--cd-muted: #526273;
	--cd-subtext: #526273;
	--cd-input-bg: #ffffff;
	--cd-input-border: #cbd5e1;
	--cd-input-text: #0f172a;
	--cd-ok: #137344;
	--cd-ok-soft: rgba(22, 163, 74, 0.12);
	--cd-shadow: 0 2px 10px rgba(15, 23, 42, 0.06);
	--cd-tool-fill: #0062ca;
	--cd-modal-bg: #ffffff;
	--cd-code-bg: #f8fafc;
	--cd-code-text: #0f172a;
	--cd-tool-ink: #fff;
	--cd-hero-bg: #fbfdff;
	--cd-halo: 0,108,225;
	--cd-switch-track: #246aa6;
	--cd-switch-edge: #1261a5;
	--cd-switch-knob: #fff;
}

/* Outer FormTitle & page background per skin */
#app[skin="ROG"] { background-color: #0b070e; }
#app[skin="TUF"] { background-color: #0e0e10; }
#app[skin="TS"], #app[skin="TX"] { background-color: #060c10; }

#app[skin="ROG"] #FormTitle > tbody > tr > td,
#app[skin="ROG"] #FormTitle > tr > td {
	background: var(--cd-panel-bg) !important;
	border: 1px solid rgba(255, 255, 255, 0.08);
}
#app[skin="TUF"] #FormTitle > tbody > tr > td,
#app[skin="TUF"] #FormTitle > tr > td {
	background: var(--cd-panel-bg) !important;
	border: 1px solid rgba(255, 158, 27, 0.22);
}
#app[skin="TS"] #FormTitle > tbody > tr > td,
#app[skin="TS"] #FormTitle > tr > td,
#app[skin="TX"] #FormTitle > tbody > tr > td,
#app[skin="TX"] #FormTitle > tr > td {
	background: var(--cd-panel-bg) !important;
	border: 1px solid rgba(46, 217, 195, 0.24);
}

/* ==================== Scoped Base ==================== */
.cd-wrap,
.cd-wrap * {
	box-sizing: border-box;
}
.cd-wrap {
	padding: 14px 16px 18px;
	color: var(--cd-text);
	font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif;
	font-size: 13px;
	line-height: 1.5;
	text-align: left;
}
.cd-wrap b, .cd-wrap strong {
	color: var(--cd-text);
	font-weight: 600;
}
.cd-wrap a {
	color: var(--cd-link);
	text-decoration: none;
}
.cd-wrap a:hover {
	text-decoration: underline;
}
.cd-wrap a.cd-btn:hover {
	text-decoration: none;
}
.cd-wrap code {
	color: var(--cd-accent);
	font: 12px Consolas, monospace;
}
.cd-wrap em {
	font-style: normal;
	color: var(--cd-accent);
}
.cd-hidden { display: none !important; }

/* ==================== Header ==================== */
.cd-header {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	padding-bottom: 12px;
}
.cd-title-group {
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	gap: 7px;
}
.cd-title {
	font-size: 19px;
	font-weight: 700;
	letter-spacing: 0.2px;
	line-height: 1.2;
	color: var(--cd-text);
}
.cd-meta-row {
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	gap: 0;
}
.cd-meta-row .cd-badge {
	background: transparent !important;
	color: var(--cd-subtext) !important;
	border: none;
	border-radius: 0;
	padding: 0;
	font-size: 11.5px;
	font-weight: 500;
	line-height: 14px;
}
.cd-meta-row .cd-badge + .cd-badge {
	margin-left: 9px;
	padding-left: 9px;
	border-left: 1px solid var(--cd-border);
}
.cd-badge {
	display: inline-flex;
	align-items: center;
	padding: 2px 8px;
	border-radius: var(--cd-radius-pill);
	font-size: 11px;
	font-weight: 600;
	border: 1px solid var(--cd-accent-border);
	background: var(--cd-accent-soft) !important;
	color: var(--cd-accent) !important;
	white-space: nowrap;
}
.cd-badge-neutral {
	border-color: var(--cd-border);
	background: var(--cd-surface-alt) !important;
	color: var(--cd-muted) !important;
}
.cd-badge-link {
	color: var(--cd-link) !important;
	text-decoration: none;
}
.cd-meta-row .cd-badge-link {
	color: var(--cd-link) !important;
}
.cd-badge-link:hover { text-decoration: underline; }

/* ==================== Cards ==================== */
.cd-card {
	background: var(--cd-surface);
	border: 1px solid var(--cd-border);
	border-radius: var(--cd-radius);
	padding: 14px 16px;
	margin-bottom: 12px;
	box-shadow: var(--cd-shadow);
}

/* ROG corner brackets */
#app[skin="ROG"] .cd-card {
	background:
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left top no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left top no-repeat,
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right top no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right top no-repeat,
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left bottom no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left bottom no-repeat,
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right bottom no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right bottom no-repeat,
		var(--cd-surface);
	background-size: 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 100% 100%;
	border-color: rgba(255, 255, 255, 0.08);
}
#app[skin="ROG"] .cd-card-hero {
	background:
		linear-gradient(to left, #ff3535, #ff3535) left top no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) left top no-repeat,
		linear-gradient(to left, #ff3535, #ff3535) right top no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) right top no-repeat,
		linear-gradient(to left, #ff3535, #ff3535) left bottom no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) left bottom no-repeat,
		linear-gradient(to left, #ff3535, #ff3535) right bottom no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) right bottom no-repeat,
		var(--cd-surface);
	background-size: 1px 7px, 7px 1px, 1px 7px, 7px 1px, 1px 7px, 7px 1px, 1px 7px, 7px 1px, 100% 100%;
	border-color: rgba(255, 53, 53, 0.24);
}
#app[skin="TUF"] .cd-card {
	background:
		linear-gradient(to left, #ff9e1b, #ff9e1b) left top no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) left top no-repeat,
		linear-gradient(to left, #ff9e1b, #ff9e1b) right top no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) right top no-repeat,
		linear-gradient(to left, #ff9e1b, #ff9e1b) left bottom no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) left bottom no-repeat,
		linear-gradient(to left, #ff9e1b, #ff9e1b) right bottom no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) right bottom no-repeat,
		var(--cd-surface);
	background-size: 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 100% 100%;
	border-color: rgba(255, 255, 255, 0.10);
}
#app[skin="TUF"] .cd-card-hero { border-color: rgba(255, 158, 27, 0.36); }
#app[skin="TS"] .cd-card-hero,
#app[skin="TX"] .cd-card-hero {
	border-color: rgba(46, 217, 195, 0.42);
	box-shadow: inset 0 2px 0 0 #2ed9c3, var(--cd-shadow);
}

.cd-card-head {
	display: flex;
	align-items: center;
	border-bottom: 1px solid var(--cd-border);
	margin: -4px 0 11px;
}
.cd-card-title {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 7px;
	padding: 6px 5px 11px;
	margin: 0 0 -1px;
	border-bottom: 2px solid var(--cd-accent);
	color: var(--cd-text);
	font-size: 14px;
	font-weight: 700;
	line-height: 20px;
}
.cd-card-title .cd-icon { width: 16px; height: 16px; color: var(--cd-link); }

/* ==================== Status Hero ==================== */
.cd-card-hero {
	position: relative;
	isolation: isolate;
	padding: 17px 18px 14px;
}
.cd-card-hero:before {
	content: "";
	position: absolute;
	inset: 1px;
	z-index: -1;
	border-radius: inherit;
	pointer-events: none;
	background: radial-gradient(ellipse at 29% -14%, rgba(var(--cd-halo), .14), transparent 65%),
		linear-gradient(115deg, rgba(var(--cd-halo), .035), transparent 70%), var(--cd-hero-bg);
}
.cd-cloud-anim {
	display: none;
	position: absolute;
	z-index: -1;
	top: 1px;
	left: 45%;
	width: 33%;
	height: 91px;
	pointer-events: none;
	color: var(--cd-accent);
	opacity: .85;
}
.cd-cloud-halo {
	opacity: .10;
	transform-origin: 125px 43px;
}
.cd-cloud-sync { transform-origin: 125px 48px; }
.cd-cloud-flow { stroke-dasharray: 4 6; }
.cd-cloud-upload,
.cd-cloud-download { opacity: .65; }

@media (min-width: 760px) {
	.cd-card-hero.is-running .cd-cloud-anim { display: block; }
}
@media (min-width: 760px) and (prefers-reduced-motion: no-preference) {
	.cd-cloud-halo { animation: cd-cloud-pulse 3.4s ease-in-out infinite; }
	.cd-cloud-sync { animation: cd-cloud-rotate 28s linear infinite; }
	.cd-cloud-flow { animation: cd-cloud-dash 3.2s linear infinite; }
	.cd-cloud-upload { animation: cd-cloud-upload 2.4s ease-in-out infinite; }
	.cd-cloud-download { animation: cd-cloud-download 2.4s ease-in-out infinite; }
}
@keyframes cd-cloud-pulse {
	0%, 100% { opacity: .08; transform: scale(.88); }
	50% { opacity: .22; transform: scale(1.16); }
}
@keyframes cd-cloud-rotate {
	to { transform: rotate(360deg); }
}
@keyframes cd-cloud-dash {
	to { stroke-dashoffset: -40; }
}
@keyframes cd-cloud-upload {
	0%, 100% { opacity: .45; transform: translateY(2px); }
	50% { opacity: 1; transform: translateY(-2px); }
}
@keyframes cd-cloud-download {
	0%, 100% { opacity: 1; transform: translateY(-2px); }
	50% { opacity: .45; transform: translateY(2px); }
}

.cd-icon {
	width: 14px;
	height: 14px;
	flex: none;
	vertical-align: middle;
	pointer-events: none;
}
.cd-status-top {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	flex-wrap: wrap;
}
.cd-status-main {
	display: flex;
	align-items: center;
	gap: 16px;
	min-width: 0;
	flex-wrap: wrap;
}
.cd-status-slot {
	display: inline-flex;
	align-items: center;
	gap: 16px;
}
.cd-status-pill {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	line-height: 1.4;
	padding: 3px 9px;
	border-radius: 999px;
	background: var(--cd-surface-alt);
	border: 1px solid var(--cd-border);
	font-size: 12px;
	font-weight: 600;
	color: var(--cd-muted);
	white-space: nowrap;
}
.cd-status-pill.is-running {
	background: var(--cd-ok-soft);
	border-color: rgba(34, 197, 94, 0.24);
	color: var(--cd-ok);
}
.cd-status-pill.is-warn {
	background: var(--cd-warn-soft);
	border-color: rgba(245, 158, 11, 0.28);
	color: var(--cd-warn);
}
.cd-status-pill.is-error {
	background: var(--cd-err-soft);
	border-color: rgba(239, 68, 68, 0.28);
	color: var(--cd-err);
}
.cd-status-pill.is-pending { color: var(--cd-link); }
.cd-dot {
	width: 7px;
	height: 7px;
	border-radius: 50%;
	background: #64748b !important;
	flex-shrink: 0;
	transition: all 0.25s ease;
}
.cd-dot.running { background: var(--cd-ok) !important; }
.cd-dot.warn { background: var(--cd-warn) !important; }
.cd-dot.error { background: var(--cd-err) !important; }

/* ==================== Master Switch ==================== */
.cd-master-switch {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	padding: 5px 0 5px 8px;
	cursor: pointer;
	user-select: none;
}
.cd-master-switch-label {
	font-size: 13px;
	font-weight: 600;
	color: var(--cd-text);
}
.cd-switch {
	position: relative;
	display: inline-block;
	width: 42px;
	height: 22px;
	flex-shrink: 0;
}
.cd-switch input {
	opacity: 0;
	width: 0;
	height: 0;
	position: absolute;
}
.cd-slider {
	position: absolute;
	cursor: pointer;
	top: 0; left: 0; right: 0; bottom: 0;
	background: rgba(148, 163, 184, 0.38) !important;
	border: 1px solid rgba(148, 163, 184, 0.45);
	border-radius: 999px;
	transition: 0.2s ease;
}
.cd-slider:before {
	position: absolute;
	content: "";
	height: 16px; width: 16px;
	left: 2px; bottom: 2px;
	background: #ffffff;
	border-radius: 50%;
	transition: 0.2s ease;
	box-shadow: 0 1px 3px rgba(0, 0, 0, 0.35);
}
.cd-switch input:checked + .cd-slider {
	background: var(--cd-switch-on) !important;
	border-color: var(--cd-accent);
}
.cd-switch input:checked + .cd-slider:before {
	transform: translateX(20px);
}
.cd-wrap button:focus-visible,
.cd-wrap a:focus-visible,
.cd-switch input:focus-visible + .cd-slider {
	outline: 2px solid var(--cd-link);
	outline-offset: 3px;
}
.cd-switch-sm { width: 36px; height: 20px; }
.cd-switch-sm .cd-slider:before { width: 14px; height: 14px; left: 2px; bottom: 2px; }
.cd-switch-sm input:checked + .cd-slider:before { transform: translateX(16px); }

/* ==================== Buttons ==================== */
.cd-quick-actions {
	display: flex;
	align-items: center;
	gap: 10px;
	flex-wrap: wrap;
}
.cd-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 5px;
	padding: 6px 12px;
	border-radius: var(--cd-radius-sm);
	border: 1px solid var(--cd-border);
	background: rgba(255, 255, 255, 0.07);
	color: var(--cd-text) !important;
	font-size: 12px;
	font-weight: 500;
	cursor: pointer;
	text-decoration: none;
	transition: all 0.18s ease;
	line-height: 1.3;
	white-space: nowrap;
}
#app.cd-ui-light .cd-btn { background: rgba(15, 23, 42, 0.05); }
.cd-btn:hover {
	border-color: var(--cd-accent-border);
	background: var(--cd-accent-soft);
	color: var(--cd-link) !important;
	text-decoration: none;
}
.cd-btn:disabled {
	opacity: 0.48;
	cursor: not-allowed;
	transform: none !important;
}
.cd-btn-primary {
	border: 1px solid var(--cd-btn-border);
	background: var(--cd-btn-bg);
	color: var(--cd-btn-text) !important;
	font-weight: 600;
	padding: 6px 14px;
	font-size: 12.5px;
}
.cd-btn-primary:hover {
	border-color: var(--cd-accent);
	background: var(--cd-btn-hover);
	color: var(--cd-btn-text) !important;
}
.cd-btn-back {
	height: 32px;
	padding: 3px 8px;
	gap: 7px;
	background: transparent;
	color: var(--cd-muted) !important;
}
.cd-back-icon {
	width: 16px;
	height: 16px;
	color: var(--cd-link);
	flex-shrink: 0;
	transition: transform 0.18s ease;
}
.cd-btn-back:hover .cd-back-icon { transform: translateX(-2px); }
.cd-btn-sm { padding: 4px 10px; font-size: 12px; min-height: 29px; }
.cd-quick-actions .cd-btn-tool {
	gap: 8px;
	min-height: 36px;
	padding: 7px 15px;
	font-size: 13px;
	font-weight: 600;
	line-height: 18px;
	border-color: rgba(var(--cd-halo), .56);
	background: rgba(var(--cd-halo), .10);
}
.cd-btn-tool .cd-icon {
	width: 17px;
	height: 17px;
	color: var(--cd-link);
}
#dgnav {
	background: var(--cd-tool-fill);
	border-color: var(--cd-tool-fill);
	color: var(--cd-tool-ink) !important;
}
#dgnav .cd-icon { color: inherit; }
#dgnav:hover {
	background: var(--cd-tool-fill);
	border-color: var(--cd-accent);
	color: var(--cd-tool-ink) !important;
	filter: brightness(1.12);
}
#dgnav:active { transform: translateY(1px); }
.cd-btn-quiet {
	border-color: transparent;
	background: transparent;
	min-height: 30px;
	padding: 4px 6px;
	color: var(--cd-muted) !important;
}
.cd-btn-quiet:hover {
	background: var(--cd-accent-soft);
	border-color: var(--cd-border);
	color: var(--cd-text) !important;
}

/* ==================== Settings ==================== */
.cd-setting-list { display: flex; flex-direction: column; }
.cd-setting-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	min-height: 50px;
	gap: 12px;
	border-bottom: 1px solid rgba(255, 255, 255, 0.10);
}
#app.cd-ui-light .cd-setting-row { border-bottom-color: var(--cd-border); }
.cd-setting-row:first-child { margin-top: -5px; }
.cd-setting-row:last-child { border-bottom: none; margin-bottom: -6px; }
.cd-setting-info { min-width: 0; }
.cd-setting-title {
	font-size: 14px;
	font-weight: 600;
	color: var(--cd-text);
}
.cd-setting-desc {
	font-size: 12px;
	color: var(--cd-subtext);
	margin-top: 2px;
}
.cd-setting-ctrl {
	display: flex;
	align-items: center;
	justify-content: flex-end;
	gap: 14px;
	flex-shrink: 0;
}

/* Help callout */
.cd-help-callout {
	margin-top: 10px;
	padding: 10px 14px;
	border-radius: var(--cd-radius-sm);
	background: var(--cd-accent-soft);
	border: 1px solid var(--cd-accent-border);
	font-size: 12px;
	line-height: 1.7;
	color: var(--cd-muted);
}
.cd-help-callout strong { color: var(--cd-text); }
.cd-help-callout li { margin-left: -20px; list-style: disc; }
.cd-help-callout em { color: var(--cd-accent); font-style: normal; }

/* ==================== Log Modal ==================== */
.cd-modal-mask {
	position: fixed;
	top: 0;
	left: 0;
	right: 0;
	bottom: 0;
	z-index: 9999;
	background: rgba(5, 10, 14, 0.72);
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 16px;
}
.cd-modal {
	width: 720px;
	max-width: 96vw;
	max-height: 88vh;
	display: flex;
	flex-direction: column;
	background: var(--cd-modal-bg);
	border: 1px solid var(--cd-accent-border);
	border-radius: var(--cd-radius);
	box-shadow: 0 18px 48px rgba(0, 0, 0, 0.55);
	color: var(--cd-text);
	overflow: hidden;
}
#app[skin="ROG"] .cd-modal { border-image: linear-gradient(88.88deg, #0a5edb 20%, #db0a2c 86%) 1; }
#app[skin="TUF"] .cd-modal { border-color: #ff9e1b; }
#app[skin="TS"] .cd-modal, #app[skin="TX"] .cd-modal { border-color: #2ed9c3; }
.cd-modal-head {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 10px;
	padding: 12px 16px;
	border-bottom: 1px solid var(--cd-border);
	background: var(--cd-surface-alt);
}
.cd-modal-title {
	font-size: 14px;
	font-weight: 700;
	display: flex;
	align-items: center;
	gap: 8px;
}
.cd-modal-close {
	width: 28px;
	height: 28px;
	border-radius: 6px;
	border: 1px solid var(--cd-border);
	background: transparent;
	color: var(--cd-muted);
	font-size: 16px;
	line-height: 1;
	cursor: pointer;
}
.cd-modal-close:hover {
	color: var(--cd-text);
	border-color: var(--cd-accent-border);
}
.cd-modal-body {
	padding: 14px 16px;
	display: flex;
	flex-direction: column;
	gap: 8px;
	flex: 1;
	min-height: 0;
}
.cd-modal-note {
	font-size: 12px;
	color: var(--cd-muted);
}
.cd-modal-textarea {
	width: 100%;
	height: 360px;
	max-height: 58vh;
	padding: 10px 12px;
	border-radius: var(--cd-radius-sm);
	border: 1px solid var(--cd-input-border);
	background: var(--cd-code-bg);
	color: var(--cd-code-text);
	font-family: "JetBrains Mono", Consolas, "Lucida Console", monospace;
	font-size: 11.5px;
	line-height: 1.5;
	resize: none;
	outline: none;
	white-space: pre-wrap;
	word-break: break-word;
	overflow: auto;
}
.cd-modal-foot {
	display: flex;
	align-items: center;
	justify-content: flex-end;
	gap: 8px;
	padding: 10px 16px;
	border-top: 1px solid var(--cd-border);
	background: var(--cd-surface-alt);
	flex-wrap: wrap;
}
.FormTitle em { color: var(--cd-accent); font-style: normal; }

/* Responsive */
@media (max-width: 780px) {
	.cd-card { padding: 12px; }
	.cd-header { flex-direction: column; align-items: flex-start; }
	.cd-setting-row { flex-direction: column; align-items: flex-start; min-height: auto; padding: 8px 0; }
	.cd-setting-ctrl { justify-content: flex-start; }
}
</style>
<script type="text/javascript">
var dbus = {};
var refresh_flag = 0;
var count_down = -1;
var params_check = ['clouddrive_watchdog', 'clouddrive_safepath'];
var params_input = [];

String.prototype.myReplace = function(f, e){
	var reg = new RegExp(f, "g");
	return this.replace(reg, e);
};

function init() {
	show_menu(menu_hook);
	register_event();
	get_dbus_data();
	check_status();
	setTimeout(applyThemeContrast, 60);
}

// 根据页面背景亮度自动切换浅色主题变量
function parseRgb(str) {
	if (!str) return null;
	var m = str.match(/rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?:\s*,\s*([\d.]+))?\s*\)/i);
	if (!m) return null;
	var a = (typeof m[4] === "undefined") ? 1 : parseFloat(m[4]);
	if (a === 0) return null;
	return [parseInt(m[1], 10), parseInt(m[2], 10), parseInt(m[3], 10)];
}

function applyThemeContrast() {
	try {
		var app = document.getElementById("app");
		if (!app) return;
		if (window.parent && window.parent.webWrapper) {
			app.classList.add("cd-ui-light");
			return;
		}
		var target = document.querySelector("#FormTitle td") || document.body;
		var bg = window.getComputedStyle(target).backgroundColor;
		var rgb = parseRgb(bg) || parseRgb(window.getComputedStyle(document.body).backgroundColor);
		if (rgb) {
			var lum = 0.299 * rgb[0] + 0.587 * rgb[1] + 0.114 * rgb[2];
			if (lum > 155) {
				app.classList.add("cd-ui-light");
			} else {
				app.classList.remove("cd-ui-light");
			}
		}
	} catch (e) {}
}

function get_dbus_data(){
	$.ajax({
		type: "GET",
		url: "/_api/clouddrive_",
		dataType: "json",
		async: false,
		success: function(data) {
			dbus = data.result[0];
			conf2obj();
			show_hide_element();
			pannel_access();
		}
	});
}

function pannel_access(){
	if(dbus["clouddrive_enable"] == "1"){
		var protocol = "http:";
		var hostname = document.domain;
		var webUiHref;
		if (hostname.indexOf('.kooldns.cn') != -1 || hostname.indexOf('.gd.ddnsto.com') != -1 || hostname.indexOf('.x.ddnsto.com') != -1 || hostname.indexOf('.ddnsto.com') != -1 || hostname.indexOf('.tocmcc.cn') != -1) {
			protocol = location.protocol;
			if(hostname.indexOf('.kooldns.cn') != -1){
				hostname = hostname.replace('.kooldns.cn','-cd2.kooldns.cn');
			}else if(hostname.indexOf('.gd.ddnsto.com') != -1){
				hostname = hostname.replace('.gd.ddnsto.com','-cd2.gd.ddnsto.com');
			}else if(hostname.indexOf('.x.ddnsto.com') != -1){
				hostname = hostname.replace('.x.ddnsto.com','-cd2.x.ddnsto.com');
			}else if(hostname.indexOf('.ddnsto.com') != -1){
				hostname = hostname.replace('.ddnsto.com','-cd2.ddnsto.com');
			}else{
				hostname = hostname.replace('.tocmcc.cn','-cd2.tocmcc.cn');
			}
			webUiHref = protocol + "//" + hostname;
		}else{
			webUiHref = protocol + "//" + hostname + ":19798";
		}
		E("dgnav").href = webUiHref;
		E("dgnav_text").innerHTML = "访问 Cloud Drive 后台";
	}
}

function conf2obj(){
	for (var i = 0; i < params_check.length; i++) {
		if(dbus[params_check[i]]){
			E(params_check[i]).checked = dbus[params_check[i]] != "0";
		}
	}
	for (var j = 0; j < params_input.length; j++) {
		if (dbus[params_input[j]]) {
			$("#" + params_input[j]).val(dbus[params_input[j]]);
		}
	}
	if (dbus["clouddrive_version"]){
		E("clouddrive_version").innerHTML = "&nbsp;v" + dbus["clouddrive_version"];
	}
	E("clouddrive_master_enable").checked = (dbus["clouddrive_enable"] == "1");
}

function show_hide_element(){
	var enabled = dbus["clouddrive_enable"] == "1";
	if (enabled) {
		E("cd_hero").classList.add("is-running");
	} else {
		E("cd_hero").classList.remove("is-running");
	}
	E("ly_status").style.display = "";
	E("ly_pannel").style.display = enabled ? "" : "none";
	E("ly_apply_2").style.display = enabled ? "" : "none";
}

function menu_hook(title, tab) {
	tabtitle[tabtitle.length - 1] = new Array("", "clouddrive");
	tablink[tablink.length - 1] = new Array("", "Module_clouddrive.asp");
}

function register_event(){
	$(document).on("change", "#clouddrive_master_enable", function(){
		save(this.checked ? 1 : 0);
	});
	$("#LoadingBar").on("click", function(e){
		if (e.target === this) count_down = -1;
	});
}

function updateStatusStyle(text) {
	var pill = E("cd_status_pill");
	var dot = E("cd_status_dot");
	pill.classList.remove("is-running", "is-warn", "is-error", "is-pending");
	dot.classList.remove("running", "warn", "error", "pending");
	if (text.indexOf("运行正常") !== -1) {
		pill.classList.add("is-running");
		dot.classList.add("running");
	} else if (text.indexOf("未启用") !== -1) {
		pill.classList.add("is-warn");
		dot.classList.add("warn");
	} else if (text.indexOf("未运行") !== -1 || text.indexOf("失败") !== -1) {
		pill.classList.add("is-error");
		dot.classList.add("error");
	} else {
		pill.classList.add("is-pending");
		dot.classList.add("pending");
	}
}

function check_status(){
	var id = parseInt(Math.random() * 100000000);
	var postData = {"id": id, "method": "clouddrive_config.sh", "params": ['status'], "fields": ""};
	$.ajax({
		type: "POST",
		url: "/_api/",
		async: true,
		data: JSON.stringify(postData),
		success: function (response) {
			var text = response.result || "";
			E("clouddrive_status").innerHTML = text;
			updateStatusStyle(text);
			setTimeout("check_status();", 10000);
		},
		error: function(){
			E("clouddrive_status").innerHTML = "获取运行状态失败";
			updateStatusStyle("获取运行状态失败");
			setTimeout("check_status();", 5000);
		}
	});
}

function save(flag){
	var db_clouddrive = {};
	db_clouddrive["clouddrive_enable"] = flag ? flag : "0";
	for (var i = 0; i < params_check.length; i++) {
		db_clouddrive[params_check[i]] = E(params_check[i]).checked ? '1' : '0';
	}
	for (var j = 0; j < params_input.length; j++) {
		if (E(params_input[j])) {
			db_clouddrive[params_input[j]] = E(params_input[j]).value;
		}
	}
	var id = parseInt(Math.random() * 100000000);
	var postData = {"id": id, "method": "clouddrive_config.sh", "params": ["web_submit"], "fields": db_clouddrive};
	$.ajax({
		type: "POST",
		url: "/_api/",
		data: JSON.stringify(postData),
		dataType: "json",
		success: function(response) {
			if(response.result == id){
				get_log();
			}
		}
	});
}

function get_log(flag){
	showALLoadingBar();
	$.ajax({
		url: '/_temp/clouddrive_log.txt',
		type: 'GET',
		cache: false,
		dataType: 'text',
		success: function(response) {
			var retArea = E("log_content");
			if (response.search("DD01N05S") != -1) {
				retArea.value = response.myReplace("DD01N05S", " ");
				retArea.scrollTop = retArea.scrollHeight;
				if(flag == 1){
					count_down = -1;
					refresh_flag = 0;
				}else{
					count_down = 6;
					refresh_flag = 1;
				}
				count_down_close();
				return false;
			}
			setTimeout("get_log(" + flag + ");", 500);
			retArea.value = response.myReplace("DD01N05S", " ");
			retArea.scrollTop = retArea.scrollHeight;
		},
		error: function(xhr) {
			E("loading_block_title").innerHTML = "暂无日志信息 ...";
			E("log_content").value = "日志文件为空，请关闭本窗口！";
			return false;
		}
	});
}

function showALLoadingBar(){
	document.scrollingElement.scrollTop = 0;
	E("loading_block_title").innerHTML = "Cloud Drive 日志信息";
	E("LoadingBar").classList.remove("cd-hidden");
}

function hideALLoadingBar(){
	E("LoadingBar").classList.add("cd-hidden");
	if (refresh_flag == "1"){
		refreshpage();
	}
}

function copyTextarea(id){
	var el = document.getElementById(id);
	if (!el) return;
	if (navigator.clipboard && navigator.clipboard.writeText) {
		navigator.clipboard.writeText(el.value);
	} else {
		el.select();
		document.execCommand("copy");
	}
}

function count_down_close() {
	if (count_down == "0") {
		hideALLoadingBar();
		return;
	}
	if (count_down < 0) {
		E("ok_button1").innerHTML = "关闭";
		return false;
	}
	E("ok_button1").innerHTML = "自动关闭（" + count_down + "）";
	--count_down;
	setTimeout("count_down_close();", 1000);
}
</script>
</head>
<body id="app" skin='<% nvram_get("sc_skin"); %>' onload="init();">
	<div id="TopBanner"></div>
	<div id="Loading" class="popup_bg"></div>

	<!-- Log Modal -->
	<div id="LoadingBar" class="cd-modal-mask cd-hidden">
		<div class="cd-modal">
			<div class="cd-modal-head">
				<div class="cd-modal-title">
					<span id="loading_block_title">Cloud Drive 日志信息</span>
					<span class="cd-badge cd-badge-neutral">查看中</span>
				</div>
				<button type="button" class="cd-modal-close" onclick="hideALLoadingBar();" title="关闭">&times;</button>
			</div>
			<div class="cd-modal-body">
				<div class="cd-modal-note">请等待日志显示完毕，在此期间请不要刷新本页面。</div>
				<textarea id="log_content" class="cd-modal-textarea" readonly="readonly" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false"></textarea>
			</div>
			<div class="cd-modal-foot">
				<button type="button" class="cd-btn cd-btn-sm" onclick="get_log(2);">刷新日志</button>
				<button type="button" class="cd-btn cd-btn-sm" onclick="copyTextarea('log_content');">复制日志</button>
				<button type="button" id="ok_button1" class="cd-btn cd-btn-primary cd-btn-sm" onclick="hideALLoadingBar();">关闭</button>
			</div>
		</div>
	</div>

	<table class="content" align="center" cellpadding="0" cellspacing="0">
		<tr>
			<td width="17">&nbsp;</td>
			<td valign="top" width="202">
				<div id="mainMenu"></div>
				<div id="subMenu"></div>
			</td>
			<td valign="top">
				<div id="tabMenu" class="submenuBlock"></div>
				<table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
					<tr>
						<td align="left" valign="top">
							<table width="760px" border="0" cellpadding="0" cellspacing="0" bordercolor="#6b8fa3" class="FormTitle" id="FormTitle">
								<tr>
									<td bgcolor="#4D595D" colspan="3" valign="top">
										<div class="cd-wrap">

											<!-- Header -->
											<div class="cd-header">
												<div class="cd-title-group">
													<span class="cd-title">Cloud Drive 2</span>
													<div class="cd-meta-row">
														<span class="cd-badge">插件版本<span id="clouddrive_version"></span></span>
														<a class="cd-badge cd-badge-link" href="https://github.com/vj23456/MerlinCloudDrive/blob/main/Changelog.txt" target="_blank" rel="noopener noreferrer">更新日志 ↗</a>
													</div>
													<div class="cd-meta-row">
														<span class="cd-badge cd-badge-neutral">多云盘管理 / 云盘本地挂载 / 一站式云盘解决方案</span>
													</div>
												</div>
												<div style="flex-shrink:0;">
													<button type="button" class="cd-btn cd-btn-back" onclick="reload_Soft_Center();">
														<svg class="cd-back-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
															<polyline points="9 14 4 9 9 4"></polyline>
															<path d="M20 20v-7a4 4 0 0 0-4-4H4"></path>
														</svg>
														<span>返回软件中心</span>
													</button>
												</div>
											</div>

											<!-- Hero Card -->
											<div id="cd_hero" class="cd-card cd-card-hero">
												<svg class="cd-cloud-anim" viewBox="0 0 250 96" fill="none" aria-hidden="true" focusable="false">
													<circle class="cd-cloud-halo" cx="125" cy="43" r="31" fill="currentColor"/>
													<g class="cd-cloud-sync" stroke="currentColor" stroke-width="1.1" stroke-linecap="round" stroke-linejoin="round">
														<ellipse cx="125" cy="48" rx="88" ry="35" stroke-opacity=".13" stroke-dasharray="2 7"/>
														<path class="cd-cloud-flow" d="M59 38c17-19 47-28 76-23 22 4 41 14 53 28" stroke-opacity=".58"/>
														<path d="m181 31 8 12-14 1" stroke-opacity=".82"/>
														<path class="cd-cloud-flow" d="M191 58c-17 19-47 28-76 23-22-4-41-14-53-28" stroke-opacity=".58"/>
														<path d="m69 65-8-12 14-1" stroke-opacity=".82"/>
													</g>
													<g transform="translate(91 11) scale(2.8)" fill="var(--cd-hero-bg)" fill-opacity=".86" stroke="currentColor" stroke-width=".65" stroke-linecap="round" stroke-linejoin="round">
														<path d="M7 18h10a4 4 0 0 0 .7-7.94A6 6 0 0 0 6.17 8.6 4.75 4.75 0 0 0 7 18z"/>
													</g>
													<g stroke="currentColor" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round">
														<path class="cd-cloud-upload" d="M116 50V36m0 0-5 5m5-5 5 5"/>
														<path class="cd-cloud-download" d="M135 36v14m0 0-5-5m5 5 5-5"/>
													</g>
												</svg>

												<div class="cd-status-top">
													<div class="cd-status-main" role="status" aria-live="polite">
														<span id="ly_status" class="cd-status-slot">
															<span id="cd_status_pill" class="cd-status-pill is-pending">
																<span id="cd_status_dot" class="cd-dot"></span>
																<span id="clouddrive_status">检测中</span>
															</span>
														</span>
													</div>
													<label class="cd-master-switch" for="clouddrive_master_enable">
														<span class="cd-master-switch-label">启用 Cloud Drive</span>
														<span class="cd-switch">
															<input id="clouddrive_master_enable" type="checkbox" aria-label="启用 Cloud Drive 插件总开关" />
															<span class="cd-slider"></span>
														</span>
													</label>
												</div>

												<div class="cd-status-top" style="margin-top:12px; padding-top:10px; border-top:1px solid var(--cd-border);">
													<div class="cd-quick-actions">
														<span id="ly_pannel" style="display:none;">
															<a id="dgnav" class="cd-btn cd-btn-sm cd-btn-tool" href="" target="_blank" rel="noopener noreferrer">
																<svg class="cd-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" focusable="false" aria-hidden="true"><path d="M7 18h10a4 4 0 0 0 .7-7.94A6 6 0 0 0 6.17 8.6 4.75 4.75 0 0 0 7 18z"/><path d="m9 14 2 2 4-4"/></svg>
																<span id="dgnav_text">访问 Cloud Drive 后台</span>
															</a>
														</span>
													</div>
													<div class="cd-quick-actions">
														<a class="cd-btn cd-btn-sm cd-btn-quiet" href="https://www.clouddrive2.com/index.html" target="_blank" rel="noopener noreferrer">官方网站 ↗</a>
														<a class="cd-btn cd-btn-sm cd-btn-quiet" href="https://github.com/vj23456/MerlinCloudDrive" target="_blank" rel="noopener noreferrer">项目地址 ↗</a>
														<button type="button" class="cd-btn cd-btn-sm cd-btn-quiet" onclick="get_log(1);">
															<svg class="cd-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14 3H6a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V9zM14 3v6h6M8 13h8m-8 4h5"/></svg>
															<span>插件日志</span>
														</button>
														<button type="button" id="ly_apply_2" class="cd-btn cd-btn-sm" onclick="save(2);" title="重启 Cloud Drive 插件" style="display:none;">
															<svg class="cd-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4.5 9A8 8 0 1 1 4 15M4 3v6h6"/></svg>
															<span>重启插件</span>
														</button>
													</div>
												</div>
											</div>

											<!-- Settings -->
											<div class="cd-card">
												<div class="cd-card-head">
													<div class="cd-card-title">
														<svg class="cd-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" focusable="false" aria-hidden="true">
															<path d="M3 6h3m5 0h10M3 18h10m5 0h3M3 12h8m5 0h5"/>
															<circle cx="8.5" cy="6" r="2.5"/><circle cx="13.5" cy="12" r="2.5"/><circle cx="15.5" cy="18" r="2.5"/>
														</svg>
														<span>设置</span>
													</div>
												</div>
												<div class="cd-setting-list">
													<div class="cd-setting-row">
														<div class="cd-setting-info">
															<div class="cd-setting-title">实时进程守护</div>
															<div class="cd-setting-desc">通过 perp 实时监控 Cloud Drive 进程，异常退出时自动拉起；运行稳定时可关闭</div>
														</div>
														<div class="cd-setting-ctrl">
															<label class="cd-switch cd-switch-sm" for="clouddrive_watchdog" title="开启或关闭实时进程守护">
																<input id="clouddrive_watchdog" type="checkbox" aria-label="Cloud Drive 实时进程守护" />
																<span class="cd-slider"></span>
															</label>
														</div>
													</div>
													<div class="cd-setting-row">
														<div class="cd-setting-info">
															<div class="cd-setting-title">安全工作路径</div>
															<div class="cd-setting-desc">开启后工作路径限制为 <code>/tmp/mnt</code>；关闭后为 <code>/root</code>，请谨慎操作</div>
														</div>
														<div class="cd-setting-ctrl">
															<label class="cd-switch cd-switch-sm" for="clouddrive_safepath" title="开启或关闭安全工作路径">
																<input id="clouddrive_safepath" type="checkbox" aria-label="Cloud Drive 安全工作路径" />
																<span class="cd-slider"></span>
															</label>
														</div>
													</div>
												</div>
											</div>

											<!-- Mount Notes -->
											<div class="cd-help-callout">
												<strong>挂载提示：</strong>
												<ul style="margin:6px 0 0 0;">
													<li>本地挂载建议使用 USB 设备，挂载路径选择 <code>/tmp/mnt/</code> 下的 <code>sda*</code> 目录。</li>
													<li>若插件关闭后挂载目录未正常卸载，可通过 SSH 执行 <code>umount 挂载路径</code>，例如 <code>umount /tmp/mnt/sda1/clouddrive</code>。</li>
													<li>官改固件缺少 FUSE 组件，无法使用本地挂载功能；梅林改固件可正常使用。</li>
												</ul>
											</div>

										</div>
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</td>
			<td width="10" align="center" valign="top"></td>
		</tr>
	</table>
	<div id="footer"></div>
</body>
</html>
