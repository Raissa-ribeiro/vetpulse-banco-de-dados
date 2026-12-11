-- 02_insert.sql | VetPulse
-- POVOAMENTO DO BANCO VETPULSE (DML - INSERT)
-- Ordem: tabelas independentes primeiro, depois as que têm FK.
-- Os IDs são gerados pelo AUTO_INCREMENT na ordem de inserção (1, 2, 3...).

-- 1. TUTOR (sem FK): responsáveis pelos animais
INSERT INTO tutor (nome_completo, cpf, telefone, email, logradouro, numero, bairro, cidade) VALUES
('Ana Souza', '12345678901', '61991110001', 'ana@email.com', 'QNM 12', '5', 'Ceilândia', 'Brasília'),
('Bruno Lima', '23456789012', '61991110002', NULL, 'SQN 210', 'S/N', 'Asa Norte', 'Brasília'),
('Carla Mendes', '34567890123', '61991110003', 'carla@email.com', 'Rua 8', '120', 'Águas Claras', 'Brasília');

-- 2. PACIENTE (sem FK): animais atendidos
INSERT INTO paciente (nome, especie, raca, sexo, data_nascimento, peso, numero_microchip, observacoes) VALUES
('Thor', 'Canina', 'Labrador', 'M', '2020-03-15', 32.50, '985112000000001', 'Alergia a frango'),
('Mia', 'Felina', NULL, 'F', '2022-07-01', 4.20, NULL, 'Arisca no manuseio'),
('Luna', 'Canina', 'Poodle', 'F', '2019-11-20', 6.80, '985112000000002', NULL);

-- 3. PROFISSIONAL (sem FK): CRMV só para veterinários
INSERT INTO profissional (nome, crmv, especialidade, perfil_acesso) VALUES
('Dra. Paula Rocha', 'CRMV-DF 1234', 'Clínica Geral', 'Veterinário'),
('Dr. Marcos Dias', 'CRMV-DF 5678', 'Dermatologia', 'Veterinário'),
('Júlia Alves', NULL, NULL, 'Recepcionista');

-- 4. ITEM_ESTOQUE (sem FK): medicamentos, vacinas e insumos
INSERT INTO item_estoque (nome, categoria, lote, data_validade, quantidade_atual, estoque_minimo, preco_unitario) VALUES
('Vacina V10', 'Vacina', 'V10-2026A', '2027-06-30', 20, 5, 90.00),
('Vacina Antirrábica', 'Vacina', 'AR-2026B', '2027-03-31', 15, 5, 60.00),
('Amoxicilina 250mg', 'Medicamento', 'AMX-889', '2027-01-15', 40, 10, 2.50);

-- 5. TUTOR_PACIENTE (FK: tutor e paciente): Mia tem dois tutores (N:N)
INSERT INTO tutor_paciente (id_tutor, id_paciente, grau_responsabilidade) VALUES
(1, 1, 'Principal'),
(2, 2, 'Principal'),
(3, 2, 'Secundário'),
(3, 3, 'Principal');

-- 6. AGENDAMENTO (FK: paciente e profissional)
-- status omitido no último registro: o DEFAULT grava 'Agendado'
INSERT INTO agendamento (id_paciente, id_profissional, data_hora_inicio, tipo_atendimento, status) VALUES
(1, 1, '2026-11-20 09:00:00', 'Consulta', 'Concluído'),
(2, 2, '2026-11-23 14:00:00', 'Consulta', 'Concluído'),
(3, 1, '2026-11-25 10:00:00', 'Vacina', 'Concluído'),
(1, 1, '2026-11-26 15:00:00', 'Retorno', 'Faltou');
INSERT INTO agendamento (id_paciente, id_profissional, data_hora_inicio, tipo_atendimento) VALUES
(2, 2, '2026-12-07 14:00:00', 'Retorno');

-- 7. CONSULTA_PRONTUARIO (FK: agendamento): só agendamentos concluídos
INSERT INTO consulta_prontuario (id_agendamento, data_hora, queixa_principal, diagnostico, observacoes_clinicas) VALUES
(1, '2026-11-20 09:10:00', 'Coceira e queda de pelo', 'Dermatite alérgica', 'Trocar a ração'),
(2, '2026-11-23 14:05:00', 'Ferida na pata', 'Infecção leve', 'Retorno em 2 semanas'),
(3, '2026-11-25 10:00:00', 'Vacinação anual', NULL, 'Sem reações');

-- 8. PRESCRICAO_VACINACAO (FK: consulta e item de estoque)
-- reforço só para vacinas; medicamento fica com NULL
INSERT INTO prescricao_vacinacao (id_consulta, id_item_estoque, dosagem, frequencia, data_aplicacao_inicio, data_proximo_reforco) VALUES
(2, 3, '1 comprimido', 'a cada 12h', '2026-11-23', NULL),
(3, 1, '1 mL', NULL, '2026-11-25', '2027-11-25'),
(3, 2, '1 mL', NULL, '2026-11-25', '2027-11-25');

-- 9. ATENDIMENTO_FINANCEIRO (FK: consulta): cobranças das consultas
INSERT INTO atendimento_financeiro (id_consulta, valor_total, forma_pagamento, status_pagamento, data_pagamento) VALUES
(1, 150.00, 'PIX', 'Pago', '2026-11-20'),
(2, 185.00, 'Cartão', 'Pago', '2026-11-23'),
(3, 150.00, NULL, 'Pendente', NULL);
