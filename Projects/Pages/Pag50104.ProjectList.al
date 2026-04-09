page 50105 "Project List"
{
    ApplicationArea = All;
    Caption = 'Project List';
    PageType = List;
    SourceTable = "Project";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {

                }
                
                field("Project Name"; Rec."Project Name")
                {
                }
                field("Assigned Consultant"; Rec."Assigned Consultant")
                {
                }

            }
        }
    }
}
