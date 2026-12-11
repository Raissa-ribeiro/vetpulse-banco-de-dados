# VetPulse — Banco de Dados de Clínica Veterinária

Projeto completo de banco de dados para o **VetPulse**, sistema de gestão da clínica veterinária fictícia **Vida & Patas**. Desenvolvido na disciplina de Modelagem de Banco de Dados do curso de Tecnologia em Inteligência Artificial, vai do levantamento de requisitos até o banco implementado em **MySQL**, com scripts de criação, carga, consulta, atualização e exclusão.

## O problema

A clínica sofria com prontuários dispersos, falhas de agendamento e perdas de medicamentos e vacinas por vencimento ou falta em estoque. O VetPulse centraliza o histórico clínico dos pacientes, organiza o fluxo de atendimento e transforma os registros do dia a dia em informações para a gestão.

## Premissas do sistema

- Um tutor pode ter vários animais, e um animal pode ter mais de um tutor (N:N, resolvida por `tutor_paciente`).
- Todo atendimento começa por um agendamento, e só agendamentos concluídos geram consulta.
- O paciente e o profissional da consulta são obtidos pelo agendamento, sem repetir dados (3FN).
- Cada prescrição ou vacina usa um item do estoque, controlado por lote e validade.
- Toda consulta gera ao menos uma cobrança, que nasce "Pendente" e muda para "Pago" no pagamento.
- O CRMV é obrigatório só para veterinários.
- Um profissional não pode ter dois agendamentos no mesmo horário.

## Diagrama Entidade-Relacionamento

![DER do VetPulse](diagrama/vetpulse-der.png)

## Estrutura do modelo (9 tabelas, 3FN)

| Tabela | O que representa | PK | FKs |
| --- | --- | --- | --- |
| tutor | Responsável pelo animal | id_tutor | — |
| paciente | Animal atendido | id_paciente | — |
| profissional | Veterinários, recepcionistas e gestores | id_profissional | — |
| item_estoque | Medicamentos, vacinas e insumos | id_item | — |
| tutor_paciente | Vínculo N:N entre tutor e paciente | id_tutor + id_paciente | tutor, paciente |
| agendamento | Reserva de horário | id_agendamento | paciente, profissional |
| consulta_prontuario | Registro clínico do atendimento | id_consulta | agendamento |
| prescricao_vacinacao | Medicamento ou vacina da consulta | id_prescricao | consulta_prontuario, item_estoque |
| atendimento_financeiro | Cobrança da consulta | id_cobranca | consulta_prontuario |

Restrições: PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE (CPF, CRMV, microchip), DEFAULT (status) e CHECK (valores permitidos e números não negativos).

## Normalização em resumo

- **1FN:** endereço separado em campos atômicos; microchip e observações em colunas diferentes; vínculo tutor–paciente na tabela `tutor_paciente`.
- **2FN:** em `tutor_paciente`, `grau_responsabilidade` depende do par inteiro.
- **3FN:** a consulta deixou de repetir paciente e profissional, que vêm do agendamento.

## Estrutura do repositório

```
vetpulse-banco-de-dados/
├── README.md
├── diagrama/        DER final (imagem e arquivo do draw.io)
├── docs/            Documentação de cada etapa do projeto
└── scripts/         Scripts SQL, na ordem de execução
```

## Pré-requisitos

- **SGBD:** MySQL 8.0
- **Ferramenta:** [DB Fiddle](https://www.db-fiddle.com/) (online, sem instalação) ou MySQL Workbench.

## Ordem de execução dos scripts

| Ordem | Script | O que faz |
| --- | --- | --- |
| 1 | [`01_criacao.sql`](scripts/01_criacao.sql) | Cria as 9 tabelas, das independentes para as dependentes |
| 2 | [`02_insert.sql`](scripts/02_insert.sql) | Povoa as tabelas na mesma ordem da criação |
| 3 | [`03_select.sql`](scripts/03_select.sql) | 4 consultas com JOIN, WHERE, ORDER BY e LIMIT |
| 4 | [`04_update.sql`](scripts/04_update.sql) | 4 atualizações com WHERE pela chave primária |
| 5 | [`05_delete.sql`](scripts/05_delete.sql) | 3 exclusões seguras, primeiro os filhos e depois os pais |

### Como executar no DB Fiddle

1. Selecione **MySQL 8.0**.
2. No painel **Schema SQL**, cole `01_criacao.sql` e, abaixo, `02_insert.sql`.
3. No painel **Query SQL**, cole o script que deseja testar (03, 04 ou 05).
4. Clique em **Run**. O DB Fiddle recria o banco a cada execução.

### Como executar no MySQL Workbench

1. Rode `CREATE DATABASE vetpulse CHARACTER SET utf8mb4;` e `USE vetpulse;`.
2. Abra e execute os scripts de 01 a 05, nesta ordem.

## Documentação

| Arquivo | Conteúdo |
| --- | --- |
| [01 - Documento preliminar](docs/01-documento-preliminar.md) | Escopo, atores, processos, entidades |
| [02 - Dicionário de dados](docs/02-dicionario-de-dados.md) | Atributos, tipos e restrições |
| [03 - Relacionamentos](docs/03-relacionamentos.md) | Cardinalidades e justificativas |
| [04 - Normalização](docs/04-normalizacao.md) | Análise da 1FN à 3FN |
| [05 - Suposições e dificuldades](docs/05-suposicoes-e-dificuldades.md) | Decisões de projeto |
| [06 - Conclusão e reflexão](docs/06-conclusao-e-reflexao.md) | Fechamento da modelagem |
| [07 - Implementação em SQL](docs/07-implementacao-sql.md) | Ambiente, ordem das tabelas e reflexão da etapa DML |

## Tecnologias

MySQL 8.0 · SQL (DDL e DML) · DB Fiddle · draw.io · Markdown

## Autora

**Raissa Ribeiro** · [LinkedIn](https://www.linkedin.com/in/raissa-ribeiro-2a683322b) · [GitHub](https://github.com/Raissa-ribeiro)
