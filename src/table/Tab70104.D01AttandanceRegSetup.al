table 70104 "D01 Attandance Reg. Setup"
{
    Caption = 'D01 Attandance Reg. Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            // AutoIncrement = true;
            // Editable = false;
        }
        field(2; "Regularization Type"; Enum "D01 HRTimesheet RegDType")
        {
            Caption = 'Regularization Type';
            ValuesAllowed = 0, 1, 3, 9;
        }

    }
    keys
    {
        key(PK; "Entry No.", "Regularization Type")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        AttendanceRec: Record "D01 Attandance Reg. Setup";
    begin
        AttendanceRec.Reset();
        AttendanceRec.SetRange("Regularization Type", Rec."Regularization Type");
        if AttendanceRec.FindFirst() then
            Error('This value is Already Taken.');
    end;
}
