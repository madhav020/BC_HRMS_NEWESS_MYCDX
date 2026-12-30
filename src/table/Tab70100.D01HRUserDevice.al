table 70100 "D01 HR User Device"
{
    Caption = 'D01 HR User Device ';
    fields
    {
        field(1; "ID"; Integer)
        {
            Caption='Line No.';
            AutoIncrement = true;
        }
        field(2; "D01 Employee No."; Code[20])
        {
            Caption='Employee No.';
            TableRelation = "D01 HR Employee"."D01 No.";
        }
        field(3; "D01 Employee ID"; Code[20])
        {
            Caption='Employee ID';
            TableRelation = "D01 HR Employee"."D01 Employee ID";
        }
        field(4; "D01 Device ID"; Text[200]) { Caption = 'Device ID'; }
        field(5; "D01 Device Name"; Text[200]) { Caption = 'Device Name'; }
        field(6; "D01 FCM Token"; Text[250]) { Caption = 'FCM Token'; }
        // field(7; "D01 IP Address"; Text[50]) { Caption = 'IP Address'; }
        field(8; "D01 Last Login At"; DateTime) { Caption = 'Last Login At'; }
    }
    keys
    {
        key(Key1; "ID")
        {

        }
        key(Key2; "D01 Employee No.")
        {
           
        }
    }
}