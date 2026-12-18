*** Settings ***
Documentation     Testar feature login
Resource          ../resources/keywords/login_keywords.robot
Resource          ../resources/page_objects/ProductsPage.robot
Test Setup        Before Each
Test Teardown     Fechar Navegador
Test Timeout      60s


*** Test Cases ***
Realizar login com usuário standard
    LoginPage.Login    ${LOGIN}[standard]    ${LOGIN}[password]
    ProductsPage.Validate Page Title
    ProductsPage.Validate Page Url

Realizar login com usuário bloqueado
    LoginPage.Login    ${LOGIN}[locked]    ${LOGIN}[password]
    LoginPage.Validate Locked User Message

Realizar login com usuário com problema
    LoginPage.Login    ${LOGIN}[problem]    ${LOGIN}[password]
    ProductsPage.Validate Wrong Image

Realizar login com usuário com erros de performance
    # No jest o timeout de 10000ms vale só para o corpo do teste (não inclui o beforeEach).
    # No Robot o [Timeout] do teste também contaria o Test Setup (abrir navegador), por isso
    # o limite de 10s é aplicado ao corpo do teste via keyword com [Timeout].
    Login Com Usuário De Performance E Validar Tempo De Resposta

Realizar login com usuário com erro de layout
    LoginPage.Login    ${LOGIN}[visual]    ${LOGIN}[password]
    ProductsPage.Validate Large Image


*** Keywords ***
Login Com Usuário De Performance E Validar Tempo De Resposta
    [Timeout]    10s
    LoginPage.Login    ${LOGIN}[performance]    ${LOGIN}[password]
    ProductsPage.Validate Response Time

Before Each
    Abrir Navegador
    Navigate    /
