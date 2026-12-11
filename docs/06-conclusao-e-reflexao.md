# 06 — Conclusão e reflexão

## Conclusão
O modelo do VetPulse foi construído em etapas: definição do minimundo, levantamento das entidades, desenho do DER, documentação, normalização e registro das suposições de projeto. Na normalização, os atributos compostos foram separados, o relacionamento N:N entre tutor e paciente foi resolvido com a tabela TUTOR_PACIENTE e a dependência transitiva entre consulta e agendamento foi eliminada. O resultado são nove tabelas na Terceira Forma Normal, sem redundâncias.

Os principais pontos fortes do modelo são a integridade garantida por chaves primárias e estrangeiras, a rastreabilidade completa do atendimento (do agendamento até a cobrança), o controle de estoque por lote e validade e as restrições que asseguram a qualidade dos dados. Como tipos, chaves e restrições já estão definidos, o modelo pode ser convertido diretamente em tabelas num SGBD relacional, como o MySQL.

## Reflexão
[Cole aqui a sua reflexão.]
