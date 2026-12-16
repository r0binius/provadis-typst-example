// Beispielvortrag zur Arbeit. Bauen:
//   typst compile vortrag.typ                                  Folien
//   typst compile --input notes=true vortrag.typ notizen.pdf   Folien mit Notizen auf zweitem Bildschirm
#import "provadis/slides.typ": *
// Optional: Diagramme (fletcher) und Pseudocode (lovelace), nur für „Ablauf einer Buchung“ und „Buchungsalgorithmus“
#import "@preview/fletcher:0.6.0" as fletcher: diagram, node, edge
#import "@preview/lovelace:0.3.1": pseudocode-list

#show: provadis-slides.with(
  title: [Entwurf und Evaluation einer REST-Schnittstelle für die Verwaltung von Testumgebungen],
  speaker: [Max Mustermann],
  footer: [Bachelorarbeit · Prof. Dr. Erika Musterfrau],
  date: "15.01.2027",
  lang: "de",
)
// = Kapiteltrenner, == neue Folie mit Titel, === fette Zwischenüberschrift; #pause blendet den Rest schrittweise ein

#title-slide()

#agenda-slide(items: (
  (text: [Motivation], icon: "motivation"),
  (text: [Grundlagen], icon: "requirements"),
  (text: [Umsetzung], icon: "implementation"),
  (text: [Evaluation], icon: "evaluation"),
  (text: [Fazit], icon: "conclusion"),
))

= Motivation

== Problem und Ziel

// Notizen vor dem ersten #pause gelten für alle Schritte der Folie
#speaker-note[Kurz auf die heutige E-Mail-Praxis eingehen.]

=== Problem:
- Testumgebungen werden per E-Mail angefragt
- Es gibt keine Übersicht über freie und gebuchte Umgebungen

#pause

=== Ziel:
- Einheitliche REST-Schnittstelle zum Abrufen und Buchen
  - „REST ist ein Architekturstil für verteilte Hypermedia-Systeme“ @fielding_architectural_2000[S. 76]

= Grundlagen

// bg: false blendet das Hintergrundbild aus (für Tabellen und Diagramme)
#slide(title: [HTTP-Methoden], bg: false)[
  #figure(
    table(
      columns: (auto, auto, 1fr),
      table.header([Methode], [Idempotent], [Zweck]),
      [GET], [ja], [Ressource lesen],
      [PUT], [ja], [Ressource ersetzen],
      [POST], [nein], [Ressource anlegen],
      [PATCH], [nein], [Ressource teilweise ändern],
    ),
    caption: [HTTP-Methoden nach @rfc9110[S. 21 ff.]],
  )
]

== Mittlere Antwortzeit

$ macron(t) = 1/n sum_(i=1)^n t_i $

/ $n$: Anzahl der Anfragen
/ $t_i$: Antwortzeit der Anfrage $i$ in ms

= Umsetzung

#columns-slide(title: [Anforderungen], heads: ([Funktional], [Nicht-funktional]))[
  - Umgebungen abrufen
  - Umgebungen buchen
  - Buchungen freigeben
][
  - Wartbarkeit
  - Erweiterbarkeit
  - Konsistenz
]

#slide(title: [Architektur])[
  #flow[Web-Frontend][REST-Backend][PostgreSQL]

  Das Web-Frontend spricht ausschließlich über die REST-Schnittstelle mit dem Backend, das die Buchungen in PostgreSQL speichert.
]

#slide(title: [Ablauf einer Buchung], bg: false)[
  #align(center, diagram(
    node-stroke: 1pt + palette.blue,
    node-inset: 10pt,
    spacing: (12em, 4em),
    node((0, 0), [Client]),
    edge("-|>", [`POST /bookings`]),
    node((1, 0), [Backend]),
    edge("-|>", [`INSERT`]),
    node((2, 0), [PostgreSQL]),
    edge((1, 0), (0, 0), "-|>", [`201 Created`], bend: 40deg),
  ))
]

#code-slide(title: [Implementierung], label: "Python")[
  #raw(read("code/booking.py"), block: true, lang: "python")
][
  === Endpunkt:
  - `POST /bookings` legt eine Buchung an
  - Antwort `201 Created`
]

#slide(title: [Buchungsalgorithmus], bg: false)[
  #figure(
    kind: "algorithm",
    supplement: [Algorithmus],
    pseudocode-list[
      + *Eingabe:* Umgebung $u$, Zeitraum $z$
      + *wenn* $u$ in $z$ frei *dann*
        + Buchung anlegen
      + *sonst*
        + Konflikt melden
      + *ende*
    ],
    caption: [Buchung einer Testumgebung],
  )
]

= Evaluation

#media-slide(
  title: [Antwortzeiten],
  media: image("figures/antwortzeiten.svg"),
  caption: [Antwortzeiten je Endpunkt (eigene Messung)],
)[
  === Ergebnis:
  - `PATCH` antwortet am schnellsten
  - `GET` liegt im Mittelfeld
  #pause
  - `POST` ist am langsamsten: das Anlegen in der Datenbank dominiert
]

= Fazit

== Fazit und Ausblick

=== Zusammenfassung:
- Buchungen laufen über eine einheitliche REST-Schnittstelle
- Antwortzeiten liegen im Zielbereich

=== Nächste Schritte:
- Authentifizierung über Single Sign-On
- Benachrichtigung bei Buchungskonflikten

#sources-slide(bibliography("references.bib"))

#contact-slide(name: "Max Mustermann", mail: "max.mustermann@stud-provadis-hochschule.de")
