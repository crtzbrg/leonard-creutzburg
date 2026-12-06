#!/bin/bash
# Lädt die Bilder der bisherigen Wix-Seite in den Ordner "bilder".
# Einmal ausführen, solange die Wix-Seite noch online ist.
# Mac: Rechtsklick auf diese Datei → «Öffnen» (beim ersten Mal nötig).

cd "$(dirname "$0")" || exit 1
mkdir -p bilder
W="https://static.wixstatic.com/media"

hole () {
  if curl -fsSL "$W/$2" -o "bilder/$1"; then echo "  ok    $1"; else echo "  FEHLT $1"; fi
}

echo "Lade Bilder …"
hole portrait.jpg                 f946e9_a0cec1251127472a9558f7318c4d0209~mv2.jpg
hole buch-wege-zur-suffizienz.webp 649fd2_4b371131f5184dbd9e3d917269ecffb6~mv2.webp
echo "Fertig. Die Bilder liegen im Ordner «bilder»."
