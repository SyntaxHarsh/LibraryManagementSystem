/**
 * ============================================================================
 * CORE APPLICATION & 3D INTERACTION ENGINE (app3d.js)
 * 4 Themes x Light/Dark System · Interactive 3D Card Tilt · Live Stat Counters
 * ============================================================================
 */

(function () {
  'use strict';

  /* ── 1. THEME MATRIX SYSTEM (4 THEMES × 2 MODES) ───────────────────────── */
  const THEMES = ['indigo', 'cherry', 'matcha', 'lavender'];
  const MODES = ['light', 'dark'];

  const html = document.documentElement;
  const paletteBtn = document.getElementById('paletteBtn');
  const paletteDropdown = document.getElementById('paletteDropdown');
  const modeToggleBtn = document.getElementById('modeToggleBtn');
  const modeIcon = document.getElementById('modeIcon');
  const paletteOptions = document.querySelectorAll('.palette-option');

  // Load saved preferences or intelligent defaults
  let currentTheme = localStorage.getItem('lms_theme') || 'indigo';
  let currentMode = localStorage.getItem('lms_mode') || 'dark';

  // Apply theme & mode to HTML root
  function applyThemeSettings(theme, mode) {
    if (!THEMES.includes(theme)) theme = 'indigo';
    if (!MODES.includes(mode)) mode = 'dark';

    currentTheme = theme;
    currentMode = mode;

    html.setAttribute('data-theme', theme);
    html.setAttribute('data-mode', mode);

    localStorage.setItem('lms_theme', theme);
    localStorage.setItem('lms_mode', mode);

    // Update Mode Button Icon
    if (modeIcon) {
      modeIcon.textContent = mode === 'dark' ? '☀️' : '🌙';
    }

    // Update active state in dropdown
    paletteOptions.forEach((opt) => {
      const optTheme = opt.getAttribute('data-theme-val');
      if (optTheme === theme) {
        opt.classList.add('active');
      } else {
        opt.classList.remove('active');
      }
    });
  }

  // Initial apply
  applyThemeSettings(currentTheme, currentMode);

  // Palette Dropdown Toggle
  if (paletteBtn && paletteDropdown) {
    paletteBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      paletteDropdown.classList.toggle('open');
    });

    document.addEventListener('click', (e) => {
      if (!paletteDropdown.contains(e.target) && e.target !== paletteBtn) {
        paletteDropdown.classList.remove('open');
      }
    });

    paletteOptions.forEach((opt) => {
      opt.addEventListener('click', () => {
        const selectedTheme = opt.getAttribute('data-theme-val');
        applyThemeSettings(selectedTheme, currentMode);
        paletteDropdown.classList.remove('open');
        show3DToast(`Applied Theme: ${capitalize(selectedTheme)}`, 'info');
      });
    });
  }

  // Light / Dark Mode Toggle
  if (modeToggleBtn) {
    modeToggleBtn.addEventListener('click', () => {
      const nextMode = currentMode === 'dark' ? 'light' : 'dark';
      applyThemeSettings(currentTheme, nextMode);
      show3DToast(`Switched to ${nextMode.toUpperCase()} mode`, 'info');
    });
  }

  function capitalize(str) {
    return str.charAt(0).toUpperCase() + str.slice(1);
  }

  /* ── 2. CURSOR-RESPONSIVE 3D CARD TILT EFFECT ──────────────────────────── */
  const tiltCards = document.querySelectorAll('.glass-card-3d, .stat-card-3d');

  tiltCards.forEach((card) => {
    let bounds;

    function onMouseEnter() {
      bounds = card.getBoundingClientRect();
      card.style.transition = 'transform 0.1s ease-out, box-shadow 0.25s ease';
    }

    function onMouseMove(e) {
      if (!bounds) bounds = card.getBoundingClientRect();
      const mouseX = e.clientX - bounds.left;
      const mouseY = e.clientY - bounds.top;

      const xPercent = (mouseX / bounds.width) * 100;
      const yPercent = (mouseY / bounds.height) * 100;

      // Update Specular Sheen gradient position
      card.style.setProperty('--mouse-x', `${xPercent}%`);
      card.style.setProperty('--mouse-y', `${yPercent}%`);

      // Calculate 3D tilt angles (Max 12 degrees)
      const xRot = ((mouseY - bounds.height / 2) / (bounds.height / 2)) * -10;
      const yRot = ((mouseX - bounds.width / 2) / (bounds.width / 2)) * 10;

      card.style.transform = `perspective(1000px) rotateX(${xRot.toFixed(2)}deg) rotateY(${yRot.toFixed(2)}deg) translateZ(12px) scale3d(1.02, 1.02, 1.02)`;
    }

    function onMouseLeave() {
      card.style.transition = 'transform 0.45s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.3s ease';
      card.style.transform = 'perspective(1000px) rotateX(0deg) rotateY(0deg) translateZ(0) scale3d(1, 1, 1)';
    }

    card.addEventListener('mouseenter', onMouseEnter, { passive: true });
    card.addEventListener('mousemove', onMouseMove, { passive: true });
    card.addEventListener('mouseleave', onMouseLeave, { passive: true });
  });

  /* ── 3. ANIMATED STATISTICS COUNTER ────────────────────────────────────── */
  const statNumbers = document.querySelectorAll('.stat-value-3d');
  let animatedStats = false;

  function runStatsCounter() {
    if (animatedStats) return;

    statNumbers.forEach((el) => {
      const rawText = el.textContent.trim();
      const targetVal = parseInt(rawText, 10);
      if (isNaN(targetVal) || targetVal === 0) return;

      let currentVal = 0;
      const duration = 1400; // ms
      const steps = 35;
      const increment = targetVal / steps;
      const intervalTime = duration / steps;

      el.textContent = '0';

      const timer = setInterval(() => {
        currentVal += increment;
        if (currentVal >= targetVal) {
          el.textContent = targetVal;
          clearInterval(timer);
        } else {
          el.textContent = Math.floor(currentVal);
        }
      }, intervalTime);
    });

    animatedStats = true;
  }

  // Trigger stats on scroll view
  window.addEventListener(
    'scroll',
    () => {
      const statsBanner = document.querySelector('.stats-banner-3d');
      if (statsBanner && !animatedStats) {
        const rect = statsBanner.getBoundingClientRect();
        if (rect.top <= window.innerHeight * 0.9) {
          runStatsCounter();
        }
      }
    },
    { passive: true }
  );

  /* ── 4. GLOBAL 3D TOAST NOTIFICATION SYSTEM ────────────────────────────── */
  window.show3DToast = function (message, type = 'info', duration = 3800) {
    let container = document.getElementById('toastShelfContainer');
    if (!container) {
      container = document.createElement('div');
      container.id = 'toastShelfContainer';
      container.className = 'toast-shelf-container';
      document.body.appendChild(container);
    }

    const icons = {
      success: '✨',
      error: '⚠️',
      info: '💡',
      warning: '⏳'
    };

    const toast = document.createElement('div');
    toast.className = `toast-3d toast-${type}`;
    toast.innerHTML = `
      <span style="font-size: 1.25rem;">${icons[type] || '💡'}</span>
      <div style="flex: 1; font-weight: 600; font-size: 0.88rem;">${message}</div>
      <button style="color: var(--text-muted); padding: 0 4px; font-size: 1.1rem;" onclick="this.closest('.toast-3d').remove()">✕</button>
    `;

    container.appendChild(toast);

    setTimeout(() => {
      toast.style.opacity = '0';
      toast.style.transform = 'translateX(40px)';
      toast.style.transition = 'all 0.3s ease';
      setTimeout(() => toast.remove(), 300);
    }, duration);
  };

  /* ── 5. HEADER SCROLL DETECTION ────────────────────────────────────────── */
  const header = document.querySelector('.site-header');
  window.addEventListener(
    'scroll',
    () => {
      if (window.scrollY > 40) {
        header?.classList.add('scrolled');
      } else {
        header?.classList.remove('scrolled');
      }
    },
    { passive: true }
  );

  /* ── 6. AUTO-DISMISS ALERT BANNERS ─────────────────────────────────────── */
  document.querySelectorAll('.alert-banner-3d[data-auto-dismiss]').forEach((alert) => {
    const delay = parseInt(alert.getAttribute('data-auto-dismiss'), 10) || 5000;
    setTimeout(() => {
      alert.style.transition = 'all 0.4s ease';
      alert.style.opacity = '0';
      alert.style.transform = 'translateY(-10px)';
      setTimeout(() => alert.remove(), 400);
    }, delay);
  });
})();
