CREATE TABLE IF NOT EXISTS doenca (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS doenca_pessoa (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pessoa_id INT NOT NULL,
  doenca_id INT NOT NULL,
  FOREIGN KEY (pessoa_id) REFERENCES pessoa(id),
  FOREIGN KEY (doenca_id) REFERENCES doenca(id)
);

INSERT INTO doenca (nome) VALUES
('Hipertensão'),
('Diabetes'),
('Anemia'),
('Hepatite B'),
('Hepatite C'),
('HIV'),
('COVID-19'),
('Asma'),
('Tuberculose'),
('Colesterol Alto'),
('Doença Renal Crônica'),
('Arritmia'),
('Obesidade'),
('Artrite'),
('Câncer');

INSERT INTO doenca_pessoa (pessoa_id, doenca_id) VALUES
(1, 1),
(1, 10),
(2, 2),
(2, 13),
(3, 3),
(4, 1),
(4, 12),
(5, 4),
(6, 5),
(7, 6),
(8, 7),
(9, 8),
(10, 9),
(11, 2),
(11, 1),
(12, 14),
(13, 15),
(14, 1),
(15, 7),
(16, 8),
(17, 3),
(18, 11),
(19, 2),
(20, 13),
(21, 1),
(22, 10),
(23, 2),
(24, 8),
(25, 7),
(26, 1),
(27, 14),
(28, 6),
(29, 5),
(30, 15),
(31, 4),
(32, 2),
(33, 1),
(34, 13),
(35, 8),
(36, 7),
(37, 11),
(38, 1),
(39, 2),
(40, 9),
(41, 15),
(42, 14),
(43, 3),
(44, 12),
(45, 5),
(46, 6),
(47, 7),
(49, 1),
(50, 2);

SELECT p.nome AS pessoa, d.nome AS doenca
FROM pessoa p
JOIN doenca_pessoa dp ON p.id = dp.pessoa_id
JOIN doenca d ON dp.doenca_id = d.id
ORDER BY p.nome;