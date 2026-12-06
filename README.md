# Leonard Creutzburg – Website

Statische Website für **GitHub Pages**, übertragen von der bisherigen Wix-Seite (sarahevison.wixsite.com/creutzburg-1). Inhalte, Farben und Aufbau sind übernommen. Die Wix-Schriften (DIN Neuzeit Grotesk, DIN Next) sind nicht frei verfügbar. Darum werden die sehr ähnlichen Google Fonts *Barlow Condensed* und *Barlow* verwendet.

## Aufbau

```
index.html            Home mit «Über mich» und «Kontakt»
publikationen.html    Publikationen
veranstaltungen.html  Veranstaltungen
css/style.css         Gestaltung (Farben oben unter :root)
js/main.js            Bild-Ersatz
bilder/               Bilder (mit bilder-holen.command füllen)
```

## 1. Bilder holen (einmalig, solange Wix noch läuft)

Rechtsklick auf `bilder-holen.command` → **Öffnen**. Das Skript lädt das Porträt und das Buchcover in den Ordner `bilder/`.
Alternativ im Terminal: `bash bilder-holen.command`

Solange ein Bild im Ordner fehlt, lädt die Seite es automatisch noch von Wix.

## 2. Auf GitHub veröffentlichen

1. Auf github.com ein neues Repository anlegen, z. B. `leonard-creutzburg` (öffentlich).
2. **Add file → Upload files**, den *Inhalt* dieses Ordners hineinziehen (inkl. `bilder/`), **Commit changes**.
3. **Settings → Pages**: Source «Deploy from a branch», Branch `main`, Ordner `/ (root)`, **Save**.
4. Nach 1–2 Minuten ist die Seite unter `https://BENUTZERNAME.github.io/leonard-creutzburg/` erreichbar.

Soll die Seite direkt unter `https://BENUTZERNAME.github.io/` laufen, das Repository genau so nennen: `BENUTZERNAME.github.io`.

## 3. Eigene Domain (optional)

1. **Settings → Pages → Custom domain**: Domain eintragen und speichern.
2. Beim Domain-Anbieter:
   - vier A-Einträge für `@`: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   - ein CNAME-Eintrag: `www` → `BENUTZERNAME.github.io`
3. Wenn alles läuft: «Enforce HTTPS» anhaken.

## Inhalte ändern

- **Neue Veranstaltung:** in `veranstaltungen.html` einen `<li class="termin">`-Block kopieren und oben einfügen.
- **Neue Publikation:** in `publikationen.html` eine `<li>`-Zeile in der passenden Liste kopieren und anpassen.
- Texte lassen sich auch direkt im Browser auf GitHub bearbeiten (Stift-Symbol).
