# 07 — Implementação em SQL (DML)

## Ambiente
O SGBD utilizado foi o **MySQL 8.0**. Como não foi possível instalar programas no computador, a ferramenta de gerenciamento foi o **DB Fiddle**, uma plataforma online e gratuita que executa o MySQL pelo navegador. A plataforma separa os scripts de estrutura e dados (Schema SQL) das consultas e alterações (Query SQL) e mostra os resultados em tabela.

## Ordem das tabelas
Por causa das chaves estrangeiras, as tabelas são criadas e povoadas por níveis:

| Nível | Tabelas | Por quê |
| --- | --- | --- |
| 1 | tutor, paciente, profissional, item_estoque | Não têm FK |
| 2 | tutor_paciente, agendamento | Dependem só do nível 1 |
| 3 | consulta_prontuario | Depende do agendamento |
| 4 | prescricao_vacinacao, atendimento_financeiro | Dependem da consulta |

Na exclusão, a ordem é a inversa: primeiro os registros filhos, depois os pais.

## O que cada script demonstra
| Script | Demonstra |
| --- | --- |
| `02_insert.sql` | INSERT com lista de colunas, NULL, DEFAULT e relação N:N |
| `03_select.sql` | JOIN entre até 5 tabelas, WHERE, ORDER BY e LIMIT |
| `04_update.sql` | UPDATE com WHERE pela PK, cálculo (`quantidade - 1`) e `IN` |
| `05_delete.sql` | DELETE seguro e tratamento de dependência (erro 1451) |

## Reflexão
Nesta etapa, o modelo do VetPulse deixou de ser só um desenho e passou a funcionar como um banco de verdade. O primeiro desafio foi o ambiente: como não pude instalar programas no computador, usei o DB Fiddle, e percebi que dá para praticar SQL de forma profissional só com o navegador. Na carga de dados, entendi na prática por que a ordem das tabelas importa: uma chave estrangeira só aceita um registro que já existe. Nas consultas com JOIN, vi o resultado da normalização: os dados estão separados, mas podem ser unidos para responder perguntas reais da clínica. Os comandos UPDATE e DELETE me mostraram a importância do WHERE e das chaves estrangeiras como proteção: um comando sem filtro alteraria a tabela inteira, e o erro 1451 impediu que eu excluísse um tutor ainda vinculado a um animal.
