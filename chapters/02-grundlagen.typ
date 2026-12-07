#import "@local/provadis:0.1.0": ptable


= Grundlagen <kap:grundlagen>

== HTTP-Methoden

@http definiert Methoden mit fester Semantik @rfc9110[S. 21]. Paraphrasen einer @ki werden wie Paraphrasen aus Literatur gekennzeichnet.#footnote[Vgl. ChatGPT 1.] *Wörtliche KI-Übernahmen stehen in Asterisken.*#footnote[ChatGPT 1.]

#figure(
  ptable(
    style: "booktabs",
    columns: (auto, auto, 1fr),
    header: ([Methode], [Idempotent], [Zweck]),
    [GET], [ja], [Ressource lesen],
    [PUT], [ja], [Ressource ersetzen],
    table.hline(stroke: 0.4pt),
    [POST], [nein], [Ressource anlegen],
    [PATCH], [nein], [Ressource teilweise ändern],
  ),
  caption: [HTTP-Methoden (eigene Darstellung nach @rfc9110[S. 21 ff.]).],
) <tab:methoden>

== Formeln

Die mittlere Antwortzeit über $n$ Anfragen:

$ macron(t) = 1/n sum_(i=1)^n t_i $

=== Begriffe

/ Ressource: Alles, was über eine URI adressiert werden kann.
/ Repräsentation: Zustand einer Ressource in einem Datenformat, z. B. JSON.

==== Vierte Gliederungsebene

Ebene 4 wird kursiv gesetzt und erscheint nicht im Inhaltsverzeichnis.
