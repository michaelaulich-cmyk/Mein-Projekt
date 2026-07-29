// -----------------------------------------------------------------------------
// Detailauswertung je Tabelle eines Konfigurationspakets:
// Datensätze, Feldabdeckung und Fehler pro enthaltener Tabelle.
// -----------------------------------------------------------------------------
page 50101 "Config. Pkg. Eval. Tables"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Config. Package Table";
    Caption = 'Konfigpaket – Tabellen';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Tables)
            {
                field("Table ID"; Rec."Table ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Objekt-ID der Tabelle im Paket.';
                }
                field("Table Caption"; Rec."Table Caption")
                {
                    ApplicationArea = All;
                    ToolTip = 'Bezeichnung der Tabelle.';
                }
                field("No. of Package Records"; Rec."No. of Package Records")
                {
                    ApplicationArea = All;
                    Caption = 'Datensätze';
                    ToolTip = 'Anzahl der Paketdatensätze dieser Tabelle.';
                }
                field("No. of Fields Included"; Rec."No. of Fields Included")
                {
                    ApplicationArea = All;
                    Caption = 'Felder einbezogen';
                    ToolTip = 'Anzahl der ins Paket einbezogenen Felder.';
                }
                field("No. of Fields Available"; Rec."No. of Fields Available")
                {
                    ApplicationArea = All;
                    Caption = 'Felder verfügbar';
                    ToolTip = 'Anzahl der insgesamt verfügbaren Felder der Tabelle.';
                }
                field(Coverage; CoveragePct)
                {
                    ApplicationArea = All;
                    Caption = 'Feldabdeckung %';
                    ToolTip = 'Anteil der einbezogenen an den verfügbaren Feldern.';
                }
                field("No. of Package Errors"; Rec."No. of Package Errors")
                {
                    ApplicationArea = All;
                    Caption = 'Fehler';
                    StyleExpr = ErrorStyleTxt;
                    ToolTip = 'Anzahl der Verarbeitungsfehler dieser Tabelle.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CoveragePct := AnalysisMgt.GetFieldCoverage(Rec);
        Rec.CalcFields("No. of Package Errors");
        ErrorStyleTxt := AnalysisMgt.ErrorStyle(Rec."No. of Package Errors");
    end;

    var
        AnalysisMgt: Codeunit "Config. Pkg. Analysis Mgt.";
        CoveragePct: Decimal;
        ErrorStyleTxt: Text;
}
