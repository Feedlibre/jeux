#!/bin/zsh
# Republie le jeu « Travail, mérite et solidarité » sur https://feedlibre.github.io/jeux/travail-merite-solidarite/
# Usage : zsh publie.sh "Message"
set -e
cd "${0:A:h}"
(cd ../jeu-travail-merite-solidarite && python3 build.py)
cp ../jeu-travail-merite-solidarite/dist/Travail-merite-solidarite-jeu.html travail-merite-solidarite/index.html
git add -A
git commit -m "${1:-Jeu mis à jour}" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || true
git push
