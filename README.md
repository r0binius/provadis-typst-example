# provadis – Beispielarbeit

Beispielarbeit für [provadis-typst-template](https://github.com/r0binius/provadis-typst-template), die jeden Parameter von `thesis` und jede Hilfsfunktion verwendet. Als Ausgangspunkt für eine eigene Arbeit gedacht. Das Paket ist als Submodule unter `provadis/` eingebunden, eine Installation ist nicht nötig.

```bash
git clone --recursive https://github.com/r0binius/provadis-typst-example.git
typst watch main.typ
```

Alternativ in VS Code mit der Erweiterung [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist). Gesetzt wird in Times New Roman, die auf typst.app nicht verfügbar ist.

Neuen Stand der Vorlage holen: `git submodule update --remote provadis`, danach `provadis` committen. Die Parameter sind im Template-Repository beschrieben.

## Inhalt

| Teil | Datei |
|---|---|
| Deckblatt (mit Telefon und Korreferent:in), Sperrvermerk, Glossar, Abkürzungen, Symbolverzeichnis, KI-Verzeichnis mit Hinweis, Rechtsquellen, Ehrenwörtliche Erklärung mit Unterschrift | `main.typ` |
| Abkürzungen (`@rest`, `glspl`, `gls(first: true)`), Zitate mit Seitenangabe, Blockzitat, Fußnote, Internetquelle, Listen, Querverweise auf Kapitel | `chapters/01-einleitung.typ` |
| Tabelle mit `style: "booktabs"` und Gruppenlinie, KI-Kennzeichnung, Formel, Begriffsliste, Gliederungsebenen 3 und 4 | `chapters/02-grundlagen.typ` |
| Mehrseitige Tabelle mit Fortsetzungshinweis, `flow`-Diagramme (auch mit Code), Bild als Abbildung, Codeausschnitt, Link | `chapters/03-umsetzung.typ` |
| Anhang mit A/B-Nummerierung und Tabelle A.1 | `chapters/anhang.typ` |
