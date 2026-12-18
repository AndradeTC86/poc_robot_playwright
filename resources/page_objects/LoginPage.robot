*** Settings ***
Documentation     Equivalente ao pages/login.page.js do puppeteer.
Resource          BasePage.robot


*** Variables ***
${LoginPage_txtUserName}       \#user-name
${LoginPage_txtPassword}       \#password
${LoginPage_btnLogin}          \#login-button
${LoginPage_msgLockedUser}     [data-test="error"]


*** Keywords ***
Login
    [Arguments]    ${username}    ${password}
    Type Into    ${LoginPage_txtUserName}    ${username}
    Type Into    ${LoginPage_txtPassword}    ${password}
    Click Element    ${LoginPage_btnLogin}

Validate Locked User Message
    Expect Text    ${LoginPage_msgLockedUser}    Epic sadface: Sorry, this user has been locked out.
