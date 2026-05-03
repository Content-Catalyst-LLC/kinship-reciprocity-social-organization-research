"""
Synthetic Reciprocity and Exchange Summary

Educational Python utility for organizing synthetic exchange-event records.
This script does not interpret real kinship systems. It demonstrates transparent
research organization using synthetic teaching data.
"""

import csv
from collections import Counter
from pathlib import Path


def load_exchange_events(csv_path: Path) -> list[dict]:
    """Load synthetic exchange events from a CSV file."""
    with csv_path.open("r", encoding="utf-8") as file:
        return list(csv.DictReader(file))


def summarize_reciprocity(events: list[dict]) -> dict:
    """Summarize reciprocity categories in a synthetic exchange table."""
    category_counts = Counter(event["reciprocity_category"] for event in events)
    exchange_type_counts = Counter(event["exchange_type"] for event in events)

    return {
        "reciprocity_category_counts": dict(category_counts),
        "exchange_type_counts": dict(exchange_type_counts),
        "interpretive_warning": "Counts organize synthetic examples; they do not explain kinship without context."
    }


if __name__ == "__main__":
    input_path = Path("articles/reciprocity-exchange-moral-life-of-obligation/data/synthetic_exchange_events.csv")
    events = load_exchange_events(input_path)
    summary = summarize_reciprocity(events)
    print(summary)
