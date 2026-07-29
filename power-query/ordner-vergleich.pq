// -----------------------------------------------------------------------------
// Mehrere Umgebungen vergleichen (dev / test / prod) aus einem Ordner
// -----------------------------------------------------------------------------
// Verwendung:
//   1. Power BI Desktop -> Start -> Daten abrufen -> Leere Abfrage
//   2. Start -> Erweiterter Editor -> diesen Code einfuegen
//   3. WurzelOrdner auf .../beispiele/konfigurationen setzen
//
// Liest alle app.json unterhalb des Ordners ein und baut eine Tabelle
// Schluessel x Umgebung. In einer Matrix-Visualisierung ergibt das eine
// uebersichtliche Gegenueberstellung; Abweichungen lassen sich per bedingter
// Formatierung hervorheben.
// -----------------------------------------------------------------------------
let
    WurzelOrdner = "C:\pfad\zu\beispiele\konfigurationen",

    Dateien = Folder.Files(WurzelOrdner),
    NurJson = Table.SelectRows(Dateien, each [Extension] = ".json"),

    // Rekursives Abflachen wie in json-einlesen.pq
    Abflachen = (wert as any, praefix as text) as list =>
        if wert is record then
            List.Combine(List.Transform(Record.FieldNames(wert),
                (feld) => @Abflachen(Record.Field(wert, feld), if praefix = "" then feld else praefix & "." & feld)))
        else if wert is list then
            List.Combine(List.Transform(List.Positions(wert),
                (i) => @Abflachen(wert{i}, praefix & "[" & Text.From(i) & "]")))
        else
            { [Schluessel = praefix, Wert = wert] },

    // Umgebung = Name des uebergeordneten Ordners (dev/test/prod)
    MitUmgebung = Table.AddColumn(NurJson, "Umgebung",
        each Text.AfterDelimiter(Text.TrimEnd([Folder Path], "\"), "\", {0, RelativePosition.FromEnd}), type text),

    MitPaaren = Table.AddColumn(MitUmgebung, "Paare",
        each Table.FromRecords(Abflachen(Json.Document([Content]), ""))),

    Ausgewaehlt = Table.SelectColumns(MitPaaren, {"Umgebung", "Paare"}),
    Erweitert = Table.ExpandTableColumn(Ausgewaehlt, "Paare", {"Schluessel", "Wert"}),
    AlsText = Table.TransformColumns(Erweitert, {{"Wert", each Text.From(_), type text}}),

    // Schluessel als Zeilen, Umgebungen als Spalten
    Pivotiert = Table.Pivot(AlsText, List.Distinct(AlsText[Umgebung]), "Umgebung", "Wert"),

    // Kennzeichnet Zeilen, in denen sich Umgebungen unterscheiden
    Umgebungsspalten = List.RemoveItems(Table.ColumnNames(Pivotiert), {"Schluessel"}),
    MitAbweichung = Table.AddColumn(Pivotiert, "Abweichung",
        each List.Count(List.Distinct(List.RemoveNulls(Record.ToList(Record.SelectFields(_, Umgebungsspalten))))) > 1,
        type logical)
in
    MitAbweichung
