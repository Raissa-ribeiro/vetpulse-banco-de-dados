# 03 — Relacionamentos

Todos os relacionamentos do modelo são **binários** (ligam duas entidades). A regra usada em todos: a tabela que guarda a chave estrangeira fica do lado "muitos".

## 1. TUTOR — PACIENTE · é responsável por · N:N
- **Cardinalidade:** um tutor é responsável por 0 a N pacientes; um paciente tem 0 a N tutores.
- **Justificativa:** um tutor pode ter vários animais, e um animal pode ter mais de um responsável ao mesmo tempo (por exemplo, um casal). A relação é resolvida pela tabela associativa TUTOR_PACIENTE, que guarda cada par e o grau de responsabilidade. A chave primária composta (`id_tutor` + `id_paciente`) impede vínculos duplicados.

## 2. PACIENTE — AGENDAMENTO · possui · 1:N
- **Cardinalidade:** um paciente possui 0 a N agendamentos; cada agendamento pertence a 1 paciente.
- **Justificativa:** o animal volta à clínica várias vezes. Cada agendamento é de um único animal; se o tutor leva dois pets, cada um tem o seu horário. A FK `id_paciente` fica em AGENDAMENTO.

## 3. PROFISSIONAL — AGENDAMENTO · atende · 1:N
- **Cardinalidade:** um profissional atende 0 a N agendamentos; cada agendamento tem 1 profissional.
- **Justificativa:** um veterinário atende vários agendamentos; recepcionistas e gestores podem não ter nenhum. Cada agendamento tem um responsável, o que organiza a agenda e evita conflitos de horário. A FK `id_profissional` fica em AGENDAMENTO.

## 4. AGENDAMENTO — CONSULTA_PRONTUARIO · gera · 1:N
- **Cardinalidade:** um agendamento gera uma ou mais consultas; cada consulta vem de 1 agendamento.
- **Justificativa:** na mesma visita, o paciente pode passar por mais de um atendimento (por exemplo, consulta e vacinação), e cada um gera o seu prontuário. Toda consulta nasce de um agendamento, por isso a consulta guarda só `id_agendamento`.

## 5. CONSULTA_PRONTUARIO — PRESCRICAO_VACINACAO · contém · 1:N
- **Cardinalidade:** uma consulta contém 0 a N prescrições ou vacinas; cada prescrição pertence a 1 consulta.
- **Justificativa:** numa consulta o veterinário pode prescrever um medicamento e aplicar uma vacina; cada item é uma linha. A FK `id_consulta` fica em PRESCRICAO_VACINACAO.

## 6. ITEM_ESTOQUE — PRESCRICAO_VACINACAO · é utilizado em · 1:N
- **Cardinalidade:** um item é utilizado em uma ou mais prescrições; cada prescrição usa 1 item.
- **Justificativa:** o mesmo lote é usado em várias prescrições ao longo do tempo. Cada linha aponta para um item, o que permite dar baixa no estoque e rastrear lote e validade. A FK `id_item_estoque` fica em PRESCRICAO_VACINACAO.

## 7. CONSULTA_PRONTUARIO — ATENDIMENTO_FINANCEIRO · origina · 1:N
- **Cardinalidade:** uma consulta origina 1 a N cobranças; cada cobrança pertence a 1 consulta.
- **Justificativa:** toda consulta gera ao menos uma cobrança (mesmo de valor zero) e pode gerar várias em caso de parcelamento ou de cobrança separada de serviços e itens. A FK `id_consulta` fica em ATENDIMENTO_FINANCEIRO.
