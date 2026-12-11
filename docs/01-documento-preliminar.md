# 01 — Documento preliminar

## Elevator pitch

O VetPulse é um sistema integrado de gestão clínica e operacional para a Clínica Veterinária Vida & Patas, voltado a médicos veterinários, recepcionistas e gestores. Ele resolve a desorganização de prontuários, as falhas de agendamento e as perdas de medicamentos e vacinas por vencimento ou falta em estoque. Seu propósito é centralizar o histórico clínico, agilizar o atendimento e transformar registros operacionais em informações para decisões mais rápidas e seguras.

## Objetivos

1. **Centralizar** os cadastros de tutores, pacientes e prontuários, garantindo acesso rápido ao histórico de saúde dos animais.
2. **Otimizar** o agendamento e o fluxo de atendimento, reduzindo conflitos de horário e falhas operacionais.
3. **Controlar** o estoque e a validade de medicamentos e vacinas, gerando indicadores para evitar perdas e apoiar a gestão.

## Escopo

**Incluso**
- Cadastro de tutores, pacientes e profissionais
- Agendamento de consultas, retornos, vacinas e exames, com status
- Prontuário clínico, prescrições e vacinação
- Controle de estoque por lote, validade e estoque mínimo
- Cobranças por atendimento e relatórios básicos

**Excluso**
- Aplicativo para tutores e pagamento online
- Integração automática com equipamentos de laboratório
- Gestão fiscal e contábil completa (notas fiscais, folha de pagamento)
- E-commerce e delivery do petshop
- Modelos preditivos de Machine Learning

## Atores

| Ator | Papel no sistema |
| --- | --- |
| Recepcionista | Cadastra tutores e pacientes, gerencia a agenda, faz o check-in e lança cobranças |
| Médico veterinário | Consulta o histórico, registra diagnósticos, prescreve medicamentos e registra vacinas |
| Gestor | Cadastra profissionais, controla entradas de estoque e acompanha relatórios |
| Tutor | Não acessa o sistema nesta fase; é cadastrado pela recepção |

## Processos principais

1. **Agendamento e recepção:** a recepcionista coleta os dados do tutor e do paciente; o sistema verifica se o cadastro existe e se o veterinário tem horário livre, e gera o agendamento com status "Agendado", que muda para "Confirmado" na chegada.
2. **Atendimento clínico e prescrição:** o veterinário consulta o histórico e registra peso, queixa, diagnóstico e prescrições; o sistema confere a disponibilidade e a validade dos itens no estoque.
3. **Estoque e faturamento:** os itens aplicados dão baixa no estoque (com alerta de estoque mínimo), e o sistema gera a cobrança vinculada ao atendimento.

## Dado × informação (exemplos)

| Dado bruto | Informação gerada |
| --- | --- |
| `peso_kg = 4.2` na consulta de hoje | Comparado aos 5,0 kg do mês anterior: perda de 16% do peso, sinal de alerta clínico |
| `quantidade_atual = 5` e `estoque_minimo = 15` | Risco de faltar vacina: é preciso fazer pedido de compra |
| `status = "Faltou"` em 14 agendamentos | Taxa de faltas de 28% nas segundas de manhã: vale enviar lembrete 24h antes |

## Dados estruturados × não estruturados

- **Estruturados:** CPF, peso, datas de agendamento, quantidade e preço do estoque, valor e status da cobrança.
- **Não estruturados:** texto livre da anamnese, laudos em PDF, imagens de exames, fotos de lesões e áudios de orientação.
