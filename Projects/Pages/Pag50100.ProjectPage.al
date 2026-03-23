page 50100 "Project Page"
{
    ApplicationArea = All;
    Caption = 'Project Page';
    PageType = Card;
    SourceTable = Project;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Hours Used"; Rec."Hours Used")
                {
                    ToolTip = 'Specifies the value of the Hours Used field.', Comment = '%';
                }
                field("Hours Remaining"; Rec."Hours Remaining")
                {
                    ToolTip = 'Specifies the value of the Hours Remaining field.', Comment = '%';
                }
                field("Project Name"; Rec."Project Name")
                {
                    ToolTip = 'Specifies the value of the Project Name field.', Comment = '%';
                }
                field("Assigned Consultant"; Rec."Assigned Consultant")
                {
                    ToolTip = 'Specifies the value of the Assigned Consultant field.', Comment = '%';
                }
                field("Estimated Hours Total"; Rec."Estimated Hours Total")
                {
                    ToolTip = 'Specifies the value of the Estimated Hours Total field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Setup)
            {
                trigger OnAction()
                var
                    setup: Codeunit "Project Setup";
                begin
                    setup.InitialSetup();
                end;
            }
        }
    }
}
