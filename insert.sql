-- INSERTS
INSERT INTO Paciente VALUES
(1, 'Ana Oliveira', '12345678900', '11988887777', 'Amil'),
(2, 'Carlos Mendes', '98765432100', '11999995555', 'SulAmérica'),
(3, 'Maria Santos', '45678912300', '11888884444', NULL);

INSERT INTO Dentista VALUES
(1, 'Dr. João Lima', 'SP12345', 'Ortodontia'),
(2, 'Dra. Carla Ribeiro', 'SP54321', 'Endodontia');

INSERT INTO Material VALUES
(1, 'Resina Composta', 50),
(2, 'Anestésico Lidocaína', 30),
(3, 'Broca FG 1014', 100);

INSERT INTO Consulta VALUES
(1, 1, 1, '2025-01-10 14:30:00', 'Limpeza'),
(2, 2, 2, '2025-01-11 09:00:00', 'Canal'),
(3, 3, 1, '2025-01-15 16:00:00', 'Avaliação');

INSERT INTO Prontuario VALUES
(1, 1, 'Dentes limpos, sem lesões'),
(2, 2, 'Necessário retratamento no canal'),
(3, 3, 'Avaliação inicial sem alterações significativas');

INSERT INTO UsoMaterial VALUES
(1, 1, 1),
(2, 2, 1),
(2, 3, 2);

INSERT INTO Pagamento VALUES
(1, 1, 150.00, 'PIX'),
(2, 2, 850.00, 'Cartao'),
(3, 3, 120.00, 'Dinheiro');
