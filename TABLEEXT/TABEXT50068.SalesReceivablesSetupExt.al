TableExtension 50068 SalesReceivablesSetupPDCExt extends "Sales & Receivables Setup"
{
    Caption = 'Sales & Receivables Setup';
    fields
    {
        field(50011; "Post Dated Check Template"; Code[20])
        {
            Caption = 'Post Dated Check Template';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
        field(50012; "Post Dated Check Batch"; Code[20])
        {
            Caption = 'Post Dated Check Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Post Dated Check Template"));
        }
        field(50013; "Incl. PDC in Cr. Limit Check"; Boolean)
        {
            Caption = 'Incl. PDC in Cr. Limit Check';
            DataClassification = ToBeClassified;
        }
    }
}

