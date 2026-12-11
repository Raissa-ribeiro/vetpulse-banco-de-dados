# 04 — Normalização

O diagrama inicial foi analisado em três etapas, uma para cada forma normal.

## 1ª Forma Normal: atributos atômicos
- **TUTOR.endereco** reunia rua, número, bairro e cidade. Foi decomposto em `logradouro`, `numero`, `bairro` e `cidade`.
- **PACIENTE.microchip_ou_observacoes** misturava duas informações. Foi separado em `numero_microchip` (UNIQUE) e `observacoes`.
- **PACIENTE.id_tutor** permitia um só tutor por animal; registrar outro criaria um grupo repetitivo. O relacionamento era N:N e foi decomposto na tabela associativa **TUTOR_PACIENTE**.
- Os itens de uma consulta não ficam numa lista: cada um é uma linha de PRESCRICAO_VACINACAO.

## 2ª Forma Normal: dependência total da chave
A única chave composta é a de TUTOR_PACIENTE. O atributo `grau_responsabilidade` depende do par tutor + paciente. Dados como nome e CPF do tutor dependem só de `id_tutor` e por isso ficam apenas em TUTOR. As demais tabelas têm chave simples e já atendem à 2FN.

## 3ª Forma Normal: sem dependência transitiva
CONSULTA_PRONTUARIO guardava `id_agendamento`, `id_paciente` e `id_profissional`. Como o agendamento já determina paciente e profissional, havia a dependência `id_consulta → id_agendamento → id_paciente, id_profissional`. Os dois campos foram removidos e passam a ser obtidos pelo agendamento.

PRESCRICAO_VACINACAO e ATENDIMENTO_FINANCEIRO também guardam só as chaves estrangeiras, sem repetir dados do item, do tutor ou do paciente. O `valor_total` foi mantido de propósito, como registro histórico do valor cobrado na data.

## Resumo das alterações

| Modelo inicial | Problema | Modelo final | Forma normal |
| --- | --- | --- | --- |
| `endereco` em TUTOR | Atributo composto | `logradouro`, `numero`, `bairro`, `cidade` | 1FN |
| `microchip_ou_observacoes` | Dois dados num campo | `numero_microchip` e `observacoes` | 1FN |
| `id_tutor` em PACIENTE | Um tutor só; grupo repetitivo | Tabela TUTOR_PACIENTE | 1FN |
| `id_paciente` e `id_profissional` em CONSULTA | Dependência transitiva | Removidos; vêm do AGENDAMENTO | 3FN |
