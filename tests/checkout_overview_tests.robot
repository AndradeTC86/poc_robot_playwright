*** Settings ***
Documentation     Testar feature Checkout Overview
Resource          ../resources/keywords/checkout_your_info_keywords.robot
Resource          ../resources/page_objects/CheckoutOverviewPage.robot
Resource          ../resources/page_objects/ProductsPage.robot
Resource          ../resources/page_objects/CheckoutCompletePage.robot
Test Setup        Before Each
Test Teardown     Fechar Navegador
Test Timeout      60s


*** Test Cases ***
# Estudar o motivo desse teste apresentar erro na execução
Botão cancelar deve voltar para a página de produtos
    CheckoutOverviewPage.Click Btn Cancel
    ProductsPage.Validate Page Title
    ProductsPage.Validate Page Url

# Estudar o motivo desse teste apresentar erro na execução
Botão continuar deve finalizar o pedido
    CheckoutOverviewPage.Click Btn Continue
    CheckoutCompletePage.Validate Page Title
    CheckoutCompletePage.Validate Page Url
    CheckoutCompletePage.Validate Header Message
    CheckoutCompletePage.Validate Order Message


*** Keywords ***
Before Each
    Abrir Navegador
    Set Checkout Overview
    CheckoutOverviewPage.Validate Page Title
    CheckoutOverviewPage.Validate Page Url
