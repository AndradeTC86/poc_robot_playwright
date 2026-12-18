*** Settings ***
Documentation     Equivalente ao pages/checkoutComplete.page.js do puppeteer.
Resource          BasePage.robot


*** Variables ***
${CheckoutCompletePage_lblTitle}       [data-test="title"]
${CheckoutCompletePage_btnBackHome}    [data-test="back-to-products"]
${CheckoutCompletePage_msgHeader}      .complete-header
${CheckoutCompletePage_msgOrder}       .complete-text


*** Keywords ***
Validate Page Title
    Expect Text    ${CheckoutCompletePage_lblTitle}    Checkout: Complete!

Validate Page Url
    Expect Url    https://www.saucedemo.com/checkout-complete.html

Validate Header Message
    Expect Text    ${CheckoutCompletePage_msgHeader}    Thank you for your order!

Validate Order Message
    Expect Text    ${CheckoutCompletePage_msgOrder}    Your order has been dispatched, and will arrive just as fast as the pony can get there!

Click Btn Back To Home
    Click Element    ${CheckoutCompletePage_btnBackHome}
