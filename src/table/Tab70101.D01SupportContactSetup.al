table 70101 "D01 Support Contact Setup"
{
    Caption = 'Support Contact Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Support Type"; Text[50])
        {
            Caption = 'Support Type';
            NotBlank = true;
        }
        field(3; "Support Email"; Text[100])
        {
            Caption = 'Email';
            ExtendedDatatype = EMail;
        }
        field(4; "Mobile No."; Text[30])
        {
            Caption = 'Mobile No.';
        }
        field(5; "Active"; Boolean)
        {
            Caption = 'Active';
           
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
