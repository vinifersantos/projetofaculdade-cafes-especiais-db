-- Projeto: Controle de Microlotes de Cafés Especiais
-- Consultas para conferir os registros depois dos testes.

-- Quantidade de registros em cada tabela.
SELECT 'Produtores' AS tabela, COUNT(*) AS total
FROM produtores
UNION ALL
SELECT 'Microlotes', COUNT(*)
FROM microlotes
UNION ALL
SELECT 'Avaliações', COUNT(*)
FROM avaliacoes_qualidade;

-- Microlotes acima de 200 kg.
SELECT codigo_microlote, peso_kg
FROM microlotes
WHERE peso_kg > 200
ORDER BY peso_kg DESC;

-- Microlotes que ainda não possuem avaliação.
SELECT
    m.codigo_microlote,
    m.data_colheita
FROM microlotes m
LEFT JOIN avaliacoes_qualidade a
    ON a.codigo_microlote = m.codigo_microlote
WHERE a.codigo_avaliacao IS NULL
ORDER BY m.data_colheita;

-- Produtores que autorizaram o contato.
SELECT
    codigo_produtor,
    nome,
    data_consentimento
FROM produtores
WHERE consentimento_contato = TRUE;
