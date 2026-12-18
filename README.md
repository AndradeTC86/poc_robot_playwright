# poc_robot_playwright
POC para estudo do framework de automação de testes Robot Framework com a Playwright Library

# Automação E2E Utilizando o framework Robot Framework + Browser Library (Playwright)

Esse é um repositório de automação de testes, desenvolvido para trabalhar com o framework Robot Framework utilizando a Browser Library (baseada em Playwright).

## Table of Contents

1. [Objetivo](#objetivo)
2. [Estrutura do projeto](#estrutura-do-projeto)
5. [Setup inicial](#setup-inicial)
6. [Executando Automação](#executando-automação)

## Objetivo

O objetivo desse projeto é criar uma automação do site https://www.saucedemo.com/, utilizando [Robot Framework](https://robotframework.org/) com a [Browser Library](https://robotframework-browser.org/) (Playwright) como framework de testes em combinação com a linguagem de programação Python, com a finalidade de comparar com os frameworks de teste Playwright, Cypress e Selenium como complemento do que foi analisado no Trabalho de Conclusão de Curso da Especialização em Testes Ágeis da faculdade CESAR School.

## Estrutura do projeto

```
|--- fixtures                 
|--- resources
|    |--- keywords            
|    |--- page_objects        
|    |--- helpers.py          
|--- tests                    
|--- variables                
|--- requirements.txt
```

## Executando os testes

### Setup inicial

1. Esse projeto necessita do Python 3 e do node.js. Faça o download pelos sites [Python](https://www.python.org/downloads/) e [Node](https://nodejs.org/en/download/)
2. Crie e ative um ambiente virtual: `python -m venv venv` e `venv\Scripts\activate` (Windows) ou `source venv/bin/activate` (Linux/Mac)
3. Execute o comando `pip install -r requirements.txt` para instalar as dependências
4. Execute o comando `rfbrowser init chromium` para instalar as dependências node e o navegador da Browser Library (em redes com proxy/certificado corporativo, defina `NODE_EXTRA_CA_CERTS` ou `NODE_OPTIONS=--use-system-ca` antes)
5. Os testes executam no Google Chrome instalado na máquina (`channel=chrome`, configurável em `variables/global_vars.robot`), o mesmo navegador usado no projeto puppeteer

### Executando Automação

- Execute um dos comandos abaixo para executar os testes.
  Exemplos:
- Para executar todos os testes em formato headed, execute `robot -d results tests/`
- Para executar todos os testes em formato headless, defina a variável de ambiente `HEADLESS=true` antes de executar (ex.: `HEADLESS=true robot -d results tests/` no bash ou `$env:HEADLESS="true"; robot -d results tests/` no PowerShell)
- Para executar uma suíte específica, execute por exemplo `robot -d results tests/login_tests.robot`
- O relatório da execução fica em `results/report.html` e `results/log.html`
<p>
