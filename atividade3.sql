CREATE TABLE Filmes (
	IdFilme INT PRIMARY KEY,
	Titulo VARCHAR(100),
	Genero VARCHAR(50),
	Ano INT
);

CREATE TABLE Sessoes (
	IdSessao INT PRIMARY KEY,
	IdFilme INT,
	Data DATE,
	Hora Time,
	FOREIGN KEY (IdFilme) REFERENCES Filmes(IdFilme)

);

INSERT INTO Filmes (IdFilme, Titulo, Genero, Ano) VALUES
(1, 'Velozes e Furiosos 3', 'Ação', 2002),
(2, 'Como Eu era antes de Você', 'Romance', 2018),
(3, 'Homem Aranha: Sem Volta para Casa', 'Ação', 2021);

INSERT INTO Sessoes (IdSessao, IdFilme, Data, Hora) VALUES
(1, 1, '2025-08-15', '19:30'),
(2, 2, '2025-08-16', '20:00'),
(3, 3, '2025-08-17', '21:15');

SELECT * FROM Filmes WHERE Genero = 'Romance';
SELECT s.* FROM Sessoes s JOIN Filmes f ON s.IdFilme = f.IdFilme WHERE f.Ano> 2002;

SELECT f.Titulo, COUNT(s.IdSessao) AS QuantidadeSessoes FROM Filmes f LEFT JOIN Sessoes s ON f.IdFilme = s.IdFilme
GROUP BY f.Titulo;

SELECT f.Titulo, s.Data FROM Filmes f JOIN Sessoes s ON f.IdFilme = s.IdFilme
ORDER BY s.Data;



