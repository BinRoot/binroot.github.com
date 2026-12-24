.PHONY: all
all: chess.html rsi.html

chess.html: chess.md Makefile chess/metadata.lua chess/training-mosaic.png chess/figures.lua chess/figures.css chess/embed.js $(wildcard chess/*.svg)
	pandoc chess.md -o chess.html --standalone -M document-css=true \
		--css=chess/figures.css?v=$(shell cksum chess/figures.css | cut -d' ' -f1) --lua-filter=chess/figures.lua --lua-filter=chess/metadata.lua

rsi.html: rsi.md rsi.css rsi.lua rsi.template.html Makefile
	pandoc rsi.md -o rsi.html --standalone --wrap=none --lua-filter=rsi.lua --template=rsi.template.html --css=rsi.css?v=$(shell cksum rsi.css | cut -d' ' -f1) --mathjax=https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml-full.js
