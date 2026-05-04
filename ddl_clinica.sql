CREATE TABLE Medicos (
    ID_Medico            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre_Completo      VARCHAR(150) NOT NULL,
    Especialidad         VARCHAR(100) NOT NULL,
    Numero_Licencia      VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Pacientes (
    ID_Paciente          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre               VARCHAR(150) NOT NULL,
    Fecha_Nacimiento     DATE NOT NULL,
    Telefono             VARCHAR(30) NOT NULL,
    Numero_Documento     VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Citas (
    ID_Cita              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ID_Paciente          INTEGER NOT NULL,
    ID_Medico            INTEGER NOT NULL,
    Fecha_Hora           TIMESTAMP NOT NULL,
    Motivo_Consulta      TEXT NOT NULL,
    Estado               VARCHAR(20) NOT NULL DEFAULT 'Pendiente',

    CONSTRAINT fk_citas_pacientes
        FOREIGN KEY (id_paciente)
        REFERENCES pacientes(id_paciente),

    CONSTRAINT fk_citas_medicos
        FOREIGN KEY (id_medico)
        REFERENCES medicos(id_medico),

    CONSTRAINT chk_estado_cita
        CHECK (estado IN ('Pendiente', 'Completada', 'Cancelada'))
);
