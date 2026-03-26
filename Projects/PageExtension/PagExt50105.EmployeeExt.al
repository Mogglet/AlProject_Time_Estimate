pageextension 50105 EmployeeExt extends "Employee Card"
{
    actions
    {
        addlast(Processing)
        {
            action("Time Entries")
            {
                Caption = 'Time Entries';
                ApplicationArea = All;


                RunObject = page "Time Entries";


                RunPageLink = "Employee No." = field("No.");
            }
        }
    }
}