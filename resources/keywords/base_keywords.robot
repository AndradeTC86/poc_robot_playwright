*** Settings ***
Documentation     Equivalente ao utils/baseTest.js do puppeteer: abre um navegador novo por teste e fecha ao final.
Resource          ../page_objects/BasePage.robot


*** Keywords ***
Abrir Navegador
    New Browser    ${BROWSER}    headless=${HEADLESS}    channel=${BROWSER_CHANNEL}
    ...    args=["--start-maximized", "--disable-features=PasswordLeakDetection,PasswordManagerOnboarding", "--password-store=basic"]
    New Context
    New Page
    Set Viewport Size    1280    800

Fechar Navegador
    # O Close Browser da Browser Library tem prazo de max(20s, 2x o timeout do Browser) para fechar.
    # Com a máquina carregada o Chrome pode demorar mais que 20s para encerrar; o puppeteer não tem
    # esse limite, então o prazo de fechamento é ampliado apenas para este teste.
    Set Browser Timeout    60s    scope=Test
    Close Browser
