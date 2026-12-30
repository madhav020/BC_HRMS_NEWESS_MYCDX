namespace Madhav_Payrollextended.Madhav_Payrollextended;

pageextension 70102 "HR Role Center  Ext" extends "D01 HR Role Center"
{
      actions
    {
        addafter("D01 HR Admin Circular")
        {
            action("D01 Support Contact Setup")
            {
                ApplicationArea = All;
                Caption = 'Support Contact Setup';
                Image = Setup;
                RunObject = page "D01 Support Contact Setup";
            }
        }
        addafter("D01 Support Contact Setup")
        {
            action("D01 HR Announcements")
            {
                ApplicationArea = All;
                Caption = 'HR Announcements';
                Image = Setup;
                RunObject = page "D01 Announcement Setup";
            }
        }
    }
}
