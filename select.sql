-- SELECTS
SELECT nome, telefone FROM Paciente WHERE convenio IS NOT NULL;

SELECT nome, especialidade
FROM Dentista
ORDER BY especialidade ASC;

SELECT * FROM Consulta
ORDER BY dataHora DESC
LIMIT 2;

SELECT Paciente.nome, Consulta.procedimento, Consulta.dataHora
FROM Consulta
JOIN Paciente ON Consulta.idPaciente = Paciente.idPaciente;

SELECT Paciente.nome, Dentista.nome AS dentista, Consulta.procedimento
FROM Consulta
JOIN Paciente ON Consulta.idPaciente = Paciente.idPaciente
JOIN Dentista ON Consulta.idDentista = Dentista.idDentista;
