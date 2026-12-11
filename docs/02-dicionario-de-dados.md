# 02 — Dicionário de dados


## 1. TUTOR
Pessoa responsável pelo animal. Agenda atendimentos, autoriza procedimentos e faz os pagamentos.

- **id_tutor** (INT, PK, auto-incremento): identificador único do tutor.
- **nome_completo** (VARCHAR(150), NOT NULL): nome completo do tutor.
- **cpf** (CHAR(11), NOT NULL, UNIQUE): CPF do tutor, só números; não pode se repetir.
- **telefone** (VARCHAR(15), NOT NULL): telefone de contato principal.
- **email** (VARCHAR(150)): e-mail de contato; opcional.
- **logradouro** (VARCHAR(150), NOT NULL): rua, avenida ou quadra do endereço.
- **numero** (VARCHAR(10)): número do imóvel; texto para aceitar "S/N" ou "Lote 5".
- **bairro** (VARCHAR(80), NOT NULL): bairro do endereço.
- **cidade** (VARCHAR(80), NOT NULL): cidade do endereço.

## 2. TUTOR_PACIENTE (tabela associativa)
Resolve o relacionamento N:N entre tutores e pacientes: um tutor pode ter vários animais, e um animal pode ter vários tutores.

- **id_tutor** (INT, PK, FK → TUTOR.id_tutor): tutor do vínculo.
- **id_paciente** (INT, PK, FK → PACIENTE.id_paciente): paciente do vínculo.
- **grau_responsabilidade** (VARCHAR(20), NOT NULL, valores: "Principal" ou "Secundário"): papel do tutor em relação ao animal.
- **Chave primária composta** (id_tutor + id_paciente): impede que o mesmo vínculo seja cadastrado duas vezes.

## 3. PACIENTE
Animal atendido pela clínica. É a base do histórico clínico.

- **id_paciente** (INT, PK, auto-incremento): identificador único do paciente.
- **nome** (VARCHAR(80), NOT NULL): nome do animal.
- **especie** (VARCHAR(40), NOT NULL): espécie (ex.: Canina, Felina).
- **raca** (VARCHAR(60)): raça; opcional para animais sem raça definida.
- **sexo** (CHAR(1), NOT NULL, valores: "M" ou "F"): sexo do animal.
- **data_nascimento** (DATE): data de nascimento, real ou estimada.
- **peso** (DECIMAL(5,2), maior que 0): peso em kg no último registro.
- **numero_microchip** (VARCHAR(20), UNIQUE): número do microchip; opcional, mas não pode se repetir.
- **observacoes** (TEXT): observações gerais (ex.: alergias, temperamento).

## 4. PROFISSIONAL
Colaborador que usa o sistema: veterinário, recepcionista ou gestor.

- **id_profissional** (INT, PK, auto-incremento): identificador único do profissional.
- **nome** (VARCHAR(150), NOT NULL): nome completo.
- **crmv** (VARCHAR(20), UNIQUE): registro no Conselho Regional de Medicina Veterinária; obrigatório só para veterinários, nulo para os outros perfis.
- **especialidade** (VARCHAR(80)): especialidade do veterinário (ex.: Dermatologia); nulo para os outros perfis.
- **perfil_acesso** (VARCHAR(20), NOT NULL, valores: "Veterinário", "Recepcionista" ou "Gestor"): define o que o usuário pode fazer no sistema.

## 5. AGENDAMENTO
Reserva de horário de um paciente com um profissional.

- **id_agendamento** (INT, PK, auto-incremento): identificador único do agendamento.
- **id_paciente** (INT, FK → PACIENTE.id_paciente, NOT NULL): paciente que será atendido.
- **id_profissional** (INT, FK → PROFISSIONAL.id_profissional, NOT NULL): profissional responsável pelo atendimento.
- **data_hora_inicio** (DATETIME, NOT NULL): data e hora marcadas.
- **tipo_atendimento** (VARCHAR(20), NOT NULL, valores: "Consulta", "Retorno", "Vacina", "Exame" ou "Internação"): tipo de serviço agendado.
- **status** (VARCHAR(20), NOT NULL, padrão "Agendado"; valores: "Agendado", "Confirmado", "Em atendimento", "Concluído", "Cancelado" ou "Faltou"): situação atual do agendamento.
- **Restrição:** um profissional não pode ter dois agendamentos com a mesma data_hora_inicio.

