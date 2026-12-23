// Leave the link usable on its own and fetch the game only on request.
const play = document.querySelector('#play');
const start = play.querySelector('a');
start.addEventListener('click', event => {
  if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
  event.preventDefault();

  const game = document.createElement('iframe');
  game.title = 'Play both sides';
  game.height = '640';
  game.src = start.href;
  game.addEventListener('load', () => {
    const body = game.contentDocument?.body;
    if (!body) return;
    // Size to the content so touch users can scroll the article normally.
    let first = true;
    new ResizeObserver(([entry]) => {
      // The loading message is much shorter than the board. Keep the space
      // reserved until both sides are ready to play.
      if (!body.querySelector('.games, [role="alert"]')) return;
      game.height = String(Math.ceil(entry.contentRect.height));
      if (!first) return;
      first = false;
      requestAnimationFrame(() => {
        const rect = game.getBoundingClientRect();
        if (rect.top >= 0 && rect.top < innerHeight && rect.bottom > innerHeight) {
          game.scrollIntoView({ block: 'start' });
        }
      });
    }).observe(body);
  });

  play.replaceChildren(game);
  game.focus({ preventScroll: true });
  game.scrollIntoView({ block: 'start' });
});
