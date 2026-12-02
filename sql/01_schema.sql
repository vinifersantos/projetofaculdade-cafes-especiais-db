-- Projeto: Controle de Microlotes de Cafés Especiais
-- Experiência Prática IV
-- Criação das tabelas do banco.

CREATE TABLE IF NOT EXISTS produtores (
    codigo_produtor VARCHAR(20) PRIMARY KEY,
    nome TEXT NOT NULL,
    nome_fazenda TEXT NOT NULL,
    whatsapp VARCHAR(20),
    ciencia_coleta BOOLEAN NOT NULL CHECK (ciencia_coleta),
    consentimento_contato BOOLEAN NOT NULL DEFAULT FALSE,
    data_consentimento TIMESTAMPTZ,
    CHECK (
        (consentimento_contato = TRUE AND data_consentimento IS NOT NULL)
        OR
        (consentimento_contato = FALSE AND data_consentimento IS NULL)
    ),
    CHECK (whatsapp IS NULL OR consentimento_contato = TRUE)
);

CREATE TABLE IF NOT EXISTS microlotes (
    codigo_microlote VARCHAR(20) PRIMARY KEY,
    codigo_produtor VARCHAR(20) NOT NULL,
    variedade TEXT NOT NULL,
    peso_kg NUMERIC(10,2) NOT NULL CHECK (peso_kg > 0),
    data_colheita DATE NOT NULL,
    CONSTRAINT fk_microlotes_produtores
        FOREIGN KEY (codigo_produtor)
        REFERENCES produtores(codigo_produtor)
        ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS avaliacoes_qualidade (
    codigo_avaliacao VARCHAR(20) PRIMARY KEY,
    codigo_microlote VARCHAR(20) NOT NULL UNIQUE,
    nota_final NUMERIC(5,2) NOT NULL CHECK (nota_final BETWEEN 0 AND 100),
    perfil_sabor TEXT NOT NULL,
    data_avaliacao DATE NOT NULL,
    CONSTRAINT fk_avaliacoes_microlotes
        FOREIGN KEY (codigo_microlote)
        REFERENCES microlotes(codigo_microlote)
        ON DELETE RESTRICT
);
