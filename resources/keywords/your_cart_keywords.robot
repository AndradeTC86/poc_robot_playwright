*** Settings ***
Documentation     Comandos (commands/commands.js) que partem da página do carrinho.
Resource          products_keywords.robot
Resource          ../page_objects/YourCartPage.robot


*** Keywords ***
Set Checkout
    Set Cart
    YourCartPage.Click Btn Checkout
