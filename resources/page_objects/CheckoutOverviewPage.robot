*** Settings ***
Documentation     Equivalente ao pages/checkoutOverview.page.js do puppeteer.
Resource          BasePage.robot


*** Variables ***
${CheckoutOverviewPage_lblTitle}       [data-test="title"]
${CheckoutOverviewPage_btnCancel}      [data-test="cancel"]
${CheckoutOverviewPage_btnContinue}    [data-test="finish"]


*** Keywords ***
Validate Page Title
    Expect Text    ${CheckoutOverviewPage_lblTitle}    Checkout: Overview

Validate Page Url
    Expect Url    https://www.saucedemo.com/checkout-step-two.html

Click Btn Cancel
    Click Element    ${CheckoutOverviewPage_btnCancel}

Click Btn Continue
    Click Element    ${CheckoutOverviewPage_btnContinue}
