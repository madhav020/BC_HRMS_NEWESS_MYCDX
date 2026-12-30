codeunit 70100 "D01 Api Helper"
{
    procedure SuccessResponse(Message: Text; Data: JsonToken) ResponseText: Text
    var
        MainObj: JsonObject;

    begin
        MainObj.Add('success', true);
        MainObj.Add('message', Message);
        // MainObj.Add(DataTag, Data);
        MainObj.Add('data', Data);
        MainObj.WriteTo(ResponseText)
    end;

    procedure ErrorResponse(Message: Text) ResponseText: Text
    var
        MainObj: JsonObject;
    begin
        MainObj.Add('success', false);
        MainObj.Add('message', Message);

        MainObj.WriteTo(ResponseText);
    end;

    procedure CreateResponse(IsSuccess: Boolean; Message: Text; DataTag: Text; Data: JsonToken) ResponseText: Text
    var
        MainObj: JsonObject;
    begin
        MainObj.Add('success', IsSuccess);
        MainObj.Add('message', Message);

        if DataTag <> '' then
            MainObj.Add(DataTag, Data);

        MainObj.WriteTo(ResponseText);
    end;


}
