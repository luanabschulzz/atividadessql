SELECT * FROM Produtos
SELECT * FROM Clientes

SELECT Tamanhos,
COUNT(*) Quantidades
FROM Produtos
WHERE Tamanhos <> ''
GROUP BY Tamanhos
ORDER BY Quantidades ASC

  