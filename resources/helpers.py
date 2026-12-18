"""Funções auxiliares usadas pelos page objects (ordenações e arredondamento)."""
import math


def js_round(value):
    """Equivalente ao Math.round do JavaScript (0.5 arredonda para cima)."""
    return int(math.floor(float(value) + 0.5))


def sort_a_to_z(items):
    """Equivalente a [...items].sort()."""
    return sorted(items)


def sort_z_to_a(items):
    """Equivalente a [...items].sort().reverse()."""
    return list(reversed(sorted(items)))


def sort_low_to_high(prices):
    """Equivalente a [...items].sort((a, b) => a - b)."""
    return sorted(prices)


def sort_high_to_low(prices):
    """Equivalente a [...items].sort((a, b) => b - a)."""
    return sorted(prices, reverse=True)
