// -----------------------------------------------------------------------------
// INI-/Key-Value-Konfigurationsdatei in Power BI auswerten
// -----------------------------------------------------------------------------
// Verwendung:
//   1. Power BI Desktop -> Start -> Daten abrufen -> Leere Abfrage
//   2. Start -> Erweiterter Editor -> diesen Code einfuegen
//   3. Pfad in File.Contents anpassen
//
// Ergebnis: Tabelle mit den Spalten "Sektion", "Schluessel" und "Wert".
// - Zeilen mit # oder ; am Anfang gelten als Kommentar und werden ignoriert.
// - Zeilen in eckigen Klammern [..] gelten als Sektion.
// -----------------------------------------------------------------------------
let
    Pfad = "C:\pfad\zu\beispiele\konfigurationen\prod\app.ini",

    Zeilen = Lines.FromBinary(File.Contents(Pfad), null, null, 65001),
    AlsTabelle = Table.FromColumns({Zeilen}, {"Zeile"}),
    Getrimmt = Table.TransformColumns(AlsTabelle, {{"Zeile", Text.Trim, type text}}),

    // Leere Zeilen und Kommentare entfernen
    OhneLeer = Table.SelectRows(
        Getrimmt,
        each [Zeile] <> "" and not Text.StartsWith([Zeile], "#") and not Text.StartsWith([Zeile], ";")
    ),

    // Aktuelle Sektion je Zeile ermitteln (fuellt sich aus [..]-Zeilen)
    MitSektionsMarker = Table.AddColumn(
        OhneLeer, "SektionMarker",
        each if Text.StartsWith([Zeile], "[") then Text.BetweenDelimiters([Zeile], "[", "]") else null,
        type text
    ),
    MitIndex = Table.AddIndexColumn(MitSektionsMarker, "Idx", 0, 1, Int64.Type),
    MitSektion = Table.AddColumn(
        MitIndex, "Sektion",
        each List.Last(
            List.RemoveNulls(
                Table.SelectRows(MitIndex, (z) => z[Idx] <= [Idx])[SektionMarker]
            ),
            ""
        ),
        type text
    ),

    // Nur echte Key=Value-Zeilen behalten
    NurPaare = Table.SelectRows(MitSektion, each not Text.StartsWith([Zeile], "[") and Text.Contains([Zeile], "=")),

    Geteilt = Table.SplitColumn(
        NurPaare, "Zeile",
        Splitter.SplitTextByEachDelimiter({"="}, QuoteStyle.None, false),
        {"Schluessel", "Wert"}
    ),
    Ergebnis = Table.SelectColumns(
        Table.TransformColumns(Geteilt, {{"Schluessel", Text.Trim, type text}, {"Wert", Text.Trim, type text}}),
        {"Sektion", "Schluessel", "Wert"}
    )
in
    Ergebnis
