codeunit 50100 "Project Setup"
{
    TableNo = "Project Setup";

    trigger OnRun()
    begin
        InitialSetup();
    end;

    procedure InitialSetup()
    var
        ProjectSetup: Record "Project Setup";
        NoSerie: Record "No. Series";
        NoSerieLine: Record "No. Series Line";
    begin
        if ProjectSetup.Get() then begin
            Message('Has been setup');
            exit;
        end;

        ProjectSetup.Init();

        NoSerie.Code := 'P';
        NoSerie."Default Nos." := true;
        NoSerie."Manual Nos." := true;
        if not NoSerie.Insert then begin
            Message('No serie insert error');
        end;

        NoSerieLine."Series Code" := NoSerie.Code;
        NoSerieLine."Starting No." := 'P0000';
        NoSerieLine."Ending No." := 'P9000';
        if not NoSerieLine.Insert then
            Message('No serie line insert error');

        ProjectSetup."Project Nos." := NoSerie.Code;
        if ProjectSetup.Insert then
            Message('Project setup done')
        else
            Message('Project setup insert error')
    end;
}
