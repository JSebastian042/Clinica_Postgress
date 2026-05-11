<<<<<<< HEAD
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
=======
CREATE TABLE medicos (
    id_medico INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    especialidad VARCHAR(100) NOT NULL,
    numero_licencia VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE pacientes (
    id_paciente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    numero_documento VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE citas (
    id_cita INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_paciente INTEGER NOT NULL,
    id_medico INTEGER NOT NULL,
    fecha_hora TIMESTAMP NOT NULL,
    motivo_consulta TEXT NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'pendiente',
>>>>>>> 7fa4640 (Guardado temporal antes del pull)

    CONSTRAINT fk_citas_pacientes
        FOREIGN KEY (id_paciente)
        REFERENCES pacientes(id_paciente),

    CONSTRAINT fk_citas_medicos
        FOREIGN KEY (id_medico)
        REFERENCES medicos(id_medico),

    CONSTRAINT chk_estado_cita
<<<<<<< HEAD
        CHECK (estado IN ('Pendiente', 'Completada', 'Cancelada'))
=======
        CHECK (estado IN ('pendiente', 'completada', 'cancelada'))
>>>>>>> 7fa4640 (Guardado temporal antes del pull)
);
