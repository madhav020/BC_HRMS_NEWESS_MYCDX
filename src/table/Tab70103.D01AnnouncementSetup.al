table 70103 "D01 Announcement Setup"
{
    Caption = 'D01 Announcement Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            Editable = false;
            DataClassification = SystemMetadata;
        }
        field(2; "D01 Message"; Text[2048])
        {
            Caption = 'Announcement Message';
            DataClassification = CustomerContent;
        }
        field(3; "D01 Announcement Date"; Date)
        {
            Caption = 'Date';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

}