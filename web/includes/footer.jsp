<!-- ── LUXURY ARCHITECTURAL FOOTER ────────────────────────── -->
<footer class="site-footer-3d">
  <div class="footer-inner-wrap">
    <div class="footer-brand-side">
      <div class="brand-gem" style="width: 34px; height: 34px; font-size: 1rem;">📚</div>
      <div>
        <div style="font-family: var(--font-serif); font-weight: 700; font-size: 0.98rem; color: var(--text-hero);">LibraryMS</div>
        <div style="font-size: 0.72rem; color: var(--text-muted);">Architectural Digital Sanctum</div>
      </div>
    </div>
    <div class="footer-copyright">
      &copy; <%= java.time.Year.now().getValue() %> Library Management System &middot; Engineered with 3D Spatial Architecture
    </div>
  </div>
</footer>

<!-- Toast Container -->
<div class="toast-shelf-container" id="toastShelfContainer"></div>

<!-- Mobile Drawer Script -->
<script>
(function() {
  const mobileBtn = document.getElementById('mobileMenuBtn');
  const drawer = document.getElementById('mobileDrawer');
  const overlay = document.getElementById('mobileDrawerOverlay');

  if (mobileBtn && drawer && overlay) {
    function toggleDrawer(open) {
      drawer.style.display = open ? 'flex' : 'none';
      overlay.style.display = open ? 'block' : 'none';
    }
    mobileBtn.addEventListener('click', () => {
      const isOpen = drawer.style.display === 'flex';
      toggleDrawer(!isOpen);
    });
    overlay.addEventListener('click', () => toggleDrawer(false));
  }
})();
</script>

<!-- Core 3D Application Scripts -->
<script src="js/app3d.js"></script>

</body>
</html>
