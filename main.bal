import ballerina/ai;
import ballerina/http;

listener ai:Listener personal_ai_assistantListener = new (listenOn = check http:getDefaultListener());

service /personal_ai_assistant on personal_ai_assistantListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
            string stringResult = check _personal_ai_assistantAgent.run(request.message, request.sessionId); 
            return {message: stringResult};
    }
}
