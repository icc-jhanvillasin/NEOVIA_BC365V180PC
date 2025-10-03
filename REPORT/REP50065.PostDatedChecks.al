Report 50065 "Post Dated Checks"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Post Dated Checks.rdlc';
    Caption = 'Post Dated Checks';

    dataset
    {
        dataitem("Post Dated Check Line 2"; "Post Dated Check Line")
        {
            DataItemTableView = sorting("Check Date");
            RequestFilterFields = "Check Date", "Account No.";
            column(ReportForNavId_4030; 4030)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(ReportFilter; ReportFilter)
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
            column(Post_Dated_Check_Line_2__Account_Type_; "Account Type")
            {
            }
            column(Marked; Marked)
            {
            }
            column(Post_Dated_Check_Line_2__Check_Date_; Format("Check Date"))
            {
            }
            column(Post_Dated_Check_Line_2__Account_No__; "Account No.")
            {
            }
            column(Post_Dated_Check_Line_2_Description; Description)
            {
            }
            column(Post_Dated_Check_Line_2__Check_No__; "Check No.")
            {
            }
            column(Post_Dated_Check_Line_2__Currency_Code_; "Currency Code")
            {
            }
            column(Post_Dated_Check_Line_2_Amount; Amount)
            {
            }
            column(Post_Dated_Check_Line_2__Amount__LCY__; "Amount (LCY)")
            {
            }
            column(Post_Dated_Check_Line_2__Date_Received_; Format("Date Received"))
            {
            }
            column(Post_Dated_Check_Line_2__Replacement_Check_; Format("Replacement Check"))
            {
            }
            column(Post_Dated_Check_Line_2_Comment; Comment)
            {
            }
            column(TotalFor___FIELDCAPTION__Check_Date__; TotalFor + FieldCaption("Check Date"))
            {
            }
            column(Post_Dated_Check_Line_2_Amount_Control1500030; Amount)
            {
            }
            column(myCheck_Date; "Post Dated Check Line 2".FieldNo("Check Date"))
            {
            }
            column(myflag; flag)
            {
            }
            column(Post_Dated_Check_Line_2_Amount_Control1500031; Amount)
            {
            }
            column(ReportTotal; ReportTotal)
            {
            }
            column(Post_Dated_ChecksCaption; Post_Dated_ChecksCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Post_Dated_Check_Line_2__Check_Date_Caption; Post_Dated_Check_Line_2__Check_Date_CaptionLbl)
            {
            }
            column(Post_Dated_Check_Line_2__Account_Type_Caption; FieldCaption("Account Type"))
            {
            }
            column(Post_Dated_Check_Line_2__Account_No__Caption; FieldCaption("Account No."))
            {
            }
            column(Post_Dated_Check_Line_2_DescriptionCaption; FieldCaption(Description))
            {
            }
            column(Post_Dated_Check_Line_2__Check_No__Caption; FieldCaption("Check No."))
            {
            }
            column(Post_Dated_Check_Line_2__Currency_Code_Caption; FieldCaption("Currency Code"))
            {
            }
            column(Post_Dated_Check_Line_2_AmountCaption; FieldCaption(Amount))
            {
            }
            column(Post_Dated_Check_Line_2__Amount__LCY__Caption; FieldCaption("Amount (LCY)"))
            {
            }
            column(Post_Dated_Check_Line_2__Date_Received_Caption; Post_Dated_Check_Line_2__Date_Received_CaptionLbl)
            {
            }
            column(Post_Dated_Check_Line_2__Replacement_Check_Caption; Post_Dated_Check_Line_2__Replacement_Check_CaptionLbl)
            {
            }
            column(Post_Dated_Check_Line_2_Template_Name; "Template Name")
            {
            }
            column(Post_Dated_Check_Line_2_Batch_Name; "Batch Name")
            {
            }
            column(Post_Dated_Check_Line_2_Line_Number; "Line Number")
            {
            }
            column(Post_Dated_Check_Line_2_Check_Date; "Check Date")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if "Post Dated Check Line 2"."Check Date" <= WorkDate then
                    Marked := 'BANK'
                else
                    Marked := '';
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FieldNo("Check Date");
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

    trigger OnPreReport()
    begin
        ReportFilter := "Post Dated Check Line 2".GetFilters;
    end;

    var
        ReportFilter: Text[250];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Marked: Text[10];
        TotalFor: label 'Total for ';
        ReportTotal: label 'Report Total';
        flag: Integer;
        Post_Dated_ChecksCaptionLbl: label 'Post Dated Checks';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        Post_Dated_Check_Line_2__Check_Date_CaptionLbl: label 'Check Date';
        Post_Dated_Check_Line_2__Date_Received_CaptionLbl: label 'Date Received';
        Post_Dated_Check_Line_2__Replacement_Check_CaptionLbl: label 'Replacement Check';
}

