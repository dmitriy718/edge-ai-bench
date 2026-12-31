#!/usr/bin/env python3
"""Deterministic guard example (Episode 6): never let an LLM assert dates or invoice arithmetic."""
import datetime
from decimal import Decimal

def verify_synthetic_acme_invoice() -> None:
    line_items = [
        ("Edge Board Rental (Synthetic)", Decimal("199.00")),
        ("Setup Fee (One-Time)", Decimal("250.00")),
    ]
    total = sum(price for _, price in line_items)
    assert total == Decimal("449.00"), f"Invoice arithmetic mismatch: {total}"

    bill_date = datetime.date(2026, 11, 1)
    assert bill_date.strftime("%A") == "Sunday", f"Unexpected weekday: {bill_date:%A}"
    print(f"OK: ACME total=${total} | {bill_date.isoformat()} = {bill_date:%A}")

if __name__ == "__main__":
    verify_synthetic_acme_invoice()
