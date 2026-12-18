*** Settings ***
Documentation     Comandos (commands/commands.js) que partem da página Checkout: Overview.
Resource          checkout_your_info_keywords.robot
Resource          ../page_objects/CheckoutOverviewPage.robot


*** Keywords ***
Set Checkout Complete
    Set Checkout Overview
    CheckoutOverviewPage.Click Btn Continue
