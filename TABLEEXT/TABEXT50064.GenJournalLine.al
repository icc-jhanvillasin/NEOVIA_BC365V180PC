TableExtension 50064 GenJournalLinePDCExt extends "Gen. Journal Line"
{
    fields
    {
        field(50028; "Post Dated Check"; Boolean)
        {
            Caption = 'Post Dated Check';
            DataClassification = ToBeClassified;
        }
        field(50030; "Interest Amount"; Decimal)
        {
            Caption = 'Interest Amount';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Currency Code" = '' then
                    "Interest Amount (LCY)" := "Interest Amount"
                else
                    "Interest Amount (LCY)" := ROUND(
                      CurrExchRate.ExchangeAmtFCYToLCY(
                        "Posting Date", "Currency Code",
                        "Interest Amount", "Currency Factor"));
            end;
        }
        field(50031; "Interest Amount (LCY)"; Decimal)
        {
            Caption = 'Interest Amount (LCY)';
            DataClassification = ToBeClassified;
        }
    }
    trigger OnAfterInsert()
    var
        ShortDim1Code: Code[20];
        ShortDim2Code: Code[20];
    begin
        if not "Post Dated Check" then begin
            "Check Printed" := false;
            ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
        end else begin
            "Check Printed" := true;
            ShortDim1Code := '';
            ShortDim2Code := '';
            ValidateShortcutDimCode(1, ShortDim1Code);
            ValidateShortcutDimCode(2, ShortDim2Code);
        end;
        ;
    end;
}

