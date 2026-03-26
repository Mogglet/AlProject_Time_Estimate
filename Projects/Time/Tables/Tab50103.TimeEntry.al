table 50103 "Time Entry"
{
    Caption = 'Time Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }

        field(2; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = Employee."No.";
        }

        field(3; "Project No."; Code[20])
        {
            Caption = 'Project No.';
            TableRelation = Project."No.";
        }

        field(4; "Date"; Date)
        {
            Caption = 'Date';
        }

        field(5; "Hours"; Decimal)
        {
            Caption = 'Hours';
        }

        field(6; "Posted"; Boolean)
        {
            Caption = 'Posted';
        }
    }


    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        Project: Record Project;
    begin
        if Project.Get("Project No.") then begin
            Project.UpdateHours();
            Project.Modify();
        end;
    end;

    trigger OnModify()
    var
        Project: Record Project;
    begin
        if Project.Get("Project No.") then begin
            Project.UpdateHours();
            Project.Modify();
        end;
    end;

    trigger OnDelete()
    var
        Project: Record Project;
    begin
        if Project.Get("Project No.") then begin
            Project.UpdateHours();
            Project.Modify();
        end;
    end;
}