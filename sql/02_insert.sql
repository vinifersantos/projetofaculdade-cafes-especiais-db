-- Projeto: Controle de Microlotes de Cafés Especiais
-- Experiência Prática IV
-- Dados fictícios para testar o banco.

BEGIN;

-- Primeiro cadastro os produtores, pois vou precisar deles
-- para relacionar os microlotes.
INSERT INTO produtores (
    codigo_produtor,
    nome,
    nome_fazenda,
    whatsapp,
    ciencia_coleta,
    consentimento_contato,
    data_consentimento
)
VALUES
    ('PRD-0001', 'João Silva', 'Fazenda Boa Vista', NULL, TRUE, FALSE, NULL),
    ('PRD-0002', 'Maria Oliveira', 'Fazenda Horizonte', NULL, TRUE, FALSE, NULL),
    ('PRD-0003', 'Pedro Santos', 'Fazenda Santa Clara', NULL, TRUE, TRUE, '2026-06-01 09:00:00-03'),
    ('PRD-0004', 'Ana Costa', 'Fazenda Monte Verde', NULL, TRUE, FALSE, NULL),
    ('PRD-0005', 'Carlos Almeida', 'Fazenda Bela Serra', NULL, TRUE, TRUE, '2026-06-05 10:30:00-03');

-- Depois cadastro os microlotes usando os códigos dos produtores.
-- Alguns pesos passam de 200 kg para testar uma das consultas.
INSERT INTO microlotes (
    codigo_microlote,
    codigo_produtor,
    variedade,
    peso_kg,
    data_colheita
)
VALUES
    ('MIC-0001', 'PRD-0001', 'Bourbon', 180.00, '2026-06-10'),
    ('MIC-0002', 'PRD-0001', 'Catuaí', 120.50, '2026-06-12'),
    ('MIC-0003', 'PRD-0002', 'Arara', 210.00, '2026-06-14'),
    ('MIC-0004', 'PRD-0002', 'Mundo Novo', 95.00, '2026-06-15'),
    ('MIC-0005', 'PRD-0003', 'Bourbon', 150.00, '2026-06-16'),
    ('MIC-0006', 'PRD-0003', 'Catucaí', 230.50, '2026-06-18'),
    ('MIC-0007', 'PRD-0004', 'Geisha', 80.00, '2026-06-20'),
    ('MIC-0008', 'PRD-0004', 'Arara', 175.00, '2026-06-22'),
    ('MIC-0009', 'PRD-0005', 'Catuaí', 130.00, '2026-06-24'),
    ('MIC-0010', 'PRD-0005', 'Bourbon', 190.00, '2026-06-25');

-- Por último cadastro as avaliações.
-- Os três últimos microlotes ficam sem avaliação para testar
-- a consulta que procura lotes ainda pendentes.
INSERT INTO avaliacoes_qualidade (
    codigo_avaliacao,
    codigo_microlote,
    nota_final,
    perfil_sabor,
    data_avaliacao
)
VALUES
    ('AVQ-0001', 'MIC-0001', 88.50, 'Chocolate e caramelo', '2026-06-20'),
    ('AVQ-0002', 'MIC-0002', 84.00, 'Castanhas e chocolate', '2026-06-22'),
    ('AVQ-0003', 'MIC-0003', 91.50, 'Frutas vermelhas e mel', '2026-06-24'),
    ('AVQ-0004', 'MIC-0004', 78.50, 'Notas amadeiradas', '2026-06-25'),
    ('AVQ-0005', 'MIC-0005', 87.25, 'Caramelo e baunilha', '2026-06-26'),
    ('AVQ-0006', 'MIC-0006', 85.50, 'Chocolate e frutas secas', '2026-06-28'),
    ('AVQ-0007', 'MIC-0007', 94.00, 'Floral e frutas cítricas', '2026-06-30');

COMMIT;
