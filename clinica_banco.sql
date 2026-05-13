CREATE TABLE medicos (
  id_medico INT PRIMARY KEY AUTO_INCREMENT,
  crm VARCHAR(100),
  nome VARCHAR(50),
  especialidade VARCHAR(100),
  numero VARCHAR(70),
  email VARCHAR(100) UNIQUE
);

CREATE TABLE pacientes (
  id_paciente INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  cpf VARCHAR(50) UNIQUE,
  data_nascimento DATE,
  email VARCHAR(50) UNIQUE,
  telefone VARCHAR(70),
  endereco VARCHAR(100)
  );

CREATE TABLE consultas (
  id_consulta INT PRIMARY KEY AUTO_INCREMENT,
  id_paciente INT,
  id_medico INT,
  data_nascimento DATETIME,
  FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
  FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);



  