page 50104 "Time Entries"
{
    PageType = List;
    SourceTable = "Time Entry";
    ApplicationArea = All;
    Caption = 'Time Entries';
    UsageCategory = lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.") { }
                field("Project No."; Rec."Project No.") { }
                field(Date; Rec.Date) { }
                field(Hours; Rec.Hours) { }
                field(Posted; Rec.Posted) { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if Rec."Employee No." = '' then
            Rec."Employee No." := GetEmployeeNo();

        Rec.Date := Today();
    end;



    local procedure GetEmployeeNo(): Code[20]
    var
        Employee: Record Employee;
    begin
        // TEMP solution (first employee)
        if Employee.FindFirst() then
            exit(Employee."No.");

        exit('');
    end;
}