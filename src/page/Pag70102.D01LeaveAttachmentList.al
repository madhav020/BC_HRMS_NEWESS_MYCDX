namespace Madhav_Payrollextended.Madhav_Payrollextended;

page 70102 "D01 Leave Attachment List"
{
    PageType = ListPart;
    SourceTable = "D01 Leave Attachment";
    Caption = 'Attachments';
    ApplicationArea = All;
    UsageCategory = None;

    // InsertAllowed = true;
    // ModifyAllowed = true;
    // DeleteAllowed = true;

    layout
    {
        area(Content)
        {
            repeater(Attachments)
            {
                field(Filename; Rec.Filename)
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                    ToolTip = 'Specifies the attachment filename.';
                }

                field("Content Type"; Rec."Content Type")
                {
                    ApplicationArea = All;
                    Caption = 'Content Type';
                }

                field("File Size Bytes"; Rec."File Size Bytes")
                {
                    ApplicationArea = All;
                    Caption = 'File Size (Bytes)';
                }

                field("Blob Path"; Rec."Blob Path")
                {
                    ApplicationArea = All;
                    Caption = 'Blob Path';
                }

                field("E-Tag"; Rec."E-Tag")
                {
                    ApplicationArea = All;
                    Caption = 'E-Tag';
                }
            }
        }
    }
}
