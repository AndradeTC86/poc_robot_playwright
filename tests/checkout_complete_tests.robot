*** Settings ***
Documentation     Testar feature Checkout Complete
Resource          ../resources/keywords/checkout_overview_keywords.robot
Resource          ../resources/page_objects/ProductsPage.robot
Resource          ../resources/page_objects/CheckoutCompletePage.robot
Test Setup        Before Each
Test Teardown     Fechar Navegador
Test Timeout      60s


*** Test Cases ***
# Estudar o motivo desse teste apresentar erro na execução
Clicar no botão voltar para home deve voltar a página de produtos
    CheckoutCompletePage.Click Btn Back To Home
    ProductsPage.Validate Page Title
    ProductsPage.Validate Page Url


*** Keywords ***
Before Each
    Abrir Navegador
    Set Checkout Complete
    CheckoutCompletePage.Validate Page Title
    CheckoutCompletePage.Validate Page Url
