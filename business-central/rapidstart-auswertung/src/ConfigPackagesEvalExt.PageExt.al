// -----------------------------------------------------------------------------
// Ergänzt die Standard-Seite "Config. Packages" um einen Aufruf der Auswertung,
// damit die Auswertung direkt aus der gewohnten Paketübersicht erreichbar ist.
// -----------------------------------------------------------------------------
pageextension 50100 "Config. Packages Eval. Ext." extends "Config. Packages"
{
    actions
    {
        addlast(Processing)
        {
            action(OpenEvaluation)
            {
                ApplicationArea = All;
                Caption = 'Auswertung öffnen';
                Image = Statistics;
                ToolTip = 'Öffnet die Auswertung der Konfigurationspakete mit Kennzahlen zu Tabellen, Datensätzen und Fehlern.';
                RunObject = page "Config. Pkg. Eval. List";
            }
        }
    }
}
