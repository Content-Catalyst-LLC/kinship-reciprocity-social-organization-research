from pathlib import Path


def test_readme_exists():
    assert Path("README.md").exists()


def test_kinship_schema_exists():
    assert Path("shared/schemas/kinship_research_schema.sql").exists()


def test_ethics_file_exists():
    assert Path("shared/ethics/relational-data-and-kinship-privacy.md").exists()


def test_synthetic_network_script_exists():
    assert Path("articles/relatedness-beyond-biology/python/synthetic_kinship_network.py").exists()
