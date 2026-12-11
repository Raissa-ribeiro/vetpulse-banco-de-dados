-- 01_criacao.sql | VetPulse | Criação das tabelas (DDL)
-- No MySQL Workbench, rode antes:
--   CREATE DATABASE vetpulse CHARACTER SET utf8mb4;
--   USE vetpulse;
-- No DB Fiddle, o banco já é criado automaticamente.

-- Nível 1: tabelas independentes (sem FK)
CREATE TABLE tutor (
  id_tutor INT AUTO_INCREMENT PRIMARY KEY,
  nome_completo VARCHAR(150) NOT NULL,
  cpf CHAR(11) NOT NULL UNIQUE,
  telefone VARCHAR(15) NOT NULL,
  email VARCHAR(150),
  logradouro VARCHAR(150) NOT NULL,
  numero VARCHAR(10),
  bairro VARCHAR(80) NOT NULL,
  cidade VARCHAR(80) NOT NULL
);

CREATE TABLE paciente (
  id_paciente INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(80) NOT NULL,
  especie VARCHAR(40) NOT NULL,
  raca VARCHAR(60),
  sexo CHAR(1) NOT NULL CHECK (sexo IN ('M','F')),
  data_nascimento DATE,
  peso DECIMAL(5,2) CHECK (peso > 0),
  numero_microchip VARCHAR(20) UNIQUE,
  observacoes TEXT
);

CREATE TABLE profissional (
  id_profissional INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  crmv VARCHAR(20) UNIQUE,
  especialidade VARCHAR(80),
  perfil_acesso VARCHAR(20) NOT NULL
    CHECK (perfil_acesso IN ('Veterinário','Recepcionista','Gestor'))
);

CREATE TABLE item_estoque (
  id_item INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  categoria VARCHAR(20) NOT NULL
    CHECK (categoria IN ('Medicamento','Vacina','Insumo')),
  lote VARCHAR(30) NOT NULL,
  data_validade DATE NOT NULL,
  quantidade_atual INT NOT NULL CHECK (quantidade_atual >= 0),
  estoque_minimo INT NOT NULL CHECK (estoque_minimo >= 0),
  preco_unitario DECIMAL(10,2) NOT NULL CHECK (preco_unitario >= 0)
);

-- Nível 2: dependem só das tabelas do nível 1
CREATE TABLE tutor_paciente (
  id_tutor INT NOT NULL,
  id_paciente INT NOT NULL,
  grau_responsabilidade VARCHAR(20) NOT NULL
    CHECK (grau_responsabilidade IN ('Principal','Secundário')),
  PRIMARY KEY (id_tutor, id_paciente),
  FOREIGN KEY (id_tutor) REFERENCES tutor (id_tutor),
  FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente)
);

CREATE TABLE agendamento (
  id_agendamento INT AUTO_INCREMENT PRIMARY KEY,
  id_paciente INT NOT NULL,
  id_profissional INT NOT NULL,
  data_hora_inicio DATETIME NOT NULL,
  tipo_atendimento VARCHAR(20) NOT NULL
    CHECK (tipo_atendimento IN ('Consulta','Retorno','Vacina','Exame','Internação')),
  status VARCHAR(20) NOT NULL DEFAULT 'Agendado'
    CHECK (status IN ('Agendado','Confirmado','Em atendimento','Concluído','Cancelado','Faltou')),
  UNIQUE (id_profissional, data_hora_inicio),
  FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  FOREIGN KEY (id_profissional) REFERENCES profissional (id_profissional)
);

-- Nível 3: depende do agendamento
CREATE TABLE consulta_prontuario (
  id_consulta INT AUTO_INCREMENT PRIMARY KEY,
  id_agendamento INT NOT NULL,
  data_hora DATETIME NOT NULL,
  queixa_principal TEXT NOT NULL,
  diagnostico TEXT,
  observacoes_clinicas TEXT,
  FOREIGN KEY (id_agendamento) REFERENCES agendamento (id_agendamento)
);

-- Nível 4: dependem da consulta
CREATE TABLE prescricao_vacinacao (
  id_prescricao INT AUTO_INCREMENT PRIMARY KEY,
  id_consulta INT NOT NULL,
  id_item_estoque INT NOT NULL,
  dosagem VARCHAR(50) NOT NULL,
  frequencia VARCHAR(50),
  data_aplicacao_inicio DATE NOT NULL,
  data_proximo_reforco DATE,
  CHECK (data_proximo_reforco IS NULL OR data_proximo_reforco > data_aplicacao_inicio),
  FOREIGN KEY (id_consulta) REFERENCES consulta_prontuario (id_consulta),
  FOREIGN KEY (id_item_estoque) REFERENCES item_estoque (id_item)
);

CREATE TABLE atendimento_financeiro (
  id_cobranca INT AUTO_INCREMENT PRIMARY KEY,
  id_consulta INT NOT NULL,
  valor_total DECIMAL(10,2) NOT NULL CHECK (valor_total >= 0),
  forma_pagamento VARCHAR(20) CHECK (forma_pagamento IN ('PIX','Cartão','Dinheiro')),
  status_pagamento VARCHAR(20) NOT NULL DEFAULT 'Pendente'
    CHECK (status_pagamento IN ('Pendente','Pago','Cancelado')),
  data_pagamento DATE,
  FOREIGN KEY (id_consulta) REFERENCES consulta_prontuario (id_consulta)
);
