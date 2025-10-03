codeunit 50006 PDCSubscription
{
    [EventSubscriber(ObjectType::Codeunit, 12, 'OnBeforePostGLAcc', '', true, true)]
    local procedure OnBeforePostGLAcc(GenJournalLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry")
    var
        GJL: Record "Gen. Journal Line";
    begin
        if (GJL."Applies-to ID" <> '') and (GJL."Applies-to Doc. No." <> '') then begin
            IF (GJL."Interest Amount" <> 0) THEN
                GJL.VALIDATE(Amount, GJL.Amount - GJL."Interest Amount");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 12, 'OnAfterInitCheckLedgEntry', '', true, true)]
    local procedure OnAfterInitCheckLedgEntry(var CheckLedgerEntry: Record "Check Ledger Entry"; BankAccountLedgerEntry: Record "Bank Account Ledger Entry")
    begin
        CheckLedgerEntry."Interest Amount" := BankAccountLedgerEntry."Interest Amount";
    end;

}