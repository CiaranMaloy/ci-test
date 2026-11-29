"""Dice rolling."""

import secrets


def roll(sides: int) -> int:
    """Return a fair roll of a die with `sides` sides."""
    return secrets.randbelow(sides) + 1
