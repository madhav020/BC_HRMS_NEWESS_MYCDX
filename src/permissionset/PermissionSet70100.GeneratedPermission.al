namespace Madhav_PS;

using Madhav_Payrollextended.Madhav_Payrollextended;

permissionset 70100 GeneratedPermission
{
    Assignable = true;
    Permissions = tabledata "D01 HR User Device"=RIMD,
        table "D01 HR User Device"=X,
        codeunit "D01 Api Helper"=X,
        codeunit "WebMobile Ess Api"=X,
        tabledata "D01 Support Contact Setup"=RIMD,
        table "D01 Support Contact Setup"=X,
        page "D01 Support Contact Setup"=X,
        page "D01 User Device List"=X,
        tabledata "D01 Leave Attachment"=RIMD,
        table "D01 Leave Attachment"=X,
        page "D01 Leave Attachment List"=X,
        tabledata "D01 Announcement Setup"=RIMD,
        table "D01 Announcement Setup"=X,
        page "D01 Announcement Setup"=X;
}