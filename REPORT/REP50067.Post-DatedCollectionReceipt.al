Report 50067 "Post-Dated Collection Receipt"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Post-Dated Collection Receipt.rdlc';

    dataset
    {
        dataitem("Post Dated Check Line"; "Post Dated Check Line")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(ReceiveFrom; ReceiveFrom)
            {
            }
            column(CustAdd; CustAdd)
            {
            }
            column(BussStyle; BussStyle)
            {
            }
            column(WithTin; WithTin)
            {
            }
            column(AmountInWords; AmountInWords)
            {
            }
            column(amountTotal; amountTotal)
            {
            }
            column(CurrentDate; currDate)
            {
            }
            column(CheckDetail; checkDetail)
            {
            }
            dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
            {
                DataItemLink = "Applies-to ID" = field("Document No.");
                column(ReportForNavId_10; 10)
                {
                }
                column(Customer_InvoiceNo; Cust_invoiceNo)
                {
                }
                column(Customer_InvoiceAmnt; Cust_invoiceAmnt)
                {
                }

                trigger OnAfterGetRecord()
                begin

                    PostDatedCheckLine.Reset;
                    PostDatedCheckLine.SetFilter("Document No.", "Cust. Ledger Entry"."Applies-to ID");
                    if PostDatedCheckLine.FindFirst then begin
                        if PostDatedCheckLine."Account Type" = PostDatedCheckLine."account type"::Customer then begin
                            Cust_invoiceNo := "Cust. Ledger Entry"."Document No.";
                            Cust_invoiceAmnt := "Cust. Ledger Entry"."Amount to Apply";
                        end;
                    end;
                end;
            }
            dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
            {
                DataItemLink = "Applies-to ID" = field("Document No.");
                column(ReportForNavId_13; 13)
                {
                }
                column(Vendor_InvoiceNo; Vend_invoiceNo)
                {
                }
                column(Vendor_InvoiceAmnt; Vend_invoiceAmnt)
                {
                }

                trigger OnAfterGetRecord()
                begin

                    PostDatedCheckLine.Reset;
                    PostDatedCheckLine.SetFilter("Document No.", "Vendor Ledger Entry"."Applies-to ID");
                    if PostDatedCheckLine.FindFirst then begin
                        if PostDatedCheckLine."Account Type" = PostDatedCheckLine."account type"::Vendor then begin
                            Vend_invoiceNo := "Vendor Ledger Entry"."Document No.";
                            Vend_invoiceAmnt := "Vendor Ledger Entry"."Amount to Apply";
                        end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if "Post Dated Check Line"."Account Type" = "Post Dated Check Line"."account type"::Customer then begin
                    Customer.Reset;
                    Customer.SetRange("No.", "Post Dated Check Line"."Account No.");
                    if Customer.FindFirst then begin
                        BussStyle := Customer."Business Style";
                        ReceiveFrom := Customer.Name;
                        CustAdd := Customer.Address + ', ' + Customer."Address 2";
                        WithTin := Customer."VAT Registration No.";
                    end;
                    checkDetail := "Post Dated Check Line"."Check No." + ' - ' + Format("Post Dated Check Line"."Check Date");
                    currDate := "Post Dated Check Line"."Date Received";
                end;

                amountTotal := "Post Dated Check Line".Amount;

                Clear(Check);
                Check.InitTextVariable;
                Check.FormatNoText(vNumberText, Abs("Post Dated Check Line".Amount), '');
                AmountInWords := vNumberText[1] + ' ****';
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Check: Report Check;
        CustLedgerEntry: Record "Cust. Ledger Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        Customer: Record Customer;
        PostDatedCheckLine: Record "Post Dated Check Line";
        ReceiveFrom: Text[250];
        CustAdd: Text[250];
        WithTin: Code[25];
        BussStyle: Code[25];
        amountTotal: Decimal;
        vNumberText: array[2] of Text[250];
        AmountInWords: Text[250];
        checkAmount: Decimal;
        currDate: Date;
        checkDetail: Text;
        Cust_invoiceNo: Code[25];
        Cust_invoiceAmnt: Decimal;
        Vend_invoiceNo: Code[25];
        Vend_invoiceAmnt: Decimal;
}

