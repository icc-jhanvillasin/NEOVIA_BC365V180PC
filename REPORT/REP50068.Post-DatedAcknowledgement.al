Report 50068 "Post-Dated Acknowledgement"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Post-Dated Acknowledgement.rdlc';

    dataset
    {
        dataitem("Post Dated Check Line"; "Post Dated Check Line")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(ReceivedFrom; ReceivedFrom)
            {
            }
            column(Cust_Address; CustAdd)
            {
            }
            column(AmountInWords; vAmountInWords)
            {
            }
            column(totalAmount; vtotalAmount)
            {
            }
            column(AppliesToDate; AppliesToDate)
            {
            }
            column(AppliesTo; AppliesTo)
            {
            }
            column(CashCheck; CashCheck)
            {
            }
            column(CheckDate; "Post Dated Check Line"."Check Date")
            {
            }
            dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
            {
                DataItemLink = "Applies-to ID" = field("Document No.");
                column(ReportForNavId_10; 10)
                {
                }
                column(Cust_InvoiceDate; Cust_invoiceDate)
                {
                }

                trigger OnAfterGetRecord()
                begin

                    PostDatedCheckLine.Reset;
                    PostDatedCheckLine.SetFilter("Document No.", "Cust. Ledger Entry"."Applies-to ID");
                    if PostDatedCheckLine.FindFirst then begin
                        if PostDatedCheckLine."Account Type" = PostDatedCheckLine."account type"::Customer then begin
                            Cust_invoiceDate := "Cust. Ledger Entry"."Posting Date";
                            //    Cust_invoiceAmnt := "Cust. Ledger Entry"."Amount to Apply";
                        end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin

                if "Post Dated Check Line"."Check No." = '' then begin
                    CashCheck := 'CASH'
                end else begin
                    CashCheck := "Post Dated Check Line"."Check No.";
                end;

                Customer.Reset;
                Customer.SetRange("No.", "Post Dated Check Line"."Account No.");
                if Customer.FindFirst then begin
                    ReceivedFrom := Customer.Name;
                    CustAdd := Customer.Address + ',' + Customer."Address 2";
                end;

                vtotalAmount := "Post Dated Check Line".Amount;

                Clear(Check);
                Check.InitTextVariable;
                Check.FormatNoText(vAmounttoTextName, Abs("Post Dated Check Line".Amount), '');
                vAmountInWords := vAmounttoTextName[1] + '****';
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
        Customer: Record Customer;
        PostDatedCheckLine: Record "Post Dated Check Line";
        ReceivedFrom: Text[250];
        CustAdd: Text[250];
        vAmountInWords: Text[250];
        vAmounttoTextName: array[2] of Text[250];
        vtotalAmount: Decimal;
        Reimbursement: Text[150];
        "Reference No.": Text[100];
        AppliesToDate: Text;
        AppliesTo: Text[250];
        CashCheck: Code[250];
        Cust_invoiceDate: Date;
        Cust_invoiceAmnt: Decimal;
}

