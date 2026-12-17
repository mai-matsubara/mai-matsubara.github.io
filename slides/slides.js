// Page numbers and keyboard navigation (arrow keys, PageUp/PageDown, Space) between slides.
(function () {
  const slides = Array.from(document.querySelectorAll('.slide'));
  slides.forEach((s, i) => {
    s.id = s.id || 's' + (i + 1);
    const n = s.querySelector('.foot .pg');
    if (n) n.textContent = (i + 1) + ' / ' + slides.length;
  });
  function current() {
    const mid = window.innerHeight / 3;
    let best = 0;
    slides.forEach((s, i) => { if (s.getBoundingClientRect().top <= mid) best = i; });
    return best;
  }
  document.addEventListener('keydown', (e) => {
    if (e.metaKey || e.ctrlKey || e.altKey) return;
    const next = ['ArrowRight', 'ArrowDown', 'PageDown', ' '].includes(e.key);
    const prev = ['ArrowLeft', 'ArrowUp', 'PageUp'].includes(e.key);
    if (!next && !prev) return;
    e.preventDefault();
    const i = Math.max(0, Math.min(slides.length - 1, current() + (next ? 1 : -1)));
    slides[i].scrollIntoView({ block: 'start' });
  });
})();
