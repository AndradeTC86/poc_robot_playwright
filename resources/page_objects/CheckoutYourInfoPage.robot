*** Settings ***
Documentation     Equivalente ao pages/checkoutYourInfo.page.js do puppeteer.
Resource          BasePage.robot


*** Variables ***
${CheckoutYourInfoPage_lblTitle}        [data-test="title"]
${CheckoutYourInfoPage_btnCancel}       [data-test="cancel"]
${CheckoutYourInfoPage_btnContinue}     [data-test="continue"]
${CheckoutYourInfoPage_txtFirstName}    [data-test="firstName"]
${CheckoutYourInfoPage_txtLastName}     [data-test="lastName"]
${CheckoutYourInfoPage_txtZipCode}      [data-test="postalCode"]
${CheckoutYourInfoPage_msgError}        .error-message-container


*** Keywords ***
Validate Page Title
    Expect Text    ${CheckoutYourInfoPage_lblTitle}    Checkout: Your Information

Validate Page Url
    Expect Url    https://www.saucedemo.com/checkout-step-one.html

Click Btn Cancel
    Click Element    ${CheckoutYourInfoPage_btnCancel}

Click Btn Continue
    Click Element    ${CheckoutYourInfoPage_btnContinue}

Validate Txt First Name Empty
    ${value}=    Get Element Value    ${CheckoutYourInfoPage_txtFirstName}
    Should Be Equal    ${value}    ${EMPTY}

Validate Txt Last Name Empty
    ${value}=    Get Element Value    ${CheckoutYourInfoPage_txtLastName}
    Should Be Equal    ${value}    ${EMPTY}

Validate Txt Zip Code Empty
    ${value}=    Get Element Value    ${CheckoutYourInfoPage_txtZipCode}
    Should Be Equal    ${value}    ${EMPTY}

Fill Text Fields
    [Arguments]    ${firstName}    ${lastName}    ${zipCode}
    Type Into    ${CheckoutYourInfoPage_txtFirstName}    ${firstName}
    Type Into    ${CheckoutYourInfoPage_txtLastName}    ${lastName}
    Type Into    ${CheckoutYourInfoPage_txtZipCode}    ${zipCode}
    ${value}=    Get Element Value    ${CheckoutYourInfoPage_txtFirstName}
    Should Be Equal    ${value}    ${firstName}
    ${value}=    Get Element Value    ${CheckoutYourInfoPage_txtLastName}
    Should Be Equal    ${value}    ${lastName}
    ${value}=    Get Element Value    ${CheckoutYourInfoPage_txtZipCode}
    Should Be Equal    ${value}    ${zipCode}

Fill Txt First Name
    [Arguments]    ${firstName}
    Type Into    ${CheckoutYourInfoPage_txtFirstName}    ${firstName}

Fill Txt Last Name
    [Arguments]    ${lastName}
    Type Into    ${CheckoutYourInfoPage_txtLastName}    ${lastName}

Validate First Name Required Message
    Expect Text    ${CheckoutYourInfoPage_msgError}    Error: First Name is required

Validate Last Name Required Message
    Expect Text    ${CheckoutYourInfoPage_msgError}    Error: Last Name is required

Validate Zip Code Required Message
    Expect Text    ${CheckoutYourInfoPage_msgError}    Error: Postal Code is required
