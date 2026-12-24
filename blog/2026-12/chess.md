---
title: Can a chess engine play poker?
pagetitle: Can a chess engine play poker? A Stockfish experiment
author: Nishant Shukla
date: 2026-12-26
date-meta: 2026-12-26T12:00:00Z
lang: en
description-meta: Can deeper chess search help Stockfish win at poker? I trained a transformer to translate between games and tested it over 40,000 Texas Hold'em matches.
canonical_url: https://shukla.io/blog/2026-12/chess.html
og_image: https://shukla.io/blog/2026-12/chess/training-mosaic.png
og_image_alt: A mosaic of chessboards and cards represents 270,000 chess games and 1,020,000 simulated poker matches.
---

One of my favorite things about computer chess analysis is seeing exactly when everything went wrong.

![](chess-grid-commentary.webp){.chess-grid}

You can draw a similar graph for poker. The blue line below tracks changes in White's expected score in chess. The orange line tracks changes in Player A's expected share of the chips. I scaled each line so that one unit represents a typical swing in that game.

![](chess-poker.webp){.chess-alignment}

See where both lines shoot up? Black retreats a bishop and White gains the advantage. At the poker table, Player A makes a straight and wins the 1,576-chip pot.

I lined up these two games by matching the shapes of the curves. In both, a player falls behind, takes the lead in a single turn, and holds it for several more.

I collected 270,000 historical chess games from [Lichess](https://huggingface.co/datasets/Lichess/standard-chess-games) and independently simulated 1,020,000 heads-up Texas Hold'em matches. To draw these curves, I estimated how well each player was doing at each step. I call that estimate *utility*. I used [Stockfish](https://stockfishchess.org/) for chess and an evaluator derived from [GTOpen](https://github.com/MatthewPDingle/GTOpen) for poker.

![](chess/training-mosaic.svg){.chess-mosaic}

For each of 9,099,885 moves by White, I looked for four stretches of poker where the orange line rose and fell much like the blue one. I compared the curves over the last 8, 16, and 32 steps.

I turned these pairs into fill-in-the-blank exercises for a 21-million-parameter cross-attention Transformer. I'd show it the recent history of both games, including the last chess move, but hide the last poker action.

The model learned to predict what kind of action was missing and how it changed the player's expected share of the chips. I also trained it in reverse, hiding the chess move instead.

![](chess/transformer.svg){.chess-transformer}

If I move a chess piece, the system uses those predictions to choose a legal action at the poker table. If my wife makes a bet, it picks a legal chess move in response. We can play against each other without either of us knowing the rules of the other person's game.

Could I make Stockfish better at poker simply by letting it think harder about chess?

![](chess/stockfish-poker.svg){.chess-duel}

Try playing both sides. Move a white piece and watch what happens at the poker table. Then play the face-up hand and see how Black responds.

<div id="play" class="demo">
  <a class="start" href="chess/play/?v=3">Play both sides</a>
  <small>26.4 MB · Stockfish Lite and an 8-bit version of the transformer run in your browser.</small>
</div>
<script src="chess/embed.js?v=2" defer></script>