## 6. CONSULTA_PRONTUARIO
Registro clínico do atendimento feito pelo veterinário. Forma o histórico do paciente.

- **id_consulta** (INT, PK, auto-incremento): identificador único da consulta.
- **id_agendamento** (INT, FK → AGENDAMENTO.id_agendamento, NOT NULL): agendamento que deu origem à consulta. O paciente e o profissional são obtidos por ele.
- **data_hora** (DATETIME, NOT NULL): data e hora em que o atendimento aconteceu.
- **queixa_principal** (TEXT, NOT NULL): motivo da consulta relatado pelo tutor.
- **diagnostico** (TEXT): diagnóstico ou hipótese diagnóstica do veterinário.
- **observacoes_clinicas** (TEXT): anotações livres do exame e da evolução clínica.

## 7. ITEM_ESTOQUE
Medicamentos, vacinas e insumos da clínica, controlados por lote e validade.

- **id_item** (INT, PK, auto-incremento): identificador único do item.
- **nome** (VARCHAR(100), NOT NULL): nome do produto.
- **categoria** (VARCHAR(20), NOT NULL, valores: "Medicamento", "Vacina" ou "Insumo"): tipo do item.
- **lote** (VARCHAR(30), NOT NULL): número do lote do fabricante.
- **data_validade** (DATE, NOT NULL): data de vencimento do lote.
- **quantidade_atual** (INT, NOT NULL, maior ou igual a 0): saldo disponível.
- **estoque_minimo** (INT, NOT NULL, maior ou igual a 0): quantidade que dispara o alerta de reposição.
- **preco_unitario** (DECIMAL(10,2), NOT NULL, maior ou igual a 0): valor de venda por unidade.

## 8. PRESCRICAO_VACINACAO
Medicamento prescrito ou vacina aplicada em uma consulta, ligada ao item usado do estoque.

- **id_prescricao** (INT, PK, auto-incremento): identificador único da prescrição.
- **id_consulta** (INT, FK → CONSULTA_PRONTUARIO.id_consulta, NOT NULL): consulta em que foi feita.
- **id_item_estoque** (INT, FK → ITEM_ESTOQUE.id_item, NOT NULL): medicamento ou vacina usado.
- **dosagem** (VARCHAR(50), NOT NULL): quantidade por dose (ex.: "1 comprimido", "1 mL").
- **frequencia** (VARCHAR(50)): intervalo de uso (ex.: "a cada 12h"); nulo para dose única.
- **data_aplicacao_inicio** (DATE, NOT NULL): data da aplicação ou do início do tratamento.
- **data_proximo_reforco** (DATE): data do próximo reforço de vacina; nulo para medicamentos. Quando preenchida, deve ser posterior à data_aplicacao_inicio.

## 9. ATENDIMENTO_FINANCEIRO
Cobrança gerada a partir de uma consulta.

- **id_cobranca** (INT, PK, auto-incremento): identificador único da cobrança.
- **id_consulta** (INT, FK → CONSULTA_PRONTUARIO.id_consulta, NOT NULL): consulta cobrada.
- **valor_total** (DECIMAL(10,2), NOT NULL, maior ou igual a 0): valor da cobrança, incluindo serviço e itens usados.
- **forma_pagamento** (VARCHAR(20), valores: "PIX", "Cartão" ou "Dinheiro"): meio de pagamento; preenchido no pagamento.
- **status_pagamento** (VARCHAR(20), NOT NULL, padrão "Pendente"; valores: "Pendente", "Pago" ou "Cancelado"): situação da cobrança.
- **data_pagamento** (DATE): data em que o pagamento foi confirmado; nulo enquanto estiver pendente.
