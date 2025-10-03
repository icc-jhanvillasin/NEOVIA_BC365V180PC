Page 50015 "Post Dated Checks List-Purch."
{
    Caption = 'Post Dated Checks List-Purch.';
    CardPageID = "Post Dated Checks-Purchases";
    PageType = List;
    UsageCategory = Lists;
    SourceTable = "Post Dated Check Line";

    layout
    {
        area(content)
        {
            repeater(RepeaterControl)
            {
                Editable = false;
                field("Check Date"; Rec."Check Date")
                {
                    ApplicationArea = Basic;
                }
                field("Check No."; Rec."Check No.")
                {
                    ApplicationArea = Basic;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = Basic;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = Basic;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ApplicationArea = Basic;
                }
                field("Date Received"; Rec."Date Received")
                {
                    ApplicationArea = Basic;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = Basic;
                }
            }
        }
        area(factboxes)
        {
            part("Dimensions FactBox"; "Dimensions FactBox")
            {
                Editable = false;
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Check)
            {
                Caption = 'Check';
                action(Card)
                {
                    ApplicationArea = Basic;
                    Caption = 'Card';
                    Image = EditLines;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    begin
                        Page.RunModal(Page::"Post Dated Checks-Purchases", Rec);
                    end;
                }
            }
        }
        area(processing)
        {
            action("Vendor Card")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Vendor Card';
                Image = Vendor;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Vendor Card";
            }
        }
    }
}

