*** Settings ***
Documentation     Comandos (commands/commands.js) que partem da página Checkout: Your Information.
Resource          your_cart_keywords.robot
Resource          ../page_objects/CheckoutYourInfoPage.robot


*** Keywords ***
Set Checkout Overview
    Set Checkout
    CheckoutYourInfoPage.Fill Text Fields    ${CLIENTE}[firstName]    ${CLIENTE}[lastName]    ${CLIENTE}[zipCode]
    CheckoutYourInfoPage.Click Btn Continue
