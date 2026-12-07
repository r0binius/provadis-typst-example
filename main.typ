// Beispiel: nutzt jeden Parameter und jede Hilfsfunktion der Vorlage.
#import "@local/provadis:0.1.0": *

#show: thesis.with(
  // --- Deckblatt ---------------------------------------------------------------
  title: [Entwurf und Evaluation einer REST-Schnittstelle für die Verwaltung von Testumgebungen],
  type: [Bachelorarbeit], // Masterarbeit / Wissenschaftlich angeleitete Berufspraxis / Wissenschaftlicher Kurzbericht
  course: none, // Fach, nur bei Praxisberichten, z. B. "Programmierung"
  degree: "Bachelor of Science (B.Sc.)",
  program: "Informatik (Telekom)",
  date: "15.01.2027",
  student: (
    name: "Max Mustermann",
    matrikel: "X123",
    group: "BIN-T25-F3",
    email: "max.mustermann@stud-provadis-hochschule.de",
    phone: "+49 123 456789",
  ),
  supervisors: (
    reviewer: "Prof. Dr. Erika Musterfrau",
    co-reviewer: "M.Sc. John Doe",
  ),
  lang: "de", // "en" für englische Überschriften und Beschriftungen

  // --- Vorspann ----------------------------------------------------------------
  confidential: "Beispiel GmbH", // Sperrvermerk, nur wenn zwingend nötig
  glossary: (
    "Backend": [Serverseitiger Teil einer Anwendung, der Daten verarbeitet und speichert.],
    "Endpunkt": [Adresse, unter der eine Schnittstelle eine Ressource bereitstellt.],
    "Übergabe": [Wechsel der Verantwortung für eine Testumgebung zwischen Teams.],
  ),
  abbreviations: (
    (key: "api", short: "API", long: "Application Programming Interface", plural: "APIs"),
    (key: "http", short: "HTTP", long: "Hypertext Transfer Protocol"),
    (key: "ki", short: "KI", long: "Künstliche Intelligenz"),
    (key: "rest", short: "REST", long: "Representational State Transfer"),
  ),
  symbols: ptable(
    columns: (2cm, 1fr),
    header: ([Symbol], [Bedeutung]),
    [$n$], [Anzahl der Anfragen],
    [$t$], [Antwortzeit in Millisekunden],
  ),

  // --- Nachspann ---------------------------------------------------------------
  bibliography: bibliography("references.bib"),
  citation-style: "ieee",
  ai-directory: (
    ([ChatGPT 1], [Erkläre den Unterschied zwischen PUT und PATCH.], [vgl. Abschnitt 2.1]),
    ([ChatGPT 2], [Formuliere eine Gliederung für Kapitel 3.], [Struktur von Kapitel 3]),
  ),
  ai-note: [Die Ausgangsprompts sind vollständig, die Antworten im Anhang wiedergegeben.],
  legal-sources: [
    / BDSG: Bundesdatenschutzgesetz vom 30. Juni 2017 (BGBl. I S. 2097).
    / DSGVO: Verordnung (EU) 2016/679 (Datenschutz-Grundverordnung).
  ],
  appendix: include "chapters/anhang.typ",
  declaration: (place: "Frankfurt (Main)", date: auto, signature: image("unterschrift.svg", width: 5cm)),
)

#include "chapters/01-einleitung.typ"
#include "chapters/02-grundlagen.typ"
#include "chapters/03-umsetzung.typ"
