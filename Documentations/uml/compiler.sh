#!/bin/bash
# Compile chaque diagramme (PDF) et en tire une image PNG
for f in "$@"; do
  b="${f%.tex}"
  pdflatex -interaction=nonstopmode -halt-on-error "$f" > /dev/null 2>&1 || { echo "ECHEC $f"; grep -A3 "^!" "$b.log" | head -8; continue; }
  pdftoppm -png -r 130 -singlefile "$b.pdf" "$b" 2>/dev/null && echo "OK $b"
done
