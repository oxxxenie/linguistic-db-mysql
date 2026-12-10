# Multilingual Linguistic Corpus & Glossary (MySQL)

A relational database project designed in **MySQL** to store multilingual corpus texts (**English & French**), extracted lexical terms, and verified localization/translation pairs.

Created as part of **Computational Linguistics & Databases** practice to demonstrate relational modeling, ER-diagram design, and analytical SQL querying (including QA checks for untranslated terms).

## Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    LANGUAGES ||--o{ CORPUS_TEXTS : "written_in"
    LANGUAGES ||--o{ LEXICON_TERMS : "belongs_to"
    LEXICON_TERMS ||--o{ TRANSLATIONS : "source_term"
    LEXICON_TERMS ||--o{ TRANSLATIONS : "target_term"

    LANGUAGES {
        int language_id PK
        varchar code UK
        varchar name
    }
    CORPUS_TEXTS {
        int text_id PK
        int language_id FK
        varchar title
        varchar domain
        int word_count
    }
    LEXICON_TERMS {
        int term_id PK
        int language_id FK
        varchar lemma
        enum pos_tag
        int frequency_count
    }
    TRANSLATIONS {
        int translation_id PK
        int source_term_id FK
        int target_term_id FK
        boolean is_verified
        varchar context_note
    }
```

## Project Files
```text
├── schema.sql    # Database DDL, foreign key constraints, and EN/FR sample data
├── queries.sql   # Analytical & QA queries (JOIN, LEFT JOIN, GROUP BY, HAVING)
└── README.md     # Documentation and ER schema
```

## Key SQL Use Cases (`queries.sql`)
- **Localization QA (`LEFT JOIN`):** automatically detects English source terms that are missing French translations (e.g., `database`).
- **Verification workflow:** filters glossary pairs awaiting linguistic/UX review (`is_verified = FALSE`).
- **Corpus analytics (`GROUP BY`, `SUM`, `AVG`):** calculates total word counts per language and domain statistics.
