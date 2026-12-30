pageextension 70100 "D01 HR Employee List Ext" extends "D01 HR Employee"
{
    actions
    {
        addafter("Scheduled Training")
        {
            action("User Login Devices")
            {
                ApplicationArea = All;
                Caption = 'User Devices';
                Promoted = true;
                PromotedCategory = Process;
                Image = View;

                trigger OnAction()
                var
                    UserDevice: Record "D01 HR User Device";
                begin
                    UserDevice.SetRange("D01 Employee No.", Rec."D01 No.");
                    Page.Run(Page::"D01 User Device List", UserDevice);
                end;
            }
        }
    }
}
