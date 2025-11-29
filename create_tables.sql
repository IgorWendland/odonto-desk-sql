-- CRIAÇÃO DAS TABELAS
CREATE TABLE Paciente (
  idPaciente INT PRIMARY KEY,
  nome VARCHAR(100),
  CPF VARCHAR(11),
  telefone VARCHAR(20),
  convenio VARCHAR(50)
);

CREATE TABLE Dentista (
  idDentista INT PRIMARY KEY,
  nome VARCHAR(100),
  CRO VARCHAR(20),
  especialidade VARCHAR(100)
);

CREATE TABLE Material (
  idMaterial INT PRIMARY KEY,
  nome VARCHAR(100),
  qtdAtual INT
);

CREATE TABLE Consulta (
  idConsulta INT PRIMARY KEY,
  idPaciente INT,
  idDentista INT,
  dataHora DATETIME,
  procedimento VARCHAR(100),
  FOREIGN KEY (idPaciente) REFERENCES Paciente(idPaciente),
  FOREIGN KEY (idDentista) REFERENCES Dentista(idDentista)
);

CREATE TABLE Prontuario (
  idProntuario INT PRIMARY KEY,
  idConsulta INT,
  anotacoes TEXT,
  FOREIGN KEY (idConsulta) REFERENCES Consulta(idConsulta)
);

CREATE TABLE UsoMaterial (
  idConsulta INT,
  idMaterial INT,
  quantidade INT,
  PRIMARY KEY (idConsulta, idMaterial),
  FOREIGN KEY (idConsulta) REFERENCES Consulta(idConsulta),
  FOREIGN KEY (idMaterial) REFERENCES Material(idMaterial)
);

CREATE TABLE Pagamento (
  idPagamento INT PRIMARY KEY,
  idConsulta INT,
  valor DECIMAL(10,2),
  forma VARCHAR(20),
  FOREIGN KEY (idConsulta) REFERENCES Consulta(idConsulta)
);
