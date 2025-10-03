Page 50014 "Post Dated Checks-Purchases"
{
    AutoSplitKey = true;
    Caption = 'Post Dated Checks-Purchases';
    DelayedInsert = true;
    PageType = Document;
    SaveValues = true;
    SourceTable = "Post Dated Check Line";
    SourceTableView = sorting("Line Number")
                      where("Account Type" = filter(Vendor | "G/L Account"));

    layout
    {
        area(content)
        {
            group(Options)
            {
                Caption = 'Options';
                field(vDate; vDate)
                {
                    ApplicationArea = Basic;
                    Caption = 'Date Filter';

                    trigger OnValidate()
                    begin
                        DateFilterOnAfterValidate;
                    end;
                }
                field(VendorNo; VendorNo)
                {
                    ApplicationArea = Basic;
                    Caption = 'Vendor';
                    Lookup = true;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then
                            VendorNo := Vendor."No.";
                        UpdateVendor;
                        Rec.SetRange("Check Date", vDate);
                        if not Rec.FindFirst then
                            UpdateBalance;
                    end;

                    trigger OnValidate()
                    begin
                        VendorNoOnAfterValidate;
                    end;
                }
            }
            repeater(RepeaterControl)
            {
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = Basic;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = Basic;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = Basic;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic;
                }
                field("Check Date"; Rec."Check Date")
                {
                    ApplicationArea = Basic;
                    Visible = true;
                }
                field("Check No."; Rec."Check No.")
                {
                    ApplicationArea = Basic;
                    Visible = true;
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
                field("Replacement Check"; Rec."Replacement Check")
                {
                    ApplicationArea = Basic;
                }
                field("Applies-to Doc. Type"; Rec."Applies-to Doc. Type")
                {
                    ApplicationArea = Basic;
                }
                field("Applies-to Doc. No."; Rec."Applies-to Doc. No.")
                {
                    ApplicationArea = Basic;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = Basic;
                }
                field("Bank Account"; Rec."Bank Account")
                {
                    ApplicationArea = Basic;
                    Visible = true;
                }
                field("Bank Payment Type"; Rec."Bank Payment Type")
                {
                    ApplicationArea = Basic;
                }
                field("Batch Name"; Rec."Batch Name")
                {
                    ApplicationArea = Basic;
                }
            }
            group(Control1500001)
            {
                ShowCaption = false;
                field(VendorBalance; VendorBalance)
                {
                    ApplicationArea = Basic;
                    Caption = 'Balance (LCY)';
                    Editable = false;
                }
                field(LineCount; LineCount)
                {
                    ApplicationArea = Basic;
                    Caption = 'Count';
                    Editable = false;
                }
                field(LineAmount; LineAmount)
                {
                    ApplicationArea = Basic;
                    Caption = 'Amount';
                    Editable = false;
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
            group("&Line")
            {
                Caption = '&Line';
                action(Dimensions)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions;
                        CurrPage.SaveRecord;
                    end;
                }
            }
            group("&Account")
            {
                Caption = '&Account';
                action(Card)
                {
                    ApplicationArea = Basic;
                    Caption = 'Card';
                    Image = EditLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    begin
                        case Rec."Account Type" of
                            Rec."account type"::"G/L Account":
                                begin
                                    GLAccount.Get(Rec."Account No.");
                                    Page.RunModal(Page::"G/L Account Card", GLAccount);
                                end;
                            Rec."account type"::Vendor:
                                begin
                                    Vendor.Get(Rec."Account No.");
                                    Page.RunModal(Page::"Vendor Card", Vendor);
                                end;
                        end;
                    end;
                }
            }
            group("F&unction")
            {
                Caption = 'F&unction';
                action("&Suggest Checks to Bank")
                {
                    ApplicationArea = Basic;
                    Caption = '&Suggest Checks to Bank';
                    Image = FilterLines;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        VendorNo := '';
                        DateFilter := 0D;
                        Rec.SetView('SORTING(Line Number) WHERE(Account Type=FILTER(Vendor|G/L Account))');

                        BankDate := '..' + Format(WorkDate);
                        Rec.SetFilter("Date Filter", BankDate);
                        Rec.SetFilter("Check Date", Rec.GetFilter("Date Filter"));
                        CurrPage.Update(false);
                        CountCheck := Rec.Count;
                        Message(Text002, CountCheck);
                    end;
                }
                action("Show &All")
                {
                    ApplicationArea = Basic;
                    Caption = 'Show &All';
                    Image = RemoveFilterLines;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        VendorNo := '';
                        DateFilter := 0D;
                        Rec.SetView('SORTING(Line Number) WHERE(Account Type=FILTER(Vendor|G/L Account))');
                    end;
                }
                action("Apply &Entries")
                {
                    ApplicationArea = Basic;
                    Caption = 'Apply &Entries';
                    Image = ApplyEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Shift+F11';

                    trigger OnAction()
                    begin
                        PostDatedCheckMgt.ApplyEntries(Rec);
                    end;
                }
            }
            group("&Payment")
            {
                Caption = '&Payment';
                action("Suggest Vendor Payments")
                {
                    ApplicationArea = Basic;
                    Caption = 'Suggest Vendor Payments';
                    Image = SuggestVendorPayments;

                    trigger OnAction()
                    begin
                        Rec.TestField("Account Type", Rec."account type"::Vendor);
                        PostDatedCheckMgt.SuggestVendorPayments;
                    end;
                }
                action("Preview Check")
                {
                    ApplicationArea = Basic;
                    Caption = 'Preview Check';
                    Image = ViewCheck;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        PostDatedCheckMgt.PreviewCheck(Rec);
                    end;
                }
                action("Print Check")
                {
                    ApplicationArea = Basic;
                    Caption = 'Print Check';
                    Image = PrintCheck;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        PostDatedCheckMgt.PrintCheck(Rec);
                    end;
                }
                action("Void Check")
                {
                    ApplicationArea = Basic;
                    Caption = 'Void Check';
                    Image = VoidCheck;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        PostDatedCheckMgt.VoidCheck(Rec);
                    end;
                }
            }
        }
        area(processing)
        {
            group("P&osting")
            {
                Caption = 'P&osting';
                action("&Create Payment Journal")
                {
                    ApplicationArea = Basic;
                    Caption = '&Create Payment Journal';
                    Image = SuggestVendorPayments;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Confirm(Text001, false) then begin
                            Rec2.Reset;
                            CurrPage.SetSelectionFilter(Rec);
                            PostDatedCheckMgt.Post(Rec);
                            VendorNo := '';
                            DateFilter := 0D;
                            Rec.Reset;
                        end;
                        Rec.SetFilter("Account Type", 'Vendor|G/L Account');
                    end;
                }
                action("Print Report")
                {
                    ApplicationArea = Basic;
                    Caption = 'Print Report';
                    Image = "Report";

                    trigger OnAction()
                    begin
                        Report.RunModal(Report::"Post Dated Checks", true, true, Rec);
                    end;
                }
                action("Print Acknowledgement Receipt")
                {
                    ApplicationArea = Basic;
                    Caption = 'Print Acknowledgement Receipt';
                    Image = PrintAcknowledgement;

                    trigger OnAction()
                    begin
                        PostDatedCheck.CopyFilters(Rec);
                        PostDatedCheck.SetRange("Account Type", Rec."Account Type");
                        PostDatedCheck.SetRange("Account No.", Rec."Account No.");
                        if PostDatedCheck.FindFirst then
                            Report.RunModal(Report::"PDC Acknowledgement Receipt", true, true, PostDatedCheck);
                    end;
                }
            }
            action("Cash Receipt Journal")
            {
                ApplicationArea = Basic;
                Caption = 'Cash Receipt Journal';
                Image = CashReceiptJournal;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Cash Receipt Journal";
            }
        }
        area(reporting)
        {
            action("PDC Acknowledgement Receipt")
            {
                ApplicationArea = Basic;
                Caption = 'PDC Acknowledgement Receipt';
                Image = Print;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = Report "Post Dated Checks";
            }
            action("Post Dated Checks")
            {
                ApplicationArea = Basic;
                Caption = 'Post Dated Checks';
                Image = Print;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";

                trigger OnAction()
                begin
                    //--IISI-LEZ 20140830 -
                    Clear(rptPDCPurch);
                    recPDC.Copy(Rec);
                    recPDC.SetRange(recPDC."Check Date", Rec."Check Date");
                    recPDC.SetRange(recPDC."Account No.", Rec."Account No.");
                    rptPDCPurch.SetTableview(recPDC);
                    rptPDCPurch.RunModal;
                    //--IISI-LEZ 20140830 +
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateBalance;
    end;

    trigger OnOpenPage()
    begin
        VendorNo := '';
        vDate := 0D;
    end;

    var
        Text001: label 'Are you sure you want to create Cash Journal Lines?';
        Text002: label 'There are %1 check(s) to bank.';
        Text000: label 'Void Check %1?';
        VendorNo: Code[20];
        Vendor: Record Vendor;
        Customer: Record Customer;
        PostDatedCheck: Record "Post Dated Check Line";
        GLAccount: Record "G/L Account";
        PostDatedCheckMgt: Codeunit PostDatedCheckMgt;
        CountCheck: Integer;
        LineCount: Integer;
        VendorBalance: Decimal;
        LineAmount: Decimal;
        DateFilter: Date;
        BankDate: Text[30];
        recPDC: Record "Post Dated Check Line";
        rptPDCPurch: Report "Post Dated Checks";
        Rec2: Record "Post Dated Check Line";
        vDate: Date;

    procedure UpdateBalance()
    begin
        LineAmount := 0;
        LineCount := 0;
        if Vendor.Get(Rec."Account No.") then begin
            Vendor.CalcFields(Vendor."Balance (LCY)");
            VendorBalance := Vendor."Balance (LCY)";
        end else
            VendorBalance := 0;
        PostDatedCheck.Reset;
        PostDatedCheck.SetCurrentkey("Account Type", "Account No.");
        if vDate <> 0D then begin
            //PostDatedCheck.SETFILTER("Check Date",GETFILTER("Date Filter"));
            PostDatedCheck.SetRange("Check Date", vDate);
        end;
        PostDatedCheck.SetRange("Account Type", PostDatedCheck."account type"::Vendor);
        if VendorNo <> '' then
            PostDatedCheck.SetRange("Account No.", VendorNo);
        if PostDatedCheck.FindSet then begin
            repeat
                LineAmount := LineAmount + PostDatedCheck."Amount (LCY)";
            until PostDatedCheck.Next = 0;
            LineCount := PostDatedCheck.Count;
        end;
    end;

    procedure UpdateVendor()
    begin
        if VendorNo = '' then
            Rec.SetRange("Account No.")
        else
            Rec.SetRange("Account No.", VendorNo);
        CurrPage.Update(false);
    end;

    local procedure DateFilterOnAfterValidate()
    begin
        Rec.SetRange("Check Date", vDate);
        UpdateVendor;
        UpdateBalance;

        CurrPage.Update(true);
    end;

    local procedure VendorNoOnAfterValidate()
    begin
        if vDate <> 0D then
            Rec.SetRange("Check Date", vDate);
        UpdateVendor;
        UpdateBalance;
    end;
}

