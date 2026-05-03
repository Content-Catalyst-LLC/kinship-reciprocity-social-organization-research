"""
Synthetic Kinship Network

Educational Python example for organizing relational metadata.
Use synthetic data in public repositories. Real kinship data requires careful
consent, anonymization, and relational privacy review.
"""

import csv
from collections import defaultdict
from pathlib import Path


def load_relationships(csv_path: Path) -> list[dict]:
    """Load synthetic relationship records."""
    with csv_path.open("r", encoding="utf-8") as file:
        return list(csv.DictReader(file))


def build_adjacency_list(relationships: list[dict]) -> dict[str, list[dict]]:
    """Build a simple adjacency list from relationship records."""
    adjacency = defaultdict(list)

    for row in relationships:
        adjacency[row["person_id_a"]].append(
            {
                "related_person": row["person_id_b"],
                "relationship_type": row["relationship_type"],
                "etic_category": row["etic_category"],
                "context_note": row["context_note"],
            }
        )

    return dict(adjacency)


if __name__ == "__main__":
    input_path = Path("articles/relatedness-beyond-biology/data/synthetic_relationships.csv")
    relationships = load_relationships(input_path)
    adjacency = build_adjacency_list(relationships)

    for person_id, ties in adjacency.items():
        print(person_id, ties)
