*** Settings ***
Documentation     Testar feature Your Cart
Resource          ../resources/keywords/products_keywords.robot
Resource          ../resources/page_objects/ProductsPage.robot
Resource          ../resources/page_objects/YourCartPage.robot
Resource          ../resources/page_objects/CheckoutYourInfoPage.robot
Test Setup        Before Each
Test Teardown     Fechar Navegador
Test Timeout      60s


*** Test Cases ***
# Estudar o motivo desse teste apresentar erro na execução
Validar botão continuar comprando
    YourCartPage.Click Btn Continue Shopping
    ProductsPage.Validate Page Title

# Estudar o motivo desse teste apresentar erro na execução
Validar botão remover produto
    YourCartPage.Click Btn Remove From Cart
    YourCartPage.Validate Product Name Not Visible

# Estudar o motivo desse teste apresentar erro na execução
Validar botão checkout
    YourCartPage.Click Btn Checkout
    CheckoutYourInfoPage.Validate Page Title


*** Keywords ***
Before Each
    Abrir Navegador
    Set Cart
    YourCartPage.Validate Page Title
    YourCartPage.Validate Page Url
