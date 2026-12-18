*** Settings ***
Documentation     Comandos (commands/commands.js) relacionados ao login.
Resource          base_keywords.robot
Resource          ../page_objects/LoginPage.robot


*** Keywords ***
Open Browser To Login Page
    Abrir Navegador
    Navigate    /

Auto Login
    Navigate    /
    LoginPage.Login    ${LOGIN}[standard]    ${LOGIN}[password]
