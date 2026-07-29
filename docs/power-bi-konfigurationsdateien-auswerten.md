# Konfigurationsdateien in Power BI (Microsoft BI) auswerten

Diese Anleitung zeigt, wie du Konfigurationsdateien (JSON, XML/`.config`, INI)
in **Power BI Desktop** einliest, in eine saubere Tabelle umwandelst und mehrere
Umgebungen (Dev/Test/Prod) gegenüberstellst.

Alle Beispieldateien und fertigen Power-Query-Skripte liegen in diesem Repository:

```
beispiele/konfigurationen/
├── dev/app.json
├── test/app.json
└── prod/
    ├── app.json
    ├── app.config   (XML)
    └── app.ini
power-query/
├── json-einlesen.pq       # JSON abflachen -> Schlüssel/Wert
├── xml-einlesen.pq        # <appSettings> aus .config auslesen
├── ini-einlesen.pq        # INI -> Sektion/Schlüssel/Wert
└── ordner-vergleich.pq    # Dev/Test/Prod nebeneinander vergleichen
```

## Grundprinzip

Power BI liest Daten über **Power Query** ein (Menü *Start → Daten abrufen*).
Für Konfigurationsdateien gibt es zwei Wege:

1. **Nativer Connector** – für JSON und XML gibt es fertige Connectoren.
2. **Als Text laden und selbst zerlegen** – für Formate ohne Connector
   (INI, `.env`, `.properties`). Man lädt die Datei als Textzeilen und trennt
   sie mit M-Funktionen in Schlüssel/Wert-Paare.

| Format | Connector | Skript |
|--------|-----------|--------|
| JSON (`.json`) | *Daten abrufen → JSON* | `power-query/json-einlesen.pq` |
| XML / `.config` | *Daten abrufen → XML* | `power-query/xml-einlesen.pq` |
| INI / `.properties` / `.env` | *Text* (selbst zerlegen) | `power-query/ini-einlesen.pq` |

## Skript in Power BI verwenden

1. Power BI Desktop öffnen.
2. *Start → Daten abrufen → Leere Abfrage*.
3. *Start → Erweiterter Editor* öffnen.
4. Den Inhalt der gewünschten `.pq`-Datei einfügen.
5. Den Pfad (`Pfad = "C:\..."`) auf deine tatsächliche Datei anpassen.
6. *Fertig* → die Tabelle erscheint im Power-Query-Editor.
7. *Schließen & übernehmen* → die Tabelle steht im Bericht zur Verfügung.

> Der M-Code der `.pq`-Dateien gehört komplett in den **Erweiterten Editor**
> einer Abfrage. Es sind keine ausführbaren Programme, sondern Power-Query-Skripte.

## JSON auswerten

`json-einlesen.pq` flacht auch verschachtelte Objekte automatisch ab. Aus

```json
{ "app": { "featureFlags": { "exportPdf": false } } }
```

wird die Zeile:

| Schlüssel | Wert |
|-----------|------|
| app.featureFlags.exportPdf | false |

So lässt sich jede Einstellung filtern, suchen und in einer Tabelle oder Matrix
anzeigen.

## XML / `.config` auswerten

`xml-einlesen.pq` liest die `<add key="..." value="..." />`-Einträge aus dem
`<appSettings>`-Block einer `.config`-Datei. Für andere XML-Strukturen passt du
die Navigation nach `Quelle{[Name = "appSettings"]}` an den passenden Knoten an.

## INI auswerten

`ini-einlesen.pq` liefert eine Tabelle mit **Sektion**, **Schlüssel** und
**Wert**. Kommentarzeilen (`#` oder `;`) und Leerzeilen werden ignoriert,
`[abschnitt]`-Zeilen werden als Sektion übernommen.

## Mehrere Umgebungen vergleichen

Der häufigste Anwendungsfall: Prüfen, worin sich Dev, Test und Prod
unterscheiden.

1. Skript `ordner-vergleich.pq` verwenden und `WurzelOrdner` auf
   `beispiele/konfigurationen` setzen.
2. Das Skript liest alle `app.json` ein, nimmt den **Ordnernamen als Umgebung**
   und pivotiert zu: **Schlüssel** als Zeilen, **Umgebung** als Spalten.
3. Zusätzlich gibt es die Spalte **Abweichung** (`true`, wenn sich mindestens
   eine Umgebung unterscheidet).

Visualisierung:

- Visual **Matrix** einfügen.
- *Zeilen* = `Schlüssel`, *Werte* = die Umgebungsspalten (`dev`, `test`, `prod`).
- Optional: Filter auf `Abweichung = true`, um nur die Unterschiede zu sehen.
- Über **bedingte Formatierung** lassen sich abweichende Werte farblich
  hervorheben.

## YAML-Hinweis

Für YAML gibt es keinen nativen Connector. Praktische Wege:
- YAML vorab (außerhalb Power BI) nach JSON konvertieren und dann
  `json-einlesen.pq` verwenden, **oder**
- die Datei als Text laden und mit M zerlegen (analog zu `ini-einlesen.pq`,
  aber unter Beachtung der YAML-Einrückung — deutlich aufwändiger).

## Aktualisieren

Ändert sich eine Konfigurationsdatei, genügt in Power BI *Start → Aktualisieren*.
Die Abfrage liest die Datei neu ein; das Skript muss nicht angepasst werden,
solange sich Pfad und Struktur nicht ändern.
