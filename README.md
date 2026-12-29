# Hospital/UPA em SQLite

Projeto de estudo em SQLite que simula o atendimento de um hospital/UPA.

## O que o projeto faz

- Cria as tabelas Pacientes, Medicos e Atendimentos.
- Liga cada atendimento ao paciente e ao médico usando os IDs.
- Lista paciente e médico de cada atendimento com JOIN.
- Conta quantos atendimentos existem por cor/status com GROUP BY e COUNT(*).

A idade do paciente é obrigatória (NOT NULL) para o sistema poder identificar idosos e atendimento preferencial na fila.

## Resultado da contagem por cor

Depois de inserir um segundo atendimento Amarelo, a contagem fica:

- Amarelo: 2
- Azul: 1
- Vermelha: 1

## Como executar

Abra o arquivo hospital_upa.sql em uma ferramenta SQLite, como o sqliteonline, e execute os comandos na ordem.

Projeto feito com dados de exemplo, como parte dos meus estudos de banco de dados.
