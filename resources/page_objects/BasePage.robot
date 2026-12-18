*** Settings ***
Documentation     Equivalente ao pages/base.page.js do puppeteer.
...               Todas as ações esperam até ${DEFAULT_TIMEOUT} pelo elemento visível.
...               strict=False: como no puppeteer (document.querySelector), usa o primeiro elemento encontrado.
Library           Browser    timeout=10s    strict=False    auto_closing_level=TEST
Library           Collections
Library           ../helpers.py
Variables         ../../variables/fixtures.py
Resource          ../../variables/global_vars.robot


*** Keywords ***
Navigate
    [Arguments]    ${path}=/
    Go To    ${BASE_URL}${path}

Get Current Url
    ${url}=    Get Url
    RETURN    ${url}

Wait For Selector
    [Arguments]    ${selector}
    Wait For Elements State    ${selector}    visible    ${DEFAULT_TIMEOUT}

Click Element
    [Arguments]    ${selector}
    Wait For Selector    ${selector}
    Click    ${selector}

Type Into
    [Arguments]    ${selector}    ${text}
    Wait For Selector    ${selector}
    Type Text    ${selector}    ${text}    clear=False

Get Element Text
    [Arguments]    ${selector}
    Wait For Selector    ${selector}
    ${text}=    Get Property    ${selector}    textContent
    RETURN    ${text}

Get Element Value
    [Arguments]    ${selector}
    Wait For Selector    ${selector}
    ${value}=    Get Property    ${selector}    value
    RETURN    ${value}

Expect Text
    [Documentation]    Aguarda até 10s o textContent do elemento ficar igual ao esperado
    ...                e faz a asserção de igualdade exata (Get Property com operador == repete até o timeout).
    [Arguments]    ${selector}    ${expected}
    Wait For Selector    ${selector}
    Get Property    ${selector}    textContent    ==    ${expected}

Expect Url
    [Documentation]    Aguarda até 10s a URL ficar igual à esperada e faz a asserção de igualdade exata.
    [Arguments]    ${expected}
    Get Url    ==    ${expected}

Expect Visible
    [Arguments]    ${selector}
    Wait For Elements State    ${selector}    visible    ${DEFAULT_TIMEOUT}

Expect Not Visible
    [Arguments]    ${selector}
    Wait For Elements State    ${selector}    hidden    ${DEFAULT_TIMEOUT}
