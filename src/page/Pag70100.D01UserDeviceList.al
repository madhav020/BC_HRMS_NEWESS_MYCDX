page 70100 "D01 User Device List"
{
    ApplicationArea = All;
    Caption = 'User Login Device List';
    PageType = List;
    SourceTable = "D01 HR User Device";
    
    layout
    {
        area(Content)
        {
            repeater(Group)
            {   field("ID"; Rec.ID) {visible = false;}
                field("Employee No."; Rec."D01 Employee No.") {Editable = false; }
                // field("Employee ID"; Rec."D01 Employee ID") {Editable = false; }
                field("Device ID"; Rec."D01 Device ID") {Editable = false; }
                field("Device Name"; Rec."D01 Device Name") {Editable = false; }
                field("FCM Token"; Rec."D01 FCM Token") {Editable = false; }
                // field("IP Address"; Rec."D01 IP Address") {Editable = false; }
                field("Last Login At"; Rec."D01 Last Login At") {Editable = false; }
            }
        }
    }

}

