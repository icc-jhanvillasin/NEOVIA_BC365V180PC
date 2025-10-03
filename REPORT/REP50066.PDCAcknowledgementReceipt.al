Report 50066 "PDC Acknowledgement Receipt"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/PDC Acknowledgement Receipt.rdlc';
    Caption = 'PDC Acknowledgement Receipt';

    dataset
    {
        dataitem("Post Dated Check Line 2"; "Post Dated Check Line")
        {
            column(ReportForNavId_4030; 4030)
            {
            }
            column(Addr_2_; Addr[2])
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(UserId; UserId)
            {
            }
            // column(CurrReport_PAGENO;CurrReport.PageNo)
            // {
            // }
            column(Addr_1_; Addr[1])
            {
            }
            column(Addr_3_; Addr[3])
            {
            }
            column(Addr_4_; Addr[4])
            {
            }
            column(Addr_5_; Addr[5])
            {
            }
            column(Addr_6_; Addr[6])
            {
            }
            column(Addr_7_; Addr[7])
            {
            }
            column(Addr_8_; Addr[8])
            {
            }
            column(Title; Title)
            {
            }
            column(Post_Dated_Check_Line_2__Check_Date_; Format("Check Date"))
            {
            }
            column(Post_Dated_Check_Line_2__Check_No__; "Check No.")
            {
            }
            column(Post_Dated_Check_Line_2_Amount; Amount)
            {
            }
            column(Post_Dated_Check_Line_2__Applies_to_Doc__Type_; "Applies-to Doc. Type")
            {
            }
            column(Post_Dated_Check_Line_2__Applies_to_Doc__No__; "Applies-to Doc. No.")
            {
            }
            column(CurrencyCode; CurrencyCode)
            {
            }
            column(RecordNum; RecordNum)
            {
            }
            column(Post_Dated_Check_Line_2_Comment; Comment)
            {
            }
            column(CheckCount; CheckCount)
            {
            }
            column(Post_Dated_Checks_Acknowledgement_ReceiptCaption; Post_Dated_Checks_Acknowledgement_ReceiptCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Post_Dated_Check_Line_2_AmountCaption; FieldCaption(Amount))
            {
            }
            column(Post_Dated_Check_Line_2__Check_Date_Caption; Post_Dated_Check_Line_2__Check_Date_CaptionLbl)
            {
            }
            column(Post_Dated_Check_Line_2__Check_No__Caption; FieldCaption("Check No."))
            {
            }
            column(Post_Dated_Check_Line_2__Applies_to_Doc__Type_Caption; FieldCaption("Applies-to Doc. Type"))
            {
            }
            column(Post_Dated_Check_Line_2__Applies_to_Doc__No__Caption; FieldCaption("Applies-to Doc. No."))
            {
            }
            column(Comments_Caption; Comments_CaptionLbl)
            {
            }
            column(Signature_over_the_Printed_NameCaption; Signature_over_the_Printed_NameCaptionLbl)
            {
            }
            column(Total_No__of_Checks_Caption; Total_No__of_Checks_CaptionLbl)
            {
            }
            column(Received_By_Caption; Received_By_CaptionLbl)
            {
            }
            column(Post_Dated_Check_Line_2_Template_Name; "Template Name")
            {
            }
            column(Post_Dated_Check_Line_2_Batch_Name; "Batch Name")
            {
            }
            column(Post_Dated_Check_Line_2_Account_Type; "Account Type")
            {
            }
            column(Post_Dated_Check_Line_2_Account_No_; "Account No.")
            {
            }
            column(Post_Dated_Check_Line_2_Line_Number; "Line Number")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if "Post Dated Check Line 2"."Check Date" <= WorkDate then
                    Marked := 'BANK'
                else
                    Marked := '';
                if "Currency Code" <> '' then
                    CurrencyCode := "Currency Code"
                else begin
                    GLSetup.Get;
                    CurrencyCode := GLSetup."LCY Code";
                end;
                RecordNum += 1;
                //if ISSERVICETIER then begin
                if "Post Dated Check Line 2"."Account Type" = "Post Dated Check Line 2"."account type"::Customer then begin
                    Title := 'Customer Name';
                    if Cust.Get("Post Dated Check Line 2"."Account No.") then
                        FormatAddr.Customer(Addr, Cust);
                end else
                    if "Post Dated Check Line 2"."Account Type" = "Post Dated Check Line 2"."account type"::Vendor then begin
                        Title := 'Vendor Name';
                        if Vend.Get("Post Dated Check Line 2"."Account No.") then
                            FormatAddr.Vendor(Addr, Vend);
                    end;
                //end;
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FieldNo("Check Date");
                CheckCount := "Post Dated Check Line 2".Count;
                RecordNum := 0;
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
        Text1500000: label 'Total for ';
        Text1500001: label 'Report Total';
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Marked: Text[10];
        CurrencyCode: Code[3];
        Addr: array[8] of Text[50];
        FormatAddr: Codeunit "Format Address";
        Cust: Record Customer;
        Vend: Record Vendor;
        GLSetup: Record "General Ledger Setup";
        Title: Text[30];
        CheckCount: Integer;
        RecordNum: Integer;
        Post_Dated_Checks_Acknowledgement_ReceiptCaptionLbl: label 'Post Dated Checks Acknowledgement Receipt';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        Post_Dated_Check_Line_2__Check_Date_CaptionLbl: label 'Check Date';
        Comments_CaptionLbl: label 'Comments:';
        Signature_over_the_Printed_NameCaptionLbl: label 'Signature over the Printed Name';
        Total_No__of_Checks_CaptionLbl: label 'Total No. of Checks:';
        Received_By_CaptionLbl: label 'Received By:';
}

