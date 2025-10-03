PageExtension 50078 PaymentJournalPDCPageExt extends "Payment Journal"
{
    Caption = 'Payment Journal';
    PromotedActionCategories = 'New,Process,Report,Bank,Prepare,Approve,Page';
    
    actions
    {
        addafter("Insert Conv. LCY Rndg. Lines")
        {
            separator(Separator1500002)
            {
            }
            action(CancelPostDatedCheck)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Cancel Post Dated Check';
                Image = VoidExpiredCheck;
                ToolTip = 'Cancel a post-dated check.';

                trigger OnAction()
                begin
                    PostDatedCheckMgt.CancelCheck(Rec);
                end;
            }
        }
    }

    var
        PostDatedCheckMgt: Codeunit PostDatedCheckMgt;
}

