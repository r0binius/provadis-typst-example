// Kapitel werden in main.typ per #include eingebunden. Jedes Kapitel importiert die Hilfsfunktionen, die es nutzt; der Pfad ist relativ zu dieser Datei.
#import "../provadis/lib.typ": glspl, gls

= Einleitung <kap:einleitung>

Testumgebungen werden in vielen Unternehmen noch per E-Mail angefragt. Diese Arbeit entwirft eine @rest\-Schnittstelle, über die Teams Umgebungen selbst buchen können. Beim ersten Vorkommen wird eine Abkürzung ausgeschrieben, danach steht nur das Kürzel: @rest. Mehrzahl: #glspl("api"). Langform erzwingen: #gls("api", first: true).

== Motivation

Wörtliche Zitate stehen in Anführungszeichen und tragen eine Seitenangabe: „REST ist ein Architekturstil für verteilte Hypermedia-Systeme“ @fielding_architectural_2000[S. 76]. Längere Zitate werden eingerückt:

#quote(attribution: [@fielding_architectural_2000[S. 79]])[
  The central feature that distinguishes the REST architectural style from other network-based styles is its emphasis on a uniform interface between components.
]

Fußnoten werden in 10 pt gesetzt.#footnote[Vgl. Fielding (2000), S. 76 f.] Internetquellen tragen ein Abrufdatum @rfc9110.

== Aufbau der Arbeit

+ @kap:grundlagen erklärt die Grundlagen.
+ @kap:umsetzung beschreibt die Umsetzung.
- Aufzählungen ohne Nummer sind ebenfalls möglich.
