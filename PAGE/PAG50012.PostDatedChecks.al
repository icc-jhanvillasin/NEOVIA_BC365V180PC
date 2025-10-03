Page 50012 "Post Dated Checks"
{
    AutoSplitKey = true;
    Caption = 'Post Dated Checks';
    DelayedInsert = true;
    PageType = Document;
    SaveValues = true;
    SourceTable = "Post Dated Check Line";
    SourceTableView = sorting("Line Number")
                      where("Account Type" = filter(Customer | "G/L Account"));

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
                field(CustomerNo; CustomerNo)
                {
                    ApplicationArea = Basic;
                    Caption = 'Customer';
                    Lookup = true;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        if Page.RunModal(Page::"Customer List", Customer) = Action::LookupOK then
                            CustomerNo := Customer."No.";
                        UpdateCustomer;
                        Rec.SetRange("Check Date", vDate);
                        if not Rec.FindFirst then
                            UpdateBalance;
                    end;

                    trigger OnValidate()
                    begin
                        CustomerNoOnAfterValidate;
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
                field("Bank Account"; Rec."Bank Account")
                {
                    ApplicationArea = Basic;
                    Visible = false;
                }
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
                field("Batch Name"; Rec."Batch Name")
                {
                    ApplicationArea = Basic;
                }
            }
            group(Control1500001)
            {
                ShowCaption = false;
                field(CustomerBalance; CustomerBalance)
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
                            Rec."account type"::Customer:
                                begin
                                    Customer.Get(Rec."Account No.");
                                    Page.RunModal(Page::"Customer Card", Customer);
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
                        CustomerNo := '';
                        DateFilter := 0D;
                        Rec.SetView('SORTING(Line Number) WHERE(Account Type=FILTER(Customer|G/L Account))');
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
                        CustomerNo := '';
                        DateFilter := 0D;
                        Rec.SetView('SORTING(Line Number) WHERE(Account Type=FILTER(Customer|G/L Account))');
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
        }
        area(processing)
        {
            group("P&osting")
            {
                Caption = 'P&osting';
                action("&Create Cash Journal")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Create Cash Journal';
                    Image = CheckJournal;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Open the cash journal and create journal lines based on your current selection.';

                    trigger OnAction()
                    begin
                        if Confirm(Text001, false) then begin
                            Rec2.Reset;
                            CurrPage.SetSelectionFilter(Rec2);
                            PostDatedCheckMgt.Post(Rec2);
                            CustomerNo := '';
                            DateFilter := 0D;
                            Rec.Reset;
                        end;
                        Rec.SetFilter("Account Type", 'Customer|G/L Account');
                    end;
                }
            }
            group("&Print")
            {
                Caption = '&Print';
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
                    ApplicationArea = Basic, Suite;
                    Caption = 'Print Acknowledgement Receipt';
                    Image = PrintAcknowledgement;
                    ToolTip = 'Print the receipt.';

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
            action("Customer Card")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer Card';
                Image = Customer;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Customer Card";
                ToolTip = 'View more information about the customer.';
            }
        }
        area(reporting)
        {
            action("<Report Post Dated Checks>")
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
                    Clear(rptPDSales);
                    recPDC.Copy(Rec);
                    recPDC.SetRange(recPDC."Check Date", Rec."Check Date");
                    recPDC.SetRange(recPDC."Account No.", Rec."Account No.");
                    rptPDSales.SetTableview(recPDC);
                    rptPDSales.RunModal;
                    //--IISI-LEZ 20140830 +
                end;
            }
            action("<Report PDC Acknowledgement>")
            {
                ApplicationArea = Basic;
                Caption = 'PDC Acknowledgement Receipt';
                Image = Print;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = Report "PDC Acknowledgement Receipt";

                trigger OnAction()
                begin
                    //--IISI-LEZ 20140830 - it is in the properties RunObject
                end;
            }
            action(recPDCollectionRcpt)
            {
                ApplicationArea = Basic;
                Caption = 'Post Dated Collection Receipts';
                Image = Print;

                trigger OnAction()
                begin
                    Clear(recPDCollectionRcpt);
                    recPDC.SetRange(recPDC."Check Date", Rec."Check Date");
                    recPDC.SetRange(recPDC."Account No.", Rec."Account No.");
                    recPDCollectionRcpt.SetTableview(recPDC);
                    recPDCollectionRcpt.RunModal;
                end;
            }
            action(rptPDAcknowledgement)
            {
                ApplicationArea = Basic;
                Caption = 'Post Dated Acknowledgement Receipts';
                Image = Print;

                trigger OnAction()
                begin
                    Clear(rptPDAcknowledgement);
                    recPDC.SetRange(recPDC."Check Date", Rec."Check Date");
                    recPDC.SetRange(recPDC."Account No.", Rec."Account No.");
                    rptPDAcknowledgement.SetTableview(recPDC);
                    rptPDAcknowledgement.RunModal;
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
        CustomerNo := '';
        vDate := 0D;
    end;

    var
        CustomerNo: Code[20];
        Customer: Record Customer;
        Vendor: Record Vendor;
        PostDatedCheck: Record "Post Dated Check Line";
        GLAccount: Record "G/L Account";
        PostDatedCheckMgt: Codeunit PostDatedCheckMgt;
        CountCheck: Integer;
        LineCount: Integer;
        CustomerBalance: Decimal;
        LineAmount: Decimal;
        DateFilter: Date;
        BankDate: Text[30];
        Text001: label 'Are you sure you want to create Cash Journal Lines?';
        Text002: label 'There are %1 check(s) to bank.';
        recPDC: Record "Post Dated Check Line";
        rptPDSales: Report "Post Dated Checks";
        Rec2: Record "Post Dated Check Line";
        vDate: Date;
        recPDCollectionRcpt: Report "Post-Dated Collection Receipt";
        rptPDAcknowledgement: Report "Post-Dated Collection Receipt";

    procedure UpdateBalance()
    begin
        LineAmount := 0;
        LineCount := 0;
        if Customer.Get(Rec."Account No.") then begin
            Customer.CalcFields(Customer."Balance (LCY)");
            CustomerBalance := Customer."Balance (LCY)";
        end else
            CustomerBalance := 0;
        PostDatedCheck.Reset;
        PostDatedCheck.SetCurrentkey("Account Type", "Account No.");
        if vDate <> 0D then begin
            //PostDatedCheck.SETFILTER("Check Date",GETFILTER("Date Filter"));
            PostDatedCheck.SetRange("Check Date", vDate);
        end;
        PostDatedCheck.SetRange("Account Type", PostDatedCheck."account type"::Customer);
        if CustomerNo <> '' then
            PostDatedCheck.SetRange("Account No.", CustomerNo);
        if PostDatedCheck.FindSet then begin
            repeat
                LineAmount := LineAmount + PostDatedCheck."Amount (LCY)";
            until PostDatedCheck.Next = 0;
            LineCount := PostDatedCheck.Count;
        end;
    end;

    procedure UpdateCustomer()
    begin
        if CustomerNo = '' then
            Rec.SetRange("Account No.")
        else
            Rec.SetRange("Account No.", CustomerNo);
        CurrPage.Update(false);
    end;

    local procedure DateFilterOnAfterValidate()
    begin

        Rec.SetRange("Check Date", vDate);
        UpdateCustomer;
        UpdateBalance;

        CurrPage.Update(true);
    end;

    local procedure CustomerNoOnAfterValidate()
    begin
        if vDate <> 0D then
            Rec.SetRange("Check Date", vDate);
        UpdateCustomer;
        UpdateBalance;
    end;
}

