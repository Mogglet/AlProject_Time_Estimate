table 50100 Project
{
    Caption = 'Project';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(2; "Project Name"; Text[50])
        {
            Caption = 'Project Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Estimated Hours Total"; Decimal)
        {
            Caption = 'Estimated Hours Total';
            DataClassification = ToBeClassified;
        }
        field(4; "Hours Remaining"; Decimal)
        {
            Caption = 'Hours Remaining';
            DataClassification = ToBeClassified;
        }
        field(5; "Hours Used"; Decimal)
        {
            Caption = 'Hours Used';
            DataClassification = ToBeClassified;
        }
        field(6; "Assigned Consultant"; Code[20])
        {
            Caption = 'Assigned Consultant';
            DataClassification = ToBeClassified;
            TableRelation = Employee."No.";
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    
    trigger OnInsert()
    var
        ProjectSetup: Record "Project Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            ProjectSetup.Get();
            ProjectSetup.TestField("Project Nos.");

            NoSeriesMgt.InitSeries(
                ProjectSetup."Project Nos.",
                xRec."No.",
                0D,
                "No.",
                ProjectSetup."Project Nos."
            );
        end;
    end;

    procedure UpdateHours()
    var
        TimeEntry: Record "Time Entry";
    begin
        "Hours Used" := 0;

        TimeEntry.SetRange("Project No.", "No.");
        TimeEntry.SetRange(Posted, false);

        if TimeEntry.FindSet() then
            repeat
                "Hours Used" += TimeEntry.Hours;
            until TimeEntry.Next() = 0;

        "Hours Remaining" := "Estimated Hours Total" - "Hours Used";
    end;
}
