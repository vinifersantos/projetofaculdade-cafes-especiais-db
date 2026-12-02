-- Projeto: Controle de Microlotes de Cafés Especiais
-- Experiência Prática IV
-- Atualizações em registros específicos.

-- 1. Corrijo o peso do microlote depois de uma nova pesagem.
UPDATE microlotes
SET peso_kg = 185.00
WHERE codigo_microlote = 'MIC-0001';

-- 2. Corrijo a nota depois de revisar a avaliação.
UPDATE avaliacoes_qualidade
SET nota_final = 89.00
WHERE codigo_avaliacao = 'AVQ-0001';

-- 3. O produtor decidiu retirar a autorização de contato.
-- Por isso também limpo a data e o número de WhatsApp.
UPDATE produtores
SET
    consentimento_contato = FALSE,
    data_consentimento = NULL,
    whatsapp = NULL
WHERE codigo_produtor = 'PRD-0003';
