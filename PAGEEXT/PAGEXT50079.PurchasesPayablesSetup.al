pageextension 50079 PurchasesPayablesSetupPDCExt extends "Purchases & Payables Setup"
{
    layout
    {
        addafter(General)
        {
            group("Post Dated Check")
            {
                field("Post Dated Check Template"; Rec."Post Dated Check Template")
                {
                    ApplicationArea = All;
                }
                field("Post Dated Check Batch"; Rec."Post Dated Check Batch")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
