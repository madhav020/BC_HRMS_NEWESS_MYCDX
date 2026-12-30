namespace Madhav_Payrollextended.Madhav_Payrollextended;

page 70104 "D01 Attendance Reg. Setup"
{
    ApplicationArea = All;
    Caption = 'D01 Attendance Reg. Setup';
    PageType = List;
    SourceTable = "D01 Attandance Reg. Setup";
    UsageCategory = Administration;
    
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Regularization Type"; Rec."Regularization Type")
                {
                    ToolTip = 'Specifies the value of the Regularization Type field.', Comment = '%';
                    ApplicationArea = all;
                }
            }
        }
    }
}
