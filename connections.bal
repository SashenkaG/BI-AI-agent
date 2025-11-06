//import ballerina/ai;
// import ballerina/http;
import ballerinax/ai.openai;
import ballerinax/googleapis.gmail;

final openai:ModelProvider _personal_ai_assistantModel = check new (OPENAI_API_KEY, "gpt-4o");

final gmail:Client gmailClient = check new ({
    auth: {
        refreshToken: refreshToken,
        clientId: clientId,
        clientSecret: clientSecret
    }
});

