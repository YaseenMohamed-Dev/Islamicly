<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport"
    content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no, viewport-fit=cover">
  <meta name="theme-color" content="#212121">
  <meta name="apple-mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
  <meta name="mobile-web-app-capable" content="yes">
  <meta name="description"
    content="Read, listen, and explore the Holy Quran with translations, tafsir, and audio recitations.">
  <title>QuranOnTheWeb.net</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link rel="preconnect" href="https://cdn.jsdelivr.net">
  <meta name="google-site-verification" content="Z5VR2ezLzQ6Z2zk6yGp2YNGi10LWaCwmEF5jQxNTAJc" />
  <link rel="preload" as="style"
    href="https://fonts.googleapis.com/css2?family=Amiri:wght@400;700&family=Inter:wght@400;700&display=swap">
  <link rel="stylesheet"
    href="https://fonts.googleapis.com/css2?family=Amiri:wght@400;700&family=Inter:wght@400;700&display=swap"
    media="print" onload="this.media='all'">
  <script src="//www.gstatic.com/cv/js/sender/v1/cast_sender.js?loadCastFramework=1"></script>
  <link rel="preload" as="style" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" media="print"
    onload="this.media='all'">

  <!-- <link rel="stylesheet" href="style.css" fetchpriority="high"> -->
  <style>
    :root {
      --bg-color: #212121;
      --text-color: #d8d8d8;
      --header-bg: #212121;
      --card-bg: linear-gradient(135deg, #2c2c2c 0%, #1e1e1e 100%);
      --card-bg-hover: #383838;
      --border-color: rgba(255, 255, 255, 0.1);
      --accent-color: #1a73e8;
      --sidebar-bg: #2c2c2c;
      --glass-bg: rgba(44, 62, 80, 0.85);
      --input-bg: rgba(56, 56, 56, 0.8);
      --shadow: 0 4px 12px rgba(0, 0, 0, 0.5);
    }

    body.light-theme {
      --bg-color: #f5f5f5;
      --text-color: #212121;
      --header-bg: #e0e0e0;
      --card-bg: #ffffff;
      --card-bg-hover: #f1f3f4;
      --border-color: #e0e0e0;
      --accent-color: #1a73e8;
      --sidebar-bg: #ffffff;
      --glass-bg: rgba(255, 255, 255, 0.95);
      --input-bg: rgba(255, 255, 255, 0.5);
      --shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    body.sepia-light-theme {
      --bg-color: #f4e8d1;
      --text-color: #5b4636;
      --header-bg: #e9dec9;
      --card-bg: #e9dec9;
      --card-bg-hover: #d3c4a4;
      --border-color: #d3c4a4;
      --accent-color: #8c7b6c;
      --sidebar-bg: #f0e6d6;
      --glass-bg: rgba(244, 232, 209, 0.95);
      --input-bg: rgba(233, 222, 201, 0.8);
      --shadow: 0 4px 12px rgba(91, 70, 54, 0.1);
    }

    body.sepia-dark-theme {
      --bg-color: #2a241c;
      --text-color: #d1c5b4;
      --header-bg: #3e3529;
      --card-bg: #4a4032;
      --card-bg-hover: #635442;
      --border-color: #635442;
      --accent-color: #c8a98f;
      --sidebar-bg: #332b21;
      --glass-bg: rgba(62, 53, 41, 0.95);
      --input-bg: rgba(74, 64, 50, 0.8);
      --shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
    }

    body.high-contrast-theme {
      --bg-color: #000;
      --text-color: #fff;
      --header-bg: #000;
      --card-bg: #000;
      --card-bg-hover: #111;
      --border-color: #fff;
      --accent-color: #00ff00;
      --sidebar-bg: #000;
      --glass-bg: #000;
      --input-bg: #000;
      --shadow: none;
    }

    body {
      overscroll-behavior-y: contain;
    }

    #loading-skeleton {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: var(--bg-color);
      z-index: 9999;
      display: flex;
      flex-direction: column;
      padding: 20px;
      transition: opacity 0.5s ease, visibility 0.5s;
      overflow: hidden;
    }

    .skeleton-header {
      height: 60px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 30px;
      padding: 0 10px;
    }

    .skeleton-header-left {
      display: flex;
      gap: 15px;
    }

    .skeleton-bar-sm {
      width: 120px;
      height: 12px;
      background: var(--card-bg);
      border-radius: 6px;
      animation: skeleton-pulse 1.5s infinite ease-in-out;
    }

    .skeleton-circle {
      width: 40px;
      height: 40px;
      background: var(--card-bg);
      border-radius: 50%;
      animation: skeleton-pulse 1.5s infinite ease-in-out;
    }

    .skeleton-main {
      display: flex;
      flex-direction: column;
      gap: 20px;
      flex: 1;
    }

    .skeleton-hero {
      width: 100%;
      height: 180px;
      background: var(--card-bg);
      border-radius: 16px;
      animation: skeleton-pulse 1.5s infinite ease-in-out;
    }

    .skeleton-content-row {
      display: flex;
      gap: 20px;
    }

    .skeleton-block {
      flex: 1;
      height: 120px;
      background: var(--card-bg);
      border-radius: 14px;
      animation: skeleton-pulse 1.5s infinite ease-in-out;
    }

    .skeleton-text-group {
      display: flex;
      flex-direction: column;
      gap: 10px;
      margin-top: 10px;
    }

    .skeleton-bar-md {
      width: 80%;
      height: 10px;
      background: var(--card-bg);
      border-radius: 5px;
      animation: skeleton-pulse 1.5s infinite ease-in-out;
    }

    .skeleton-bar-lg {
      width: 100%;
      height: 10px;
      background: var(--card-bg);
      border-radius: 5px;
      animation: skeleton-pulse 1.5s infinite ease-in-out;
    }

    @keyframes skeleton-pulse {
      0% {
        opacity: 0.5;
        transform: scale(0.98);
      }

      50% {
        opacity: 1;
        transform: scale(1);
      }

      100% {
        opacity: 0.5;
        transform: scale(0.98);
      }
    }

    #open-settings-btn,
    .header {
      background: var(--header-bg);
      color: var(--text-color);
      box-shadow: var(--shadow);
      cursor: pointer
    }

    .header {
      z-index: 1100 !important;
      position: fixed;
      top: 0;
      left: 0;
      right: 0;
      height: 70px;
      padding: 0 20px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      transition: transform 0.3s ease, background-color 0.3s ease;
      border-bottom: 1px solid var(--border-color);
    }

    .mobile-chat-view.active,
    .mobile-settings-view.active,
    .mobile-search-view.active {
      display: block !important;
    }

    .mobile-chat-view,
    .mobile-settings-view,
    .mobile-search-view,
    .mobile-salah-view,
    .mobile-qibla-view {
      position: fixed;
      top: 80px !important;
      left: 0;
      right: 0;
      bottom: 70px !important;
      height: calc(100% - 150px) !important;
      z-index: 1050 !important;
      background: var(--glass-bg);
      color: var(--text-color);
      overflow-y: auto;
      padding-top: 15px !important;
      padding-left: 20px !important;
      padding-right: 20px !important;
      backdrop-filter: blur(20px);
      -webkit-backdrop-filter: blur(20px);
      border-radius: 16px;
      margin: 0 auto;
      width: 100%;
      max-width: 600px;
      box-shadow: var(--shadow);
      border: 1px solid var(--border-color);
    }

    .mobile-search-view {
      display: none;
      padding: 15px;
      animation: slideUpView 0.35s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .juz-surah-cards,
    .surah-buttons-container {
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr))
    }

    #open-settings-btn.hidden {
      visibility: hidden
    }

    .toast-container {
      position: fixed;
      bottom: 100px;
      left: 50%;
      transform: translateX(-50%);
      z-index: 9999;
      display: flex;
      flex-direction: column;
      gap: 10px;
      pointer-events: none;
    }

    .toast {
      background: rgba(0, 0, 0, 0.8);
      color: #fff;
      padding: 12px 24px;
      border-radius: 50px;
      font-size: 14px;
      backdrop-filter: blur(10px);
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
      animation: toast-in 0.3s ease forwards, toast-out 0.3s ease 2.7s forwards;
      opacity: 0;
    }

    .toast.success {
      background: rgba(40, 167, 69, 0.9);
    }

    .toast.error {
      background: rgba(220, 53, 69, 0.9);
    }

    .toast.info {
      background: rgba(0, 123, 255, 0.9);
    }

    @keyframes toast-in {
      from {
        transform: translateY(20px);
        opacity: 0;
      }

      to {
        transform: translateY(0);
        opacity: 1;
      }
    }

    @keyframes toast-out {
      from {
        transform: translateY(0);
        opacity: 1;
      }

      to {
        transform: translateY(-20px);
        opacity: 0;
      }
    }

    * {
      box-sizing: border-box;
    }



    body {
      color: #d8d8d8;
      font-family: sfpro;
      direction: rtl;
      padding: 0;
      margin: 0;
      overflow-x: hidden;
      transition: background-color .3s, color .3s;
      scroll-behavior: smooth;
      -webkit-tap-highlight-color: transparent;
      -webkit-touch-callout: none;
      overscroll-behavior-y: contain;
    }

    body.dark-theme {
      background-color: #121212;
      color: #e0e0e0;
    }

    body.dark-theme .audio-player-container,
    body.dark-theme .header,
    body.dark-theme .player-settings-popup,
    body.dark-theme .search-container input[type=text],
    body.dark-theme .search-lang-selector select,
    body.dark-theme .bottom-nav {
      background-color: #1e1e1e;
      color: #e0e0e0;
      border-color: rgba(255, 255, 255, 0.1);
    }

    body.dark-theme .bottom-nav-item {
      color: #b0b0b0;
    }

    body.dark-theme .bottom-nav-item.active {
      color: #1a73e8;
    }

    body.dark-theme .surah-card,
    body.dark-theme .ayah-container-full-surah,
    body.dark-theme .prayer-times-section,
    body.dark-theme .chat-card {
      background-color: #1e1e1e;
      border-color: rgba(255, 255, 255, 0.1);
      color: #e0e0e0;
    }

    body.dark-theme .surah-card:hover,
    body.dark-theme .ayah-container-full-surah:hover {
      background-color: #2a2a2a;
    }

    body.dark-theme .ayah-block,
    body.dark-theme .surah-card-name,
    body.dark-theme .juz-header {
      color: #ffffff;
    }

    body.dark-theme p,
    body.dark-theme .surah-card-info,
    body.dark-theme .ayah-block .translation,
    body.dark-theme .surah-info {
      color: #b0b0b0;
    }

    body.light-theme {
      background-color: #f5f5f5;
      color: #888888
    }

    body.light-theme .audio-player-container,
    body.light-theme .header,
    body.light-theme .player-settings-popup {
      background: #e0e0e0;
      color: #212121;
      box-shadow: 0 2px 5px rgba(0, 0, 0, .1)
    }

    body.light-theme #font-preview-text,
    body.light-theme .ayah-block,
    body.light-theme .header h1,
    body.light-theme .header-btn,
    body.light-theme .info-link,
    body.light-theme .juz-header,
    body.light-theme .player-settings-back-btn,
    body.light-theme .settings-toggle-btn i,
    body.light-theme .surah-card-name,
    body.light-theme .surah-card-name-icon,
    body.light-theme .surah-list-tabs button.active {
      color: #212121
    }

    body.light-theme .ayah-view-container,
    body.light-theme .content-view-container,
    body.light-theme .search-result-item,
    body.light-theme .search-results,
    body.light-theme .settings-sidebar,
    body.light-theme .sidebar,
    body.light-theme .surah-info {
      background-color: #fff;
      color: #212121;
      box-shadow: 0 4px 8px rgba(0, 0, 0, .1)
    }

    body.light-theme .ayah-container-full-surah,
    body.light-theme .surah-card,
    body.light-theme .toggle-button {
      background-color: #ffffff;
      border: 1px solid #e0e0e0;
      color: #212121;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
    }

    body.light-theme .ayah-container-full-surah:hover,
    body.light-theme .surah-card:hover {
      background-color: #f1f3f4;
      transform: translateY(-2px);
      border-radius: 12px;
    }

    body.light-theme .ayah-number,
    body.light-theme .surah-card-number {
      background-color: #c9c9c9;
      border-color: #a3a3a3;
      color: #212121
    }

    body.light-theme .search-container .search-icon,
    body.light-theme .search-result-info,
    body.light-theme .settings-sidebar label,
    body.light-theme .sidebar label,
    body.light-theme .sidebar select,
    body.light-theme .surah-card-info,
    body.light-theme .surah-list-tabs button,
    body.light-theme .surah-sort-control button,
    body.light-theme .tafsir-block,
    body.light-theme .translation-block {
      color: #666
    }

    body.light-theme .settings-sidebar select,
    body.light-theme .sidebar select {
      background-color: #e8e8e8;
      color: #333;
      border-color: #ccc
    }

    body.light-theme .juz-header,
    body.light-theme .sidebar-header,
    body.light-theme .surah-list-controls {
      border-bottom-color: #ccc
    }

    body.light-theme .search-container input[type=text],
    body.light-theme .search-lang-selector select {
      background: rgba(255, 255, 255, .5);
      color: #212121;
      box-shadow: 0 2px 6px rgba(0, 0, 0, .1)
    }

    body.light-theme .search-container input[type=text]::placeholder {
      color: #666
    }

    body.light-theme .chat-bubble.bot {
      background: rgba(26, 115, 232, 0.1);
      color: #212121;
      border-color: rgba(26, 115, 232, 0.3);
    }

    body.light-theme .chat-quick-btns button {
      background: rgba(0, 0, 0, 0.05);
      border: 1px solid rgba(0, 0, 0, 0.1);
      color: #333;
    }

    body.light-theme .chat-input-area input {
      background: rgba(0, 0, 0, 0.05);
      border-color: rgba(0, 0, 0, 0.1);
      color: #212121;
    }

    body.light-theme .surah-header-premium h2 {
      color: #212121 !important;
    }

    .prayer-times-section {
      background: var(--card-bg);
      border: 1px solid var(--border-color);
      box-shadow: var(--shadow);
      border-radius: 24px;
      padding: 25px;
      margin: 20px auto;
    }

    .prayer-time-row {
      background: var(--input-bg);
      border: 1px solid transparent;
      border-radius: 12px;
      padding: 12px;
    }

    body.light-theme .prayer-time {
      color: #212121;
    }

    body.light-theme .prayer-name {
      color: #666;
    }

    body.light-theme .prayer-header h3 {
      color: #1a73e8;
    }

    body.light-theme .prayer-time-row.active {
      background: rgba(26, 115, 232, 0.1);
      border-color: #1a73e8;
    }

    body.light-theme #qibla-direction {
      color: #555 !important;
    }

    body.light-theme .search-container input[type=text]:focus {
      background: rgba(255, 255, 255, .8);
      box-shadow: 0 0 0 2px rgba(0, 0, 0, .3), 0 0 10px rgba(0, 0, 0, .2)
    }

    #main-play-btn,
    .font-select-buttons button.active,
    body.light-theme #main-play-btn,
    body.light-theme .font-select-buttons button.active,
    body.light-theme .highlight,
    body.light-theme .nav-button,
    body.light-theme .theme-select-buttons button.active,
    body.light-theme .bottom-nav {
      background-color: #ffffff;
      border-top-color: #e0e0e0;
    }

    body.light-theme .bottom-nav-item {
      color: #444;
    }

    body.light-theme .bottom-nav-item.active {
      color: #1a73e8;
    }

    body.sepia-light-theme {
      background-color: #f4e8d1;
      color: #5b4636
    }

    body.sepia-light-theme .audio-player-container,
    body.sepia-light-theme .header,
    body.sepia-light-theme .player-settings-popup {
      background-color: #e9dec9;
      color: #5b4636;
      box-shadow: 0 2px 5px rgba(0, 0, 0, .1)
    }

    body.sepia-light-theme .ayah-block,
    body.sepia-light-theme .header h1,
    body.sepia-light-theme .header-btn,
    body.sepia-light-theme .info-link,
    body.sepia-light-theme .juz-header,
    body.sepia-light-theme .player-settings-back-btn,
    body.sepia-light-theme .settings-sidebar label,
    body.sepia-light-theme .settings-toggle-btn i,
    body.sepia-light-theme .sidebar label,
    body.sepia-light-theme .surah-card-name,
    body.sepia-light-theme .surah-card-name-icon,
    body.sepia-light-theme .surah-list-tabs button.active {
      color: #5b4636
    }

    body.sepia-light-theme .burger-menu-btn .burger-line {
      background-color: #5b4636
    }

    body.sepia-light-theme .ayah-view-container,
    body.sepia-light-theme .content-view-container,
    body.sepia-light-theme .search-result-item,
    body.sepia-light-theme .search-results,
    body.sepia-light-theme .settings-sidebar,
    body.sepia-light-theme .sidebar,
    body.sepia-light-theme .surah-info {
      background-color: #f0e6d6;
      color: #5b4636;
      box-shadow: 0 4px 8px rgba(0, 0, 0, .1)
    }

    body.sepia-light-theme .ayah-container-full-surah,
    body.sepia-light-theme .font-select-buttons button,
    body.sepia-light-theme .search-lang-selector select,
    body.sepia-light-theme .sidebar select,
    body.sepia-light-theme .surah-card,
    body.sepia-light-theme .theme-select-buttons button,
    body.sepia-light-theme .toggle-button {
      background-color: #e9dec9;
      color: #5b4636;
      border-color: #d3c4a4
    }

    body.sepia-light-theme .ayah-container-full-surah:hover,
    body.sepia-light-theme .progress-bar-container,
    body.sepia-light-theme .surah-card:hover,
    body.sepia-light-theme .volume-container input[type=range] {
      background-color: #d3c4a4;
      border-radius: 12px;
    }

    body.sepia-light-theme .ayah-number,
    body.sepia-light-theme .surah-card-number {
      background-color: #d3c4a4;
      border-color: #a39484;
      color: #5b4636
    }

    body.sepia-light-theme .sidebar-header,
    body.sepia-light-theme .surah-list-controls {
      border-bottom-color: #d3c4a4
    }

    body.sepia-light-theme .surah-card-info,
    body.sepia-light-theme .surah-list-tabs button,
    body.sepia-light-theme .surah-sort-control button {
      color: #8c7b6c
    }

    body.sepia-light-theme .font-select-buttons button.active,
    body.sepia-light-theme .player-controls button,
    body.sepia-light-theme .player-controls-collapsed button,
    body.sepia-light-theme .progress-bar,
    body.sepia-light-theme .theme-select-buttons button.active,
    body.sepia-light-theme .volume-container input[type=range]::-webkit-slider-thumb {
      background-color: #8c7b6c;
      color: #f4e8d1
    }

    body.sepia-light-theme .player-settings-btn {
      background-color: transparent;
      color: #5b4636
    }

    body.sepia-light-theme .player-controls button#play-pause-btn-audio {
      background-color: #c8a98f
    }

    body.sepia-light-theme .info-link:hover {
      background-color: #e9dec9
    }

    body.sepia-light-theme .chat-bubble.bot {
      background: rgba(140, 123, 108, 0.15);
      color: #5b4636;
      border-color: rgba(140, 123, 108, 0.3);
    }

    body.sepia-light-theme .chat-quick-btns button {
      background: rgba(91, 70, 54, 0.08);
      border: 1px solid rgba(91, 70, 54, 0.15);
      color: #5b4636;
    }

    body.sepia-light-theme .chat-input-area input {
      background: rgba(91, 70, 54, 0.1);
      border-color: rgba(91, 70, 54, 0.2);
      color: #5b4636;
    }

    body.sepia-light-theme .surah-header-premium h2,
    body.sepia-light-theme .bottom-nav {
      background-color: #e9dec9;
      border-top-color: #d3c4a4;
    }

    body.sepia-light-theme .bottom-nav-item {
      color: #8c7b6c;
    }

    body.sepia-light-theme .bottom-nav-item.active {
      color: #5b4636;
    }

    body.sepia-dark-theme {
      background-color: #2a241c;
      color: #d1c5b4
    }

    body.sepia-dark-theme .audio-player-container,
    body.sepia-dark-theme .header,
    body.sepia-dark-theme .player-settings-popup,
    body.sepia-dark-theme .bottom-nav {
      background-color: #3e3529;
      color: #d1c5b4;
      box-shadow: 0 2px 5px rgba(0, 0, 0, .3);
      border-top-color: #4a4032;
    }

    body.sepia-dark-theme .bottom-nav-item {
      color: #a39484;
    }

    body.sepia-dark-theme .bottom-nav-item.active {
      color: #d1c5b4;
    }


    .mobile-settings-view {
      display: none;
      padding: 15px;
      animation: slideUpView 0.35s cubic-bezier(0.4, 0, 0.2, 1);
      backdrop-filter: blur(24px) saturate(180%);
      -webkit-backdrop-filter: blur(24px) saturate(180%);
      border: 1px solid rgba(255, 255, 255, 0.12);
      border-radius: 24px;
      padding: 24px 18px;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
      width: calc(100% - 20px) !important;
      max-width: 470px;
      z-index: 1050;
    }


    .compact-mode .ayah-container-full-surah {
      display: inline !important;
      padding: 0 !important;
      margin: 0 !important;
      background: none !important;
      border: none !important;
      box-shadow: none !important;
      line-height: 2 !important;
      vertical-align: middle;
    }

    .compact-mode .ayah-block {
      display: inline !important;
      font-size: 1.25em;
    }

    .compact-mode .ayah-number {
      display: inline-flex !important;
      margin: 0 5px !important;
      vertical-align: middle;
      font-size: 0.8em;
      opacity: 0.7;
    }

    .compact-mode .copy-btn {
      display: none !important;
    }

    #mobile-salah-view {
      width: 100% !important;
      max-width: 100% !important;
      box-sizing: border-box !important;
      overflow-x: hidden !important;
    }

    /* Light Mode Visibility Fixes */
    body.light-theme {
      color: #212121 !important;
    }

    body.light-theme .surah-card {
      color: #212121 !important;
    }

    body.light-theme .surah-card-name {
      color: #212121 !important;
    }

    body.light-theme #logo-calligraphy {
      color: #212121 !important;
    }

    /* Optimized Surah Card Hover */
    .surah-card:hover {
      box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
    }

    @media (max-width: 768px) {
      .settings-sidebar {
        display: none !important;
      }
    }

    @media (min-width: 769px) {
      .mobile-settings-view {
        display: none !important;
      }
    }

    body.sepia-dark-theme .ayah-block,
    body.sepia-dark-theme .header h1,
    body.sepia-dark-theme .header-btn,
    body.sepia-dark-theme .info-link,
    body.sepia-dark-theme .juz-header,
    body.sepia-dark-theme .settings-sidebar label,
    body.sepia-dark-theme .settings-toggle-btn i,
    body.sepia-dark-theme .sidebar label,
    body.sepia-dark-theme .surah-card-name,
    body.sepia-dark-theme .surah-card-name-icon,
    body.sepia-dark-theme .surah-list-tabs button.active {
      color: #d1c5b4
    }

    body.sepia-dark-theme .burger-menu-btn .burger-line {
      background-color: #d1c5b4
    }

    body.sepia-dark-theme .ayah-view-container,
    body.sepia-dark-theme .content-view-container,
    body.sepia-dark-theme .search-result-item,
    body.sepia-dark-theme .search-results,
    body.sepia-dark-theme .settings-sidebar,
    body.sepia-dark-theme .sidebar,
    body.sepia-dark-theme .surah-info {
      background-color: #332b21;
      color: #d1c5b4;
      box-shadow: 0 4px 8px rgba(0, 0, 0, .3)
    }

    body.sepia-dark-theme .ayah-container-full-surah,
    body.sepia-dark-theme .font-select-buttons button,
    body.sepia-dark-theme .search-lang-selector select,
    body.sepia-dark-theme .sidebar select,
    body.sepia-dark-theme .surah-card,
    body.sepia-dark-theme .theme-select-buttons button,
    body.sepia-dark-theme .toggle-button {
      background-color: #4a4032;
      color: #d1c5b4;
      border-color: #635442
    }

    body.sepia-dark-theme .ayah-container-full-surah:hover,
    body.sepia-dark-theme .progress-bar-container,
    body.sepia-dark-theme .surah-card:hover,
    body.sepia-dark-theme .volume-container input[type=range] {
      background-color: #635442
    }

    body.sepia-dark-theme .ayah-number,
    body.sepia-dark-theme .surah-card-number {
      background-color: #635442;
      border-color: #8c7b6c;
      color: #d1c5b4
    }

    body.sepia-dark-theme .sidebar-header,
    body.sepia-dark-theme .surah-list-controls {
      border-bottom-color: #635442
    }

    body.sepia-dark-theme .surah-card-info,
    body.sepia-dark-theme .surah-list-tabs button,
    body.sepia-dark-theme .surah-sort-control button {
      color: #a39484
    }

    body.sepia-dark-theme .font-select-buttons button.active,
    body.sepia-dark-theme .player-controls button,
    body.sepia-dark-theme .player-controls-collapsed button,
    body.sepia-dark-theme .progress-bar,
    body.sepia-dark-theme .theme-select-buttons button.active,
    body.sepia-dark-theme .volume-container input[type=range]::-webkit-slider-thumb {
      background-color: #c8a98f;
      color: #3e3529
    }

    body.sepia-dark-theme .player-settings-btn {
      background-color: transparent;
      color: #d1c5b4
    }

    body.sepia-dark-theme .player-controls button#play-pause-btn-audio {
      background-color: #a39484
    }

    body.sepia-dark-theme .info-link:hover {
      background-color: #4a4032
    }

    body.light-theme .player-settings-back-btn,
    body.sepia-light-theme .player-settings-back-btn {
      background: 0 0;
      border-radius: 50%;
      width: 32px;
      height: 32px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      transition: background-color .2s, color .2s
    }

    body.light-theme .player-settings-back-btn:hover {
      background-color: #212121;
      color: #fff
    }

    body.sepia-light-theme .player-settings-back-btn:hover {
      background-color: #5b4636;
      color: #f4e8d1
    }

    /* 1. Wrapper for positioning and overflow control */
    /* 1. OPT-IN for customizable select (required in some browsers) */
    /* This enables the new customizable behavior */
    .custom-select-options {
      /* Remove default browser styling for the closed select box */
      -webkit-appearance: none;
      -moz-appearance: none;
      appearance: none;

      /* The new property to enable option customization (Chrome/Edge only for now) */
      @supports (appearance: base-select) {

        &,
        &::picker(select) {
          appearance: base-select;
        }
      }

      /* Basic styling for the select box itself (not the options list) */
      border: 1px solid #ccc;
      padding: 10px;
    }

    /* 2. Styling the entire dropdown list/picker box */
    /* ::picker(select) targets the container that holds all the options when open */
    .custom-select-options::picker(select) {
      background-color: #f8f8f8;
      border: 2px solid #007bff;
      border-radius: 5px;
      /* You may need more properties like padding or shadow here */
    }

    /* 3. Styling the individual <option> elements */
    /* ::list-item targets the individual option rows */
    .custom-select-options option::list-item,
    .custom-select-options ::list-item {
      /* Fallback for the options inside the picker (if not using ::list-item) */
      padding: 10px 15px;
      background-color: #fff;
      color: #333;
      margin-bottom: 2px;
      border-bottom: 1px solid #eee;
    }

    /* 4. Styling the SELECTED option (in the dropdown list) */
    /* The :checked pseudo-class targets the currently selected option in the list */
    .custom-select-options :checked {
      background-color: #007bff;
      color: white;
      font-weight: bold;
    }

    /* 5. Styling the checkmark that usually appears on the selected option */
    /* Use this to hide the default checkmark and use custom styling */
    .custom-select-options ::checkmark {
      display: none;
    }

    /* Design the scrollbar thumb to match the active theme */
    ::-webkit-scrollbar {
      width: 8px;
      height: 8px;
    }

    ::-webkit-scrollbar-track {
      background: rgba(0, 0, 0, 0.1);
    }

    ::-webkit-scrollbar-thumb {
      background: #2c2c2c;
      border-radius: 10px;
    }

    body.dark-theme::-webkit-scrollbar-thumb {
      background: #d4af37;
      /* Gold */
    }

    body.sepia-light-theme::-webkit-scrollbar-thumb {
      background: #8c7b6c;
      /* Wood Brown */
    }

    body.sepia-dark-theme::-webkit-scrollbar-thumb {
      background: #c8a98f;
    }

    ::-webkit-scrollbar-thumb:hover {
      background: #555;
    }

    /* Styles the corner where horizontal and vertical scrollbars meet */
    ::-webkit-scrollbar-corner {
      background: #ccc;
    }

    @font-face {
      font-family: kitab;
      font-display: swap;
      src: local("kitab"), url("/fonts/kitab.woff2") format("woff2"),
        url("/fonts/Kitab-Regular.ttf") format("truetype")
    }

    @font-face {
      font-family: Uthmani;
      font-display: swap;
      src: url('/fonts/uthmanifont.ttf') format('truetype');
      src: url('/fonts/uthmanifont.woff2') format('woff2')
    }

    @font-face {
      font-family: sfPro;
      font-display: swap;
      src: url('/fonts/sfpro.ttf') format('truetype');
      src: url('/fonts/sfpro.woff2') format('woff2')
    }

    @font-face {
      font-family: sfArabic;
      font-display: swap;
      src: url('/fonts/sfarabic.ttf') format('truetype');
      src: url('/fonts/sfarabic.woff2') format('woff2')
    }

    body[dir=rtl] {
      font-family: sfArabic, sfPro, sans-serif
    }

    .header {
      position: fixed;
      top: 0;
      left: 0;
      right: 0;
      height: 70px;
      padding: 0 20px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      background: #212121;
      z-index: 1000;
      transition: transform 0.3s ease, background-color 0.3s ease;
      border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    .header.header-hidden {
      transform: translateY(-100%);
    }

    .header:active {
      transform: scale(.99)
    }

    .header-left {
      display: flex;
      align-items: center;
      gap: 15px;
    }

    .header-right {
      display: flex;
      align-items: center;
      gap: 15px
    }

    .logo-calligraphy {
      font-family: 'Amiri', serif;
      font-size: 24px;
      font-weight: 700;
      background: linear-gradient(135deg, #d4af37 0%, #f9f295 50%, #d4af37 100%);
      -webkit-background-clip: text;
      background-clip: text;
      -webkit-text-fill-color: transparent;
      text-shadow: var(--shadow);
      letter-spacing: 1px;
      display: flex;
      align-items: center;
      gap: 8px;
      color: var(--text-color);
    }

    body.light-theme .logo-calligraphy,
    body.sepia-light-theme .logo-calligraphy {
      -webkit-text-fill-color: var(--text-color);
      background: none;
    }

    .logo-calligraphy i {
      font-size: 26px;
      color: #d4af37;
    }

    .headtitle {
      margin: 0;
      font-size: 18px;
      font-family: 'Inter', sans-serif;
      font-weight: 400;
      color: #a3a3a3;
      display: none;
      /* Hide old title */
    }

    .burger-menu-btn,
    .header-btn {
      background: 0 0;
      border: none;
      color: #d8d8d8;
      font-size: 24px;
      cursor: pointer;
      transition: transform .3s
    }

    .burger-menu-btn.open .burger-line:first-child {
      transform: translateY(8px) rotate(45deg)
    }

    .burger-menu-btn.open .burger-line:nth-child(2) {
      opacity: 0
    }

    .burger-menu-btn.open .burger-line:nth-child(3) {
      transform: translateY(-8px) rotate(-45deg)
    }

    .burger-menu-btn .burger-line {
      width: 30px;
      height: 3px;
      background-color: #d8d8d8;
      margin: 5px 0;
      transition: .4s;
      border-radius: 2px
    }

    #open-settings-btn:hover,
    .ayah-container-full-surah:hover,
    .info-link:hover,
    .player-settings-item:hover,
    .search-result-item:hover {
      background-color: var(--card-bg-hover)
    }

    .settings-toggle-btn {
      position: relative;
      width: 30px;
      height: 30px
    }

    .settings-toggle-btn i {
      position: absolute;
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      transition: opacity .3s, transform .3s;
      font-size: 22px
    }

    .settings-toggle-btn .close-icon {
      opacity: 0;
      transform: translate(-50%, -50%) rotate(-90deg)
    }

    .settings-toggle-btn.open .open-icon {
      opacity: 0;
      transform: translate(-50%, -50%) rotate(90deg)
    }

    .settings-toggle-btn.open .close-icon {
      opacity: 1;
      transform: translate(-50%, -50%) rotate(0)
    }

    .controls-container {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      align-items: center;
      gap: 10px;
      max-width: 900px;
      margin: 10px auto;
      padding: 0 20px;
      direction: rtl
    }

    .hide {
      display: none !important
    }

    #open-settings-btn {
      background-color: #2c2c2c;
      border: 1px solid #4a4a4a;
      color: #a3a3a3;
      font-size: 20px;
      padding: 12px 20px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      direction: ltr;
      transition: background-color .3s, border-color .3s, box-shadow .3s, transform .2s
    }

    #open-settings-btn:hover {
      border-color: #666;
      box-shadow: 0 4px 10px rgba(0, 0, 0, .3);
      transform: translateY(-2px)
    }

    .main-container {
      padding-top: 100px;
      max-width: 900px;
      margin: auto;
      min-height: 100vh;
    }

    .settings-sidebar,
    .sidebar {
      position: fixed;
      top: 0;
      width: 340px;
      height: 100%;
      background-color: #2c2c2c;
      transition: transform .4s cubic-bezier(.785, .135, .15, .86);
      padding: 20px;
      z-index: 200;
      display: flex;
      flex-direction: column
    }

    .sidebar {
      left: 0;
      border-left: 1px solid #444;
      transform: translateX(-100%);
      box-shadow: 4px 0 8px rgba(0, 0, 0, .5)
    }

    .settings-sidebar.open,
    .sidebar.open {
      transform: translateX(0)
    }

    .settings-sidebar {
      right: 0;
      border-right: 1px solid #444;
      transform: translateX(100%);
      box-shadow: -4px 0 8px rgba(0, 0, 0, .5)
    }

    .sidebar-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 10px;
      border-bottom: 1px solid #444;
      direction: rtl
    }

    .sidebar-content,
    .sidebar-item {
      flex-direction: column;
      display: flex
    }

    .sidebar-header h2 {
      margin: 0;
      font-size: 18px;
      text-align: center
    }

    #close-info-btn,
    #close-settings-btn,
    #close-sidebar-btn {
      background: 0 0;
      border: none;
      color: #d8d8d8;
      font-size: 24px;
      cursor: pointer;
      padding: 0;
      line-height: 1
    }

    .sidebar-content {
      gap: 0;
      text-align: right;
      flex-grow: 1;
      overflow-y: auto
    }

    .settings-sidebar label,
    .sidebar label {
      display: block;
      margin-bottom: 8px;
      font-size: 16px;
      color: #d8d8d8;
      font-weight: 700
    }

    .settings-sidebar select,
    .sidebar select,
    .custom-select-options {
      width: 100%;
      padding: 12px 15px;
      background-color: var(--input-bg);
      color: var(--text-color);
      border: 1px solid var(--border-color);
      border-radius: 12px;
      -webkit-appearance: none;
      -moz-appearance: none;
      appearance: none;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='%23888' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: left 12px center;
      background-size: 16px;
      text-align: right;
      direction: rtl;
      transition: all 0.3s ease;
      cursor: pointer;
      font-size: 15px;
    }

    .settings-sidebar select:focus,
    .sidebar select:focus,
    .custom-select-options:focus {
      outline: none;
      border-color: #1a73e8;
      background-color: rgba(64, 64, 64, 0.9);
      box-shadow: 0 0 0 4px rgba(26, 115, 232, 0.2);
    }

    .info-links {
      display: flex;
      flex-direction: column;
      gap: 0
    }

    .audio-player-container.collapsed .audio-player-header {
      margin-bottom: 0;
      flex-grow: 1
    }

    .audio-player-container.collapsed .player-header-controls,
    .player-header-controls {
      display: flex;
      align-items: center
    }

    #surah-audio,
    .audio-player-container.collapsed .player-controls,
    .audio-player-container.collapsed .player-header-controls #close-player-btn,
    .audio-player-container.collapsed .player-header-controls #player-settings-btn,
    .audio-player-container.collapsed .progress-bar-container,
    .audio-player-container.collapsed .time-labels,
    .audio-player-container.collapsed .volume-container {
      display: none
    }

    .info-link {
      color: #d8d8d8;
      text-decoration: none;
      font-size: 16px;
      padding: 12px 10px;
      border-radius: 8px;
      transition: background-color .3s;
      text-align: right;
      display: flex;
      align-items: center;
      gap: 15px
    }

    .ayah-block,
    .ayah-block.bismillah:hover,
    .surah-list-tabs button.active {
      color: #e5e5e5
    }

    .info-link i {
      font-size: 20px;
      width: 25px;
      text-align: center
    }

    .info-links hr {
      border: 0;
      border-top: 1px solid #444;
      margin: 8px 0
    }

    #clickable-ayahs-container,
    .search-results,
    .surah-info {
      background-color: #242424;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, .3)
    }

    #audio-controls {
      margin-top: 30px;
      text-align: center
    }

    .search-results,
    .surah-info {
      padding: 40px;
      text-align: right;
      line-height: 2.5;
      margin: 50px auto
    }

    #full-surah-container {
      max-width: 900px;
      margin: 50px auto;
      padding: 0 20px;
      display: flex;
      justify-content: center
    }


    #clickable-ayahs-container {
      width: 100%;
      display: flex;
      flex-direction: column;
      gap: 15px;
      padding: 30px
    }

    .ayah-container-full-surah {
      cursor: pointer;
      transition: background-color .2s;
      padding: 15px;
      border-radius: 8px;
      background-color: #2c2c2c;
      box-shadow: 0 2px 4px rgba(0, 0, 0, .2);
      min-width: 250px;
      flex: 1 1 auto
    }


    .ayah-block {
      font-size: 38px;
      display: inline;
      font-family: kitab, serif
    }

    .tafsir-block,
    .translation-block {
      margin-top: 10px;
      font-size: 16px;
      color: #a3a3a3;
      line-height: 1.8;
      display: block
    }


    .ayah-block:hover {
      color: #1a73e8
    }

    .ayah-block.bismillah {
      display: block;
      font-size: 44px;
      text-align: center;
      margin-bottom: 20px;
      cursor: default
    }

    .ayah-number::after,
    .ayah-number::before {
      content: "﴾";
      font-size: 27px;
      color: #8c8c8c;
      z-index: -1;
      position: absolute;
      top: 50%
    }

    .translation-block {
      margin-bottom: 20px;
      border-right: 2px solid #555;
      padding-right: 10px;
      direction: ltr;
      text-align: left
    }

    .tafsir-block {
      border-left: 2px solid #555;
      padding-left: 10px;
      direction: rtl;
      text-align: right
    }

    .ayah-number {
      font-family: kitab, serif;
      font-size: 32px;
      background-color: #3d3d3d;
      border: 2px solid #a3a3a3;
      color: #d8d8d8;
      border-radius: 50%;
      display: inline-flex;
      justify-content: center;
      align-items: center;
      position: relative;
      width: 50px;
      height: 50px;
      margin: 0 15px;
      vertical-align: middle;
      z-index: 10
    }

    .ayah-number::before {
      transform: translateY(-50%);
      left: 0
    }

    .ayah-number::after {
      transform: translateY(-50%) scaleX(-1);
      right: 0
    }

    .play-button-container {
      display: flex;
      justify-content: center;
      margin-top: 20px
    }

    .play-button {
      background-color: #1a73e8;
      color: #fff;
      border: none;
      padding: 10px 20px;
      border-radius: 8px;
      font-size: 18px;
      font-weight: 700;
      cursor: pointer;
      box-shadow: 0 4px 8px rgba(0, 0, 0, .2);
      transition: transform .2s, background-color .2s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      direction: rtl
    }

    .player-controls button,
    .player-controls-collapsed button {
      border: none;
      color: #fff;
      display: flex;
      box-shadow: 0 2px 5px rgba(0, 0, 0, .2);
      transition: transform .2s, background-color .3s;
      cursor: pointer
    }

    .play-button:hover,
    .search-container #search-button:hover {
      background-color: #1562c5;
      transform: scale(1.05)
    }

    .play-button.playing,
    .player-controls button {
      background-color: #49baa5
    }

    .audio-player-container {
      position: fixed;
      bottom: 20px;
      left: 50%;
      transform: translateX(-50%) translateY(120%);
      width: 90%;
      max-width: 800px;
      background: rgba(44, 62, 80, 0.85);
      backdrop-filter: blur(20px) saturate(180%);
      -webkit-backdrop-filter: blur(20px) saturate(180%);
      color: #ecf0f1;
      padding: 15px 25px;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
      border-radius: 24px;
      display: flex;
      flex-direction: column;
      align-items: center;
      direction: ltr;
      transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275), background-color 0.3s;
      z-index: 1000;
      border: 1px solid rgba(255, 255, 255, 0.1);
    }

    .audio-player-container.show {
      transform: translateX(-50%) translateY(0);
    }

    .audio-player-container.collapsed {
      max-height: 60px;
      overflow: hidden;
      flex-direction: row;
      justify-content: space-between;
      align-items: center;
      padding: 15px 20px;
      transition: max-height .3s ease-in-out
    }

    .audio-player-container.collapsed .player-controls-collapsed {
      display: flex;
      align-items: center;
      gap: 10px
    }

    .audio-player-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      width: 100%;
      margin-bottom: 10px
    }

    .audio-player-title {
      font-size: 16px;
      font-weight: 700;
      text-align: left;
      flex-grow: 1;
      direction: rtl;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis
    }

    .player-controls {
      display: flex;
      align-items: center;
      gap: 20px;
      margin-bottom: 10px
    }

    .player-controls-collapsed {
      display: none;
      margin-right: auto
    }

    .player-controls button {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      font-size: 24px;
      justify-content: center;
      align-items: center;
      background-color: var(--accent-color);
      color: white;
    }

    .player-controls button:hover,
    .player-controls-collapsed button:hover {
      transform: scale(1.1)
    }

    .player-controls button#play-pause-btn-audio {
      background-color: #e74c3c
    }

    .player-controls-collapsed button {
      background-color: #49baa5;
      font-size: 16px;
      width: 35px;
      height: 35px;
      border-radius: 50%;
      justify-content: center;
      align-items: center
    }

    .surah-list-controls,
    .time-labels {
      display: flex;
      justify-content: space-between
    }

    .header-btn,
    .player-settings-btn {
      background: 0 0;
      border: none;
      color: #d8d8d8;
      font-size: 18px;
      cursor: pointer;
      line-height: 1;
      padding: 5px;
      transition: color .3s
    }

    .progress-bar,
    .progress-bar-container,
    .volume-container input[type=range] {
      border-radius: 4px;
      transition: background-color .3s
    }

    .progress-bar-container {
      width: 100%;
      height: 8px;
      background-color: #34495e;
      cursor: pointer
    }

    .progress-bar {
      height: 100%;
      background-color: #e74c3c;
      width: 0%
    }

    #back-to-surah-btn,
    .search-container #search-button,
    .surah-card {
      transition: background-color .3s, transform .2s
    }

    .time-labels {
      width: 100%;
      font-size: 12px;
      margin-top: 5px;
      color: var(--text-color);
    }

    .volume-container {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 10px;
      width: 100%
    }

    .volume-container input[type=range] {
      -webkit-appearance: none;
      appearance: none;
      width: 100px;
      height: 8px;
      background: #34495e;
      outline: 0
    }

    .volume-container input[type=range]::-webkit-slider-thumb {
      -webkit-appearance: none;
      appearance: none;
      width: 16px;
      height: 16px;
      background: #e74c3c;
      cursor: pointer;
      border-radius: 50%;
      transition: background-color .3s
    }

    .surah-list-tabs button,
    .surah-sort-control button {
      background: 0 0;
      border: none;
      color: #a3a3a3;
      cursor: pointer
    }

    .surah-list-controls {
      align-items: center;
      padding: 10px 20px;
      border-bottom: 1px solid #444;
      margin-bottom: 20px
    }

    .juz-container,
    .surah-buttons-container {
      margin: 20px auto;
      padding: 0 20px;
      max-width: 900px
    }

    .surah-list-tabs button {
      font-size: 16px;
      padding: 10px 15px;
      position: relative;
      transition: color .3s
    }

    .search-container input[type=text],
    .search-lang-selector select {
      box-shadow: 0 2px 6px rgba(0, 0, 0, .15);
      height: 50px;
      outline: 0;
      transition: .3s
    }

    .surah-list-tabs button.active::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 0;
      right: 0;
      height: 2px;
      background-color: #1a73e8
    }

    .surah-sort-control button {
      font-size: 14px
    }

    .juz-header h3,
    .player-settings-actions button i {
      font-size: 22px
    }

    .surah-buttons-container {
      display: grid;
      gap: 15px
    }

    .juz-map-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(60px, 1fr));
      gap: 15px;
      margin: 20px 0;
      padding: 20px;
      background: rgba(255, 255, 255, 0.05);
      border-radius: 12px;
    }

    .juz-map-item {
      aspect-ratio: 1/1;
      display: flex;
      align-items: center;
      justify-content: center;
      background-color: #383838;
      border: 1px solid #4a4a4a;
      color: #fff;
      font-weight: bold;
      font-size: 18px;
      border-radius: 50% !important;
      cursor: pointer;
      transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    }

    .juz-map-item:hover {
      background-color: #1a73e8;
      border-color: #4285f4;
      transform: scale(1.1);
      box-shadow: 0 0 15px rgba(26, 115, 232, 0.5);
    }

    .juz-map-item.active {
      background-color: #1a73e8;
      border-color: #4285f4;
    }

    .juz-section {
      margin-top: 30px;
    }

    .breadcrumbs {
      display: flex;
      align-items: center;
      gap: 10px;
      margin: 10px 0 20px;
      padding: 5px 10px;
      font-size: 14px;
      color: #a3a3a3;
      list-style: none;
      background: rgba(255, 255, 255, 0.05);
      border-radius: 12px;
      width: fit-content;
    }

    .breadcrumbs li:not(:last-child)::after {
      content: "/";
      margin-left: 10px;
      color: #555;
    }

    .breadcrumbs li {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .breadcrumbs li:not(:last-child)::after {
      content: '>';
      font-size: 12px;
      opacity: 0.5;
    }

    .breadcrumbs a {
      color: #1a73e8;
      text-decoration: none;
      transition: color 0.3s;
    }

    .breadcrumbs a:hover {
      color: #4285f4;
      text-decoration: underline;
    }

    .breadcrumbs li:last-child {
      color: #d8d8d8;
      font-weight: bold;
    }

    .juz-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding-bottom: 10px;
      margin-bottom: 20px;
      border-bottom: 1px solid #4a4a4a;
      color: #e5e5e5
    }

    .juz-header h3 {
      margin: 0
    }

    .juz-surah-cards {
      display: grid;
      gap: 15px
    }

    .surah-card-container {
      perspective: 1000px;
      height: 120px;
      margin-bottom: 20px;
    }

    .surah-card {
      position: relative;
      width: 100%;
      height: 100%;
      transition: transform 0.6s cubic-bezier(0.4, 0, 0.2, 1);
      transform-style: preserve-3d;
      border: none !important;
      background: none !important;
      padding: 0 !important;
      will-change: transform;
    }

    .surah-card:hover {
      transform: rotateY(180deg);
      background-color: var(--card-bg-hover) !important;
    }

    .surah-card-front,
    .surah-card-back {
      position: absolute;
      width: 100%;
      height: 100%;
      backface-visibility: hidden;
      border-radius: 16px;
      border: 1px solid rgba(255, 255, 255, 0.1);
      display: flex;
      align-items: center;
      padding: 15px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
    }

    .surah-card-front {
      background: var(--card-bg);
      color: var(--text-color);
    }

    .surah-card-back {
      background-color: #1a73e8;
      color: white;
      transform: rotateY(180deg);
      flex-direction: column;
      justify-content: center;
      text-align: center;
    }

    .surah-card-back h4 {
      margin: 0;
      font-size: 16px;
    }

    .surah-card-back p {
      margin: 5px 0 0;
      font-size: 12px;
      opacity: 0.9;
    }

    .surah-card-number {
      background-color: #3d3d3d;
      border-radius: 50%;
      width: 40px;
      height: 40px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 16px;
      font-weight: 700;
      color: #d8d8d8;
      flex-shrink: 0
    }

    .surah-card-details {
      flex-grow: 1;
      margin: 0 15px;
      text-align: right
    }

    .surah-card-name {
      font-size: 20px;
      font-weight: 700;
      color: #e5e5e5;
      margin: 0 0 5px
    }

    .surah-card-info {
      font-size: 14px;
      color: #a3a3a3;
      margin: 0
    }

    .surah-card-name-icon {
      font-family: Uthmani, kitab, serif;
      font-size: 28px;
      color: silver
    }

    .search-container {
      display: flex;
      justify-content: center;
      align-items: center;
      flex-grow: 1;
      max-width: 600px;
      margin: 0 15px;
      gap: 10px;
      direction: rtl
    }

    .search-bar-wrapper {
      position: relative;
      flex-grow: 1
    }

    .ayah-container-full-surah.highlight,
    .ayah-highlight {
      border: 2px solid #1a73e8;
      box-shadow: 0 0 10px rgba(26, 115, 232, 0.5);
      background-color: rgba(26, 115, 232, 0.1);
      transform: scale(1.02);
      transition: all 0.3s ease;
      border-radius: 12px;
    }

    /* Premium Surah Header & Meta Pill */
    .surah-header-premium {
      background: linear-gradient(180deg, rgba(26, 115, 232, 0.05) 0%, transparent 100%);
      padding: 30px 20px;
      border-radius: 24px;
      margin-bottom: 5px;
    }

    .surah-meta-pill {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      align-items: center;
      gap: 8px;
    }

    /* Player Control Refinements */
    #play-pause-btn-audio {
      background: #1a73e8 !important;
      width: 64px !important;
      height: 64px !important;
      font-size: 28px !important;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .player-controls button {
      border: 1px solid rgba(255, 255, 255, 0.05) !important;
      transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    }

    .player-controls button:hover {
      background-color: #1a73e8 !important;
      transform: scale(1.1) translateY(-2px);
    }

    .progress-bar-container {
      background: rgba(255, 255, 255, 0.1) !important;
      height: 6px !important;
      border-radius: 10px !important;
      margin: 15px 0 5px 0 !important;
    }

    .progress-bar {
      background: #1a73e8 !important;
      border-radius: 10px !important;
    }

    /* High Contrast Theme Overrides */
    body.high-contrast-theme {
      background-color: #000 !important;
      color: #fff !important;
    }

    body.high-contrast-theme .surah-card,
    body.high-contrast-theme .ayah-container-full-surah,
    body.high-contrast-theme .player-container {
      background-color: #000 !important;
      border: 2px solid #fff !important;
      color: #fff !important;
    }

    body.high-contrast-theme a {
      color: #00ff00 !important;
      text-decoration: underline !important;
    }

    .search-container input[type=text] {
      width: 100%;
      padding: 8px 45px 8px 15px;
      border: none;
      border-radius: 9999px;
      background: rgba(43, 43, 43, .5);
      backdrop-filter: blur(8px);
      color: #d8d8d8;
      font-size: 15px;
      direction: rtl;
      text-align: right;
      height: 40px
    }

    .toggle-button.active,
    input:checked+.slider {
      background-color: #1a73e8
    }

    .search-container input[type=text]::placeholder {
      color: #a3a3a3;
      opacity: .7
    }

    .search-container input[type=text]:focus {
      background: rgba(43, 43, 43, .8);
      box-shadow: 0 0 0 2px rgba(255, 255, 255, .3), 0 0 10px rgba(255, 255, 255, .5)
    }

    .search-container .search-icon {
      position: absolute;
      top: 50%;
      left: 15px;
      transform: translateY(-50%);
      color: #a3a3a3;
      font-size: 18px;
      pointer-events: none
    }

    .search-container #search-button,
    .search-container #voice-search-btn {
      color: #fff;
      border: none;
      height: 40px;
      width: 40px;
      border-radius: 50%;
      font-size: 18px;
      cursor: pointer;
      display: flex;
      justify-content: center;
      align-items: center;
      box-shadow: 0 2px 6px rgba(0, 0, 0, .15);
      transition: background-color .3s, transform .2s;
      flex-shrink: 0
    }

    .search-container #search-button {
      background-color: #1a73e8
    }

    .search-container #voice-search-btn {
      background-color: #c8366b
    }

    .search-container #voice-search-btn:hover {
      background-color: #b32a5b;
      transform: scale(1.05)
    }

    .search-container #voice-search-btn.recording {
      background-color: #ff4d4d;
      animation: pulse 1.5s infinite
    }

    @keyframes pulse {
      0% {
        transform: scale(1);
        box-shadow: 0 0 0 0 rgba(255, 77, 77, 0.7);
      }

      70% {
        transform: scale(1.1);
        box-shadow: 0 0 0 10px rgba(255, 77, 77, 0);
      }

      100% {
        transform: scale(1);
        box-shadow: 0 0 0 0 rgba(255, 77, 77, 0);
      }
    }

    .search-lang-selector select {
      -webkit-appearance: none;
      -moz-appearance: none;
      appearance: none;
      background-color: rgba(43, 43, 43, .5);
      border: none;
      border-radius: 9999px;
      color: #d8d8d8;
      cursor: pointer;
      font-size: 14px;
      padding: 0 10px;
      height: 40px
    }

    .search-results-container {
      max-width: 900px;
      margin: auto;
      padding: 0 20px
    }

    .search-results-container p {
      text-align: center;
      color: #a3a3a3
    }

    .search-result-item {
      background-color: #2c2c2c;
      border: 1px solid #4a4a4a;
      border-radius: 8px;
      padding: 20px;
      margin-bottom: 15px;
      transition: background-color .2s;
      cursor: pointer
    }

    .search-result-ayah {
      font-size: 28px;
      font-family: kitab, serif;
      color: #e5e5e5;
      line-height: 1.8
    }

    .search-result-info {
      font-size: 14px;
      color: var(--text-color);
      opacity: 0.7;
      margin-top: 10px
    }

    .highlight {
      background-color: #49baa5;
      color: #000;
      padding: 2px 4px;
      border-radius: 4px
    }

    .single-ayah-tafsir-container {
      display: flex;
      flex-direction: row;
      gap: 20px;
      max-width: 900px;
      margin: 50px auto;
      padding: 0 20px;
      align-items: flex-start
    }

    .ayah-view-container,
    .content-view-container {
      background-color: #242424;
      border-radius: 10px;
      padding: 30px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, .3);
      flex: 1;
      width: 100%;
      direction: rtl
    }

    .ayah-view-container h3,
    .content-view-container h3 {
      margin-top: 0;
      margin-bottom: 20px;
      font-size: 20px;
      color: #a3a3a3;
      text-align: center
    }

    .content-text {
      line-height: 1.8;
      font-size: 18px
    }

    #back-to-surah-btn,
    .toggle-button {
      background-color: #383838;
      padding: 10px 20px;
      font-size: 16px;
      cursor: pointer
    }

    .content-view-container.ltr-content .content-text {
      direction: ltr;
      text-align: left
    }

    .content-view-container.rtl-content .content-text {
      direction: rtl;
      text-align: right
    }

    .toggle-buttons {
      display: flex;
      justify-content: center;
      gap: 10px;
      margin-bottom: 20px
    }

    .toggle-button {
      color: #d8d8d8;
      border: 1px solid #555;
      border-radius: 8px;
      transition: background-color .2s, border-color .2s
    }

    .slider,
    .slider:before {
      transition: .4s;
      position: absolute
    }

    .toggle-button.active {
      border-color: #1a73e8;
      color: #fff
    }

    .ayah-controls {
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 15px;
      margin-top: 20px
    }

    #back-to-surah-btn {
      color: #fff;
      border: 1px solid #555;
      border-radius: 8px;
      display: block;
      width: fit-content
    }

    #back-to-surah-btn:hover {
      background-color: #4a4a4a;
      transform: translateY(-2px)
    }

    .player-settings-row .switch,
    .sidebar-item-switch {
      display: flex;
      justify-content: space-between;
      align-items: center
    }

    .player-settings-row .switch {
      flex-grow: 0
    }

    .switch {
      position: relative;
      display: inline-block;
      width: 50px;
      height: 28px
    }

    .switch input {
      opacity: 0;
      width: 0;
      height: 0
    }

    .slider {
      cursor: pointer;
      top: 0;
      left: 0;
      right: 0;
      bottom: 0;
      background-color: #555
    }

    .slider:before {
      content: "";
      height: 20px;
      width: 20px;
      left: 4px;
      bottom: 4px;
      background-color: #fff
    }

    input:focus+.slider {
      box-shadow: 0 0 1px #1a73e8
    }

    .slider.round {
      border-radius: 28px
    }

    .slider.round:before {
      border-radius: 50%
    }

    .font-select-buttons {
      display: flex;
      background-color: #383838;
      border-radius: 8px;
      overflow: hidden;
      border: 1px solid #555
    }

    .font-select-buttons button {
      flex-grow: 1;
      background-color: transparent;
      border: none;
      color: #d8d8d8;
      padding: 10px;
      cursor: pointer;
      font-size: 14px;
      transition: background-color .3s
    }

    .font-select-buttons button:not(:last-child) {
      border-left: 1px solid #555
    }

    .font-size-controls {
      display: flex;
      align-items: center;
      justify-content: space-between;
      background-color: #383838;
      border: 1px solid #555;
      border-radius: 8px;
      padding: 10px 15px
    }

    .font-size-controls button {
      background: 0 0;
      border: none;
      color: #d8d8d8;
      font-size: 24px;
      cursor: pointer;
      width: 40px;
      height: 40px;
      display: flex;
      justify-content: center;
      align-items: center;
      border-radius: 50%;
      transition: background-color .2s
    }

    .font-size-controls button:hover,
    .nav-button.disabled:hover {
      background-color: #555
    }

    .font-size-display {
      font-size: 18px;
      color: #d8d8d8;
      min-width: 30px;
      text-align: center
    }

    .font-preview-container {
      background-color: #383838;
      border: 1px solid #555;
      border-radius: 8px;
      padding: 20px;
      margin-top: 10px;
      text-align: center
    }

    #font-preview-text {
      color: #d8d8d8;
      margin: 0;
      line-height: 1.6;
      font-family: kitab
    }

    .player-settings-popup {
      position: fixed;
      bottom: 75px;
      right: 20px;
      width: 300px;
      background-color: #2c2c2c;
      border-radius: 10px;
      box-shadow: 0 -2px 15px rgba(0, 0, 0, .5);
      z-index: 101;
      color: #d8d8d8;
      overflow: hidden;
      transition: transform .3s ease-out, opacity .3s ease-out;
      transform: translateY(20px) scale(.95);
      opacity: 0;
      pointer-events: none
    }

    .player-settings-popup:not(.hide) {
      transform: translateY(0) scale(1);
      opacity: 1;
      pointer-events: auto
    }

    .audio-player-container.collapsed~.player-settings-popup {
      bottom: 75px
    }

    .audio-player-container:not(.collapsed)~.player-settings-popup {
      bottom: 180px
    }

    .player-settings-view {
      padding: 15px
    }

    .player-settings-header {
      display: flex;
      align-items: center;
      margin-bottom: 15px;
      font-size: 18px;
      font-weight: 700
    }

    .player-settings-back-btn {
      background: 0 0;
      border: none;
      color: #d8d8d8;
      font-size: 20px;
      margin-right: 10px;
      cursor: pointer
    }

    .player-settings-item,
    .player-settings-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 12px 0;
      cursor: pointer;
      transition: background-color .2s;
      border-radius: 6px
    }

    .player-settings-item-label {
      display: flex;
      align-items: center;
      gap: 12px
    }

    .player-settings-item i {
      width: 20px;
      text-align: center
    }

    .player-settings-item .fa-chevron-right,
    body.light-theme .toast-close,
    body.sepia-light-theme .toast-close {
      color: #2c2c2c
    }

    .player-settings-actions {
      display: flex;
      gap: 10px;
      margin-top: 10px
    }

    .player-settings-actions button {
      flex-grow: 1;
      background-color: #383838;
      border: 1px solid #555;
      color: #d8d8d8;
      padding: 10px;
      border-radius: 6px;
      cursor: pointer;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 5px
    }

    .player-settings-slider-container {
      display: flex;
      align-items: center;
      gap: 10px;
      width: 100%
    }

    .player-settings-slider-container input[type=range] {
      flex-grow: 1;
      margin: 0
    }

    /* Skeleton Screen Loader */
    @keyframes skeleton-loading {
      0% {
        background-color: rgba(255, 255, 255, 0.05);
      }

      100% {
        background-color: rgba(255, 255, 255, 0.15);
      }
    }

    @keyframes skeleton-loading-light {
      0% {
        background-color: rgba(0, 0, 0, 0.05);
      }

      100% {
        background-color: rgba(0, 0, 0, 0.15);
      }
    }

    .skeleton {
      animation: skeleton-loading 1s linear infinite alternate;
      border-radius: 12px;
    }

    body.light-theme .skeleton {
      animation-name: skeleton-loading-light;
    }

    .skeleton-card {
      height: 120px;
      width: 100%;
      margin-bottom: 20px;
    }

    .skeleton-text {
      height: 20px;
      width: 80%;
      margin: 10px 0;
    }

    .skeleton-circle {
      height: 40px;
      width: 40px;
      border-radius: 50% !important;
    }

    .player-settings-row label:not(.switch),
    .toast-content {
      flex-grow: 1
    }

    @media (max-width:768px) {
      .header {
        padding: 10px 15px
      }

      .ayah-number::after,
      .ayah-number::before,
      .header h1,
      .search-result-ayah,
      .settings-toggle-btn i {
        font-size: 20px
      }

      .burger-menu-btn .burger-line {
        width: 25px;
        margin: 4px 0
      }

      .settings-toggle-btn {
        width: 25px;
        height: 25px
      }

      .search-container {
        gap: 10px
      }

      .search-container #search-button,
      .search-container #voice-search-btn,
      .search-container input[type=text],
      .search-lang-selector select {
        height: 45px
      }

      .search-container #search-button,
      .search-container #voice-search-btn {
        width: 45px
      }

      .settings-sidebar,
      .sidebar {
        width: 85%
      }

      .controls-container {
        padding: 0 10px;
        flex-direction: column-reverse
      }

      #open-settings-btn,
      .play-button {
        width: 100%
      }

      #full-surah-container,
      .single-ayah-tafsir-container {
        flex-direction: column;
        padding: 0 10px
      }

      .search-results,
      .surah-info {
        padding: 20px;
        margin: 20px auto
      }

      .ayah-view-container,
      .content-view-container {
        margin-bottom: 15px;
        padding: 20px
      }

      .ayah-view-container {
        order: 1
      }

      .content-view-container {
        order: 2
      }

      #ayah-list-container {
        flex-direction: column
      }

      .ayah-block {
        font-size: 26px !important
      }

      .ayah-number {
        font-size: 22px;
        width: 40px;
        height: 40px;
        margin: 0 8px
      }

      .surah-card {
        padding: 12px
      }

      .surah-card-details {
        margin: 0 12px
      }

      .surah-card-name {
        font-size: 16px
      }

      .surah-card-name-icon {
        font-size: 24px
      }

      .surah-card-info {
        font-size: 12px
      }

      .content-text,
      .tafsir-block,
      .translation-block {
        font-size: 14px
      }

      .juz-container,
      .surah-buttons-container {
        padding: 0 10px
      }
    }

    .player-settings-row {
      cursor: default
    }

    .player-settings-row:hover {
      background-color: transparent !important
    }

    input:checked+.slider:before {
      -webkit-transform: translateX(22px);
      -ms-transform: translateX(22px);
      transform: translateX(22px)
    }

    .share-button {
      background-color: #28a745 !important;
      color: #fff !important;
      font-weight: 700
    }

    .share-button:hover {
      background-color: #218838 !important
    }

    .surah-navigation {
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 40px;
      margin-top: 30px;
      padding-bottom: 20px
    }

    .toast,
    .toast-icon {
      align-items: center;
      display: flex
    }

    .nav-button {
      background-color: #c8366b;
      color: #fff;
      border: none;
      padding: 10px 20px;
      font-size: 16px;
      font-weight: 700;
      cursor: pointer;
      position: relative;
      text-align: center;
      width: 120px;
      height: 48px;
      line-height: 28px;
      transition: background-color .3s, opacity .3s
    }

    .nav-button:hover {
      background-color: #b32a5b
    }

    .nav-button::before {
      content: '';
      position: absolute;
      top: 0;
      width: 0;
      height: 0;
      border-style: solid;
      transition: border-color .3s
    }

    .nav-button.prev::before {
      left: -24px;
      border-width: 24px 24px 24px 0;
      border-color: transparent #c8366b transparent transparent
    }

    .nav-button.next::before {
      right: -24px;
      border-width: 24px 0 24px 24px;
      border-color: transparent transparent transparent #c8366b
    }

    .nav-button.disabled {
      background-color: #555;
      cursor: not-allowed;
      opacity: .6
    }

    .nav-button.prev.disabled::before {
      border-color: transparent #555 transparent transparent
    }

    .nav-button.next.disabled::before {
      border-color: transparent transparent transparent #555
    }

    .toast {
      position: fixed;
      top: 20px;
      right: 20px;
      padding: 15px 20px;
      border-radius: 8px;
      gap: 15px;
      z-index: 1000;
      opacity: 0;
      transform: translateY(-30px);
      transition: opacity .3s, transform .3s, visibility .3s;
      box-shadow: 0 4px 12px rgba(0, 0, 0, .15);
      min-width: 300px;
      max-width: 90%
    }

    .toast.show {
      opacity: 1;
      transform: translateY(0);
      visibility: visible
    }

    .toast-icon {
      font-size: 20px;
      width: 30px;
      height: 30px;
      justify-content: center;
      border-radius: 50%;
      flex-shrink: 0
    }

    .toast-title {
      font-weight: 700;
      margin: 0
    }

    #offline-status-bar p,
    .toast-message {
      margin: 0;
      font-size: 14px
    }

    .toast-close {
      background: 0 0;
      border: none;
      font-size: 24px;
      cursor: pointer;
      padding: 0 5px;
      line-height: 1;
      opacity: .7
    }

    .toast-close:hover {
      opacity: 1
    }

    body.light-theme .toast,
    body.sepia-light-theme .toast {
      background-color: #fff;
      color: #212121;
      border: 1px solid #e0e0e0
    }

    body.dark-theme .toast,
    body.light-theme .toast-icon,
    body.sepia-dark-theme .toast,
    body.sepia-light-theme .toast-icon {
      background-color: #4caf50;
      color: #fff
    }

    body.dark-theme .toast-icon,
    body.sepia-dark-theme .toast-icon {
      background-color: #fff;
      color: #4caf50
    }

    body.dark-theme .toast-close,
    body.sepia-dark-theme .toast-close {
      color: #f0f0f0
    }

    #offline-status-bar {
      position: fixed;
      bottom: 0;
      left: 50%;
      transform: translateX(-50%);
      background-color: #333;
      color: #fff;
      padding: 10px 20px;
      border-radius: 8px 8px 0 0;
      box-shadow: 0 -2px 10px rgba(0, 0, 0, .5);
      display: none;
      align-items: center;
      gap: 15px;
      z-index: 2000
    }

    #offline-status-bar.show {
      display: flex
    }

    #offline-close-btn {
      background: 0 0;
      border: none;
      color: #fff;
      font-size: 20px;
      cursor: pointer
    }

    body.sepia-light-theme .search-container input[type=text] {
      background: rgba(240, 230, 214, .5);
      color: #5b4636;
      box-shadow: 0 2px 6px rgba(0, 0, 0, .1)
    }

    body.sepia-light-theme .search-container input[type=text]::placeholder {
      color: #8c7b6c
    }

    body.sepia-light-theme .search-container input[type=text]:focus {
      background: rgba(240, 230, 214, .8);
      box-shadow: 0 0 0 2px rgba(91, 70, 54, .3), 0 0 10px rgba(91, 70, 54, .2)
    }

    body.sepia-light-theme .search-container .search-icon {
      color: #8c7b6c
    }

    body.light-theme .nav-button.prev::before {
      border-color: transparent #1a73e8 transparent transparent
    }

    body.light-theme .nav-button.next::before {
      border-color: transparent transparent transparent #1a73e8
    }

    body.sepia-light-theme #main-play-btn,
    body.sepia-light-theme .nav-button {
      background-color: #8c7b6c;
      color: #f4e8d1
    }

    body.sepia-light-theme .nav-button.prev::before {
      border-color: transparent #8c7b6c transparent transparent
    }

    body.sepia-light-theme .nav-button.next::before {
      border-color: transparent transparent transparent #8c7b6c
    }

    body.sepia-dark-theme #main-play-btn,
    body.sepia-dark-theme .nav-button {
      background-color: #c8a98f;
      color: #3e3529
    }

    body.sepia-dark-theme .nav-button.prev::before {
      border-color: transparent #c8a98f transparent transparent
    }

    body.sepia-dark-theme .nav-button.next::before {
      border-color: transparent transparent transparent #c8a98f
    }

    .back-to-top {
      position: fixed;
      bottom: 20px;
      right: 20px;
      width: 45px;
      height: 45px;
      background: #d4af37;
      color: #000;
      border: none;
      border-radius: 50%;
      cursor: pointer;
      display: none;
      align-items: center;
      justify-content: center;
      font-size: 20px;
      z-index: 999;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
      transition: opacity 0.3s, transform 0.3s;
    }

    .back-to-top.show {
      display: flex;
    }

    .back-to-top:hover {
      transform: scale(1.1);
      background: #f9f295;
    }

    .jump-to-ayah-container {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 12px;
      margin: 20px auto;
      padding: 15px 25px;
      background: rgba(212, 175, 55, 0.1);
      border-radius: 50px;
      border: 1px solid rgba(212, 175, 55, 0.3);
      width: fit-content;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    }

    .jump-to-ayah-container span {
      font-weight: 700;
      color: #d4af37;
      font-size: 15px;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .jump-to-ayah-container input {
      width: 120px;
      padding: 8px 12px;
      border: 2px solid rgba(212, 175, 55, 0.5);
      background: #000;
      color: #fff;
      border-radius: 8px;
      text-align: center;
      font-weight: bold;
      font-size: 16px;
      outline: none;
      transition: all 0.3s;
    }

    .jump-to-ayah-container input:focus {
      border-color: #d4af37;
      box-shadow: 0 0 10px rgba(212, 175, 55, 0.5);
      transform: scale(1.05);
    }

    .copy-btn {
      background: rgba(255, 255, 255, 0.05);
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #d4af37;
      padding: 6px 10px;
      border-radius: 8px;
      cursor: pointer;
      font-size: 14px;
      transition: all 0.3s;
      margin-inline: 5px;
      backdrop-filter: blur(5px);
    }

    .copy-btn:hover {
      background: #d4af37;
      color: #000;
      transform: translateY(-2px);
      box-shadow: 0 4px 10px rgba(212, 175, 55, 0.4);
    }

    /* Theme-specific Overrides for Inputs & Buttons */
    body.light-theme .jump-to-ayah-container {
      background: rgba(26, 115, 232, 0.05);
      border-color: rgba(26, 115, 232, 0.2);
    }

    body.light-theme .jump-to-ayah-container span {
      color: #1a73e8;
    }

    body.light-theme .jump-to-ayah-container input {
      background: #fff;
      color: #000;
      border-color: #1a73e8;
    }

    body.light-theme .copy-btn {
      background: #f8f9fa;
      border-color: #dee2e6;
      color: #1a73e8;
    }

    body.sepia-light-theme .jump-to-ayah-container {
      background: rgba(140, 123, 108, 0.1);
      border-color: rgba(140, 123, 108, 0.3);
    }

    body.sepia-light-theme .jump-to-ayah-container span {
      color: #5b4636;
    }

    body.sepia-light-theme .jump-to-ayah-container input {
      background: #fdf6e3;
      color: #5b4636;
      border-color: #8c7b6c;
    }

    body.sepia-light-theme .copy-btn {
      background: #eee8d5;
      border-color: #d5c4a1;
      color: #5b4636;
    }

    body.sepia-dark-theme .jump-to-ayah-container {
      background: rgba(200, 169, 143, 0.1);
      border-color: rgba(200, 169, 143, 0.3);
    }

    body.sepia-dark-theme .jump-to-ayah-container span {
      color: #c8a98f;
    }

    body.sepia-dark-theme .jump-to-ayah-container input {
      background: #211e1a;
      color: #c8a98f;
      border-color: #c8a98f;
    }

    /* Premium Surah Header Refinement & Jump Pill */
    .surah-header-premium h2 {
      font-family: 'Amiri', serif;
      font-size: 2.5rem;
      color: #fff;
      text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
    }

    .jump-to-ayah-container {
      display: inline-flex;
      align-items: center;
      background: rgba(255, 255, 255, 0.08);
      /* Slightly more visible */
      padding: 6px 16px;
      border-radius: 24px;
      margin-left: 15px;
      border: 1px solid rgba(255, 255, 255, 0.15);
      gap: 10px;
      transition: all 0.3s ease;
    }

    .jump-to-ayah-container:focus-within {
      background: rgba(255, 255, 255, 0.12);
      border-color: #1a73e8;
      box-shadow: 0 0 15px rgba(26, 115, 232, 0.3);
    }

    /* Ayah Card Fixes */
    .ayah-container-full-surah {
      position: relative;
      padding: 25px 30px;
      background: rgba(255, 255, 255, 0.02);
      border-radius: 20px;
      margin-bottom: 20px;
      border: 1px solid rgba(255, 255, 255, 0.05);
      transition: transform 0.3s ease, background 0.3s ease;
    }

    .ayah-container-full-surah:hover {
      background: rgba(255, 255, 255, 0.04);
      transform: translateY(-2px);
    }

    .ayah-container-full-surah .copy-btn {
      position: absolute;
      top: 15px;
      left: 15px;
      opacity: 0;
      transition: opacity 0.3s ease, transform 0.3s ease;
      background: rgba(26, 115, 232, 0.1);
      border: 1px solid rgba(26, 115, 232, 0.2);
      color: #1a73e8;
      width: 36px;
      height: 36px;
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .ayah-container-full-surah:hover .copy-btn {
      opacity: 1;
    }

    /* Prayer Times - Hidden on desktop, shown only on mobile */
    #prayer-times-container {
      display: none;
    }

    /* Prayer Times Home Card Refinement */
    .prayer-times-section {
      background: rgba(255, 255, 255, 0.03);
      border-radius: 24px;
      padding: 25px;
      margin: 20px auto;
      max-width: 600px;
      /* Centered card */
      border: 1px solid rgba(255, 255, 255, 0.08);
      backdrop-filter: blur(15px);
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
      transition: transform 0.3s ease;
    }

    .prayer-times-section:hover {
      transform: translateY(-5px);
      border-color: rgba(26, 115, 232, 0.3);
    }

    .prayer-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 12px;
      border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    .prayer-header h3 {
      font-size: 18px;
      text-transform: uppercase;
      letter-spacing: 2px;
      color: #1a73e8;
      margin: 0;
      font-weight: 800;
    }

    .prayer-list {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
      gap: 15px;
    }

    .prayer-time-row {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 15px 10px;
      background: rgba(255, 255, 255, 0.05);
      border-radius: 16px;
      border: 1px solid transparent;
      transition: all 0.3s ease;
    }

    .prayer-time-row.active {
      background: rgba(26, 115, 232, 0.15);
      border-color: #1a73e8;
      box-shadow: 0 0 15px rgba(26, 115, 232, 0.2);
    }

    .prayer-name {
      font-size: 12px;
      text-transform: uppercase;
      color: #a3a3a3;
      margin-bottom: 5px;
    }

    .prayer-time {
      font-size: 18px;
      font-weight: 700;
      color: #fff;
    }

    .prayer-time-row.active .prayer-name {
      color: #1a73e8;
    }

    .adhan-player-link {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      margin-top: 25px;
      padding: 14px;
      background: linear-gradient(135deg, #1a73e8 0%, #0d47a1 100%);
      color: white !important;
      text-decoration: none !important;
      border-radius: 14px;
      font-size: 14px;
      font-weight: 700;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
      transition: all 0.3s ease;
    }

    .adhan-player-link i {
      font-size: 18px;
    }

    /* Responsive Mobile Overrides */
    /* ========================================
       BOTTOM NAVIGATION BAR
    ======================================== */
    .bottom-nav {
      display: none;
    }

    /* PWA Install Banner */
    .pwa-install-banner {
      display: none;
      position: fixed;
      bottom: 80px;
      left: 50%;
      transform: translateX(-50%);
      background: linear-gradient(135deg, #1a73e8 0%, #0d47a1 100%);
      color: white;
      padding: 14px 24px;
      border-radius: 16px;
      z-index: 9999;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
      align-items: center;
      gap: 12px;
      font-size: 14px;
      font-weight: 600;
      max-width: 90%;
      width: max-content;
      animation: slideUpBanner 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    }

    .pwa-install-banner.show {
      display: flex;
    }

    .pwa-install-banner button {
      background: rgba(255, 255, 255, 0.25);
      border: none;
      color: white;
      padding: 8px 18px;
      border-radius: 10px;
      font-weight: 700;
      font-size: 13px;
      cursor: pointer;
      white-space: nowrap;
    }

    .pwa-install-banner .dismiss-btn {
      background: transparent;
      font-size: 20px;
      padding: 4px 8px;
    }

    @keyframes slideUpBanner {
      from {
        transform: translateX(-50%) translateY(30px);
        opacity: 0;
      }

      to {
        transform: translateX(-50%) translateY(0);
        opacity: 1;
      }
    }

    /* ========================================
       MOBILE-FIRST RESPONSIVE OVERRIDES
    ======================================== */
    @media (max-width: 768px) {

      /* --- Header --- */
      .header {
        height: 56px;
        padding: 0 12px;
      }

      .logo-calligraphy {
        font-size: 20px;
      }

      .logo-calligraphy i {
        font-size: 22px;
      }

      .header-left {
        gap: 10px;
      }

      .header-right {
        gap: 8px;
      }

      .header-btn,
      .burger-menu-btn {
        font-size: 20px;
      }

      /* --- Main Container --- */
      .main-container {
        padding-top: 66px;
        padding-bottom: 76px;
      }

      /* --- Search Bar --- */
      .search-container {
        flex: 1;
        margin: 0 8px;
      }

      .search-container input[type=text] {
        font-size: 14px;
        padding: 8px 12px 8px 32px;
      }

      .search-container .search-icon {
        font-size: 14px;
        left: 10px;
        color: var(--text-color);
      }

      #voice-search-btn {
        width: 34px;
        height: 34px;
        font-size: 14px;
      }

      #search-button {
        display: none;
      }

      .search-lang-selector select {
        padding: 6px 8px;
        font-size: 12px;
      }

      /* --- Surah Cards --- */
      .surah-buttons-container,
      .juz-surah-cards {
        grid-template-columns: 1fr !important;
        gap: 10px !important;
        padding: 0 10px;
      }

      .surah-card-container {
        height: 80px;
        margin-bottom: 8px;
      }

      .surah-card-front,
      .surah-card-back {
        padding: 10px 14px;
        border-radius: 14px;
      }

      .surah-card-name {
        font-size: 16px;
      }

      .surah-card-info {
        font-size: 11px;
      }

      .surah-card-number {
        width: 36px;
        height: 36px;
        font-size: 14px;
      }

      .surah-card-name-icon {
        font-size: 20px;
      }

      /* --- Surah List Controls --- */
      .surah-list-controls {
        flex-direction: column;
        gap: 8px;
        padding: 10px 12px;
      }

      .surah-list-tabs {
        overflow-x: auto;
        -webkit-overflow-scrolling: touch;
        white-space: nowrap;
        width: 100%;
      }

      .surah-list-tabs button {
        font-size: 12px;
        padding: 6px 12px;
      }

      /* --- Surah Header & Ayahs --- */
      .surah-header-premium h2 {
        font-size: 1.8rem;
      }

      .surah-meta-pill {
        flex-direction: column;
        background: transparent !important;
      }

      .jump-to-ayah-container {
        margin-left: 0 !important;
        margin-top: 10px;
        width: 100%;
        max-width: 220px;
        justify-content: center;
      }

      .ayah-container-full-surah {
        padding: 16px 12px !important;
      }

      .ayah-block {
        font-size: 24px !important;
        line-height: 1.8 !important;
        text-align: right;
        display: block;
      }

      .ayah-block.bismillah {
        font-size: 30px;
      }

      .ayah-number {
        margin: 10px 0 0 auto !important;
        width: 36px !important;
        height: 36px !important;
        font-size: 16px !important;
      }

      .ayah-container-full-surah .copy-btn {
        opacity: 0.6;
        bottom: 12px;
        top: auto;
        left: 12px;
      }

      /* --- Sidebars --- */
      .sidebar,
      .settings-sidebar {
        width: 85vw;
        max-width: 320px;
      }

      /* --- Controls Container --- */
      .controls-container {
        gap: 6px;
        padding: 0 10px;
      }

      #open-settings-btn {
        padding: 10px 14px;
        font-size: 14px;
        border-radius: 10px;
      }

      .play-button {
        padding: 10px 14px;
        font-size: 14px;
        border-radius: 10px;
      }

      /* --- Surah Content --- */
      .surah-info,
      .search-results {
        padding: 20px 14px;
        margin: 20px 10px;
        line-height: 2;
      }


      #clickable-ayahs-container {
        padding: 16px 12px;
        gap: 10px;
      }

      #full-surah-container {
        margin: 20px auto;
        padding: 0 10px;
      }

      .translation-block,
      .tafsir-block {
        font-size: 14px;
        line-height: 1.6;
      }

      /* --- Prayer Times (mobile-only) --- */
      #prayer-times-container {
        display: none !important;
      }

      .prayer-times-section {
        max-width: 100% !important;
        margin: 10px 10px !important;
        padding: 20px 14px !important;
      }

      /* --- Audio Player --- */
      .audio-player-container {
        bottom: 20px !important;
        width: 95%;
        padding: 10px 16px;
        border-radius: 18px;
      }

      .audio-player-container.collapsed {
        padding: 8px 14px;
      }

      .player-title {
        font-size: 13px;
      }

      /* --- Back to Top --- */
      #back-to-top {
        bottom: 80px;
      }

      /* --- Breadcrumbs --- */
      .breadcrumbs {
        padding: 4px 12px;
        font-size: 12px;
      }

      /* --- Bottom Nav (shown only on mobile) --- */
      .bottom-nav {
        display: flex;
        position: fixed;
        bottom: 0;
        left: 0;
        right: 0;
        height: 60px;

        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(20px);
        border-top: 1px solid var(--border-color);
        z-index: 1001;
        justify-content: space-around;
        align-items: center;
        padding-bottom: env(safe-area-inset-bottom, 0px);
      }

      .bottom-nav-item {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        flex: 1;
        height: 100%;
        font-size: 10px;
        font-weight: 500;
        gap: 3px;
        text-decoration: none;
        transition: color 0.2s ease;
        background: none;
        border: none;
        cursor: pointer;
        padding: 0;
        font-family: inherit;
      }

      .bottom-nav-item i {
        font-size: 20px;
        transition: transform 0.2s ease;
      }

      .bottom-nav-item.active {
        color: #1a73e8;
      }

      .bottom-nav-item.active i {
        transform: scale(1.15);
      }

      .bottom-nav-item:active {
        opacity: 0.7;
      }

      /* Removed redundant theme-specific Bottom Nav overrides as they are now handled by var(--glass-bg) */

      .surah-card:hover {
        transform: none;
      }

      /* PWA install banner adjust */
      .pwa-install-banner {
        bottom: 72px;
      }

      /* --- Hide header search bar + settings icon on mobile --- */
      .search-container {
        display: none !important;
      }

      #header-settings-btn {
        display: none !important;
      }

      /* Fix Settings Popup Position on Mobile */
      .player-settings-popup {
        bottom: 85px !important;
        right: 15px !important;
        transform-origin: bottom right !important;
        max-width: calc(100vw - 30px);
      }

      /* --- Inline Mobile Search View --- */
      .mobile-search-view {
        display: none;
        padding: 15px;
        animation: slideUpView 0.35s cubic-bezier(0.4, 0, 0.2, 1);
      }

      .mobile-search-view.active {
        display: block;
      }

      .mobile-search-card {
        background: rgba(255, 255, 255, 0.06);
        backdrop-filter: blur(24px) saturate(180%);
        -webkit-backdrop-filter: blur(24px) saturate(180%);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 24px;
        padding: 24px 18px;
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
      }

      .mobile-search-card h3 {
        font-size: 22px;
        font-weight: 700;
        margin: 0 0 6px 0;
        text-align: center;
      }

      .mobile-search-card p {
        font-size: 13px;
        color: #a3a3a3;
        text-align: center;
        margin: 0 0 20px 0;
      }

      .mobile-search-input-wrap {
        position: relative;
        margin-bottom: 14px;
      }

      .mobile-search-input-wrap i {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--text-color);
        font-size: 16px;
        opacity: 0.6;
      }

      .mobile-search-input {
        width: 100%;
        padding: 14px 14px 14px 42px;
        background: rgba(255, 255, 255, 0.08);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 16px;
        color: #e5e5e5;
        font-size: 16px;
        font-family: inherit;
        outline: none;
        transition: all 0.3s ease;
      }

      .mobile-search-input:focus {
        background: rgba(255, 255, 255, 0.12);
        border-color: #1a73e8;
        box-shadow: 0 0 0 4px rgba(26, 115, 232, 0.15);
      }

      .mobile-search-input::placeholder {
        color: #777;
      }

      .mobile-search-actions {
        display: flex;
        gap: 10px;
      }

      .mobile-search-actions button {
        flex: 1;
        padding: 12px;
        border: none;
        border-radius: 14px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        transition: all 0.2s ease;
      }

      .mobile-search-btn {
        background: linear-gradient(135deg, #1a73e8, #0d47a1);
        color: white;
      }

      .mobile-voice-btn {
        background: var(--input-bg);
        color: var(--text-color);
        border: 1px solid var(--border-color) !important;
      }

      .mobile-search-lang {
        display: flex;
        gap: 8px;
        margin-top: 14px;
        justify-content: center;
      }

      .mobile-search-lang button {
        padding: 6px 16px;
        border-radius: 20px;
        border: 1px solid rgba(255, 255, 255, 0.15);
        background: rgba(255, 255, 255, 0.06);
        color: #ccc;
        font-size: 12px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
      }

      .mobile-search-lang button.active {
        background: #1a73e8;
        color: white;
        border-color: #1a73e8;
      }

      /* --- Inline Mobile Settings View --- */
      .mobile-settings-view {
        display: none;
        padding: 15px;
        animation: slideUpView 0.35s cubic-bezier(0.4, 0, 0.2, 1);
        backdrop-filter: blur(24px) saturate(180%);
        -webkit-backdrop-filter: blur(24px) saturate(180%);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 24px;
        padding: 24px 18px;
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
        width: 470px;

      }

      .mobile-settings-view.active {
        display: block;
      }

      .mobile-settings-card {
        background: rgba(255, 255, 255, 0.06);
        backdrop-filter: blur(24px) saturate(180%);
        -webkit-backdrop-filter: blur(24px) saturate(180%);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 24px;
        padding: 24px 18px;
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
      }

      .mobile-settings-card h3 {
        font-size: 22px;
        font-weight: 700;
        margin: 0 0 20px 0;
        text-align: center;
      }

      .mobile-settings-group {
        margin-bottom: 18px;
      }

      .mobile-settings-group label {
        display: block;
        font-size: 13px;
        font-weight: 600;
        color: #a3a3a3;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-bottom: 8px;
      }

      .mobile-settings-group select {
        width: 100%;
        padding: 12px 14px;
        background: rgba(255, 255, 255, 0.08);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 14px;
        color: #e5e5e5;
        font-size: 14px;
        font-family: inherit;
        outline: none;
        -webkit-appearance: none;
        appearance: none;
        transition: all 0.3s ease;
      }

      .mobile-settings-group select:focus {
        border-color: #1a73e8;
        box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.15);
      }

      .mobile-settings-chips {
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
      }

      .mobile-settings-chips button {
        padding: 8px 16px;
        border-radius: 20px;
        border: 1px solid rgba(255, 255, 255, 0.15);
        background: rgba(255, 255, 255, 0.06);
        color: #ccc;
        font-size: 13px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
      }

      .mobile-settings-chips button.active {
        background: #1a73e8;
        color: white;
        border-color: #1a73e8;
      }

      .mobile-settings-divider {
        border: none;
        border-top: 1px solid rgba(255, 255, 255, 0.08);
        margin: 18px 0;
      }

      /* Light Theme - Glassmorphism */
      body.light-theme .mobile-search-card,
      body.light-theme .mobile-settings-card {
        background: rgba(255, 255, 255, 0.7);
        border-color: rgba(0, 0, 0, 0.08);
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.08);
      }

      body.light-theme .mobile-search-input {
        background: rgba(0, 0, 0, 0.04);
        border-color: rgba(0, 0, 0, 0.1);
        color: #212121;
      }

      body.light-theme .mobile-settings-group select {
        background: rgba(0, 0, 0, 0.04);
        border-color: rgba(0, 0, 0, 0.1);
        color: #212121;
      }

      body.light-theme .mobile-settings-chips button {
        background: rgba(0, 0, 0, 0.04);
        border-color: rgba(0, 0, 0, 0.1);
        color: #555;
      }

      body.light-theme .mobile-search-lang button {
        background: rgba(0, 0, 0, 0.04);
        border-color: rgba(0, 0, 0, 0.1);
        color: #555;
      }

      @keyframes slideUpView {
        from {
          opacity: 0;
          transform: translateY(20px);
        }

        to {
          opacity: 1;
          transform: translateY(0);
        }
      }

      /* --- Quran Buddy Chatbot --- */
      .mobile-chat-view {
        display: none;
        padding: 15px;
        animation: slideUpView 0.35s cubic-bezier(0.4, 0, 0.2, 1);
      }

      .mobile-chat-view.active {
        display: flex;
        flex-direction: column;
        height: calc(100vh - 130px);
      }

      .chat-card {
        background: rgba(255, 255, 255, 0.06);
        backdrop-filter: blur(24px) saturate(180%);
        -webkit-backdrop-filter: blur(24px) saturate(180%);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 24px;
        padding: 18px;
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
        display: flex;
        flex-direction: column;
        flex: 1;
        overflow: hidden;
      }

      .chat-header {
        text-align: center;
        padding-bottom: 14px;
        border-bottom: 1px solid rgba(255, 255, 255, 0.08);
      }

      .chat-header h3 {
        margin: 0;
        font-size: 18px;
        font-weight: 700;
      }

      .chat-header p {
        margin: 4px 0 0;
        font-size: 11px;
        color: #2c2c2c;
      }

      .chat-messages {
        flex: 1;
        overflow-y: auto;
        padding: 14px 0;
        display: flex;
        flex-direction: column;
        gap: 10px;
        scroll-behavior: smooth;
      }

      .chat-bubble {
        max-width: 85%;
        padding: 10px 14px;
        border-radius: 18px;
        font-size: 14px;
        line-height: 1.5;
        word-wrap: break-word;
        animation: fadeInBubble 0.3s ease;
      }

      .chat-bubble.bot {
        align-self: flex-start;
        background: rgba(26, 115, 232, 0.15);
        border: 1px solid rgba(26, 115, 232, 0.2);
        border-bottom-left-radius: 4px;
        color: #e0e0e0;
      }

      .chat-bubble.user {
        align-self: flex-end;
        background: #1a73e8;
        color: white;
        border-bottom-right-radius: 4px;
      }

      .chat-bubble.bot .bubble-label {
        font-size: 10px;
        color: #1a73e8;
        font-weight: 700;
        margin-bottom: 4px;
        display: block;
      }

      .chat-typing {
        display: flex;
        gap: 4px;
        padding: 10px 14px;
        align-self: flex-start;
      }

      .chat-typing span {
        width: 8px;
        height: 8px;
        background: #1a73e8;
        border-radius: 50%;
        animation: typingDot 1.4s infinite;
      }

      .chat-typing span:nth-child(2) {
        animation-delay: 0.2s;
      }

      .chat-typing span:nth-child(3) {
        animation-delay: 0.4s;
      }

      @keyframes typingDot {

        0%,
        60%,
        100% {
          opacity: 0.3;
          transform: scale(0.8);
        }

        30% {
          opacity: 1;
          transform: scale(1.1);
        }
      }

      @keyframes fadeInBubble {
        from {
          opacity: 0;
          transform: translateY(8px);
        }

        to {
          opacity: 1;
          transform: translateY(0);
        }
      }

      .chat-input-area {
        display: flex;
        gap: 8px;
        padding-top: 12px;
        border-top: 1px solid rgba(255, 255, 255, 0.08);
      }

      .chat-input-area input {
        flex: 1;
        padding: 12px 14px;
        background: rgba(255, 255, 255, 0.08);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 16px;
        color: #e5e5e5;
        font-size: 14px;
        font-family: inherit;
        outline: none;
      }

      .chat-input-area input:focus {
        border-color: #1a73e8;
        box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.15);
      }

      .chat-input-area button {
        width: 44px;
        height: 44px;
        border-radius: 50%;
        border: none;
        background: #1a73e8;
        color: white;
        font-size: 16px;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
      }

      .chat-quick-btns {
        display: flex;
        gap: 6px;
        flex-wrap: wrap;
        padding: 8px 0 4px;
      }

      .chat-quick-btns button {
        padding: 6px 12px;
        border-radius: 20px;
        border: 1px solid rgba(255, 255, 255, 0.12);
        background: rgba(255, 255, 255, 0.06);
        color: #ccc;
        font-size: 11px;
        cursor: pointer;
      }

      body.light-theme .chat-card {
        background: rgba(255, 255, 255, 0.7);
        border-color: rgba(0, 0, 0, 0.08);
      }

      body.light-theme .chat-bubble.bot {
        background: rgba(26, 115, 232, 0.1);
        color: #333;
      }

      body.light-theme .chat-input-area input {
        background: rgba(0, 0, 0, 0.04);
        border-color: rgba(0, 0, 0, 0.1);
        color: #212121;
      }
    }

    /* Continue Reading Bar Animation */
    @keyframes slideUpIn {
      from {
        transform: translateX(-50%) translateY(100px);
        opacity: 0;
      }

      to {
        transform: translateX(-50%) translateY(0);
        opacity: 1;
      }
    }

    /* Ayah Highlight Animation */
    .ayah-highlight {
      animation: highlightPulse 2s ease;
    }

    @keyframes highlightPulse {

      0%,
      100% {
        background: transparent;
      }

      50% {
        background: rgba(26, 115, 232, 0.15);
      }
    }

    #mobile-salah-view,
    #mobile-settings-view {
      width: 100% !important;
      max-width: 100vw !important;
      left: 0 !important;
      right: 0 !important;
      margin: 0 !important;
      padding: 20px 15px !important;
      box-sizing: border-box !important;
      overflow-x: hidden;
    }

    .mobile-settings-view {
      width: 100% !important;
      border-radius: 0 !important;
      /* Full width fits mobile better */
    }

    /* Salah & Qibla Base Layouts */
    .mobile-salah-view h3,
    .mobile-qibla-view h3 {
      font-family: 'Inter', sans-serif;
      font-weight: 700;
      color: #ffffff;
    }

    .prayer-list {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 12px;
      margin-top: 20px;
    }

    .salah-prayer-item {
      background: var(--input-bg);
      border-radius: 12px;
      padding: 12px;
      text-align: center;
      border: 1px solid var(--border-color);
      transition: transform 0.2s ease, background 0.2s ease;
    }

    .salah-prayer-item.active {
      background: rgba(26, 115, 232, 0.2);
      border-color: #1a73e8;
      box-shadow: 0 0 15px rgba(26, 115, 232, 0.3);
    }

    .salah-prayer-name {
      font-size: 13px;
      color: #a3a3a3;
      margin-bottom: 4px;
      font-weight: 600;
    }

    .salah-prayer-time {
      font-size: 18px;
      font-weight: 700;
      color: #ffffff;
    }

    /* Theme-specific Overrides for Salah View */
    body.light-theme .mobile-salah-view h3,
    body.light-theme .mobile-qibla-view h3 {
      color: #212121;
    }

    body.light-theme .salah-prayer-item {
      background: #f8f9fa;
      border-color: #e0e0e0;
      color: #212121;
    }

    body.light-theme .salah-prayer-name {
      color: #666;
    }

    body.light-theme .salah-prayer-time {
      color: #212121;
    }

    body.sepia-light-theme .salah-prayer-item {
      background: #e9dec9;
      border-color: #d3c4a4;
    }

    body.sepia-light-theme .salah-prayer-name {
      color: #8c7b6c;
    }

    body.sepia-light-theme .salah-prayer-time {
      color: #5b4636;
    }

    /* Utility Classes for Salah/Qibla */
    .salah-title,
    .qibla-header h3 {
      text-align: center;
      margin: 0 0 20px 0;
      font-size: 20px;
    }

    .qibla-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }

    .qibla-header h3 {
      flex: 1;
      margin: 0;
    }

    .qibla-back-btn {
      background: none;
      border: none;
      color: white;
      font-size: 20px;
      cursor: pointer;
      padding: 8px;
    }

    body.light-theme .qibla-back-btn {
      color: #212121;
    }

    body.sepia-light-theme .qibla-back-btn {
      color: #5b4636;
    }

    .salah-date {
      text-align: center;
      font-size: 13px;
      color: #a3a3a3;
      margin-bottom: 16px;
    }

    .salah-qibla {
      text-align: center;
      font-size: 15px;
      color: #ccc;
      margin-bottom: 16px;
    }

    body.light-theme .salah-qibla {
      color: #666;
    }

    .adhan-player-link-mobile {
      display: none;
      margin: 0 auto 16px auto;
      padding: 10px 20px;
      background: linear-gradient(135deg, #1a73e8, #00bcd4);
      color: white;
      border-radius: 12px;
      text-decoration: none;
      text-align: center;
      font-weight: 600;
      justify-content: center;
      align-items: center;
      gap: 8px;
    }

    .qibla-btn-primary {
      width: 100%;
      padding: 14px;
      background: linear-gradient(135deg, #1a73e8, #6c63ff);
      color: white;
      border: none;
      border-radius: 12px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }

    /* NEW HOME DASHBOARD */
    .home-dashboard {
      max-width: 900px;
      margin: 20px auto;
      padding: 0 20px;
    }

    .dashboard-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 12px;
    }

    .dashboard-title {
      font-size: 18px;
      font-weight: 600;
      color: #fff;
      margin: 0;
    }

    .my-quran-link {
      color: #b0bec5;
      text-decoration: none;
      font-size: 13px;
      display: flex;
      align-items: center;
      gap: 6px;
      transition: color 0.3s;
    }

    .my-quran-link i {
      color: #4dd0e1;
    }

    .my-quran-link:hover {
      color: #fff;
    }

    .dashboard-grid {
      display: flex;
      gap: 12px;
    }

    @media (max-width: 768px) {
      .dashboard-grid {
        flex-direction: column;
      }
    }

    @media (max-width: 390px) {
      .player-controls {
        scale: 87%;

      }
    }

    /* Card Shared Styles */
    .continue-reading-card,
    .side-card {
      background: var(--card-bg);
      border: 1px solid var(--border-color);
      border-radius: 12px;
      box-shadow: var(--shadow);
      cursor: pointer;
      transition: transform 0.2s, background 0.2s, box-shadow 0.2s;
    }

    .continue-reading-card:hover,
    .side-card:hover {
      transform: translateY(-2px);
      background: var(--card-bg-hover);
      box-shadow: var(--shadow);
    }

    /* Continue Card */
    .continue-reading-card {
      flex: 1.8;
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      padding: 20px;
      min-height: 120px;
      position: relative;
    }

    .continue-card-left {
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    .continue-surah-arabic {
      font-family: var(--font-arabic, 'Amiri'), serif;
      font-size: 40px;
      color: var(--text-color);
      line-height: 1;
    }

    .continue-surah-name {
      font-size: 14px;
      color: var(--text-color);
    }

    .continue-card-right {
      display: flex;
      align-items: center;
    }

    .continue-verse-info {
      font-size: 13px;
      color: #b0bec5;
      display: flex;
      align-items: center;
      gap: 6px;
    }

    /* Side Cards */
    .dashboard-side-cards {
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }

    .side-card {
      display: flex;
      align-items: center;
      padding: 16px;
      gap: 12px;
      min-height: 54px;
    }

    .card-icon {
      flex-shrink: 0;
    }

    .card-text {
      flex-grow: 1;
      display: flex;
      flex-direction: column;
      gap: 4px;
    }

    .card-text h4 {
      margin: 0;
      font-size: 14px;
      color: var(--text-color);
      font-weight: 500;
    }

    .card-text p {
      margin: 0;
      font-size: 11px;
      color: #9aa0a6;
    }

    .arrow-icon {
      color: #b0bec5;
      font-size: 12px;
    }

    /* Light Theme Integration */
    body.light-theme .dashboard-title {
      color: #212121;
    }

    body.light-theme .my-quran-link {
      color: #666;
    }

    body.light-theme .continue-reading-card,
    body.light-theme .side-card {
      background: #f8f9fa;
      border: 1px solid #e0e0e0;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
    }

    body.light-theme .continue-reading-card:hover,
    body.light-theme .side-card:hover {
      background: #ffffff;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    body.light-theme .continue-surah-arabic,
    body.light-theme .continue-surah-name,
    body.light-theme .card-text h4 {
      color: #212121;
    }

    body.light-theme .continue-verse-info,
    body.light-theme .card-text p,
    body.light-theme .arrow-icon {
      color: #666;
    }

    /* Sepia Themes */
    body.sepia-light-theme .dashboard-title {
      color: #5b4636;
    }

    body.sepia-light-theme .continue-reading-card,
    body.sepia-light-theme .side-card {
      background: #f0e6d6;
      border: 1px solid #d3c4a4;
    }

    body.sepia-light-theme .continue-surah-arabic,
    body.sepia-light-theme .continue-surah-name,
    body.sepia-light-theme .card-text h4 {
      color: #5b4636;
    }

    body.sepia-light-theme .continue-verse-info,
    body.sepia-light-theme .card-text p,
    body.sepia-light-theme .arrow-icon {
      color: #8c7b6c;
    }

    body.sepia-dark-theme .dashboard-title {
      color: #d1c5b4;
    }

    body.sepia-dark-theme .continue-reading-card,
    body.sepia-dark-theme .side-card {
      background: #3e3529;
      border-color: #635442;
    }

    body.sepia-dark-theme .continue-surah-arabic,
    body.sepia-dark-theme .continue-surah-name,
    body.sepia-dark-theme .card-text h4 {
      color: var(--text-color);
    }

    body.sepia-dark-theme .continue-verse-info,
    body.sepia-dark-theme .card-text p,
    body.sepia-dark-theme .arrow-icon {
      color: #a3a484;
    }

    /* Cleanup redundant theme-specific blocks */
    body.light-theme .surah-card-name,
    body.light-theme #logo-calligraphy,
    body.sepia-light-theme .surah-card-name,
    body.sepia-light-theme #logo-calligraphy {
      color: var(--text-color) !important;
    }
  </style>

  <link rel="icon" type="image/png" href="/icon/favicon-96x96.png" sizes="96x96" />
  <link rel="icon" type="image/svg+xml" href="/icon/favicon.svg" />
  <link rel="shortcut icon" href="/icon/favicon.ico" />
  <link rel="apple-touch-icon" sizes="180x180" href="/icon/apple-touch-icon.png" />
  <meta name="apple-mobile-web-app-title" content="QuranWeb" />
  <link rel="manifest" href="/icon/site.webmanifest" />
</head>

<body class="dark-theme">
  <div id="loading-skeleton">
    <div class="skeleton-header">
      <div class="skeleton-header-left">
        <div class="skeleton-circle"></div>
      </div>
      <div class="skeleton-bar-sm"></div>
      <div class="skeleton-circle"></div>
    </div>
    <div class="skeleton-main">
      <div class="skeleton-hero"></div>
      <div class="skeleton-content-row">
        <div class="skeleton-block"></div>
        <div class="skeleton-block"></div>
      </div>
      <div class="skeleton-text-group">
        <div class="skeleton-bar-lg"></div>
        <div class="skeleton-bar-lg"></div>
        <div class="skeleton-bar-md"></div>
      </div>
      <div class="skeleton-hero" style="height: 100px;"></div>
    </div>
  </div>

  <div id="reading-progress-container">
    <div id="reading-progress-bar"></div>
  </div>
  <div class="header">
    <div class="header-left">
      <button class="burger-menu-btn" id="open-info-btn" aria-label="Open information menu">
        <div class="burger-line"></div>
        <div class="burger-line"></div>
        <div class="burger-line"></div>
      </button>
      <div class="logo-calligraphy"><i class="fa-solid fa-quran"></i> قرآن</div>
      <h1 class="headtitle">QuranOnTheWeb.net</h1>
    </div>

    <div class="search-container">
      <div class="search-bar-wrapper">
        <i class="fa-solid fa-magnifying-glass search-icon"></i>
        <input type="text" id="search-bar" placeholder="ابحث في القرآن" data-lang-key="search_placeholder">
      </div>
      <button id="voice-search-btn" aria-label="Voice Search"><i class="fa-solid fa-microphone"></i></button>
      <button id="search-button" aria-label="Search"><i class="fa-solid fa-magnifying-glass"></i></button>
      <div class="search-lang-selector">
        <select class="custom-select-options" id="search-lang-select">
          <option value="quran-uthmani" selected>AR</option>
          <option value="en.sahih">EN</option>
          <option value="fr.hamidullah">FR</option>
        </select>
      </div>
    </div>
    <div class="header-right">
      <!-- New settings button that toggles settings sidebar -->
      <button class="header-btn settings-toggle-btn" id="header-settings-btn" aria-label="Open Settings">
        <i class="fa-solid fa-gear open-icon"></i>
        <i class="fa-solid fa-xmark close-icon"></i>
      </button>
    </div>
  </div>

  <!-- Info Sidebar (for About, Contact, etc.) - NOW ON LEFT -->
  <div class="sidebar" id="info-sidebar">
    <div class="sidebar-header">
      <h2 data-lang-key="info">Information</h2>
      <button id="close-info-btn">&times;</button>
    </div>
    <div class="sidebar-content info-links">
      <a href="#" class="info-link" id="home-btn"><i class="fa-solid fa-house"></i><span
          data-lang-key="home">Home</span></a>
      <a href="mailto:yaseenaboasy@gmail.com" class="info-link"><i class="fa-solid fa-address-card"></i><span
          data-lang-key="contact_us">Contact Us</span></a>
      <a href="#" class="info-link" id="surahs-link"><i class="fa-solid fa-list-ol"></i><span
          data-lang-key="surahs">Surahs</span></a>
      <a href="#" class="info-link" id="juzs-link"><i class="fa-solid fa-book"></i><span
          data-lang-key="juz">Juzs</span></a>
      <a href="#" class="info-link" id="sidebar-settings-link"><i class="fa-solid fa-cog"></i><span
          data-lang-key="settings">Settings</span></a>
      <hr>
      <a href="#" class="info-link share-button" id="share-link"><i class="fa-solid fa-share-alt"></i><span
          data-lang-key="share">Share</span></a>
    </div>
  </div>


  <div class="main-container">
    <div id="prayer-times-container">
      <!-- Will be populated by JavaScript -->
      <div class="prayer-times-section">
        <div class="prayer-header">
          <h3 data-lang-key="prayer_times">Prayer Times</h3>
          <span id="current-hijri-date" style="font-size: 11px; color: #a3a3a3;"></span>
        </div>
        <div id="prayer-list" class="prayer-list">
          <p style="text-align:center; font-size:12px; color:#a3a3a3;">Detecting location...</p>
        </div>
        <div id="qibla-direction"
          style="margin-top:15px; font-size:14px; color:#a1a1a1; text-align:center; font-weight: 500;"></div>
        <a id="adhan-player-btn" href="#" target="_blank" class="adhan-player-link" style="display:none;">
          <i class="fa-solid fa-mosque"></i> Play Adhan Live
        </a>
      </div>
    </div>
    <div id="home-dashboard" class="home-dashboard">
      <div class="dashboard-header">
        <h2 class="dashboard-title">Continue Reading</h2>
        <a href="#" class="my-quran-link" id="my-quran-btn">
          <i class="fa-solid fa-bookmark"></i> My Quran
        </a>
      </div>
      <div class="dashboard-grid">
        <div class="continue-reading-card" id="dashboard-continue-card">
          <div class="continue-card-left">
            <div class="continue-surah-arabic" id="dashboard-surah-arabic"></div>
            <div class="continue-surah-name" id="dashboard-surah-name">No recent reading found.</div>
          </div>
          <div class="continue-card-right">
            <span class="continue-verse-info" id="dashboard-verse-info">Start reading! <i
                class="fa-solid fa-chevron-right"></i></span>
          </div>
        </div>
        <div class="dashboard-side-cards">
          <div class="side-card goal-card">
            <div class="card-icon"><i class="fa-solid fa-bullseye" style="color: #2e7d32; font-size: 16px;"></i></div>
            <div class="card-text">
              <h4>Achieve Your Quran Goals</h4>
              <p>Track Streaks, Create Custom Goals, Stay Consistent</p>
            </div>
            <i class="fa-solid fa-chevron-right arrow-icon"></i>
          </div>
          <div class="side-card challenge-card">
            <div class="card-icon"><i class="fa-solid fa-sparkles" style="color: #f57c00; font-size: 16px;"></i></div>
            <div class="card-text">
              <h4>Join the Ramadan Challenge</h4>
            </div>
            <i class="fa-solid fa-chevron-right arrow-icon"></i>
          </div>
        </div>
      </div>
    </div>
    <ul id="breadcrumbs-container" class="breadcrumbs"></ul>
    <div id="controls-container" class="controls-container">
      <!-- Bigger button with icon -->
      <button id="open-settings-btn">
        <span data-lang-key="settings_btn">Settings</span>
        <i class="fa-solid fa-gear"></i>
      </button>
      <button id="main-play-btn" class="play-button">
        <span id="toplaybtn" data-lang-key="listen">استمع</span>
        <i class="fa-solid fa-headphones"></i>
      </button>
      <button id="download-surah-btn" class="play-button" style="background-color: #28a745;">
        <span data-lang-key="download">تحميل</span>
        <i class="fa-solid fa-download"></i>
      </button>
    </div>

    <div class="surah-list-controls" id="surah-list-controls" style="display: none;">
      <div class="surah-list-tabs" id="surah-list-tabs">
        <button data-sort="number" class="active" data-lang-key="surahs">السور</button>
        <button data-sort="juz" data-lang-key="juz">الجزء</button>
        <button data-sort="reciters" data-lang-key="reciters">القراء</button>
        <button data-sort="favorites" data-lang-key="favorites">المفضلة</button>
      </div>
      <div class="surah-sort-control">
        <button id="sort-order-btn" data-lang-key="sort_order_asc">الترتيب: تصاعدي <i
            class="fa-solid fa-arrow-up"></i></button>
      </div>
    </div>

    <div id="surah-buttons-container" class="surah-buttons-container">
    </div>

    <div id="juz-container" class="juz-container"></div>

    <div id="surah-display" class="surah-info" style="display: none;">

    </div>

    <div id="search-results-container" class="search-results" style="display: none;">
    </div>

    <!-- Mobile Search View (inline, glassmorphism) -->
    <div class="mobile-search-view" id="mobile-search-view">
      <div class="mobile-search-card">
        <h3><i class="fa-solid fa-magnifying-glass" style="color:#1a73e8;"></i> Search</h3>
        <p>Search the Quran by text in Arabic, English, or French</p>
        <div class="mobile-search-input-wrap">
          <i class="fa-solid fa-magnifying-glass"></i>
          <input type="text" class="mobile-search-input" id="mobile-search-input" placeholder="Type to search...">
        </div>
        <div class="mobile-search-actions">
          <button class="mobile-search-btn" id="mobile-search-go-btn">
            <i class="fa-solid fa-magnifying-glass"></i> Search
          </button>
          <button class="mobile-voice-btn" id="mobile-voice-search-btn">
            <i class="fa-solid fa-microphone"></i> Voice
          </button>
        </div>
        <div class="mobile-search-lang" id="mobile-search-lang">
          <button class="active" data-lang="quran-uthmani">عربي</button>
          <button data-lang="en.sahih">English</button>
          <button data-lang="fr.hamidullah">Français</button>
        </div>
      </div>
    </div>

    <!-- Mobile Settings View (inline, glassmorphism) -->
    <div class="mobile-settings-view" id="mobile-settings-view">
      <div class="sidebar-header">
        <button id="mobile-settings-back-btn" class="player-settings-back-btn"
          style="margin-right: auto; margin-left: 0; display: none;">
          <i class="fa-solid fa-arrow-left"></i>
        </button>
        <h2 data-lang-key="settings_title">Settings</h2>
      </div>
      <div class="sidebar-content">
        <!-- Theme is now the first item -->
        <div class="sidebar-item">
          <label data-lang-key="theme">المظهر</label>
          <div class="font-select-buttons" id="theme-select-buttons">
            <button data-theme="auto" data-lang-key="theme_auto">Auto</button>
            <button data-theme="light" data-lang-key="theme_light">Light</button>
            <button data-theme="sepia" data-lang-key="theme_sepia">Sepia</button>
            <button data-theme="dark" data-lang-key="theme_dark">Dark</button>
            <button data-theme="high-contrast" data-lang-key="theme_hc">High Contrast</button>
          </div>
          <div class="sidebar-item" id="sepia-options-container" style="display: none; margin-top: 10px;">
            <label for="sepia-theme-select" data-lang-key="sepia_style">Sepia Style</label>
            <select class="custom-select-options" id="sepia-theme-select">
              <option value="light" data-lang-key="sepia_light">Light</option>
              <option value="dark" data-lang-key="sepia_dark">Dark</option>
            </select>
          </div>
        </div>
        <!-- Moved from old reciter sidebar -->
        <div class="sidebar-item">
          <label for="surah-select" data-lang-key="surah">السورة</label>
          <select class="custom-select-options" id="surah-select"></select>
        </div>
        <div class="sidebar-item">
          <label for="reciter-select" data-lang-key="reciter">اختر القارئ</label>
          <select class="custom-select-options" id="reciter-select"></select>
        </div>
        <div class="sidebar-item">
          <label for="translation-select" data-lang-key="translation">الترجمة</label>
          <select class="custom-select-options" id="translation-select"></select>
        </div>
        <div class="sidebar-item">
          <label for="tafsir-select" data-lang-key="tafsir">التفسير</label>
          <select class="custom-select-options" id="tafsir-select"></select>
        </div>
        <hr style="border-color: #4a4a4a;">
        <!-- Existing settings items -->
        <div class="sidebar-item">
          <label data-lang-key="language">Language</label>
          <div class="font-select-buttons" id="language-select-buttons">
            <button data-lang="ar" class="active">العربية</button>
            <button data-lang="en">English</button>
          </div>
        </div>
        <div class="sidebar-item">
          <label data-lang-key="arabic_font">Arabic Font</label>
          <div class="font-select-buttons" id="font-select-buttons">
            <button data-font="Uthmani">عثماني</button>
            <button data-font="Amiri">أميري</button>
            <button data-font="kitab" class="active">كتابي</button>
          </div>
        </div>
        <div class="sidebar-item">
          <label data-lang-key="arabic_font_size">Arabic Font Size</label>
          <div class="font-size-controls">
            <button id="font-size-decrease-btn">-</button>
            <span id="font-size-display" class="font-size-display">1</span>
            <button id="font-size-increase-btn">+</button>
          </div>
          <div class="font-preview-container">
            <p id="font-preview-text">أُولَٰئِكَ عَلَىٰ هُدًى مِنْ رَبِّهِمْ ۖ وَأُولَٰئِكَ هُمُ الْمُفْلِحُونَ</p>
          </div>
        </div>
        <div class="sidebar-item sidebar-item-switch">
          <label for="tafsir-toggle-switch" data-lang-key="tafsir_toggle">إيقاف تفسير علي ضغط آية</label>
          <label class="switch">
            <input type="checkbox" id="tafsir-toggle-switch">
            <span class="slider round"></span>
          </label>
        </div>
      </div>
    </div>

    <!-- Mobile Salah (Your Prayers) View -->
    <div class="mobile-salah-view" id="mobile-salah-view">
      <h3 class="salah-title"><i class="fa-solid fa-mosque" style="color:#1a73e8;"></i> Your Prayers</h3>
      <div id="salah-hijri-date" class="salah-date"></div>
      <div id="salah-prayer-list" class="prayer-list">
        <p style="text-align:center; font-size:12px; color:#a3a3a3;">Loading prayer times...</p>
      </div>
      <div id="salah-qibla-info" class="salah-qibla"></div>
      <a id="salah-adhan-btn" href="#" target="_blank" class="adhan-player-link-mobile">
        <i class="fa-solid fa-mosque"></i> Play Adhan Live
      </a>
      <button id="open-qibla-view-btn" class="qibla-btn-primary">
        <i class="fa-solid fa-compass"></i> Qibla Direction
      </button>
    </div>

    <!-- Mobile Qibla View -->
    <div class="mobile-qibla-view" id="mobile-qibla-view">
      <div class="qibla-header">
        <button id="qibla-back-btn" class="qibla-back-btn"><i class="fa-solid fa-arrow-left"></i></button>
        <h3><i class="fa-solid fa-kaaba" style="color:#f4c430;"></i> Qibla</h3>
        <div style="width: 36px;"></div>
      </div>
      <div id="qibla-compass-container" style="display: flex; flex-direction: column; align-items: center; gap: 30px; margin-top: 40px;">
        <div id="qibla-compass"
          style="width: 250px; height: 250px; border-radius: 50%; border: 6px solid #4a4a4a; background: #333333; display: flex; align-items: center; justify-content: center; position: relative; box-shadow: inset 0 0 20px rgba(0,0,0,0.5);">
          <div id="qibla-needle" style="font-size: 65px; transition: transform 0.2s ease-out; display: flex; align-items: center; justify-content: center; filter: drop-shadow(0 4px 6px rgba(0,0,0,0.5)); transform-origin: center center;">🕋</div>
        </div>
        <div id="qibla-degree-display" style="font-size: 36px; font-weight: 700; color: #1a73e8; font-family: 'Helvetica Neue', Arial, sans-serif;">--°</div>
        <p style="font-size: 14px; color: #888; text-align: center; max-width: 80%;">Rotate your device until the Kaaba points upwards.</p>
      </div>
    </div>

    <!-- Quran Buddy Chat View -->
    <div class="mobile-chat-view" id="mobile-chat-view">
      <div class="chat-card">
        <div class="chat-header">
          <h3>🤖 Quran Buddy</h3>
          <p>Your offline Quran assistant — no internet needed</p>
        </div>
        <div class="chat-messages" id="chat-messages">
          <div class="chat-bubble bot">
            <span class="bubble-label">Quran Buddy</span>
            Assalamu Alaikum! 👋 I'm your Quran companion. Ask me about any Surah, search for topics, or just say
            hello!
            Try asking:
          </div>
        </div>
        <div class="chat-quick-btns" id="chat-quick-btns">
          <button data-q="Tell me about Surah Al-Fatiha">Al-Fatiha</button>
          <button data-q="How many Surahs are there?">Surah count</button>
          <button data-q="Which Surahs were revealed in Makkah?">Makki Surahs</button>
          <button data-q="Random Ayah">Random Ayah</button>
          <button data-q="What is the longest Surah?">Longest Surah</button>
        </div>
        <div class="chat-input-area">
          <input type="text" id="chat-input" placeholder="Ask me anything about the Quran...">
          <button id="chat-send-btn"><i class="fa-solid fa-paper-plane"></i></button>
        </div>
      </div>
    </div>
  </div>
  </div>
  </div>

  </div>
  <button id="back-to-top" class="back-to-top" title="Back to Top"><i class="fa-solid fa-arrow-up"></i></button>

  <!-- Settings Sidebar - NOW ON RIGHT -->
  <div class="settings-sidebar" id="settings-sidebar">
    <div class="sidebar-header">
      <h2 data-lang-key="settings_title">Settings</h2>
      <button id="close-settings-btn">&times;</button>
    </div>
    <div class="sidebar-content">
      <!-- Theme is now the first item -->
      <div class="sidebar-item">
        <label data-lang-key="theme">المظهر</label>
        <div class="font-select-buttons" id="theme-select-buttons">
          <button data-theme="auto" data-lang-key="theme_auto">Auto</button>
          <button data-theme="light" data-lang-key="theme_light">Light</button>
          <button data-theme="sepia" data-lang-key="theme_sepia">Sepia</button>
          <button data-theme="dark" data-lang-key="theme_dark">Dark</button>
          <button data-theme="high-contrast" data-lang-key="theme_hc">High Contrast</button>
        </div>
        <div class="sidebar-item" id="sepia-options-container" style="display: none; margin-top: 10px;">
          <label for="sepia-theme-select" data-lang-key="sepia_style">Sepia Style</label>
          <select class="custom-select-options" id="sepia-theme-select">
            <option value="light" data-lang-key="sepia_light">Light</option>
            <option value="dark" data-lang-key="sepia_dark">Dark</option>
          </select>
        </div>
      </div>
      <!-- Moved from old reciter sidebar -->
      <div class="sidebar-item">
        <label for="surah-select" data-lang-key="surah">السورة</label>
        <select class="custom-select-options" id="surah-select"></select>
      </div>
      <div class="sidebar-item">
        <label for="reciter-select" data-lang-key="reciter">اختر القارئ</label>
        <select class="custom-select-options" id="reciter-select"></select>
      </div>
      <div class="sidebar-item">
        <label for="translation-select" data-lang-key="translation">الترجمة</label>
        <select class="custom-select-options" id="translation-select"></select>
      </div>
      <div class="sidebar-item">
        <label for="tafsir-select" data-lang-key="tafsir">التفسير</label>
        <select class="custom-select-options" id="tafsir-select"></select>
      </div>
      <hr style="border-color: #4a4a4a;">
      <!-- Existing settings items -->
      <div class="sidebar-item">
        <label data-lang-key="language">Language</label>
        <div class="font-select-buttons" id="language-select-buttons">
          <button data-lang="ar" class="active">العربية</button>
          <button data-lang="en">English</button>
        </div>
      </div>
      <div class="sidebar-item">
        <label data-lang-key="arabic_font">Arabic Font</label>
        <div class="font-select-buttons" id="font-select-buttons">
          <button data-font="Uthmani">عثماني</button>
          <button data-font="Amiri">أميري</button>
          <button data-font="kitab" class="active">كتابي</button>
        </div>
      </div>
      <div class="sidebar-item">
        <label data-lang-key="arabic_font_size">Arabic Font Size</label>
        <div class="font-size-controls">
          <button id="font-size-decrease-btn">-</button>
          <span id="font-size-display" class="font-size-display">1</span>
          <button id="font-size-increase-btn">+</button>
        </div>
        <div class="font-preview-container">
          <p id="font-preview-text">أُولَٰئِكَ عَلَىٰ هُدًى مِنْ رَبِّهِمْ ۖ وَأُولَٰئِكَ هُمُ الْمُفْلِحُونَ</p>
        </div>
      </div>
      <div class="sidebar-item sidebar-item-switch">
        <label for="tafsir-toggle-switch" data-lang-key="tafsir_toggle">إيقاف تفسير علي ضغط آية</label>
        <label class="switch">
          <input type="checkbox" id="tafsir-toggle-switch">
          <span class="slider round"></span>
        </label>
      </div>
    </div>
  </div>

  <div class="audio-player-container" id="audio-player-container">
    <div class="audio-player-header">
      <span id="player-title" class="audio-player-title"></span>
      <div class="player-header-controls">
        <button id="download-surah-btn" class="header-btn" title="Download Surah"><i
            class="fa-solid fa-download"></i></button>
        <button id="player-settings-btn" class="player-settings-btn"><i class="fa-solid fa-gear"></i></button>
        <button id="minimize-player-btn" class="header-btn"><i class="fa-solid fa-chevron-down"></i></button>
        <button id="expand-player-btn" class="header-btn hide"><i class="fa-solid fa-chevron-up"></i></button>
        <button id="close-player-btn" class="header-btn"><i class="fa-solid fa-times"></i></button>
      </div>
    </div>
    <div class="player-controls">
      <button id="backward-btn" aria-label="Previous Surah"><i class="fa-solid fa-backward-step"></i></button>
      <button id="skip-backward-btn" aria-label="Skip Backward 10s"><i class="fa-solid fa-rotate-left"></i></button>
      <button id="play-pause-btn-audio" class="play-pause-btn" aria-label="Play or Pause"><i
          class="fa-solid fa-play"></i></button>
      <button id="skip-forward-btn" aria-label="Skip Forward 10s"><i class="fa-solid fa-rotate-right"></i></button>
      <button id="forward-btn" aria-label="Next Surah"><i class="fa-solid fa-forward-step"></i></button>
    </div>
    <div class="progress-bar-container" id="progress-bar-container">
      <div class="progress-bar" id="progress-bar"></div>
    </div>
    <div class="time-labels">
      <span id="current-time">0:00</span>
      <span id="total-duration">0:00</span>
    </div>
    <div class="volume-container">
      <i class="fa-solid fa-volume-low"></i>
      <input type="range" id="volume-slider" min="0" max="1" step="0.01" value="1">
      <i class="fa-solid fa-volume-high"></i>
    </div>
    <div class="player-controls-collapsed">
      <button id="play-pause-btn-collapsed"><i class="fa-solid fa-play"></i></button>
      <button id="player-settings-btn-collapsed" class="player-settings-btn"><i class="fa-solid fa-gear"></i></button>
    </div>
  </div>

  <!-- Player Settings Popup -->
  <div id="player-settings-popup" class="player-settings-popup hide">
    <div id="player-settings-main" class="player-settings-view">
      <div class="player-settings-item" data-view="playback">
        <div class="player-settings-item-label">
          <i class="fa-solid fa-play-circle"></i> <span>Playback</span>
        </div>
        <i class="fa-solid fa-chevron-right"></i>
      </div>
      <div class="player-settings-item" data-view="accessibility">
        <div class="player-settings-item-label">
          <i class="fa-solid fa-universal-access"></i> <span>Accessibility</span>
        </div>
        <i class="fa-solid fa-chevron-right"></i>
      </div>
      <div class="player-settings-item" data-view="audio">
        <div class="player-settings-item-label">
          <i class="fa-solid fa-volume-high"></i> <span>Audio</span>
        </div>
        <i class="fa-solid fa-chevron-right"></i>
      </div>
    </div>

    <div id="player-settings-playback" class="player-settings-view hide">
      <div class="player-settings-header">
        <button class="player-settings-back-btn" data-view="main"><i class="fa-solid fa-arrow-left"></i></button>
        <span>Playback</span>
      </div>
      <div class="player-settings-row">
        <label for="loop-toggle">Loop</label>
        <label class="switch">
          <input type="checkbox" id="loop-toggle">
          <span class="slider round"></span>
        </label>
      </div>
      <div class="player-settings-row">
        <label for="speed-slider">Speed</label>
        <span id="speed-value-display">Normal</span>
      </div>
      <div class="player-settings-row">
        <div class="player-settings-slider-container">
          <i class="fa-solid fa-tortoise"></i>
          <input type="range" id="speed-slider" min="0.5" max="2" step="0.25" value="1">
          <i class="fa-solid fa-rabbit"></i>
        </div>
      </div>
    </div>

    <div id="player-settings-accessibility" class="player-settings-view hide">
      <div class="player-settings-header">
        <button class="player-settings-back-btn" data-view="main"><i class="fa-solid fa-arrow-left"></i></button>
        <span>Accessibility</span>
      </div>
      <div class="player-settings-row">
        <label for="announcements-toggle">Announcements</label>
        <label class="switch">
          <input type="checkbox" id="announcements-toggle" checked>
          <span class="slider round"></span>
        </label>
      </div>
    </div>

    <div id="player-settings-audio" class="player-settings-view hide">
      <div class="player-settings-header">
        <button class="player-settings-back-btn" data-view="main"><i class="fa-solid fa-arrow-left"></i></button>
        <span>Audio</span>
        <div class="player-settings-actions">
          <button id="airplay-btn"><i class="fa-brands fa-apple"></i> <span>AirPlay</span></button>
          <button id="chromecast-btn"><i class="fa-brands fa-chromecast"></i> <span>Chrome Cast</span></button>
        </div>
      </div>
    </div>
  </div>

  <!-- Audio Elements -->
  <audio id="surah-audio" style="display: none;"></audio>
  <audio id="ayah-audio" style="display: none;"></audio>
  <div id="toast-notification" class="toast">
    <div class="toast-icon">
      <i class="fa-solid fa-check"></i>
    </div>
    <div class="toast-content">
      <p class="toast-title">Success</p>
      <p class="toast-message">Your message here.</p>
    </div>
    <button id="toast-close-btn" class="toast-close">&times;</button>
  </div>
  <div id="offline-status-bar">
    <p>You are currently offline</p>
    <button id="offline-close-btn">&times;</button>
  </div>
  <script type="text/javascript" src="https://www.gstatic.com/cv/js/sender/v1/cast_sender.js?loadCastFramework=1"
    defer></script>
  <script>
    "serviceWorker" in navigator && window.addEventListener("load", () => {
      navigator.serviceWorker.register("/sw.js").then(e => {
        console.log("ServiceWorker registration successful with scope: ", e.scope)
      }, e => {
        console.log("ServiceWorker registration failed: ", e)
      })
    });
    const surahSelect = document.getElementById("surah-select"),
      reciterSelect = document.getElementById("reciter-select"),
      translationSelect = document.getElementById("translation-select"),
      tafsirSelect = document.getElementById("tafsir-select"),
      surahAudio = document.getElementById("surah-audio");
    window.addEventListener("load", () => {
      const skeleton = document.getElementById('loading-skeleton');
      if (skeleton) {
        skeleton.style.opacity = '0';
        setTimeout(() => skeleton.style.visibility = 'hidden', 300);
      }
    });

    const surahDisplay = document.getElementById("surah-display"),
      openSettingsBtn = document.getElementById("open-settings-btn"),
      mainPlayBtn = document.getElementById("main-play-btn"),
      surahButtonsContainer = document.getElementById("surah-buttons-container"),
      juzContainer = document.getElementById("juz-container"),
      header = document.querySelector(".header"),
      controlsContainer = document.getElementById("controls-container"),
      searchBar = document.getElementById("search-bar"),
      searchButton = document.getElementById("search-button"),
      voiceSearchBtn = document.getElementById("voice-search-btn"),
      searchLangSelect = document.getElementById("search-lang-select"),
      searchResultsContainer = document.getElementById("search-results-container"),
      audioPlayerContainer = document.getElementById("audio-player-container"),
      playerTitle = document.getElementById("player-title"),
      closePlayerBtn = document.getElementById("close-player-btn"),
      playPauseBtnAudio = document.getElementById("play-pause-btn-audio"),
      playPauseBtnCollapsed = document.getElementById("play-pause-btn-collapsed"),
      progressBar = document.getElementById("progress-bar"),
      progressBarContainer = document.getElementById("progress-bar-container"),
      currentTimeEl = document.getElementById("current-time"),
      totalDurationEl = document.getElementById("total-duration"),
      volumeSlider = document.getElementById("volume-slider"),
      skipForwardBtn = document.getElementById("skip-forward-btn"),
      skipBackwardBtn = document.getElementById("skip-backward-btn"),
      forwardBtn = document.getElementById("forward-btn"),
      backwardBtn = document.getElementById("backward-btn"),
      downloadSurahBtn = document.getElementById("download-surah-btn"),
      minimizePlayerBtn = document.getElementById("minimize-player-btn"),
      expandPlayerBtn = document.getElementById("expand-player-btn"),
      tafsirToggleSwitch = document.getElementById("tafsir-toggle-switch"),
      openInfoBtn = document.getElementById("open-info-btn"),
      infoSidebar = document.getElementById("info-sidebar"),
      closeInfoBtn = document.getElementById("close-info-btn"),
      homeBtn = document.getElementById("home-btn"),
      settingsSidebar = document.getElementById("settings-sidebar"),
      closeSettingsBtn = document.getElementById("close-settings-btn"),
      headerSettingsBtn = document.getElementById("header-settings-btn"),
      themeSelectButtons = document.getElementById("theme-select-buttons"),
      sepiaOptionsContainer = document.getElementById("sepia-options-container"),
      sepiaThemeSelect = document.getElementById("sepia-theme-select"),
      languageSelectButtons = document.getElementById("language-select-buttons"),
      fontSelectButtons = document.getElementById("font-select-buttons"),
      fontSizeIncreaseBtn = document.getElementById("font-size-increase-btn"),
      fontSizeDecreaseBtn = document.getElementById("font-size-decrease-btn"),
      fontSizeDisplay = document.getElementById("font-size-display"),
      surahListControls = document.getElementById("surah-list-controls"),
      surahListTabs = document.getElementById("surah-list-tabs"),
      sortOrderBtn = document.getElementById("sort-order-btn"),
      playerSettingsBtn = document.querySelector(".player-settings-btn:not(.collapsed)"),
      playerSettingsBtnCollapsed = document.getElementById("player-settings-btn-collapsed"),
      playerSettingsPopup = document.getElementById("player-settings-popup"),
      loopToggle = document.getElementById("loop-toggle"),
      speedSlider = document.getElementById("speed-slider"),
      boostSlider = document.getElementById("boost-slider"),
      boostValue = document.getElementById("boost-value"),
      announcementsToggle = document.getElementById("announcements-toggle"),
      readingProgressContainer = document.getElementById("reading-progress-container"),
      readingProgressBar = document.getElementById("reading-progress-bar"),
      breadcrumbsContainer = document.getElementById("breadcrumbs-container"),
      surahsLink = document.getElementById("surahs-link"),
      juzsLink = document.getElementById("juzs-link"),
      shareLink = document.getElementById("share-link"),
      sidebarSettingsLink = document.getElementById("sidebar-settings-link"),
      surahTabButton = document.querySelector('#surah-list-tabs button[data-sort="number"]'),
      juzTabButton = document.querySelector('#surah-list-tabs button[data-sort="juz"]'),
      prayerTimesContainer = document.getElementById("prayer-times-container");
    let surahsData = [],
      juzsData = [],
      searchTimeout, currentSurahId = null,
      currentSurahData = null,
      originalSurahContent = "",
      currentFontSize = 1,
      currentSort = {
        by: "number",
        order: "asc"
      },
      currentLanguage = "ar";
    const translations = {
      en: {
        search_placeholder: "Search in Quran",
        settings_btn: "Settings",
        listen: "Listen",
        stop: "Stop",
        surahs: "Surahs",
        juz: "Juz",
        your_prayers: "Your Prayers",
        sort_order_asc: "Sort: Ascending",
        sort_order_desc: "Sort: Descending",
        settings: "Settings",
        settings_title: "Settings",
        reciters: "Reciters",
        favorites: "Favorites",
        surah: "Surah",
        reciter: "Reciter",
        translation: "Translation",
        tafsir: "Tafsir",
        tafsir_toggle: "Disable Tafsir on Ayah Click",
        theme: "Theme",
        theme_auto: "Auto",
        theme_light: "Light",
        theme_sepia: "Sepia",
        theme_dark: "Dark",
        theme_hc: "High Contrast",
        sepia_style: "Sepia Style",
        sepia_light: "Light",
        sepia_dark: "Dark",
        language: "Language",
        arabic_font: "Arabic Font",
        arabic_font_size: "Arabic Font Size",
        back_to_surah: "Back to Surah",
        ayah: "Ayah",
        ayahs_plural: "Ayahs",
        download: "Download",
        info: "Information",
        home: "Quran",
        about_us: "About Us",
        contact_us: "Contact Us",
        request_features: "Request Features",
        jump_to_ayah: "Jump to Ayah",
        copy: "Copy",
        last_read: "Last Read"
      },
      ar: {
        search_placeholder: "ابحث في القرآن",
        settings_btn: "الإعدادات",
        listen: "استمع",
        stop: "وقف",
        surahs: "السور",
        juz: "الجزء",
        your_prayers: "صلاتك",
        sort_order_asc: "الترتيب: تصاعدي",
        sort_order_desc: "الترتيب: تنازلي",
        settings: "الإعدادات",
        settings_title: "الإعدادات",
        surah: "السورة",
        reciter: "اختر القارئ",
        translation: "الترجمة",
        tafsir: "التفسير",
        tafsir_toggle: "إيقاف تفسير علي ضغط آية",
        theme: "المظهر",
        theme_auto: "تلقائي",
        theme_light: "فاتح",
        theme_sepia: "بني",
        theme_dark: "داكن",
        theme_hc: "تباين عالٍ",
        sepia_style: "نمط البني",
        sepia_light: "فاتح",
        sepia_dark: "داكن",
        language: "اللغة",
        arabic_font: "الخط العربي",
        arabic_font_size: "حجم الخط العربي",
        back_to_surah: "العودة إلى السورة",
        ayah: "الآية",
        ayahs_plural: "الآيات",
        download: "تحميل",
        info: "معلومات",
        home: "القرآن",
        about_us: "من نحن",
        contact_us: "اتصل بنا",
        request_features: "طلب ميزات",
        jump_to_ayah: "الانتقال إلى آية",
        copy: "نسخ",
        last_read: "آخر قراءة"
      }
    },
      delay = e => new Promise(t => setTimeout(t, e));

    function detectSearchLanguage(e) {
      return /[\u0600-\u06FF]/.test(e) ? "quran-uthmani" : /[àâçéèêëîïôûùüÿñæœ]/i.test(e) ? "fr.hamidullah" : "en.sahih"
    }

    function createDiacriticInsensitiveRegex(e) {
      let t = e.replace(/[-\/\\^$*+?.()|[\]{}]/g, "\\$&"),
        a = t.split("").join("[ً-ْ]*");
      return RegExp(a, "gi")
    }

    function setLanguage(e) {
      currentLanguage = e, document.documentElement.lang = e, document.body.dir = "ar" === e ? "rtl" : "ltr", document.querySelectorAll("[data-lang-key]").forEach(t => {
        let a = t.dataset.langKey,
          n = translations[e][a];
        if (n) {
          if (void 0 !== t.placeholder) t.placeholder = n;
          else if (a.startsWith("sort_order")) {
            let s = t.querySelector("i").outerHTML;
            t.innerHTML = `${n} ${s}`
          } else t.textContent = n
        }
      }), document.querySelectorAll("#language-select-buttons button").forEach(t => {
        t.classList.toggle("active", t.dataset.lang === e)
      }), localStorage.setItem("language", e), surahsData.length > 0 && (sortAndRenderSurahs(), updateSurahSelectOptions(), updatePlayerTitle()), populateReciterDropdown(), (document.querySelector('.surah-list-tabs button[data-sort="reciters"]')?.classList.contains('active')) && renderRecitersGrid(), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }
    const darkThemeMq = window.matchMedia("(prefers-color-scheme: dark)");

    function applyTheme(e) {
      let t = e;
      if (document.body.classList.remove("light-theme", "dark-theme", "sepia-light-theme", "sepia-dark-theme", "high-contrast-theme"), "auto" === e && (t = darkThemeMq.matches ? "dark" : "light"), sepiaOptionsContainer.style.display = "sepia" === e ? "block" : "none", "sepia" === e) {
        let a = sepiaThemeSelect.value;
        t = `sepia-${a}`
      }
      "high-contrast" === e && (t = "high-contrast"), "auto" !== t && document.body.classList.add(`${t}-theme`), document.querySelectorAll("#theme-select-buttons button").forEach(t => {
        t.classList.toggle("active", t.dataset.theme === e)
      }), localStorage.setItem("theme", e), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }

    function convertToEasternArabic(e) {
      let t = ["٠", "١", "٢", "٣", "٤", "٥", "٦", "٧", "٨", "٩"];
      return String(e).split("").map(e => t[e] || e).join("")
    }

    function formatTime(e) {
      let t = Math.floor(e % 60);
      return `${Math.floor(e / 60)}:${t < 10 ? "0" : ""}${t}`
    }

    async function downloadAudioFile(url, filename) {
      const fallbackDownload = () => {
        console.warn("Blob downloads failed, falling back to new tab/direct link");
        const link = document.createElement('a');
        link.href = url;
        link.target = "_blank";
        link.download = filename;
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
        showToast("If it opens in a new tab, click the three dots and select 'Download'", "info");
      };

      try {
        showToast(currentLanguage === 'ar' ? "جاري التحميل..." : "Starting download...", "info");

        // Attempt 1: Corsproxy.io proxy (faster)
        const proxyUrl = "https://corsproxy.io/?" + encodeURIComponent(url);
        let response = await fetch(proxyUrl);

        if (!response.ok) {
          // Attempt 2: Direct fetch 
          response = await fetch(url, { mode: 'cors', credentials: 'omit' });
        }

        if (!response.ok) throw new Error("Both proxy and direct fetch failed");

        const blob = await response.blob();
        const blobUrl = window.URL.createObjectURL(blob);
        const link = document.createElement('a');
        link.href = blobUrl;
        link.download = filename;
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
        window.URL.revokeObjectURL(blobUrl);
        showToast("Download completed!", "success");
      } catch (error) {
        fallbackDownload();
      }
    }

    function saveLastRead(surahId, ayahId = null) {
      localStorage.setItem("lastRead", JSON.stringify({ surahId, ayahId, timestamp: Date.now() }));
    }

    function jumpToAyah() {
      const input = document.getElementById("jump-ayah-input");
      const ayahId = parseInt(input.value);
      if (isNaN(ayahId) || ayahId < 1) return;

      const ayahEl = document.querySelector(`.ayah-container-full-surah[data-ayah-id="${ayahId}"]`);
      if (ayahEl) {
        ayahEl.scrollIntoView({ behavior: "smooth", block: "center" });
        ayahEl.classList.add("ayah-highlight");
        setTimeout(() => ayahEl.classList.remove("ayah-highlight"), 2000);
      } else {
        showToast("Ayah not found in this Surah.", "info");
      }
    }

    async function copyAyahToClipboard(text, translation, reference) {
      const fullText = `${text}\n\n${translation}\n\n(${reference})`;
      try {
        await navigator.clipboard.writeText(fullText);
        showToast("Ayah copied to clipboard!", "success");
      } catch (err) {
        console.error("Failed to copy:", err);
        showToast("Failed to copy Ayah.", "error");
      }
    }

    function setTheme(theme) {
      applyTheme(theme);
      // Sync desktop buttons if they exist
      const desktopButtons = document.querySelectorAll("#theme-select-buttons button");
      desktopButtons.forEach(btn => btn.classList.toggle("active", btn.dataset.theme === theme));

      // Sync mobile buttons
      const mobileButtons = document.querySelectorAll("#mobile-theme-select-buttons button");
      mobileButtons.forEach(btn => btn.classList.toggle("active", btn.dataset.theme === theme));

      localStorage.setItem("theme", theme);
    }

    function closeAllSidebars() {
      infoSidebar.classList.remove("open"), settingsSidebar.classList.remove("open"), openInfoBtn.classList.remove("open"), headerSettingsBtn.classList.remove("open")
    }

    function updateBreadcrumbs(items) {
      if (!breadcrumbsContainer) return;
      breadcrumbsContainer.innerHTML = "";

      const homeLi = document.createElement("li");
      const homeLink = document.createElement("a");
      homeLink.href = "#";
      homeLink.textContent = translations[currentLanguage].home;
      homeLink.addEventListener("click", (e) => {
        e.preventDefault();
        resetToHomeView();
      });
      homeLi.appendChild(homeLink);
      breadcrumbsContainer.appendChild(homeLi);

      items.forEach((item, index) => {
        const li = document.createElement("li");
        if (index === items.length - 1) {
          li.textContent = item.text;
        } else {
          const a = document.createElement("a");
          a.href = item.link || "#";
          a.textContent = item.text;
          if (item.onClick) a.addEventListener("click", (e) => { e.preventDefault(); item.onClick(); });
          li.appendChild(a);
        }
        breadcrumbsContainer.appendChild(li);
      });
    }

    function highlightAyah(ayahId) {
      document.querySelectorAll(".ayah-container-full-surah, .ayah-block").forEach(el => el.classList.remove("ayah-highlight"));
      const ayahEl = document.querySelector(`.ayah-container-full-surah[data-ayah-id="${ayahId}"]`);
      if (ayahEl) {
        ayahEl.classList.add("ayah-highlight");
        ayahEl.scrollIntoView({ behavior: "smooth", block: "center" });
      }
    }

    function updateFontSize(e) {
      let t = document.querySelectorAll(".ayah-block, #clickable-ayahs-container .ayah-block"),
        a = 38 + 4 * e;
      t.forEach(e => {
        e.style.fontSize = `${a}px`
      });
      let n = document.getElementById("font-preview-text");
      n && (n.style.fontSize = `${22 + 2 * e}px`), fontSizeDisplay.textContent = e, localStorage.setItem("fontSizeLevel", e), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }

    function updateFontFamily(e) {
      let t = document.querySelectorAll(".ayah-block, #font-preview-text, #clickable-ayahs-container .ayah-block");
      t.forEach(t => {
        t && (t.style.fontFamily = `'${e}', serif`)
      }), localStorage.setItem("selectedFont", e), document.querySelectorAll("#font-select-buttons button").forEach(t => {
        t.classList.toggle("active", t.dataset.font === e)
      }), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }

    function renderSurahCards(e) {
      surahButtonsContainer.innerHTML = "", e.forEach(e => {
        let container = document.createElement("div");
        container.className = "surah-card-container";

        let card = document.createElement("div");
        card.className = "surah-card";
        card.dataset.surahId = e.number;

        // Front
        let front = document.createElement("div");
        front.className = "surah-card-front";

        let num = document.createElement("div");
        num.className = "surah-card-number", num.textContent = convertToEasternArabic(e.number);

        let details = document.createElement("div");
        details.className = "surah-card-details";

        let name = document.createElement("h3");
        name.className = "surah-card-name", name.textContent = "en" === currentLanguage ? e.englishName : e.name;

        let info = document.createElement("p");
        info.className = "surah-card-info", info.textContent = `${convertToEasternArabic(e.numberOfAyahs)} ${translations[currentLanguage].ayahs_plural}`;

        details.appendChild(name), details.appendChild(info);

        let icon = document.createElement("div");
        icon.className = "surah-card-name-icon", icon.textContent = e.name.replace("سُورَةُ ٱلْ", "");

        front.appendChild(num), front.appendChild(details), front.appendChild(icon);

        // Back
        let back = document.createElement("div");
        back.className = "surah-card-back";
        back.innerHTML = `
          <h4>${e.englishNameTranslation}</h4>
          <p>Revelation: ${e.revelationType}</p>
          <p>Read Surah <i class="fa-solid fa-arrow-right"></i></p>
        `;

        card.appendChild(front), card.appendChild(back);
        container.appendChild(card);
        surahButtonsContainer.appendChild(container);

        // Add click listener to the card
        card.addEventListener("click", () => {
          surahSelect.value = e.number;
          fetchSurahContent(e.number);
          prepareAudioSource();
          updateDisplayVisibility();
        });
      })
    }

    function sortAndRenderSurahs() {
      let e = [...surahsData];
      e.sort((e, t) => "number" === currentSort.by ? e.number - t.number : 0), "desc" === currentSort.order && e.reverse(), renderSurahCards(e)
    }

    function updateSurahSelectOptions() {
      let e = surahSelect.options;
      for (let t = 0; t < e.length; t++) {
        let a = e[t];
        if (a.value && "none" !== a.value) {
          let n = surahsData.find(e => e.number == a.value);
          n && (a.textContent = "en" === currentLanguage ? `${n.number}. ${n.englishName}` : `${n.number}. ${n.name}`)
        }
      }
    }
    async function fetchAndDisplaySurahs() {
      try {
        surahSelect.innerHTML = '<option value="none">Loading Surahs...</option>';
        surahButtonsContainer.innerHTML = Array(12).fill('<div class="skeleton skeleton-card"></div>').join("");
        let e = await fetch("https://api.alquran.cloud/v1/surah"),
          t = await e.json();
        if (200 !== t.code) throw Error("Failed to fetch surahs");
        surahsData = t.data, surahSelect.innerHTML = '<option value="none" data-lang-key="select_surah">Select Surah</option>', surahsData.forEach(e => {
          let t = document.createElement("option");
          t.value = e.number, t.textContent = `${e.number}. ${e.englishName}`, surahSelect.appendChild(t)
        }), sortAndRenderSurahs()
      } catch (a) {
        console.error("Error fetching surah list:", a), surahButtonsContainer.innerHTML = '<p style="text-align: center; color: #e74c3c;">Error loading surahs. Please try again later.</p>'
      }
    }

    async function fetchSurahContent(e) {
      let t = translationSelect.value;
      try {
        surahDisplay.innerHTML = `
          <div class="skeleton skeleton-text" style="width: 40%; margin: 20px auto;"></div>
          <div class="skeleton skeleton-text" style="width: 60%; margin: 10px auto;"></div>
          <div id="full-surah-container">
            ${Array(5).fill('<div class="skeleton skeleton-card" style="height: 60px;"></div>').join("")}
          </div>
        `;
        let a = await fetch(`https://api.alquran.cloud/v1/surah/${e}/quran-uthmani`),
          n = await a.json();
        if (200 !== n.code || !n.data) throw Error("Arabic surah could not be fetched.");
        let s = null;
        if ("none" !== t) {
          let r = await fetch(`https://api.alquran.cloud/v1/surah/${e}/${t}`);
          s = await r.json()
        }
        let i = "en" === currentLanguage ? n.data.englishName : n.data.name;
        document.title = `QuranOnTheWeb.net | ${i}`, updateBreadcrumbs([{ text: i }]);
        let l = `
            <div class="surah-header-premium">
              <h2 style="text-align: center; margin-bottom: 5px;">${i}</h2>
              <div class="surah-meta-pill">
                <div style="display: flex; flex-wrap: wrap; justify-content: center; align-items: center; gap: 8px; direction: ltr;">
                  <span>${n.data.englishName}</span> &bull; 
                  <span>${n.data.revelationType}</span> &bull; 
                  <span>${n.data.numberOfAyahs} Ayahs</span>
                </div>
                <div class="jump-to-ayah-container" dir="${currentLanguage === 'ar' ? 'rtl' : 'ltr'}">
                  <span data-lang-key="jump_to_ayah" style="font-size: 15px; opacity: 0.9;">${translations[currentLanguage].jump_to_ayah}</span>
                  <input type="number" id="jump-ayah-input" min="1" max="${n.data.numberOfAyahs}" placeholder="#" style="width: 55px; background: transparent; border: none; text-align: center; font-size: 16px; font-weight: bold; outline: none; padding: 4px;" dir="ltr">
                  <button class="play-button" style="width: 34px; height: 34px; border-radius: 50%; padding: 0; min-width: auto; background: #1a73e8; color: white; display: flex; align-items: center; justify-content: center;" onclick="jumpToAyah()"><i class="fa-solid ${currentLanguage === 'ar' ? 'fa-arrow-left' : 'fa-arrow-right'}" style="font-size: 14px;"></i></button>
                  <button title="Jump to Last Stopped Ayah" onclick="jumpToLastStopped('${e}')" style="width: 34px; height: 34px; border-radius: 50%; border:none; background: #ff9800; color: white; cursor: pointer; margin-left: 5px; margin-right: 5px; display: flex; align-items: center; justify-content: center;"><i class="fa-solid fa-clock-rotate-left"></i></button>
                  <button title="View Notes / Comments" onclick="showSurahNotes('${e}', '${i}')" style="width: 34px; height: 34px; border-radius: 50%; border:none; background: #9c27b0; color: white; cursor: pointer; display: flex; align-items: center; justify-content: center;"><i class="fa-solid fa-comment-dots"></i></button>
                </div>
              </div>
            </div>
            <hr style="border-color: rgba(255,255,255,0.1); margin: 20px 0;">
            <div id="full-surah-container">
                <div id="clickable-ayahs-container" class="ayah-container-full-surah"></div>
            </div>
        `;
        surahDisplay.innerHTML = l;
        let o = document.getElementById("clickable-ayahs-container");
        n.data.ayahs.forEach(t => {
          let a = t.text.includes("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ") && 1 === t.numberInSurah && "1" != e && "9" != e;
          if (a) {
            // bismillah
          } else {
            // normal ayah
          }
          let n = `ayah-block ${a ? "bismillah" : ""}`,
            s = `ayah-container-full-surah ${a ? "bismillah-container" : ""}`,
            r = document.createElement("div");
          r.className = s, r.dataset.surahId = e, r.dataset.ayahId = t.numberInSurah;
          r.innerHTML = `
            <span class="${n}">${t.text}</span> 
            <span class="ayah-number">${convertToEasternArabic(t.numberInSurah)}</span>
            <div style="display:inline-flex; align-items:center; gap:8px;">
              <button class="copy-btn" title="Copy Ayah" onclick="event.stopPropagation(); copyAyahToClipboard('${t.text.replace(/'/g, "\\\'")}', '', '${i}:${t.numberInSurah}')">
                <i class="fa-solid fa-clone"></i>
              </button>
              <button class="note-btn" title="Add Note to this Ayah" onclick="event.stopPropagation(); addAyahNote('${e}', '${t.numberInSurah}')" style="background: none; border: none; color: #a3a3a3; cursor: pointer; font-size: 14px; padding: 5px;">
                <i class="fa-solid fa-bookmark"></i>
              </button>
            </div>
          `;
          o.appendChild(r)
        }), originalSurahContent = surahDisplay.innerHTML, updateDisplayVisibility(), updateSurahContentDisplay(), attachClickableAyahListener(), updateFontSize(currentFontSize);
        let h = document.querySelector("#font-select-buttons button.active");
        h && updateFontFamily(h.dataset.font)
      } catch (p) {
        surahDisplay.innerHTML = `<p style="text-align: center; direction: ltr;">Error fetching surah: ${p.message}</p>`, console.error("Error:", p)
      }
    }
    async function populateReciterDropdown() {
      try {
        if (recitersData.length === 0) await fetchReciters();

        const currentVal = reciterSelect.value;
        reciterSelect.innerHTML = "";
        let option = document.createElement("option");
        option.value = "none", option.textContent = currentLanguage === 'ar' ? "لم يتم اختيار قارئ" : "No Reciter Selected", reciterSelect.appendChild(option);

        // Sort based on priority: Haitham > Yasser > Alafasy
        const priorityOrder = ["ar.haithamaldokhin", "qdc.yasser_ad-dussary.mp3", "ar.alafasy"];
        const sortedList = [...recitersData].sort((a, b) => {
          const pA = priorityOrder.indexOf(a.identifier);
          const pB = priorityOrder.indexOf(b.identifier);
          if (pA !== -1 && pB !== -1) return pA - pB;
          if (pA !== -1) return -1;
          if (pB !== -1) return 1;
          const nameA = currentLanguage === 'ar' ? (a.name || a.englishName) : a.englishName;
          const nameB = currentLanguage === 'ar' ? (b.name || b.englishName) : b.englishName;
          return nameA.localeCompare(nameB);
        });

        sortedList.forEach(e => {
          let t = document.createElement("option");
          t.value = e.identifier;
          t.textContent = currentLanguage === 'ar' ? (e.name || e.englishName) : e.englishName;
          reciterSelect.appendChild(t);
        });
        reciterSelect.value = currentVal;
      } catch (i) {
        console.error("Error populating reciters:", i), reciterSelect.innerHTML = `<option>${currentLanguage === 'ar' ? "خطأ في تحميل القراء" : "Error loading reciters"}</option>`
      }
    }
    async function populateContentDropdowns() {
      console.log("Fetching Translation and Tafsir editions...");
      try {
        let e = await fetch("https://api.alquran.cloud/v1/edition/format/text"),
          t = await e.json();
        console.log("Editions loaded successfully:", t.data);
        let a = t.data.filter(e => "translation" === e.type),
          n = t.data.filter(e => "tafsir" === e.type),
          s = localStorage.getItem("lastTranslation");
        localStorage.getItem("lastTafsir");
        let r = document.createElement("option");
        r.value = "none", r.textContent = "No Translation", translationSelect.appendChild(r), a.forEach(e => {
          let t = document.createElement("option");
          t.value = e.identifier, t.textContent = e.englishName, translationSelect.appendChild(t)
        });
        let i = document.createElement("option");
        i.value = "none", i.textContent = "No Tafsir", tafsirSelect.appendChild(i), n.forEach(e => {
          let t = document.createElement("option");
          t.value = e.identifier, t.textContent = e.englishName, tafsirSelect.appendChild(t)
        })
        s ? translationSelect.value = s : translationSelect.value = "en.asad", tafsirSelect.value = "ar.muyassar"
      } catch (l) {
        console.error("Error fetching editions:", l), translationSelect.innerHTML = "<option>Error loading translations</option>", tafsirSelect.innerHTML = "<p>Error loading tafsirs</p>"
      }
    }

    function getAudioUrl(t, a, n) {
      let r, i = a.toString().split(":").shift(),
        l = i.padStart(3, "0");
      if ("ar.haithamaldokhin" === t) return `https://corsproxy.io/?${encodeURIComponent(`https://cdn.islam-online.net/data/full/haitham-al-dukhin/${l}.mp3`)}`;
      if ("qdc.yasser_ad-dussary.mp3" === t) {
        return `https://corsproxy.io/?${encodeURIComponent(`https://podcasts.qurancentral.com/yasser-al-dossari/${l}.mp3`)}`;
      }

      // New QDC reciters
      if (t.startsWith("qdc.")) {
        const parts = t.split("."); // qdc.reciter.type
        const reciter = parts[1];
        const type = parts[2];
        return `https://download.quranicaudio.com/qdc/${reciter}/${type}/${i}.mp3`;
      }

      // Special padded reciters from quranicaudio.com
      if (t === "quran.maher_almu3aiqly") return `https://download.quranicaudio.com/quran/maher_almu3aiqly/year1440//${l}.mp3`;
      if (t === "quran.ahmed_al-ajamy") return `https://download.quranicaudio.com/quran/ahmed_ibn_3ali_al-3ajamy//${l}.mp3`;

      return `${n ? "https://cdn.islamic.network/quran/audio-surah" : "https://cdn.islamic.network/quran/audio"}/128/${t}/${a}.mp3`;
    }

    function showToast(message, type = 'info') {
      let container = document.getElementById('toast-container');
      if (!container) {
        container = document.createElement('div');
        container.id = 'toast-container';
        container.className = 'toast-container';
        document.body.appendChild(container);
      }
      const toast = document.createElement('div');
      toast.className = `toast ${type}`;
      toast.textContent = message;
      container.appendChild(toast);
      setTimeout(() => { if (toast.parentNode) toast.remove(); }, 3500);
    }

    function playAudioWithFallback(e, t, a, n, s = !1) {
      let r = getAudioUrl(t, a, n);
      if (("ar.haithamaldokhin" === t || "ar.yasseraldossari" === t) && !n) {
        let o = document.getElementById("ayah-audio");
        o && !o.paused && o.pause();
        return
      }
      e.src !== r && (e.src = r);
      let c = () => {
        console.warn("Failed to load primary audio. Trying fallback for standard reciters."), e.removeEventListener("error", c);
        if ("ar.haithamaldokhin" !== t && "ar.yasseraldossari" !== t) {
          let n = `https://cdn.islamic.network/quran/audio-surah/64/${t}/${a}.mp3`;
          e.src !== n && (e.src = n, s && e.play().catch(e => console.error("Fallback playback failed:", e)))
        } else {
          console.error(`Failed to load audio from custom CDN for ${t}. Attempting direct force reload...`);
          // Force reload by clearing and re-setting src with a timestamp to bypass cache/CORS hung state
          const currentSrc = e.src;
          e.src = "";
          setTimeout(() => {
            e.src = currentSrc + (currentSrc.includes('?') ? '&' : '?') + 't=' + Date.now();
            if (s) e.play().catch(err => console.error("Force reload play failed:", err));
          }, 100);
          showToast(`Error loading audio for ${t}. Attempting recovery...`, "info");
        }
      };
      e.addEventListener("error", c, {
        once: !0
      }), s && e.play().catch(t => {
        console.error("Audio playback failed:", t), e.removeEventListener("error", c)
      })
    }



    function prepareAudioSource() {
      let e = surahSelect.value,
        t = reciterSelect.value;
      if ("none" === e || "none" === t) {
        surahAudio.src = "";
        return
      }
      playAudioWithFallback(surahAudio, t, e, !0, !1), updatePlayerTitle()
    }

    function updatePlayerTitle() {
      let e = surahSelect.options[surahSelect.selectedIndex];
      if (!e || "none" === e.value || 0 === surahsData.length) return;
      let t = surahsData.find(t => t.number == e.value),
        a = reciterSelect.options[reciterSelect.selectedIndex].textContent;
      if (t) {
        let n = "en" === currentLanguage ? t.englishName : t.name;
        playerTitle.textContent = `${a} - ${n}`
      }
    }

    function updateDisplayVisibility() {
      let e = surahSelect.value,
        t = searchBar.value.trim();
      // Clear inline display so CSS @media controls mobile-only visibility
      prayerTimesContainer.style.display = "";
      "" !== t ? (controlsContainer.style.display = "none", surahListControls.style.display = "none", surahButtonsContainer.style.display = "none", juzContainer.style.display = "none", surahDisplay.style.display = "none", searchResultsContainer.style.display = "block", prayerTimesContainer.style.display = "none") : (searchResultsContainer.style.display = "none", "none" === e ? (controlsContainer.style.display = "none", surahListControls.style.display = "flex", surahButtonsContainer.style.display = "grid", juzContainer.style.display = "none", surahDisplay.style.display = "none") : (controlsContainer.style.display = "flex", surahListControls.style.display = "none", reciterSelect.value, surahButtonsContainer.style.display = "none", juzContainer.style.display = "none", surahDisplay.style.display = "block", prayerTimesContainer.style.display = "none"))
    }
    async function displaySingleAyahAndTafsir(e, t) {
      let a = tafsirSelect.value,
        n = translationSelect.value;
      reciterSelect.value;
      try {
        surahDisplay.innerHTML = '<p style="text-align: center; direction: ltr;"><span>Loading Ayah and Content...</span><i class="fa-solid fa-spinner fa-spin-pulse"></i></p>';
        let s = ["quran-uthmani"];
        "none" !== a && s.push(a), "none" !== n && s.push(n);
        let r = await fetch(`https://api.alquran.cloud/v1/ayah/${e}:${t}/editions/${s.join(",")}`),
          i = await r.json();
        if (200 !== i.code) throw Error("Ayah data could not be fetched.");
        let l = i.data.find(e => "quran-uthmani" === e.edition.identifier),
          o = i.data.find(e => e.edition.identifier === a),
          c = i.data.find(e => e.edition.identifier === n);
        if (!l) throw Error("Ayah text could not be found.");
        let d = l.text,
          u = l.number,
          h = o?.text || "No Tafsir Selected",
          p = c?.text || "No Translation Selected.",
          y = `
                    <div class="single-ayah-tafsir-container">
                        <div class="ayah-view-container">
                            <h3 data-lang-key="ayah">الآية</h3>
                            <p class="ayah-block">${d} <span class="ayah-number">${convertToEasternArabic(t)}</span></p>
                            <div class="ayah-controls">
                                 <button id="play-ayah-audio-btn" data-ayah-number-quran="${u}" class="play-button" style="width: auto;">
                                     <i class="fa-solid fa-play"></i> <span data-lang-key="listen">استمع</span>
                                </button>
                                 <button id="download-ayah-btn" class="play-button" style="width: auto; background-color: #28a745;">
                                     <i class="fa-solid fa-download"></i> <span data-lang-key="download">تحميل</span>
                                 </button>
                                <button id="back-to-surah-btn" data-lang-key="back_to_surah">العودة إلى السورة</button>
                            </div>
                        </div>
                        <div class="content-view-container">
                            <div class="toggle-buttons">
                                <button class="toggle-button" data-content-type="tafsir" data-lang-key="tafsir">التفسير</button>
                                <button class="toggle-button" data-content-type="translation" data-lang-key="translation">الترجمة</button>
                            </div>
                            <h3 id="content-title" data-lang-key="tafsir">التفسير</h3>
                            <p id="content-text" class="content-text">${h}</p>
                        </div>
                    </div>
                `;
        let surahName = translations[currentLanguage].surah + " " + (currentLanguage === "ar" ? convertToEasternArabic(e) : e);
        if (surahsData.length > 0) {
          let sData = surahsData.find(sd => sd.number == e);
          if (sData) surahName = currentLanguage === "ar" ? sData.name : sData.englishName;
        }
        surahDisplay.innerHTML = y, setLanguage(currentLanguage), surahAudio.paused || surahAudio.pause(),
          updateBreadcrumbs([
            { text: surahName, onClick: () => { surahDisplay.innerHTML = originalSurahContent; updateDisplayVisibility(); updateSurahContentDisplay(); attachClickableAyahListener(); updateBreadcrumbs([{ text: surahName }]); } },
            { text: translations[currentLanguage].ayah + " " + (currentLanguage === "ar" ? convertToEasternArabic(t) : t) }
          ]),
          document.getElementById("back-to-surah-btn").addEventListener("click", () => {
            let e = document.getElementById("ayah-audio");
            e && !e.paused && e.pause(), surahDisplay.innerHTML = originalSurahContent, updateDisplayVisibility(), updateSurahContentDisplay(), attachClickableAyahListener()
          });
        let g = document.querySelector('.toggle-button[data-content-type="tafsir"]'),
          m = document.querySelector('.toggle-button[data-content-type="translation"]'),
          f = document.getElementById("content-text"),
          S = document.getElementById("content-title"),
          v = document.querySelector(".content-view-container");

        function b(e) {
          g.classList.remove("active"), m.classList.remove("active"), v.classList.remove("ltr-content", "rtl-content"), "tafsir" === e ? (g.classList.add("active"), S.textContent = translations[currentLanguage].tafsir, f.textContent = h, v.classList.add("rtl-content")) : "translation" === e && (m.classList.add("active"), S.textContent = translations[currentLanguage].translation, f.textContent = p, v.classList.add("ltr-content"))
        }
        g.classList.add("active"), g.addEventListener("click", () => b("tafsir")), m.addEventListener("click", () => b("translation"));
        let L = document.getElementById("play-ayah-audio-btn"),
          E = document.getElementById("ayah-audio"),
          D = document.getElementById("download-ayah-btn"),
          C_btn = document.getElementById("copy-ayah-btn");
        if (C_btn) {
          C_btn.addEventListener("click", () => copyAyahToClipboard(d, p, `${surahName} ${t}`));
        }
        if (D) {
          D.addEventListener("click", () => {
            const rId = reciterSelect.value;
            if ("none" !== rId) {
              const reciter = recitersData.find(r => r.identifier === rId);
              const rName = currentLanguage === 'ar' ? reciter.name : reciter.englishName;
              const surah = surahsData.find(s => s.number == e);
              const sName = currentLanguage === 'ar' ? surah.name : surah.englishName;
              const filename = `QuranOnTheWeb.Net - ${rName} - ${sName} - ${e}.mp3`;
              const url = getAudioUrl(rId, u, false);
              downloadAudioFile(url, filename);
            } else {
              showToast(currentLanguage === 'ar' ? "يرجى اختيار قارئ أولاً" : "Please select a reciter first.", "info");
            }
          });
        }
        if (L && E) {
          if (L && E) {
            L.addEventListener("click", () => {
              let e = L.dataset.ayahNumberQuran;
              E.src.includes(e) && !E.paused ? E.pause() : playAudioWithFallback(E, "ar.alafasy", e, !1, !0)
            });
            let B = () => {
              let e = translations[currentLanguage].listen,
                t = translations[currentLanguage].stop;
              L.innerHTML = E.paused || E.ended ? `<i class="fa-solid fa-play"></i> <span>${e}</span>` : `<i class="fa-solid fa-pause"></i> <span>${t}</span>`
            };
            E.addEventListener("play", B), E.addEventListener("pause", B), E.addEventListener("ended", B)
          }
          let k = () => {
            let e = translations[currentLanguage].listen,
              t = translations[currentLanguage].stop;
            L.innerHTML = E.paused || E.ended ? `<i class="fa-solid fa-play"></i> <span>${e}</span>` : `<i class="fa-solid fa-pause"></i> <span>${t}</span>`
          };
          E.addEventListener("play", k), E.addEventListener("pause", k), E.addEventListener("ended", k)
        }
        updateFontSize(currentFontSize);
        let C = document.querySelector("#font-select-buttons button.active");
        C && updateFontFamily(C.dataset.font)
      } catch (A) {
        surahDisplay.innerHTML = `<p style="text-align: center; direction: ltr;">Error: ${A.message}</p>`, console.error("Error:", A)
      }
    }
    async function searchAyahs(e) {
      if ("" === e.trim()) {
        searchResultsContainer.innerHTML = "", updateDisplayVisibility();
        return
      }
      searchResultsContainer.innerHTML = '<p style="text-align: center; direction: ltr;"><span>Searching...</span><i class="fa-solid fa-spinner fa-spin-pulse"></i></p>', updateDisplayVisibility();
      let t = searchLangSelect.value,
        a = `https://api.alquran.cloud/v1/search/${encodeURIComponent(e)}/all/${t}`;
      try {
        let n = await fetch(a),
          s = await n.json();
        if (200 !== s.code || !s.data || !s.data.matches || 0 === s.data.matches.length) {
          searchResultsContainer.innerHTML = `<p style="text-align: center;">No results found for "${e}".</p>`;
          return
        }
        let r = "";
        s.data.matches.forEach(a => {
          let n;
          if ("quran-uthmani" === t) {
            let s = createDiacriticInsensitiveRegex(e);
            n = a.text.replace(s, e => `<span class="highlight">${e}</span>`)
          } else {
            let i = e.replace(/[-\/\\^$*+?.()|[\]{}]/g, "\\$&"),
              l = RegExp(i, "gi");
            n = a.text.replace(l, e => `<span class="highlight">${e}</span>`)
          }
          let o = a.surah.englishName,
            c = a.numberInSurah,
            d = a.surah.number;
          r += `
                        <div class="search-result-item" data-surah-id="${d}">
                            <div class="search-result-ayah" style="${"quran-uthmani" === t ? "direction: rtl; text-align: right;" : "direction: ltr; text-align: left;"}">${n}</div>
                            <div class="search-result-info">Surah: ${o} | Ayah: ${c}</div>
                        </div>
                    `
        }), searchResultsContainer.innerHTML = r
      } catch (i) {
        console.error("Error during search:", i), searchResultsContainer.innerHTML = '<p style="text-align: center;">An error occurred during search. Please try again.</p>'
      }
    }

    function updateSurahContentDisplay() {
      const isTafsirDisabled = localStorage.getItem("isTafsirDisabled") === "true";
      const jumpToContainer = document.querySelector(".jump-to-ayah-container");
      if (jumpToContainer) {
        jumpToContainer.style.display = isTafsirDisabled ? "none" : "flex";
      }
      tafsirToggleSwitch.checked = isTafsirDisabled;
      const fullContainer = document.getElementById("full-surah-container");
      if (fullContainer) {
        if (tafsirToggleSwitch.checked) {
          fullContainer.classList.add("compact-mode");
        } else {
          fullContainer.classList.remove("compact-mode");
        }
      }
    }

    function attachClickableAyahListener() {
      let e = document.getElementById("clickable-ayahs-container");
      e && e.addEventListener("click", e => {
        if (tafsirToggleSwitch.checked) return;
        let t = e.target.closest(".ayah-container-full-surah");
        if (t) {
          let a = t.dataset.ayahId,
            n = t.dataset.surahId;
          displaySingleAyahAndTafsir(n, a)
        }
      })
    }
    async function fetchAndDisplayJuzs() {
      juzContainer.innerHTML = '<p style="text-align: center; color: #a3a3a3; direction: ltr;">Loading Juzs...<i class="fa-solid fa-spinner fa-spin-pulse mr-2"></i></p>';
      try {
        let e = [];
        for (let t = 1; t <= 30; t++) {
          let a = await fetch(`https://api.alquran.cloud/v1/juz/${t}/quran-uthmani`);
          if (!a.ok) throw Error(`Failed to fetch Juz ${t}`);
          e.push(await a.json()), await delay(50)
        }
        juzsData = e.map(e => e.data), renderJuzs()
      } catch (n) {
        console.error("Error fetching Juz data:", n), juzContainer.innerHTML = '<p style="text-align: center; color: #e74c3c; direction: ltr;">Error loading Juzs. Please try again later.</p>'
      }
    }

    function renderJuzs(activeJuz = null) {
      if (!surahsData.length) {
        setTimeout(() => renderJuzs(activeJuz), 100);
        return
      }
      juzContainer.innerHTML = "";

      // Render Juz Map Grid
      let juzMap = document.createElement("div");
      juzMap.className = "juz-map-grid";
      for (let i = 1; i <= 30; i++) {
        let item = document.createElement("div");
        item.className = `juz-map-item ${activeJuz == i ? "active" : ""}`;
        item.textContent = convertToEasternArabic(i);
        item.addEventListener("click", () => renderJuzs(i));
        juzMap.appendChild(item);
      }
      juzContainer.appendChild(juzMap);

      if (activeJuz) {
        let e = juzsData[activeJuz - 1];
        if (!e) return;
        let t = {};
        e.ayahs.forEach(e => {
          if (!t[e.surah.number]) {
            let a = surahsData.find(t => t.number === e.surah.number);
            t[e.surah.number] = {
              ...e.surah,
              numberOfAyahs: a ? a.numberOfAyahs : "N/A"
            }
          }
        });
        let a = document.createElement("div");
        a.className = "juz-section";
        let n = `
                    <div class="juz-header">
                        <h3>${translations[currentLanguage].juz} ${convertToEasternArabic(e.number)}</h3>
                    </div>
                    <div class="juz-surah-cards">
                `;
        Object.values(t).sort((e, t) => e.number - t.number).forEach(e => {
          let t = "en" === currentLanguage ? e.englishName : e.name;
          let aName = e.name.replace("سُورَةُ ٱلْ", "");
          let englishTranslation = e.englishNameTranslation || "Translation";
          let revelation = e.revelationType || "Unknown";
          n += `
                    <div class="surah-card-container">
                        <div class="surah-card" data-surah-id="${e.number}">
                            <div class="surah-card-front">
                                <div class="surah-card-number">${convertToEasternArabic(e.number)}</div>
                                <div class="surah-card-details">
                                    <h3 class="surah-card-name">${t}</h3>
                                    <p class="surah-card-info">${convertToEasternArabic(e.numberOfAyahs)} ${translations[currentLanguage].ayahs_plural}</p>
                                </div>
                                <div class="surah-card-name-icon">${aName}</div>
                            </div>
                            <div class="surah-card-back">
                                <h4>${englishTranslation}</h4>
                                <p>Revelation: ${revelation}</p>
                                <p>Read Surah <i class="fa-solid fa-arrow-right"></i></p>
                            </div>
                        </div>
                    </div>`
        }), n += "</div>", a.innerHTML = n, juzContainer.appendChild(a)
      }
    }

    function playNextSurah() {
      let e = surahSelect.selectedIndex + 1;
      e >= surahSelect.options.length && (e = 1), surahSelect.selectedIndex = e, surahSelect.dispatchEvent(new Event("change")), setTimeout(() => surahAudio.play(), 500)
    }

    function playPreviousSurah() {
      let e = surahSelect.selectedIndex - 1;
      e < 1 && (e = surahSelect.options.length - 1), surahSelect.selectedIndex = e, surahSelect.dispatchEvent(new Event("change")), setTimeout(() => surahAudio.play(), 500)
    }

    let recitersData = [];
    async function fetchReciters() {
      try {
        let e = await fetch("https://api.alquran.cloud/v1/edition/format/audio");
        let t = await e.json();
        recitersData = t.data;

        // Custom list for new QDC reciters and overrides
        const newStaticReciters = [
          { identifier: "ar.haithamaldokhin", englishName: "Haitham Al Dokhin", name: "هيثم الدخين" },
          { identifier: "qdc.yasser_ad-dussary.mp3", englishName: "Yasser Al-Dossari", name: "ياسر الدوسري" },
          { identifier: "ar.alafasy", englishName: "Mishary Rashid Alafasy", name: "مشاري راشد العفاسي" },
          { identifier: "qdc.abdul_baset.mujawwad", englishName: "Abdul Baset (Mujawwad)", name: "عبد الباسط عبد الصمد (مجود)" },
          { identifier: "qdc.abdul_baset.murattal", englishName: "Abdul Baset (Murattal)", name: "عبد الباسط عبد الصمد (مرتل)" },
          { identifier: "qdc.khalil_al_husary.muallim", englishName: "Khalil Al-Husary (Muallim)", name: "محمود خليل الحصري (معلم)" },
          { identifier: "qdc.siddiq_minshawi.murattal", englishName: "Siddiq Minshawi (Murattal)", name: "محمد صديق المنشاوي (مرتل)" },
          { identifier: "qdc.siddiq_minshawi.kids_repeat", englishName: "Siddiq Minshawi (Kids Repeat)", name: "محمد صديق المنشاوي (تحفيظ)" },
          { identifier: "qdc.hani_ar_rifai.murattal", englishName: "Hani Ar-Rifai (Murattal)", name: "هاني الرفاعي" },
          { identifier: "qdc.abdurrahmaan_as_sudais.murattal", englishName: "Abdurrahmaan As-Sudais (Murattal)", name: "عبد الرحمن السديس" },
          { identifier: "quran.maher_almu3aiqly", englishName: "Maher Al-Muaiqly", name: "ماهر المعيقلي" },
          { identifier: "quran.ahmed_al-ajamy", englishName: "Ahmed Al-Ajamy", name: "أحمد العجمي" }
        ];

        // Filter out those we take from static list (like Alafasy or duplicates)
        const staticIds = newStaticReciters.map(r => r.identifier);
        recitersData = recitersData.filter(r => !staticIds.includes(r.identifier));

        // Combine
        recitersData = [...newStaticReciters, ...recitersData];

        // Initial sorting priority helper
        const priorityOrder = ["ar.haithamaldokhin", "qdc.yasser_ad-dussary.mp3", "ar.alafasy"];
        recitersData.sort((a, b) => {
          const pA = priorityOrder.indexOf(a.identifier);
          const pB = priorityOrder.indexOf(b.identifier);
          if (pA !== -1 && pB !== -1) return pA - pB;
          if (pA !== -1) return -1;
          if (pB !== -1) return 1;
          return a.englishName.localeCompare(b.englishName);
        });

      } catch (err) { console.error("Error fetching reciters:", err); }
    }

    function getReciterName(id, lang = currentLanguage) {
      let r = recitersData.find(x => x.identifier === id);
      if (!r) return id;
      return lang === 'ar' ? (r.name || r.englishName) : (r.englishName || r.name);
    }

    function playAudioProfile(surahId, reciterId) {
      const pUrl = getAudioUrl(reciterId, surahId, 0); // we ignore formatting for pure URL creation if possible, getAudioUrl uses surah number
      if (!pUrl) return;
      surahAudio.src = pUrl;
      const sName = surahsData.find(s => s.number == surahId);
      const sTitle = sName ? (currentLanguage === 'ar' ? sName.name : sName.englishName) : `Surah ${surahId}`;
      const rName = getReciterName(reciterId);
      playerTitle.innerHTML = `<span style="font-weight:bold;">${sTitle}</span><br><span style="font-size:12px;opacity:0.8;">${rName}</span>`;
      audioPlayerContainer.classList.add("show");
      surahAudio.play();
      // Keep global tracking in sync without triggering full UI fetch
      surahSelect.value = surahId;
    }

    function renderReciterProfile(reciterId) {
      surahButtonsContainer.innerHTML = "";
      juzContainer.style.display = "none";
      surahButtonsContainer.style.display = "block";

      let r = recitersData.find(x => x.identifier === reciterId);
      if (!r) return;

      const rName = currentLanguage === 'ar' ? r.name : r.englishName;
      const rSub = currentLanguage === 'ar' ? r.englishName : r.name;
      const imgUrl = `https://ui-avatars.com/api/?name=${encodeURIComponent(r.englishName)}&background=random&color=fff&size=200`;

      let html = `
        <div style="display: flex; flex-direction: column; align-items: center; text-align: center; margin-bottom: 30px;">
          <button onclick="document.querySelector('[data-sort=\\'reciters\\']').click()" style="align-self: flex-start; background: none; border: none; color: #1a73e8; cursor: pointer; font-size: 16px; margin-bottom: 10px;">
             <i class="fa-solid fa-arrow-left"></i> ${currentLanguage === 'ar' ? 'عودة' : 'Back'}
          </button>
          <img src="${imgUrl}" style="width: 120px; height: 120px; border-radius: 50%; object-fit: cover; border: 3px solid #1a73e8; margin-bottom: 15px; box-shadow: 0 4px 10px rgba(0,0,0,0.2);">
          <h2 style="margin: 0; font-size: 24px;">${rName}</h2>
          <p style="margin: 5px 0 0 0; color: #888; font-size: 14px;">${rSub}</p>
          <p style="margin: 15px 0 0 0; font-size: 14px; max-width: 600px; line-height: 1.5;">
             ${currentLanguage === 'ar' ? 'استمع إلى 114 سورة كاملة بصوت هذا القارئ، أو قم بتحميلها مباشرة.' : 'Listen to 114 complete Surahs recited by this reciter, or download them directly.'}
          </p>
        </div>
        <div style="display: flex; flex-direction: column; gap: 10px; padding-bottom: 100px;">
      `;

      surahsData.forEach(s => {
        let sName = currentLanguage === 'ar' ? s.name : s.englishName;
        let sEnTrans = s.englishNameTranslation;
        let audioLink = getAudioUrl(reciterId, s.number, 0); 
        let dFileName = `QuranOnTheWeb.Net - ${r.englishName} - ${s.englishName} - ${s.number}.mp3`;
        
        html += `
          <div style="display: flex; align-items: center; justify-content: space-between; background: rgba(128,128,128,0.1); padding: 12px 15px; border-radius: 12px; cursor: pointer; transition: background 0.2s;">
             <div style="display: flex; align-items: center; gap: 15px; flex: 1;" onclick="playAudioProfile('${s.number}', '${reciterId}')">
                <div style="background: rgba(26, 115, 232, 0.1); color: #1a73e8; width: 36px; height: 36px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold;">
                   ${s.number}
                </div>
                <div>
                   <div style="font-weight: bold; font-size: 16px;">${sName}</div>
                   <div style="font-size: 12px; opacity: 0.7;">${sEnTrans}</div>
                </div>
             </div>
             <div style="display: flex; gap: 10px;">
                <button onclick="downloadAudioFile('${audioLink}', '${dFileName}')" style="background: none; border: none; color: #1a73e8; font-size: 18px; cursor: pointer;">
                   <i class="fa-solid fa-download"></i>
                </button>
                <button onclick="toggleFavoriteSurah('${s.number}', '${reciterId}', this)" style="background: none; border: none; color: #ff4081; font-size: 18px; cursor: pointer;">
                   <i class="fa-regular fa-heart"></i>
                </button>
             </div>
          </div>
        `;
      });
      html += `</div>`;
      surahButtonsContainer.innerHTML = html;
    }

    // Notes Logic
    function getSurahNotes(surahId) {
       return JSON.parse(localStorage.getItem('notes_surah_' + surahId) || '{}');
    }

    function saveSurahNotes(surahId, notesObj) {
       localStorage.setItem('notes_surah_' + surahId, JSON.stringify(notesObj));
    }

    function addAyahNote(surahId, ayahId) {
       let notes = getSurahNotes(surahId);
       let existing = notes[ayahId] || '';
       let prmpt = currentLanguage === 'ar' ? 'أدخل ملاحظتك لهذه الآية:' : 'Enter your note for this Ayah:';
       let comment = prompt(prmpt, existing);
       if (comment !== null) {
          notes[ayahId] = comment.trim();
          if (notes[ayahId] === '') delete notes[ayahId];
          saveSurahNotes(surahId, notes);
          showToast(currentLanguage === 'ar' ? 'تم حفظ الملاحظة' : 'Note saved!', 'success');
          // Update last read implicitly
          saveLastRead(surahId, ayahId);
       }
    }

    function jumpToLastStopped(surahId) {
       const lr = JSON.parse(localStorage.getItem('lastRead') || '{}');
       if (lr.surahId == surahId && lr.ayahId) {
          document.getElementById('jump-ayah-input').value = lr.ayahId;
          jumpToAyah();
          showToast(currentLanguage === 'ar' ? 'تم الانتقال لآخر آية توقفت عندها' : 'Jumped to last stopped Ayah', 'info');
       } else {
          showToast(currentLanguage === 'ar' ? 'لا يوجد تاريخ قراءة لهذه السورة' : 'No read history for this Surah', 'error');
       }
    }

    function showSurahNotes(surahId, surahName) {
       let notes = getSurahNotes(surahId);
       let entries = Object.entries(notes);
       if (entries.length === 0) {
          alert((currentLanguage === 'ar' ? 'لا توجد ملاحظات لسورة ' : 'No notes found for Surah ') + surahName);
          return;
       }
       let display = entries.sort((a,b) => parseInt(a[0]) - parseInt(b[0])).map(n => `Ayah ${n[0]}: ${n[1]}`).join('\\n\\n');
       alert((currentLanguage === 'ar' ? 'ملاحظاتك لسورة ' : 'Your notes for Surah ') + surahName + ':\\n\\n' + display);
    }

    // Favorites Logic
    let favoriteSurahs = JSON.parse(localStorage.getItem('favoriteSurahs') || '[]');

    function toggleFavoriteSurah(surahId, reciterId, btnEl) {
       const index = favoriteSurahs.findIndex(f => f.surahId == surahId && f.reciterId === reciterId);
       if (index > -1) {
         favoriteSurahs.splice(index, 1);
         btnEl.innerHTML = '<i class="fa-regular fa-heart"></i>';
         showToast(currentLanguage === 'ar' ? 'تمت الإزالة من المفضلة' : 'Removed from favorites', 'info');
       } else {
         favoriteSurahs.push({ surahId, reciterId, timestamp: Date.now() });
         btnEl.innerHTML = '<i class="fa-solid fa-heart" style="color: #ff4081;"></i>';
         showToast(currentLanguage === 'ar' ? 'تمت إضافة السورة للمفضلة' : 'Added to favorites!', 'success');
       }
       localStorage.setItem('favoriteSurahs', JSON.stringify(favoriteSurahs));
    }

    function renderFavoritesGrid() {
      surahButtonsContainer.innerHTML = "";
      juzContainer.style.display = "none";
      surahButtonsContainer.style.display = "flex";
      surahButtonsContainer.style.flexDirection = "column";
      surahButtonsContainer.style.gap = "10px";

      if (favoriteSurahs.length === 0) {
        surahButtonsContainer.innerHTML = `<p style="text-align:center; width: 100%; opacity: 0.6; margin-top: 40px;">${currentLanguage === 'ar' ? 'لا توجد سور في المفضلة.' : 'No favorite surahs yet.'}</p>`;
        return;
      }

      favoriteSurahs.forEach(fav => {
        let s = surahsData.find(sur => sur.number == fav.surahId);
        if (!s) return;
        let sName = currentLanguage === 'ar' ? s.name : s.englishName;
        let sEnTrans = s.englishNameTranslation;
        let rName = getReciterName(fav.reciterId);
        let audioLink = getAudioUrl(fav.reciterId, s.number, 0); 
        let dFileName = `QuranOnTheWeb.Net - ${getReciterName(fav.reciterId, 'en')} - ${s.englishName} - ${s.number}.mp3`;
        
        let favItem = document.createElement("div");
        favItem.style.cssText = "display: flex; align-items: center; justify-content: space-between; background: rgba(128,128,128,0.1); padding: 12px 15px; border-radius: 12px; cursor: pointer;";
        favItem.innerHTML = `
             <div style="display: flex; align-items: center; gap: 15px; flex: 1;" onclick="playAudioProfile('${s.number}', '${fav.reciterId}')">
                <div style="background: rgba(26, 115, 232, 0.1); color: #1a73e8; width: 36px; height: 36px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold;">
                   <i class="fa-solid fa-play" style="font-size: 14px;"></i>
                </div>
                <div>
                   <div style="font-weight: bold; font-size: 16px;">${sName}</div>
                   <div style="font-size: 12px; opacity: 0.7;">${rName}</div>
                </div>
             </div>
             <div style="display: flex; gap: 10px;">
                <button onclick="downloadAudioFile('${audioLink}', '${dFileName}')" style="background: none; border: none; color: #1a73e8; font-size: 18px; cursor: pointer;">
                   <i class="fa-solid fa-download"></i>
                </button>
                <button onclick="toggleFavoriteSurah('${s.number}', '${fav.reciterId}', this); if(document.querySelector('[data-sort=\\'favorites\\']').classList.contains('active')) renderFavoritesGrid();" style="background: none; border: none; color: #ff4081; font-size: 18px; cursor: pointer;">
                   <i class="fa-solid fa-heart"></i>
                </button>
             </div>
        `;
        surahButtonsContainer.appendChild(favItem);
      });
    }

    function renderRecitersGrid() {
      surahButtonsContainer.innerHTML = "";
      juzContainer.style.display = "none";
      surahButtonsContainer.style.display = "grid";

      const list = recitersData.length > 0 ? recitersData : [];
      list.forEach(r => {
        const card = document.createElement("div");
        card.className = "surah-card reciter-card";
        card.style.cursor = "pointer";
        card.style.display = "flex";
        card.style.flexDirection = "column";
        card.style.alignItems = "center";
        card.style.padding = "20px";
        card.style.textAlign = "center";
        card.dataset.reciterId = r.identifier;

        const displayName = currentLanguage === 'ar' ? r.name : r.englishName;
        const subName = currentLanguage === 'ar' ? r.englishName : r.name;
        const imgUrl = `https://ui-avatars.com/api/?name=${encodeURIComponent(r.englishName)}&background=random&color=fff&size=150`;

        card.innerHTML = `
          <img src="${imgUrl}" style="width: 70px; height: 70px; border-radius: 50%; object-fit: cover; margin-bottom: 12px; box-shadow: 0 4px 8px rgba(0,0,0,0.1);">
          <div class="surah-card-info" style="margin-left: 0;">
            <div class="surah-card-name" style="font-size: 15px;">${displayName}</div>
            <div class="surah-card-info-sub" style="font-size: 12px; margin-top: 5px;">${subName}</div>
          </div>
        `;
        card.addEventListener("click", () => renderReciterProfile(r.identifier));
        surahButtonsContainer.appendChild(card);
      });
    }

    surahListTabs.addEventListener("click", e => {
      if ("BUTTON" === e.target.tagName) {
        document.querySelectorAll(".surah-list-tabs button").forEach(t => t.classList.remove("active"));
        e.target.classList.add("active");
        let sort = e.target.dataset.sort;
        if (sort === "reciters") {
          if (recitersData.length === 0) {
            fetchReciters().then(() => {
              populateReciterDropdown(); // Keep select synced
              renderRecitersGrid();
            });
          } else {
            renderRecitersGrid();
          }
        } else if (sort === "favorites") {
          renderFavoritesGrid();
        } else if (sort === "juz") {
          renderJuzGrid();
        } else {
          renderSurahCards(surahsData);
        }
      }
    });

    surahSelect.addEventListener("change", () => {
      "none" !== surahSelect.value ? (fetchSurahContent(surahSelect.value), prepareAudioSource()) : (surahAudio.pause(), audioPlayerContainer.classList.remove("show")), updateDisplayVisibility(), searchBar.value = "", (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }), reciterSelect.addEventListener("change", () => {
      prepareAudioSource(), updateDisplayVisibility(), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }), translationSelect.addEventListener("change", () => {
      localStorage.setItem("lastTranslation", translationSelect.value), "none" !== surahSelect.value && fetchSurahContent(surahSelect.value), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }), tafsirSelect.addEventListener("change", () => {
      localStorage.setItem("lastTafsir", tafsirSelect.value), "none" !== surahSelect.value && fetchSurahContent(surahSelect.value), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }), fontSelectButtons.addEventListener("click", e => {
      if ("BUTTON" === e.target.tagName) {
        let t = e.target.dataset.font;
        updateFontFamily(t)
      }
    }), tafsirToggleSwitch.addEventListener("change", () => {
      localStorage.setItem("isTafsirDisabled", tafsirToggleSwitch.checked), updateSurahContentDisplay(), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }), openSettingsBtn.addEventListener("click", () => {
      if (window.innerWidth <= 768) {
        const msv = document.getElementById('mobile-settings-view');
        if (msv) {
          const isActive = msv.classList.contains('active');
          if (window.hideMobileViews) window.hideMobileViews();
          if (!isActive) {
            msv.style.display = 'block';
            msv.classList.add('active');
            const b = document.getElementById('mobile-settings-back-btn');
            if (b && surahSelect.value !== 'none') b.style.display = 'flex';
          }
        }
        if (window.setActiveNav) window.setActiveNav('settings');
      } else {
        infoSidebar.classList.remove("open"), openInfoBtn.classList.remove("open"), settingsSidebar.classList.add("open"), headerSettingsBtn.classList.add("open");
      }
    }), headerSettingsBtn.addEventListener("click", () => {
      let e = settingsSidebar.classList.toggle("open");
      headerSettingsBtn.classList.toggle("open", e), e && (infoSidebar.classList.remove("open"), openInfoBtn.classList.remove("open"))
    }), closeSettingsBtn.addEventListener("click", () => {
      settingsSidebar.classList.remove("open"), headerSettingsBtn.classList.remove("open")
    }), document.getElementById('mobile-settings-back-btn')?.addEventListener('click', () => {
      const msv = document.getElementById('mobile-settings-view');
      if (msv) {
        msv.style.display = 'none';
        msv.classList.remove('active');
        // Restore main content if it was hidden
        const mainContent = document.getElementById('main-content'); // Need to check if there's a main-content ID
        // Actually, triggerBottomNav(prev) might be better if we track it, but for now:
        if (surahSelect.value !== 'none') {
          surahDisplay.style.display = 'block';
          controlsContainer.style.display = 'flex';
        }
      }
    }), openInfoBtn.addEventListener("click", () => {
      let e = infoSidebar.classList.toggle("open");
      openInfoBtn.classList.toggle("open", e), e && (settingsSidebar.classList.remove("open"), headerSettingsBtn.classList.remove("open"))
    }), closeInfoBtn.addEventListener("click", closeAllSidebars), document.addEventListener("click", e => {
      let t = settingsSidebar.contains(e.target),
        a = headerSettingsBtn.contains(e.target),
        n = openSettingsBtn.contains(e.target);
      !settingsSidebar.classList.contains("open") || t || a || n || (settingsSidebar.classList.remove("open"), headerSettingsBtn.classList.remove("open"));
      let s = infoSidebar.contains(e.target),
        r = openInfoBtn.contains(e.target);
      !infoSidebar.classList.contains("open") || s || r || (infoSidebar.classList.remove("open"), openInfoBtn.classList.remove("open"));
      let i = playerSettingsPopup.contains(e.target),
        l = e.target.closest(".player-settings-btn");
      playerSettingsPopup.classList.contains("hide") || i || l || playerSettingsPopup.classList.add("hide")
    }), surahButtonsContainer.addEventListener("click", e => {
      let t = e.target.closest(".surah-card");
      if (t && t.dataset.surahId) {
        let a = t.dataset.surahId;
        surahSelect.value = a, fetchSurahContent(a), prepareAudioSource(), updateDisplayVisibility(), searchBar.value = ""
      }
    }), juzContainer.addEventListener("click", e => {
      let t = e.target.closest(".surah-card");
      if (t) {
        let a = t.dataset.surahId;
        surahSelect.value = a, fetchSurahContent(a), prepareAudioSource(), updateDisplayVisibility(), searchBar.value = "", document.querySelectorAll("#surah-list-tabs button").forEach(e => e.classList.remove("active")), document.querySelector('#surah-list-tabs button[data-sort="number"]').classList.add("active")
      }
    }), downloadSurahBtn.addEventListener("click", () => {
      if ("none" !== surahSelect.value && "none" !== reciterSelect.value) {
        let t = reciterSelect.value;
        let a = surahSelect.value;
        let url = getAudioUrl(t, a, true);
        let surahName = surahSelect.options[surahSelect.selectedIndex].textContent;
        downloadAudioFile(url, `${surahName}_Full.mp3`);
      } else {
        showToast("Please select a surah and reciter first.", "info");
      }
    }), searchResultsContainer.addEventListener("click", e => {
      let t = e.target.closest(".search-result-item");
      if (t) {
        let a = t.dataset.surahId;
        surahSelect.value = a, fetchSurahContent(a), prepareAudioSource(), updateDisplayVisibility(), searchBar.value = ""
      }
    }), mainPlayBtn.addEventListener("click", () => {
      surahAudio.paused ? surahAudio.src ? surahAudio.play() : "none" !== surahSelect.value && "none" !== reciterSelect.value && (prepareAudioSource(), surahAudio.play()) : surahAudio.pause()
    }), playPauseBtnAudio.addEventListener("click", () => {
      surahAudio.paused ? surahAudio.play().catch(e => console.error("Error playing surah audio:", e)) : surahAudio.pause()
    }), playPauseBtnCollapsed.addEventListener("click", () => {
      surahAudio.paused ? surahAudio.play().catch(e => console.error("Error playing surah audio:", e)) : surahAudio.pause()
    }), surahAudio.addEventListener("play", () => {
      if (closeAllSidebars(), audioPlayerContainer.classList.add("show"), mainPlayBtn.innerHTML = `<span id="tostopbtn">${translations[currentLanguage].stop}</span><i class="fa-solid fa-pause" style="color: #ffffff;"></i>`, playPauseBtnAudio.innerHTML = '<i class="fa-solid fa-pause"></i>', playPauseBtnCollapsed.innerHTML = '<i class="fa-solid fa-pause"></i>', "mediaSession" in navigator) {
        let e = surahsData.find(e => e.number == surahSelect.value),
          t = reciterSelect.options[reciterSelect.selectedIndex].textContent,
          a = e ? "en" === currentLanguage ? e.englishName : e.name : "Quran Recitation";
        navigator.mediaSession.metadata = new MediaMetadata({
          title: a,
          artist: t,
          album: "QuranOnTheWeb.net",
          artwork: [{
            src: "/icon/android-chrome-192x192.png",
            sizes: "192x192",
            type: "image/png"
          }, {
            src: "/icon/android-chrome-512x512.png",
            sizes: "512x512",
            type: "image/png"
          },]
        }), navigator.mediaSession.setActionHandler("play", () => surahAudio.play()), navigator.mediaSession.setActionHandler("pause", () => surahAudio.pause()), navigator.mediaSession.setActionHandler("nexttrack", playNextSurah), navigator.mediaSession.setActionHandler("previoustrack", playPreviousSurah), navigator.mediaSession.setActionHandler("seekbackward", () => {
          surahAudio.currentTime -= 10
        }), navigator.mediaSession.setActionHandler("seekforward", () => {
          surahAudio.currentTime += 10
        })
      }
    }), surahAudio.addEventListener("pause", () => {
      mainPlayBtn.innerHTML = `<span id="toplaybtn">${translations[currentLanguage].listen}</span><i class="fa-solid fa-headphones"></i>`, playPauseBtnAudio.innerHTML = '<i class="fa-solid fa-play"></i>', playPauseBtnCollapsed.innerHTML = '<i class="fa-solid fa-play"></i>'
    }), surahAudio.addEventListener("ended", () => {
      playNextSurah()
    }), surahAudio.addEventListener("timeupdate", () => {
      if (surahAudio.duration) {
        let e = surahAudio.currentTime / surahAudio.duration * 100;
        progressBar.style.width = `${e}%`, currentTimeEl.textContent = formatTime(surahAudio.currentTime)
      }
    }), surahAudio.addEventListener("loadedmetadata", () => {
      totalDurationEl.textContent = formatTime(surahAudio.duration)
    }), progressBarContainer.addEventListener("click", e => {
      let t = progressBarContainer.getBoundingClientRect(),
        a = e.clientX - t.left,
        n = a / t.width * surahAudio.duration;
      surahAudio.currentTime = n
    }), volumeSlider.addEventListener("input", () => {
      surahAudio.volume = volumeSlider.value
    }), closePlayerBtn.addEventListener("click", () => {
      surahAudio.pause(), audioPlayerContainer.classList.remove("show"), audioPlayerContainer.classList.remove("collapsed")
    }), minimizePlayerBtn.addEventListener("click", () => {
      audioPlayerContainer.classList.add("collapsed"), minimizePlayerBtn.classList.add("hide"), expandPlayerBtn.classList.remove("hide")
    }), expandPlayerBtn.addEventListener("click", () => {
      audioPlayerContainer.classList.remove("collapsed"), expandPlayerBtn.classList.add("hide"), minimizePlayerBtn.classList.remove("hide")
    }), skipForwardBtn.addEventListener("click", () => {
      surahAudio.currentTime += 10
    }), skipBackwardBtn.addEventListener("click", () => {
      surahAudio.currentTime -= 10
    }), forwardBtn.addEventListener("click", playNextSurah), backwardBtn.addEventListener("click", playPreviousSurah);
    const resetToHomeView = () => {
      document.title = "QuranOnTheWeb.net", surahSelect.value = "none", surahAudio.pause(), audioPlayerContainer.classList.remove("show"), audioPlayerContainer.classList.remove("collapsed"), searchBar.value = "", updateDisplayVisibility(), closeAllSidebars(), document.querySelectorAll("#surah-list-tabs button").forEach(e => e.classList.remove("active")), updateBreadcrumbs([]);
      let e = document.querySelector('#surah-list-tabs button[data-sort="number"]');
      if (e) e.classList.add("active");
      surahButtonsContainer.style.display = "grid", juzContainer.style.display = "none";

      // Reset bottom nav state if functions are available
      if (window.setActiveNav) window.setActiveNav('home');
      if (window.hideMobileViews) window.hideMobileViews();
    };

    function setupPlayerSettings() {
      let e = () => playerSettingsPopup.classList.toggle("hide");
      playerSettingsBtn.addEventListener("click", e), playerSettingsBtnCollapsed.addEventListener("click", e);
      let t = document.getElementById("speed-value-display"),
        a = playerSettingsPopup.querySelectorAll(".player-settings-view"),
        n = e => {
          a.forEach(e => e.classList.add("hide"));
          let t = document.getElementById(`player-settings-${e}`);
          t && t.classList.remove("hide")
        };
      playerSettingsPopup.addEventListener("transitionstart", () => {
        playerSettingsPopup.classList.contains("hide") || n("main")
      }), playerSettingsPopup.addEventListener("click", e => {
        if (e.target.closest(".switch")) return;
        let t = e.target.closest("[data-view]");
        t && n(t.dataset.view)
      }), loopToggle.addEventListener("change", () => {
        surahAudio.loop = loopToggle.checked
      }), speedSlider.addEventListener("input", () => {
        let e = parseFloat(speedSlider.value);
        surahAudio.playbackRate = e, t.textContent = 1 === e ? "Normal" : `${e}x`
      }), announcementsToggle.addEventListener("change", () => {
        console.log(`Announcements set to: ${announcementsToggle.checked}`)
      });
      let s = document.getElementById("chromecast-btn"),
        r = document.getElementById("airplay-btn");

      function i(e) {
        if (!surahAudio.src) {
          showToast("No audio is loaded to cast.");
          return
        }
        let t = new chrome.cast.media.MediaInfo(surahAudio.src, "audio/mp3");
        t.metadata = new chrome.cast.media.GenericMediaMetadata, t.metadata.title = playerTitle.textContent || "Quran Recitation", t.metadata.artist = reciterSelect.options[reciterSelect.selectedIndex].text, t.metadata.images = [new chrome.cast.media.Image("https://quranontheweb.net/icon/favicon-96x96.png")];
        let a = new chrome.cast.media.LoadRequest(t);
        surahAudio.pause(), e.loadMedia(a).then(() => { }, e => { })
      }
      window.__onGCastApiAvailable = function (e) {
        e ? function e() {
          let t = new chrome.cast.SessionRequest("CC1AD845"),
            a = new chrome.cast.ApiConfig(t, e => { }, e => {
              s.style.display = "available" === e ? "flex" : "none"
            });
          chrome.cast.initialize(a, () => { }, e => { })
        }() : s.style.display = "none"
      }, s && s.addEventListener("click", function e() {
        let t = chrome.cast.framework.CastContext.getInstance().getCurrentSession();
        if (!t) {
          chrome.cast.requestSession(e => i(e), e => { });
          return
        }
        i(t)
      }), r && (window.WebKitPlaybackTargetAvailabilityEvent ? (r.style.display = "flex", r.addEventListener("click", () => {
        surahAudio.webkitShowPlaybackTargetPicker()
      })) : r.style.display = "none")
    }
    header.addEventListener("click", e => {
      e.target.closest("button") || resetToHomeView()
    }), homeBtn.addEventListener("click", e => {
      e.preventDefault(), resetToHomeView()
    });

    const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
    if (SpeechRecognition) {
      const recognition = new SpeechRecognition();
      recognition.continuous = false;
      recognition.interimResults = false;

      let isRecording = false;

      // Detect voice search language based on current searchLangSelect or app language
      function getVoiceLang() {
        const sl = document.getElementById('search-lang-select');
        if (sl) {
          if (sl.value === 'quran-uthmani') return 'ar-SA';
          if (sl.value === 'fr.hamidullah') return 'fr-FR';
        }
        if (currentLanguage === 'ar') return 'ar-SA';
        return 'en-US';
      }

      voiceSearchBtn.addEventListener("click", () => {
        if (isRecording) {
          recognition.stop();
        } else {
          recognition.lang = getVoiceLang();
          recognition.start();
        }
      });

      recognition.onstart = () => {
        isRecording = true;
        voiceSearchBtn.classList.add("recording");
        voiceSearchBtn.innerHTML = '<i class="fa-solid fa-microphone-slash"></i>';
      };

      recognition.onend = () => {
        isRecording = false;
        voiceSearchBtn.classList.remove("recording");
        voiceSearchBtn.innerHTML = '<i class="fa-solid fa-microphone"></i>';
      };

      recognition.onresult = (event) => {
        const transcript = event.results[0][0].transcript;
        searchBar.value = transcript;
        searchBar.dispatchEvent(new Event("input"));
        searchAyahs(transcript);
      };

      recognition.onerror = (event) => {
        console.error("Speech recognition error:", event.error);
        isRecording = false;
        voiceSearchBtn.classList.remove("recording");
        voiceSearchBtn.innerHTML = '<i class="fa-solid fa-microphone"></i>';
      };
    } else {
      voiceSearchBtn.style.display = "none";
    }

    searchButton.addEventListener("click", () => {
      searchAyahs(searchBar.value.trim())
    }), searchBar.addEventListener("input", () => {
      let e = searchBar.value.trim();
      if (e) {
        let t = detectSearchLanguage(e);
        searchLangSelect.value !== t && (searchLangSelect.value = t)
      }
    }), searchBar.addEventListener("keyup", e => {
      if ("Enter" === e.key) {
        searchAyahs(searchBar.value.trim());
        return
      }
      clearTimeout(searchTimeout), searchTimeout = setTimeout(() => {
        let e = searchBar.value.trim();
        searchAyahs(e)
      }, 500)
    }), languageSelectButtons.addEventListener("click", e => {
      "BUTTON" === e.target.tagName && setLanguage(e.target.dataset.lang)
    }), themeSelectButtons.addEventListener("click", e => {
      "BUTTON" === e.target.tagName && applyTheme(e.target.dataset.theme)
    }), sepiaThemeSelect.addEventListener("change", () => {
      localStorage.setItem("sepiaStyle", sepiaThemeSelect.value);
      let e = localStorage.getItem("theme");
      "sepia" === e && applyTheme("sepia"), (typeof syncMobileSettings === 'function') && syncMobileSettings()
    }), darkThemeMq.addEventListener("change", e => {
      let t = localStorage.getItem("theme") || "auto";
      "auto" === t && applyTheme("auto")
    }), fontSizeIncreaseBtn.addEventListener("click", () => {
      currentFontSize < 5 && updateFontSize(++currentFontSize)
    }), fontSizeDecreaseBtn.addEventListener("click", () => {
      currentFontSize > 0 && updateFontSize(--currentFontSize)
    }), surahListTabs.addEventListener("click", e => {
      if ("BUTTON" === e.target.tagName) {
        document.querySelectorAll("#surah-list-tabs button").forEach(e => e.classList.remove("active")), e.target.classList.add("active");
        let t = e.target.dataset.sort;
        surahButtonsContainer.style.display = "none", juzContainer.style.display = "none", sortOrderBtn.style.visibility = "visible", "juz" === t ? (juzContainer.style.display = "block", sortOrderBtn.style.visibility = "hidden", 0 === juzsData.length && fetchAndDisplayJuzs()) : (surahButtonsContainer.style.display = "grid", currentSort.by = t, sortAndRenderSurahs())
      }
    }), sortOrderBtn.addEventListener("click", () => {
      currentSort.order = "asc" === currentSort.order ? "desc" : "asc";
      let e = "asc" === currentSort.order ? "sort_order_asc" : "sort_order_desc";
      sortOrderBtn.dataset.langKey = e;
      let t = `<i class="fa-solid ${"asc" === currentSort.order ? "fa-arrow-up" : "fa-arrow-down"}"></i>`;
      sortOrderBtn.innerHTML = `${translations[currentLanguage][e]} ${t}`, sortAndRenderSurahs()
    }), document.addEventListener("DOMContentLoaded", async () => {
      let e = localStorage.getItem("language") || "ar",
        t = localStorage.getItem("theme") || "auto",
        a = localStorage.getItem("sepiaStyle") || "light";
      sepiaThemeSelect.value = a, applyTheme(t);
      let n = localStorage.getItem("fontSizeLevel");
      n && (currentFontSize = parseInt(n, 10)), updateFontSize(currentFontSize);
      let s = localStorage.getItem("selectedFont") || "kitab";
      updateFontFamily(s), await fetchAndDisplaySurahs(), await populateReciterDropdown(), reciterSelect.value = "ar.haithamaldokhin", await populateContentDropdowns(), setLanguage(e);
      let r = "true" === localStorage.getItem("isTafsirDisabled");
      tafsirToggleSwitch.checked = r, setupPlayerSettings();

      initAlAdhan();
      await router();
      setTimeout(checkLastRead, 500);
      handlePWAAction();

      if ('setAppBadge' in navigator) {
        navigator.setAppBadge(0).catch(() => { });
      }

      let i = document.getElementById("toast-notification"),
        l = document.getElementById("toast-close-btn");

      function o(e) {
        i && (i.querySelector(".toast-message").textContent = e, e.includes("Sharing") ? i.querySelector(".toast-title").textContent = "Success" : i.querySelector(".toast-title").textContent = "Link Copied!", i.classList.add("show"), setTimeout(() => {
          i.classList.remove("show")
        }, 3e3))
      }
      l && l.addEventListener("click", () => {
        i.classList.remove("show")
      }), surahsLink && surahsLink.addEventListener("click", e => {
        e.preventDefault(), history.pushState({}, "", "/"), resetToHomeView(), closeAllSidebars()
      }), juzsLink && juzsLink.addEventListener("click", e => {
        e.preventDefault(), resetToHomeView(), juzTabButton && juzTabButton.click(), closeAllSidebars()
      }), sidebarSettingsLink && sidebarSettingsLink.addEventListener("click", e => {
        e.preventDefault();
        infoSidebar.classList.remove("open");
        openInfoBtn.classList.remove("open");
        if (window.innerWidth <= 768) {
          const msv = document.getElementById('mobile-settings-view');
          if (msv) {
            if (window.hideMobileViews) window.hideMobileViews();
            msv.style.display = 'block';
            msv.classList.add('active');
            if (typeof syncMobileSettings === 'function') syncMobileSettings();
            const b = document.getElementById('mobile-settings-back-btn');
            if (b && surahSelect && surahSelect.value !== 'none') b.style.display = 'flex';
          }
          if (window.setActiveNav) window.setActiveNav('settings');
        } else {
          settingsSidebar.classList.add("open");
          headerSettingsBtn.classList.add("open");
        }
      }), shareLink && shareLink.addEventListener("click", async e => {
        e.preventDefault();
        let t = {
          title: "Quran On The Web",
          text: "Explore the Quran online with translations, tafsir, and audio.",
          url: "https://quranontheweb.netlify.app"
        };
        try {
          if (navigator.share) await navigator.share(t);
          else throw Error("Web Share API not supported.")
        } catch (a) {
          try {
            let n = document.createElement("textarea");
            n.value = t.url, n.style.position = "fixed", document.body.appendChild(n), n.focus(), n.select(), document.execCommand("copy"), document.body.removeChild(n), o("Link Copied!")
          } catch (s) {
            console.error("Failed to copy link: ", s)
          }
        }
        closeAllSidebars()
      })
    });
    const offlineBar = document.getElementById("offline-status-bar"),
      offlineCloseBtn = document.getElementById("offline-close-btn");

    function updateOnlineStatus() {
      navigator.onLine ? offlineBar.classList.remove("show") : offlineBar.classList.add("show")
    }
    window.addEventListener("online", updateOnlineStatus), window.addEventListener("offline", updateOnlineStatus), offlineCloseBtn && offlineCloseBtn.addEventListener("click", () => offlineBar.classList.remove("show")), updateOnlineStatus();
    const prevSurahBtn = document.getElementById("prev-surah-btn"),
      nextSurahBtn = document.getElementById("next-surah-btn");
    prevSurahBtn && nextSurahBtn && (prevSurahBtn.addEventListener("click", playPreviousSurah), nextSurahBtn.addEventListener("click", playNextSurah), surahSelect.addEventListener("change", () => {
      let e = parseInt(surahSelect.value);
      prevSurahBtn.disabled = e <= 1, nextSurahBtn.disabled = e >= 114, prevSurahBtn.classList.toggle("disabled", e <= 1), nextSurahBtn.classList.toggle("disabled", e >= 114)
    }));

    // Back to Top Listener
    const backToTopBtn = document.getElementById("back-to-top");
    window.addEventListener("scroll", () => {
      if (window.pageYOffset > 300) {
        backToTopBtn.classList.add("show");
      } else {
        backToTopBtn.classList.remove("show");
      }
    });
    backToTopBtn.addEventListener("click", () => {
      window.scrollTo({ top: 0, behavior: "smooth" });
    });

    // Keyboard Shortcuts
    window.addEventListener("keydown", (e) => {
      if (document.activeElement.tagName === "INPUT" || document.activeElement.tagName === "TEXTAREA") return;

      if (e.code === "Space") {
        e.preventDefault();
        mainPlayBtn.click();
      } else if (e.code === "ArrowRight") {
        skipForwardBtn.click();
      } else if (e.code === "ArrowLeft") {
        skipBackwardBtn.click();
      }
    });

    // Local Qibla Calculation (Mecca: 21.4225 N, 39.8262 E)
    function calculateQibla(lat, lng) {
      const meccaLat = 21.4225 * Math.PI / 180;
      const meccaLng = 39.8262 * Math.PI / 180;
      const userLat = lat * Math.PI / 180;
      const userLng = lng * Math.PI / 180;

      const y = Math.sin(meccaLng - userLng);
      const x = Math.cos(userLat) * Math.tan(meccaLat) - Math.sin(userLat) * Math.cos(meccaLng - userLng);
      let qibla = Math.atan2(y, x) * 180 / Math.PI;
      return (qibla + 360) % 360;
    }

    // Resume Last Read (Dashboard Populators)
    function checkLastRead() {
      const lastReadString = localStorage.getItem("lastRead");
      let lastRead;
      if (!lastReadString) {
        lastRead = { surahId: 1, ayahId: 1 };
      } else {
        lastRead = JSON.parse(lastReadString);
      }
      if (!lastRead || !lastRead.surahId) {
        lastRead = { surahId: 1, ayahId: 1 };
      }

      if (surahsData.length === 0) return; // Wait for data

      const surah = surahsData.find(s => s.number == lastRead.surahId);
      if (!surah) return;

      const surahArabicEl = document.getElementById("dashboard-surah-arabic");
      const surahNameEl = document.getElementById("dashboard-surah-name");
      const verseInfoEl = document.getElementById("dashboard-verse-info");

      if (surahArabicEl) surahArabicEl.textContent = surah.name;
      if (surahNameEl) surahNameEl.textContent = `${surah.number}. ${surah.englishName} (${surah.englishNameTranslation})`;
      if (verseInfoEl) {
        verseInfoEl.innerHTML = `Verse ${lastRead.ayahId || 1} <i class="fa-solid fa-chevron-right"></i>`;
      }

      const continueCard = document.getElementById("dashboard-continue-card");
      if (continueCard) {
        continueCard.onclick = () => {
          surahSelect.value = lastRead.surahId;
          fetchSurahContent(lastRead.surahId).then(() => {
            if (lastRead.ayahId) {
              setTimeout(() => {
                const ayahEl = document.querySelector(`.ayah-container-full-surah[data-ayah-id="${lastRead.ayahId}"]`);
                if (ayahEl) {
                  ayahEl.scrollIntoView({ behavior: "smooth", block: "center" });
                  ayahEl.classList.add("ayah-highlight");
                  setTimeout(() => ayahEl.classList.remove("ayah-highlight"), 2000);
                }
              }, 1000);
            }
          });
        };
      }
    }
    document.addEventListener('DOMContentLoaded', function () {
      const mobilePreview = document.getElementById('mobile-font-preview');
      const mobileSizeSlider = document.getElementById('mobile-font-size-slider');
      const mobileFontButtons = document.querySelectorAll('#mobile-font-select-buttons button');

      if (mobileSizeSlider && mobilePreview) {
        mobileSizeSlider.value = currentFontSize * 4 + 16; // Map level 0-5 to px
        mobilePreview.style.fontSize = mobileSizeSlider.value + 'px';

        mobileSizeSlider.addEventListener('input', (e) => {
          const size = e.target.value + 'px';
          mobilePreview.style.fontSize = size;
          const level = Math.round((parseInt(e.target.value) - 16) / 4);
          updateFontSize(level);
        });
      }

      if (mobileFontButtons && mobilePreview) {
        mobileFontButtons.forEach(btn => {
          btn.addEventListener('click', () => {
            const font = btn.getAttribute('data-font');
            updateFontFamily(font);
            mobilePreview.style.fontFamily = `'${font}', serif`;

            mobileFontButtons.forEach(b => b.classList.toggle('active', b === btn));
          });
        });

        // Initial sync
        const currentFont = localStorage.getItem('selectedFont') || 'kitab';
        mobileFontButtons.forEach(btn => {
          if (btn.getAttribute('data-font') === currentFont) btn.classList.add('active');
        });
      }

      // Handle Theme Selection
      const mobileThemeButtons = document.querySelectorAll('#mobile-theme-select-buttons button');
      mobileThemeButtons.forEach(btn => {
        btn.addEventListener('click', () => {
          const theme = btn.getAttribute('data-theme');
          setTheme(theme);
        });
      });

      // Function to ensure Salah view fits
      function adjustSalahView() {
        const salahView = document.getElementById('mobile-salah-view');
        if (salahView) {
          // Use clientWidth to avoid scrollbar issues
          salahView.style.width = '100%';
        }
      }
      window.addEventListener('resize', adjustSalahView);
      adjustSalahView();
    });
    // New Dashboard Card Listeners
    document.addEventListener('DOMContentLoaded', () => {
      const myQuranBtn = document.getElementById('my-quran-btn');
      if (myQuranBtn) {
        myQuranBtn.onclick = (e) => {
          e.preventDefault();
          const juzBtn = document.querySelector('.surah-list-tabs button[data-sort="juz"]');
          if (juzBtn) juzBtn.click();
        };
      }

      const goalCard = document.querySelector('.goal-card');
      if (goalCard) {
        goalCard.onclick = () => showToast("Goals feature coming soon!", "info");
      }

      const challengeCard = document.querySelector('.challenge-card');
      if (challengeCard) {
        challengeCard.onclick = () => showToast("Ramadan Challenge starts soon!", "info");
      }
    });
    translations.en = {
      ...translations.en,
      share: "Share",
      prayer_times: "Prayer Times",
      jump_to_ayah: "Jump to Ayah"
    }, translations.ar = {
      ...translations.ar,
      share: "مشاركة",
      prayer_times: "مواقيت الصلاة",
      jump_to_ayah: "الانتقال إلى آية"
    };
    const router = async () => {
      if (0 === surahsData.length) {
        if (typeof fetchAndDisplaySurahs === 'function') await fetchAndDisplaySurahs();
        if (0 === surahsData.length) return;
      }
      let e = window.location.pathname.toLowerCase();
      if ("/" === e || "/index.html" === e) {
        resetToHomeView();
        setTimeout(checkLastRead, 500);
        return
      }
      let t = decodeURIComponent(e.substring(1)),
        a = null;
      if (!isNaN(t) && Number(t) >= 1 && 114 >= Number(t)) a = surahsData.find(e => e.number == t);
      else {
        let n = t.replace(/-/g, " ").replace(/\b\w/g, e => e.toUpperCase());
        a = surahsData.find(e => e.englishName.toLowerCase() === n.toLowerCase())
      }
      if (a) {
        let s = a.number;
        surahSelect.value = s, surahSelect.dispatchEvent(new Event("change"))
      } else resetToHomeView()
    };
    let lastScrollTop = 0;
    window.addEventListener("scroll", () => {
      let scrollTop = window.pageYOffset || document.documentElement.scrollTop;

      // Collapsible Header
      if (scrollTop > lastScrollTop && scrollTop > 100) {
        header.classList.add("header-hidden");
      } else {
        header.classList.remove("header-hidden");
      }
      lastScrollTop = scrollTop;

      // Reading Progress Bar
      let winScroll = document.body.scrollTop || document.documentElement.scrollTop;
      let height = document.documentElement.scrollHeight - document.documentElement.clientHeight;
      let scrolled = (winScroll / height) * 100;
      if (readingProgressBar) {
        readingProgressBar.style.width = scrolled + "%";
      }
    });

    // AlAdhan Integration
    async function initAlAdhan() {
      fetchAlAdhanData(21.4225, 39.8262);
      if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(
          (pos) => fetchAlAdhanData(pos.coords.latitude, pos.coords.longitude),
          (err) => console.warn("Geo error:", err),
          { timeout: 5000, maximumAge: 600000 }
        );
      }
    }



    // Qibla Compass Live Rotation
    function initQiblaCompass() {
      const degDisplay = document.getElementById('qibla-degree-display');
      const needle = document.getElementById('qibla-needle');
      if (window.qiblaDegree !== undefined) {
        if (degDisplay) degDisplay.textContent = Math.round(window.qiblaDegree) + '°';
        if (needle) needle.style.transform = `rotate(${window.qiblaDegree}deg)`;
      }

      if (window.DeviceOrientationEvent) {
        window.addEventListener('deviceorientation', (e) => {
          if (e.alpha !== null && window.qiblaDegree !== undefined && needle) {
            let userHeading;
            if (e.webkitCompassHeading) {
              userHeading = e.webkitCompassHeading;
            } else {
              userHeading = 360 - e.alpha;
            }
            let rotation = window.qiblaDegree - userHeading;
            needle.style.transform = `rotate(${rotation}deg)`;
            
            let diff = Math.round(rotation);
            // Calculate a normalized relative degree (0 points perfectly to Qibla)
            let relativeDeg = Math.abs(diff % 360);
            if (relativeDeg > 180) relativeDeg = 360 - relativeDeg;
            // The user wanted the number to change. Showing current heading is often best:
            if (degDisplay) degDisplay.textContent = Math.round((userHeading % 360 + 360) % 360) + '°';
            
            // Haptic ping when perfectly aligned
            if (relativeDeg < 2) {
               hapticFeedback('success');
               needle.style.filter = "drop-shadow(0 0 15px #f4c430)";
            } else {
               needle.style.filter = "drop-shadow(0 4px 6px rgba(0,0,0,0.5))";
            }
          }
        }, { passive: true });
      }
    }

    // Utility for Haptic Feedback

    function hapticFeedback(type = 'light') {
      if (navigator.vibrate) {
        if (type === 'light') navigator.vibrate(10);
        else if (type === 'medium') navigator.vibrate(20);
        else if (type === 'success') navigator.vibrate([20, 30, 20]);
      }
    }

    function updatePrayerTimesUI(timings) {
      const prayers = [
        { name: "Fajr", key: "Fajr" },
        { name: "Dhuhr", key: "Dhuhr" },
        { name: "Asr", key: "Asr" },
        { name: "Maghrib", key: "Maghrib" },
        { name: "Isha", key: "Isha" }
      ];
      const now = new Date();
      const currentMinutes = now.getHours() * 60 + now.getMinutes();
      const timeToMinutes = (timeStr) => {
        if (!timeStr) return 0;
        const [h, m] = timeStr.split(':').map(Number);
        return h * 60 + m;
      };
      const pTimesMap = [
        { name: "Fajr", min: timeToMinutes(timings.Fajr) },
        { name: "Sunrise", min: timeToMinutes(timings.Sunrise) },
        { name: "Dhuhr", min: timeToMinutes(timings.Dhuhr) },
        { name: "Asr", min: timeToMinutes(timings.Asr) },
        { name: "Maghrib", min: timeToMinutes(timings.Maghrib) },
        { name: "Isha", min: timeToMinutes(timings.Isha) }
      ];
      let activeP = "";
      for (let i = 0; i < pTimesMap.length; i++) {
        const p = pTimesMap[i];
        const nextP = pTimesMap[i + 1] || { min: 24 * 60 + pTimesMap[0].min };
        if (currentMinutes >= p.min && currentMinutes < nextP.min) { activeP = p.name; break; }
      }
      let listHtml = "";
      prayers.forEach(pr => {
        const isActive = pr.name === activeP;
        listHtml += `
            <div class="salah-prayer-item ${isActive ? 'active' : ''}">
              <div class="salah-prayer-name">${pr.name}</div>
              <div class="salah-prayer-time">${timings[pr.name]}</div>
            </div>
          `;
      });
      const mobilePrayerList = document.getElementById("salah-prayer-list");
      if (mobilePrayerList) mobilePrayerList.innerHTML = listHtml;

      let desktopListHtml = "";
      prayers.forEach(pr => {
        const isActive = pr.name === activeP;
        desktopListHtml += `<div class="prayer-time-row ${isActive ? 'active' : ''}"><span>${pr.name}</span><span>${timings[pr.name]}</span></div>`;
      });
      const desktopPrayerList = document.getElementById("prayer-list");
      if (desktopPrayerList) desktopPrayerList.innerHTML = desktopListHtml;
    }

    function updateHijriDateUI(hijri) {
      const dateEl = document.getElementById("salah-hijri-date");
      if (dateEl) dateEl.textContent = `${hijri.month.en} ${hijri.year} AH ${hijri.day}`;
    }

    async function fetchAlAdhanData(lat, lng) {
      try {
        const today = new Date();
        const dateStr = `${today.getDate()}-${today.getMonth() + 1}-${today.getFullYear()}`;
        const response = await fetch(`https://api.aladhan.com/v1/timings/${dateStr}?latitude=${lat}&longitude=${lng}&method=2`);
        const data = await response.json();
        if (data && data.code === 200 && data.data) {
          updatePrayerTimesUI(data.data.timings);
          updateHijriDateUI(data.data.date.hijri);
          const tz = data.data.meta.timezone;
          const parts = tz.split('/');
          const city = parts[1] || "Mecca";
          const country = parts[0] || "SA";
          const mobileBtn = document.getElementById("salah-adhan-btn");
          const desktopBtn = document.getElementById("adhan-player-btn");
          const link = `https://aladhan.com/play/${city}/${country}`;
          if (mobileBtn) { mobileBtn.href = link; mobileBtn.style.display = "flex"; }
          if (desktopBtn) { desktopBtn.href = link; desktopBtn.style.display = "flex"; }
        }
        const qResponse = await fetch(`https://api.aladhan.com/v1/qibla/${lat}/${lng}`);
        const qData = await qResponse.json();
        if (qData && qData.code === 200) {
          window.qiblaDegree = qData.data.direction;
          const qInfo = document.getElementById("salah-qibla-info");
          if (qInfo) qInfo.innerHTML = `<i class="fa-solid fa-kaaba"></i> Qibla: ${Math.round(window.qiblaDegree)}°`;
          initQiblaCompass();
        }
      } catch (e) {
        console.error("AlAdhan fetch error:", e);
      }
    }

    // PWA Shortcut handling
    function handlePWAAction() {
      const urlParams = new URLSearchParams(window.location.search);
      const action = urlParams.get('action');
      if (!action) return;

      // Clean up URL to avoid re-triggering on refresh
      window.history.replaceState({}, document.title, window.location.pathname);

      setTimeout(() => {
        if (action === 'continue') {
          const continueCard = document.getElementById('dashboard-continue-card');
          if (continueCard) continueCard.click();
        } else if (action === 'prayers') {
          const prayNavItem = document.getElementById('nav-juz');
          if (prayNavItem) prayNavItem.click();
        } else if (action === 'search') {
          const searchNavItem = document.getElementById('nav-search');
          if (searchNavItem) searchNavItem.click();
        }
      }, 800);
    }

  </script>

  <!-- Bottom Navigation Bar -->
  <nav class="bottom-nav" id="bottom-nav">
    <button class="bottom-nav-item active" data-nav="home" id="nav-home">
      <i class="fa-solid fa-house"></i>
      <span data-lang-key="home">Quran</span>
    </button>
    <button class="bottom-nav-item" data-nav="juz" id="nav-juz">
      <i class="fa-solid fa-book-quran"></i>
      <span data-lang-key="your_prayers">Your Prayers</span>
    </button>
    <button class="bottom-nav-item" data-nav="search" id="nav-search">
      <i class="fa-solid fa-magnifying-glass"></i>
      <span data-lang-key="search">Search</span>
    </button>
    <button class="bottom-nav-item" data-nav="settings" id="nav-settings">
      <i class="fa-solid fa-gear"></i>
      <span data-lang-key="settings">Settings</span>
    </button>
    <button class="bottom-nav-item" data-nav="chat" id="nav-chat">
      <i class="fa-solid fa-robot"></i>
      <span data-lang-key="deen_buddy">Deen Buddy</span>
    </button>
  </nav>

  <!-- PWA Install Banner -->
  <div class="pwa-install-banner" id="pwa-install-banner">
    <i class="fa-solid fa-download"></i>
    <span data-lang-key="install_quran_app">Install Quran App</span>
    <button id="pwa-install-btn" data-lang-key="install">Install</button>
    <button class="dismiss-btn" id="pwa-dismiss-btn" data-lang-key="dismiss">&times;</button>
  </div>

  <script>
    // ========================================
    // BOTTOM NAVIGATION LOGIC
    // ========================================
    (function () {
      const bottomNav = document.getElementById('bottom-nav');
      if (!bottomNav) return;

      const navItems = bottomNav.querySelectorAll('.bottom-nav-item');
      const searchBar = document.getElementById('search-bar');
      const mobileSearchView = document.getElementById('mobile-search-view');
      const mobileSettingsView = document.getElementById('mobile-settings-view');
      const mobileSalahView = document.getElementById('mobile-salah-view');
      const mobileQiblaView = document.getElementById('mobile-qibla-view');

      window.setActiveNav = function (navId) {
        navItems.forEach(item => item.classList.remove('active'));
        const activeItem = bottomNav.querySelector(`[data-nav="${navId}"]`);
        if (activeItem) activeItem.classList.add('active');
      }

      // Ensure explicit click handlers are bound to each navigation button to prevent event delegation issues
      navItems.forEach(btn => {
        btn.addEventListener('click', function (e) {
          // Prevent any default behavior that might be bubbling up and causing conflicts
          e.preventDefault();
          e.stopPropagation();

          // Premium Haptic Feedback
          if (typeof hapticFeedback === 'function') hapticFeedback('light');

          const navId = this.getAttribute('data-nav');
          triggerBottomNav(navId);
        });
      });

      window.hideMobileViews = function () {
        [mobileSearchView, mobileSettingsView, mobileSalahView, mobileQiblaView].forEach(v => {
          if (v) { v.classList.remove('active'); v.style.display = 'none'; }
        });
        const chatView = document.getElementById('mobile-chat-view');
        if (chatView) {
          chatView.classList.remove('active');
          chatView.style.display = 'none';
        }
      }

      function hideMainContent() {
        const els = ['home-dashboard', 'breadcrumbs-container', 'controls-container',
          'surah-list-controls', 'surah-buttons-container', 'juz-container',
          'surah-display', 'search-results-container'];
        els.forEach(id => {
          const el = document.getElementById(id);
          if (el) el.style.display = 'none';
        });
      }

      function restoreHomeView() {
        const surahSelect = document.getElementById('surah-select');
        if (surahSelect) {
          surahSelect.value = 'none';
          surahSelect.dispatchEvent(new Event('change'));
        }
        if (searchBar) searchBar.value = '';
        if (typeof updateDisplayVisibility === 'function') updateDisplayVisibility();
      }

      // Populate salah view with prayer times data from the main view
      function populateSalahView() {
        // Obsolete function since data goes directly to salah view now.
      }

      const mainQibla = document.getElementById('qibla-direction');
      const salahQibla = document.getElementById('salah-qibla-info');
      if (mainQibla && salahQibla) salahQibla.innerHTML = mainQibla.innerHTML;

      const mainAdhan = document.getElementById('adhan-player-btn');
      const salahAdhan = document.getElementById('salah-adhan-btn');
      if (mainAdhan && salahAdhan) {
        salahAdhan.href = mainAdhan.href;
        salahAdhan.style.display = mainAdhan.style.display === 'none' ? 'none' : 'flex';
      }

      function triggerBottomNav(nav) {
        // Close sidebars
        const settingsSidebar = document.getElementById('settings-sidebar');
        const headerSettingsBtn = document.getElementById('header-settings-btn');
        const infoSidebar = document.getElementById('info-sidebar');
        const openInfoBtn = document.getElementById('open-info-btn');
        if (settingsSidebar) settingsSidebar.classList.remove('open');
        if (headerSettingsBtn) headerSettingsBtn.classList.remove('open');
        if (infoSidebar) infoSidebar.classList.remove('open');
        if (openInfoBtn) openInfoBtn.classList.remove('open');

        hideMobileViews();

        switch (nav) {
          case 'home':
            setActiveNav('home');
            restoreHomeView();
            window.scrollTo({ top: 0, behavior: 'smooth' });
            break;

          case 'juz':
            // "Your Prayers" — open the dedicated salah view
            setActiveNav('juz');
            hideMainContent();
            if (mobileSalahView) {
              mobileSalahView.style.display = 'block';
              mobileSalahView.classList.add('active');
            }
            window.scrollTo({ top: 0, behavior: 'smooth' });
            break;

          case 'search':
            setActiveNav('search');
            hideMainContent();
            if (mobileSearchView) {
              mobileSearchView.style.display = 'block';
              mobileSearchView.classList.add('active');
              const input = document.getElementById('mobile-search-input');
              if (input) setTimeout(() => input.focus(), 100);
            }
            window.scrollTo({ top: 0, behavior: 'smooth' });
            break;

          case 'settings':
            setActiveNav('settings');
            hideMainContent();
            if (mobileSettingsView) {
              mobileSettingsView.style.display = 'block';
              mobileSettingsView.classList.add('active');
              if (typeof syncMobileSettings === 'function') syncMobileSettings();
            }
            window.scrollTo({ top: 0, behavior: 'smooth' });
            break;

          case 'chat':
            setActiveNav('chat');
            hideMainContent();
            const chatView = document.getElementById('mobile-chat-view');
            if (chatView) {
              chatView.style.display = 'block';
              chatView.classList.add('active');
              const ci = document.getElementById('chat-input');
              if (ci) setTimeout(() => ci.focus(), 100);
            }
            window.scrollTo({ top: 0, behavior: 'smooth' });
            break;
        }
      }

      // ---- Qibla View Navigation ----
      const openQiblaBtn = document.getElementById('open-qibla-view-btn');
      const qiblaBackBtn = document.getElementById('qibla-back-btn');

      if (openQiblaBtn) {
        openQiblaBtn.addEventListener('click', () => {
          if (mobileSalahView) { mobileSalahView.style.display = 'none'; mobileSalahView.classList.remove('active'); }
          if (mobileQiblaView) { mobileQiblaView.style.display = 'block'; mobileQiblaView.classList.add('active'); }
          initQiblaCompass();
        });
      }

      if (qiblaBackBtn) {
        qiblaBackBtn.addEventListener('click', () => {
          if (mobileQiblaView) { mobileQiblaView.style.display = 'none'; mobileQiblaView.classList.remove('active'); }
          if (mobileSalahView) {
            populateSalahView();
            mobileSalahView.style.display = 'block';
            mobileSalahView.classList.add('active');
          }
        });
      }

      // ---- Qibla Compass Logic ----
      function initQiblaCompass() {
        // Get stored qibla degree from the main qibla-direction element
        const qiblaEl = document.getElementById('qibla-direction');
        if (qiblaEl) {
          const match = qiblaEl.textContent.match(/(\d+)/);
          if (match) qiblaDegree = parseInt(match[1]);
        }
        const degDisplay = document.getElementById('qibla-degree-display');
        const needle = document.getElementById('qibla-needle');
        if (qiblaDegree !== null) {
          if (degDisplay) degDisplay.textContent = qiblaDegree + '°';
          if (needle) needle.style.transform = `rotate(${qiblaDegree}deg)`;
        }

        // Device orientation for live compass
        if (window.DeviceOrientationEvent) {
          window.addEventListener('deviceorientation', (e) => {
            if (e.alpha !== null && qiblaDegree !== null && needle) {
              const rotation = qiblaDegree - e.alpha;
              needle.style.transform = `rotate(${rotation}deg)`;
            }
          });
        }
      }


      // ---- Mobile Search Logic ----
      const mobileSearchInput = document.getElementById('mobile-search-input');
      const mobileSearchGoBtn = document.getElementById('mobile-search-go-btn');
      const mobileVoiceBtn = document.getElementById('mobile-voice-search-btn');
      const mobileSearchLang = document.getElementById('mobile-search-lang');
      const searchLangSelect = document.getElementById('search-lang-select');

      function doMobileSearch() {
        if (!mobileSearchInput || !searchBar) return;
        const query = mobileSearchInput.value.trim();
        if (!query) return;
        searchBar.value = query;
        if (searchLangSelect) {
          const activeLang = mobileSearchLang?.querySelector('.active');
          if (activeLang) searchLangSelect.value = activeLang.dataset.lang;
        }
        const searchButton = document.getElementById('search-button');
        if (searchButton) searchButton.click();
        else if (typeof searchAyahs === 'function') searchAyahs(query);
        hideMobileViews();
        if (typeof updateDisplayVisibility === 'function') updateDisplayVisibility();
      }

      if (mobileSearchGoBtn) mobileSearchGoBtn.addEventListener('click', doMobileSearch);
      if (mobileSearchInput) mobileSearchInput.addEventListener('keydown', (e) => {
        if (e.key === 'Enter') doMobileSearch();
      });

      if (mobileVoiceBtn) {
        mobileVoiceBtn.addEventListener('click', () => {
          const voiceBtn = document.getElementById('voice-search-btn');
          if (voiceBtn) voiceBtn.click();
        });
      }

      if (mobileSearchLang) {
        mobileSearchLang.addEventListener('click', (e) => {
          const btn = e.target.closest('button');
          if (!btn) return;
          mobileSearchLang.querySelectorAll('button').forEach(b => b.classList.remove('active'));
          btn.classList.add('active');
        });
      }

      // ---- Unified Mobile Settings Sync ----
      function syncMobileSettings() {
        const mapping = {
          'surah-select': 'mobile-surah-select',
          'reciter-select': 'mobile-reciter-select',
          'translation-select': 'mobile-translation-select',
          'tafsir-select': 'mobile-tafsir-select'
        };
        for (const [sid, mid] of Object.entries(mapping)) {
          const s = document.getElementById(sid);
          const m = document.getElementById(mid);
          if (s && m) {
            m.innerHTML = s.innerHTML;
            m.value = s.value;
          }
        }
        // Sync Toggles
        const tafsirTog = document.getElementById('tafsir-toggle-switch');
        const mTafsirTog = document.getElementById('mobile-tafsir-toggle-switch');
        if (tafsirTog && mTafsirTog) mTafsirTog.checked = tafsirTog.checked;

        const mContReadTog = document.getElementById('mobile-continue-reading-toggle');
        if (mContReadTog) mContReadTog.checked = localStorage.getItem('continueReadingDisabled') === 'true';

        // Sync Highlights (Themes, Fonts, Lang)
        const currentTheme = localStorage.getItem('theme') || 'auto';
        document.querySelectorAll('#mobile-theme-select-buttons button').forEach(b => b.classList.toggle('active', b.dataset.theme === currentTheme));

        const currentFont = localStorage.getItem('selectedFont') || 'kitab';
        document.querySelectorAll('#mobile-font-select-buttons button').forEach(b => b.classList.toggle('active', b.dataset.font === currentFont));

        const currentLang = localStorage.getItem('language') || 'ar';
        document.querySelectorAll('#mobile-language-select-buttons button').forEach(b => b.classList.toggle('active', b.dataset.lang === currentLang));

        // Sync Font Size
        const sSizeDisp = document.getElementById('font-size-display');
        const mSizeDisp = document.getElementById('mobile-font-size-display');
        if (sSizeDisp && mSizeDisp) mSizeDisp.textContent = sSizeDisp ? sSizeDisp.textContent : "100%";
      }
      window.syncMobileSettingsFromSidebar = syncMobileSettings; // Alias for compatibility

      // Initialize Listeners
      (function initMobileListeners() {
        const mobileView = document.getElementById('mobile-settings-view');
        if (!mobileView) return;

        // Event delegation for button groups
        mobileView.addEventListener('click', (e) => {
          const btn = e.target.closest('button');
          if (!btn) return;
          const parent = btn.parentElement;

          if (parent.id === 'mobile-theme-select-buttons') {
            const corresponding = Array.from(document.querySelectorAll('#theme-select-buttons button')).find(b => b.dataset.theme === btn.dataset.theme);
            if (corresponding) corresponding.click();
            parent.querySelectorAll('button').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
          } else if (parent.id === 'mobile-font-select-buttons') {
            const corresponding = Array.from(document.querySelectorAll('#font-select-buttons button')).find(b => b.dataset.font === btn.dataset.font);
            if (corresponding) corresponding.click();
            parent.querySelectorAll('button').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
          } else if (parent.id === 'mobile-language-select-buttons') {
            if (typeof setLanguage === 'function') setLanguage(btn.dataset.lang);
            parent.querySelectorAll('button').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
          }
        });

        // Font Size Buttons
        const mInc = document.getElementById('mobile-font-size-increase-btn');
        const mDec = document.getElementById('mobile-font-size-decrease-btn');
        if (mInc) mInc.addEventListener('click', () => { document.getElementById('font-size-increase-btn')?.click(); syncMobileSettings(); });
        if (mDec) mDec.addEventListener('click', () => { document.getElementById('font-size-decrease-btn')?.click(); syncMobileSettings(); });

        // Selects
        ['surah-select', 'reciter-select', 'translation-select', 'tafsir-select'].forEach(id => {
          const m = document.getElementById('mobile-' + id);
          const s = document.getElementById(id);
          if (m && s) {
            m.addEventListener('change', () => { s.value = m.value; s.dispatchEvent(new Event('change')); });
          }
        });

        // Toggles
        const mTafsirTog = document.getElementById('mobile-tafsir-toggle-switch');
        if (mTafsirTog) {
          mTafsirTog.addEventListener('change', () => {
            const sTog = document.getElementById('tafsir-toggle-switch');
            if (sTog) { sTog.checked = mTafsirTog.checked; sTog.dispatchEvent(new Event('change')); }
          });
        }
        const mContReadTog = document.getElementById('mobile-continue-reading-toggle');
        if (mContReadTog) {
          mContReadTog.addEventListener('change', () => {
            localStorage.setItem('continueReadingDisabled', mContReadTog.checked ? 'true' : 'false');
          });
        }

        // Sepia Sync
        const mSepia = document.getElementById('mobile-sepia-theme-select');
        if (mSepia) {
          mSepia.addEventListener('change', () => {
            const sSepia = document.getElementById('sepia-theme-select');
            if (sSepia) { sSepia.value = mSepia.value; sSepia.dispatchEvent(new Event('change')); }
          });
        }

        // Trigger sync on load
        syncMobileSettings();

        // Expose globally so navigation can trigger it
        window.syncMobileSettings = syncMobileSettings;
      })();
    })();

    // ========================================
    // PWA INSTALL PROMPT
    // ========================================
    (function () {
      let deferredPrompt;
      const banner = document.getElementById('pwa-install-banner');
      const installBtn = document.getElementById('pwa-install-btn');
      const dismissBtn = document.getElementById('pwa-dismiss-btn');

      if (!banner || localStorage.getItem('pwa-install-dismissed')) return;

      window.addEventListener('beforeinstallprompt', (e) => {
        e.preventDefault();
        deferredPrompt = e;
        banner.classList.add('show');
      });

      if (installBtn) {
        installBtn.addEventListener('click', async () => {
          if (!deferredPrompt) return;
          deferredPrompt.prompt();
          const { outcome } = await deferredPrompt.userChoice;
          if (outcome === 'accepted') {
            localStorage.setItem('pwa-install-dismissed', 'true');
          }
          deferredPrompt = null;
          banner.classList.remove('show');
        });
      }

      if (dismissBtn) {
        dismissBtn.addEventListener('click', () => {
          banner.classList.remove('show');
          localStorage.setItem('pwa-install-dismissed', 'true');
        });
      }

      window.addEventListener('appinstalled', () => {
        banner.classList.remove('show');
        localStorage.setItem('pwa-install-dismissed', 'true');
      });
    })();

    // ========================================
    // BACKGROUND AUDIO PLAYBACK (Wake Lock)
    // ========================================
    (function () {
      let wakeLock = null;

      async function requestWakeLock() {
        try {
          if ('wakeLock' in navigator) {
            wakeLock = await navigator.wakeLock.request('screen');
            wakeLock.addEventListener('release', () => {
              wakeLock = null;
            });
          }
        } catch (err) {
          console.warn('Wake Lock failed:', err);
        }
      }

      function releaseWakeLock() {
        if (wakeLock !== null) {
          wakeLock.release();
          wakeLock = null;
        }
      }

      surahAudio.addEventListener('play', requestWakeLock);
      surahAudio.addEventListener('pause', releaseWakeLock);
      surahAudio.addEventListener('ended', releaseWakeLock);

      // Re-acquire wake lock when page becomes visible again
      document.addEventListener('visibilitychange', () => {
        if (document.visibilityState === 'visible' && !surahAudio.paused) {
          requestWakeLock();
        }
      });
    })();
  </script>

  <!-- ========================================
       QURAN BUDDY CHATBOT ENGINE
       ======================================== -->

  <script>
    (function () {
      const chatMessages = document.getElementById('chat-messages');
      const chatInput = document.getElementById('chat-input');
      const chatSendBtn = document.getElementById('chat-send-btn');
      const chatQuickBtns = document.getElementById('chat-quick-btns');
      if (!chatMessages || !chatInput) return;

      // Helper to detect UI Language based on your search-lang-select
      function getAppLang() {
        const select = document.getElementById('search-lang-select');
        return (select && select.value.startsWith('en')) ? 'en' : 'ar';
      }

      // Helper to check if the user typed in Arabic
      const isArabicInput = (text) => /[\u0600-\u06FF]/.test(text);

      // --- Name Normalization Mapping ---
      const nameVariations = {
        'muhammad': /m[ou]h[ae]m+m[ua]d/i,
        'yasin': /y[aa]*s+ee*n|ya-sin/i,
        'musa': /musa|moses/i,
        'isa': /isa|jesus/i,
        'maryam': /maryam|mary/i,
        'ibrahim': /ibrahim|abraham/i,
        'nuh': /nuh|noah/i
      };

      const surahDB = [
        { n: 1, name: "Al-Fatiha", ar: "الفاتحة", ayahs: 7, type: "Meccan", meaning: "The Opening", desc: "The foundational Surah, recited in every Salah. It's a prayer for guidance." },
        { n: 2, name: "Al-Baqarah", ar: "البقرة", ayahs: 286, type: "Medinan", meaning: "The Cow", desc: "The longest chapter, containing Ayat al-Kursi (2:255)." },
        { n: 18, name: "Al-Kahf", ar: "الكهف", ayahs: 110, type: "Meccan", meaning: "The Cave", desc: "Focuses on the story of the Sleepers. Sunnah to read on Fridays." },
        { n: 36, name: "Ya-Sin", ar: "يس", ayahs: 83, type: "Meccan", meaning: "Ya-Sin", desc: "The 'Heart of the Quran'. Emphasizes resurrection." },
        { n: 67, name: "Al-Mulk", ar: "الملك", ayahs: 30, type: "Meccan", meaning: "The Sovereignty", desc: "Protects from grave punishment." }
      ];

      const qaDB = [
        {
          q: ["muhammad", "mohamed", "muhhamed", "mohammed", "muhammud", "محمد"],
          a: {
            en: "Prophet Muhammad ﷺ is the final messenger, known as the 'Seal of the Prophets' and a mercy to the worlds.",
            ar: "النبي محمد ﷺ هو خاتم الأنبياء والرسل، ورحمة للعالمين."
          }
        },
        {
          q: ["how many surahs", "total surahs", "كم سورة", "عدد السور"],
          a: {
            en: "The Quran has **114 Surahs**, 86 revealed in Makkah and 28 in Madinah.",
            ar: "يحتوي القرآن الكريم على **114 سورة**، 86 مكية و 28 مدنية."
          }
        },
        {
          q: ["yasin", "yaseen", "يس"],
          a: {
            en: "Surah Ya-Sin (#36) is known as the 'Heart of the Quran'.",
            ar: "سورة يس (#36) تُعرف بـ 'قلب القرآن'."
          }
        },
        {
          q: ["pillars of islam", "5 pillars", "أركان الإسلام"],
          a: {
            en: "The **5 Pillars** are: 1. Shahada, 2. Salah, 3. Zakat, 4. Sawm, 5. Hajj.",
            ar: "أركان الإسلام الخمسة هي: 1. الشهادة، 2. الصلاة، 3. الزكاة، 4. الصوم، 5. الحج."
          }
        },
        {
          q: ["salam", "hello", "hi", "assalamu", "سلام"],
          a: {
            en: "Wa Alaikum Assalam! 👋 I'm **Quran Buddy**. How can I help you today?",
            ar: "وعليكم السلام! 👋 أنا **رفيق القرآن**. كيف يمكنني مساعدتك اليوم؟"
          }
        }
      ];

      const offlineInspirations = [
        { en: '"Verily, with hardship comes ease." (94:6)', ar: '“فإن مع العسر يسراً” (الشرح: 6)' },
        { en: '"So remember Me; I will remember you." (2:152)', ar: '“فاذكروني أذكركم” (البقرة: 152)' }
      ];

      function findSurahByQuery(q) {
        q = q.toLowerCase().replace(/surah\s*/i, '').replace(/surat\s*/i, '').trim();
        const num = parseInt(q);
        if (window.surahsData && window.surahsData.length > 0) {
          if (!isNaN(num) && num >= 1 && num <= 114) {
            const s = window.surahsData[num - 1];
            return { n: s.number, name: s.englishName, ar: s.name, ayahs: s.numberOfAyahs, type: s.revelationType, meaning: s.englishNameTranslation };
          }
          const match = window.surahsData.find(s => s.englishName.toLowerCase().includes(q) || s.name.includes(q));
          if (match) return { n: match.number, name: match.englishName, ar: match.name, ayahs: match.numberOfAyahs, type: match.revelationType, meaning: match.englishNameTranslation };
        }
        if (!isNaN(num)) return surahDB.find(s => s.n === num) || null;
        return surahDB.find(s => s.name.toLowerCase().includes(q) || (s.ar && s.ar.includes(q))) || null;
      }

      async function getResponse(input) {
        const q = input.toLowerCase().trim();
        const isAr = isArabicInput(input);
        const uiLang = getAppLang();
        let bestMatch = null;
        let highestScore = 0;

        for (const item of qaDB) {
          let score = 0;
          for (const keyword of item.q) {
            if (nameVariations[keyword] && nameVariations[keyword].test(q)) {
              score += 10;
            } else {
              const regex = new RegExp('\\b' + keyword + '\\b', 'i');
              if (regex.test(q)) score += keyword.split(' ').length;
              if (isAr && q.includes(keyword)) score += 5;
            }
          }
          if (score > highestScore) {
            highestScore = score;
            bestMatch = (isAr && item.a.ar) ? item.a.ar : (item.a[uiLang] || item.a.en);
          }
        }
        if (highestScore >= 1) return bestMatch;

        if (q.includes('random') || q.includes('inspire') || q.includes('ayah') || q.includes('اية') || q.includes('آية')) {
          try {
            const randomNum = Math.floor(Math.random() * 6236) + 1;
            const edition = isAr ? 'ar.alafasy' : 'en.asad';
            const res = await fetch(`https://api.alquran.cloud/v1/ayah/${randomNum}/${edition}`);
            const data = await res.json();
            if (data.code === 200) {
              return `✨ "${data.data.text}"\n\n— **Surah ${isAr ? data.data.surah.name : data.data.surah.englishName}**, Ayah ${data.data.numberInSurah}`;
            }
          } catch (e) {
            const fallback = offlineInspirations[Math.floor(Math.random() * offlineInspirations.length)];
            return '✨ ' + (isAr ? fallback.ar : fallback.en);
          }
        }

        if (q.includes('surah') || q.includes('surat') || q.includes('سورة') || q.includes('عن')) {
          const cleaned = q.replace(/tell me about|info on|what is|about|سورة|عن/gi, '').trim();
          const surah = findSurahByQuery(cleaned);
          if (surah) {
            const labels = {
              en: { n: 'Number', a: 'Ayahs', r: 'Revelation', m: 'Meaning' },
              ar: { n: 'رقم السورة', a: 'عدد الآيات', r: 'النزول', m: 'المعنى' }
            }[uiLang];
            let res = `📖 **Surah ${surah.name}** (${surah.ar})\n`;
            res += `• ${labels.n}: ${surah.n} | ${labels.a}: ${surah.ayahs}\n`;
            res += `• ${labels.r}: ${surah.type}\n`;
            if (surah.meaning) res += `• ${labels.m}: "${surah.meaning}"\n`;
            return res;
          }
        }

        if (q.length > 2) {
          try {
            const searchEdition = isAr ? 'quran-uthmani' : 'en.sahih';
            const searchUrl = `https://api.alquran.cloud/v1/search/${encodeURIComponent(input)}/all/${searchEdition}`;
            const searchRes = await fetch(searchUrl);
            const searchData = await searchRes.json();
            if (searchData.code === 200 && searchData.data && searchData.data.matches.length > 0) {
              const match = searchData.data.matches[0];
              const intro = isAr ? `وجدت هذا في القرآن عن "${input}":` : `I found this in the Quran matching "${input}":`;
              return `${intro}\n\n📖 "${match.text}"\n\n— **Surah ${isAr ? match.surah.name : match.surah.englishName}**, Ayah ${match.numberInSurah}`;
            }
          } catch (e) { }
        }

        if (uiLang === 'ar') {
          return `لم أجد نتيجة مطابقة لـ "${input}". 🤔\n\nجرب سؤالي عن:\n• نبي معين (مثلاً: "النبي عيسى")\n• معلومات عن السور (مثلاً: "أطول سورة")\n• أو اكتب "آية" للحصول على إلهام!`;
        } else {
          return `I couldn't find an exact match for "${input}". 🤔\n\nTry asking me about:\n• A specific Prophet (e.g., 'Prophet Isa')\n• Surah facts (e.g., 'Longest Surah')\n• Or type 'inspire me' for a random Ayah!`;
        }
      }

      function addBubble(text, type) {
        const div = document.createElement('div');
        div.className = `chat-bubble ${type}`;
        if (type === 'bot') {
          const label = document.createElement('span');
          label.className = 'bubble-label';
          label.textContent = getAppLang() === 'ar' ? 'رفيق القرآن' : 'Quran Buddy';
          div.appendChild(label);
          const formatted = text.replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>').replace(/\n/g, '<br>');
          const content = document.createElement('span');
          content.innerHTML = formatted;
          div.appendChild(content);
        } else {
          div.textContent = text;
        }
        chatMessages.appendChild(div);
        chatMessages.scrollTop = chatMessages.scrollHeight;
      }

      async function handleSend() {
        const text = chatInput.value.trim();
        if (!text) return;
        addBubble(text, 'user');
        chatInput.value = '';
        const typing = document.createElement('div');
        typing.className = 'chat-typing';
        typing.id = 'chat-typing-indicator';
        typing.innerHTML = '<span></span><span></span><span></span>';
        chatMessages.appendChild(typing);
        chatMessages.scrollTop = chatMessages.scrollHeight;
        try {
          const botResponse = await getResponse(text);
          const t = document.getElementById('chat-typing-indicator');
          if (t) t.remove();
          addBubble(botResponse, 'bot');
        } catch (e) {
          const t = document.getElementById('chat-typing-indicator');
          if (t) t.remove();
          const errorMsg = getAppLang() === 'ar' ? "عذراً، حدث خطأ في الاتصال! 🌐" : "Sorry, my connection got interrupted! 🌐";
          addBubble(errorMsg, 'bot');
        }
      }

      chatSendBtn.addEventListener('click', handleSend);
      chatInput.addEventListener('keydown', (e) => { if (e.key === 'Enter') handleSend(); });
      if (chatQuickBtns) {
        chatQuickBtns.addEventListener('click', (e) => {
          const btn = e.target.closest('button');
          if (btn) { chatInput.value = btn.dataset.q; handleSend(); }
        });
      }
      // --- Single Welcome Message on load ---
      if (chatMessages && chatMessages.children.length === 0) {
        setTimeout(() => {
          const welcome = currentLanguage === 'ar' ? "السلام عليكم! أنا رفيق القرآن. كيف يمكنني مساعدتك؟" : "Assalamu Alaikum! 👋 I'm your Quran companion. Ask me anything!";
          addBubble(welcome, 'bot');
        }, 2000);
      }

      // ---- Qibla View Navigation Port ----
      const openQiblaBtn = document.getElementById('open-qibla-view-btn');
      const qiblaBackBtn = document.getElementById('qibla-back-btn');
      const mobileSalahView = document.getElementById('mobile-salah-view');
      const mobileQiblaView = document.getElementById('mobile-qibla-view');

      if (openQiblaBtn) {
        openQiblaBtn.addEventListener('click', () => {
          if (mobileSalahView) { mobileSalahView.style.display = 'none'; mobileSalahView.classList.remove('active'); }
          if (mobileQiblaView) { mobileQiblaView.style.display = 'block'; mobileQiblaView.classList.add('active'); }
          if (typeof initQiblaCompass === 'function') initQiblaCompass();
        });
      }

      if (qiblaBackBtn) {
        qiblaBackBtn.addEventListener('click', () => {
          if (mobileQiblaView) { mobileQiblaView.style.display = 'none'; mobileQiblaView.classList.remove('active'); }
          if (mobileSalahView) {
            mobileSalahView.style.display = 'block';
            mobileSalahView.classList.add('active');
          }
        });
      }
    })();
  </script>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"
    defer></script>
  <script src="https://kit.fontawesome.com/554af78da9.js" crossorigin="anonymous" defer></script>
</body>

</html>