document.getElementById('year').textContent = new Date().getFullYear();

const moon = document.querySelector('.moon-background');
const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
let moonFrame = null;

function positionMoon() {
  // The moon drifts at a fraction of the scroll speed, capped at 100 px.
  const offset = reducedMotion.matches ? 0 : -Math.min(window.scrollY * 0.055, 100);
  moon.style.setProperty('--moon-offset', `${offset}px`);
  moonFrame = null;
}

function scheduleMoon() {
  if (!reducedMotion.matches && moonFrame === null) {
    moonFrame = window.requestAnimationFrame(positionMoon);
  }
}

window.addEventListener('scroll', scheduleMoon, { passive: true });
reducedMotion.addEventListener('change', positionMoon);
positionMoon();
