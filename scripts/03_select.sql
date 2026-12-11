-- 03_select.sql | VetPulse
-- CONSULTAS DO BANCO VETPULSE (DML - SELECT)

-- 1. Histórico clínico do paciente Thor (mais recente primeiro)
-- JOIN: consulta -> agendamento -> paciente e profissional
SELECT p.nome AS paciente, c.data_hora, c.queixa_principal, c.diagnostico,
       pr.nome AS veterinario
FROM consulta_prontuario c
JOIN agendamento a ON a.id_agendamento = c.id_agendamento
JOIN paciente p ON p.id_paciente = a.id_paciente
JOIN profissional pr ON pr.id_profissional = a.id_profissional
WHERE p.nome = 'Thor'
ORDER BY c.data_hora DESC;

-- 2. Tutores e seus animais (relação N:N pela tabela associativa)
SELECT t.nome_completo AS tutor, p.nome AS paciente, p.especie,
       tp.grau_responsabilidade
FROM tutor_paciente tp
JOIN tutor t ON t.id_tutor = tp.id_tutor
JOIN paciente p ON p.id_paciente = tp.id_paciente
ORDER BY t.nome_completo, p.nome;

-- 3. Próximos reforços de vacina (os 5 mais próximos)
SELECT p.nome AS paciente, i.nome AS vacina, i.lote,
       pv.data_aplicacao_inicio, pv.data_proximo_reforco
FROM prescricao_vacinacao pv
JOIN item_estoque i ON i.id_item = pv.id_item_estoque
JOIN consulta_prontuario c ON c.id_consulta = pv.id_consulta
JOIN agendamento a ON a.id_agendamento = c.id_agendamento
JOIN paciente p ON p.id_paciente = a.id_paciente
WHERE i.categoria = 'Vacina'
ORDER BY pv.data_proximo_reforco
LIMIT 5;

-- 4. As 2 maiores cobranças já pagas, com paciente e forma de pagamento
SELECT f.id_cobranca, p.nome AS paciente, f.valor_total,
       f.forma_pagamento, f.data_pagamento
FROM atendimento_financeiro f
JOIN consulta_prontuario c ON c.id_consulta = f.id_consulta
JOIN agendamento a ON a.id_agendamento = c.id_agendamento
JOIN paciente p ON p.id_paciente = a.id_paciente
WHERE f.status_pagamento = 'Pago'
ORDER BY f.valor_total DESC
LIMIT 2;
