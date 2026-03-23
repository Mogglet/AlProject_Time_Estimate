table 50101 "Project Setup"
{
    Caption = 'Project Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = AccountData;
        }
        field(2; "Project Nos."; Code[20])
        {
            Caption = 'Project Nos.';
            DataClassification = AccountData;
            TableRelation = "No. Series";
        }
    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
