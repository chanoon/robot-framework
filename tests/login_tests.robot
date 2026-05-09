*** Settings ***
Resource         ../variables/config.resource
Resource         ../resources/login_keywords.resource
Suite Setup       Start Login Test Suite
Suite Teardown    End Login Test Suite
Test Setup       Open Login Page
Test Teardown    Run Keywords    Run Keyword If Test Failed    Capture Page Screenshot    AND    Close Browser

*** Test Cases ***
Login Success
    [Tags]    positive    smoke    login    regression
    Fill Login Form    ${USERNAME}    ${PASSWORD}
    Submit Login
    Verify Login Success

Invalid Login Should Show Error
    [Tags]    negative    login    regression
    [Template]    Login Should Fail
    student      wrongpassword    Your password is invalid!
    wronguser    Password123      Your username is invalid!
    student      ${EMPTY}         Your password is invalid!
    ${EMPTY}     Password123      Your username is invalid!

Test Screenshot On Failure
    [Tags]    debug    screenshot
    Fill Login Form    ${USERNAME}    wrongpassword
    Submit Login
    Page Should Contain    Logged In Successfully

*** Keywords ***
Login Should Fail
    [Arguments]    ${username}    ${password}    ${error_message}
    Fill Login Form    ${username}    ${password}
    Submit Login
    Verify Error Message    ${error_message}

Start Login Test Suite
    Log To Console    ===== Start Login Test Suite =====

End Login Test Suite
    Log To Console    ===== End Login Test Suite =====