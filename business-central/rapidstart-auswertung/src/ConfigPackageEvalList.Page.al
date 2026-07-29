// -----------------------------------------------------------------------------
// Übersicht aller RapidStart-Konfigurationspakete mit Auswertungskennzahlen.
// Über "Tabellen anzeigen" gelangt man in die Detailauswertung je Tabelle.
// -----------------------------------------------------------------------------
page 50100 "Config. Pkg. Eval. List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Config. Package";
    Caption = 'Konfigpaket-Auswertung';
    Editable = false;
    CardPageId = "Config. Package Card";

    layout
    {
        area(Content)
        {
            repeater(Packages)
            {
                field("Package Code"; Rec."Package Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Eindeutiger Code des Konfigurationspakets.';
                }
                field("Package Name"; Rec."Package Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Beschreibender Name des Konfigurationspakets.';
                }
                field(NoOfTables; NoOfTables)
                {
                    ApplicationArea = All;
                    Caption = 'Anzahl Tabellen';
                    ToolTip = 'Anzahl der im Paket enthaltenen Tabellen.';
                }
                field(NoOfRecords; NoOfRecords)
                {
                    ApplicationArea = All;
                    Caption = 'Anzahl Datensätze';
                    ToolTip = 'Summe der Paketdatensätze über alle Tabellen.';
                }
                field(NoOfErrors; NoOfErrors)
                {
                    ApplicationArea = All;
                    Caption = 'Anzahl Fehler';
                    StyleExpr = ErrorStyleTxt;
                    ToolTip = 'Summe der Verarbeitungsfehler über alle Tabellen.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ShowTables)
            {
                ApplicationArea = All;
                Caption = 'Tabellen anzeigen';
                Image = ItemLines;
                ToolTip = 'Zeigt die Auswertung je Tabelle des ausgewählten Pakets.';

                trigger OnAction()
                var
                    ConfigPackageTable: Record "Config. Package Table";
                    EvalTables: Page "Config. Pkg. Eval. Tables";
                begin
                    ConfigPackageTable.SetRange("Package Code", Rec."Package Code");
                    EvalTables.SetTableView(ConfigPackageTable);
                    EvalTables.Run();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        AnalysisMgt.GetPackageTotals(Rec."Package Code", NoOfTables, NoOfRecords, NoOfErrors);
        ErrorStyleTxt := AnalysisMgt.ErrorStyle(NoOfErrors);
    end;

    var
        AnalysisMgt: Codeunit "Config. Pkg. Analysis Mgt.";
        NoOfTables: Integer;
        NoOfRecords: Integer;
        NoOfErrors: Integer;
        ErrorStyleTxt: Text;
}
