# RapidStart-Konfigurationspakete in Business Central (AL) auswerten

Diese Anleitung beschreibt die AL-Extension unter
`business-central/rapidstart-auswertung/`, mit der sich **RapidStart-
Konfigurationspakete** direkt in Microsoft Dynamics 365 Business Central
auswerten lassen – ohne Export, direkt auf den Standard-Tabellen.

## Was sind RapidStart-Konfigurationspakete?

RapidStart (Konfigurationspakete) ist das Bordmittel von Business Central, um
Einrichtungs- und Stammdaten zu erfassen, zu transportieren und einzuspielen.
Ein Paket wird in diesen Standardtabellen gespeichert:

| Tabelle | Inhalt |
|---------|--------|
| `Config. Package` (8623) | Kopfdaten je Paket (Code, Name) |
| `Config. Package Table` (8613) | enthaltene Tabellen + Kennzahlen (FlowFields) |
| `Config. Package Field` (8614) | je Tabelle: welche Felder einbezogen/validiert werden |
| `Config. Package Record` (8617) | ein Eintrag pro Datensatz |
| `Config. Package Data` (8615) | die eigentlichen Feldwerte |
| `Config. Package Error` (8628) | Verarbeitungsfehler |

Die Extension liest **nur** aus diesen Tabellen – sie verändert keine Paketdaten.

## Objekte der Extension

| Objekt | Typ | ID | Zweck |
|--------|-----|----|-------|
| `Config. Pkg. Analysis Mgt.` | Codeunit | 50100 | Wiederverwendbare Auswertungslogik (Summen, Feldabdeckung, Fehler) |
| `Config. Pkg. Eval. List` | Page (List) | 50100 | Übersicht aller Pakete mit Kennzahlen |
| `Config. Pkg. Eval. Tables` | Page (List) | 50101 | Detailauswertung je Tabelle eines Pakets |
| `Config. Pkg. Record Stats` | Query | 50100 | Aggregierte Datensatz-Statistik (auch als API) |
| `Config. Packages Eval. Ext.` | PageExtension | 50100 | Aufruf der Auswertung aus der Standard-Paketliste |

### Kennzahlen

- **Anzahl Tabellen / Datensätze / Fehler** je Paket (Codeunit summiert die
  FlowFields `No. of Package Records` und `No. of Package Errors`).
- **Feldabdeckung %** je Tabelle: `No. of Fields Included / No. of Fields Available`.
- Fehleranzahlen werden farblich hervorgehoben (rot bei > 0).

## Bedienung in Business Central

1. Extension installieren (siehe unten).
2. Über die **Suche** (Alt+Q) „Konfigpaket-Auswertung" öffnen –
   **oder** in der Standardliste *Konfigurationspakete* die Aktion
   **Auswertung öffnen** wählen.
3. In der Übersicht ein Paket markieren und **Tabellen anzeigen**, um die
   Auswertung je Tabelle (Datensätze, Feldabdeckung, Fehler) zu sehen.

## Entwicklung / Installation

Voraussetzungen: **Visual Studio Code** mit der Erweiterung **AL Language** und
Zugang zu einer Business-Central-Umgebung (Cloud-Sandbox oder OnPrem).

1. Ordner `business-central/rapidstart-auswertung` in VS Code öffnen.
2. `launch.json` anlegen (VS Code: *AL: Go!* oder Palette →
   *AL: Download Symbols*) und auf deine Umgebung zeigen lassen.
3. Symbole laden: **AL: Download Symbols**.
4. Mit **F5** veröffentlichen und ausführen.

### Objekt-IDs anpassen

Die Objekte nutzen den ID-Bereich **50100–50149** (`idRanges` in `app.json`).
Falls dieser Bereich in deiner Lizenz/Umgebung belegt oder nicht zugelassen ist,
`idRanges` sowie die IDs der Objekte auf einen freien, für dich lizenzierten
Bereich ändern (z. B. deinen AppSource-/PTE-Bereich).

### Plattformversion

`app.json` ist auf `application`/`platform` **24.0.0.0** und `runtime` **13.0**
(BC 2024 Release Wave 1) gesetzt. Für andere Versionen die Werte anpassen; die
verwendeten Standardtabellen und FlowFields sind seit vielen Versionen stabil.

## Auswertung außerhalb von BC (optional)

Das Query-Objekt `Config. Pkg. Record Stats` ist als **API** veröffentlicht
(`meinprojekt/rapidstart/v1.0`, EntitySet `configPackageRecordStats`). Damit
lässt sich die aggregierte Statistik z. B. in **Power BI** über den
*Web/OData*-Connector abrufen – so verbindet sich diese Auswertung bei Bedarf
mit dem bereits vorhandenen Power-BI-Material unter `power-query/` und `docs/`.

## Hinweis zur Kompilierung

Der AL-Code in diesem Repository ist nicht vorkompiliert (kein BC-Compiler in
der CI-Umgebung). Er folgt den Standard-Metadaten von Business Central; die
Objekt-IDs sind ggf. an deine Lizenz anzupassen. Kompiliert und getestet wird
gegen deine konkrete BC-Umgebung in VS Code.
