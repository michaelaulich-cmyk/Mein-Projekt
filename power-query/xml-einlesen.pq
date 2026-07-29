// -----------------------------------------------------------------------------
// XML-/.config-Konfigurationsdatei in Power BI auswerten
// -----------------------------------------------------------------------------
// Verwendung:
//   1. Power BI Desktop -> Start -> Daten abrufen -> Leere Abfrage
//   2. Start -> Erweiterter Editor -> diesen Code einfuegen
//   3. Pfad in File.Contents anpassen
//
// Liest die <appSettings>-Eintraege (key/value) aus einer .config-Datei aus.
// Fuer andere XML-Strukturen die Navigation nach "Quelle" anpassen.
// -----------------------------------------------------------------------------
let
    Pfad = "C:\pfad\zu\beispiele\konfigurationen\prod\app.config",

    Quelle = Xml.Tables(File.Contents(Pfad)),

    // Zum <appSettings>-Knoten navigieren und die <add>-Eintraege als Tabelle holen
    AppSettings = Quelle{[Name = "appSettings"]}[Table]{0}[add],

    // Attribute key und value als Spalten
    Umbenannt = Table.RenameColumns(
        Table.SelectColumns(AppSettings, {"Attribute:key", "Attribute:value"}),
        {{"Attribute:key", "Schluessel"}, {"Attribute:value", "Wert"}}
    ),
    Typisiert = Table.TransformColumnTypes(Umbenannt, {{"Schluessel", type text}, {"Wert", type text}})
in
    Typisiert
