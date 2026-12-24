---
title: Can a chess engine play poker?
pagetitle: Can a chess engine play poker? A Stockfish experiment
author: "[Nishant Shukla](https://shukla.io/){rel=author}"
date: 2026-12-26
date-meta: 2026-12-26T12:00:00Z
lang: en
description-meta: Can deeper chess search help Stockfish win at poker? I trained a transformer to translate between games and tested it over 40,000 Texas Hold'em matches.
canonical_url: https://shukla.io/blog/2026-12/chess.html
og_image: https://shukla.io/blog/2026-12/chess/training-mosaic.png
og_image_alt: A mosaic of chessboards and cards represents 270,000 chess games and 1,020,000 simulated poker matches.
include-before: |
  <nav class="article-navigation" aria-label="Site navigation">
    <a href="../../">shukla.io</a> <span aria-hidden="true">/</span> <a href="../">Blog</a>
  </nav>
---

One of my favorite things about computer chess analysis is discovering that my brilliant comeback was actually just my opponent making a mistake.

![](chess-grid-commentary.webp){.chess-grid}

You can draw a similar graph for poker. The blue line below tracks changes in White's expected score in chess. The orange line tracks changes in Player A's expected share of the chips. I scaled each line so that one unit represents a typical swing in that game.

![](chess-poker.webp){.chess-alignment}

See where both lines shoot up? Black retreats a bishop and White gains the advantage. At the poker table, Player A makes a straight and wins the 1,576-chip pot.

I collected 270,000 historical chess games from [Lichess](https://huggingface.co/datasets/Lichess/standard-chess-games) and independently simulated 1,020,000 heads-up Texas Hold'em matches. To draw these curves, I estimated how well each player was doing at each step. I call that estimate *utility*. I used [Stockfish](https://stockfishchess.org/) for chess and an evaluator derived from [GTOpen](https://github.com/MatthewPDingle/GTOpen) for poker.

![](chess/training-mosaic.svg){.chess-mosaic}

I looked for stretches of play where the blue and orange lines rose and fell in much the same way. Then I paired the chess move and the poker action at the end of each stretch.

This gave me over 36 million possible correspondences between the state of the chessboard and the state of the poker table.

I used these pairs to train a 21-million-parameter cross-attention Transformer to translate decisions between chess and poker.

![](chess/transformer.svg){.chess-transformer}

That means I can play chess and my wife can play poker, and we can play against each other without either of us knowing the rules of the other person's game.

Now suppose we sit two copies of Stockfish down at a poker table. Both use the same trained Transformer, but one looks further ahead on the chessboard.

Does thinking harder about chess make Stockfish better at poker?

![](chess/stockfish-poker.svg){.chess-duel}

The deeper search won more often at poker, which makes me wonder how much of what makes Stockfish intelligent is specific to chess.

Try playing both sides. Move a white piece and watch what happens at the poker table. Then play the face-up hand and see how Black responds.

<div id="play" class="demo">
  <a class="start" href="chess/play/?v=3">Play both sides</a>
  <small>26.4 MB · Stockfish Lite and an 8-bit version of the transformer run in your browser.</small>
</div>
<script src="chess/embed.js?v=2" defer></script>

## Related reading

- [Who benchmarks the benchmark?](../2026-08/gym.html) — How do we know what an AI experiment actually measures?
- [Game of Sway](../2026-03/sway.html) — Another playable experiment involving games and intelligence.
- [Grammar models are back, baby!](../2026-02/grammar.html) — Exploring search, inference, and scoring across different problems.

<footer class="article-footer">
  <nav aria-label="More posts, profiles, and contact">
    <a href="../">All posts</a>
    <a href="https://github.com/binroot">GitHub</a>
    <a href="https://www.linkedin.com/in/shuklanx/">LinkedIn</a>
    <a href="mailto:nishant@shukla.io">Email</a>
    <a href="../rss.xml">RSS</a>
  </nav>
</footer>
