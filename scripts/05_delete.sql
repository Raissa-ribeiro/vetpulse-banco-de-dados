-- 05_delete.sql | VetPulse
-- EXCLUSÕES DO BANCO VETPULSE (DML - DELETE)
-- Todo DELETE usa WHERE pela chave primária. Antes de excluir, verificamos
-- se outro registro depende deste pela FK (as FKs bloqueiam a exclusão).

-- 1. Agendamento em que o paciente faltou (id 4)
-- Seguro: não gerou consulta, então nenhuma tabela depende dele.
DELETE FROM agendamento
WHERE id_agendamento = 4;

-- 2. Prescrição registrada por engano (id 1)
-- Seguro: PRESCRICAO_VACINACAO é tabela final, nada aponta para ela.
DELETE FROM prescricao_vacinacao
WHERE id_prescricao = 1;

-- 3. Tutor Bruno (id 2) pediu a exclusão do cadastro
-- Ele está ligado à Mia em TUTOR_PACIENTE. Excluir o tutor direto daria
-- erro de FK (1451). Por isso, primeiro removemos o vínculo (tabela filha)
-- e depois o tutor (tabela pai). A Mia continua com a tutora Carla.
DELETE FROM tutor_paciente
WHERE id_tutor = 2 AND id_paciente = 2;

DELETE FROM tutor
WHERE id_tutor = 2;
