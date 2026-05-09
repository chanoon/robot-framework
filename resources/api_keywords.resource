*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Keywords ***
Create API Session
    Create Session    ${SESSION_NAME}    ${API_BASE_URL}

Get Post By ID
    [Arguments]    ${post_id}    ${expected_status}=200
    ${response}=    GET On Session    ${SESSION_NAME}    /posts/${post_id}    expected_status=${expected_status}
    RETURN    ${response}

Verify Status Code
    [Arguments]    ${response}    ${expected_status}
    Status Should Be    ${expected_status}    ${response}

Verify Response Contains Key
    [Arguments]    ${response}    ${key}
    Dictionary Should Contain Key    ${response.json()}    ${key}

Verify Response ID
    [Arguments]    ${response}    ${expected_id}
    Should Be Equal As Integers    ${response.json()}[id]    ${expected_id}

Create New Post
    [Arguments]    ${title}    ${body}    ${user_id}
    ${payload}=    Create Dictionary    title=${title}    body=${body}    userId=${user_id}
    ${response}=    POST On Session    ${SESSION_NAME}    /posts    json=${payload}    expected_status=201
    RETURN    ${response}

Verify Response Value
    [Arguments]    ${response}    ${key}    ${expected_value}
    Should Be Equal As Strings    ${response.json()}[${key}]    ${expected_value}

Verify Response Value As Integer
    [Arguments]    ${response}    ${key}    ${expected_value}
    Should Be Equal As Integers    ${response.json()}[${key}]    ${expected_value}

Update Post
    [Arguments]    ${post_id}    ${title}    ${body}    ${user_id}
    ${payload}=    Create Dictionary    id=${post_id}    title=${title}    body=${body}    userId=${user_id}
    ${response}=    PUT On Session    ${SESSION_NAME}    /posts/${post_id}    json=${payload}    expected_status=200
    RETURN    ${response}
Delete Post
    [Arguments]    ${post_id}
    ${response}=    DELETE On Session    ${SESSION_NAME}    /posts/${post_id}    expected_status=200
    RETURN    ${response}