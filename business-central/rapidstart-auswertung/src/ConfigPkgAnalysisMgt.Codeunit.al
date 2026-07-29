// -----------------------------------------------------------------------------
// Wiederverwendbare Auswertungslogik für RapidStart-Konfigurationspakete.
// Greift ausschließlich auf die Standard-RapidStart-Tabellen zu.
// -----------------------------------------------------------------------------
codeunit 50100 "Config. Pkg. Analysis Mgt."
{
    Access = Public;

    /// <summary>
    /// Ermittelt Gesamtkennzahlen für ein Konfigurationspaket, indem über alle
    /// enthaltenen Tabellen summiert wird.
    /// </summary>
    procedure GetPackageTotals(PackageCode: Code[20]; var NoOfTables: Integer; var NoOfRecords: Integer; var NoOfErrors: Integer)
    var
        ConfigPackageTable: Record "Config. Package Table";
    begin
        NoOfTables := 0;
        NoOfRecords := 0;
        NoOfErrors := 0;

        ConfigPackageTable.SetRange("Package Code", PackageCode);
        if ConfigPackageTable.FindSet() then
            repeat
                ConfigPackageTable.CalcFields("No. of Package Records", "No. of Package Errors");
                NoOfTables += 1;
                NoOfRecords += ConfigPackageTable."No. of Package Records";
                NoOfErrors += ConfigPackageTable."No. of Package Errors";
            until ConfigPackageTable.Next() = 0;
    end;

    /// <summary>
    /// Anteil der einbezogenen an den verfügbaren Feldern einer Pakettabelle (in %).
    /// </summary>
    procedure GetFieldCoverage(var ConfigPackageTable: Record "Config. Package Table"): Decimal
    begin
        ConfigPackageTable.CalcFields("No. of Fields Included", "No. of Fields Available");
        if ConfigPackageTable."No. of Fields Available" = 0 then
            exit(0);
        exit(Round(
            ConfigPackageTable."No. of Fields Included" / ConfigPackageTable."No. of Fields Available" * 100,
            0.1));
    end;

    /// <summary>
    /// True, wenn das Paket mindestens einen Verarbeitungsfehler enthält.
    /// </summary>
    procedure PackageHasErrors(PackageCode: Code[20]): Boolean
    var
        ConfigPackageError: Record "Config. Package Error";
    begin
        ConfigPackageError.SetRange("Package Code", PackageCode);
        exit(not ConfigPackageError.IsEmpty());
    end;

    /// <summary>
    /// Style-Ausdruck für die farbliche Hervorhebung einer Fehleranzahl.
    /// </summary>
    procedure ErrorStyle(NoOfErrors: Integer): Text
    begin
        if NoOfErrors > 0 then
            exit('Unfavorable');
        exit('Favorable');
    end;
}
