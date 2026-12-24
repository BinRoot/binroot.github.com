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

Likewise, a poker engine can also compute the utility of the table over time. And below, let's take a look at a poker game and a chess match that basically follow the same trends in utility over time.

![](chess-poker.webp){.chess-alignment}

I collected 270,000 historical chess games from [Lichess](https://huggingface.co/datasets/Lichess/standard-chess-games) and independently simulated 1,020,000 heads-up Texas Hold'em matches. I then evaluated the utility of each game as it unfolded, using [Stockfish](https://stockfishchess.org/) for chess and an evaluator derived from [GTOpen](https://github.com/MatthewPDingle/GTOpen) for poker.

![](chess/training-mosaic.svg){.chess-mosaic}

For each of 9,099,885 chess decision points, I found four nearby poker histories with similar utility trends. This lets me create a correspondence between the state of the world in chess and that in poker. I trained a 21-million-parameter cross-attention Transformer to translate decisions between chess and poker.

![](chess/transformer.svg){.chess-transformer}

That means I can play chess and my wife can play poker, and we can play against each other without either of us knowing the rules of the other person’s game.

Could I make Stockfish better at poker simply by letting it think harder about chess?

![](chess/stockfish-poker.svg){.chess-duel}

Try playing both sides. Move a white piece and watch what happens at the poker table. Then play the face-up hand and see how Black responds.

<div id="play" class="demo">
  <a class="start" href="chess/play/?v=3">Play both sides</a>
  <small>26.4 MB · Stockfish Lite and an 8-bit version of the transformer run in your browser.</small>
</div>
<script src="chess/embed.js?v=2" defer></script>
