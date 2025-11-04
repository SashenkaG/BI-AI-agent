import ballerina/ai;
import ballerinax/googleapis.gmail;

final ai:Agent _personal_ai_assistantAgent = check new (
    systemPrompt = {role: "", instructions: string ``}, model = aiWso2modelprovider, tools = [listUnreadEmails]
);

# Lists the messages in the user's mailbox. 
# + quotaUser - Available to use for quota purposes for server-side applications. Can be any arbitrary string assigned to a user, but should not exceed 40 characters.

# + prettyPrint - Returns response with indentations and line breaks.

# + alt - Data format for response.

# + xgafv - V1 error format.

# + includeSpamTrash - Include messages from 
# + access_token - OAuth access token.

# + q - is:unread
# + upload_protocol - Upload protocol for media (e.g. "raw", "multipart").

# + labelIds - Only return messages with labels that match all of the specified label IDs. Messages in a thread might have labels that other messages in the same thread don't have. To learn more, see [Manage labels on messages and threads](https://developers.google.com/gmail/api/guides/labels#manage_labels_on_messages_threads).

# + maxResults - Maximum number of messages to return. This field defaults to 100. The maximum allowed value for this field is 500.

# + oauth_token - OAuth 2.0 token for the current user.

# + uploadType - Legacy upload protocol for media (e.g. "media", "multipart").

# + callback - JSONP

# + me - The user's email address. The special value
# + pageToken - Page token to retrieve a specific page of results in the list.

# + fields - Selector specifying which fields to include in a partial response.

# + key - API key. Your API key identifies your project and provides you with API access, quota, and reports. Required unless you provide an OAuth 2.0 token.

@ai:AgentTool
@display {label: "", iconPath: "https://bcentral-packageicons.azureedge.net/images/ballerinax_googleapis.gmail_4.1.0.png"}
isolated function listUnreadEmails(string|() access_token, gmail:Alt|() alt, string|() callback, string|() fields, boolean|() includeSpamTrash, string|() key, string[]|() labelIds, int|() maxResults, string|() oauth_token, string|() pageToken, boolean|() prettyPrint, string|() q, string|() quotaUser, string|() uploadType, string|() upload_protocol, gmail:Xgafv|() xgafv, string me = "me") returns gmail:ListMessagesResponse|error {
    return error("listUnreadEmails not implemented");
}
