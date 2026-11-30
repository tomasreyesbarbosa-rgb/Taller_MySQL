USE EmpresaDB;

-- Consulta 1: Salario promedio de todos los empleados
SELECT AVG(Salario) AS salario_promedio
FROM Empleado;

-- Consulta 2: Salario mas alto y mas bajo de la empresa
SELECT MAX(Salario) AS salario_mas_alto, MIN(Salario) AS salario_mas_bajo
FROM Empleado;

-- Consulta 3: Numero total de empleados
SELECT COUNT(*) AS total_empleados
FROM Empleado;

-- Consulta 4: Suma de todos los salarios
SELECT SUM(Salario) AS suma_salarios
FROM Empleado;

-- Consulta 5: Edad promedio de los empleados
SELECT AVG(Edad) AS edad_promedio
FROM Empleado;

-- Consulta 6: Cantidad de empleados por departamento
SELECT d.NombreDepto, COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.NombreDepto;

-- Consulta 7: Salario promedio por departamento
SELECT d.NombreDepto, AVG(e.Salario) AS salario_promedio
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.NombreDepto;

-- Consulta 8: Departamentos con mas de 3 empleados
SELECT d.NombreDepto, COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.NombreDepto
HAVING COUNT(e.EmpID) > 3;

-- Consulta 9: Departamentos con salario promedio mayor a 4000000
SELECT d.NombreDepto, AVG(e.Salario) AS salario_promedio
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.NombreDepto
HAVING AVG(e.Salario) > 4000000;

-- Consulta 10: Salario maximo de cada departamento
SELECT d.NombreDepto, MAX(e.Salario) AS salario_maximo
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.NombreDepto;

-- Consulta 11: Nombre de cada empleado con su departamento
SELECT e.Nombre, e.Apellido, d.NombreDepto
FROM Empleado e
JOIN Departamento d ON e.DeptID = d.DeptID;

-- Consulta 12: Empleados del departamento de Tecnologia
SELECT e.Nombre, e.Apellido, d.NombreDepto
FROM Empleado e
JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- Consulta 13: Nombre de cada departamento y su cantidad de empleados
SELECT d.NombreDepto, COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.NombreDepto;

-- Consulta 14: Empleados de departamentos en el edificio principal
SELECT e.Nombre, e.Apellido, d.NombreDepto, d.Ubicacion
FROM Empleado e
JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%';

-- Consulta 15: Departamento, nombre completo y salario, ordenados por departamento y salario de mayor a menor
SELECT d.NombreDepto, CONCAT(e.Nombre, ' ', e.Apellido) AS nombre_completo, e.Salario
FROM Empleado e
JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto, e.Salario DESC;

-- Consulta 16: Empleados con salario mayor al promedio de la empresa
SELECT Nombre, Apellido, Salario
FROM Empleado
WHERE Salario > (SELECT AVG(Salario) FROM Empleado);

-- Consulta 17: Empleado con el salario mas alto de la empresa
SELECT Nombre, Apellido, Salario
FROM Empleado
WHERE Salario = (SELECT MAX(Salario) FROM Empleado);

-- Consulta 18: Empleados con salario mayor al promedio de su departamento
SELECT e.Nombre, e.Apellido, e.Salario, d.NombreDepto
FROM Empleado e
JOIN Departamento d ON e.DeptID = d.DeptID
WHERE e.Salario > (SELECT AVG(e2.Salario) FROM Empleado e2 WHERE e2.DeptID = e.DeptID);

-- Consulta 19: Departamento(s) con mayor numero de empleados
SELECT d.NombreDepto, COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento d
JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.NombreDepto
HAVING COUNT(e.EmpID) = (SELECT MAX(c.total) FROM (SELECT COUNT(*) AS total FROM Empleado GROUP BY DeptID) AS c);
