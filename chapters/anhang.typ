// Wird in main.typ über den Parameter appendix eingebunden, nicht per #include.
#import "../provadis/lib.typ": ptable

= KI-Prompts und Antworten <anh:prompts>

Anhangskapitel werden mit A, B, … nummeriert, Tabellen und Abbildungen darin mit A.1 usw.

#figure(
  ptable(
    columns: (3cm, 1fr),
    header: ([System], [Antwort (gekürzt)]),
    [ChatGPT 1], [PUT ersetzt eine Ressource vollständig, PATCH ändert sie teilweise.],
  ),
  caption: [Antworten der KI (eigene Darstellung).],
)

= Interviewleitfaden

+ Wie fragen Sie Testumgebungen heute an?
+ Wie lange dauert es bis zur Bereitstellung?
