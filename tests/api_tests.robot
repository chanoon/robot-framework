*** Settings ***
Resource    ../variables/api_config.resource
Resource    ../resources/api_keywords.resource
Suite Setup    Create API Session

*** Test Cases ***
Get Post By ID Should Be Success
    [Tags]    api    get    positive
    ${response}=    Get Post By ID    1    200
    Verify Status Code    ${response}    200
    Verify Response Contains Key    ${response}    id
    Verify Response ID    ${response}    1

Get Invalid Post Should Be Not Found
    [Tags]    api    get    negative
    ${response}=    Get Post By ID    999999    404
    Verify Status Code    ${response}    404


Create Post Should Be Success
    [Tags]    api    post    positive
    ${response}=    Create New Post    Robot Framework    Learning API Test    1
    Verify Status Code    ${response}    201
    Verify Response Contains Key    ${response}    id
    Verify Response Contains Key    ${response}    title
    Verify Response Contains Key    ${response}    body
    Verify Response Contains Key    ${response}    userId
    Verify Response Value    ${response}    title    Robot Framework
    Verify Response Value    ${response}    body     Learning API Test
    Verify Response Value As Integer    ${response}    userId    1

Update Post Should Be Success
    [Tags]    api    put    positive
    ${response}=    Update Post    1    Updated Title    Updated Body    1
    Verify Status Code    ${response}    200
    Verify Response Contains Key    ${response}    id
    Verify Response Contains Key    ${response}    title
    Verify Response Contains Key    ${response}    body
    Verify Response Contains Key    ${response}    userId
    Verify Response Value As Integer    ${response}    id    1
    Verify Response Value    ${response}    title    Updated Title
    Verify Response Value    ${response}    body     Updated Body
    Verify Response Value As Integer    ${response}    userId    1

Delete Post Should Be Success
    [Tags]    api    delete    positive
    ${response}=    Delete Post    1
    Verify Status Code    ${response}    200