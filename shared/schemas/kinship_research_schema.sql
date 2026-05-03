-- Kinship, Reciprocity, and Social Organization Research Schema
-- For synthetic teaching data, source metadata, relationship records, exchange events, and interpretive memos.

CREATE TABLE IF NOT EXISTS source (
    source_id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    creator TEXT,
    year TEXT,
    source_type TEXT NOT NULL,
    publication_or_context TEXT,
    url TEXT,
    citation TEXT,
    access_notes TEXT,
    ethical_status TEXT DEFAULT 'public_or_synthetic'
);

CREATE TABLE IF NOT EXISTS research_person (
    person_id TEXT PRIMARY KEY,
    person_label TEXT NOT NULL,
    household_id TEXT,
    demographic_note TEXT,
    synthetic_flag TEXT DEFAULT 'synthetic',
    sensitivity_flag TEXT DEFAULT 'none'
);

CREATE TABLE IF NOT EXISTS household (
    household_id TEXT PRIMARY KEY,
    household_label TEXT NOT NULL,
    location_note TEXT,
    source_id TEXT,
    synthetic_flag TEXT DEFAULT 'synthetic',
    ethical_note TEXT,
    FOREIGN KEY (source_id) REFERENCES source(source_id)
);

CREATE TABLE IF NOT EXISTS relationship (
    relationship_id INTEGER PRIMARY KEY AUTOINCREMENT,
    person_id_a TEXT NOT NULL,
    person_id_b TEXT NOT NULL,
    relationship_type TEXT NOT NULL,
    emic_term TEXT,
    etic_category TEXT,
    direction_note TEXT,
    source_id TEXT,
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (person_id_a) REFERENCES research_person(person_id),
    FOREIGN KEY (person_id_b) REFERENCES research_person(person_id),
    FOREIGN KEY (source_id) REFERENCES source(source_id)
);

CREATE TABLE IF NOT EXISTS exchange_event (
    exchange_id INTEGER PRIMARY KEY AUTOINCREMENT,
    giver_person_id TEXT,
    receiver_person_id TEXT,
    household_id TEXT,
    exchange_type TEXT NOT NULL,
    exchange_description TEXT,
    reciprocity_category TEXT,
    obligation_note TEXT,
    event_date TEXT,
    source_id TEXT,
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (giver_person_id) REFERENCES research_person(person_id),
    FOREIGN KEY (receiver_person_id) REFERENCES research_person(person_id),
    FOREIGN KEY (household_id) REFERENCES household(household_id),
    FOREIGN KEY (source_id) REFERENCES source(source_id)
);

CREATE TABLE IF NOT EXISTS interpretive_memo (
    memo_id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_id TEXT,
    memo_title TEXT NOT NULL,
    memo_text TEXT NOT NULL,
    ethical_note TEXT,
    related_article_slug TEXT,
    created_at_utc TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (source_id) REFERENCES source(source_id)
);
