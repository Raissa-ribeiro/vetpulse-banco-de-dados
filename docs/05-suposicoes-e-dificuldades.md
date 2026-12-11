# 05 — Suposições e dificuldades

## Suposições de projeto
1. Toda consulta nasce de um agendamento, inclusive as urgências, que recebem um agendamento na chegada.
2. Cada pet tem o seu próprio agendamento, mesmo quando o tutor leva vários animais no mesmo horário.
3. Um paciente pode ter vários tutores ao mesmo tempo, com um deles marcado como "Principal".
4. Internação e exames são registrados, nesta versão, como tipos de atendimento do agendamento.
5. Temperatura, anamnese e evolução clínica ficam no campo `observacoes_clinicas` da consulta.
6. O estoque é controlado por lote; as saídas acontecem pelas prescrições e as entradas atualizam `quantidade_atual`.
7. Recepcionistas e gestores são cadastrados como PROFISSIONAL, com `crmv` e `especialidade` vazios.
8. Toda consulta gera ao menos uma cobrança, que pode ser parcelada.
9. O valor da cobrança é gravado no momento do atendimento, porque os preços podem mudar.
10. O tutor não acessa o sistema nesta fase.

## Dificuldades encontradas
- **Separar cadastros de eventos:** resolvido seguindo o fluxo real de um atendimento (agendar → atender → prescrever → baixar estoque → cobrar).
- **Tutor e paciente:** o modelo inicial previa um tutor por animal; ao considerar casos reais, a relação virou N:N, com tabela associativa.
- **Um agendamento para vários pets:** descartado, porque impediria saber qual animal compareceu; cada pet tem o seu agendamento.
- **Agendamento × consulta e consulta × cobrança:** os requisitos não diziam se eram 1:1; optei por 1:N para permitir mais de um atendimento por visita e cobranças parceladas.
- **Cardinalidade mínima e máxima:** entender a diferença entre "obrigatório ou opcional" e "um ou muitos".
- **Marcação de PK e FK:** corrigida após revisão, entendendo que a FK é o campo que vem de outra tabela.
- **Redundância entre consulta e agendamento:** identificada na normalização e eliminada na 3FN.
- **Funções diferentes na mesma entidade:** uma única tabela PROFISSIONAL com `perfil_acesso`, em vez de uma tabela por função.
