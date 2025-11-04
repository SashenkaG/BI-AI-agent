import ballerina/ai;
import ballerinax/googleapis.gmail;

final ai:Wso2ModelProvider _personal_ai_assistantModel = check ai:getDefaultModelProvider();

final gmail:Client gmailClient = check new ({
    auth: {
        refreshToken: refreshToken,
        clientId: clientId,
        clientSecret: clientSecret
    }
});
final ai:Wso2ModelProvider aiWso2modelprovider = check ai:getDefaultModelProvider();
