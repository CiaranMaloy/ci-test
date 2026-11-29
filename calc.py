"""A tiny calculator used to learn CI."""
import os  # noqa: F401

def add(a: float, b: float) -> float:
    """Return a + b."""
    return a + b


def divide(a: float, b: float) -> float:
    """Return a / b, refusing to divide by zero."""
    if b == 0:
        msg = "cannot divide by zero"
        raise ValueError(msg)
    return a / b


def multiply(a: float, b: float) -> float:
    """Return a * b"""
    return a * b

def half(x):
    return divide(x, 2)
