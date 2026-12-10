CREATE DATABASE IF NOT EXISTS linguistic_corpus
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE linguistic_corpus;

CREATE TABLE languages (
    language_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(5) NOT NULL UNIQUE,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE corpus_texts (
    text_id INT AUTO_INCREMENT PRIMARY KEY,
    language_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    domain VARCHAR(50) NOT NULL, 
    word_count INT NOT NULL CHECK (word_count >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (language_id) REFERENCES languages(language_id)
        ON DELETE RESTRICT
);

CREATE TABLE lexicon_terms (
    term_id INT AUTO_INCREMENT PRIMARY KEY,
    language_id INT NOT NULL,
    lemma VARCHAR(100) NOT NULL,
    pos_tag ENUM('NOUN', 'VERB', 'ADJ', 'ADV', 'OTHER') NOT NULL,
    frequency_count INT NOT NULL DEFAULT 1,
    FOREIGN KEY (language_id) REFERENCES languages(language_id)
        ON DELETE RESTRICT,
    UNIQUE KEY uq_lang_lemma (language_id, lemma)
);

CREATE TABLE translations (
    translation_id INT AUTO_INCREMENT PRIMARY KEY,
    source_term_id INT NOT NULL,
    target_term_id INT NOT NULL,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    context_note VARCHAR(255),
    FOREIGN KEY (source_term_id) REFERENCES lexicon_terms(term_id) ON DELETE CASCADE,
    FOREIGN KEY (target_term_id) REFERENCES lexicon_terms(term_id) ON DELETE CASCADE
);

INSERT INTO languages (code, name) VALUES
('en', 'English'),
('fr', 'French');

INSERT INTO corpus_texts (language_id, title, domain, word_count) VALUES
(1, 'User Onboarding Guide v2.1', 'UI Localization', 1450),
(1, 'REST API Authentication Docs', 'IT Documentation', 2300),
(2, 'Guide de démarrage utilisateur', 'UI Localization', 1620),
(2, 'Traitement automatique des langues', 'NLP', 3100);

INSERT INTO lexicon_terms (language_id, lemma, pos_tag, frequency_count) VALUES
(1, 'settings', 'NOUN', 42),
(1, 'authentication', 'NOUN', 35),
(1, 'submit', 'VERB', 28),
(1, 'database', 'NOUN', 19),
(2, 'paramètres', 'NOUN', 40),
(2, 'authentification', 'NOUN', 33),
(2, 'soumettre', 'VERB', 25);

INSERT INTO translations (source_term_id, target_term_id, is_verified, context_note) VALUES
(1, 5, TRUE, 'UI menu item'),
(2, 6, TRUE, 'API & security docs'),
(3, 7, FALSE, 'Form button label — needs UX review');
