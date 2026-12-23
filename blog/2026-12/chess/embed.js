// Leave the link usable on its own and fetch the game only on request.
const play = document.querySelector('#play');
const start = play.querySelector('a');
start.addEventListener('click', event => {
  if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
  event.preventDefault();

  const game = document.createElement('iframe');
  game.title = 'Crossplay — play chess and poker';
  game.src = start.href;
  game.addEventListener('load', () => {
    const body = game.contentDocument?.body;
    if (!body) return;
    // Size to the content so touch users can scroll the article normally.
    new ResizeObserver(([entry]) => {
      game.height = String(Math.ceil(entry.contentRect.height));
    }).observe(body);
  });

  const full = document.createElement('a');
  full.href = start.href;
  full.textContent = 'Open a new match in a separate tab';
  full.target = '_blank';
  full.rel = 'noopener';
  play.replaceChildren(game, full);
  game.focus({ preventScroll: true });
  game.scrollIntoView({ block: 'start' });
});
