*** Variables ***
# Equivalente ao utils/config.js do puppeteer
${BASE_URL}           http://www.saucedemo.com
${LOGIN_PAGE_URL}     ${BASE_URL}/

# Tempo máximo de espera por elementos, textos e URLs
${DEFAULT_TIMEOUT}    10s

# Headed por padrão; headless somente quando a variável de ambiente HEADLESS=true
${HEADLESS}           ${{ '%{HEADLESS=false}' == 'true' }}

# Usa o Google Chrome instalado na máquina (mesmo navegador usado pelo puppeteer).
# O chromium-headless-shell baixado pelo rfbrowser travava no Close Browser (Deadline Exceeded) neste ambiente.
${BROWSER}            chromium
${BROWSER_CHANNEL}    chrome
