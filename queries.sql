SELECT m.nombre_completo, c.fecha_hora, c.motivo_consulta
FROM Medicos m
LEFT JOIN Citas c ON m.id_medico = c.id_medico;


SELECT p.nombre, c.fecha_hora, c.motivo_consulta
FROM Pacientes p
RIGHT JOIN Citas c ON p.id_paciente = c.id_paciente;


SELECT m.nombre_completo, COUNT(c.id_cita) AS total_citas
FROM Medicos m
LEFT JOIN Citas c ON m.id_medico = c.id_medico
GROUP BY m.nombre_completo;


SELECT * FROM Pacientes
ORDER BY id_paciente
LIMIT 1 OFFSET 1;