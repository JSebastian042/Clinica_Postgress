INSERT INTO Medicos (nombre_completo, especialidad, numero_licencia) VALUES
('Dr. Javier', 'Diagnóstico', 'LIC-001'),
('Dra. Alania', 'Deportóloga', 'LIC-002'),
('Dr. Guillermo', 'Cirugía Pediátrica', 'LIC-003');


INSERT INTO Pacientes (nombre, fecha_nacimiento, telefono, numero_documento) VALUES
('Juan Sebastian', '1990-05-15', '3001234567', 'DOC-101'),
('Marta Gonzalez', '1985-11-20', '3109876543', 'DOC-102');


INSERT INTO Citas (id_paciente, id_medico, fecha_hora, motivo_consulta, estado) VALUES
(1, 1, '2026-05-20 08:30:00', 'Dolor de pierna', 'Pendiente'),
(1, 2, '2026-05-21 10:00:00', 'Chequeo post-operatorio', 'Completada');