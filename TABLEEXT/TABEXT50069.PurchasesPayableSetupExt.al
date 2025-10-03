TableExtension 50069 PurchasesPayablesSetupPDCExt extends "Purchases & Payables Setup"
{
    Caption = 'Purchases & Payables Setup';
    fields
    {
        field(50013; "Post Dated Check Template"; Code[20])
        {
            Caption = 'Post Dated Check Template';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
        field(50014; "Post Dated Check Batch"; Code[20])
        {
            Caption = 'Post Dated Check Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Post Dated Check Template"));
        }
    }

}

