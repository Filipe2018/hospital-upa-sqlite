-- Criar a tabela de pacientes
CREATE TABLE Pacientes (
  id INTEGER PRIMARY KEY,
  nome TEXT NOT NULL,
  idade INTEGER NOT NULL
);

-- Inserir pacientes de exemplo
INSERT INTO Pacientes (nome, idade) VALUES ('Fabio', 27);
INSERT INTO Pacientes (nome, idade) VALUES ('Iago', 24);
INSERT INTO Pacientes (nome, idade) VALUES ('Rayssa', 29);
INSERT INTO Pacientes (nome, idade) VALUES ('Igor', 28);

-- Conferir os pacientes cadastrados
SELECT * FROM Pacientes;

-- Criar a tabela de médicos
CREATE TABLE Medicos (
  id INTEGER PRIMARY KEY,
  nome TEXT NOT NULL,
  especialidade TEXT NOT NULL,
  sala INTEGER NOT NULL
);

-- Inserir médicos de exemplo
INSERT INTO Medicos (nome, especialidade, sala) VALUES ('Fabio', 'Clinico geral', 1);
INSERT INTO Medicos (nome, especialidade, sala) VALUES ('Iago', 'Obstetra', 2);
INSERT INTO Medicos (nome, especialidade, sala) VALUES ('Igor', 'Pneumologista', 3);
INSERT INTO Medicos (nome, especialidade, sala) VALUES ('Rayssa', 'Pediatra', 4);

-- Conferir os médicos cadastrados
SELECT * FROM Medicos;

-- Criar a tabela de atendimentos ligando paciente e médico
CREATE TABLE Atendimentos (
  id INTEGER PRIMARY KEY,
  Paciente_id INTEGER NOT NULL,
  Medico_id INTEGER NOT NULL,
  Horário TEXT NOT NULL,
  Status TEXT NOT NULL
);

-- Inserir atendimentos de exemplo
INSERT INTO Atendimentos (Paciente_id, Medico_id, Horário, Status) VALUES (1, 2, '15:24', 'Amarelo');
INSERT INTO Atendimentos (Paciente_id, Medico_id, Horário, Status) VALUES (3, 4, '10:00', 'Vermelha');
INSERT INTO Atendimentos (Paciente_id, Medico_id, Horário, Status) VALUES (1, 3, '11:00', 'Azul');

-- Conferir os atendimentos cadastrados
SELECT * FROM Atendimentos;

-- Listar paciente e médico de cada atendimento usando JOIN
SELECT Pacientes.nome, Medicos.nome
FROM Atendimentos
JOIN Pacientes ON Atendimentos.Paciente_id = Pacientes.id
JOIN Medicos ON Atendimentos.Medico_id = Medicos.id;

-- Contar quantos atendimentos existem por cor/status
SELECT Status, COUNT(*) FROM Atendimentos GROUP BY Status;

-- Inserir mais um atendimento Amarelo
INSERT INTO Atendimentos (Paciente_id, Medico_id, Horário, Status)
VALUES (2, 1, '16:45', 'Amarelo');

-- Contar novamente: Amarelo passa a 2, Azul 1 e Vermelha 1
SELECT Status, COUNT(*) FROM Atendimentos GROUP BY Status;
