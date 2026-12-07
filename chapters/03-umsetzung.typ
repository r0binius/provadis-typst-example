#import "@local/provadis:0.1.0": ptable, flow

= Umsetzung <kap:umsetzung>

== Anforderungen

Lange Tabellen brechen um; die Kopfzeile wird wiederholt und unten steht ein Fortsetzungshinweis (@tab:anforderungen).

#figure(
  ptable(
    columns: (1.2cm, 4cm, 1fr),
    header: ([ID], [Anforderung], [Beschreibung]),
    ..range(1, 31).map(i => ([F#i], [Anforderung #i], [Das System erfüllt Anforderung #i nachvollziehbar und prüfbar.])).flatten(),
  ),
  caption: [Funktionale Anforderungen (eigene Darstellung).],
) <tab:anforderungen>

== Architektur

#figure(
  flow[Web-Frontend][REST-Backend][PostgreSQL],
  caption: [Architektur des Systems (eigene Darstellung).],
) <fig:architektur>

Enthält ein Kasten Code, muss `kind: image` gesetzt werden, sonst zählt die Abbildung als Codeausschnitt (@fig:ablauf).

#figure(
  flow[Client][`POST /bookings`][`201 Created`],
  kind: image,
  caption: [Ablauf einer Buchung (eigene Darstellung).],
) <fig:ablauf>

#figure(
  image("../figures/antwortzeiten.svg", width: 70%),
  caption: [Antwortzeiten je Endpunkt (eigene Messung).],
) <fig:antwortzeiten>

== Implementierung

#figure(
  ```python
  @app.post("/bookings", status_code=201)
  def create_booking(booking: Booking) -> Booking:
      db.add(booking)
      return booking
  ```,
  caption: [Endpunkt zum Anlegen einer Buchung (eigene Darstellung).],
) <lst:booking>

Siehe @tab:methoden, @fig:architektur, @lst:booking, @anh:prompts und #link("https://www.provadis-hochschule.de")[die Website der Hochschule].
