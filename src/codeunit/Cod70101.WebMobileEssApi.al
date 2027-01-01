codeunit 70101 "WebMobile Ess Api"
{
    procedure LoginUser(LoginId: Text; Password: Text; DeviceId: Text; DeviceName: Text): Text
    var
        Employee: Record "D01 HR Employee";
    begin

        if not FindEmployee(Employee, LoginId) then
            exit(GetErrorResponse('User not found'));


        if Employee."D01 Employee Password" <> Password then
            exit(GetErrorResponse('Invalid password'));

        StoreUserDevice(Employee."D01 No.", Employee."D01 Employee ID", DeviceId, DeviceName);

        exit(GetSuccessResponse(Employee));
    end;

    // local procedure FindEmployee(var Employee: Record "D01 HR Employee"; LoginId: Text): Boolean
    // var
    //     CleanLoginId: Text;
    //     CleanMobile: Text;
    // begin

    //     CleanLoginId := NormalizeMobile(LoginId);
    //     Employee.Reset();
    //     Employee.SetRange("D01 No.", LoginId);
    //     if Employee.FindFirst() then
    //         exit(true);

    //     Employee.Reset();
    //     if Employee.FindSet() then begin
    //         repeat
    //             CleanMobile := NormalizeMobile(Employee."D01 Mobile Phone No.");

    //             if CleanMobile = CleanLoginId then
    //                 exit(true);
    //         until Employee.Next() = 0;
    //     end;

    //     Employee.Reset();
    //     Employee.SetRange("D01 E-Mail", LoginId);
    //     if Employee.FindFirst() then
    //         exit(true);

    //     exit(false);
    // end;

    local procedure FindEmployee(
        var Employee: Record "D01 HR Employee";
        LoginId: Text
    ): Boolean
    var
        CleanLoginId: Text;
        CleanMobile: Text;
    begin

        if StrLen(LoginId) <= MaxStrLen(Employee."D01 No.") then begin
            Employee.Reset();
            Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
            Employee.SetRange("D01 No.", LoginId);

            if Employee.FindFirst() then
                exit(true);
        end;

        Employee.Reset();
        Employee.SetRange("D01 E-Mail", LoginId);
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);

        if Employee.FindFirst() then
            exit(true);

        CleanLoginId := NormalizeMobile(LoginId);

        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);

        if Employee.FindSet() then
            repeat
                CleanMobile := NormalizeMobile(
                    Employee."D01 Mobile Phone No.");

                if (CleanMobile <> '') and
                   (CleanMobile = CleanLoginId)
                then
                    exit(true);
            until Employee.Next() = 0;

        exit(false);
    end;


    local procedure GetSuccessResponse(Employee: Record "D01 HR Employee"): Text
    var
        JsonObj: JsonObject;
        JsonText: Text;
        EmployeeObj: JsonObject;
        Department: Record "D01 HR Departments";
        ReportingManager: Record "D01 HR Employee";
        ApprovingManager: Record "D01 HR Employee";
    begin
        JsonObj.Add('success', true);
        JsonObj.Add('message', 'Login successful');
        EmployeeObj.Add('EmployeeID', Employee."D01 No.");
        EmployeeObj.Add('FirstName', Employee."D01 First Name");
        EmployeeObj.Add('MiddleName', Employee."D01 Middle Name");
        EmployeeObj.Add('LastName', Employee."D01 Last Name");
        EmployeeObj.Add('EmployeeName', Employee."D01 Full Name");
        EmployeeObj.Add('Email', Employee."D01 E-Mail");
        EmployeeObj.Add('Company Email', Employee."D01 Company E-Mail");
        EmployeeObj.Add('Mobile Phone No.', Employee."D01 Mobile Phone No.");
        EmployeeObj.Add('Phone No.', Employee."D01 Phone No.");
        EmployeeObj.Add('Emergency Phone No.', Employee."D01 Emergency Phone No.");
        EmployeeObj.Add('PresentAddress', Employee."D01 Address");
        EmployeeObj.Add('PresentAddress2', Employee."D01 Address 2");
        EmployeeObj.Add('PermentAddress', Employee."D01 Present  Address");
        EmployeeObj.Add('PermentAddress2', Employee."D01 Present  Address 2");
        EmployeeObj.Add('Country Code', Employee."D01 Country Code");
        EmployeeObj.Add('Post Code/City', Employee."D01 Post Code");
        EmployeeObj.Add('City', Employee."D01 City");
        EmployeeObj.Add('State Code', Employee."D01 State Code");
        EmployeeObj.Add('Employee Status', format(Employee."D01 Employee Status"));
        EmployeeObj.Add('Employment Date', Employee."D01 Employment Date");
        EmployeeObj.Add('Conformation Date', Employee."D01 Confirmation Date");
        EmployeeObj.Add('Base Location', Employee."D01 Base Location");
        EmployeeObj.Add('Current Location', Employee."D01 Current Location");
        EmployeeObj.Add('Department Code', Employee."D01 Global Dimension 1 Code");
        EmployeeObj.Add('Department', Employee."D01 Department");
        if Department.Get(Employee."D01 Department") then
            EmployeeObj.Add('Department Description', Department."D01 Description")
        else
            EmployeeObj.Add('Department Description', '');
        EmployeeObj.Add('Sub Department', Employee."D01 Sub Department");
        if Department.Get(Employee."D01 Sub Department") then
            EmployeeObj.Add('Sub Department Description', Department."D01 Description")
        else
            EmployeeObj.Add('Sub Department Description', '');
        EmployeeObj.Add('Job Title', Employee."D01 Job Title");
        EmployeeObj.Add('Status', Format(Employee."D01 Status"));
        EmployeeObj.Add('Designation', Employee."D01 Designation");
        EmployeeObj.Add('Reporting Manager', Employee."D01 Reporting Manager");
        if ReportingManager.Get(Employee."D01 Reporting Manager") then
            EmployeeObj.Add('Reporting Manager Name', ReportingManager."D01 Full Name")
        else
            EmployeeObj.Add('Reporting Manager Name', '');
        EmployeeObj.Add('Approving Manager', Employee."D01 Approving Manager");
        if ApprovingManager.Get(Employee."D01 Approving Manager") then
            EmployeeObj.Add('Approving Manager Name', ApprovingManager."D01 Full Name")
        else
            EmployeeObj.Add('Approving Manager Name', '');
        EmployeeObj.Add('Employee Type', format(Employee."D01 Employee Type"));
        EmployeeObj.Add('Highest Qualification', Employee."D01 Highest Qualification");
        EmployeeObj.Add('Father Name', Employee."D01 Father Name");
        EmployeeObj.Add('Father Occupation', Employee."D01 Father Occupation");
        EmployeeObj.Add('Mother Name', Employee."D01 Mother Name");
        EmployeeObj.Add('Gender', Format(Employee."D01 Gender"));
        EmployeeObj.Add('Birth Date', Employee."D01 Birth Date");
        EmployeeObj.Add('Age', Employee."D01 Age");
        EmployeeObj.Add('Marital Status', Format(Employee."D01 Martial status"));
        EmployeeObj.Add('Spouse Name', Employee."D01 Spouse Name");
        EmployeeObj.Add('Blood Group', Format(Employee."D01 Blood Group"));
        EmployeeObj.Add('Notice Period', Format(Employee."D01 Notice Period"));
        EmployeeObj.Add('Bank Name', Employee."D01 Bank Name");
        EmployeeObj.Add('Bank Branch', Employee."D01 Bank Branch");
        EmployeeObj.Add('Bank IFSC No.', Employee."D01 Bank IFSC No.");
        EmployeeObj.Add('Aadhar Card Number', Employee."D01 Bank Account No.");
        EmployeeObj.Add('PAN Number', Employee."D01 Aadhaar Card No.");
        EmployeeObj.Add('UAN Number', Employee."D01 UAN No");
        EmployeeObj.Add('PF number', Employee."D01 PF No.");
        EmployeeObj.Add('ESIC Number', Employee."D01 ESI No.");

        JsonObj.Add('employee', EmployeeObj);

        JsonObj.WriteTo(JsonText);
        exit(JsonText);
    end;


    local procedure GetErrorResponse(ErrorMsg: Text): Text
    var
        JsonObj: JsonObject;
        JsonText: Text;
    begin
        JsonObj.Add('success', false);
        JsonObj.Add('message', ErrorMsg);

        JsonObj.WriteTo(JsonText);
        exit(JsonText);
    end;

    local procedure NormalizeMobile(MobileNo: Text): Text
    begin

        MobileNo := DelChr(MobileNo, '=', ' +');
        if CopyStr(MobileNo, 1, 2) = '91' then
            MobileNo := CopyStr(MobileNo, 3);

        exit(MobileNo);
    end;

    local procedure StoreUserDevice(EmpNo: Code[20]; EmpID: Code[50]; DeviceId: Text; DeviceName: Text)
    var
        UserDevice: Record "D01 HR User Device";

    begin
        UserDevice.Reset();
        UserDevice.SetRange("D01 Employee No.", EmpNo);
        UserDevice.SetRange("D01 Device ID", DeviceId);
        UserDevice.SetRange("D01 Employee ID", EmpID);



        if UserDevice.FindFirst() then begin

            // UserDevice."D01 IP Address" := IpAddress;
            UserDevice."D01 Device Name" := DeviceName;
            UserDevice."D01 Last Login At" := CurrentDateTime;
            UserDevice.Modify();
        end else begin

            UserDevice.Init();
            UserDevice."D01 Employee No." := EmpNo;
            UserDevice."D01 Employee ID" := EmpID;
            UserDevice."D01 Device ID" := DeviceId;
            // UserDevice."D01 IP Address" := IpAddress;
            UserDevice."D01 Last Login At" := CurrentDateTime;
            UserDevice.Insert();
        end;
    end;

    procedure SaveFCMToken(EmpNo: Code[20]; DeviceId: Text; FCMToken: Text): Text
    var
        UserDevice: Record "D01 HR User Device";
        JsonObj: JsonObject;
        JsonText: Text;
    begin

        UserDevice.Reset();
        UserDevice.SetRange("D01 Employee No.", EmpNo);
        UserDevice.SetRange("D01 Device ID", DeviceId);

        if UserDevice.FindFirst() then begin
            UserDevice."D01 FCM Token" := FCMToken;
            UserDevice.Modify();

            JsonObj.Add('success', true);
            JsonObj.Add('message', 'FCM Token updated successfully');
        end else begin

            JsonObj.Add('success', false);
            JsonObj.Add('message', 'Device not found. Please login first.');
        end;

        JsonObj.WriteTo(JsonText);
        exit(JsonText);
    end;

    procedure GetEmployeeByEmail(email: Text): Text
    var
        Employee: Record "D01 HR Employee";
        EmployeeObj: JsonObject;
        DataToken: JsonToken;
        Apihelper: Codeunit "D01 Api Helper";
        Department: Record "D01 HR Departments";
        ReportingManager: Record "D01 HR Employee";
        ApprovingManager: Record "D01 HR Employee";
    begin

        // Validate email
        if email = '' then
            exit(Apihelper.CreateResponse(false, 'Email parameter cannot be blank.', '', DataToken));

        // Find employee by Email
        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        Employee.SetRange("D01 E-Mail", email);

        if not Employee.FindFirst() then
            exit(Apihelper.CreateResponse(false, 'Employee is not Found.', '', DataToken));

        // Prepare employee data
        EmployeeObj.Add('EmployeeID', Employee."D01 No.");
        EmployeeObj.Add('FirstName', Employee."D01 First Name");
        EmployeeObj.Add('MiddleName', Employee."D01 Middle Name");
        EmployeeObj.Add('LastName', Employee."D01 Last Name");
        EmployeeObj.Add('EmployeeName', Employee."D01 Full Name");
        EmployeeObj.Add('Email', Employee."D01 E-Mail");
        EmployeeObj.Add('Company Email', Employee."D01 Company E-Mail");
        EmployeeObj.Add('Mobile Phone No.', Employee."D01 Mobile Phone No.");
        EmployeeObj.Add('Phone No.', Employee."D01 Phone No.");
        EmployeeObj.Add('Emergency Phone No.', Employee."D01 Emergency Phone No.");
        EmployeeObj.Add('PresentAddress', Employee."D01 Address");
        EmployeeObj.Add('PresentAddress2', Employee."D01 Address 2");
        EmployeeObj.Add('PermentAddress', Employee."D01 Present  Address");
        EmployeeObj.Add('PermentAddress2', Employee."D01 Present  Address 2");
        EmployeeObj.Add('Country Code', Employee."D01 Country Code");
        EmployeeObj.Add('Post Code/City', Employee."D01 Post Code");
        EmployeeObj.Add('City', Employee."D01 City");
        EmployeeObj.Add('State Code', Employee."D01 State Code");
        EmployeeObj.Add('Employee Status', format(Employee."D01 Employee Status"));
        EmployeeObj.Add('Employment Date', Employee."D01 Employment Date");
        EmployeeObj.Add('Conformation Date', Employee."D01 Confirmation Date");
        EmployeeObj.Add('Base Location', Employee."D01 Base Location");
        EmployeeObj.Add('Current Location', Employee."D01 Current Location");
        EmployeeObj.Add('Department Code', Employee."D01 Global Dimension 1 Code");
        EmployeeObj.Add('Department', Employee."D01 Department");
        if Department.Get(Employee."D01 Department") then
            EmployeeObj.Add('Department Description', Department."D01 Description")
        else
            EmployeeObj.Add('Department Description', '');
        EmployeeObj.Add('Sub Department', Employee."D01 Sub Department");
        if Department.Get(Employee."D01 Sub Department") then
            EmployeeObj.Add('Sub Department Description', Department."D01 Description")
        else
            EmployeeObj.Add('Sub Department Description', '');
        EmployeeObj.Add('Job Title', Employee."D01 Job Title");
        EmployeeObj.Add('Status', Format(Employee."D01 Status"));
        EmployeeObj.Add('Designation', Employee."D01 Designation");
        EmployeeObj.Add('Reporting Manager', Employee."D01 Reporting Manager");
        if ReportingManager.Get(Employee."D01 Reporting Manager") then
            EmployeeObj.Add('Reporting Manager Name', ReportingManager."D01 Full Name")
        else
            EmployeeObj.Add('Reporting Manager Name', '');
        EmployeeObj.Add('Approving Manager', Employee."D01 Approving Manager");
        if ApprovingManager.Get(Employee."D01 Approving Manager") then
            EmployeeObj.Add('Approving Manager Name', ApprovingManager."D01 Full Name")
        else
            EmployeeObj.Add('Approving Manager Name', '');
        EmployeeObj.Add('Employee Type', format(Employee."D01 Employee Type"));
        EmployeeObj.Add('Highest Qualification', Employee."D01 Highest Qualification");
        EmployeeObj.Add('Father Name', Employee."D01 Father Name");
        EmployeeObj.Add('Father Occupation', Employee."D01 Father Occupation");
        EmployeeObj.Add('Mother Name', Employee."D01 Mother Name");
        EmployeeObj.Add('Gender', Format(Employee."D01 Gender"));
        EmployeeObj.Add('Birth Date', Employee."D01 Birth Date");
        EmployeeObj.Add('Age', Employee."D01 Age");
        EmployeeObj.Add('Marital Status', Format(Employee."D01 Martial status"));
        EmployeeObj.Add('Spouse Name', Employee."D01 Spouse Name");
        EmployeeObj.Add('Blood Group', Format(Employee."D01 Blood Group"));
        EmployeeObj.Add('Notice Period', Format(Employee."D01 Notice Period"));
        EmployeeObj.Add('Bank Name', Employee."D01 Bank Name");
        EmployeeObj.Add('Bank Branch', Employee."D01 Bank Branch");
        EmployeeObj.Add('Bank IFSC No.', Employee."D01 Bank IFSC No.");
        EmployeeObj.Add('Aadhar Card Number', Employee."D01 Bank Account No.");
        EmployeeObj.Add('PAN Number', Employee."D01 Aadhaar Card No.");
        EmployeeObj.Add('UAN Number', Employee."D01 UAN No");
        EmployeeObj.Add('PF number', Employee."D01 PF No.");
        EmployeeObj.Add('ESIC Number', Employee."D01 ESI No.");


        // Convert object to token
        DataToken := EmployeeObj.AsToken();

        // Return response
        exit(Apihelper.CreateResponse(true, 'Employee is Found.', 'data', DataToken));
    end;

    procedure GetLeaveBalance(EmpNo: Code[20]): Text
    var
        LeaveRec: Record "D01 HR Employee Leave";
        // JsonObj: JsonObject;
        LeaveArray: JsonArray;
        LeaveItem: JsonObject;
        // JsonText: Text;
        ApiHelper: Codeunit "D01 Api Helper";
        DataToken: JsonToken;
        HRLeaves: Record "D01 HR Leave";


    begin
        LeaveRec.Reset();
        LeaveRec.SetRange("D01 Employee No.", EmpNo);

        if LeaveRec.FindSet() then begin
            repeat
                Clear(LeaveItem);
                LeaveRec.CalcFields("D01 Balance");
                Clear(LeaveItem);
                LeaveItem.Add('leaveCode', LeaveRec."D01 Leave Code");
                // LeaveItem.Add('LeaveName', LeaveRec."D01 Leave Name");
                if HRLeaves.Get(LeaveRec."D01 Leave Code") then
                    LeaveItem.Add('leaveDescription', HRLeaves."D01 Description")
                else
                    LeaveItem.Add('leaveDescription', '');
                LeaveItem.Add('leaveBalance', LeaveRec."D01 Balance");

                LeaveArray.Add(LeaveItem);
            until LeaveRec.Next() = 0;

            // JsonObj.Add('success', 'true');
            // JsonObj.Add('meassage','Leave balance fetched successfully');
            // JsonObj.Add('LeaveBalances', LeaveArray);
            // Convert JsonArray to JsonToken
            DataToken := LeaveArray.AsToken();

            exit(ApiHelper.SuccessResponse(
                'Leave balance fetched successfully',
                DataToken
            ));

        end else begin
            // JsonObj.Add('success', 'false');
            // JsonObj.Add('message', 'No leave records found');
            exit(ApiHelper.ErrorResponse(
               'No leave records found'
           ));

        end;
        // JsonObj.WriteTo(JsonText);
        // exit(JsonText);
    end;

    procedure GetLeaveRequest(EmployeeNo: Code[20]) ResponseText: Text
    var
        LeaveHeader: Record "D01 HR Leave Request";
        LeaveLine: Record "D01 HR Leave Request Line";
        Leavedes: Record "D01 HR Leave";

        LeaveAttachment: Record "D01 Leave Attachment";
        LeaveLineDetail: Record "D01 HR Leave Request Line Det.";

        LeaveArray: JsonArray;
        LeaveObj: JsonObject;
        LeaveDateObj: JsonObject;
        LeaveDatesArray: JsonArray;

        AppliedLeavesArray: JsonArray;
        AppliedLeaveObj: JsonObject;

        AttachmentsArray: JsonArray;
        AttachmentObj: JsonObject;

        ApiHelper: Codeunit "D01 Api Helper";
        DataToken: JsonToken;
    begin
        LeaveHeader.Reset();
        LeaveHeader.SetRange("D01 Employee No.", EmployeeNo);

        if LeaveHeader.FindSet() then begin
            repeat
                Clear(LeaveObj);
                Clear(AppliedLeavesArray);
                Clear(AttachmentsArray);

                LeaveObj.Add('No', LeaveHeader."D01 No.");
                LeaveObj.Add('Status', Format(LeaveHeader."D01 Status"));
                LeaveObj.Add('DocumentDate', LeaveHeader."D01 Document Date");
                LeaveObj.Add('reason', LeaveHeader."D01 Reason");

                LeaveHeader.CalcFields("D01 Total Leave");
                LeaveObj.Add('TotalLeave', LeaveHeader."D01 Total Leave");

                LeaveLine.Reset();
                LeaveLine.SetRange("D01 Document No.", LeaveHeader."D01 No.");

                if LeaveLine.FindSet() then
                    repeat
                        Clear(AppliedLeaveObj);

                        LeaveLine.CalcFields("D01 Leave");

                        AppliedLeaveObj.Add('LeaveCode', LeaveLine."D01 Leave Code");

                        if Leavedes.Get(LeaveLine."D01 Leave Code") then
                            AppliedLeaveObj.Add('Description', Leavedes."D01 Description")
                        else
                            AppliedLeaveObj.Add('Description', '');

                        AppliedLeaveObj.Add('StartDate', LeaveLine."D01 Start Date");
                        AppliedLeaveObj.Add('EndDate', LeaveLine."D01 End Date");
                        AppliedLeaveObj.Add('Leave', LeaveLine."D01 Leave");

                        LeaveLineDetail.Reset();
                        LeaveLineDetail.SetRange("D01 Document Type", LeaveLine."D01 Document Type");
                        LeaveLineDetail.SetRange("D01 Document No.", LeaveLine."D01 Document No.");
                        LeaveLineDetail.SetRange("D01 Document Line No.", LeaveLine."D01 Line No.");

                        if LeaveLineDetail.FindSet() then
                            repeat
                                Clear(LeaveDateObj);

                                LeaveDateObj.Add('Date', LeaveLineDetail."D01 Date");
                                LeaveDateObj.Add('LeaveCode', LeaveLineDetail."D01 Leave Code");
                                LeaveDateObj.Add('Leave', LeaveLineDetail."D01 Leave");
                                LeaveDateObj.Add('HalfDay', Format(LeaveLineDetail."D01 Half Day"));

                                LeaveDatesArray.Add(LeaveDateObj);
                            until LeaveLineDetail.Next() = 0;

                        AppliedLeaveObj.Add('LeaveDates', LeaveDatesArray);

                        AppliedLeavesArray.Add(AppliedLeaveObj);

                    until LeaveLine.Next() = 0;

                LeaveObj.Add('AppliedLeaves', AppliedLeavesArray);

                LeaveAttachment.Reset();
                LeaveAttachment.SetRange("Leave Request No.", LeaveHeader."D01 No.");

                if LeaveAttachment.FindSet() then
                    repeat
                        Clear(AttachmentObj);

                        AttachmentObj.Add('entryNo', LeaveAttachment."Entry No.");
                        AttachmentObj.Add('filename', LeaveAttachment.Filename);
                        AttachmentObj.Add('contentType', LeaveAttachment."Content Type");
                        AttachmentObj.Add('fileSizeBytes', LeaveAttachment."File Size Bytes");
                        AttachmentObj.Add('blobPath', LeaveAttachment."Blob Path");
                        AttachmentObj.Add('eTag', LeaveAttachment."E-Tag");

                        AttachmentsArray.Add(AttachmentObj);
                    until LeaveAttachment.Next() = 0;

                LeaveObj.Add('Attachments', AttachmentsArray);

                LeaveArray.Add(LeaveObj);

            until LeaveHeader.Next() = 0;

            DataToken := LeaveArray.AsToken();
            exit(ApiHelper.SuccessResponse('Leave Request fetched successfully', DataToken));
        end else
            exit(ApiHelper.ErrorResponse('No Leave Request found'));
    end;
    // procedure CreateLeaveRequestWithSendForApproval(
    //     EmployeeNo: Code[20];
    //     LeaveCode: Code[20];
    //     Reason: Text[50];
    //     StartDate: Date;
    //     EndDate: Date;
    //     LeaveDetails: Text): Text
    // var
    //     HRLeaveRequest: Record "D01 HR Leave Request";
    //     ApiHelper: Codeunit "D01 Api Helper";
    //     LeaveDetailsArray: JsonArray;
    //     ResponseObj: JsonObject;
    //     ResponseToken: JsonToken;
    // begin
    //     if LeaveDetails <> '' then
    //         if not LeaveDetailsArray.ReadFrom(LeaveDetails) then
    //             Error('Invalid leaveDetails JSON format.');

    //     if EmployeeNo = '' then
    //         Error('Employee No. must have a value.');
    //     if LeaveCode = '' then
    //         Error('Leave Code must have a value.');
    //     if Reason = '' then
    //         Error('Reason must have a value.');
    //     if StartDate = 0D then
    //         Error('Start Date must have a value.');
    //     if EndDate = 0D then
    //         Error('End Date must have a value.');
    //     if StartDate > EndDate then
    //         Error('Start Date cannot be greater than End Date.');

    //     if ProcessLeaveRequest(EmployeeNo, LeaveCode, Reason, StartDate, EndDate, LeaveDetailsArray) then begin
    //         exit(ApiHelper.CreateResponse(true, 'Leave Request created and sent for approval successfully.', 'data', ResponseToken));
    //     end else begin
    //         RollbackLeaveRequest(HRLeaveRequest."D01 No.");
    //         exit(ApiHelper.CreateResponse(false, GetLastErrorText(), 'data', ResponseToken));
    //     end;
    // end;

    procedure CreateLeaveRequestWithSendForApproval(
        EmployeeNo: Code[20];
        LeaveCode: Code[20];
        Reason: Text[50];
        StartDate: Date;
        EndDate: Date;
        LeaveDetails: Text;
        Attachments: Text): Text
    var
        ApiHelper: Codeunit "D01 Api Helper";
        LeaveDetailsArray: JsonArray;
        AttachmentsArray: JsonArray;
        ResponseObj: JsonObject;
        ResponseToken: JsonToken;
        DocumentNo: Code[20];
        AttachmentErrorResponse: Text;
    begin
        if LeaveDetails <> '' then
            if not LeaveDetailsArray.ReadFrom(LeaveDetails) then
                Error('Invalid leaveDetails JSON format.');

        // NEW: Parse attachment JSON.
        if Attachments <> '' then
            if not AttachmentsArray.ReadFrom(Attachments) then
                Error('Invalid attachment JSON format.');

        if EmployeeNo = '' then
            Error('Employee No. must have a value.');
        if LeaveCode = '' then
            Error('Leave Code must have a value.');
        if Reason = '' then
            Error('Reason must have a value.');
        if StartDate = 0D then
            Error('Start Date must have a value.');
        if EndDate = 0D then
            Error('End Date must have a value.');
        if StartDate > EndDate then
            Error('Start Date cannot be greater than End Date.');

        DocumentNo := CreateLeaveRequestHeader(
            EmployeeNo, LeaveCode, StartDate, EndDate, Reason);

        UpdateLeaveRequestHalfDay(DocumentNo, LeaveDetailsArray);

        if Attachments <> '' then begin
            Clear(AttachmentErrorResponse);

            if not InsertLeaveAttachments(
                DocumentNo,
                AttachmentsArray,
                AttachmentErrorResponse)
            then begin
                RollbackLeaveRequest(DocumentNo);
                exit(AttachmentErrorResponse);
            end;
        end;

        UpdateLeaveReqSendToApproval(DocumentNo);

        Clear(ResponseObj);
        ResponseToken := ResponseObj.AsToken();

        exit(ApiHelper.CreateResponse(true, StrSubstNo('Leave Request %1 created and sent for approval successfully.', DocumentNo), '', ResponseToken));
    end;


    local procedure InsertLeaveAttachments(
        LeaveRequestNo: Code[20];
        AttachmentsArray: JsonArray;
        var ErrorResponse: Text): Boolean
    var
        AttachmentToken: JsonToken;
        AttachmentObject: JsonObject;
        i: Integer;
    begin
        Clear(ErrorResponse);

        for i := 0 to AttachmentsArray.Count() - 1 do begin
            if not AttachmentsArray.Get(i, AttachmentToken) then begin
                ErrorResponse := StrSubstNo(
                    'Unable to read attachment at index %1.',
                    i);
                exit(false);
            end;

            if not AttachmentToken.IsObject() then begin
                ErrorResponse := StrSubstNo(
                    'Attachment at index %1 must be a JSON object.',
                    i);
                exit(false);
            end;

            AttachmentObject := AttachmentToken.AsObject();

            if not InsertLeaveAttachment(
                LeaveRequestNo,
                AttachmentObject,
                ErrorResponse)
            then
                exit(false);
        end;

        exit(true);
    end;

    local procedure InsertLeaveAttachment(
        LeaveRequestNo: Code[20];
        AttachmentObject: JsonObject;
        var ErrorResponse: Text): Boolean
    var
        LeaveAttachment: Record "D01 Leave Attachment";
        ApiHelper: Codeunit "D01 Api Helper";
        ResponseToken: JsonToken;
        FieldToken: JsonToken;
    begin
        Clear(ErrorResponse);
        Clear(ResponseToken);

        LeaveAttachment.Init();

        // Validate Filename
        if not AttachmentObject.Get('filename', FieldToken) then begin
            ErrorResponse := ApiHelper.CreateResponse(
                false,
                'Filename is required.',
                '',
                ResponseToken);
            exit(false);
        end;

        if FieldToken.AsValue().IsNull() or
           (FieldToken.AsValue().AsText() = '')
        then begin
            ErrorResponse := ApiHelper.CreateResponse(
                false,
                'Filename cannot be empty.',
                '',
                ResponseToken);
            exit(false);
        end;

        LeaveAttachment.Filename := CopyStr(
            FieldToken.AsValue().AsText(),
            1,
            MaxStrLen(LeaveAttachment.Filename));

        // Validate Blob Path
        if not AttachmentObject.Get('blobPath', FieldToken) then begin
            ErrorResponse := ApiHelper.CreateResponse(
                false,
                'Blob path is required.',
                '',
                ResponseToken);
            exit(false);
        end;

        if FieldToken.AsValue().IsNull() or
           (FieldToken.AsValue().AsText() = '')
        then begin
            ErrorResponse := ApiHelper.CreateResponse(
                false,
                'Blob path cannot be empty.',
                '',
                ResponseToken);
            exit(false);
        end;

        LeaveAttachment."Blob Path" := CopyStr(
            FieldToken.AsValue().AsText(),
            1,
            MaxStrLen(LeaveAttachment."Blob Path"));

        // Optional Content Type
        if AttachmentObject.Get('contentType', FieldToken) then
            if not FieldToken.AsValue().IsNull() then
                LeaveAttachment."Content Type" := CopyStr(
                    FieldToken.AsValue().AsText(),
                    1,
                    MaxStrLen(LeaveAttachment."Content Type"));

        // Optional File Size
        if AttachmentObject.Get('fileSizeBytes', FieldToken) then
            if not FieldToken.AsValue().IsNull() then
                LeaveAttachment."File Size Bytes" :=
                    FieldToken.AsValue().AsBigInteger();

        // Optional E-Tag
        if AttachmentObject.Get('eTag', FieldToken) then
            if not FieldToken.AsValue().IsNull() then
                LeaveAttachment."E-Tag" := CopyStr(
                    FieldToken.AsValue().AsText(),
                    1,
                    MaxStrLen(LeaveAttachment."E-Tag"));

        // Link attachment to Leave Request
        LeaveAttachment."Leave Request No." := LeaveRequestNo;

        LeaveAttachment.Insert(true);

        exit(true);
    end;

    local procedure ProcessLeaveRequest(
        EmployeeNo: Code[20];
        LeaveCode: Code[20];
        Reason: Text[50];
        StartDate: Date;
        EndDate: Date;
        LeaveDetails: JsonArray): Boolean
    var
        DocumentNo: Code[20];
    begin
        DocumentNo := CreateLeaveRequestHeader(EmployeeNo, LeaveCode, StartDate, EndDate, Reason);
        UpdateLeaveRequestHalfDay(DocumentNo, LeaveDetails);
        UpdateLeaveReqSendToApproval(DocumentNo);
        exit(true);
    end;

    procedure RollbackLeaveRequest(DocumentNo: Code[20])
    var
        LeaveHeader: Record "D01 HR Leave Request";
        LeaveLine: Record "D01 HR Leave Request Line";
        LeaveLineDet: Record "D01 HR Leave Request Line Det.";
    begin
        if DocumentNo = '' then
            exit;

        LeaveLineDet.SetRange("D01 Document No.", DocumentNo);
        LeaveLineDet.DeleteAll(true);

        LeaveLine.SetRange("D01 Document No.", DocumentNo);
        LeaveLine.DeleteAll(true);

        DeleteLeaveAttachments(DocumentNo);

        LeaveHeader.SetRange("D01 No.", DocumentNo);
        if LeaveHeader.FindFirst() then
            LeaveHeader.Delete(true);
    end;


    local procedure DeleteLeaveAttachments(
        LeaveRequestNo: Code[20])
    var
        LeaveAttachment: Record "D01 Leave Attachment";
    begin
        LeaveAttachment.SetRange(
            "Leave Request No.",
            LeaveRequestNo);

        if not LeaveAttachment.IsEmpty() then
            LeaveAttachment.DeleteAll(true);
    end;


    procedure CreateLeaveRequestHeader(
        EmployeeNo: Code[20];
        LeaveCode: Code[20];
        StartDate: Date;
        EndDate: Date;
        Reason: Text[50]): Code[20]
    var
        HRLeaveRequest: Record "D01 HR Leave Request";
        HRLeaveRequestLine: Record "D01 HR Leave Request Line";
        LineNo: Integer;
    begin
        HRLeaveRequest.Init();
        HRLeaveRequest.Validate("D01 Document Type", HRLeaveRequest."D01 Document Type"::Request);
        HRLeaveRequest."D01 No." := '';
        HRLeaveRequest.Insert(true);

        HRLeaveRequest.Validate("D01 Employee No.", EmployeeNo);
        HRLeaveRequest.Validate("D01 Document Date", Today);
        HRLeaveRequest.Validate("D01 Reason", Reason);
        HRLeaveRequest.Modify(true);

        LineNo := 10000;
        HRLeaveRequestLine.Init();
        HRLeaveRequestLine.Validate("D01 Document Type", HRLeaveRequest."D01 Document Type");
        HRLeaveRequestLine.Validate("D01 Document No.", HRLeaveRequest."D01 No.");
        HRLeaveRequestLine."D01 Line No." := LineNo;
        HRLeaveRequestLine.Insert(true);

        HRLeaveRequestLine.Validate("D01 Employee No.", EmployeeNo);
        HRLeaveRequestLine.Validate("D01 Leave Code", LeaveCode);
        HRLeaveRequestLine.Validate("D01 Start Date", StartDate);
        HRLeaveRequestLine.Validate("D01 End Date", EndDate);
        HRLeaveRequestLine.Modify(true);

        exit(HRLeaveRequest."D01 No.");
    end;

    procedure UpdateLeaveRequestHalfDay(DocumentNo: Code[20]; LeaveDetails: JsonArray)
    var
        LeaveReqLine: Record "D01 HR Leave Request Line";
        LeaveReqLineDet: Record "D01 HR Leave Request Line Det.";
        JObject: JsonObject;
        JToken: JsonToken;
        DateToken: JsonToken;
        HalfDayToken: JsonToken;
        LeaveDate: Date;
        HalfDayInt: Integer;
        HalfDay: Enum "D01 HRDaily Timesheet HD";
    begin
        LeaveReqLine.SetRange("D01 Document Type", LeaveReqLine."D01 Document Type"::Request);
        LeaveReqLine.SetRange("D01 Document No.", DocumentNo);
        if not LeaveReqLine.FindFirst() then
            Error('Leave Request Line not found.');

        foreach JToken in LeaveDetails do begin
            JObject := JToken.AsObject();

            if not JObject.Get('date', DateToken) then
                Error('Date is missing in leaveDetails.');
            if not JObject.Get('halfDay', HalfDayToken) then
                Error('HalfDay is missing in leaveDetails.');

            Evaluate(LeaveDate, DateToken.AsValue().AsText());
            HalfDayInt := HalfDayToken.AsValue().AsInteger();

            case HalfDayInt of
                0:
                    HalfDay := HalfDay::" ";
                3:
                    HalfDay := HalfDay::"1st Half Leave";
                6:
                    HalfDay := HalfDay::"2nd Half Leave";
                else
                    Error('Invalid HalfDay value %1. Allowed values are 3 (1st Half Leave), 6 (2nd Half Leave), and 7 (Half Day Presence).', HalfDayInt);
            end;

            LeaveReqLineDet.SetRange("D01 Document Type", LeaveReqLine."D01 Document Type");
            LeaveReqLineDet.SetRange("D01 Document No.", DocumentNo);
            LeaveReqLineDet.SetRange("D01 Document Line No.", LeaveReqLine."D01 Line No.");
            LeaveReqLineDet.SetRange("D01 Date", LeaveDate);
            if not LeaveReqLineDet.FindFirst() then
                Error('Leave detail not found for date %1.', LeaveDate);

            LeaveReqLineDet.Validate("D01 Half Day", HalfDay);
            LeaveReqLineDet.Modify(true);
        end;
    end;

    procedure UpdateLeaveReqSendToApproval(DocumentNo: Code[20])
    var
        HRLeaveRequest: Record "D01 HR Leave Request";
    begin
        HRLeaveRequest.SetRange("D01 Document Type", HRLeaveRequest."D01 Document Type"::Request);
        HRLeaveRequest.SetRange("D01 No.", DocumentNo);
        HRLeaveRequest.SetRange("D01 Status", HRLeaveRequest."D01 Status"::Open);
        if not HRLeaveRequest.FindFirst() then
            Error('Leave Request %1 not found or is not Open.', DocumentNo);

        SendToApproval(HRLeaveRequest);
        HRLeaveRequest.Modify(true);
    end;

    procedure SendToApproval(var HRLeaveRequest: Record "D01 HR Leave Request")
    var
        LeaveRequestMgmt: Codeunit "D01 HR Leave Request Mgmt.";
    begin
        LeaveRequestMgmt.CheckLeaveParameterValidation(HRLeaveRequest);
        HRLeaveRequest.TestField("D01 Reporting Manager");
        HRLeaveRequest.TestField("D01 Reason");
        HRLeaveRequest.CheckAttendanceRegApproval(HRLeaveRequest);
        HRLeaveRequest.Validate("D01 Status", HRLeaveRequest."D01 Status"::"Pending Approval");
        HRLeaveRequest.Modify(true);
        LeaveRequestMgmt.LeaveRequestSendForApproval(HRLeaveRequest);
    end;

    // procedure LeaveWithdraw(LeaveNo: Code[20]): Text
    // var
    //     HRLeaveRequest: Record "D01 HR Leave Request";
    //     HRLeaveReqLine: Record "D01 HR Leave Request Line";
    //     HRLeaveReqDetails: Record "D01 HR Leave Request Line Det.";
    //     DailyTimesheet: Record "D01 HR Daily Timesheet";
    //     HRLeaveLedgerEntry: Record "D01 HR Leave Ledger Entry";
    //     Employee: Record "D01 HR Employee";
    //     TimesheetMgmt: Codeunit "D01 HR Timesheet Management";
    //     HRShift: Record "D01 HR Shift";
    //     HRHolidaysLine: Record "D01 HR Holidays Line";
    //     ApiHelper: Codeunit "D01 Api Helper";
    //     ResponseObj: JsonObject;
    //     DataToken: JsonToken;
    //     EntryNo: Integer;
    //     EmployeeName: Text;
    // begin
    //     if LeaveNo = '' then
    //         exit(ApiHelper.ErrorResponse('Leave No. is required.'));

    //     HRLeaveRequest.Reset();
    //     HRLeaveRequest.SetRange("D01 Document Type", HRLeaveRequest."D01 Document Type"::Request);
    //     HRLeaveRequest.SetRange("D01 No.", LeaveNo);

    //     if not HRLeaveRequest.FindFirst() then
    //         exit(ApiHelper.ErrorResponse('Leave request not found.'));

    //     if HRLeaveRequest."D01 Status" <> HRLeaveRequest."D01 Status"::"Pending Approval" then
    //         exit(ApiHelper.ErrorResponse('Only Pending Approval leave requests can be withdrawn.'));

    //     HRLeaveRequest.TestField("D01 Employee No.");
    //     HRLeaveRequest.TestField("D01 Document Date");

    //     HRLeaveRequest.CalcFields("D01 Total Leave");
    //     if HRLeaveRequest."D01 Total Leave" <= 0 then
    //         exit(ApiHelper.ErrorResponse('Leave request must have at least one leave value.'));

    //     HRLeaveReqLine.Reset();
    //     HRLeaveReqLine.SetRange("D01 Document Type", HRLeaveRequest."D01 Document Type");
    //     HRLeaveReqLine.SetRange("D01 Document No.", HRLeaveRequest."D01 No.");

    //     if HRLeaveReqLine.FindSet() then
    //         repeat
    //             HRLeaveReqLine.TestField("D01 Start Date");
    //             HRLeaveReqLine.TestField("D01 End Date");

    //             HRLeaveReqDetails.Reset();
    //             HRLeaveReqDetails.SetRange("D01 Document Type", HRLeaveReqLine."D01 Document Type");
    //             HRLeaveReqDetails.SetRange("D01 Document No.", HRLeaveReqLine."D01 Document No.");

    //             if HRLeaveReqDetails.FindSet() then
    //                 repeat
    //                     DailyTimesheet.Reset();
    //                     DailyTimesheet.SetRange("D01 Employee No.", HRLeaveReqLine."D01 Employee No.");
    //                     DailyTimesheet.SetRange("D01 Date", HRLeaveReqDetails."D01 Date");

    //                     if DailyTimesheet.FindFirst() then begin
    //                         DailyTimesheet.SkipValidation;

    //                         DailyTimesheet.Validate("D01 Half Day", DailyTimesheet."D01 Half Day"::" ");
    //                         DailyTimesheet."D01 Leave Source Type" := DailyTimesheet."D01 Leave Source Type"::Withdrawn;

    //                         if DailyTimesheet."D01 Actual Duration (Hrs)" = 0 then
    //                             DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Absence)
    //                         else begin
    //                             if DailyTimesheet."D01 Shift Code" <> '' then begin
    //                                 HRShift.Get(DailyTimesheet."D01 Shift Code");

    //                                 if DailyTimesheet."D01 Actual Duration (Hrs)" < HRShift."D01 Half Day Hours" then
    //                                     DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Absence)
    //                                 else
    //                                     if (DailyTimesheet."D01 Actual Duration (Hrs)" >= HRShift."D01 Half Day Hours") and
    //                                        (DailyTimesheet."D01 Actual Duration (Hrs)" < HRShift."D01 Full Day Hours") then begin
    //                                         DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Presence);
    //                                         DailyTimesheet.Validate("D01 Half Day", DailyTimesheet."D01 Half Day"::"Half Day Presence");
    //                                     end
    //                                     else
    //                                         DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Presence);
    //                             end;
    //                         end;

    //                         if DailyTimesheet."D01 Weekly Off Type" = DailyTimesheet."D01 Weekly Off Type"::"Full Day" then begin
    //                             DailyTimesheet.Validate("D01 Half Day", DailyTimesheet."D01 Half Day"::" ");
    //                             DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::"Weekly Off");
    //                         end;

    //                         HRHolidaysLine.Reset();
    //                         HRHolidaysLine.SetRange("D01 Location Code", DailyTimesheet."D01 Base Location");
    //                         HRHolidaysLine.SetRange("D01 Year Code", DailyTimesheet."D01 Year Code");
    //                         HRHolidaysLine.SetRange("D01 Date", DailyTimesheet."D01 Date");

    //                         if HRHolidaysLine.FindFirst() then
    //                             DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Holidays);

    //                         DailyTimesheet."D01 Leave Source No." := HRLeaveReqLine."D01 Document No.";
    //                         DailyTimesheet."D01 Leave Code" := HRLeaveReqLine."D01 Leave Code";
    //                         DailyTimesheet."D01 Leave Source Line No." := HRLeaveReqLine."D01 Line No.";

    //                         DailyTimesheet.Modify();
    //                     end;
    //                 until HRLeaveReqDetails.Next() = 0;

    //             HRLeaveLedgerEntry.Reset();
    //             if HRLeaveLedgerEntry.FindLast() then
    //                 EntryNo := HRLeaveLedgerEntry."D01 Entry No." + 1
    //             else
    //                 EntryNo := 1;

    //             Employee.Get(HRLeaveReqLine."D01 Employee No.");
    //             EmployeeName := Employee."D01 Full Name";

    //             HRLeaveLedgerEntry.Init();
    //             HRLeaveLedgerEntry."D01 Entry No." := EntryNo;
    //             HRLeaveLedgerEntry."D01 Employee No." := HRLeaveReqLine."D01 Employee No.";
    //             HRLeaveLedgerEntry."D01 Employee Name" := EmployeeName;
    //             HRLeaveLedgerEntry."D01 Posting Date" := Today;
    //             HRLeaveLedgerEntry."D01 Entry Type" := HRLeaveLedgerEntry."D01 Entry Type"::"Positive Adjmt.";
    //             HRLeaveLedgerEntry."D01 Source Type" := HRLeaveLedgerEntry."D01 Source Type"::"Leave Withdrawn";
    //             HRLeaveLedgerEntry."D01  Source No." := HRLeaveReqLine."D01 Document No.";
    //             HRLeaveLedgerEntry."D01 Leave Code" := HRLeaveReqLine."D01 Leave Code";
    //             HRLeaveLedgerEntry."D01 Leave Description" := HRLeaveReqLine."D01 Description";
    //             HRLeaveReqLine.CalcFields("D01 Leave");

    //             HRLeaveLedgerEntry."D01 Quantity" := HRLeaveReqLine."D01 Leave";
    //             HRLeaveLedgerEntry."D01 Future Quantity" := 0;
    //             HRLeaveLedgerEntry."D01 Positive" := true;
    //             HRLeaveLedgerEntry."D01 Year Code" := TimesheetMgmt.GetLeavePeriodCode(HRLeaveReqLine."D01 Start Date", true);
    //             HRLeaveLedgerEntry."D01 Period Code" := TimesheetMgmt.GetLeavePeriodCode(HRLeaveReqLine."D01 Start Date", false);
    //             HRLeaveLedgerEntry."D01 Request to Withdraw" := HRLeaveReqLine."D01 Document No.";

    //             HRLeaveLedgerEntry.Insert();

    //         until HRLeaveReqLine.Next() = 0;

    //     HRLeaveRequest."D01 Status" := HRLeaveRequest."D01 Status"::"Leave Withdrawn";
    //     HRLeaveRequest.Modify();

    //     ResponseObj.Add('leaveNo', HRLeaveRequest."D01 No.");
    //     ResponseObj.Add('status', Format(HRLeaveRequest."D01 Status"));
    //     DataToken := ResponseObj.AsToken();

    //     exit(ApiHelper.CreateResponse(true, 'Leave withdrawn successfully.', 'data', DataToken));
    // end;

    procedure LeaveWithdraw(LeaveNo: Code[20]): Text
    var
        HRLeaveRequest: Record "D01 HR Leave Request";
        HRLeaveReqLine: Record "D01 HR Leave Request Line";
        HRLeaveReqDetails: Record "D01 HR Leave Request Line Det.";
        DailyTimesheet: Record "D01 HR Daily Timesheet";
        HRLeaveLedgerEntry: Record "D01 HR Leave Ledger Entry";
        Employee: Record "D01 HR Employee";
        TimesheetMgmt: Codeunit "D01 HR Timesheet Management";
        HRShift: Record "D01 HR Shift";
        HRHolidaysLine: Record "D01 HR Holidays Line";
        HRLeaveDocPost: Codeunit "D01 HR Leave Request Mgmt.";
        HRLeaveRequestWithdraw: Record "D01 HR Leave Request";
        HRLeaveRequestWithdraw2: Record "D01 HR Leave Request";
        ApiHelper: Codeunit "D01 Api Helper";
        ResponseObj: JsonObject;
        DataToken: JsonToken;
        EntryNo: Integer;
        EmployeeName: Text;
        Text503: Label 'Leave Withdraw Request already processed.';
    begin
        if LeaveNo = '' then
            exit(ApiHelper.ErrorResponse('Leave No. is required.'));

        HRLeaveRequest.Reset();
        HRLeaveRequest.SetRange("D01 Document Type", HRLeaveRequest."D01 Document Type"::Request);
        HRLeaveRequest.SetRange("D01 No.", LeaveNo);

        if not HRLeaveRequest.FindFirst() then
            exit(ApiHelper.ErrorResponse('Leave request not found.'));

        //========================================================
        // Pending Approval
        //========================================================
        if HRLeaveRequest."D01 Status" =
           HRLeaveRequest."D01 Status"::"Pending Approval"
        then begin

            HRLeaveRequest.TestField("D01 Employee No.");
            HRLeaveRequest.TestField("D01 Document Date");

            HRLeaveRequest.CalcFields("D01 Total Leave");

            if HRLeaveRequest."D01 Total Leave" <= 0 then
                exit(ApiHelper.ErrorResponse('Leave request must have at least one leave value.'));

            HRLeaveReqLine.Reset();
            HRLeaveReqLine.SetRange("D01 Document Type", HRLeaveRequest."D01 Document Type");
            HRLeaveReqLine.SetRange("D01 Document No.", HRLeaveRequest."D01 No.");

            if HRLeaveReqLine.FindSet() then
                repeat
                    HRLeaveReqLine.TestField("D01 Start Date");
                    HRLeaveReqLine.TestField("D01 End Date");

                    HRLeaveReqDetails.Reset();
                    HRLeaveReqDetails.SetRange("D01 Document Type", HRLeaveReqLine."D01 Document Type");
                    HRLeaveReqDetails.SetRange("D01 Document No.", HRLeaveReqLine."D01 Document No.");

                    if HRLeaveReqDetails.FindSet() then
                        repeat
                            DailyTimesheet.Reset();
                            DailyTimesheet.SetRange("D01 Employee No.", HRLeaveReqLine."D01 Employee No.");
                            DailyTimesheet.SetRange("D01 Date", HRLeaveReqDetails."D01 Date");

                            if DailyTimesheet.FindFirst() then begin
                                DailyTimesheet.SkipValidation;

                                DailyTimesheet.Validate("D01 Half Day", DailyTimesheet."D01 Half Day"::" ");

                                DailyTimesheet."D01 Leave Source Type" := DailyTimesheet."D01 Leave Source Type"::Withdrawn;

                                if DailyTimesheet."D01 Actual Duration (Hrs)" = 0 then begin
                                    DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Absence);
                                end else begin
                                    if DailyTimesheet."D01 Shift Code" <> '' then begin
                                        HRShift.Get(DailyTimesheet."D01 Shift Code");

                                        if DailyTimesheet."D01 Actual Duration (Hrs)" < HRShift."D01 Half Day Hours"
                                        then begin
                                            DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Absence);
                                        end else
                                            if (DailyTimesheet."D01 Actual Duration (Hrs)" >= HRShift."D01 Half Day Hours")
                                                and
                                                (DailyTimesheet."D01 Actual Duration (Hrs)" < HRShift."D01 Full Day Hours")
                                            then begin
                                                DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Presence);

                                                DailyTimesheet.Validate("D01 Half Day", DailyTimesheet."D01 Half Day"::"Half Day Presence");
                                            end else begin
                                                DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Presence);
                                            end;
                                    end;
                                end;

                                // Weekly Off
                                if DailyTimesheet."D01 Weekly Off Type" =
                                   DailyTimesheet."D01 Weekly Off Type"::"Full Day"
                                then begin
                                    DailyTimesheet.Validate("D01 Half Day", DailyTimesheet."D01 Half Day"::" ");

                                    DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::"Weekly Off");
                                end;

                                // Holiday
                                HRHolidaysLine.Reset();
                                HRHolidaysLine.SetRange("D01 Location Code", DailyTimesheet."D01 Base Location");
                                HRHolidaysLine.SetRange("D01 Year Code", DailyTimesheet."D01 Year Code");
                                HRHolidaysLine.SetRange("D01 Date", DailyTimesheet."D01 Date");

                                if HRHolidaysLine.FindFirst() then
                                    DailyTimesheet.Validate("D01 Timesheet Type", DailyTimesheet."D01 Timesheet Type"::Holidays);

                                DailyTimesheet."D01 Leave Source No." := HRLeaveReqLine."D01 Document No.";

                                DailyTimesheet."D01 Leave Code" := HRLeaveReqLine."D01 Leave Code";

                                DailyTimesheet."D01 Leave Source Line No." := HRLeaveReqLine."D01 Line No.";

                                DailyTimesheet.Modify();
                            end;
                        until HRLeaveReqDetails.Next() = 0;

                    HRLeaveLedgerEntry.Reset();

                    if HRLeaveLedgerEntry.FindLast() then
                        EntryNo := HRLeaveLedgerEntry."D01 Entry No." + 1
                    else
                        EntryNo := 1;

                    Employee.Get(HRLeaveReqLine."D01 Employee No.");
                    EmployeeName := Employee."D01 Full Name";

                    HRLeaveLedgerEntry.Init();

                    HRLeaveLedgerEntry."D01 Entry No." := EntryNo;
                    HRLeaveLedgerEntry."D01 Employee No." :=
                        HRLeaveReqLine."D01 Employee No.";
                    HRLeaveLedgerEntry."D01 Employee Name" := EmployeeName;
                    HRLeaveLedgerEntry."D01 Posting Date" := Today;

                    HRLeaveLedgerEntry."D01 Entry Type" :=
                        HRLeaveLedgerEntry."D01 Entry Type"::"Positive Adjmt.";

                    HRLeaveLedgerEntry."D01 Source Type" :=
                        HRLeaveLedgerEntry."D01 Source Type"::"Leave Withdrawn";

                    HRLeaveLedgerEntry."D01  Source No." :=
                        HRLeaveReqLine."D01 Document No.";

                    HRLeaveLedgerEntry."D01 Leave Code" :=
                        HRLeaveReqLine."D01 Leave Code";

                    HRLeaveLedgerEntry."D01 Leave Description" :=
                        HRLeaveReqLine."D01 Description";

                    HRLeaveReqLine.CalcFields("D01 Leave");

                    HRLeaveLedgerEntry."D01 Quantity" :=
                        HRLeaveReqLine."D01 Leave";

                    HRLeaveLedgerEntry."D01 Future Quantity" := 0;
                    HRLeaveLedgerEntry."D01 Positive" := true;

                    HRLeaveLedgerEntry."D01 Year Code" :=
                        TimesheetMgmt.GetLeavePeriodCode(
                            HRLeaveReqLine."D01 Start Date",
                            true);

                    HRLeaveLedgerEntry."D01 Period Code" :=
                        TimesheetMgmt.GetLeavePeriodCode(
                            HRLeaveReqLine."D01 Start Date",
                            false);

                    HRLeaveLedgerEntry."D01 Request to Withdraw" :=
                        HRLeaveReqLine."D01 Document No.";

                    HRLeaveLedgerEntry.Insert();

                until HRLeaveReqLine.Next() = 0;

            HRLeaveRequest."D01 Status" := HRLeaveRequest."D01 Status"::"Leave Withdrawn";

            HRLeaveRequest.Modify();

            ResponseObj.Add('leaveNo', HRLeaveRequest."D01 No.");

            ResponseObj.Add('status', Format(HRLeaveRequest."D01 Status"));

            DataToken := ResponseObj.AsToken();

            exit(ApiHelper.CreateResponse(true, 'Leave withdrawn successfully.', 'data', DataToken));
        end;

        //========================================================
        // Approved
        //========================================================
        if HRLeaveRequest."D01 Status" = HRLeaveRequest."D01 Status"::Approved
        then begin

            HRLeaveRequest.TestField("D01 No.");
            HRLeaveRequest.TestField("D01 Employee No.");
            HRLeaveRequest.TestField("D01 Document Date");

            // Check whether Withdraw Request already exists
            HRLeaveRequestWithdraw2.Reset();
            HRLeaveRequestWithdraw2.SetRange("D01 Employee No.", HRLeaveRequest."D01 Employee No.");

            HRLeaveRequestWithdraw2.SetRange("D01 Request to Withdraw", HRLeaveRequest."D01 No.");

            if not HRLeaveRequestWithdraw2.FindFirst() then begin

                HRLeaveRequestWithdraw.Init();

                HRLeaveRequestWithdraw."D01 Document Type" := HRLeaveRequestWithdraw."D01 Document Type"::"Withdraw Request";

                HRLeaveRequestWithdraw."D01 No." := '';

                HRLeaveRequestWithdraw.Insert(true);

                HRLeaveRequestWithdraw.Validate("D01 Employee No.", HRLeaveRequest."D01 Employee No.");

                HRLeaveRequestWithdraw.Validate("D01 Document Date", Today);

                HRLeaveRequestWithdraw.Validate("D01 Reason", 'Leave Cancelled');

                HRLeaveRequestWithdraw.Validate("D01 Request to Withdraw", HRLeaveRequest."D01 No.");

                HRLeaveRequestWithdraw.Modify();

                HRLeaveDocPost.RequestDocPosting(HRLeaveRequestWithdraw);

            end else begin

                // Existing Withdraw Request
                if
                    (HRLeaveRequestWithdraw2."D01 Status" =
                     HRLeaveRequestWithdraw2."D01 Status"::Canceled)
                    or
                    (HRLeaveRequestWithdraw2."D01 Status" =
                     HRLeaveRequestWithdraw2."D01 Status"::Rejected)
                then
                    exit(ApiHelper.ErrorResponse(Text503));


                // if HRLeaveRequestWithdraw2."D01 Status" =
                //    HRLeaveRequestWithdraw2."D01 Status"::Open
                // then begin
                //     HRLeaveDocPost.RequestDocPosting(HRLeaveRequestWithdraw2);
                // end;
            end;


            ResponseObj.Add('leaveNo', HRLeaveRequest."D01 No.");

            ResponseObj.Add('status', Format(HRLeaveRequest."D01 Status"));

            DataToken := ResponseObj.AsToken();

            exit(ApiHelper.CreateResponse(true, 'Leave withdrawal request processed successfully.', 'data', DataToken));
        end;

        exit(
            ApiHelper.ErrorResponse(
                'Leave withdrawal is not allowed for the current leave status.'));
    end;

    // procedure GetEmployeeHolidayList(EmployeeNo: Text): Text
    // var
    //     Employee: Record "D01 HR Employee";
    //     HolidayHeader: Record "D01 HR Holidays Header";
    //     HolidayLine: Record "D01 HR Holidays Line";

    //     ApiHelper: Codeunit "D01 Api Helper";
    //     DataObj: JsonObject;
    //     HolidayArray: JsonArray;
    //     HolidayObj: JsonObject;

    //     DataToken: JsonToken;

    //     LocationCode: Code[20];
    //     YearCode: Code[20];
    // begin

    //     if not Employee.Get(EmployeeNo) then
    //         Error('Employee not found');

    //     LocationCode := Employee."D01 Base Location";

    //     if LocationCode = '' then
    //         Error('location not defined for employee');

    //     YearCode := GetFinancialYearCode(Today);

    //     HolidayHeader.Reset();
    //     HolidayHeader.SetRange("D01 Location Code", LocationCode);
    //     HolidayHeader.SetRange("D01 Year Code", YearCode);

    //     if not HolidayHeader.FindFirst() then
    //         Error('Holiday master not found.');

    //     HolidayLine.Reset();
    //     HolidayLine.SetRange("D01 Location Code", LocationCode);
    //     HolidayLine.SetRange("D01 Year Code", YearCode);

    //     if HolidayLine.FindSet() then begin
    //         repeat
    //             Clear(HolidayObj);

    //             HolidayObj.Add('Date', HolidayLine."D01 Date");
    //             HolidayObj.Add('Description', HolidayLine."D01 Description");

    //             HolidayArray.Add(HolidayObj);

    //         until HolidayLine.Next() = 0;

    //         // DataObj.Add('employeeNo', Employee."D01 No.");
    //         DataObj.Add('locationCode', LocationCode);
    //         DataObj.Add('yearCode', YearCode);
    //         DataObj.Add('holidays', HolidayArray);

    //         DataToken := DataObj.AsToken();

    //         exit(ApiHelper.SuccessResponse('Holiday list fetched successfully', DataToken));
    //     end else begin
    //         exit(ApiHelper.ErrorResponse('No Holidays found'));
    //     end;

    // end;

    procedure GetHolidayList(LocationCode: Text): Text
    var
        HolidayHeader: Record "D01 HR Holidays Header";
        HolidayLine: Record "D01 HR Holidays Line";

        ApiHelper: Codeunit "D01 Api Helper";
        DataObj: JsonObject;
        HolidayArray: JsonArray;
        HolidayObj: JsonObject;

        DataToken: JsonToken;
        YearCode: Code[20];
    begin

        if LocationCode = '' then
            exit(ApiHelper.ErrorResponse('Location Code is required.'));

        YearCode := GetFinancialYearCode(Today);

        HolidayHeader.Reset();
        HolidayHeader.SetRange("D01 Location Code", LocationCode);
        HolidayHeader.SetRange("D01 Year Code", YearCode);

        if not HolidayHeader.FindFirst() then
            Error('Holiday master not found.');

        HolidayLine.Reset();
        HolidayLine.SetRange("D01 Location Code", LocationCode);
        HolidayLine.SetRange("D01 Year Code", YearCode);
        HolidayLine.SetFilter("D01 Date", '>=%1', Today);

        if HolidayLine.FindSet() then begin
            repeat
                Clear(HolidayObj);

                HolidayObj.Add('Date', HolidayLine."D01 Date");
                HolidayObj.Add('Description', HolidayLine."D01 Description");

                HolidayArray.Add(HolidayObj);

            until HolidayLine.Next() = 0;

            // DataObj.Add('locationCode', LocCode);
            DataObj.Add('yearCode', YearCode);
            DataObj.Add('holidays', HolidayArray);

            DataToken := DataObj.AsToken();

            exit(ApiHelper.SuccessResponse('Holiday list fetched successfully', DataToken));
        end else begin
            exit(ApiHelper.ErrorResponse('No upcoming holidays found'));
        end;
    end;

    local procedure GetFinancialYearCode(CheckDate: Date): Code[20]
    var
        StartYear: Integer;
        EndYear: Integer;
        YearText: Text;
    begin
        if Date2DMY(CheckDate, 2) >= 4 then begin
            StartYear := Date2DMY(CheckDate, 3) mod 100;
            EndYear := (Date2DMY(CheckDate, 3) + 1) mod 100;
        end else begin
            StartYear := (Date2DMY(CheckDate, 3) - 1) mod 100;
            EndYear := Date2DMY(CheckDate, 3) mod 100;
        end;

        YearText := 'FY-' + Format(StartYear, 0, '<Integer,2>') + Format(EndYear, 0, '<Integer,2>');

        exit(YearText);
    end;

    procedure GetEmployeeDetails(EmployeeNo: Code[20]): Text
    var
        Employee: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";

        MainObj: JsonObject;
        GeneralObj: JsonObject;
        CommunicationObj: JsonObject;
        AdministrationObj: JsonObject;
        OffBoardingObj: JsonObject;
        PersonalObj: JsonObject;
        BankObj: JsonObject;
        StatutoryObj: JsonObject;
        EducationObj: JsonObject;

        JsonToken: JsonToken;
        JsonText: Text;
    begin
        Employee.Reset();
        Employee.SetRange("D01 No.", EmployeeNo);
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);

        if not Employee.FindFirst() then
            exit(ApiHelper.ErrorResponse('Employee not found'));

        // General
        BuildGeneralData(Employee, GeneralObj);
        MainObj.Add('general', GeneralObj);

        // Communication
        BuildCommunicationData(Employee, CommunicationObj);
        MainObj.Add('communication', CommunicationObj);

        // Administration
        BuildAdministrationData(Employee, AdministrationObj);
        MainObj.Add('administration', AdministrationObj);

        // Off Boarding
        BuildOffBoardingData(Employee, OffBoardingObj);
        MainObj.Add('offBoarding', OffBoardingObj);

        // Personal
        BuildPersonalData(Employee, PersonalObj);
        MainObj.Add('personal', PersonalObj);

        // Bank
        BuildBankData(Employee, BankObj);
        MainObj.Add('bankDetails', BankObj);

        // Statutory
        BuildStatutoryData(Employee, StatutoryObj);
        MainObj.Add('statutory', StatutoryObj);

        // Convert JsonObject -> JsonToken
        MainObj.WriteTo(JsonText);
        JsonToken.ReadFrom(JsonText);

        exit(ApiHelper.SuccessResponse('Employee details fetched successfully', JsonToken));
    end;

    // ==========================================
    // General
    // ==========================================
    local procedure BuildGeneralData(Employee: Record "D01 HR Employee"; var GeneralObj: JsonObject)
    begin
        GeneralObj.Add('employeeNo', Employee."D01 No.");
        GeneralObj.Add('employeeId', Employee."D01 Employee ID");
        GeneralObj.Add('employeePassword', Employee."D01 Employee Password");
        GeneralObj.Add('userId', Employee."D01 User ID");

        GeneralObj.Add('firstName', Employee."D01 First Name");
        GeneralObj.Add('middleName', Employee."D01 Middle Name");
        GeneralObj.Add('lastName', Employee."D01 Last Name");
        GeneralObj.Add('initials', Employee."D01 Initials");
        GeneralObj.Add('fullName', Employee."D01 Full Name");

        GeneralObj.Add('address', Employee."D01 Address");
        GeneralObj.Add('address2', Employee."D01 Address 2");
        GeneralObj.Add('countryCode', Employee."D01 Country Code");
        GeneralObj.Add('postCode', Employee."D01 Post Code");
        GeneralObj.Add('city', Employee."D01 City");
        GeneralObj.Add('stateCode', Employee."D01 State Code");

        GeneralObj.Add('copyToPermanentAddress', Employee."D01 Copy to Permanent Address");
        GeneralObj.Add('searchName', Employee."D01 Search Name");

        GeneralObj.Add('employmentDate', Employee."D01 Employment Date");
        GeneralObj.Add('baseLocation', Employee."D01 Base Location");
        GeneralObj.Add('currentLocation', Employee."D01 Current Location");
        GeneralObj.Add('lastDateModified', Employee."D01 Last Date Modified");

        GeneralObj.Add('DepartmentCode', Employee."D01 Global Dimension 1 Code");
        GeneralObj.Add('01 Code', Employee."D01 Global Dimension 2 Code");

        GeneralObj.Add('referredByEmployeeNo', Employee."D01 Referred by Employee No.");
        GeneralObj.Add('referredByEmployeeName', Employee."D01 Referred by Employee Name");
    end;

    // ==========================================
    // Communication
    // ==========================================
    local procedure BuildCommunicationData(Employee: Record "D01 HR Employee"; var CommunicationObj: JsonObject)
    begin
        CommunicationObj.Add('mobilePhoneNo', Employee."D01 Mobile Phone No.");
        CommunicationObj.Add('phoneNo', Employee."D01 Phone No.");
        CommunicationObj.Add('email', Employee."D01 E-Mail");
        CommunicationObj.Add('companyEmail', Employee."D01 Company E-Mail");
        CommunicationObj.Add('emergencyPhoneNo', Employee."D01 Emergency Phone No.");
    end;

    // ==========================================
    // Administration
    // ==========================================
    local procedure BuildAdministrationData(Employee: Record "D01 HR Employee"; var AdministrationObj: JsonObject)
    begin
        AdministrationObj.Add('sourceOfResume', Employee."D01 Source of Resume");
        AdministrationObj.Add('grade', Employee."D01 Grade");
        AdministrationObj.Add('jobTitle', Employee."D01 Job Title");
        AdministrationObj.Add('status', Format(Employee."D01 Status"));
        // AdministrationObj.Add('reasonToLeave', Format(Employee."D01 Reason To Leave"));
        // AdministrationObj.Add('reasonForExit', Format(Employee."D01 Reason for Exit"));

        AdministrationObj.Add('department', Employee."D01 Department");
        AdministrationObj.Add('subDepartment', Employee."D01 Sub Department");
        AdministrationObj.Add('designation', Employee."D01 Designation");

        AdministrationObj.Add('reportingManager', Employee."D01 Reporting Manager");
        AdministrationObj.Add('approvingManager', Employee."D01 Approving Manager");

        AdministrationObj.Add('hr_employeePostingGroup', Employee."D01 HR Employee Posting Group");
        AdministrationObj.Add('hr_businessPostingGroup', Employee."D01 HR Bus. Posting Group");

        AdministrationObj.Add('payrollCadre', Employee."D01 Payroll Cadre");
        AdministrationObj.Add('employeeGroup', Employee."D01 Employee Group");
        AdministrationObj.Add('highestQualification', Employee."D01 Highest Qualification");

        AdministrationObj.Add('employeeType', Format(Employee."D01 Employee Type"));
        AdministrationObj.Add('employeeStatus', Format(Employee."D01 Employee Status"));
        // AdministrationObj.Add('probationstartDate', Format(Employee."D01 Probation Start Date"));
        AdministrationObj.Add('probationDuration', Format(Employee."D01 Probation Duration"));
        AdministrationObj.Add('probationEndDate', Format(Employee."D01 Probation End Date"));

        AdministrationObj.Add('contractDuration', Format(Employee."D01 Contract Duration"));
        AdministrationObj.Add('contractEndDate', Format(Employee."D01 Contract End Date"));

        AdministrationObj.Add('trainingDuration', Format(Employee."D01 Training Duration"));
        AdministrationObj.Add('trainingEndDate', Format(Employee."D01 Training End Date"));

        AdministrationObj.Add('confirmationDuration', Format(Employee."D01 Confirmation Duration"));
        AdministrationObj.Add('confirmationDate', Format(Employee."D01 Confirmation Date"));

        AdministrationObj.Add('contractor', Employee."D01 Contractor");

        AdministrationObj.Add('retirementAge', Employee."D01 Retirement Age");
        AdministrationObj.Add('retirementDate', Format(Employee."D01 Retirement Date"));
        AdministrationObj.Add('ESS Applicable', Format(Employee."D01 ESI Applicable"));
    end;

    // ==========================================
    // Off Boarding
    // ==========================================
    local procedure BuildOffBoardingData(Employee: Record "D01 HR Employee"; var OffBoardingObj: JsonObject)
    begin
        OffBoardingObj.Add('inactiveDate', Employee."D01 Inactive Date");
        OffBoardingObj.Add('reasonForExit2', Employee."D01 Reason for Exit2");
        OffBoardingObj.Add('fullAndFinalDocNo', Employee."D01 Full And Final Doc. No.");
        OffBoardingObj.Add('dateOfResignation', Employee."D01 Date of Resignation");
        OffBoardingObj.Add('noticePeriod', Format(Employee."D01 Notice Period"));
        OffBoardingObj.Add('initiateExitDate', Employee."D01 Initiate Exit date");
    end;

    // ==========================================
    // Personal
    // ==========================================
    local procedure BuildPersonalData(Employee: Record "D01 HR Employee"; var PersonalObj: JsonObject)
    begin
        PersonalObj.Add('fatherName', Employee."D01 Father Name");
        PersonalObj.Add('fatherOccupation', Employee."D01 Father Occupation");
        PersonalObj.Add('motherName', Employee."D01 Mother Name");

        PersonalObj.Add('permanentAddress', Employee."D01 Present  Address");
        PersonalObj.Add('permanentAddress2', Employee."D01 Present  Address 2");

        PersonalObj.Add('permanentCountryCode', Employee."D01 Present Country Code");
        PersonalObj.Add('permanentCity', Employee."D01 Present City");
        PersonalObj.Add('permanentPostCode', Employee."D01 Present Post Code");
        PersonalObj.Add('permanentStateCode', Employee."D01 Present State Code");

        PersonalObj.Add('gender', Format(Employee."D01 Gender"));
        PersonalObj.Add('birthDate', Format(Employee."D01 Birth Date"));
        PersonalObj.Add('age', Employee."D01 Age");

        PersonalObj.Add('maritalStatus', Format(Employee."D01 Martial status"));
        PersonalObj.Add('spouseName', Employee."D01 Spouse Name");

        PersonalObj.Add('marriageDate', Employee."D01 Marriage Date");
        PersonalObj.Add('bloodGroup', Format(Employee."D01 Blood Group"));

        PersonalObj.Add('drivingLicenseNo', Employee."D01 Driving License No.");
        PersonalObj.Add('drivingLicenseIssueDate', Employee."D01 Driving License Issue Date");
        PersonalObj.Add('drivingLicenseExpiryDate', Employee."D01 Driving License ExpiryDate");

        PersonalObj.Add('licenseIssuedBy', Employee."D01 License Issued By");

        PersonalObj.Add('passportNo', Employee."D01 Passport No.");
        PersonalObj.Add('passportIssueDate', Employee."D01 Passport Issue Date");
        PersonalObj.Add('passportExpiryDate', Employee."D01 Passport Expiry Date");

        PersonalObj.Add('children', Employee."D01 Children");
        PersonalObj.Add('handicap', Employee."D01 Handi Cap");
    end;

    // ==========================================
    // Bank Details
    // ==========================================
    local procedure BuildBankData(Employee: Record "D01 HR Employee"; var BankObj: JsonObject)
    begin
        BankObj.Add('paymentType', Format(Employee."D01 Payment Type"));
        BankObj.Add('bankCode', Employee."D01 Bank Code");
        BankObj.Add('bankName', Employee."D01 Bank Name");
        BankObj.Add('bankAccountNo', Employee."D01 Bank Account No.");
        BankObj.Add('bankIFSCNo', Employee."D01 Bank IFSC No.");
        BankObj.Add('bankBranch', Employee."D01 Bank Branch");
    end;

    // ==========================================
    // Statutory
    // ==========================================
    local procedure BuildStatutoryData(Employee: Record "D01 HR Employee"; var StatutoryObj: JsonObject)
    begin
        StatutoryObj.Add('pfApplicable', Employee."D01 PF Applicable");
        StatutoryObj.Add('pfEmployee', Employee."D01 PF Employee");
        StatutoryObj.Add('pfEmployer', Employee."D01 PF Employer");
        StatutoryObj.Add('pfNo', Employee."D01 PF No.");

        StatutoryObj.Add('pfJoiningDate', Employee."D01 PF Joining Date");
        StatutoryObj.Add('pfCalcBase', format(Employee."D01 PF Calc. Base"));

        StatutoryObj.Add('eps', Employee."D01 EPS");

        StatutoryObj.Add('esiApplicable', Employee."D01 ESI Applicable");
        StatutoryObj.Add('esiNo', Employee."D01 ESI No.");
        StatutoryObj.Add('esiCalcBase', Format(Employee."D01 ESI Calc. Base"));

        StatutoryObj.Add('ptApplicable', Employee."D01 PT Applicable");
        StatutoryObj.Add('ptBranchCode', Employee."D01 PT Branch Code");

        StatutoryObj.Add('lwfApplicable', Employee."D01 LWF Applicable");
        StatutoryObj.Add('lwfCode', Employee."D01 LWF Code");

        StatutoryObj.Add('aadhaarNo', Employee."D01 Aadhaar Card No.");
        StatutoryObj.Add('panNo', Employee."D01 PAN No.");
        StatutoryObj.Add('uanNo', Employee."D01 UAN No");

        StatutoryObj.Add('bonusApplicable', Employee."D01 Bonus Applicable");
        StatutoryObj.Add('otApplicable', Employee."D01 OT Applicable");

        StatutoryObj.Add('otMultiplicationRate', Employee."D01 OT Multiplication Rate");

        StatutoryObj.Add('compOffApplicable', Employee."D01 Comp Off Applicable");
        StatutoryObj.Add('otCompOffApplicable', Employee."D01 OT Comp Off Applicable");
    end;

    procedure GetEmployeeList(): Text
    var
        Employee: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";
        EmployeeArray: JsonArray;
        EmployeeObj: JsonObject;
        DataToken: JsonToken;
        ResponseText: Text;
    begin

        Employee.Reset();

        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);

        if Employee.FindSet() then begin
            repeat
                Clear(EmployeeObj);

                EmployeeObj.Add('employeeNo', Employee."D01 No.");
                EmployeeObj.Add('employeeId', Employee."D01 Employee ID");
                EmployeeObj.Add('fullName', Employee."D01 Full Name");
                EmployeeObj.Add('reportingManager', Employee."D01 Reporting Manager");
                EmployeeObj.Add('employmentDate', Employee."D01 Employment Date");
                EmployeeObj.Add('gender', Format(Employee."D01 Gender"));
                EmployeeObj.Add('designation', Employee."D01 Designation");
                EmployeeObj.Add('designationDescription', Employee."D01 Designation Description");
                EmployeeObj.Add('birthdate', Employee."D01 Birth Date");
                EmployeeObj.Add('status', Format(Employee."D01 Status"));

                EmployeeArray.Add(EmployeeObj);

            until Employee.Next() = 0;

            DataToken := EmployeeArray.AsToken();

            ResponseText :=
                ApiHelper.SuccessResponse(
                    'Employee list fetch successfully',
                    DataToken);

            exit(ResponseText);
        end else
            exit(ApiHelper.ErrorResponse('No active employees found'));
    end;

    procedure GetEmployeeShiftAndLeaveBalance(EmployeeNo: Code[20]): Text
    var
        EmployeeShift: Record "D01 HR Employee Shift";
        EmployeeLeave: Record "D01 HR Employee Leave";
        HRLeaves: Record "D01 HR Leave";
        Employee: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";

        ShiftObj: JsonObject;
        LeaveObj: JsonObject;
        DataObj: JsonObject;

        LeaveArray: JsonArray;

        DataToken: JsonToken;
        ResponseText: Text;
    begin
        if EmployeeNo = '' then
            exit(ApiHelper.CreateResponse(false, 'Employee No. is required.', '', DataToken));

        // Get Latest Shift Details
        EmployeeShift.Reset();
        EmployeeShift.SetRange("D01 Employee No.", EmployeeNo);
        EmployeeShift.SetFilter("D01 Start Date", '<=%1', Today);

        EmployeeShift.SetCurrentKey("D01 Employee No.", "D01 Start Date");
        EmployeeShift.Ascending(false);

        if EmployeeShift.FindFirst() then begin
            ShiftObj.Add('shiftCode', EmployeeShift."D01 Code");
            ShiftObj.Add('shiftInTime', EmployeeShift."D01 Shift Start Time");
            ShiftObj.Add('shiftOutTime', EmployeeShift."D01 Shift End Time");
            ShiftObj.Add('ess_mobile_applicable', Employee."D01 ESS Appli.");
        end;

        // Get Leave Balance Details
        EmployeeLeave.Reset();
        EmployeeLeave.SetRange("D01 Employee No.", EmployeeNo);

        if EmployeeLeave.FindSet() then
            repeat
                Clear(LeaveObj);

                LeaveObj.Add('leaveCode', EmployeeLeave."D01 Leave Code");

                Clear(HRLeaves);

                HRLeaves.Reset();
                HRLeaves.SetRange("D01 Code", EmployeeLeave."D01 Leave Code");
                EmployeeLeave.CalcFields("D01 Balance");
                if HRLeaves.FindFirst() then
                    LeaveObj.Add('leaveDescription', HRLeaves."D01 Description")
                else
                    LeaveObj.Add('leaveDescription', '');

                LeaveObj.Add('leaveBalance', EmployeeLeave."D01 Balance");

                LeaveArray.Add(LeaveObj);
            until EmployeeLeave.Next() = 0;

        // DataObj.Add('employeeNo', EmployeeNo);
        DataObj.Add('shiftDetails', ShiftObj);
        DataObj.Add('leaveBalances', LeaveArray);

        DataToken := DataObj.AsToken();

        ResponseText := ApiHelper.CreateResponse(
            true,
            'Data fetched successfully.',
            'data',
            DataToken);

        exit(ResponseText);
    end;

    procedure GetDashboardEvents(): Text
    var
        DailyTimesheet: Record "D01 HR Daily Timesheet";
        Employee: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";

        LeaveObj: JsonObject;
        WishObj: JsonObject;
        DataObj: JsonObject;

        LeaveArray: JsonArray;
        WishArray: JsonArray;

        DataToken: JsonToken;
        ResponseText: Text;

        LeaveCount: Integer;
        WishCount: Integer;
        EventDate: Date;
        Years: Integer;
    begin
        // Check Employee Master Data
        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        if not Employee.FindFirst() then
            exit(ApiHelper.CreateResponse(false, 'No employee records found.', '', DataToken));

        // ==========================================
        // Leave Events
        // ==========================================
        LeaveCount := 0;

        DailyTimesheet.Reset();
        DailyTimesheet.SetFilter("D01 Date", '>=%1', Today);
        // DailyTimesheet.SetFilter("D01 Leave Code", '<>%1', '');
        DailyTimesheet.SetFilter("D01 Timesheet Type", 'Leave');

        if DailyTimesheet.FindSet() then
            repeat
                Clear(LeaveObj);

                LeaveObj.Add('employeeNo', DailyTimesheet."D01 Employee No.");
                LeaveObj.Add('employeeName', DailyTimesheet."D01 Employee Full Name");
                LeaveObj.Add('leaveDate', DailyTimesheet."D01 Date");
                LeaveObj.Add('leaveCode', DailyTimesheet."D01 Leave Code");

                LeaveArray.Add(LeaveObj);

                LeaveCount += 1;
                if LeaveCount >= 7 then
                    break;

            until DailyTimesheet.Next() = 0;

        // ==========================================
        // Wish Events
        // ==========================================
        Employee.Reset();

        if Employee.FindSet() then
            repeat
                // Birthday
                if Employee."D01 Birth Date" <> 0D then begin
                    EventDate := DMY2Date(
                        Date2DMY(Employee."D01 Birth Date", 1),
                        Date2DMY(Employee."D01 Birth Date", 2),
                        Date2DMY(Today, 3));

                    if EventDate < Today then
                        EventDate := CalcDate('<1Y>', EventDate);

                    if (EventDate >= Today) and
                       (EventDate <= CalcDate('<30D>', Today)) then begin

                        Clear(WishObj);
                        WishObj.Add('employeeNo', Employee."D01 No.");
                        WishObj.Add('employeeName', Employee."D01 Full Name");
                        WishObj.Add('eventType', 'Birthday');
                        WishObj.Add('eventDate', EventDate);

                        WishArray.Add(WishObj);

                        WishCount += 1;
                        if WishCount >= 7 then
                            break;
                    end;
                end;

                // Anniversary
                if Employee."D01 Employment Date" <> 0D then begin
                    EventDate := DMY2Date(
                        Date2DMY(Employee."D01 Employment Date", 1),
                        Date2DMY(Employee."D01 Employment Date", 2),
                        Date2DMY(Today, 3));

                    if EventDate < Today then
                        EventDate := CalcDate('<1Y>', EventDate);

                    if (EventDate >= Today) and
                       (EventDate <= CalcDate('<30D>', Today)) then begin

                        Years :=
                            Date2DMY(EventDate, 3) -
                            Date2DMY(Employee."D01 Employment Date", 3);

                        if Years >= 1 then begin
                            Clear(WishObj);

                            WishObj.Add('employeeNo', Employee."D01 No.");
                            WishObj.Add('employeeName', Employee."D01 Full Name");
                            WishObj.Add('eventType', 'Work Anniversary');
                            WishObj.Add('years', Years);
                            WishObj.Add('eventDate', EventDate);

                            WishArray.Add(WishObj);

                            WishCount += 1;
                            if WishCount >= 7 then
                                break;
                        end;
                    end;
                end;

            until Employee.Next() = 0;

        // No Data Found
        if (LeaveCount = 0) and (WishCount = 0) then
            exit(ApiHelper.CreateResponse(false, 'No dashboard events found.', '', DataToken));

        // Build Response
        DataObj.Add('leaveEvents', LeaveArray.AsToken());
        DataObj.Add('wishEvents', WishArray.AsToken());

        DataToken := DataObj.AsToken();

        ResponseText :=
            ApiHelper.CreateResponse(
                true,
                'Dashboard events fetched successfully.',
                'data',
                DataToken);

        exit(ResponseText);
    end;

    procedure GetEmployeeShift(EmployeeNo: Code[20]): Text
    var
        EmployeeShift: Record "D01 HR Employee Shift";
        Employee: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";

        ShiftObj: JsonObject;
        DataObj: JsonObject;
        DataToken: JsonToken;
        ResponseText: Text;
    begin
        if EmployeeNo = '' then
            exit(ApiHelper.CreateResponse(false, 'Employee No. is required.', '', DataToken));

        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);

        if not Employee.Get(EmployeeNo) then
            exit(ApiHelper.CreateResponse(false, 'Employee not found.', '', DataToken));

        // Get Latest Shift Details
        EmployeeShift.Reset();
        EmployeeShift.SetRange("D01 Employee No.", EmployeeNo);
        EmployeeShift.SetFilter("D01 Start Date", '<=%1', Today);
        EmployeeShift.SetCurrentKey("D01 Employee No.", "D01 Start Date");
        EmployeeShift.Ascending(false);

        if EmployeeShift.FindFirst() then begin
            ShiftObj.Add('shiftCode', EmployeeShift."D01 Code");
            ShiftObj.Add('shiftInTime', EmployeeShift."D01 Shift Start Time");
            ShiftObj.Add('shiftOutTime', EmployeeShift."D01 Shift End Time");
            ShiftObj.Add('ess_mobile_applicable', Employee."D01 ESS Appli.");
        end else
            exit(ApiHelper.CreateResponse(false, 'No active shift found.', '', DataToken));

        DataObj.Add('shiftDetails', ShiftObj);

        DataToken := DataObj.AsToken();

        ResponseText := ApiHelper.CreateResponse(
            true,
            'Shift details fetched successfully.',
            'data',
            DataToken);

        exit(ResponseText);
    end;

    procedure GetEmployeeHierarchy(EmployeeNo: Code[20]): Text
    var
        Employee: Record "D01 HR Employee";
        ReportingManager: Record "D01 HR Employee";
        ApprovingManager: Record "D01 HR Employee";
        EmployeeLoop: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";

        DataObj: JsonObject;
        ManagersObj: JsonObject;
        ReportingMgrObj: JsonObject;
        ApprovingMgrObj: JsonObject;
        EmployeeObj: JsonObject;

        ReporteesArray: JsonArray;
        PeersArray: JsonArray;

        DataToken: JsonToken;
    begin

        Employee.Reset();
        Employee.SetRange("D01 No.", EmployeeNo);
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);

        if not Employee.FindFirst() then
            exit(ApiHelper.CreateResponse(false, 'Employee not found.', '', DataToken));

        // Clear(ReportingMgrObj);

        // if Employee."D01 Reporting Manager" <> '' then begin
        //     ReportingManager.Reset();
        //     ReportingMgrObj.Add('reporting manager No.', ReportingManager."D01 Reporting Manager");
        //     Employee.SetRange("D01 No.", ReportingManager."D01 Reporting Manager");
        //     ReportingMgrObj.Add('reporting manager Name', ReportingManager."D01 Full Name");
        // end;

        // Clear(ApprovingMgrObj);

        // if Employee."D01 Approving Manager" <> '' then begin
        //     ApprovingManager.Reset();
        //     ApprovingMgrObj.Add('approving manager No.', ApprovingManager."D01 Approving Manager");
        //     Employee.SetRange("D01 No.", ApprovingManager."D01 Reporting Manager");
        //     ApprovingMgrObj.Add('reporting manager Name', ApprovingManager."D01 Full Name");
        // end;

        // ManagersObj.Add('Reporting Manager', ReportingMgrObj);
        // ManagersObj.Add('Approving Manager', ApprovingMgrObj);
        Clear(ReportingMgrObj);

        ReportingMgrObj.Add('reporting manager No.', Employee."D01 Reporting Manager");

        if ReportingManager.Get(Employee."D01 Reporting Manager") then
            ReportingMgrObj.Add('reporting manager Name', ReportingManager."D01 Full Name")
        else
            ReportingMgrObj.Add('reporting manager Name', '');


        Clear(ApprovingMgrObj);

        ApprovingMgrObj.Add('approving manager No.', Employee."D01 Approving Manager");

        if ApprovingManager.Get(Employee."D01 Approving Manager") then
            ApprovingMgrObj.Add('approving manager Name', ApprovingManager."D01 Full Name")
        else
            ApprovingMgrObj.Add('approving manager Name', '');


        ManagersObj.Add('Reporting Manager', ReportingMgrObj);
        ManagersObj.Add('Approving Manager', ApprovingMgrObj);


        EmployeeLoop.Reset();
        EmployeeLoop.SetRange("D01 Reporting Manager", EmployeeNo);

        if EmployeeLoop.FindSet() then
            repeat
                Clear(EmployeeObj);
                EmployeeObj.Add('employeeNo', EmployeeLoop."D01 No.");
                EmployeeObj.Add('employeeName', EmployeeLoop."D01 Full Name");

                ReporteesArray.Add(EmployeeObj);
            until EmployeeLoop.Next() = 0;


        if Employee."D01 Reporting Manager" <> '' then begin
            EmployeeLoop.Reset();
            EmployeeLoop.SetRange("D01 Reporting Manager", Employee."D01 Reporting Manager");

            if EmployeeLoop.FindSet() then
                repeat
                    if EmployeeLoop."D01 No." <> EmployeeNo then begin
                        Clear(EmployeeObj);
                        EmployeeObj.Add('employeeNo', EmployeeLoop."D01 No.");
                        EmployeeObj.Add('employeeName', EmployeeLoop."D01 Full Name");

                        PeersArray.Add(EmployeeObj);
                    end;
                until EmployeeLoop.Next() = 0;
        end;

        //----------------------------------------
        // Response
        //----------------------------------------
        DataObj.Add('Managers', ManagersObj);
        DataObj.Add('Reportees', ReporteesArray);
        DataObj.Add('Peers', PeersArray);

        DataToken := DataObj.AsToken();

        exit(ApiHelper.CreateResponse(
            true,
            'Employee hierarchy fetched successfully.',
            'data',
            DataToken));
    end;

    procedure GetHelpdeskCategoryList(): Text
    var
        HelpdeskCategory: Record "D01 HR Helpdesk Category";
        ApiHelper: Codeunit "D01 Api Helper";
        CategoryArray: JsonArray;
        CategoryObj: JsonObject;
        DataToken: JsonToken;
    begin
        HelpdeskCategory.SetRange("D01 Active", true);

        if HelpdeskCategory.FindSet() then begin
            repeat
                Clear(CategoryObj);

                CategoryObj.Add('code', HelpdeskCategory."D01 Code");
                CategoryObj.Add('description', HelpdeskCategory."D01 Description");
                CategoryObj.Add('categoryHead', HelpdeskCategory."D01 Category Head");
                CategoryObj.Add('categoryName', HelpdeskCategory."D01 Category Name");
                CategoryObj.Add('escalationPeriod', Format(HelpdeskCategory."D01 Escalation Period"));
                CategoryObj.Add('active', HelpdeskCategory."D01 Active");
                CategoryObj.Add('openTicket', HelpdeskCategory."D01 No. of Open Ticket");
                CategoryObj.Add('wipTicket', HelpdeskCategory."D01 No. of WIP Ticket");
                CategoryObj.Add('reassignedTicket', HelpdeskCategory."D01 No. of Reassigned Ticket");
                CategoryObj.Add('closedTicket', HelpdeskCategory."D01 No. of Clsoed Ticket");

                CategoryArray.Add(CategoryObj);
            until HelpdeskCategory.Next() = 0;

            DataToken := CategoryArray.AsToken();
            exit(ApiHelper.CreateResponse(true, 'Helpdesk Category List fetched successfully.', 'data', DataToken));
        end;

        DataToken := CategoryArray.AsToken(); // Empty Array
        exit(ApiHelper.CreateResponse(false, 'No active helpdesk categories found.', 'data', DataToken));
    end;

    procedure CreateHelpdeskTicket(EmployeeNo: Code[20]; CategoryCode: Code[20]; AssistanceRequired: Text[250]) ResponseText: Text
    var
        HRHelpdeskTicket: Record "D01 HR Helpdesk Ticket";
        JsonObj: JsonObject;
        JsonToken: JsonToken;
        ApiHelper: Codeunit "D01 Api Helper";
    begin
        if EmployeeNo = '' then
            exit(ApiHelper.ErrorResponse('Employee No. must have a value'));

        if CategoryCode = '' then
            exit(ApiHelper.ErrorResponse('Category Code must have a value'));

        if AssistanceRequired = '' then
            exit(ApiHelper.ErrorResponse('Assistance Required must have a value'));

        HRHelpdeskTicket.Init();
        HRHelpdeskTicket."D01 Ticket No." := '';
        HRHelpdeskTicket.Insert(true);

        HRHelpdeskTicket.Validate("D01 Employee No.", EmployeeNo);
        HRHelpdeskTicket.Validate("D01 Code", CategoryCode);
        HRHelpdeskTicket.Validate("D01 Assistance Required", AssistanceRequired);
        HRHelpdeskTicket.Modify(true);

        UpdateHelpdeskTicketStatus(HRHelpdeskTicket."D01 Ticket No.", 'ASSIGNED', '', '');

        JsonObj.Add('TicketNo', HRHelpdeskTicket."D01 Ticket No.");

        JsonToken := JsonObj.AsToken();

        exit(ApiHelper.CreateResponse(
            true,
            'Helpdesk ticket created successfully.',
            'Data',
            JsonToken));
    end;

    procedure UpdateHelpdeskTicketStatus(TicketNo: Code[20]; Status: Text; AssignerNo: Code[20]; Comment: Text): Text
    var
        HelpDeskTicket: Record "D01 HR Helpdesk Ticket";
        ApiHelper: Codeunit "D01 Api Helper";
        ResponseObj: JsonObject;
        ResponseToken: JsonToken;
    begin
        if TicketNo = '' then
            exit(ApiHelper.CreateResponse(false, 'Ticket No. is required.', '', ResponseToken));

        if not HelpDeskTicket.Get(TicketNo) then
            exit(ApiHelper.CreateResponse(false, StrSubstNo('Help Desk Ticket %1 not found.', TicketNo), '', ResponseToken));

        Status := UpperCase(Status);

        case Status of
            'ASSIGNED':
                begin
                    HelpDeskTicket.TestField("D01 Status", HelpDeskTicket."D01 Status"::Open);
                    HelpDeskTicket.Validate("D01 Status", HelpDeskTicket."D01 Status"::Assigned);
                end;

            'WIP':
                begin
                    HelpDeskTicket.TestField("D01 Status", HelpDeskTicket."D01 Status"::Assigned);
                    HelpDeskTicket.Validate("D01 Status", HelpDeskTicket."D01 Status"::WIP);
                end;

            'REASSIGNED':
                begin
                    if (HelpDeskTicket."D01 Status" = HelpDeskTicket."D01 Status"::Assigned) or
                       (HelpDeskTicket."D01 Status" = HelpDeskTicket."D01 Status"::WIP)
                    then begin
                        if AssignerNo = '' then
                            Error('Assigner No. is mandatory for Reassigned status.');

                        if Comment = '' then
                            Error('Comment is mandatory for Reassigned status.');

                        HelpDeskTicket.Validate("D01 Ticket Reassigned To", AssignerNo);
                        HelpDeskTicket.Validate("D01 Ticket Reassigned Comment", Comment);

                        HelpDeskTicket.Validate("D01 Status", HelpDeskTicket."D01 Status"::Reassigned);
                    end else
                        Error('Status must be Assigned or WIP.');
                end;

            'CLOSED':
                begin
                    if (HelpDeskTicket."D01 Status" = HelpDeskTicket."D01 Status"::Assigned) or
                       (HelpDeskTicket."D01 Status" = HelpDeskTicket."D01 Status"::WIP) or
                       (HelpDeskTicket."D01 Status" = HelpDeskTicket."D01 Status"::Reassigned)
                    then begin

                        if AssignerNo = '' then
                            Error('Assigner No. is mandatory for Closed status.');

                        if Comment = '' then
                            Error('Comment is mandatory for Closed status.');

                        // Update fields
                        HelpDeskTicket.Validate("D01 Ticket Resolved By", AssignerNo);
                        HelpDeskTicket.Validate("D01 Ticket Resolution Comments", Comment);

                        // Update status
                        HelpDeskTicket.Validate("D01 Status", HelpDeskTicket."D01 Status"::Closed);
                    end else
                        Error('Status must be Assigned, WIP or Reassigned.');
                end;

            // 'RE-OPEN':
            //     begin
            //         if (HelpDeskTicket."D01 Status" = HelpDeskTicket."D01 Status"::Reassigned) or
            //            (HelpDeskTicket."D01 Status" = HelpDeskTicket."D01 Status"::Closed)
            //         then
            //             HelpDeskTicket.Validate("D01 Status", HelpDeskTicket."D01 Status"::Assigned)
            //         else
            //             Error('Status must be Reassigned or Closed.');
            //     end;

            else
                exit(ApiHelper.CreateResponse(false,
                    'Invalid status. Valid values are ASSIGNED, WIP, REASSIGNED, CLOSED.',
                    '', ResponseToken));
        end;

        HelpDeskTicket.Modify(true);

        ResponseToken := ResponseObj.AsToken();

        exit(ApiHelper.CreateResponse(
            true,
            'Help Desk Ticket status updated successfully.',
            '',
            ResponseToken));
    end;

    procedure GetHelpdeskTicketCard(EmployeeNo: Code[20]): Text
    var
        HelpdeskTicket: Record "D01 HR Helpdesk Ticket";
        ApiHelper: Codeunit "D01 Api Helper";
        TicketObj: JsonObject;
        TicketArray: JsonArray;
        DataToken: JsonToken;
    begin
        HelpdeskTicket.Reset();
        HelpdeskTicket.SetRange("D01 Employee No.", EmployeeNo);

        if HelpdeskTicket.FindSet() then begin
            repeat
                Clear(TicketObj);

                TicketObj.Add('ticketNo', HelpdeskTicket."D01 Ticket No.");
                TicketObj.Add('ticketDate', Format(HelpdeskTicket."D01 Ticket Date", 0, '<Year4>-<Month,2>-<Day,2>'));
                TicketObj.Add('employeeNo', HelpdeskTicket."D01 Employee No.");
                TicketObj.Add('employeeName', HelpdeskTicket."D01 Employee Name");
                TicketObj.Add('categoryCode', HelpdeskTicket."D01 Code");
                TicketObj.Add('description', HelpdeskTicket."D01 Description");
                TicketObj.Add('ticketDueDate', Format(HelpdeskTicket."D01 Ticket Due Date", 0, '<Year4>-<Month,2>-<Day,2>'));
                TicketObj.Add('assistanceRequired', HelpdeskTicket."D01 Assistance Required");
                //TicketObj.Add('priority', Format(HelpdeskTicket."D01 Priority"));
                TicketObj.Add('status', Format(HelpdeskTicket."D01 Status"));

                TicketObj.Add('ticketAssignedTo', HelpdeskTicket."D01 Ticket Assigned To");
                TicketObj.Add('ticketAssignedToName', HelpdeskTicket."D01 Ticket Assigned To Name");

                TicketObj.Add('ticketReassignedTo', HelpdeskTicket."D01 Ticket Reassigned To");
                TicketObj.Add('ticketReassignedToName', HelpdeskTicket."D01 Ticket Reassigned To Name");
                TicketObj.Add('ticketReassignedComment', HelpdeskTicket."D01 Ticket Reassigned Comment");

                TicketObj.Add('ticketResolvedBy', HelpdeskTicket."D01 Ticket Resolved By");
                TicketObj.Add('ticketResolvedByName', HelpdeskTicket."D01 Ticket Resolved By Name");
                TicketObj.Add('ticketResolutionComments', HelpdeskTicket."D01 Ticket Resolution Comments");

                TicketArray.Add(TicketObj);
            until HelpdeskTicket.Next() = 0;

            DataToken := TicketArray.AsToken();
            exit(ApiHelper.CreateResponse(true, 'Helpdesk ticket details fetched successfully.', 'tickets', DataToken));
        end;

        Clear(DataToken);
        exit(ApiHelper.CreateResponse(false, 'No helpdesk ticket found.', '', DataToken));
    end;

    procedure GetAssignedHelpdeskTickets(EmployeeNo: Code[20]): Text
    var
        HelpdeskTicket: Record "D01 HR Helpdesk Ticket";
        ApiHelper: Codeunit "D01 Api Helper";
        TicketObj: JsonObject;
        TicketArray: JsonArray;
        DataToken: JsonToken;
    begin
        Clear(TicketArray);
        Clear(DataToken);

        if EmployeeNo = '' then
            exit(ApiHelper.CreateResponse(false, 'Employee No. is required.', '', DataToken));

        HelpdeskTicket.Reset();

        if HelpdeskTicket.FindSet() then begin
            repeat
                if (HelpdeskTicket."D01 Ticket Assigned To" = EmployeeNo) or
                   (HelpdeskTicket."D01 Ticket Reassigned To" = EmployeeNo)
                then begin

                    Clear(TicketObj);

                    TicketObj.Add('ticketNo', HelpdeskTicket."D01 Ticket No.");

                    TicketObj.Add('ticketDate', Format(HelpdeskTicket."D01 Ticket Date", 0, '<Year4>-<Month,2>-<Day,2>'));

                    TicketObj.Add('employeeNo', HelpdeskTicket."D01 Employee No.");

                    TicketObj.Add('employeeName', HelpdeskTicket."D01 Employee Name");

                    TicketObj.Add('categoryCode', HelpdeskTicket."D01 Code");

                    TicketObj.Add('description', HelpdeskTicket."D01 Description");

                    TicketObj.Add('ticketDueDate', Format(HelpdeskTicket."D01 Ticket Due Date", 0, '<Year4>-<Month,2>-<Day,2>'));

                    TicketObj.Add('assistanceRequired', HelpdeskTicket."D01 Assistance Required");

                    TicketObj.Add('status', Format(HelpdeskTicket."D01 Status"));

                    TicketObj.Add('ticketAssignedTo', HelpdeskTicket."D01 Ticket Assigned To");

                    TicketObj.Add('ticketAssignedToName', HelpdeskTicket."D01 Ticket Assigned To Name");

                    TicketObj.Add('ticketReassignedTo', HelpdeskTicket."D01 Ticket Reassigned To");

                    TicketObj.Add('ticketReassignedToName', HelpdeskTicket."D01 Ticket Reassigned To Name");

                    TicketObj.Add('ticketReassignedComment', HelpdeskTicket."D01 Ticket Reassigned Comment");

                    TicketObj.Add('ticketResolvedBy', HelpdeskTicket."D01 Ticket Resolved By");

                    TicketObj.Add('ticketResolvedByName', HelpdeskTicket."D01 Ticket Resolved By Name");

                    TicketObj.Add('ticketResolutionComments', HelpdeskTicket."D01 Ticket Resolution Comments");

                    TicketArray.Add(TicketObj);
                end;

            until HelpdeskTicket.Next() = 0;

            if TicketArray.Count > 0 then begin
                DataToken := TicketArray.AsToken();

                exit(ApiHelper.CreateResponse(true, 'Assigned helpdesk tickets fetched successfully.', 'tickets', DataToken));
            end;
        end;

        Clear(DataToken);

        exit(ApiHelper.CreateResponse(false, 'No helpdesk tickets assigned to or reassigned to this employee were found.', '', DataToken));
    end;

    procedure GetEmployeeAttendance(EmployeeNo: Code[20]; StartDate: Date; EndDate: Date): Text
    var
        DailyTimesheet: Record "D01 HR Daily Timesheet";
        AttendanceArray: JsonArray;
        AttendanceObj: JsonObject;
        DataToken: JsonToken;
        ApiHelper: Codeunit "D01 Api Helper";
    begin
        Clear(AttendanceArray);

        if EmployeeNo = '' then
            exit(ApiHelper.CreateResponse(false, 'Employee No. is required.', 'attendance', AttendanceArray.AsToken()));

        if StartDate = 0D then
            exit(ApiHelper.CreateResponse(false, 'Start Date is required.', 'attendance', AttendanceArray.AsToken()));

        if EndDate = 0D then
            exit(ApiHelper.CreateResponse(false, 'End Date is required.', 'attendance', AttendanceArray.AsToken()));

        if StartDate > EndDate then
            exit(ApiHelper.CreateResponse(false, 'Start Date cannot be greater than End Date.', 'attendance', AttendanceArray.AsToken()));

        // Employee + Date Range Filter
        DailyTimesheet.Reset();
        DailyTimesheet.SetRange("D01 Employee No.", EmployeeNo);
        DailyTimesheet.SetRange("D01 Date", StartDate, EndDate);

        if DailyTimesheet.FindSet() then begin
            repeat
                Clear(AttendanceObj);

                AttendanceObj.Add('employeeNo', DailyTimesheet."D01 Employee No.");

                AttendanceObj.Add('date', Format(DailyTimesheet."D01 Date", 0, '<Year4>-<Month,2>-<Day,2>'));

                AttendanceObj.Add('actualInTime', Format(DailyTimesheet."D01 Actual In-Time"));

                AttendanceObj.Add('actualOutTime', Format(DailyTimesheet."D01 Actual Out-Time"));

                AttendanceObj.Add('actualDurationHrs', DailyTimesheet."D01 Actual Duration (Hrs)");

                AttendanceObj.Add('timesheetType', Format(DailyTimesheet."D01 Timesheet Type"));

                AttendanceObj.Add('halfDay', Format(DailyTimesheet."D01 Half Day"));

                AttendanceObj.Add('Shift', DailyTimesheet."D01 Shift Code");

                AttendanceObj.Add('leaveCode', DailyTimesheet."D01 Leave Code");

                AttendanceObj.Add('Presence', DailyTimesheet."D01 Presence");

                AttendanceObj.Add('Absence', DailyTimesheet."D01 Absence");

                AttendanceObj.Add('Leave', DailyTimesheet."D01 Leave");

                AttendanceObj.Add('Weekly Off', DailyTimesheet."D01 Weekly Off");

                AttendanceObj.Add('Holiday', DailyTimesheet."D01 Holiday");

                AttendanceArray.Add(AttendanceObj);

            until DailyTimesheet.Next() = 0;
        end;

        DataToken := AttendanceArray.AsToken();

        if AttendanceArray.Count() = 0 then
            exit(ApiHelper.CreateResponse(true, 'No attendance records found for the given employee and date range.', 'attendance', DataToken));

        exit(ApiHelper.CreateResponse(true, 'Employee attendance retrieved successfully.', 'attendance', DataToken));
    end;

    procedure AttendanceRegularization(
        EmployeeNo: Code[20];
        DocType: Text[50];
        TimesheetDate: Date;
        ReasonDescription: Text[50];
        RInTime: Time;
        ROutTime: Time): Text
    var
        TimesheetRegularization: Record "D01 HR TimesheetRegularization";
        DataToken: JsonToken;
        Apihelper: Codeunit "D01 Api Helper";
        HREmployee_gRec: Record "D01 HR Employee";
        AttendanceRequestNo: Code[20];
    begin
        // -----------------------------
        // Validation
        // -----------------------------
        if EmployeeNo = '' then
            exit(Apihelper.CreateResponse(false, 'Employee No. must have a value', '', DataToken));

        if DocType = '' then
            exit(Apihelper.CreateResponse(false, 'Document Type must have a value', '', DataToken));

        if TimesheetDate = 0D then
            exit(Apihelper.CreateResponse(false, 'Regularization date must have a value', '', DataToken));

        if ReasonDescription = '' then
            exit(Apihelper.CreateResponse(false, 'Reason must have a value', '', DataToken));

        if RInTime = 0T then
            exit(Apihelper.CreateResponse(false, 'Regularization In Time must have a value', '', DataToken));

        if ROutTime = 0T then
            exit(Apihelper.CreateResponse(false, 'Regularization Out Time must have a value', '', DataToken));

        if RInTime >= ROutTime then
            exit(Apihelper.CreateResponse(false, 'Regularization In Time must be less than Out Time', '', DataToken));

        // -----------------------------
        // Validate Employee
        // -----------------------------
        if not HREmployee_gRec.Get(EmployeeNo) then
            exit(Apihelper.CreateResponse(false, StrSubstNo('Employee No. %1 does not exist.', EmployeeNo), '', DataToken));

        // -----------------------------
        // Validate Document Type
        // -----------------------------
        if not (
            (DocType = 'Miss Punch')
        // or
        // (DocType = 'Outdoor Duty') or
        // (DocType = 'Over Time') or
        // (DocType = 'Short Leave') or
        // (DocType = 'On Duty') or
        // (DocType = 'Presence+OfficeWork') or
        // (DocType = 'OfficeWork+Presence') or
        // (DocType = 'Absence') or
        // (DocType = 'LWP')
        ) then
            exit(Apihelper.CreateResponse(false, StrSubstNo('Invalid Document Type: %1', DocType), '', DataToken));

        TimesheetRegularization.Init();
        TimesheetRegularization."D01 No." := '';
        TimesheetRegularization.Insert(true);
        AttendanceRequestNo := TimesheetRegularization."D01 No.";

        TimesheetRegularization.Validate("D01 Employee No.", EmployeeNo);

        TimesheetRegularization.Validate("D01 Timesheet Date", TimesheetDate);

        TimesheetRegularization.Validate("D01 Reason", ReasonDescription);

        TimesheetRegularization.Validate("D01 In Time", RInTime);

        TimesheetRegularization.Validate("D01 Out Time", ROutTime);

        case DocType of
            'Miss Punch':
                TimesheetRegularization."D01 Document Type" :=
                    TimesheetRegularization."D01 Document Type"::"Miss Punch";

        // 'Outdoor Duty':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::"Outdoor Duty";

        // 'Over Time':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::"Over Time";

        // 'Short Leave':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::"Short Leave";

        // 'On Duty':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::"On Duty";

        // 'Presence+OfficeWork':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::"Presence+OfficeWork";

        // 'OfficeWork+Presence':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::"OfficeWork+Presence";

        // 'Absence':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::Absence;

        // 'LWP':
        //     TimesheetRegularization."D01 Document Type" :=
        //         TimesheetRegularization."D01 Document Type"::LWP;
        end;

        TimesheetRegularization.Modify(true);
        TimesheetRegularization.Reset();
        TimesheetRegularization.SetRange("D01 No.", AttendanceRequestNo);
        TimesheetRegularization.SetFilter("D01 Status", '%1', TimesheetRegularization."D01 Status"::Open);
        if TimesheetRegularization.FindFirst() then begin
            TimesheetRegularization.SendToApproval(TimesheetRegularization);
            TimesheetRegularization.Modify();
        end;

        exit(Apihelper.CreateResponse(true, 'Attendance Regularization ' + AttendanceRequestNo + ' created and sent for approval successfully.', '', DataToken));
    end;

    procedure GetRegularizationRequests(EmployeeNo: Code[20]): Text
    var
        TimesheetRegularization: Record "D01 HR TimesheetRegularization";
        Employee: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";
        JsonObj: JsonObject;
        JsonArray: JsonArray;
        DataToken: JsonToken;

    begin
        Clear(JsonArray);

        TimesheetRegularization.Reset();
        TimesheetRegularization.SetRange("D01 Employee No.", EmployeeNo);
        // TimesheetRegularization.SetRange("D01 Status", TimesheetRegularization."D01 Status"::"Pending Approval");
        TimesheetRegularization.SetFilter("D01 Status", '%1|%2|%3', TimesheetRegularization."D01 Status"::"Pending Approval", TimesheetRegularization."D01 Status"::Approved, TimesheetRegularization."D01 Status"::Rejected);

        if TimesheetRegularization.FindSet() then
            repeat
                Clear(JsonObj);

                JsonObj.Add('No.', TimesheetRegularization."D01 No.");

                JsonObj.Add('Document Type', Format(TimesheetRegularization."D01 Document Type"));

                JsonObj.Add('Timesheet Date', TimesheetRegularization."D01 Timesheet Date");

                JsonObj.Add('In Time', Format(TimesheetRegularization."D01 In Time"));

                JsonObj.Add('Out Time', Format(TimesheetRegularization."D01 Out Time"));

                JsonObj.Add('Status', Format(TimesheetRegularization."D01 Status"));

                JsonArray.Add(JsonObj);

            until TimesheetRegularization.Next() = 0;

        DataToken := JsonArray.AsToken();

        exit(
            ApiHelper.CreateResponse(true, 'regularization requests retrieved successfully.', 'data', DataToken));
    end;

    procedure LeaveRequestApproval(No: Code[20]; Status: Boolean): Text
    var
        HRLeaveRequest: Record "D01 HR Leave Request";
        LeaveRequestCancel: Codeunit "D01 HR Leave Request Mgmt.";
        ApiHelper: Codeunit "D01 Api Helper";
        DataObj: JsonObject;
        DataToken: JsonToken;
    begin
        HRLeaveRequest.Reset();
        HRLeaveRequest.SetRange("D01 Document Type", HRLeaveRequest."D01 Document Type"::Request);
        HRLeaveRequest.SetRange("D01 No.", No);

        if not HRLeaveRequest.FindFirst() then begin
            DataObj.Add('No', No);
            DataToken := DataObj.AsToken();

            exit(ApiHelper.CreateResponse(false, StrSubstNo('Leave Request %1 not found.', No), 'data', DataToken));
        end;

        HRLeaveRequest.TestField("D01 Status", HRLeaveRequest."D01 Status"::"Pending Approval");

        if Status then begin
            // TRUE = Approved
            HRLeaveRequest."D01 Status" := HRLeaveRequest."D01 Status"::Approved;

            HRLeaveRequest.Modify(true);

            Clear(DataObj);
            DataObj.Add('No', HRLeaveRequest."D01 No.");
            DataObj.Add('Status', true);

            DataToken := DataObj.AsToken();

            exit(ApiHelper.CreateResponse(true, 'Leave Request approved successfully.', 'data', DataToken));
        end;

        // FALSE = Rejected
        LeaveRequestCancel.LeaveRequestCancel(HRLeaveRequest);

        HRLeaveRequest."D01 Status" :=
            HRLeaveRequest."D01 Status"::Rejected;

        HRLeaveRequest.Modify(true);

        Clear(DataObj);
        DataObj.Add('No', HRLeaveRequest."D01 No.");
        DataObj.Add('Status', false);

        DataToken := DataObj.AsToken();

        exit(ApiHelper.CreateResponse(true, 'Leave Request rejected successfully.', 'data', DataToken));
    end;

    // procedure GetReporteeLeaveRequests(EmployeeNo: Code[20]) ResponseText: Text
    // var
    //     Employee: Record "D01 HR Employee";
    //     LeaveHeader: Record "D01 HR Leave Request";
    //     LeaveLine: Record "D01 HR Leave Request Line";
    //     Leavedes: Record "D01 HR Leave";


    //     ApiHelper: Codeunit "D01 Api Helper";

    //     DataObj: JsonObject;
    //     ReporteeObj: JsonObject;
    //     LeaveObj: JsonObject;
    //     AppliedLeaveObj: JsonObject;

    //     ReporteesArray: JsonArray;
    //     LeaveRequestsArray: JsonArray;
    //     AppliedLeavesArray: JsonArray;

    //     DataToken: JsonToken;
    //     HasReporteeLeaveRequest: Boolean;
    // begin

    //     Employee.Reset();
    //     Employee.SetRange("D01 No.", EmployeeNo);

    //     if not Employee.FindFirst() then
    //         exit(ApiHelper.CreateResponse(false, 'Employee not found.', '', DataToken));

    //     Employee.Reset();
    //     Employee.SetRange("D01 Reporting Manager", EmployeeNo);

    //     if Employee.FindSet() then begin
    //         repeat
    //             Clear(ReporteeObj);
    //             Clear(LeaveRequestsArray);

    //             LeaveHeader.Reset();
    //             LeaveHeader.SetRange("D01 Employee No.", Employee."D01 No.");
    //             LeaveHeader.SetRange("D01 Status", LeaveHeader."D01 Status"::"Pending Approval");

    //             if LeaveHeader.FindSet() then begin
    //                 HasReporteeLeaveRequest := true;

    //                 ReporteeObj.Add('employeeNo', Employee."D01 No.");
    //                 ReporteeObj.Add('employeeName', Employee."D01 Full Name");

    //                 repeat
    //                     Clear(LeaveObj);
    //                     Clear(AppliedLeavesArray);

    //                     LeaveObj.Add('No', LeaveHeader."D01 No.");
    //                     LeaveObj.Add('Status', Format(LeaveHeader."D01 Status"));
    //                     LeaveObj.Add('DocumentDate', Format(LeaveHeader."D01 Document Date", 0, 9));

    //                     LeaveHeader.CalcFields("D01 Total Leave");
    //                     LeaveObj.Add('TotalLeave', LeaveHeader."D01 Total Leave");

    //                     LeaveLine.Reset();
    //                     LeaveLine.SetRange("D01 Document No.", LeaveHeader."D01 No.");

    //                     if LeaveLine.FindSet() then begin
    //                         repeat
    //                             Clear(AppliedLeaveObj);

    //                             LeaveLine.CalcFields("D01 Leave");
    //                             LeaveLine.CalcFields("D01 Reason");

    //                             AppliedLeaveObj.Add('LeaveCode', LeaveLine."D01 Leave Code");

    //                             if Leavedes.Get(LeaveLine."D01 Leave Code") then
    //                                 AppliedLeaveObj.Add(
    //                                     'Description',
    //                                     Leavedes."D01 Description"
    //                                 )
    //                             else
    //                                 AppliedLeaveObj.Add(
    //                                     'Description',
    //                                     ''
    //                                 );

    //                             AppliedLeaveObj.Add(
    //                                 'StartDate',
    //                                 Format(LeaveLine."D01 Start Date", 0, 9)
    //                             );

    //                             AppliedLeaveObj.Add(
    //                                 'EndDate',
    //                                 Format(LeaveLine."D01 End Date", 0, 9)
    //                             );

    //                             AppliedLeaveObj.Add(
    //                                 'Reason',
    //                                 LeaveLine."D01 Reason"
    //                             );

    //                             AppliedLeaveObj.Add(
    //                                 'Leave',
    //                                 LeaveLine."D01 Leave"
    //                             );

    //                             AppliedLeavesArray.Add(AppliedLeaveObj);

    //                         until LeaveLine.Next() = 0;
    //                     end;

    //                     LeaveObj.Add(
    //                         'AppliedLeaves',
    //                         AppliedLeavesArray
    //                     );

    //                     LeaveRequestsArray.Add(LeaveObj);

    //                 until LeaveHeader.Next() = 0;

    //                 ReporteeObj.Add(
    //                     'LeaveRequests',
    //                     LeaveRequestsArray
    //                 );

    //                 ReporteesArray.Add(ReporteeObj);

    //             end;

    //         until Employee.Next() = 0;
    //     end;

    //     // Response
    //     DataObj.Add('ManagerNo', EmployeeNo);
    //     DataObj.Add('Reportees', ReporteesArray);

    //     DataToken := DataObj.AsToken();
    //     if HasReporteeLeaveRequest then begin

    //         exit(
    //             ApiHelper.CreateResponse(
    //                 true,
    //                 'Reportee leave requests fetched successfully.',
    //                 'data',
    //                 DataToken
    //             )
    //         );
    //     end else begin

    //         exit(
    //             ApiHelper.CreateResponse(
    //                 true,
    //                 'No Pending Leave Requests found for Reportees',
    //                 'data',
    //                 DataToken
    //             )
    //         );
    //     end;
    // end;
    procedure GetReporteeLeaveRequests(EmployeeNo: Code[20]) ResponseText: Text
    var
        Employee: Record "D01 HR Employee";
        LeaveHeader: Record "D01 HR Leave Request";
        LeaveLine: Record "D01 HR Leave Request Line";
        Leavedes: Record "D01 HR Leave";
        ApiHelper: Codeunit "D01 Api Helper";
        ResponseObj: JsonObject;
        LeaveObj: JsonObject;
        AppliedLeaveObj: JsonObject;
        RequestsArray: JsonArray;
        AppliedLeavesArray: JsonArray;
        AttachmentsArray: JsonArray;
        DataToken: JsonToken;
        HasReporteeLeaveRequest: Boolean;
        LeaveAttachment: Record "D01 Leave Attachment";
        LeaveLineDetail: Record "D01 HR Leave Request Line Det.";
        LeaveDateObj: JsonObject;
        LeaveDatesArray: JsonArray;
    begin

        // Check Manager Employee
        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        Employee.SetRange("D01 No.", EmployeeNo);

        if not Employee.FindFirst() then
            exit(ApiHelper.CreateResponse(false, 'Employee not found.', '', DataToken));

        // Get Reportees
        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        Employee.SetRange("D01 Reporting Manager", EmployeeNo);

        if Employee.FindSet() then begin
            repeat

                // Get Pending Approval Leave Requests
                LeaveHeader.Reset();
                LeaveHeader.SetRange("D01 Employee No.", Employee."D01 No.");
                LeaveHeader.SetRange("D01 Status", LeaveHeader."D01 Status"::"Pending Approval");

                if LeaveHeader.FindSet() then begin
                    HasReporteeLeaveRequest := true;

                    repeat

                        Clear(LeaveObj);
                        Clear(AppliedLeavesArray);
                        Clear(AttachmentsArray);

                        LeaveObj.Add('No', LeaveHeader."D01 No.");

                        LeaveObj.Add('employeeNo', Employee."D01 No.");

                        LeaveObj.Add('employeeName', Employee."D01 Full Name");

                        LeaveObj.Add('Status', Format(LeaveHeader."D01 Status"));

                        LeaveObj.Add('DocumentDate', Format(LeaveHeader."D01 Document Date", 0, 9));

                        LeaveHeader.CalcFields("D01 Total Leave");

                        LeaveObj.Add('TotalLeave', LeaveHeader."D01 Total Leave");


                        LeaveLine.Reset();
                        LeaveLine.SetRange("D01 Document No.", LeaveHeader."D01 No.");

                        if LeaveLine.FindSet() then begin
                            repeat

                                Clear(AppliedLeaveObj);

                                LeaveLine.CalcFields("D01 Leave");
                                LeaveLine.CalcFields("D01 Reason");

                                AppliedLeaveObj.Add('LeaveCode', LeaveLine."D01 Leave Code");

                                if Leavedes.Get(LeaveLine."D01 Leave Code") then begin
                                    AppliedLeaveObj.Add('Description', Leavedes."D01 Description");
                                end else begin
                                    AppliedLeaveObj.Add('Description', '');
                                end;

                                AppliedLeaveObj.Add('StartDate', Format(LeaveLine."D01 Start Date", 0, 9));

                                AppliedLeaveObj.Add('EndDate', Format(LeaveLine."D01 End Date", 0, 9));

                                AppliedLeaveObj.Add('Reason', LeaveLine."D01 Reason");

                                AppliedLeaveObj.Add('Leave', LeaveLine."D01 Leave");

                                LeaveLineDetail.Reset();
                                LeaveLineDetail.SetRange("D01 Document Type", LeaveLine."D01 Document Type");
                                LeaveLineDetail.SetRange("D01 Document No.", LeaveLine."D01 Document No.");
                                LeaveLineDetail.SetRange("D01 Document Line No.", LeaveLine."D01 Line No.");

                                if LeaveLineDetail.FindSet() then
                                    repeat
                                        Clear(LeaveDateObj);

                                        LeaveDateObj.Add('Date', Format(LeaveLineDetail."D01 Date", 0, 9));
                                        LeaveDateObj.Add('LeaveCode', LeaveLineDetail."D01 Leave Code");
                                        LeaveDateObj.Add('Leave', LeaveLineDetail."D01 Leave");
                                        LeaveDateObj.Add('HalfDay', Format(LeaveLineDetail."D01 Half Day"));

                                        LeaveDatesArray.Add(LeaveDateObj);
                                    until LeaveLineDetail.Next() = 0;

                                AppliedLeaveObj.Add('LeaveDates', LeaveDatesArray);

                                AppliedLeavesArray.Add(AppliedLeaveObj);

                            until LeaveLine.Next() = 0;
                        end;

                        LeaveObj.Add('AppliedLeaves', AppliedLeavesArray);

                        Clear(AttachmentsArray);

                        LeaveAttachment.Reset();
                        LeaveAttachment.SetRange("Leave Request No.", LeaveHeader."D01 No.");

                        if LeaveAttachment.FindSet() then
                            repeat
                                Clear(AppliedLeaveObj);

                                AppliedLeaveObj.Add('entryNo', LeaveAttachment."Entry No.");

                                AppliedLeaveObj.Add('filename', LeaveAttachment.Filename);

                                AppliedLeaveObj.Add('contentType', LeaveAttachment."Content Type");

                                AppliedLeaveObj.Add('fileSizeBytes', LeaveAttachment."File Size Bytes");

                                AppliedLeaveObj.Add('blobPath', LeaveAttachment."Blob Path");

                                AppliedLeaveObj.Add('eTag', LeaveAttachment."E-Tag");

                                AttachmentsArray.Add(AppliedLeaveObj);

                            until LeaveAttachment.Next() = 0;

                        LeaveObj.Add('Attachments', AttachmentsArray);


                        RequestsArray.Add(LeaveObj);

                    until LeaveHeader.Next() = 0;
                end;

            until Employee.Next() = 0;
        end;


        ResponseObj.Add('success', true);

        if HasReporteeLeaveRequest then begin
            ResponseObj.Add('message', 'Reportee leave requests fetched successfully.');
        end else begin
            ResponseObj.Add('message', 'No Pending Leave Requests found for Reportees');
        end;

        ResponseObj.Add('requests', RequestsArray);

        DataToken := ResponseObj.AsToken();

        exit(Format(DataToken));
    end;

    // procedure GetReporteeAttendaceRegularizationReqs(EmployeeNo: Code[20]) ResponseText: Text
    // var
    //     Employee: Record "D01 HR Employee";
    //     TimesheetRegularization: Record "D01 HR TimesheetRegularization";

    //     ApiHelper: Codeunit "D01 Api Helper";

    //     DataObj: JsonObject;
    //     ReporteeObj: JsonObject;
    //     RegularizationObj: JsonObject;

    //     ReporteesArray: JsonArray;
    //     RegularizationRequestsArray: JsonArray;

    //     DataToken: JsonToken;
    //     HasReporteeRequest: Boolean;
    // begin
    //     // Check Manager Employee
    //     Employee.Reset();
    //     Employee.SetRange("D01 No.", EmployeeNo);

    //     if not Employee.FindFirst() then
    //         exit(ApiHelper.CreateResponse(false, 'Employee not found.', '', DataToken));

    //     // Get Reportees
    //     Employee.Reset();
    //     Employee.SetRange("D01 Reporting Manager", EmployeeNo);

    //     if Employee.FindSet() then begin
    //         repeat
    //             Clear(ReporteeObj);
    //             Clear(RegularizationRequestsArray);

    //             // Get only Pending Approval requests
    //             TimesheetRegularization.Reset();
    //             TimesheetRegularization.SetRange("D01 Employee No.", Employee."D01 No.");

    //             TimesheetRegularization.SetRange("D01 Status", TimesheetRegularization."D01 Status"::"Pending Approval");

    //             if TimesheetRegularization.FindSet() then begin

    //                 HasReporteeRequest := true;

    //                 ReporteeObj.Add('employeeNo', Employee."D01 No.");

    //                 ReporteeObj.Add('employeeName', Employee."D01 Full Name");

    //                 repeat
    //                     Clear(RegularizationObj);

    //                     RegularizationObj.Add('No', TimesheetRegularization."D01 No.");

    //                     RegularizationObj.Add('DocumentType', Format(TimesheetRegularization."D01 Document Type"));

    //                     RegularizationObj.Add('TimesheetDate', Format(TimesheetRegularization."D01 Timesheet Date", 0, 9));

    //                     RegularizationObj.Add('InTime', Format(TimesheetRegularization."D01 In Time", 0, 9));

    //                     RegularizationObj.Add('OutTime', Format(TimesheetRegularization."D01 Out Time", 0, 9));

    //                     RegularizationObj.Add('Status', Format(TimesheetRegularization."D01 Status"));

    //                     RegularizationObj.Add('Reason', TimesheetRegularization."D01 Reason");

    //                     RegularizationRequestsArray.Add(RegularizationObj);

    //                 until TimesheetRegularization.Next() = 0;

    //                 ReporteeObj.Add('RegularizationRequests', RegularizationRequestsArray);

    //                 ReporteesArray.Add(ReporteeObj);

    //             end;

    //         until Employee.Next() = 0;
    //     end;

    //     // Response
    //     DataObj.Add('ManagerNo', EmployeeNo);

    //     DataObj.Add('Reportees', ReporteesArray);

    //     DataToken := DataObj.AsToken();

    //     if HasReporteeRequest then begin
    //         exit(ApiHelper.CreateResponse(true, 'Reportee attendance regularization requests fetched successfully.', 'data', DataToken));
    //     end else begin
    //         exit(ApiHelper.CreateResponse(true, 'No Pending Attendance Regularization Requests found for Reportees.', 'data', DataToken));
    //     end;
    // end;
    procedure GetReporteeAttendaceRegularizationReqs(EmployeeNo: Code[20]) ResponseText: Text
    var
        Employee: Record "D01 HR Employee";
        TimesheetRegularization: Record "D01 HR TimesheetRegularization";
        ApiHelper: Codeunit "D01 Api Helper";

        RegularizationObj: JsonObject;
        RequestsArray: JsonArray;
        DataToken: JsonToken;

        HasReporteeRequest: Boolean;
    begin

        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        Employee.SetRange("D01 No.", EmployeeNo);

        if not Employee.FindFirst() then
            exit(ApiHelper.CreateResponse(false, 'Employee not found.', '', DataToken));

        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        Employee.SetRange("D01 Reporting Manager", EmployeeNo);

        if Employee.FindSet() then begin
            repeat

                TimesheetRegularization.Reset();
                TimesheetRegularization.SetRange("D01 Employee No.", Employee."D01 No.");

                TimesheetRegularization.SetRange("D01 Status", TimesheetRegularization."D01 Status"::"Pending Approval");

                if TimesheetRegularization.FindSet() then begin
                    HasReporteeRequest := true;

                    repeat
                        Clear(RegularizationObj);

                        RegularizationObj.Add(
                            'No',
                            TimesheetRegularization."D01 No."
                        );

                        RegularizationObj.Add(
                            'employeeNo',
                            Employee."D01 No."
                        );

                        RegularizationObj.Add(
                            'employeeName',
                            Employee."D01 Full Name"
                        );

                        RegularizationObj.Add(
                            'DocumentType',
                            Format(TimesheetRegularization."D01 Document Type")
                        );

                        RegularizationObj.Add(
                            'TimesheetDate',
                            Format(
                                TimesheetRegularization."D01 Timesheet Date",
                                0,
                                9
                            )
                        );

                        RegularizationObj.Add(
                            'InTime',
                            Format(
                                TimesheetRegularization."D01 In Time",
                                0,
                                9
                            )
                        );

                        RegularizationObj.Add(
                            'OutTime',
                            Format(
                                TimesheetRegularization."D01 Out Time",
                                0,
                                9
                            )
                        );

                        RegularizationObj.Add(
                            'Status',
                            Format(TimesheetRegularization."D01 Status")
                        );

                        RegularizationObj.Add(
                            'Reason',
                            TimesheetRegularization."D01 Reason"
                        );

                        RequestsArray.Add(RegularizationObj);

                    until TimesheetRegularization.Next() = 0;
                end;

            until Employee.Next() = 0;
        end;

        DataToken := RequestsArray.AsToken();

        if HasReporteeRequest then begin
            exit(
                ApiHelper.CreateResponse(
                    true,
                    'Reportee attendance regularization requests fetched successfully.',
                    'requests',
                    DataToken
                )
            );
        end else begin
            exit(
                ApiHelper.CreateResponse(
                    true,
                    'No Pending Attendance Regularization Requests found for Reportees.',
                    'requests',
                    DataToken
                )
            );
        end;
    end;

    procedure AttendanceRegularizationApproval(No: Code[20]; IsApproved: Boolean): Text
    var
        AttendRegular: Record "D01 HR TimesheetRegularization";
        HRDailyTimesheet: Record "D01 HR Daily Timesheet";
        HRShift: Record "D01 HR Shift";
        ApiHelper: Codeunit "D01 Api Helper";
        DataToken: JsonToken;
        Status: Text;
    begin
        // Validate Document No.
        if No = '' then
            exit(ApiHelper.CreateResponse(false, 'Regularization Document No. is required.', '', DataToken));

        // Find Regularization Document
        AttendRegular.Reset();
        AttendRegular.SetRange("D01 No.", No);

        if not AttendRegular.FindFirst() then
            exit(ApiHelper.CreateResponse(false, StrSubstNo('Regularization Document %1 not found.', No), '', DataToken));

        if IsApproved then begin

            if AttendRegular."D01 Status" <>
               AttendRegular."D01 Status"::"Pending Approval" then
                exit(ApiHelper.CreateResponse(false, 'Document must be in Pending Approval status.', '', DataToken));

            AttendRegular.CheckLeaveRequestApproval(AttendRegular);

            AttendRegular."D01 Status" := AttendRegular."D01 Status"::Approved;

            AttendRegular.Modify();

            AttendRegular.PostTimesheetRegularization(AttendRegular);

            Status := 'Approved';

        end
        else begin

            HRDailyTimesheet.Reset();
            HRDailyTimesheet.SetRange("D01 Employee No.", AttendRegular."D01 Employee No.");
            HRDailyTimesheet.SetRange("D01 Date", AttendRegular."D01 Timesheet Date");

            if HRDailyTimesheet.FindFirst() then begin

                if HRDailyTimesheet."D01 Status" =
                   HRDailyTimesheet."D01 Status"::Locked then
                    exit(ApiHelper.CreateResponse(false, 'Timesheet is Under Locked Stage.', '', DataToken));

                Clear(HRDailyTimesheet."D01 Timesheet Regulariz No.");

                HRDailyTimesheet."D01 Timesheet Regulariz Type" := HRDailyTimesheet."D01 Timesheet Regulariz Type"::" ";

                if AttendRegular."D01 Status" = AttendRegular."D01 Status"::Approved then begin

                    Clear(HRDailyTimesheet."D01 Actual In-Time");
                    Clear(HRDailyTimesheet."D01 Actual Out-Time");
                    Clear(HRDailyTimesheet."D01 Actual Duration (Hrs)");
                    Clear(HRDailyTimesheet."D01 Reason");

                    HRDailyTimesheet.Validate("D01 Actual In-Time", AttendRegular."D01 Actual In Time");

                    HRDailyTimesheet.Validate("D01 Actual Out-Time", AttendRegular."D01 Actual Out Time");

                    HRDailyTimesheet.TestField("D01 Shift Code");

                    if HRDailyTimesheet."D01 Timesheet Type" = HRDailyTimesheet."D01 Timesheet Type"::Leave then begin

                        if HRDailyTimesheet."D01 Half Day" <> HRDailyTimesheet."D01 Half Day"::" " then begin

                            HRShift.Reset();
                            HRShift.SetRange("D01 Code", HRDailyTimesheet."D01 Shift Code");

                            if HRShift.FindFirst() then begin

                                if HRDailyTimesheet."D01 Actual Duration (Hrs)" >= HRShift."D01 Half Day Hours" then begin

                                    HRDailyTimesheet."D01 Presence" := 0.5;
                                    HRDailyTimesheet."D01 Absence" := 0;
                                end;
                            end;
                        end;

                    end else begin

                        HRDailyTimesheet.Validate("D01 Timesheet Type", HRDailyTimesheet."D01 Timesheet Type"::Absence);

                        HRDailyTimesheet.Validate("D01 Half Day", HRDailyTimesheet."D01 Half Day"::" ");

                        HRShift.Reset();
                        HRShift.SetRange("D01 Code", HRDailyTimesheet."D01 Shift Code");

                        if HRShift.FindFirst() then begin

                            if
                                (HRDailyTimesheet."D01 Actual Duration (Hrs)" >=
                                 HRShift."D01 Half Day Hours")
                                and
                                (HRDailyTimesheet."D01 Actual Duration (Hrs)" <
                                 HRShift."D01 Full Day Hours")
                            then begin

                                HRDailyTimesheet."D01 Timesheet Type" := HRDailyTimesheet."D01 Timesheet Type"::Presence;

                                HRDailyTimesheet."D01 Half Day" := HRDailyTimesheet."D01 Half Day"::"Half Day Presence";

                                HRDailyTimesheet.TestStatus();
                                HRDailyTimesheet.CheckLeave();
                                HRDailyTimesheet.UpdateDayStatus(1);
                            end;

                            if HRDailyTimesheet."D01 Actual Duration (Hrs)" >= HRShift."D01 Full Day Hours" then begin

                                HRDailyTimesheet.Validate("D01 Timesheet Type", HRDailyTimesheet."D01 Timesheet Type"::Presence);

                                HRDailyTimesheet."D01 Half Day" := HRDailyTimesheet."D01 Half Day"::" ";
                            end;

                            if HRDailyTimesheet."D01 Actual Duration (Hrs)" < HRShift."D01 Half Day Hours" then begin

                                HRDailyTimesheet.Validate("D01 Timesheet Type", HRDailyTimesheet."D01 Timesheet Type"::Absence);
                            end;
                        end;
                    end;

                    HRDailyTimesheet.Modify();
                end;
            end;

            AttendRegular."D01 Status" := AttendRegular."D01 Status"::Rejected;

            AttendRegular.Modify();

            Status := 'Rejected';
        end;

        exit(ApiHelper.CreateResponse(true, StrSubstNo('Attendance regularization %1 successfully.', Status), '', DataToken));
    end;

    local procedure AddEmployeeField(
    var DataArray: JsonArray;
    FieldName: Text;
    FieldType: Text;
    IsEditable: Boolean;
    Label: Text;
    Hint: Text;
    Value: JsonToken;
    Options: JsonArray)
    var
        FieldObj: JsonObject;
    begin
        Clear(FieldObj);

        FieldObj.Add('fieldName', FieldName);
        FieldObj.Add('type', FieldType);
        FieldObj.Add('isEditable', IsEditable);
        FieldObj.Add('label', Label);
        FieldObj.Add('hint', Hint);
        FieldObj.Add('value', Value);
        FieldObj.Add('options', Options);

        DataArray.Add(FieldObj);
    end;

    local procedure CreateTextToken(Value: Text): JsonToken
    var
        Token: JsonToken;
        JsonValue: JsonValue;
    begin
        JsonValue.SetValue(Value);
        Token := JsonValue.AsToken();

        exit(Token);
    end;

    procedure Login_Config(ApiEndpoint: Text; EmployeeNo: Code[20]): Text
    var
        Employee: Record "D01 HR Employee";
        Department: Record "D01 HR Departments";
        ReportingManager: Record "D01 HR Employee";
        ApprovingManager: Record "D01 HR Employee";
        ApiHelper: codeunit "D01 Api Helper";

        DataToken: JsonToken;
        DataArray: JsonArray;
        Options: JsonArray;
        ValueToken: JsonToken;

    begin

        if ApiEndpoint <> 'WebMobileEssApi_LoginUser' then
            exit(ApiHelper.CreateResponse(false, 'Invalid API Endpoint: ' + ApiEndpoint, '', DataToken));

        if not Employee.Get(EmployeeNo) then
            exit(ApiHelper.CreateResponse(false, 'Employee not found: ' + EmployeeNo, '', DataToken));


        // Employee ID
        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 No.");

        AddEmployeeField(
            DataArray,
            'EmployeeID',
            'Code',
            false,
            'Employee ID',
            'Unique identification number of the employee.',
            ValueToken,
            Options
        );


        // First Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 First Name");

        AddEmployeeField(
            DataArray,
            'FirstName',
            'Text',
            false,
            'First Name',
            'First name of the employee.',
            ValueToken,
            Options
        );


        // Middle Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Middle Name");

        AddEmployeeField(
            DataArray,
            'MiddleName',
            'Text',
            false,
            'Middle Name',
            'Middle name of the employee.',
            ValueToken,
            Options
        );


        // Last Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Last Name");

        AddEmployeeField(
            DataArray,
            'LastName',
            'Text',
            false,
            'Last Name',
            'Last name of the employee.',
            ValueToken,
            Options
        );


        // Employee Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Full Name");

        AddEmployeeField(
            DataArray,
            'EmployeeName',
            'Text',
            false,
            'Employee Name',
            'Full name of the employee.',
            ValueToken,
            Options
        );


        // Email

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 E-Mail");

        AddEmployeeField(
            DataArray,
            'Email',
            'Text',
            true,
            'Email',
            'Personal email address of the employee.',
            ValueToken,
            Options
        );


        // Company Email

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Company E-Mail");

        AddEmployeeField(
            DataArray,
            'Company Email',
            'Text',
            false,
            'Company Email',
            'Official company email address.',
            ValueToken,
            Options
        );


        // Mobile Phone

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Mobile Phone No.");

        AddEmployeeField(
            DataArray,
            'Mobile Phone No.',
            'Text',
            true,
            'Mobile Phone Number',
            'Mobile phone number of the employee.',
            ValueToken,
            Options
        );


        // Phone

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Phone No.");

        AddEmployeeField(
            DataArray,
            'Phone No.',
            'Text',
            true,
            'Phone Number',
            'Phone number of the employee.',
            ValueToken,
            Options
        );


        // Emergency Phone

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Emergency Phone No.");

        AddEmployeeField(
            DataArray,
            'Emergency Phone No.',
            'Text',
            true,
            'Emergency Phone Number',
            'Emergency contact phone number.',
            ValueToken,
            Options
        );


        // Present Address

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Address");

        AddEmployeeField(
            DataArray,
            'PresentAddress',
            'Text',
            true,
            'Present Address',
            'Current residential address of the employee.',
            ValueToken,
            Options
        );


        // Present Address 2

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Address 2");

        AddEmployeeField(
            DataArray,
            'PresentAddress2',
            'Text',
            true,
            'Present Address 2',
            'Additional present address information.',
            ValueToken,
            Options
        );


        // Permanent Address

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Present  Address");

        AddEmployeeField(
            DataArray,
            'PermentAddress',
            'Text',
            true,
            'Permanent Address',
            'Permanent residential address of the employee.',
            ValueToken,
            Options
        );


        // Permanent Address 2

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Present  Address 2");

        AddEmployeeField(
            DataArray,
            'PermentAddress2',
            'Text',
            true,
            'Permanent Address 2',
            'Additional permanent address information.',
            ValueToken,
            Options
        );


        // Country Code

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Country Code");

        AddEmployeeField(
            DataArray,
            'Country Code',
            'Code',
            true,
            'Country',
            'Country code of the employee.',
            ValueToken,
            Options
        );


        // Post Code

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Post Code");

        AddEmployeeField(
            DataArray,
            'Post Code/City',
            'Code',
            true,
            'Post Code',
            'Postal code of the employee address.',
            ValueToken,
            Options
        );


        // City

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 City");

        AddEmployeeField(
            DataArray,
            'City',
            'Text',
            true,
            'City',
            'City of the employee address.',
            ValueToken,
            Options
        );


        // State

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 State Code");

        AddEmployeeField(
            DataArray,
            'State Code',
            'Code',
            true,
            'State',
            'State code of the employee address.',
            ValueToken,
            Options
        );


        // Employee Status

        Clear(Options);
        ValueToken := CreateTextToken(Format(Employee."D01 Employee Status"));

        AddEmployeeField(
            DataArray,
            'Employee Status',
            'Enum',
            false,
            'Employee Status',
            'Current employment status of the employee.',
            ValueToken,
            Options
        );


        // Employment Date

        Clear(Options);
        ValueToken := CreateTextToken(
            Format(Employee."D01 Employment Date", 0, 9)
        );

        AddEmployeeField(
            DataArray,
            'Employment Date',
            'Date',
            false,
            'Employment Date',
            'Date on which the employee joined the organization.',
            ValueToken,
            Options
        );


        // Confirmation Date

        Clear(Options);
        ValueToken := CreateTextToken(
            Format(Employee."D01 Confirmation Date", 0, 9)
        );

        AddEmployeeField(
            DataArray,
            'Conformation Date',
            'Date',
            false,
            'Confirmation Date',
            'Date on which the employee was confirmed.',
            ValueToken,
            Options
        );


        // Base Location

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Base Location");

        AddEmployeeField(
            DataArray,
            'Base Location',
            'Text',
            false,
            'Base Location',
            'Primary work location of the employee.',
            ValueToken,
            Options
        );


        // Current Location

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Current Location");

        AddEmployeeField(
            DataArray,
            'Current Location',
            'Text',
            false,
            'Current Location',
            'Current work location of the employee.',
            ValueToken,
            Options
        );


        // Department Code

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Global Dimension 1 Code");

        AddEmployeeField(
            DataArray,
            'Department Code',
            'Code',
            false,
            'Department Code',
            'Code of the employee department.',
            ValueToken,
            Options
        );


        // Department

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Department");

        AddEmployeeField(
            DataArray,
            'Department',
            'Code',
            false,
            'Department',
            'Department assigned to the employee.',
            ValueToken,
            Options
        );


        // Department Description

        Clear(Options);

        if Department.Get(Employee."D01 Department") then
            ValueToken := CreateTextToken(Department."D01 Description")
        else
            ValueToken := CreateTextToken('');

        AddEmployeeField(
            DataArray,
            'Department Description',
            'Text',
            false,
            'Department',
            'Description of the employee department.',
            ValueToken,
            Options
        );


        // Sub Department

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Sub Department");

        AddEmployeeField(
            DataArray,
            'Sub Department',
            'Code',
            false,
            'Sub Department',
            'Sub department assigned to the employee.',
            ValueToken,
            Options
        );


        // Sub Department Description

        Clear(Options);

        if Department.Get(Employee."D01 Sub Department") then
            ValueToken := CreateTextToken(Department."D01 Description")
        else
            ValueToken := CreateTextToken('');

        AddEmployeeField(
            DataArray,
            'Sub Department Description',
            'Text',
            false,
            'Sub Department',
            'Description of the employee sub department.',
            ValueToken,
            Options
        );


        // Job Title

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Job Title");

        AddEmployeeField(
            DataArray,
            'Job Title',
            'Text',
            false,
            'Job Title',
            'Job title of the employee.',
            ValueToken,
            Options
        );


        // Status

        Clear(Options);
        ValueToken := CreateTextToken(Format(Employee."D01 Status"));

        AddEmployeeField(
            DataArray,
            'Status',
            'Enum',
            false,
            'Status',
            'Current status of the employee record.',
            ValueToken,
            Options
        );


        // Designation

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Designation");

        AddEmployeeField(
            DataArray,
            'Designation',
            'Text',
            false,
            'Designation',
            'Current designation of the employee.',
            ValueToken,
            Options
        );


        // Reporting Manager

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Reporting Manager");

        AddEmployeeField(
            DataArray,
            'Reporting Manager',
            'Code',
            false,
            'Reporting Manager',
            'Employee number of the reporting manager.',
            ValueToken,
            Options
        );


        // Reporting Manager Name

        Clear(Options);

        if ReportingManager.Get(Employee."D01 Reporting Manager") then
            ValueToken := CreateTextToken(ReportingManager."D01 Full Name")
        else
            ValueToken := CreateTextToken('');

        AddEmployeeField(
            DataArray,
            'Reporting Manager Name',
            'Text',
            false,
            'Reporting Manager',
            'Name of the reporting manager.',
            ValueToken,
            Options
        );


        // Approving Manager

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Approving Manager");

        AddEmployeeField(
            DataArray,
            'Approving Manager',
            'Code',
            false,
            'Approving Manager',
            'Employee number of the approving manager.',
            ValueToken,
            Options
        );


        // Approving Manager Name

        Clear(Options);

        if ApprovingManager.Get(Employee."D01 Approving Manager") then
            ValueToken := CreateTextToken(ApprovingManager."D01 Full Name")
        else
            ValueToken := CreateTextToken('');

        AddEmployeeField(
            DataArray,
            'Approving Manager Name',
            'Text',
            false,
            'Approving Manager',
            'Name of the approving manager.',
            ValueToken,
            Options
        );


        // Employee Type

        Clear(Options);
        ValueToken := CreateTextToken(Format(Employee."D01 Employee Type"));

        AddEmployeeField(
            DataArray,
            'Employee Type',
            'Enum',
            false,
            'Employee Type',
            'Type of employment of the employee.',
            ValueToken,
            Options
        );


        // Highest Qualification

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Highest Qualification");

        AddEmployeeField(
            DataArray,
            'Highest Qualification',
            'Text',
            true,
            'Highest Qualification',
            'Highest educational qualification of the employee.',
            ValueToken,
            Options
        );


        // Father Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Father Name");

        AddEmployeeField(
            DataArray,
            'Father Name',
            'Text',
            true,
            'Father Name',
            'Father name of the employee.',
            ValueToken,
            Options
        );


        // Father Occupation

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Father Occupation");

        AddEmployeeField(
            DataArray,
            'Father Occupation',
            'Text',
            true,
            'Father Occupation',
            'Occupation of the employee father.',
            ValueToken,
            Options
        );


        // Mother Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Mother Name");

        AddEmployeeField(
            DataArray,
            'Mother Name',
            'Text',
            true,
            'Mother Name',
            'Mother name of the employee.',
            ValueToken,
            Options
        );


        // Gender

        Clear(Options);

        Options.Add('Male');
        Options.Add('Female');
        Options.Add('Other');

        ValueToken := CreateTextToken(
            Format(Employee."D01 Gender")
        );

        AddEmployeeField(
            DataArray,
            'Gender',
            'Enum',
            true,
            'Gender',
            'Gender of the employee.',
            ValueToken,
            Options
        );


        // Birth Date

        Clear(Options);
        ValueToken := CreateTextToken(
            Format(Employee."D01 Birth Date", 0, 9)
        );

        AddEmployeeField(
            DataArray,
            'Birth Date',
            'Date',
            true,
            'Birth Date',
            'Date of birth of the employee.',
            ValueToken,
            Options
        );


        // Age

        Clear(Options);
        ValueToken := CreateTextToken(
            Format(Employee."D01 Age")
        );

        AddEmployeeField(
            DataArray,
            'Age',
            'Integer',
            false,
            'Age',
            'Current age of the employee.',
            ValueToken,
            Options
        );


        // Marital Status

        Clear(Options);

        ValueToken := CreateTextToken(
            Format(Employee."D01 Martial status")
        );

        AddEmployeeField(
            DataArray,
            'Marital Status',
            'Enum',
            true,
            'Marital Status',
            'Marital status of the employee.',
            ValueToken,
            Options
        );


        // Spouse Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Spouse Name");

        AddEmployeeField(
            DataArray,
            'Spouse Name',
            'Text',
            true,
            'Spouse Name',
            'Name of the employee spouse.',
            ValueToken,
            Options
        );


        // Blood Group

        Clear(Options);

        Options.Add('A+');
        Options.Add('A-');
        Options.Add('B+');
        Options.Add('B-');
        Options.Add('AB+');
        Options.Add('AB-');
        Options.Add('O+');
        Options.Add('O-');

        ValueToken := CreateTextToken(
            Format(Employee."D01 Blood Group")
        );

        AddEmployeeField(
            DataArray,
            'Blood Group',
            'Enum',
            true,
            'Blood Group',
            'Blood group of the employee.',
            ValueToken,
            Options
        );


        // Notice Period

        Clear(Options);
        ValueToken := CreateTextToken(
            Format(Employee."D01 Notice Period")
        );

        AddEmployeeField(
            DataArray,
            'Notice Period',
            'Integer',
            false,
            'Notice Period',
            'Notice period applicable to the employee.',
            ValueToken,
            Options
        );


        // Bank Name

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Bank Name");

        AddEmployeeField(
            DataArray,
            'Bank Name',
            'Text',
            true,
            'Bank Name',
            'Name of the employee bank.',
            ValueToken,
            Options
        );


        // Bank Branch

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Bank Branch");

        AddEmployeeField(
            DataArray,
            'Bank Branch',
            'Text',
            true,
            'Bank Branch',
            'Bank branch of the employee.',
            ValueToken,
            Options
        );


        // Bank IFSC

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Bank IFSC No.");

        AddEmployeeField(
            DataArray,
            'Bank IFSC No.',
            'Text',
            true,
            'Bank IFSC',
            'IFSC code of the employee bank account.',
            ValueToken,
            Options
        );


        // Aadhar / Bank Account

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Bank Account No.");

        AddEmployeeField(
            DataArray,
            'Aadhar Card Number',
            'Text',
            false,
            'Aadhar Card Number',
            'Aadhar identification number.',
            ValueToken,
            Options
        );


        // PAN

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 Aadhaar Card No.");

        AddEmployeeField(
            DataArray,
            'PAN Number',
            'Text',
            false,
            'PAN Number',
            'Permanent Account Number of the employee.',
            ValueToken,
            Options
        );


        // UAN

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 UAN No");

        AddEmployeeField(
            DataArray,
            'UAN Number',
            'Text',
            false,
            'UAN Number',
            'Universal Account Number of the employee.',
            ValueToken,
            Options
        );


        // PF Number

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 PF No.");

        AddEmployeeField(
            DataArray,
            'PF number',
            'Text',
            false,
            'PF Number',
            'Provident Fund number of the employee.',
            ValueToken,
            Options
        );


        // ESIC

        Clear(Options);
        ValueToken := CreateTextToken(Employee."D01 ESI No.");

        AddEmployeeField(
            DataArray,
            'ESIC Number',
            'Text',
            false,
            'ESIC Number',
            'ESIC insurance number of the employee.',
            ValueToken,
            Options
        );


        // Final Response


        DataToken := DataArray.AsToken();

        exit(
            ApiHelper.CreateResponse(
                true,
                'API field information fetched successfully.',
                'data',
                DataToken
            )
        );
    end;

    procedure GetAllowedCompanies(): Text
    var
        Company: Record Company;
        AccessControl: Record "Access Control";
        CompanyArray: JsonArray;
        CompanyObj: JsonObject;
        ResponseObj: JsonObject;
        JsonText: Text;
        CurrentUserSecurityId: Guid;
        HasAccess: Boolean;
    begin
        CurrentUserSecurityId := UserSecurityId();

        Company.Reset();

        if Company.FindSet() then
            repeat
                HasAccess := false;

                AccessControl.Reset();
                AccessControl.SetRange(
                    "User Security ID",
                    CurrentUserSecurityId
                );

                if AccessControl.FindSet() then
                    repeat
                        // Blank Company Name = access to ALL companies
                        if AccessControl."Company Name" = '' then begin
                            HasAccess := true;
                            break;
                        end;

                        // Company-specific access
                        if AccessControl."Company Name" = Company.Name then begin
                            HasAccess := true;
                            break;
                        end;

                    until AccessControl.Next() = 0;

                if HasAccess then begin
                    Clear(CompanyObj);

                    CompanyObj.Add('name', Company.Name);
                    CompanyObj.Add('displayName', Company."Display Name");
                    CompanyObj.Add(
                        'evaluationCompany',
                        Company."Evaluation Company"
                    );

                    CompanyArray.Add(CompanyObj);
                end;

            until Company.Next() = 0;

        ResponseObj.Add('success', true);
        ResponseObj.Add(
            'message',
            'Allowed companies fetched successfully.'
        );
        ResponseObj.Add('data', CompanyArray);

        ResponseObj.WriteTo(JsonText);

        exit(JsonText);
    end;

    procedure GetSupportContacts(): Text
    var
        SupportContact: Record "D01 Support Contact Setup";
        SupportContactObj: JsonObject;
        SupportContactsArr: JsonArray;
        DataToken: JsonToken;
        ResponseText: Text;
        ApiHelper: Codeunit "D01 Api Helper";
    begin
        SupportContact.Reset();
        SupportContact.SetRange(Active, true);

        if SupportContact.FindSet() then
            repeat
                Clear(SupportContactObj);

                SupportContactObj.Add('supportType', SupportContact."Support Type");

                SupportContactObj.Add('email', SupportContact."Support Email");

                SupportContactObj.Add('mobileNo', SupportContact."Mobile No.");

                SupportContactObj.Add('active', SupportContact.Active);

                SupportContactsArr.Add(SupportContactObj);
            until SupportContact.Next() = 0;

        DataToken := SupportContactsArr.AsToken();

        ResponseText := ApiHelper.CreateResponse(true, 'Support contacts fetched successfully.', 'data', DataToken);

        exit(ResponseText);
    end;

    procedure GenerateSalarySlip(empno: Code[20]; yearcode: Code[20]; periodcode: Code[20]): Text
    var
        TempBlob: Codeunit "Temp Blob";
        OutStr: OutStream;
        RecRef: RecordRef;
        Base64EncodedString: Text;
        InStream: InStream;
        Base64: Codeunit "Base64 Convert";
        HRSalaryLine: Record "D01 HR Salary Line";
        HRPayrollPriod: Record "D01 HR Payroll Period Line";
        ApiHelper: Codeunit "D01 Api Helper";
        DataObj: JsonObject;
        DataToken: JsonToken;
        ResponseText: Text;
    begin
        HRSalaryLine.Reset();
        HRSalaryLine.SetRange("D01 Employee No.", empno);
        HRSalaryLine.SetRange("D01 Year Code", yearcode);
        HRSalaryLine.SetRange("D01 Period Code", periodcode);
        HRSalaryLine.SetRange(
            "D01 Document Status",
            HRSalaryLine."D01 Document Status"::Posted);

        if HRSalaryLine.FindFirst() then begin
            HRSalaryLine.SetRecFilter();
            RecRef.GetTable(HRSalaryLine);

            TempBlob.CreateOutStream(OutStr);
            Report.SaveAs(Report::"D01 HR Employee Salary Slip", '', ReportFormat::Pdf, OutStr, RecRef);

            TempBlob.CreateInStream(InStream);
            Base64EncodedString := Base64.ToBase64(InStream);

            DataObj.Add('fileData', Base64EncodedString);
            DataObj.WriteTo(ResponseText);
            DataToken.ReadFrom(ResponseText);

            exit(ApiHelper.SuccessResponse('Salary slip generated successfully.', DataToken));
        end else begin
            HRPayrollPriod.Reset();
            HRPayrollPriod.SetRange("D01 Period Code", periodcode);

            if HRPayrollPriod.FindFirst() then
                exit(
                    ApiHelper.ErrorResponse(StrSubstNo('Salary not processed for the month (%1) %2', periodcode, HRPayrollPriod."D01 Name")))
            else
                exit(
                    ApiHelper.ErrorResponse(StrSubstNo('Salary not processed for the month (%1).', periodcode)));
        end;
    end;

    procedure GetPayrollPeriodList(EmployeeNo: Code[20]): Text
    var
        PayrollPeriod: Record "D01 HR Payroll Period";
        HREmployee: Record "D01 HR Employee";
        ApiHelper: Codeunit "D01 Api Helper";
        DataObj: JsonObject;
        DataArray: JsonArray;
        DataToken: JsonToken;
        FirstEmploymentDate: Date;
    begin

        HREmployee.Reset();
        HREmployee.SetRange("D01 Status", HREmployee."D01 Status"::Active);
        HREmployee.SetRange("D01 No.", EmployeeNo);

        if not HREmployee.FindFirst() then
            exit(ApiHelper.ErrorResponse('Employee does not exist.'));

        FirstEmploymentDate := HREmployee."D01 Employment Date";

        if FirstEmploymentDate = 0D then
            exit(ApiHelper.ErrorResponse('Employment Date is not available for this employee.'));

        PayrollPeriod.Reset();
        PayrollPeriod.SetRange("D01 Year Type", PayrollPeriod."D01 Year Type"::"Financial Year");

        PayrollPeriod.SetFilter("D01 Ending Date", '>=%1', FirstEmploymentDate);

        if PayrollPeriod.FindSet() then
            repeat
                Clear(DataObj);

                DataObj.Add('yearCode', PayrollPeriod."D01 Year Code");
                DataObj.Add('yearcodedescription', PayrollPeriod."D01 Name");

                DataArray.Add(DataObj);

            until PayrollPeriod.Next() = 0;

        DataToken := DataArray.AsToken();

        exit(ApiHelper.SuccessResponse(
            'Payroll periods retrieved successfully.',
            DataToken
        ));
    end;

    procedure GetSalaryOrderByEmployeeNo(EmployeeNo: Code[20]): Text
    var
        SalaryLine: Record "D01 HR Salary Line";
        DataObj: JsonObject;
        DataArray: JsonArray;
        DataToken: JsonToken;
        ResponseText: Text;
        ApiHelper: Codeunit "D01 Api Helper";
    begin
        if EmployeeNo = '' then
            exit(ApiHelper.CreateResponse(false, 'Employee No. is required.', '', DataToken));

        SalaryLine.Reset();
        SalaryLine.SetRange("D01 Employee No.", EmployeeNo);

        if SalaryLine.FindSet() then begin
            repeat
                Clear(DataObj);

                DataObj.Add('documentNo', SalaryLine."D01 Document No.");
                DataObj.Add('employeeNo', SalaryLine."D01 Employee No.");
                DataObj.Add('employeeName', SalaryLine."D01 Employee Name");
                DataObj.Add('yearCode', SalaryLine."D01 Year Code");
                DataObj.Add('periodCode', SalaryLine."D01 Period Code");
                DataObj.Add('status', Format(SalaryLine."D01 Document Status"));

                DataArray.Add(DataObj);
            until SalaryLine.Next() = 0;

            DataArray.WriteTo(ResponseText);
            DataToken.ReadFrom(ResponseText);

            exit(ApiHelper.CreateResponse(
                true,
                'Salary Order details retrieved successfully.',
                'data',
                DataToken));
        end else begin
            Clear(DataArray);
            DataArray.WriteTo(ResponseText);
            DataToken.ReadFrom(ResponseText);

            exit(ApiHelper.CreateResponse(
                false,
                'No Salary Order details found for this Employee No.',
                'data',
                DataToken));
        end;
    end;

    procedure GetSalaryStructure(EmployeeNo: Code[20]; EffectiveDate: Date): Text
    var
        EmployeeGrade: Record "D01 HR Employee Grade";
        Gross: Record "D01 HR Employee CTC Gross";
        Deduction: Record "D01 HR Employee CTC Deduction";
        Benefits: Record "D01 HR Employee CTC Benefits";
        ApiHelper: Codeunit "D01 Api Helper";

        ResponseData: JsonObject;
        SalarySummary: JsonObject;
        ComponentJson: JsonObject;

        GrossArray: JsonArray;
        DeductionArray: JsonArray;
        BenefitsArray: JsonArray;

        DataToken: JsonToken;
        GradeFound: Boolean;

        SelectedStructureCode: Code[20];
        SelectedEffectiveDate: Date;
        ResponseText: Text;

        YearlyGross: Decimal;
        MonthlyGross: Decimal;

        YearlyDeduction: Decimal;
        MonthlyDeduction: Decimal;

        YearlyBenefits: Decimal;
        MonthlyBenefits: Decimal;

        YearlyNetTakeHome: Decimal;
        MonthlyNetTakeHome: Decimal;

        YearlyCTC: Decimal;
        MonthlyCTC: Decimal;
    begin

        EmployeeGrade.Reset();
        EmployeeGrade.SetRange("D01 Employee No.", EmployeeNo);
        EmployeeGrade.SetRange("D01 Status", EmployeeGrade."D01 Status"::Released);
        EmployeeGrade.SetFilter("D01 Effective Date", '..%1', EffectiveDate);
        EmployeeGrade.SetCurrentKey("D01 Employee No.", "D01 Effective Date");

        if EmployeeGrade.FindLast() then begin
            GradeFound := true;
            SelectedStructureCode := EmployeeGrade."D01 Code";
            SelectedEffectiveDate := EmployeeGrade."D01 Effective Date";
        end;

        if not GradeFound then begin
            exit(
                ApiHelper.CreateResponse(false, StrSubstNo('No released grade found for Employee No. %1 on Effective Date %2.', EmployeeNo, EffectiveDate), '', DataToken));
        end;

        YearlyGross := EmployeeGrade."D01 New Annual Gross";
        MonthlyGross := Round(YearlyGross / 12, 0.01);

        EmployeeGrade.CalcFields("D01 Deductions", "D01 Benefit");
        YearlyDeduction := EmployeeGrade."D01 Deductions";
        MonthlyDeduction := Round(YearlyDeduction / 12, 0.01);

        YearlyBenefits := EmployeeGrade."D01 Benefit";
        MonthlyBenefits := Round(YearlyBenefits / 12, 0.01);

        YearlyNetTakeHome := YearlyGross - YearlyDeduction;
        MonthlyNetTakeHome := MonthlyGross - MonthlyDeduction;

        YearlyCTC := YearlyGross + YearlyBenefits;
        MonthlyCTC := MonthlyGross + MonthlyBenefits;

        Gross.Reset();
        Gross.SetRange("D01 Employee No", EmployeeNo);
        Gross.SetRange("D01 CTC Structure Code", SelectedStructureCode);
        Gross.SetRange("D01 Effective Date", SelectedEffectiveDate);

        if Gross.FindSet() then
            repeat
                ComponentJson := GetComponentJson(
                    Gross."D01 Code",
                    Gross."D01 Description",
                    Gross."D01 Calculation Amount",
                    Gross."D01 Calculation Amount Monthly");

                GrossArray.Add(ComponentJson);
            until Gross.Next() = 0;

        Deduction.Reset();
        Deduction.SetRange("D01 Employee No", EmployeeNo);
        Deduction.SetRange("D01 CTC Structure Code", SelectedStructureCode);
        Deduction.SetRange("D01 Effective Date", SelectedEffectiveDate);

        if Deduction.FindSet() then
            repeat
                ComponentJson := GetComponentJson(
                    Deduction."D01 Code",
                    Deduction."D01 Description",
                    Deduction."D01 Calculation Amount",
                    Deduction."D01 Calculation Amount Monthly");

                DeductionArray.Add(ComponentJson);
            until Deduction.Next() = 0;

        Benefits.Reset();
        Benefits.SetRange("D01 Employee No", EmployeeNo);
        Benefits.SetRange("D01 CTC Structure Code", SelectedStructureCode);
        Benefits.SetRange("D01 Effective Date", SelectedEffectiveDate);

        if Benefits.FindSet() then
            repeat
                ComponentJson := GetComponentJson(
                    Benefits."D01 Code",
                    Benefits."D01 Description",
                    Benefits."D01 Calculation Amount",
                    Benefits."D01 Calculation Amount Monthly");

                BenefitsArray.Add(ComponentJson);
            until Benefits.Next() = 0;

        SalarySummary.Add('yearlyGross', YearlyGross);
        SalarySummary.Add('monthlyGross', MonthlyGross);

        SalarySummary.Add('yearlyDeduction', YearlyDeduction);
        SalarySummary.Add('monthlyDeduction', MonthlyDeduction);

        SalarySummary.Add('yearlyBenefits', YearlyBenefits);
        SalarySummary.Add('monthlyBenefits', MonthlyBenefits);

        SalarySummary.Add('yearlyNetTakeHome', YearlyNetTakeHome);
        SalarySummary.Add('monthlyNetTakeHome', MonthlyNetTakeHome);

        SalarySummary.Add('yearlyCTC', YearlyCTC);
        SalarySummary.Add('monthlyCTC', MonthlyCTC);

        ResponseData.Add('employeeNo', EmployeeNo);
        ResponseData.Add('effectiveDate', SelectedEffectiveDate);
        ResponseData.Add('gradeCode', SelectedStructureCode);

        ResponseData.Add('salarySummary', SalarySummary);

        ResponseData.Add('gross', GrossArray);
        ResponseData.Add('deductions', DeductionArray);
        ResponseData.Add('benefits', BenefitsArray);

        ResponseData.WriteTo(ResponseText);
        DataToken.ReadFrom(ResponseText);

        exit(ApiHelper.CreateResponse(true, 'Salary structure fetched successfully.', 'data', DataToken));
    end;


    local procedure GetComponentJson(
        ComponentCode: Code[20];
        ComponentDescription: Text[100];
        CalculationAmount: Decimal;
        CalculationAmountMonthly: Decimal): JsonObject
    var
        ComponentJson: JsonObject;
    begin
        ComponentJson.Add('code', ComponentCode);
        ComponentJson.Add('description', ComponentDescription);
        ComponentJson.Add('calculationAmount', CalculationAmount);
        ComponentJson.Add('calculationAmountMonthly', CalculationAmountMonthly);

        exit(ComponentJson);
    end;

    procedure GetReleasedGradeEffectiveDates(EmployeeNo: Code[20]): Text
    var
        EmployeeGrade: Record "D01 HR Employee Grade";
        ApiHelper: Codeunit "D01 Api Helper";

        EffectiveDatesArray: JsonArray;
        EffectiveDateJson: JsonObject;

        DataToken: JsonToken;
        ResponseText: Text;
    begin
        EmployeeGrade.Reset();
        EmployeeGrade.SetRange("D01 Employee No.", EmployeeNo);
        EmployeeGrade.SetRange("D01 Status", EmployeeGrade."D01 Status"::Released);
        EmployeeGrade.SetCurrentKey("D01 Employee No.", "D01 Effective Date");

        if EmployeeGrade.FindSet() then
            repeat
                Clear(EffectiveDateJson);

                EffectiveDateJson.Add('code', EmployeeGrade."D01 Code");
                EffectiveDateJson.Add('effectiveDate', EmployeeGrade."D01 Effective Date");

                EffectiveDatesArray.Add(EffectiveDateJson);
            until EmployeeGrade.Next() = 0;

        EffectiveDatesArray.WriteTo(ResponseText);
        DataToken.ReadFrom(ResponseText);

        exit(ApiHelper.CreateResponse(true, 'Released grade effective dates fetched successfully.', 'data', DataToken));
    end;

    procedure GetIncomeTaxDetails(EmployeeNo: Code[20]): Text
    var
        IncomeTaxProjector: Record "D01 HR Income Tax Projector";
        IncomeTaxLine: Record "D01 HR Income Tax Prjctr. Line";
        ApiHelper: Codeunit "D01 Api Helper";

        ResponseData: JsonObject;
        SalaryBreakdown: JsonObject;
        OtherIncome: JsonObject;
        TaxableIncome: JsonObject;
        TaxComputation: JsonObject;
        PaymentStatus: JsonObject;
        IncomeRangeArray: JsonArray;
        IncomeRangeJson: JsonObject;

        DataToken: JsonToken;
        ResponseText: Text;
        AssessmentYear: Code[20];
    begin

        IncomeTaxProjector.Reset();
        IncomeTaxProjector.SetRange("D01 Employee No.", EmployeeNo);

        if not IncomeTaxProjector.FindFirst() then
            exit(ApiHelper.CreateResponse(false, StrSubstNo('Income Tax Projector not found for Employee No. %1.', EmployeeNo), '', DataToken));

        AssessmentYear := IncomeTaxProjector."D01 Assessment Year";

        SalaryBreakdown.Add('loanPerquisite', IncomeTaxProjector."D01 Yearly Perquisite");

        SalaryBreakdown.Add('taxablePerquisite', IncomeTaxProjector."D01 Taxable Perquisite");

        SalaryBreakdown.Add('totalSalaryIncome', IncomeTaxProjector."D01 Total Income");

        SalaryBreakdown.Add('hraExemption', IncomeTaxProjector."D01 HRA Exemption");

        SalaryBreakdown.Add('netSalary', IncomeTaxProjector."D01 Net salary");

        SalaryBreakdown.Add('standardDeduction', IncomeTaxProjector."D01 Standard Deduction");

        SalaryBreakdown.Add('ptDeduction', IncomeTaxProjector."D01 PT Deduction");

        SalaryBreakdown.Add('taxableSalaryIncome', IncomeTaxProjector."D01 Taxable Salary Income");

        OtherIncome.Add('incomeFromHouseProperty', IncomeTaxProjector.D01TotalIncomeFrmHouseProperty);

        OtherIncome.Add('incomeFromOtherSources', IncomeTaxProjector.D01TotalIncomeFromOtherSources);

        OtherIncome.Add('totalOtherIncome', IncomeTaxProjector."D01 Total Other Income");

        OtherIncome.Add('extraIncomeYearly', IncomeTaxProjector."D01 Extra Income(Yearly Comp)");

        TaxableIncome.Add('grossTotalIncome', IncomeTaxProjector."D01 Gross Total Income");

        TaxableIncome.Add('acceptedDeclaration', IncomeTaxProjector."D01 Total Amount Accepted");

        TaxableIncome.Add('taxableIncome', IncomeTaxProjector."D01 Taxable Income");

        TaxComputation.Add('taxOnIncome', IncomeTaxProjector."D01 Tax on Income");

        TaxComputation.Add('rebate87A', IncomeTaxProjector."D01 Rebate u/s 87A");

        TaxComputation.Add('taxAfterRebate', IncomeTaxProjector."D01 Tax On Income After Rebate");

        TaxComputation.Add('surchargeAmount', IncomeTaxProjector."D01 Surcharge Amount");

        TaxComputation.Add('educationCess', IncomeTaxProjector."D01 Education Cess");

        TaxComputation.Add('annualTaxLiability', IncomeTaxProjector."D01 Annual Tax Liability");

        PaymentStatus.Add('annualTaxLiability', IncomeTaxProjector."D01 Annual Tax Liability");

        PaymentStatus.Add('taxPaid', IncomeTaxProjector."D01 Tax Paid");

        PaymentStatus.Add('pendingTaxLiability', IncomeTaxProjector."D01 Pending Tax Liability");

        PaymentStatus.Add('pendingMonths', IncomeTaxProjector."D01 Pending Months");

        PaymentStatus.Add('monthlyLiability', IncomeTaxProjector."D01 Pending Months Liability");

        IncomeTaxLine.Reset();
        IncomeTaxLine.SetRange("D01 Employee No", EmployeeNo);
        IncomeTaxLine.SetRange("D01 Assessment Year", AssessmentYear);
        IncomeTaxLine.SetCurrentKey("D01 Assessment Year", "D01 Employee No", "D01 Line No.");

        if IncomeTaxLine.FindSet() then
            repeat
                Clear(IncomeRangeJson);

                IncomeRangeJson.Add('periodCode', IncomeTaxLine."D01 Period Code");

                IncomeRangeJson.Add('periodName', IncomeTaxLine."D01 Period Name");

                IncomeRangeJson.Add('earnedstatus', Format(IncomeTaxLine."D01 Get Earned Status"));

                IncomeRangeJson.Add('previousgrossSalary', IncomeTaxLine."D01 Gross Salary");

                IncomeRangeJson.Add('earnedGross', IncomeTaxLine."D01 Get Earned Gross");

                IncomeRangeJson.Add('variablePay', IncomeTaxLine."D01 Variable Pay");

                IncomeRangeJson.Add('variablePayOneTime', IncomeTaxLine."D01 Variable Pay(One Time)");

                IncomeRangeJson.Add('projectedIncome', IncomeTaxLine."D01 Projected Income");

                IncomeRangeJson.Add('tax', IncomeTaxLine."D01 Tax");

                IncomeRangeJson.Add('taxOneTime', IncomeTaxLine."D01 Tax(One Time)");

                IncomeRangeJson.Add('tdsPaid', IncomeTaxLine."D01 TDS Paid");

                IncomeRangeArray.Add(IncomeRangeJson);

            until IncomeTaxLine.Next() = 0;


        ResponseData.Add('employeeNo', IncomeTaxProjector."D01 Employee No.");

        ResponseData.Add('employeeName', IncomeTaxProjector."D01 Employee Name");

        ResponseData.Add('financialYear', AssessmentYear);

        ResponseData.Add('salaryBreakdown', SalaryBreakdown);

        ResponseData.Add('otherIncome', OtherIncome);

        ResponseData.Add('taxableIncome', TaxableIncome);

        ResponseData.Add('taxComputation', TaxComputation);

        ResponseData.Add('paymentStatus', PaymentStatus);

        ResponseData.Add('incomeRange', IncomeRangeArray);

        ResponseData.WriteTo(ResponseText);
        DataToken.ReadFrom(ResponseText);

        exit(ApiHelper.CreateResponse(true, 'Income tax details fetched successfully.', 'data', DataToken));
    end;

    procedure GetEmployeeIncomeTaxYears(EmployeeNo: Code[20]): Text
    var
        IncomeTaxProjector: Record "D01 HR Income Tax Projector";
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        YearObject: JsonObject;
        ResultJson: Text;
    begin
        // Filter Income Tax Projector by Employee No.
        IncomeTaxProjector.Reset();
        IncomeTaxProjector.SetRange("D01 Employee No.", EmployeeNo);

        if IncomeTaxProjector.FindSet() then begin
            repeat
                Clear(YearObject);

                YearObject.Add('assessmentYear', IncomeTaxProjector."D01 Assessment Year");

                JsonArray.Add(YearObject);

            until IncomeTaxProjector.Next() = 0;
        end;

        JsonObject.Add('success', true);
        JsonObject.Add('employeeNo', EmployeeNo);
        JsonObject.Add('data', JsonArray);

        JsonObject.WriteTo(ResultJson);

        exit(ResultJson);
    end;

    procedure GetActiveAnnouncements(): Text
    var
        AnnouncementRec: Record "D01 Announcement Setup";
        ApiHelper: Codeunit "D01 Api Helper";
        MessagesArray: JsonArray;
        MessageObj: JsonObject;
    begin
        AnnouncementRec.Reset();
        AnnouncementRec.SetFilter("D01 Announcement Date", '>=%1', Today());

        if AnnouncementRec.FindSet() then begin
            repeat
                Clear(MessageObj);
                MessageObj.Add('message', AnnouncementRec."D01 Message");
                MessagesArray.Add(MessageObj);
            until AnnouncementRec.Next() = 0;

            exit(ApiHelper.CreateResponse(true, 'Active announcements fetched successfully.', 'announcements', MessagesArray.AsToken()));
        end else
            exit(ApiHelper.CreateResponse(false, 'No active announcements found.', '', MessagesArray.AsToken()));
    end;

    procedure GetArchivedLeaveRequests(EmployeeNo: Code[20]) ResponseText: Text
    var
        Employee: Record "D01 HR Employee";
        LeaveHeader: Record "D01 HR Leave Request";
        LeaveLine: Record "D01 HR Leave Request Line";
        Leavedes: Record "D01 HR Leave";
        ApiHelper: Codeunit "D01 Api Helper";
        ResponseObj: JsonObject;
        LeaveObj: JsonObject;
        AppliedLeaveObj: JsonObject;
        RequestsArray: JsonArray;
        AppliedLeavesArray: JsonArray;
        AttachmentsArray: JsonArray;
        DataToken: JsonToken;
        HasArchivedLeaveRequest: Boolean;
        LeaveAttachment: Record "D01 Leave Attachment";
        LeaveLineDetail: Record "D01 HR Leave Request Line Det.";
        LeaveDateObj: JsonObject;
        LeaveDatesArray: JsonArray;
    begin

        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        Employee.SetRange("D01 No.", EmployeeNo);

        if not Employee.FindFirst() then
            exit(ApiHelper.CreateResponse(false, 'Employee not found.', '', DataToken));

        // Get Reportees
        Employee.Reset();
        Employee.SetRange("D01 Status", Employee."D01 Status"::Active);
        Employee.SetRange("D01 Reporting Manager", EmployeeNo);

        if Employee.FindSet() then begin
            repeat

                LeaveHeader.Reset();
                LeaveHeader.SetRange("D01 Employee No.", Employee."D01 No.");
                LeaveHeader.SetFilter("D01 Status", '%1|%2', LeaveHeader."D01 Status"::Approved, LeaveHeader."D01 Status"::Rejected);

                if LeaveHeader.FindSet() then begin
                    HasArchivedLeaveRequest := true;

                    repeat

                        Clear(LeaveObj);
                        Clear(AppliedLeavesArray);
                        Clear(AttachmentsArray);

                        LeaveObj.Add('No', LeaveHeader."D01 No.");
                        LeaveObj.Add('employeeNo', Employee."D01 No.");
                        LeaveObj.Add('employeeName', Employee."D01 Full Name");
                        LeaveObj.Add('Status', Format(LeaveHeader."D01 Status"));
                        LeaveObj.Add('DocumentDate', Format(LeaveHeader."D01 Document Date", 0, 9));

                        LeaveHeader.CalcFields("D01 Total Leave");
                        LeaveObj.Add('TotalLeave', LeaveHeader."D01 Total Leave");

                        LeaveLine.Reset();
                        LeaveLine.SetRange("D01 Document No.", LeaveHeader."D01 No.");

                        if LeaveLine.FindSet() then begin
                            repeat

                                Clear(AppliedLeaveObj);
                                Clear(LeaveDatesArray);

                                LeaveLine.CalcFields("D01 Leave");
                                LeaveLine.CalcFields("D01 Reason");

                                AppliedLeaveObj.Add('LeaveCode', LeaveLine."D01 Leave Code");

                                if Leavedes.Get(LeaveLine."D01 Leave Code") then
                                    AppliedLeaveObj.Add('Description', Leavedes."D01 Description")
                                else
                                    AppliedLeaveObj.Add('Description', '');

                                AppliedLeaveObj.Add('StartDate', Format(LeaveLine."D01 Start Date", 0, 9));
                                AppliedLeaveObj.Add('EndDate', Format(LeaveLine."D01 End Date", 0, 9));
                                AppliedLeaveObj.Add('Reason', LeaveLine."D01 Reason");
                                AppliedLeaveObj.Add('Leave', LeaveLine."D01 Leave");

                                LeaveLineDetail.Reset();
                                LeaveLineDetail.SetRange("D01 Document Type", LeaveLine."D01 Document Type");
                                LeaveLineDetail.SetRange("D01 Document No.", LeaveLine."D01 Document No.");
                                LeaveLineDetail.SetRange("D01 Document Line No.", LeaveLine."D01 Line No.");

                                if LeaveLineDetail.FindSet() then
                                    repeat
                                        Clear(LeaveDateObj);

                                        LeaveDateObj.Add('Date', Format(LeaveLineDetail."D01 Date", 0, 9));
                                        LeaveDateObj.Add('LeaveCode', LeaveLineDetail."D01 Leave Code");
                                        LeaveDateObj.Add('Leave', LeaveLineDetail."D01 Leave");
                                        LeaveDateObj.Add('HalfDay', Format(LeaveLineDetail."D01 Half Day"));

                                        LeaveDatesArray.Add(LeaveDateObj);
                                    until LeaveLineDetail.Next() = 0;

                                AppliedLeaveObj.Add('LeaveDates', LeaveDatesArray);
                                AppliedLeavesArray.Add(AppliedLeaveObj);

                            until LeaveLine.Next() = 0;
                        end;

                        LeaveObj.Add('AppliedLeaves', AppliedLeavesArray);

                        Clear(AttachmentsArray);

                        LeaveAttachment.Reset();
                        LeaveAttachment.SetRange("Leave Request No.", LeaveHeader."D01 No.");

                        if LeaveAttachment.FindSet() then
                            repeat
                                Clear(AppliedLeaveObj);

                                AppliedLeaveObj.Add('entryNo', LeaveAttachment."Entry No.");
                                AppliedLeaveObj.Add('filename', LeaveAttachment.Filename);
                                AppliedLeaveObj.Add('contentType', LeaveAttachment."Content Type");
                                AppliedLeaveObj.Add('fileSizeBytes', LeaveAttachment."File Size Bytes");
                                AppliedLeaveObj.Add('blobPath', LeaveAttachment."Blob Path");
                                AppliedLeaveObj.Add('eTag', LeaveAttachment."E-Tag");

                                AttachmentsArray.Add(AppliedLeaveObj);
                            until LeaveAttachment.Next() = 0;

                        LeaveObj.Add('Attachments', AttachmentsArray);
                        RequestsArray.Add(LeaveObj);

                    until LeaveHeader.Next() = 0;
                end;

            until Employee.Next() = 0;
        end;

        ResponseObj.Add('success', true);

        if HasArchivedLeaveRequest then
            ResponseObj.Add('message', 'Archived leave requests fetched successfully.')
        else
            ResponseObj.Add('message', 'No Archived Leave Requests found for Reportees.');

        ResponseObj.Add('requests', RequestsArray);

        DataToken := ResponseObj.AsToken();

        exit(Format(DataToken));
    end;

    procedure GetCurrentMonthLeaveCount(employeeNo: Code[20]; monthStartDate: Date; monthEndDate: Date): Text
    var
        LeaveHeader: Record "D01 HR Leave Request";
        LeaveLine: Record "D01 HR Leave Request Line";
        AppliedRequestCount: Integer;
        TotalLeaveDays: Decimal;
        ResponseJson: JsonObject;
        ResultText: Text;
    begin
        if employeeNo = '' then
            Error('employeeNo parameter is required.');

        if (monthStartDate = 0D) or (monthEndDate = 0D) then
            Error('Both monthStartDate and monthEndDate are required.');

        if monthStartDate > monthEndDate then
            Error('monthStartDate cannot be greater than monthEndDate.');

        LeaveHeader.Reset();
        LeaveHeader.SetRange("D01 Employee No.", employeeNo); // Verify exact Employee No. field name
        // LeaveHeader.SetFilter("D01 Status", '<>%1', LeaveHeader."D01 Status"::Canceled);
        LeaveHeader.SetFilter("D01 Status", '%1|%2', LeaveHeader."D01 Status"::Approved, LeaveHeader."D01 Status"::"Pending Approval");

        if LeaveHeader.FindSet() then
            repeat
                LeaveLine.Reset();
                LeaveLine.SetRange("D01 Document No.", LeaveHeader."D01 No.");

                LeaveLine.SetFilter("D01 Start Date", '<=%1', monthEndDate);
                LeaveLine.SetFilter("D01 End Date", '>=%1', monthStartDate);

                if LeaveLine.FindSet() then begin
                    AppliedRequestCount += 1;
                    repeat
                        LeaveLine.CalcFields("D01 Leave");
                        TotalLeaveDays += LeaveLine."D01 Leave";
                    until LeaveLine.Next() = 0;
                end;
            until LeaveHeader.Next() = 0;

        // ResponseJson.Add('employeeNo', employeeNo);
        // ResponseJson.Add('monthStartDate', monthStartDate);
        // ResponseJson.Add('monthEndDate', monthEndDate);
        // ResponseJson.Add('appliedRequestCount', AppliedRequestCount);
        ResponseJson.Add('totalLeaveDays', TotalLeaveDays);

        ResponseJson.WriteTo(ResultText);
        exit(ResultText);
    end;

    procedure GetRegularizationTypes(): Text
    var
        AttRegSetup: Record "D01 Attandance Reg. Setup";
        ResultArray: JsonArray;
        EmptyToken: JsonToken;
        ApiHelper: Codeunit "D01 Api Helper";
    begin
        Clear(ResultArray);

        if not AttRegSetup.FindSet() then
            exit(ApiHelper.CreateResponse(false, 'No regularization types found.', '', EmptyToken));

        repeat
            ResultArray.Add(Format(AttRegSetup."Regularization Type"));
        until AttRegSetup.Next() = 0;

        exit(ApiHelper.CreateResponse(true, 'Regularization types fetched successfully.', 'data', ResultArray.AsToken()));
    end;

}
