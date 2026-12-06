#!/bin/sh
# Rebuild the public CV from the LaTeX source and copy it into the website.
#   ./update_cv.sh          rebuild and copy only
#   ./update_cv.sh --push   also commit and push, so the live site updates
set -e
CV_DIR="$HOME/Library/CloudStorage/Dropbox/cv"
SITE_DIR="$(cd "$(dirname "$0")" && pwd)"

cd "$CV_DIR"
latexmk -pdf -interaction=nonstopmode -halt-on-error academic-cv-public.tex >/dev/null
cp academic-cv-public.pdf "$SITE_DIR/Ysmailov_CV.pdf"
echo "Public CV rebuilt and copied to $SITE_DIR/Ysmailov_CV.pdf"

if [ "$1" = "--push" ]; then
  cd "$SITE_DIR"
  git add Ysmailov_CV.pdf
  git commit -m "Update CV" && git push
  echo "Pushed. The live site updates within a minute or two."
fi
