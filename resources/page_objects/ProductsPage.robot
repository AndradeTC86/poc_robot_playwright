*** Settings ***
Documentation     Equivalente ao pages/products.page.js do puppeteer.
Resource          BasePage.robot


*** Variables ***
${ProductsPage_lblTitle}             [data-test="title"]
${ProductsPage_imgProduct}           [data-test="inventory-item-sauce-labs-backpack-img"]
${ProductsPage_btnCart}              [data-test="shopping-cart-link"]
${ProductsPage_bdgShoppingCart}      .shopping_cart_badge
${ProductsPage_lnkBackToProducts}    [data-test="back-to-products"]
${ProductsPage_menuOrdenar}          [data-test="product-sort-container"]
${ProductsPage_btnAddToCart}         [data-test="add-to-cart"]
${ProductsPage_btnRemoveFromCart}    [data-test="remove"]
${ProductsPage_lblItemName}          .inventory_item_name
${ProductsPage_lblItemPrice}         .inventory_item_price


*** Keywords ***
Validate Page Title
    Expect Text    ${ProductsPage_lblTitle}    Products

Validate Page Url
    Expect Url    https://www.saucedemo.com/inventory.html

Get Btn Add To Cart
    [Arguments]    ${produto}
    RETURN    [data-test="add-to-cart-${produto}"]

Get Btn Remove From Cart
    [Arguments]    ${produto}
    RETURN    [data-test="remove-${produto}"]

Click Btn Add To Cart
    ${selector}=    ProductsPage.Get Btn Add To Cart    ${PRODUTOS}[0][produto]
    Click Element    ${selector}

Click Btn Remove From Cart
    ${selector}=    ProductsPage.Get Btn Remove From Cart    ${PRODUTOS}[0][produto]
    Click Element    ${selector}

Click Btn Add To Cart From Product Page
    Click Element    ${ProductsPage_btnAddToCart}

Click Btn Remove From Cart From Product Page
    Click Element    ${ProductsPage_btnRemoveFromCart}

Click Btn Add To Cart All Products
    FOR    ${produtos}    IN    @{PRODUTOS}
        ${selector}=    ProductsPage.Get Btn Add To Cart    ${produtos}[produto]
        Click Element    ${selector}
    END

Click Btn Remove From Cart All Products
    FOR    ${produtos}    IN    @{PRODUTOS}
        ${selector}=    ProductsPage.Get Btn Remove From Cart    ${produtos}[produto]
        Click Element    ${selector}
    END

Click Btn Go To Cart
    Click Element    ${ProductsPage_btnCart}

Click Link Back To Products
    Click Element    ${ProductsPage_lnkBackToProducts}

Click Img Product
    Click Element    ${ProductsPage_imgProduct}

Order By Name Z To A
    Wait For Selector    ${ProductsPage_menuOrdenar}
    Select Options By    ${ProductsPage_menuOrdenar}    value    za

Order By Price Low To High
    Wait For Selector    ${ProductsPage_menuOrdenar}
    Select Options By    ${ProductsPage_menuOrdenar}    value    lohi

Order By Price High To Low
    Wait For Selector    ${ProductsPage_menuOrdenar}
    Select Options By    ${ProductsPage_menuOrdenar}    value    hilo

Validate Bdg Shopping Cart Number
    [Arguments]    ${number}
    Expect Text    ${ProductsPage_bdgShoppingCart}    ${number}

Validate Bdg Shopping Cart Not Visible
    Expect Not Visible    ${ProductsPage_bdgShoppingCart}

Validate Btn Add To Cart From Product Page Visible
    Expect Visible    ${ProductsPage_btnAddToCart}

Validate Btn Remove From Cart From Product Page Visible
    Expect Visible    ${ProductsPage_btnRemoveFromCart}

Validate Btn Add To Cart Visible
    ${selector}=    ProductsPage.Get Btn Add To Cart    ${PRODUTOS}[0][produto]
    Expect Visible    ${selector}

Validate Btn Remove From Cart Visible
    ${selector}=    ProductsPage.Get Btn Remove From Cart    ${PRODUTOS}[0][produto]
    Expect Visible    ${selector}

Validate Response Time
    [Documentation]    Mede o tempo de um fetch POST executado dentro da página (contexto do browser).
    ${startTime}=    Evaluate    int(time.time() * 1000)    modules=time
    ${response}=    Evaluate JavaScript    ${None}
    ...    async () => {
    ...        const response = await fetch(
    ...            'https://events.backtrace.io/api/unique-events/submit?universe=UNIVERSE&token=TOKEN',
    ...            {
    ...                method: 'POST',
    ...            }
    ...        )
    ...        return response.status
    ...    }
    ${endTime}=    Evaluate    int(time.time() * 1000)    modules=time
    ${responseDuration}=    Evaluate    ${endTime} - ${startTime}
    Should Be True    ${responseDuration} > 400
    ...    msg=Tempo de resposta (${responseDuration}ms) deveria ser maior que 400ms

Validate Wrong Image
    Wait For Selector    ${ProductsPage_imgProduct}
    ${imgSrc}=    Get Attribute    ${ProductsPage_imgProduct}    src
    # o nome do arquivo tem hash de build, que muda a cada deploy do site
    Should Contain    ${imgSrc}    sl-404

Validate Large Image
    Wait For Selector    ${ProductsPage_imgProduct}
    ${boundingBox}=    Get BoundingBox    ${ProductsPage_imgProduct}
    ${width}=    Js Round    ${boundingBox}[width]
    ${height}=    Js Round    ${boundingBox}[height]
    Should Be Equal As Integers    ${width}    262
    Should Be Equal As Integers    ${height}    238

Validate Sorted Products A To Z
    Wait For Selector    ${ProductsPage_lblItemName}
    ${items}=    Evaluate JavaScript    ${ProductsPage_lblItemName}
    ...    (els) => els.map(el => el.textContent)    all_elements=True
    ${sortedItems}=    Sort A To Z    ${items}
    Lists Should Be Equal    ${items}    ${sortedItems}

Validate Sorted Products Z To A
    Wait For Selector    ${ProductsPage_lblItemName}
    ${items}=    Evaluate JavaScript    ${ProductsPage_lblItemName}
    ...    (els) => els.map(el => el.textContent)    all_elements=True
    ${sortedItems}=    Sort Z To A    ${items}
    Lists Should Be Equal    ${items}    ${sortedItems}

Validate Sorted Products Low To High
    Wait For Selector    ${ProductsPage_lblItemPrice}
    ${items}=    Evaluate JavaScript    ${ProductsPage_lblItemPrice}
    ...    (els) => els.map(el => parseFloat(el.textContent.replace('$', '')))    all_elements=True
    ${sortedPrices}=    Sort Low To High    ${items}
    Lists Should Be Equal    ${items}    ${sortedPrices}

Validate Sorted Products High To Low
    Wait For Selector    ${ProductsPage_lblItemPrice}
    ${items}=    Evaluate JavaScript    ${ProductsPage_lblItemPrice}
    ...    (els) => els.map(el => parseFloat(el.textContent.replace('$', '')))    all_elements=True
    ${sortedPrices}=    Sort High To Low    ${items}
    Lists Should Be Equal    ${items}    ${sortedPrices}
