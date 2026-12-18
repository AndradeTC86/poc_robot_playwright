*** Settings ***
Documentation     Comandos (commands/commands.js) que partem da página de produtos.
Resource          login_keywords.robot
Resource          ../page_objects/ProductsPage.robot


*** Keywords ***
Set Cart
    Auto Login
    ProductsPage.Click Btn Add To Cart
    ProductsPage.Click Btn Go To Cart
