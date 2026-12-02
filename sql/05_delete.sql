-- Projeto: Controle de Microlotes de Cafés Especiais
-- Experiência Prática IV
-- Teste de exclusões sem deixar as alterações gravadas.

BEGIN;

-- 1. Excluo uma avaliação que foi cadastrada incorretamente.
DELETE FROM avaliacoes_qualidade
WHERE codigo_avaliacao = 'AVQ-0007';

-- 2. Excluo os microlotes do produtor PRD-0004 que não
-- possuem mais avaliação depois da exclusão acima.
DELETE FROM microlotes
WHERE codigo_produtor = 'PRD-0004'
AND NOT EXISTS (
    SELECT 1
    FROM avaliacoes_qualidade
    WHERE avaliacoes_qualidade.codigo_microlote = microlotes.codigo_microlote
);

-- 3. Excluo o produtor somente se não houver microlotes ligados a ele.
DELETE FROM produtores
WHERE codigo_produtor = 'PRD-0004'
AND NOT EXISTS (
    SELECT 1
    FROM microlotes
    WHERE microlotes.codigo_produtor = produtores.codigo_produtor
);

-- Desfaço os testes para manter os registros cadastrados.
ROLLBACK;
