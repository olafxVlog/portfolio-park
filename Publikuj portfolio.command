#!/bin/zsh
set -e
cd "$(dirname "$0")"
trap 'echo "Naciśnij Enter, aby zamknąć okno."; read odpowiedz' EXIT
echo "Pobieram aktualny wygląd z WordPressa…"
python3 export_for_github.py
git add docs
if ! git diff --cached --quiet; then
  git commit -m "Aktualizacja portfolio"
fi
echo "Wysyłam portfolio na GitHub…"
git push origin main
echo "Gotowe. GitHub Pages opublikuje zmiany za chwilę."
