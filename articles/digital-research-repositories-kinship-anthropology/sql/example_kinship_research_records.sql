-- Example records for kinship anthropology research workflows.
-- All examples are synthetic teaching records.

INSERT INTO source (
    source_id,
    title,
    creator,
    year,
    source_type,
    publication_or_context,
    citation,
    ethical_status
) VALUES
('SRC_SYNTH_001', 'Synthetic Kinship Teaching Dataset', 'Content Catalyst LLC', '2026', 'synthetic_teaching_corpus', 'Article teaching example', 'Synthetic teaching dataset created for repository demonstration.', 'synthetic');

INSERT INTO household (
    household_id,
    household_label,
    location_note,
    source_id,
    synthetic_flag,
    ethical_note
) VALUES
('HH001', 'Synthetic Household 001', 'No real location; teaching example', 'SRC_SYNTH_001', 'synthetic', 'Synthetic household only.');

INSERT INTO research_person (
    person_id,
    person_label,
    household_id,
    demographic_note,
    synthetic_flag,
    sensitivity_flag
) VALUES
('P001', 'Synthetic Person 001', 'HH001', 'No real demographic data', 'synthetic', 'none'),
('P002', 'Synthetic Person 002', 'HH001', 'No real demographic data', 'synthetic', 'none'),
('P003', 'Synthetic Person 003', NULL, 'No real demographic data', 'synthetic', 'none');

INSERT INTO relationship (
    person_id_a,
    person_id_b,
    relationship_type,
    emic_term,
    etic_category,
    direction_note,
    source_id,
    sensitivity_flag
) VALUES
('P001', 'P002', 'sibling', 'synthetic_term_1', 'siblinghood', 'bidirectional synthetic example', 'SRC_SYNTH_001', 'none'),
('P003', 'P001', 'remittance_sender', 'synthetic_term_2', 'translocal kin support', 'P003 sends support to P001', 'SRC_SYNTH_001', 'none');

INSERT INTO exchange_event (
    giver_person_id,
    receiver_person_id,
    household_id,
    exchange_type,
    exchange_description,
    reciprocity_category,
    obligation_note,
    source_id,
    sensitivity_flag
) VALUES
('P003', 'P001', 'HH001', 'remittance', 'Synthetic support transfer', 'generalized_reciprocity', 'Synthetic example of long-distance obligation', 'SRC_SYNTH_001', 'none');
