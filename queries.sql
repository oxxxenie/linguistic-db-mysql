USE linguistic_corpus;

-- Verified EN-FR pairs
SELECT
    src.lemma AS english_term,
    tgt.lemma AS french_term,
    t.context_note
FROM translations t
JOIN lexicon_terms src ON t.source_term_id = src.term_id
JOIN lexicon_terms tgt ON t.target_term_id = tgt.term_id
WHERE t.is_verified = TRUE;

-- Find untranslated EN terms
SELECT
    lt.term_id,
    lt.lemma AS untranslated_en_term,
    lt.frequency_count
FROM lexicon_terms lt
JOIN languages l ON lt.language_id = l.language_id
LEFT JOIN translations t ON lt.term_id = t.source_term_id
WHERE l.code = 'en' AND t.translation_id IS NULL;

-- Pending UX review
SELECT
    src.lemma AS source_en,
    tgt.lemma AS target_fr,
    t.context_note
FROM translations t
JOIN lexicon_terms src ON t.source_term_id = src.term_id
JOIN lexicon_terms tgt ON t.target_term_id = tgt.term_id
WHERE t.is_verified = FALSE;

-- Word count per language
SELECT
    l.name AS language,
    COUNT(ct.text_id) AS total_texts,
    SUM(ct.word_count) AS total_words
FROM languages l
LEFT JOIN corpus_texts ct ON l.language_id = ct.language_id
GROUP BY l.language_id, l.name;

-- Top 5 frequent terms
SELECT
    l.code AS lang,
    lt.lemma,
    lt.pos_tag,
    lt.frequency_count
FROM lexicon_terms lt
JOIN languages l ON lt.language_id = l.language_id
ORDER BY lt.frequency_count DESC
LIMIT 5;

-- Average length by domain
SELECT
    domain,
    ROUND(AVG(word_count), 0) AS avg_word_count
FROM corpus_texts
GROUP BY domain
HAVING AVG(word_count) > 1500;
