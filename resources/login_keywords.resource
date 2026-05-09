*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Fill Login Form
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    id=username    10s
    Input Text       id=username    ${username}
    Wait Until Element Is Visible    id=password    10s
    Input Password   id=password    ${password}

Submit Login
    Wait Until Element Is Visible    id=submit    10s
    Click Button    id=submit

Verify Login Success
    Wait Until Page Contains    Logged In Successfully    10s
    Page Should Contain         Logged In Successfully

Verify Error Message
    [Arguments]    ${message}
    Wait Until Page Contains    ${message}    10s
    Page Should Contain         ${message}
    
Take Screenshot
    Capture Page Screenshot