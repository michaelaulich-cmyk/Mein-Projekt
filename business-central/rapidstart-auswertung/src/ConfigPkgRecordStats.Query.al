// -----------------------------------------------------------------------------
// Aggregierte Datensatz-Statistik je Paket und Tabelle.
// Nutzbar als Datenquelle (z. B. per OData/API auch für Power BI) oder für
// eigene Auswertungen. Gruppiert automatisch nach Paketcode und Tabellen-ID.
// -----------------------------------------------------------------------------
query 50100 "Config. Pkg. Record Stats"
{
    QueryType = Normal;
    Caption = 'Konfigpaket Datensatz-Statistik';
    APIPublisher = 'meinprojekt';
    APIGroup = 'rapidstart';
    APIVersion = 'v1.0';
    EntityName = 'configPackageRecordStat';
    EntitySetName = 'configPackageRecordStats';

    elements
    {
        dataitem(ConfigPackageRecord; "Config. Package Record")
        {
            column(packageCode; "Package Code")
            {
                Caption = 'Paketcode';
            }
            column(tableId; "Table ID")
            {
                Caption = 'Tabellen-ID';
            }
            column(noOfRecords; "No.")
            {
                Caption = 'Anzahl Datensätze';
                Method = Count;
            }
        }
    }
}
