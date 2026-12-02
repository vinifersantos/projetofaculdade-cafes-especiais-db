# Controle de Microlotes de Cafés Especiais

Projeto acadêmico desenvolvido na graduação em Engenharia de Software, na disciplina de Modelagem de Banco de Dados. A proposta foi criar uma base relacional para organizar produtores, microlotes de café e avaliações de qualidade.

## Tecnologias utilizadas

- PostgreSQL 18.4
- pgAdmin 4
- SQL
- GitHub

## Sobre o minimundo

O sistema representa o controle de microlotes de cafés especiais desde o cadastro do produtor até a avaliação de qualidade do lote.

O banco possui três entidades principais:

- **produtores:** identifica o produtor, sua fazenda e as informações relacionadas à ciência da coleta e ao consentimento para contato.
- **microlotes:** registra a variedade, o peso e a data de colheita, além de identificar o produtor responsável.
- **avaliacoes_qualidade:** armazena a nota final, o perfil de sabor e a data da avaliação de cada microlote.

### Relacionamentos

- Um produtor pode cadastrar vários microlotes.
- Cada microlote pertence a um único produtor.
- Um microlote pode ainda não ter sido avaliado ou possuir uma avaliação. A restrição UNIQUE em codigo_microlote impede mais de uma avaliação para o mesmo lote.

## Ambiente utilizado

- SGBD: PostgreSQL 18.4
- Ferramenta de administração: pgAdmin 4
- Banco: cafes_especiais
- Host local: localhost
- Porta PostgreSQL: 5432

A porta foi conferida no próprio pgAdmin com o comando SHOW port.

## Como executar

1. Instale o PostgreSQL e o pgAdmin 4.
2. Inicie o serviço do PostgreSQL.
3. Crie um banco chamado cafes_especiais.
4. No pgAdmin, conecte-se ao banco usando localhost, porta 5432 e o usuário configurado na instalação.
5. Abra o Query Tool e execute os arquivos da pasta sql na ordem abaixo.

| Ordem | Arquivo | Finalidade |
|---|---|---|
| 1 | 01_schema.sql | Cria as tabelas, chaves e restrições |
| 2 | 02_insert.sql | Insere os dados fictícios de exemplo |
| 3 | 03_select.sql | Executa consultas com JOIN, filtros, ordenação e classificação |
| 4 | 04_update.sql | Demonstra alterações em registros específicos |
| 5 | 05_delete.sql | Demonstra exclusões dentro de uma transação com ROLLBACK |
| 6 | 06_verificacao.sql | Confere as quantidades e os registros após os testes |

**Atenção:** execute 02_insert.sql apenas uma vez em um banco vazio. O script de inserção não foi feito para ser executado repetidamente sobre os mesmos dados. O script de atualização altera registros; para repetir os testes a partir da carga original, recrie o banco ou restaure os valores.

## Regras de integridade

- As três tabelas possuem chave primária.
- As chaves estrangeiras ligam os microlotes aos produtores e as avaliações aos microlotes.
- O peso do microlote deve ser maior que zero.
- A nota final deve ficar entre 0 e 100.
- O código do microlote é único na tabela de avaliações.
- A exclusão de um produtor que ainda possui microlotes é bloqueada pela regra ON DELETE RESTRICT.
- Os campos de consentimento e data de consentimento precisam permanecer coerentes.

O limite de 200 kg utilizado em uma das consultas e as faixas de classificação das notas são critérios didáticos adotados no exercício, não padrões oficiais de classificação de cafés.

## Modelagem

O DER lógico e o modelo conceitual utilizados no projeto estão disponíveis em [docs/modelagem.md](docs/modelagem.md).

![DER do projeto](docs/evidencias/der-logico.jpg)

## Evidências

As capturas de tela das atividades realizadas no pgAdmin 4 estão em [docs/evidencias](docs/evidencias/README.md). Elas mostram a configuração do ambiente, criação das tabelas, consultas, atualizações, integridade referencial e o uso de ROLLBACK.

## Dados e privacidade

Os registros de produtores, fazendas e microlotes utilizados nos scripts são dados fictícios de demonstração. Não há senhas, tokens ou credenciais de acesso neste repositório.

## Licença

Este projeto está disponibilizado sob a licença MIT. Consulte o arquivo LICENSE.
