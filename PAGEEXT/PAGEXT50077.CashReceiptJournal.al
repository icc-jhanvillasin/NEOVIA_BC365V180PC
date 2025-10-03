PageExtension 50077 CashReceiptJournalPDCPageExt extends "Cash Receipt Journal"
{
    Caption = 'Cash Receipt Journal';
    PromotedActionCategories = 'New,Process,Report,Approve,Page';
    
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

