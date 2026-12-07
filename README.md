# provadis – Beispielarbeit

Vollständiges Beispiel für die Typst-Vorlage [provadis-typst-template](https://github.com/r0binius/provadis-typst-template). Es nutzt jeden Parameter von `thesis` und jede Hilfsfunktion, damit man sieht, wie jeder Teil der Arbeit aussieht.

## Loslegen

Keine Installation des Pakets nötig, es liegt im Ordner `provadis/` bei.

1. Oben auf **Code → Download ZIP** klicken und das ZIP entpacken.
2. [Visual Studio Code](https://code.visualstudio.com) installieren und darin die Erweiterung **Tinymist Typst** hinzufügen (links auf das Symbol mit den vier Kästchen, „Tinymist“ suchen, „Install“).
3. In VS Code **Datei → Ordner öffnen…** und den entpackten Ordner wählen, dann `main.typ` öffnen.
4. Oben rechts auf das Vorschau-Symbol klicken. Die Vorschau aktualisiert sich beim Tippen. Das PDF gibt es über das Symbol „Export PDF“ oder `Strg/Cmd + Umschalt + P` → „Typst: Export PDF“.

Dann die Angaben in `main.typ` und die Kapitel in `chapters/` durch die eigene Arbeit ersetzen. Den Ordner `provadis/` nicht ändern.

Die Vorlage setzt Times New Roman, das unter Windows und macOS vorinstalliert ist. In der Weboberfläche typst.app fehlt die Schrift, dort sieht die Arbeit deshalb anders aus.

## Aufbau

```text
main.typ          # Angaben zur Arbeit und Verzeichnisse
chapters/         # Kapitel und Anhang
figures/          # Abbildungen
references.bib    # Literatur
unterschrift.svg  # Unterschrift für die Ehrenwörtliche Erklärung
provadis/         # die Vorlage (Kopie von provadis-typst-template)
```

Eine neue Version der Vorlage übernimmt man, indem man den Ordner `provadis/` durch die Dateien `lib.typ`, `typst.toml`, `src/` und `assets/` aus [provadis-typst-template](https://github.com/r0binius/provadis-typst-template) ersetzt. Dort sind auch alle Parameter von `thesis` erklärt.

## Was wo gezeigt wird

| Teil | Datei |
|---|---|
| Deckblatt (mit Telefon und Korreferent:in), Sperrvermerk, Glossar, Abkürzungen, Symbolverzeichnis, KI-Verzeichnis mit Hinweis, Rechtsquellen, Ehrenwörtliche Erklärung mit Unterschrift | `main.typ` |
| Abkürzungen (`@rest`, `glspl`, `gls(first: true)`), Zitate mit Seitenangabe, Blockzitat, Fußnote, Internetquelle, Listen, Querverweise auf Kapitel | `chapters/01-einleitung.typ` |
| Tabelle im Stil `booktabs` mit Gruppenlinie, KI-Kennzeichnung, Formel, Begriffsliste, Gliederungsebenen 3 und 4 | `chapters/02-grundlagen.typ` |
| Mehrseitige Tabelle mit Fortsetzungshinweis, `flow`-Diagramme (auch mit Code), Bild als Abbildung, Codeausschnitt, Link | `chapters/03-umsetzung.typ` |
| Anhang mit A/B-Nummerierung und Tabelle A.1 | `chapters/anhang.typ` |
