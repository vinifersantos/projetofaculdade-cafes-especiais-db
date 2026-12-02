# Modelagem do banco de dados

## Minimundo

O projeto trata do cadastro de produtores de cafés especiais, do registro de microlotes colhidos por esses produtores e do acompanhamento das avaliações de qualidade dos lotes.

## Entidades e atributos

### PRODUTORES

- codigo_produtor (PK)
- nome
- nome_fazenda
- whatsapp
- ciencia_coleta
- consentimento_contato
- data_consentimento

### MICROLOTES

- codigo_microlote (PK)
- codigo_produtor (FK)
- variedade
- peso_kg
- data_colheita

### AVALIACOES_QUALIDADE

- codigo_avaliacao (PK)
- codigo_microlote (FK e UNIQUE)
- nota_final
- perfil_sabor
- data_avaliacao

## Relacionamentos

- PRODUTORES 1:N MICROLOTES. Um produtor pode ter vários microlotes, mas cada microlote está ligado a um produtor.
- MICROLOTES 1:0..1 AVALIACOES_QUALIDADE. Um microlote pode ainda não ter sido avaliado ou ter uma avaliação. A restrição UNIQUE em codigo_microlote garante esse limite no banco.

## Integridade

As chaves primárias identificam cada registro e as chaves estrangeiras garantem que os relacionamentos apontem para registros existentes. O banco também utiliza CHECK para validar o peso, a nota e a coerência dos campos de consentimento.

A exclusão de um produtor que ainda possui microlotes é impedida por ON DELETE RESTRICT. Essa situação foi testada no pgAdmin 4 e o PostgreSQL retornou uma violação de chave estrangeira.

## DER

O arquivo [der-logico.jpg](evidencias/der-logico.jpg) contém a representação lógica e conceitual utilizada como referência para a implementação.
