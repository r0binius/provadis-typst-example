# provadis – Beispielarbeit

Vollständiges Beispiel für die Typst-Vorlage [provadis-typst-template](https://github.com/r0binius/provadis-typst-template). Es nutzt jeden Parameter von `thesis` und jede Hilfsfunktion, damit man sieht, wie jeder Teil der Arbeit aussieht.

## Kompilieren

Zuerst die Vorlage als lokales Paket installieren (siehe README der Vorlage), dann:

```bash
typst compile main.typ   # oder: typst watch main.typ
```

## Was wo gezeigt wird

| Teil | Datei |
|---|---|
| Deckblatt (mit Telefon und Korreferent:in), Sperrvermerk, Glossar, Abkürzungen, Symbolverzeichnis, KI-Verzeichnis mit Hinweis, Rechtsquellen, Ehrenwörtliche Erklärung mit Unterschrift | `main.typ` |
| Abkürzungen (`@rest`, `glspl`, `gls(first: true)`), Zitate mit Seitenangabe, Blockzitat, Fußnote, Internetquelle, Listen, Querverweise auf Kapitel | `chapters/01-einleitung.typ` |
| Tabelle im Stil `booktabs` mit Gruppenlinie, KI-Kennzeichnung, Formel, Begriffsliste, Gliederungsebenen 3 und 4 | `chapters/02-grundlagen.typ` |
| Mehrseitige Tabelle mit Fortsetzungshinweis, `flow`-Diagramme (auch mit Code), Bild als Abbildung, Codeausschnitt, Link | `chapters/03-umsetzung.typ` |
| Anhang mit A/B-Nummerierung und Tabelle A.1 | `chapters/anhang.typ` |
