"""Carrega as massas de dados (fixtures/*.json) como variáveis do Robot Framework.

Expõe ${LOGIN}, ${CLIENTE} e ${PRODUTOS}, equivalentes aos require('../fixtures/*.json')
do projeto puppeteer.
"""
import json
from pathlib import Path

FIXTURES_DIR = Path(__file__).resolve().parent.parent / "fixtures"


def _load(name):
    with open(FIXTURES_DIR / name, encoding="utf-8") as f:
        return json.load(f)


LOGIN = _load("login.json")
CLIENTE = _load("clientes.json")
PRODUTOS = _load("produtos.json")
