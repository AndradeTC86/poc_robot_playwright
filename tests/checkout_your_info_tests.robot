*** Settings ***
Documentation     Testar feature Checkout Your Information
Resource          ../resources/keywords/your_cart_keywords.robot
Resource          ../resources/page_objects/YourCartPage.robot
Resource          ../resources/page_objects/CheckoutYourInfoPage.robot
Resource          ../resources/page_objects/CheckoutOverviewPage.robot
Test Setup        Before Each
Test Teardown     Fechar Navegador
Test Timeout      60s


*** Test Cases ***
# Estudar o motivo desse teste apresentar erro na execução
Clicar botão cancelar deve retornar ao carrinho e não salva as informações
    CheckoutYourInfoPage.Fill Text Fields    ${CLIENTE}[firstName]    ${CLIENTE}[lastName]    ${CLIENTE}[zipCode]
    CheckoutYourInfoPage.Click Btn Cancel
    YourCartPage.Validate Page Title
    YourCartPage.Validate Page Url
    YourCartPage.Click Btn Checkout
    CheckoutYourInfoPage.Validate Txt First Name Empty
    CheckoutYourInfoPage.Validate Txt Last Name Empty
    CheckoutYourInfoPage.Validate Txt Zip Code Empty

# Estudar o motivo desse teste apresentar erro na execução
Validar preencher os campos de texto e clicar em continuar
    CheckoutYourInfoPage.Fill Text Fields    ${CLIENTE}[firstName]    ${CLIENTE}[lastName]    ${CLIENTE}[zipCode]
    CheckoutYourInfoPage.Click Btn Continue
    CheckoutOverviewPage.Validate Page Title
    CheckoutOverviewPage.Validate Page Url

# Estudar o motivo desse teste apresentar erro na execução
Validar obrigatoriedade dos campos de texto
    CheckoutYourInfoPage.Click Btn Continue
    CheckoutYourInfoPage.Validate First Name Required Message
    CheckoutYourInfoPage.Fill Txt First Name    ${CLIENTE}[firstName]
    CheckoutYourInfoPage.Click Btn Continue
    CheckoutYourInfoPage.Validate Last Name Required Message
    CheckoutYourInfoPage.Fill Txt Last Name    ${CLIENTE}[lastName]
    CheckoutYourInfoPage.Click Btn Continue
    CheckoutYourInfoPage.Validate Zip Code Required Message


*** Keywords ***
Before Each
    Abrir Navegador
    Set Checkout
    CheckoutYourInfoPage.Validate Page Title
    CheckoutYourInfoPage.Validate Page Url
