codeunit 50105 "Project expired"
{
    trigger OnRun()
    begin
        SendMail();
    end;

    procedure SendMail()
    var
        message: Codeunit "Email Message";
        mail: Codeunit Email;
        project: Record Project;
        body: Text;
        foundMail: Text;
        recipients: Text;
    begin
        if project.FindSet() then
            repeat
                if project."Hours Remaining" < 0 then begin
                    body := body + 'Project ID: ' + project."No." +
                    ' | Project name: ' + project."Project Name" +
                    ' | Consultant ID: ' + project."Assigned Consultant" +
                    ' | Project expired by: ' + Format(project."Hours Remaining" * -1) +
                    ' hours</br>';
                    // Get email of assigned consultant
                    foundMail := GetConsultantEmail(project."Assigned Consultant");
                    if not recipients.Contains(foundMail) then
                        recipients := recipients + foundMail + ';';
                end;
            until project.Next() = 0;

        if body <> '' then begin
            //message.Create(Enum::"Email Scenario"::"Project expired", 'Projects expired', body);
            //message.SetRecipients(recipients);
            message.Create(recipients, 'Projects expired', body, true);
            //message.SetBody(body);
            //message.SetSubject('Projects expired');
            mail.Send(message, Enum::"Email Scenario"::"Project expired");
        end;
    end;

    procedure GetConsultantEmail(consultantId: Code[20]): Text
    var
        consultant: Record "Employee";
    begin
        if consultant.Get(consultantId) then
            exit(consultant."Company E-Mail");
        exit('');
    end;
}
