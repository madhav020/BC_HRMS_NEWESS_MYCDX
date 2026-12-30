namespace Madhav_Payrollextended.Madhav_Payrollextended;

page 70101 "D01 Support Contact Setup"
{
    PageType = List;
    SourceTable = "D01 Support Contact Setup";
    Caption = 'Support Contact Setup';
    ApplicationArea = All;
    UsageCategory = Administration;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Support Type"; Rec."Support Type")
                {
                    ApplicationArea = All;
                    Editable = FieldsEditable;
                }

                field("Support Email"; Rec."Support Email")
                {
                    ApplicationArea = All;
                    Editable = FieldsEditable;
                }

                field("Mobile No."; Rec."Mobile No.")
                {
                    ApplicationArea = All;
                    Editable = FieldsEditable;
                }

                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        FieldsEditable: Boolean;

    trigger OnAfterGetRecord()
    begin
        FieldsEditable := not Rec.Active;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        FieldsEditable := not Rec.Active;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        if Rec.Active then
            Error('You cannot delete an active support contact.');

        exit(true);
    end;
}