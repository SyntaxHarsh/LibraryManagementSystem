/**
 * ============================================================================
 * SIGNATURE 3D LIBRARY SHELVES ENGINE (shelf3d.js)
 * Immersive WebGL & CSS 3D Hybrid Architecture
 * Scroll-driven splitting shelves + particle dust rays + emerging glass panels
 * ============================================================================
 */

(function () {
  'use strict';

  // State
  let scene, camera, renderer, leftShelfGroup, rightShelfGroup;
  let particlesMesh, pointLight1, pointLight2;
  let hasThree = typeof THREE !== 'undefined';
  let targetScroll = 0;
  let currentScroll = 0;
  let maxScroll = 750; // Pixel threshold for full shelf separation

  // DOM Elements
  const heroStage = document.querySelector('.shelf-stage-3d');
  const leftDomShelf = document.querySelector('.shelf-half.left');
  const rightDomShelf = document.querySelector('.shelf-half.right');
  const heroContent = document.querySelector('.hero-center-content');
  const scrollIndicator = document.querySelector('.scroll-indicator-wrap');
  const featureCards = document.querySelectorAll('.features-3d-grid .glass-card-3d');

  /* ── 1. THREE.JS 3D SCENE INITIALIZATION ───────────────────────────────── */
  function initThreeScene() {
    if (!hasThree || !heroStage) return;

    const canvas = document.getElementById('threejs-canvas');
    if (!canvas) return;

    const width = heroStage.clientWidth;
    const height = heroStage.clientHeight;

    // 1. Scene
    scene = new THREE.Scene();
    scene.fog = new THREE.FogExp2(0x0a0c16, 0.02);

    // 2. Camera (Positioned with clear center corridor)
    camera = new THREE.PerspectiveCamera(46, width / height, 0.1, 100);
    camera.position.set(0, 0.6, 15);

    // 3. Renderer
    renderer = new THREE.WebGLRenderer({
      canvas: canvas,
      alpha: true,
      antialias: true,
      powerPreference: 'high-performance'
    });
    renderer.setSize(width, height);
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    renderer.shadowMap.enabled = true;
    renderer.shadowMap.type = THREE.PCFSoftShadowMap;

    // 4. Lighting (Warm ambient + volumetric spotlights)
    const ambientLight = new THREE.AmbientLight(0xffeedd, 0.6);
    scene.add(ambientLight);

    pointLight1 = new THREE.PointLight(0xffaa55, 1.8, 28);
    pointLight1.position.set(0, 4, 6);
    scene.add(pointLight1);

    pointLight2 = new THREE.PointLight(0x6366f1, 1.3, 24);
    pointLight2.position.set(-6, -2, 6);
    scene.add(pointLight2);

    const dirLight = new THREE.DirectionalLight(0xfff5ea, 1.2);
    dirLight.position.set(6, 12, 10);
    dirLight.castShadow = true;
    scene.add(dirLight);

    // 5. Build 3D Shelves (Positioned to frame the hero text)
    build3DShelves();

    // 6. Build Atmospheric Floating Dust Particles
    buildAtmosphericDust();

    // 7. Window Resize Listener
    window.addEventListener('resize', onWindowResize, { passive: true });

    // 8. Start Render Loop
    requestAnimationFrame(renderLoop);
  }

  /* ── 2. BUILD 3D BOOKSHELVES WITH BOOKS ────────────────────────────────── */
  function build3DShelves() {
    const woodMaterial = new THREE.MeshStandardMaterial({
      color: 0x22120b,
      roughness: 0.72,
      metalness: 0.15
    });

    const bookColors = [
      0x722F37, 0x1E3A8A, 0x15803D, 0xB45309, 0x4C1D95, 0x831843, 0x1F2937, 0x0F766E
    ];

    function createSingleShelfStructure(isLeft) {
      const shelfGroup = new THREE.Group();

      // Main vertical frame
      const frameGeo = new THREE.BoxGeometry(4.4, 8.8, 1.4);
      const frameMesh = new THREE.Mesh(frameGeo, woodMaterial);
      frameMesh.position.y = 0;
      shelfGroup.add(frameMesh);

      // Hollow inner shelves (3 tiers)
      const tierYs = [2.3, 0, -2.3];
      tierYs.forEach((yPos) => {
        const shelfPlank = new THREE.Mesh(
          new THREE.BoxGeometry(4.0, 0.18, 1.3),
          new THREE.MeshStandardMaterial({ color: 0x3d2015, roughness: 0.6 })
        );
        shelfPlank.position.set(0, yPos, 0.1);
        shelfGroup.add(shelfPlank);

        // Populate tier with books
        const bookCount = 12;
        let startX = -1.7;
        for (let b = 0; b < bookCount; b++) {
          const bWidth = 0.2 + Math.random() * 0.12;
          const bHeight = 1.3 + Math.random() * 0.55;
          const bDepth = 0.85 + Math.random() * 0.2;
          const bColor = bookColors[Math.floor(Math.random() * bookColors.length)];

          const bookMesh = new THREE.Mesh(
            new THREE.BoxGeometry(bWidth, bHeight, bDepth),
            new THREE.MeshStandardMaterial({
              color: bColor,
              roughness: 0.5,
              metalness: 0.2
            })
          );

          const tiltZ = (Math.random() - 0.5) * 0.08;
          bookMesh.rotation.z = tiltZ;
          bookMesh.position.set(startX + bWidth / 2, yPos + bHeight / 2 + 0.09, 0.15);
          shelfGroup.add(bookMesh);

          startX += bWidth + 0.04;
        }
      });

      return shelfGroup;
    }

    // Left Shelf Group (Positioned at initial frame margin -5.2 for center text clearance)
    leftShelfGroup = createSingleShelfStructure(true);
    leftShelfGroup.position.set(-5.2, 0, 0);
    scene.add(leftShelfGroup);

    // Right Shelf Group (Positioned at initial frame margin +5.2 for center text clearance)
    rightShelfGroup = createSingleShelfStructure(false);
    rightShelfGroup.position.set(5.2, 0, 0);
    scene.add(rightShelfGroup);
  }

  /* ── 3. FLOATING DUST PARTICLES ────────────────────────────────────────── */
  function buildAtmosphericDust() {
    const particleCount = 280;
    const geometry = new THREE.BufferGeometry();
    const positions = new Float32Array(particleCount * 3);
    const scales = new Float32Array(particleCount);

    for (let i = 0; i < particleCount; i++) {
      positions[i * 3] = (Math.random() - 0.5) * 24;
      positions[i * 3 + 1] = (Math.random() - 0.5) * 15;
      positions[i * 3 + 2] = Math.random() * 14 - 3;
      scales[i] = Math.random() * 0.06 + 0.02;
    }

    geometry.setAttribute('position', new THREE.BufferAttribute(positions, 3));

    const material = new THREE.PointsMaterial({
      color: 0xffe6c2,
      size: 0.08,
      transparent: true,
      opacity: 0.65,
      blending: THREE.AdditiveBlending
    });

    particlesMesh = new THREE.Points(geometry, material);
    scene.add(particlesMesh);
  }

  function onWindowResize() {
    if (!camera || !renderer || !heroStage) return;
    const w = heroStage.clientWidth;
    const h = heroStage.clientHeight;
    camera.aspect = w / h;
    camera.updateProjectionMatrix();
    renderer.setSize(w, h);
  }

  /* ── 4. SMOOTH SCROLL PROGRESS & ANIMATION SYNCHRONIZATION ─────────────── */
  function onScroll() {
    targetScroll = window.scrollY || window.pageYOffset;
  }
  window.addEventListener('scroll', onScroll, { passive: true });

  /* ── 5. RENDER & MOTION LOOP ───────────────────────────────────────────── */
  function renderLoop(time) {
    requestAnimationFrame(renderLoop);

    // Smooth lerp scroll progress
    currentScroll += (targetScroll - currentScroll) * 0.08;
    const progress = Math.min(Math.max(currentScroll / maxScroll, 0), 1);

    // 1. Three.js WebGL Shelf Motion
    if (leftShelfGroup && rightShelfGroup) {
      // Split apart horizontally
      leftShelfGroup.position.x = -5.2 - progress * 9.0;
      rightShelfGroup.position.x = 5.2 + progress * 9.0;

      // Push back in perspective & slight architectural rotation
      leftShelfGroup.position.z = -progress * 5.0;
      rightShelfGroup.position.z = -progress * 5.0;
      leftShelfGroup.rotation.y = progress * 0.38;
      rightShelfGroup.rotation.y = -progress * 0.38;

      // Camera push forward into the opening library sanctum
      camera.position.z = 15 - progress * 2.8;

      // Subtle dust particle drift
      if (particlesMesh) {
        particlesMesh.rotation.y = time * 0.00015;
        particlesMesh.position.y = Math.sin(time * 0.001) * 0.2;
      }

      renderer.render(scene, camera);
    }

    // 2. Synchronized DOM Elements Transform (CSS 3D Splitting Shelves)
    if (leftDomShelf && rightDomShelf) {
      const xPercent = progress * 115;
      const zTranslate = -progress * 260;
      const rotY = progress * 24;

      leftDomShelf.style.transform = `translateX(-${xPercent}%) translateZ(${zTranslate}px) rotateY(${rotY}deg)`;
      rightDomShelf.style.transform = `translateX(${xPercent}%) translateZ(${zTranslate}px) rotateY(-${rotY}deg)`;
    }

    // 3. Hero Center Content Fade & Push Depth
    if (heroContent) {
      const contentFade = Math.max(1 - progress * 1.8, 0);
      const contentZ = -progress * 200;
      heroContent.style.opacity = contentFade;
      heroContent.style.transform = `translateZ(${contentZ}px) scale(${1 - progress * 0.15})`;
      heroContent.style.pointerEvents = contentFade < 0.2 ? 'none' : 'auto';
    }

    // 4. Scroll indicator fade
    if (scrollIndicator) {
      scrollIndicator.style.opacity = Math.max(1 - progress * 3.5, 0);
    }

    // 5. Emerging 3D Glass Feature Panels Reveal Progression
    featureCards.forEach((card, index) => {
      const cardThreshold = 0.15 + index * 0.12;
      const cardProgress = Math.min(Math.max((progress - cardThreshold) / 0.3, 0), 1);

      const rotateX = (1 - cardProgress) * 25;
      const translateY = (1 - cardProgress) * 60;
      const translateZ = (1 - cardProgress) * -120;

      card.style.opacity = cardProgress;
      card.style.transform = `translate3d(0, ${translateY}px, ${translateZ}px) rotateX(${rotateX}deg)`;
    });
  }

  /* ── 6. INITIALIZATION HOOK ────────────────────────────────────────────── */
  document.addEventListener('DOMContentLoaded', () => {
    initThreeScene();

    // Scroll to explore button trigger
    const exploreBtn = document.getElementById('exploreBtn');
    if (exploreBtn) {
      exploreBtn.addEventListener('click', (e) => {
        e.preventDefault();
        const target = document.getElementById('features-stage');
        if (target) {
          target.scrollIntoView({ behavior: 'smooth' });
        } else {
          window.scrollTo({ top: 600, behavior: 'smooth' });
        }
      });
    }

    // Scroll indicator click trigger
    if (scrollIndicator) {
      scrollIndicator.addEventListener('click', () => {
        window.scrollTo({ top: 650, behavior: 'smooth' });
      });
    }
  });

})();
