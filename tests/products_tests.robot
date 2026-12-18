*** Settings ***
Documentation     Testar feature lista de produtos
Resource          ../resources/keywords/login_keywords.robot
Resource          ../resources/page_objects/ProductsPage.robot
Resource          ../resources/page_objects/YourCartPage.robot
Test Setup        Before Each
Test Teardown     Fechar Navegador
Test Timeout      60s


*** Test Cases ***
# Estudar o motivo desse teste apresentar erro na execução
Inserir produto no carrinho e validar que foi gravado corretamente no carrinho
    ProductsPage.Click Btn Add To Cart
    ProductsPage.Validate Bdg Shopping Cart Number    1
    ProductsPage.Click Btn Go To Cart
    YourCartPage.Validate Product Name

# Esse teste está passando na maior parte das vezes, mas é importante entender o que faz ele retornar erro
Remover produto do carrinho pela página de produtos
    ProductsPage.Click Btn Add To Cart
    ProductsPage.Validate Bdg Shopping Cart Number    1
    ProductsPage.Validate Btn Remove From Cart Visible
    ProductsPage.Click Btn Remove From Cart
    ProductsPage.Validate Bdg Shopping Cart Not Visible
    ProductsPage.Validate Btn Add To Cart Visible

# Estudar o motivo desse teste apresentar erro na execução
Adicionar produto no carrinho pela página do produto e verificar que gravou corretamente no carrinho
    ProductsPage.Click Img Product
    ProductsPage.Click Btn Add To Cart From Product Page
    ProductsPage.Validate Bdg Shopping Cart Number    1
    ProductsPage.Click Btn Go To Cart
    YourCartPage.Validate Product Name

# Estudar o motivo desse teste apresentar erro na execução
Remover produto do carrinho pela página do produto e voltar a página de produtos
    ProductsPage.Click Btn Add To Cart
    ProductsPage.Validate Bdg Shopping Cart Number    1
    ProductsPage.Click Img Product
    ProductsPage.Validate Btn Remove From Cart From Product Page Visible
    ProductsPage.Click Btn Remove From Cart From Product Page
    ProductsPage.Validate Bdg Shopping Cart Not Visible
    ProductsPage.Validate Btn Add To Cart From Product Page Visible
    ProductsPage.Click Link Back To Products
    ProductsPage.Validate Page Title

# Estudar o motivo desse teste apresentar erro na execução
Validar adicionar e remover todos os produtos no carrinho
    ProductsPage.Click Btn Add To Cart All Products
    ProductsPage.Validate Bdg Shopping Cart Number    6
    ProductsPage.Click Btn Remove From Cart All Products
    ProductsPage.Validate Bdg Shopping Cart Not Visible

Validar ordenação padrão em ordem alfabética crescente
    ProductsPage.Validate Sorted Products A To Z

Ordenar produtos em ordem alfabética decrescente
    ProductsPage.Order By Name Z To A
    ProductsPage.Validate Sorted Products Z To A

Ordenar produtos em preço do menor para o maior
    ProductsPage.Order By Price Low To High
    ProductsPage.Validate Sorted Products Low To High

Ordenar produtos em preço do maior para o menor
    ProductsPage.Order By Price High To Low
    ProductsPage.Validate Sorted Products High To Low


*** Keywords ***
Before Each
    Abrir Navegador
    Auto Login
    ProductsPage.Validate Page Title
    ProductsPage.Validate Page Url
