-- 04_update.sql | VetPulse
-- ATUALIZAÇÕES DO BANCO VETPULSE (DML - UPDATE)
-- Todo UPDATE usa WHERE pela chave primária, para alterar só o registro certo.

-- 1. Confirmar o pagamento da cobrança pendente (id 3)
UPDATE atendimento_financeiro
SET status_pagamento = 'Pago',
    forma_pagamento = 'PIX',
    data_pagamento = '2026-11-30'
WHERE id_cobranca = 3;

-- 2. Dar baixa no estoque das duas vacinas aplicadas na Luna (1 dose cada)
UPDATE item_estoque
SET quantidade_atual = quantidade_atual - 1
WHERE id_item IN (1, 2);

-- 3. Tutor confirmou o retorno da Mia: status do agendamento 5 muda
UPDATE agendamento
SET status = 'Confirmado'
WHERE id_agendamento = 5;

-- 4. Atualizar o peso do Thor depois de nova pesagem
UPDATE paciente
SET peso = 31.80
WHERE id_paciente = 1;
