-- Events 9–18 from the chess/poker timeline. The nine-board grid starts one move later.
local positions = {
  {move = "7...d6", fen = "r1bq1rk1/ppp2ppp/2np1n2/2b2NB1/4P3/2N5/PPP2PPP/R2QKB1R w KQ - 0 8",
   action = "B raises to 400"},
  {move = "8.Nd5", fen = "r1bq1rk1/ppp2ppp/2np1n2/2bN1NB1/4P3/8/PPP2PPP/R2QKB1R b KQ - 1 8",
   action = "A calls 120", note = "White moves one knight, leaving the other at risk."},
  {move = "8...Bxf5", fen = "r2q1rk1/ppp2ppp/2np1n2/2bN1bB1/4P3/8/PPP2PPP/R2QKB1R w KQ - 0 9",
   action = "B raises to 40", note = "Black’s bishop takes the exposed knight."},
  {move = "9.exf5", fen = "r2q1rk1/ppp2ppp/2np1n2/2bN1PB1/8/8/PPP2PPP/R2QKB1R b KQ - 0 9",
   action = "A raises to 60", note = "White’s pawn takes back, exposing the king."},
  {move = "9...Bd4", fen = "r2q1rk1/ppp2ppp/2np1n2/3N1PB1/3b4/8/PPP2PPP/R2QKB1R w KQ - 1 10",
   action = "B calls 20", note = "Black misses a check that would stop castling."},
  {move = "10.c3", fen = "r2q1rk1/ppp2ppp/2np1n2/3N1PB1/3b4/2P5/PP3PPP/R2QKB1R b KQ - 0 10",
   action = "A all in for 728", note = "White attacks the bishop but allows the same check."},
  {move = "10...Be5", fen = "r2q1rk1/ppp2ppp/2np1n2/3NbPB1/8/2P5/PP3PPP/R2QKB1R w KQ - 1 11",
   action = "B calls 728", note = "Black retreats instead, giving White the edge."},
  {move = "11.Bd3", fen = "r2q1rk1/ppp2ppp/2np1n2/3NbPB1/8/2PB4/PP3PPP/R2QK2R b KQ - 2 11",
   action = "A calls 10", note = "White moves a bishop to make room to castle."},
  {move = "11...Re8", fen = "r2qr1k1/ppp2ppp/2np1n2/3NbPB1/8/2PB4/PP3PPP/R2QK2R w KQ - 3 12",
   action = "B checks preflop", note = "Black’s bishop shields White’s king from the rook."},
  {move = "12.O-O", fen = "r2qr1k1/ppp2ppp/2np1n2/3NbPB1/8/2PB4/PP3PPP/R2Q1RK1 b - - 4 12",
   action = "B checks on flop", note = "White castles behind a wall of pawns."},
}

-- Inline the charts and cards so their text stays selectable.
local function graphic(name)
  local file = assert(io.open("chess/" .. name .. ".svg"))
  local svg = file:read("*a")
  file:close()
  return svg
end

local function board(position)
  local filename = position.move:lower():gsub("%.+", "-")
  local label = "Analyze the position after " .. position.move .. " on Lichess"
  local url = "https://lichess.org/analysis/" .. position.fen:gsub(" ", "_") .. "?color=white"
  return string.format([[
<a class="chess-board" href="%s" title="%s">
  <img src="chess/%s.svg" width="360" height="360" alt="%s">
</a>]], url, label, filename, label)
end

local function grid()
  local labels = {}
  for i = 1, #positions - 1 do
    labels[i] = "<b>" .. i .. "</b>"
  end
  local html = {
    '<figure class="chess-figure chess-grid" aria-label="Nine positions and their evaluations">',
    graphic("evaluation"),
    '<div class="chess-axis">' .. table.concat(labels, " ") .. '</div>',
    '<div class="chess-positions">'
  }
  for i = 2, #positions do
    local position = positions[i]
    table.insert(html, string.format([[
<figure>
%s
<figcaption>%s %s</figcaption>
</figure>]], board(position), labels[i - 1], position.note))
  end
  table.insert(html, '</div></figure>')
  return table.concat(html, "\n")
end

local function alignment()
  local actions, boards = {}, {}
  for i, position in ipairs(positions) do
    actions[i] = "<span>" .. position.action .. "</span>"
    boards[i] = board(position)
  end
  return table.concat({
    '<figure class="chess-figure chess-alignment" aria-label="Chess and poker on one timeline" tabindex="0">',
    '<div class="chess-timeline">',
    '<div class="poker-strip"><div class="poker-hands">',
    '<div>Hand 12 <span>B wins 840 for two pair</span></div>',
    '<div>Hand 13 <span>A wins 1,576 for a straight</span></div>',
    '<div>Hand 14 <span>Flop</span></div>',
    '</div>',
    graphic("tables"),
    '<div class="poker-actions">', table.concat(actions, "\n"), '</div></div>',
    graphic("alignment"),
    '<div class="chess-row">', table.concat(boards, "\n"), '</div>',
    '</div></figure>'
  }, "\n")
end

local function mosaic()
  return [[<figure class="chess-figure chess-mosaic">
  <picture>
    <source media="(max-width: 540px)" srcset="chess/training-mosaic-mobile.svg" width="1800" height="3300">
    <img src="chess/training-mosaic.svg" width="3300" height="1800" loading="lazy" alt="108 chessboards and 408 poker hands, each representing 2,500 training games.">
  </picture>
</figure>]]
end

local function transformer()
  return table.concat({
    '<figure class="chess-figure chess-transformer">',
    graphic("transformer"),
    '</figure>'
  }, "\n")
end

-- Keep the original artwork available in Markdown previews without this filter.
function Para(block)
  local image = block.content[1]
  if #block.content ~= 1 or image.t ~= "Image" then return end
  if image.classes:includes("chess-grid") then return pandoc.RawBlock("html", grid()) end
  if image.classes:includes("chess-alignment") then return pandoc.RawBlock("html", alignment()) end
  if image.classes:includes("chess-mosaic") then return pandoc.RawBlock("html", mosaic()) end
  if image.classes:includes("chess-transformer") then return pandoc.RawBlock("html", transformer()) end
  if image.classes:includes("chess-duel") then
    return pandoc.RawBlock("html", [[<figure class="chess-figure chess-duel">
  <img src="chess/stockfish-poker.svg" width="1440" height="1530" loading="lazy" alt="Stockfish analyzes the same chess position at depths 1 and 10. Across 40,000 poker matches with the same transformer, depth 10 won 21,166 (52.9%) and depth 1 won 18,834 (47.1%).">
</figure>]])
  end
end
