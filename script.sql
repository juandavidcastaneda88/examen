CREATE TABLE Especialidad (
    id INT NOT NULL AUTO_INCREMENT,
    nombre_especialidad VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE Medico (
    id INT NOT NULL AUTO_INCREMENT,
    nombre_medico VARCHAR(100) NOT NULL,
    especialidad_fk INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (especialidad_fk) REFERENCES Especialidad(id)
);

CREATE TABLE Paciente (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE Historia_clinica (
    id INT NOT NULL AUTO_INCREMENT,
    codigo_historia VARCHAR(20) NOT NULL UNIQUE,
    paciente_fk INT NOT NULL,
    medico_fk INT NOT NULL,
    fecha_cita DATE NOT NULL,
    consultorio VARCHAR(20) NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (paciente_fk) REFERENCES Paciente(id),
    FOREIGN KEY (medico_fk) REFERENCES Medico(id)
);

CREATE TABLE Diagnostico (
    id INT NOT NULL AUTO_INCREMENT,
    descripcion VARCHAR(100) NOT NULL,
    historia_fk INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (historia_fk) REFERENCES Historia_clinica(id)
);

CREATE TABLE Medicamento (
    id INT NOT NULL AUTO_INCREMENT,
    nombre_medicamento VARCHAR(100) NOT NULL,
    dosis VARCHAR(20) NOT NULL,
    historia_fk INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (historia_fk) REFERENCES Historia_clinica(id)
);

CREATE TABLE Laboratorio (
    id INT NOT NULL AUTO_INCREMENT,
    nombre_laboratorio VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE Examen (
    id INT NOT NULL AUTO_INCREMENT,
    nombre_examen VARCHAR(100) NOT NULL,
    laboratorio_fk INT NOT NULL,
    historia_fk INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (laboratorio_fk) REFERENCES Laboratorio(id),
    FOREIGN KEY (historia_fk) REFERENCES Historia_clinica(id)
);

CREATE TABLE Metodo_pago (
    id INT NOT NULL AUTO_INCREMENT,
    nombre_metodo VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE Factura (
    id INT NOT NULL AUTO_INCREMENT,
    numero_factura VARCHAR(20) NOT NULL UNIQUE,
    historia_fk INT NOT NULL UNIQUE,
    metodo_pago_fk INT NOT NULL,
    valor DOUBLE NOT NULL,
    estado_pago ENUM('Pagado', 'Pendiente') NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (historia_fk) REFERENCES Historia_clinica(id),
    FOREIGN KEY (metodo_pago_fk) REFERENCES Metodo_pago(id)
);

SHOW TABLES;