*** Settings ***
Documentation     Equivalente ao pages/yourCart.page.js do puppeteer.
Resource          BasePage.robot


*** Variables ***
${YourCartPage_lblTitle}               [data-test="title"]
${YourCartPage_lblItemName}            [data-test="inventory-item-name"]
${YourCartPage_btnContinueShopping}    [data-test="continue-shopping"]
${YourCartPage_btnCheckout}            [data-test="checkout"]


*** Keywords ***
Validate Page Title
    Expect Text    ${YourCartPage_lblTitle}    Your Cart

Validate Page Url
    Expect Url    https://www.saucedemo.com/cart.html

Validate Product Name
    Expect Text    ${YourCartPage_lblItemName}    ${PRODUTOS}[0][name]

Validate Product Name Not Visible
    Expect Not Visible    ${YourCartPage_lblItemName}

Click Btn Continue Shopping
    Click Element    ${YourCartPage_btnContinueShopping}

Click Btn Checkout
    Click Element    ${YourCartPage_btnCheckout}

Get Btn Remove From Cart
    [Arguments]    ${produto}
    RETURN    [data-test="remove-${produto}"]

Click Btn Remove From Cart
    ${selector}=    YourCartPage.Get Btn Remove From Cart    ${PRODUTOS}[0][produto]
    Click Element    ${selector}
