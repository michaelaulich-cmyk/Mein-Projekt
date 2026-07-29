// -----------------------------------------------------------------------------
// JSON-Konfigurationsdatei in Power BI auswerten
// -----------------------------------------------------------------------------
// Verwendung:
//   1. Power BI Desktop -> Start -> Daten abrufen -> Leere Abfrage
//   2. Start -> Erweiterter Editor -> diesen Code einfuegen
//   3. Pfad in File.Contents anpassen
//
// Ergebnis: eine flache Tabelle mit den Spalten "Schluessel" und "Wert",
// bei der auch verschachtelte Objekte als Punkt-Pfade abgebildet werden
// (z. B. app.featureFlags.exportPdf).
// -----------------------------------------------------------------------------
let
    Pfad = "C:\pfad\zu\beispiele\konfigurationen\dev\app.json",

    Quelle = Json.Document(File.Contents(Pfad)),

    // Rekursive Funktion: flacht verschachtelte Records/Listen zu Schluessel/Wert-Paaren ab
    Abflachen = (wert as any, praefix as text) as list =>
        let
            paare =
                if wert is record then
                    List.Combine(
                        List.Transform(
                            Record.FieldNames(wert),
                            (feld) => @Abflachen(
                                Record.Field(wert, feld),
                                if praefix = "" then feld else praefix & "." & feld
                            )
                        )
                    )
                else if wert is list then
                    List.Combine(
                        List.Transform(
                            List.Positions(wert),
                            (i) => @Abflachen(
                                wert{i},
                                praefix & "[" & Text.From(i) & "]"
                            )
                        )
                    )
                else
                    { [Schluessel = praefix, Wert = wert] }
        in
            paare,

    Paare = Abflachen(Quelle, ""),
    AlsTabelle = Table.FromRecords(Paare),
    MitText = Table.TransformColumns(AlsTabelle, {{"Wert", each Text.From(_), type text}})
in
    MitText
