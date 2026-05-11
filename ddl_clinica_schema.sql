CREATE TABLE Medicos (
    id_medico            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre_completo      VARCHAR(150) NOT NULL,
    especialidad         VARCHAR(100) NOT NULL,
    numero_licencia      VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE Pacientes (
    id_paciente          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre               VARCHAR(150) NOT NULL,
    fecha_nacimiento     DATE NOT NULL,
    telefono             VARCHAR(30) NOT NULL,
    numero_documento     VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE Citas (
    id_cita              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_paciente          INTEGER NOT NULL,
    id_medico            INTEGER NOT NULL,
    fecha_hora           TIMESTAMP NOT NULL,
    motivo_consulta      TEXT NOT NULL,
    estado               VARCHAR(20) NOT NULL DEFAULT 'Pendiente',

    CONSTRAINT fk_citas_pacientes FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente),
    CONSTRAINT fk_citas_medicos FOREIGN KEY (id_medico) REFERENCES Medicos(id_medico),
    CONSTRAINT chk_estado_cita CHECK (estado IN ('Pendiente', 'Completada', 'Cancelada'))
);