pageextension 70101 "HR Employee EXT" extends "D01 HR Employee"
{
    layout
    {
        addafter("D01 Confirmation Date")
        {
            field("D01_ESS_Attendance";Rec."D01 ESS Appli.")
            {
                ApplicationArea = All;
                visible = false;
            }
        }
        // addafter("D01 Designation")
        // {
        //     field("D01 Designation Description"; Rec."D01 Designation Description")
        //     {
        //         ApplicationArea = All;
        //         visible = false;
        //     }

        // }
        
    }   
}
