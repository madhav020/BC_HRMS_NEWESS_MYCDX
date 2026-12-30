table 70102 "D01 Leave Attachment"
{
    Caption = 'Leave Attachment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            DataClassification = SystemMetadata;
        }

        field(2; "Leave Request No."; Code[20])
        {
            Caption = 'Leave Request No.';
            TableRelation = "D01 HR Leave Request"."D01 No.";
            DataClassification = CustomerContent;
        }

        field(3; Filename; Text[250])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }

        field(4; "Content Type"; Text[100])
        {
            Caption = 'Content Type';
            DataClassification = CustomerContent;
        }

        field(5; "File Size Bytes"; BigInteger)
        {
            Caption = 'File Size (Bytes)';
            DataClassification = CustomerContent;
        }

        field(6; "Blob Path"; Text[2048])
        {
            Caption = 'Blob Path';
            DataClassification = CustomerContent;
        }

        field(7; "E-Tag"; Text[250])
        {
            Caption = 'E-Tag';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(LeaveRequestKey; "Leave Request No.")
        {
        }
    }
}
