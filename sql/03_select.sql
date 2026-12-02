-- Projeto: Controle de Microlotes de Cafés Especiais
-- Experiência Prática IV
-- Consultas para visualizar e analisar os dados.

-- 1. Consulto os microlotes para identificar o produtor
-- e a fazenda de origem.
SELECT
    m.codigo_microlote,
    p.nome,
    p.nome_fazenda,
    m.variedade,
    m.peso_kg
FROM microlotes m
INNER JOIN produtores p
    ON m.codigo_produtor = p.codigo_produtor
ORDER BY m.codigo_microlote;

-- 2. Consulto os cinco cafés com as maiores notas.
-- O CASE mostra uma classificação de acordo com a nota.
SELECT
    m.codigo_microlote,
    p.nome,
    m.variedade,
    a.nota_final,
    CASE
        WHEN a.nota_final >= 90 THEN 'Excepcional'
        WHEN a.nota_final >= 85 THEN 'Excelente'
        WHEN a.nota_final >= 80 THEN 'Muito bom'
        ELSE 'Abaixo do padrão'
    END AS classificacao
FROM avaliacoes_qualidade a
INNER JOIN microlotes m
    ON a.codigo_microlote = m.codigo_microlote
INNER JOIN produtores p
    ON m.codigo_produtor = p.codigo_produtor
ORDER BY a.nota_final DESC
LIMIT 5;

-- 3. Consulto os microlotes que passaram de 200 kg.
SELECT
    m.codigo_microlote,
    p.nome,
    m.variedade,
    m.peso_kg
FROM microlotes m
INNER JOIN produtores p
    ON m.codigo_produtor = p.codigo_produtor
WHERE m.peso_kg > 200
ORDER BY m.peso_kg DESC;

-- 4. Procuro os microlotes que ainda não foram avaliados.
-- O LEFT JOIN permite encontrar os que não têm avaliação.
SELECT
    m.codigo_microlote,
    p.nome,
    m.variedade,
    m.data_colheita,
    CURRENT_DATE - m.data_colheita AS dias_desde_colheita
FROM microlotes m
INNER JOIN produtores p
    ON m.codigo_produtor = p.codigo_produtor
LEFT JOIN avaliacoes_qualidade a
    ON m.codigo_microlote = a.codigo_microlote
WHERE a.codigo_avaliacao IS NULL
ORDER BY m.data_colheita ASC;

-- 5. Consulto somente os produtores que autorizaram o contato.
SELECT
    codigo_produtor,
    nome,
    nome_fazenda,
    consentimento_contato,
    data_consentimento
FROM produtores
WHERE consentimento_contato = TRUE
ORDER BY data_consentimento;
