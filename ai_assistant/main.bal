import ballerina/ai;
import ballerina/http;

listener ai:Listener ai_assistantListener = new (listenOn = check http:getDefaultListener());

service /ai_assistant on ai_assistantListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check _ai_assistantAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
