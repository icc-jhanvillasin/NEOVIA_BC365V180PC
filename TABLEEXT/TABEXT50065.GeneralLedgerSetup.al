TableExtension 50065 GeneralLedgerSetupPDCExt extends "General Ledger Setup"
{
    Caption = 'General Ledger Setup';
    fields
    {
        field(50018; "Post Dated Journal Template"; Code[10])
        {
            Caption = 'Post Dated Journal Template';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
        field(50019; "Post Dated Journal Batch"; Code[10])
        {
            Caption = 'Post Dated Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Post Dated Journal Template"));
        }

    }
}

