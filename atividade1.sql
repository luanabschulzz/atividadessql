CREATE TABLE Alunos (
IdAluno int identity(1,1) not null,
Nome varchar(255) null,
DataNascimento date
);

CREATE TABLE Notas (
IdNota int identity(1,1) not null,
IdAluno int,
Disciplina varchar (255)null,
Nota int
);

INSERT INTO Alunos (Nome) VALUES
('João Silva'),
('Maria Souza'),
('Carlos Pereira'),
('Ana Oliveira'),
('Lucas Fernandes');


INSERT INTO Notas (IdAluno, Disciplina, Nota) VALUES
(1, 'Matemática', 8),
(1, 'Português', 7),
(2, 'Matemática', 9),
(3, 'Ciências', 6),
(4, 'História', 10),
(5, 'Matemática', 5);

SELECT  a.IdAluno, a.Nome, n.Disciplina,  n.Nota
FROM Alunos a
LEFT JOIN Notas n ON a.IdAluno = n.IdAluno
ORDER BY a.Nome, n.Disciplina;

SELECT Disciplina, AVG(Nota) AS Media FROM Notas GROUP BY Disciplina

SELECT a.Nome, AVG(n.Nota) AS Media FROM Alunos a JOIN Notas n ON a.IdAluno = n.IdAluno GROUP BY a.Nome 
HAVING AVG(n.Nota) > 7;

SELECT a.Nome FROM Alunos a LEFT JOIN Notas n ON a.IdAluno = n.IdAluno WHERE n.Nota IS NULL;