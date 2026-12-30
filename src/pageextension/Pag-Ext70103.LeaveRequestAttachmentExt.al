namespace Madhav_Payrollextended.Madhav_Payrollextended;

pageextension 70103 "Leave Request Attachment Ext" extends "D01 HR Leave Request"
{
    layout
    {
        addlast(FactBoxes)
        {
            part(LeaveAttachments; "D01 Leave Attachment List")
            {
                ApplicationArea = All;
                Caption = 'Leave Attachments';
                SubPageLink = "Leave Request No." = field("D01 No.");
            }
        }
    }
}
