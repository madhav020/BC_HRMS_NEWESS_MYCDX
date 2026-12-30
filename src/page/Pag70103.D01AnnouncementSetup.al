namespace Madhav_Payrollextended.Madhav_Payrollextended;

page 70103 "D01 Announcement Setup"
{
    ApplicationArea = All;
    Caption = 'Announcement Setup';
    PageType = List;
    DelayedInsert = false;
    SourceTable = "D01 Announcement Setup";
    UsageCategory = Administration;
    RefreshOnActivate = true ;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false ;
                    ToolTip = 'Specifies the unique entry number for the announcement.';
                }
                field(Message; Rec."D01 Message")
                {
                    ToolTip = 'Specifies the announcement message text.';
                }
                field("Announcement Date"; Rec."D01 Announcement Date")
                {
                    ToolTip = 'Specifies the date of the announcement.';
                }
            }
        }
    }
}
