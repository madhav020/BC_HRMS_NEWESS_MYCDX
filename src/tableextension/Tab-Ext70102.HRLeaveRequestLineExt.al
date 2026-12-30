namespace Madhav_Payrollextended.Madhav_Payrollextended;

tableextension 70102 "HR Leave Request Line Ext" extends "D01 HR Leave Request Line"
{
    fields
    {
        field(26; "D01 Reporting Manager"; Code[20])
        {
            Caption = 'Reporting Manager';
            FieldClass = FlowField;
            CalcFormula = lookup("D01 HR Leave Request"."D01 Reporting Manager" where("D01 Document Type" = filter(Request), "D01 No." = field("D01 Document No.")));
            Editable = false;
        }
         field(27; "D01 Status"; enum "D01 HR Leave Request Status")
        {
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("D01 HR Leave Request"."D01 Status" where("D01 Document Type" = filter(Request), "D01 No." = field("D01 Document No.")));
            Editable = false;
        }
        field(28; "D01 Employee Department"; code[20])
        {
            Caption = 'Employee Department';
            FieldClass = FlowField;
            CalcFormula = lookup("D01 HR Leave Request"."D01 Employee Department" where("D01 Document Type" = filter(Request), "D01 No." = field("D01 Document No.")));
            Editable = false;
        }
        field(29; "D01 Employee Designation"; code[20])
        {
            Caption = 'Employee Designation';
    
            FieldClass = FlowField;
            CalcFormula = lookup("D01 HR Leave Request"."D01 Employee Designation" where("D01 Document Type" = filter(Request), "D01 No." = field("D01 Document No.")));
            Editable = false;
        }
        field(30; "D01 Reason"; Text[50])
        {
            Caption = 'Reason';
            FieldClass = FlowField;
            CalcFormula = lookup("D01 HR Leave Request"."D01 Reason" where("D01 Document Type" = filter(Request), "D01 No." = field("D01 Document No.")));
            Editable = false;
        }
    }
}
