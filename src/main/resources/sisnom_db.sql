-- =====================================================
-- SISNOM - Script de Base de Datos
-- Ejecutar en MySQL Workbench o consola MySQL
-- =====================================================

CREATE DATABASE IF NOT EXISTS sisnom_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE sisnom_db;

-- ─── DEPARTAMENTOS ───
CREATE TABLE IF NOT EXISTS departamentos (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    nombre  VARCHAR(80) NOT NULL
);

-- ─── EMPLEADOS ───
CREATE TABLE IF NOT EXISTS empleados (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    cedula          VARCHAR(20)  NOT NULL UNIQUE,
    nombres         VARCHAR(80)  NOT NULL,
    apellidos       VARCHAR(80)  NOT NULL,
    cargo           VARCHAR(80)  NOT NULL,
    depto_id        INT,
    salario_base    DECIMAL(12,2) NOT NULL,
    tipo_contrato   ENUM('indefinido','fijo','servicios') DEFAULT 'indefinido',
    fecha_ingreso   DATE,
    email           VARCHAR(120),
    eps             VARCHAR(80),
    estado          ENUM('activo','licencia','inactivo') DEFAULT 'activo',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (depto_id) REFERENCES departamentos(id)
);

-- ─── USUARIOS ───
CREATE TABLE IF NOT EXISTS usuarios (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    email       VARCHAR(120) NOT NULL UNIQUE,
    password    VARCHAR(200) NOT NULL,  -- BCrypt hash
    rol         ENUM('administrador','rrhh','contador','empleado') DEFAULT 'empleado',
    empleado_id INT,
    activo      TINYINT(1) DEFAULT 1,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (empleado_id) REFERENCES empleados(id)
);

-- ─── NOMINA ───
CREATE TABLE IF NOT EXISTS nomina (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    empleado_id     INT NOT NULL,
    periodo         VARCHAR(20) NOT NULL,   -- Ej: '2024-10'
    salario_base    DECIMAL(12,2) NOT NULL,
    aux_transporte  DECIMAL(12,2) DEFAULT 0,
    bonificaciones  DECIMAL(12,2) DEFAULT 0,
    ded_salud       DECIMAL(12,2) DEFAULT 0,
    ded_pension     DECIMAL(12,2) DEFAULT 0,
    ded_otros       DECIMAL(12,2) DEFAULT 0,
    neto            DECIMAL(12,2) NOT NULL,
    estado          ENUM('pendiente','pagado') DEFAULT 'pendiente',
    fecha_pago      DATE,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (empleado_id) REFERENCES empleados(id)
);

-- ─── ASISTENCIA ───
CREATE TABLE IF NOT EXISTS asistencia (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    empleado_id     INT NOT NULL,
    fecha           DATE NOT NULL,
    hora_entrada    TIME,
    hora_salida     TIME,
    novedad         ENUM('normal','ausencia_enfermedad','ausencia_vacaciones','tardanza','remoto') DEFAULT 'normal',
    observacion     VARCHAR(200),
    FOREIGN KEY (empleado_id) REFERENCES empleados(id),
    UNIQUE KEY uk_emp_fecha (empleado_id, fecha)
);

-- ─── PERMISOS ───
CREATE TABLE IF NOT EXISTS permisos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    empleado_id     INT NOT NULL,
    tipo            ENUM('vacaciones','enfermedad','calamidad','personal','cita_medica') NOT NULL,
    fecha_inicio    DATE NOT NULL,
    fecha_fin       DATE NOT NULL,
    dias            INT NOT NULL,
    justificacion   TEXT,
    estado          ENUM('pendiente','aprobado','rechazado') DEFAULT 'pendiente',
    aprobado_por    INT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (empleado_id) REFERENCES empleados(id),
    FOREIGN KEY (aprobado_por) REFERENCES usuarios(id)
);

-- ─── DATOS INICIALES ───
INSERT INTO departamentos (nombre) VALUES
    ('Tecnología'),
    ('Ventas'),
    ('Recursos Humanos'),
    ('Contabilidad'),
    ('Operaciones');

-- Empleados de ejemplo
INSERT INTO empleados (cedula, nombres, apellidos, cargo, depto_id, salario_base, tipo_contrato, fecha_ingreso, email, estado) VALUES
    ('1234567890', 'Ana',    'Rodríguez',  'Analista RRHH',      3, 2800000, 'indefinido', '2022-03-01', 'ana.rodriguez@empresa.co',  'activo'),
    ('0987654321', 'Carlos', 'Méndez',     'Contador Junior',    4, 2500000, 'indefinido', '2023-06-15', 'carlos.mendez@empresa.co',  'activo'),
    ('1122334455', 'Luis',   'Gómez',      'Desarrollador Sr.',  1, 4200000, 'indefinido', '2021-01-10', 'luis.gomez@empresa.co',     'activo'),
    ('5566778899', 'Sandra', 'Peña',       'Ejecutiva Ventas',   2, 3100000, 'fijo',       '2023-01-05', 'sandra.pena@empresa.co',    'activo'),
    ('6677889900', 'Jorge',  'Ruiz',       'Gerente TI',         1, 6500000, 'indefinido', '2020-05-20', 'jorge.ruiz@empresa.co',     'activo');

-- Usuarios (contraseñas: Admin2024, Rrhh2024, Cont2024, Emp2024 — todas hasheadas con BCrypt)
INSERT INTO usuarios (email, password, rol, empleado_id) VALUES
    ('admin@sisnom.co',    '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lHHC', 'administrador', NULL),
    ('rrhh@sisnom.co',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lHHC', 'rrhh',          1),
    ('contador@sisnom.co', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lHHC', 'contador',      2),
    ('empleado@sisnom.co', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lHHC', 'empleado',      3);

-- NOTA: El hash '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lHHC'
--       corresponde a la contraseña: Admin2024
--       Todos los usuarios de prueba usan esa misma contraseña.
