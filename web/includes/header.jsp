<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
  String currentUri = request.getRequestURI();
  String pg = currentUri.substring(currentUri.lastIndexOf('/') + 1);
%>
<!DOCTYPE html>
<html lang="en" data-theme="indigo" data-mode="dark">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Library Management System · 3D Digital Sanctum</title>

  <!-- Typography: Editorial Serif + Tech Sans + Code Mono -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@600;700;800;900&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;700&display=swap" rel="stylesheet">

  <!-- Core Stylesheet with 8 Theme Variations -->
  <link rel="stylesheet" href="css/style.css">

  <!-- Three.js 3D WebGL Library (with pure CSS 3D fallback) -->
  <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
</head>
<body>

<!-- ── GLASSMORPHIC LUXURY NAVIGATION HEADER ─────────────────── -->
<header class="site-header">
  <a href="index.jsp" class="header-brand">
    <div class="brand-gem">📚</div>
    <div class="brand-title-wrap">
      <span class="brand-title">LibraryMS</span>
      <span class="brand-tagline">Digital Sanctum</span>
    </div>
  </a>

  <!-- Desktop Navigation -->
  <nav class="header-nav">
    <a href="index.jsp"      class="nav-link <%= pg.equals("index.jsp") || pg.isEmpty() ? "active" : "" %>">Dashboard</a>
    <a href="addBook.jsp"    class="nav-link <%= pg.equals("addBook.jsp")    ? "active" : "" %>">Add Book</a>
    <a href="viewBooks.jsp"  class="nav-link <%= pg.equals("viewBooks.jsp")  ? "active" : "" %>">Catalog</a>
    <a href="searchBook.jsp" class="nav-link <%= pg.equals("searchBook.jsp") ? "active" : "" %>">Search</a>
    <a href="issueBook.jsp"  class="nav-link <%= pg.equals("issueBook.jsp")  ? "active" : "" %>">Issue</a>
    <a href="returnBook.jsp" class="nav-link <%= pg.equals("returnBook.jsp") ? "active" : "" %>">Return</a>
  </nav>

  <!-- Header Controls: 4 Themes Switcher & Dark/Light Toggle -->
  <div class="header-actions">
    <!-- Theme Palette Selector -->
    <div class="theme-palette-wrapper">
      <button class="palette-btn" id="paletteBtn" title="Select Theme Palette" aria-label="Theme Palette">
        <span class="palette-swatch-ring"></span>
        <span>Themes</span>
        <span style="font-size: 0.7rem; opacity: 0.7;">▼</span>
      </button>

      <!-- Palette Dropdown (4 Themes) -->
      <div class="palette-dropdown" id="paletteDropdown">
        <div class="palette-dropdown-title">Curated Architectural Palettes</div>

        <div class="palette-option active" data-theme-val="indigo">
          <div class="palette-circle indigo"></div>
          <div class="palette-info">
            <span class="palette-name">Midnight Indigo</span>
            <span class="palette-desc">Deep navy & electric violet</span>
          </div>
        </div>

        <div class="palette-option" data-theme-val="cherry">
          <div class="palette-circle cherry"></div>
          <div class="palette-info">
            <span class="palette-name">Cherry & Alabaster</span>
            <span class="palette-desc">Rich cherry & warm cream</span>
          </div>
        </div>

        <div class="palette-option" data-theme-val="matcha">
          <div class="palette-circle matcha"></div>
          <div class="palette-info">
            <span class="palette-name">Matcha & Cream</span>
            <span class="palette-desc">Muted sage & deep forest</span>
          </div>
        </div>

        <div class="palette-option" data-theme-val="lavender">
          <div class="palette-circle lavender"></div>
          <div class="palette-info">
            <span class="palette-name">Lavender & Graphite</span>
            <span class="palette-desc">Lilac gradients & dark plum</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Dark / Light Mode Toggle Button -->
    <button class="mode-toggle-btn" id="modeToggleBtn" title="Toggle Light / Dark Mode" aria-label="Toggle Light / Dark Mode">
      <span id="modeIcon">☀️</span>
    </button>

    <!-- Mobile Menu Trigger -->
    <button class="mobile-menu-btn" id="mobileMenuBtn" aria-label="Open Navigation">☰</button>
  </div>
</header>

<!-- Mobile Navigation Drawer Overlay -->
<div id="mobileDrawerOverlay" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.6);backdrop-filter:blur(8px);z-index:998;"></div>
<div id="mobileDrawer" style="display:none;position:fixed;top:var(--header-h);left:0;right:0;background:var(--surface-solid);border-bottom:1px solid var(--surface-border);padding:1.5rem;z-index:999;flex-direction:column;gap:0.75rem;">
  <a href="index.jsp"      class="nav-link <%= pg.equals("index.jsp") || pg.isEmpty() ? "active" : "" %>">🏛️ Dashboard</a>
  <a href="addBook.jsp"    class="nav-link <%= pg.equals("addBook.jsp")    ? "active" : "" %>">➕ Add Book</a>
  <a href="viewBooks.jsp"  class="nav-link <%= pg.equals("viewBooks.jsp")  ? "active" : "" %>">📖 Catalog Records</a>
  <a href="searchBook.jsp" class="nav-link <%= pg.equals("searchBook.jsp") ? "active" : "" %>">🔍 Search Catalog</a>
  <a href="issueBook.jsp"  class="nav-link <%= pg.equals("issueBook.jsp")  ? "active" : "" %>">📤 Issue Book</a>
  <a href="returnBook.jsp" class="nav-link <%= pg.equals("returnBook.jsp") ? "active" : "" %>">📥 Return Book</a>
</div>
