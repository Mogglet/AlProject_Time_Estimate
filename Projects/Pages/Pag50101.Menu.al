pageextension 50103 Menu extends "Order Processor Role Center"
{
    actions
    {
        addlast(sections)
        {
            group(Projects)
            {
                action("Projects list")
                {
                    RunObject = page "Project List";
                    ApplicationArea = All;
                }
                action("Time Entries")
                {
                    RunObject = page "Time Entries";
                    ApplicationArea = All;
                }
                action("Create Project")
                {
                    RunObject = page "Project Page";
                    ApplicationArea = All;
                }
            }
        }
    }
}
