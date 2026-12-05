-- ============================================================================
-- BASE DE DATOS Y TABLAS: SOPORTE TIC - UNIVERSIDAD ROOSEVELT
-- Motor compatible: MySQL 8.0+ / MariaDB 10.5+ (Cotejamiento utf8mb4_unicode_ci)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS soporte_tic_uroosevelt
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE soporte_tic_uroosevelt;

-- 1. TABLA: SEDES INSTITUCIONALES (SL01, SL02, SL03)
CREATE TABLE sedes (
  codigo VARCHAR(10) PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  activo TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

INSERT INTO sedes (codigo, nombre) VALUES
('SL01', 'Sede Local 01'),
('SL02', 'Sede Local 02'),
('SL03', 'Sede Local 03');

-- 2. TABLA: PERSONAL Y ROLES TI
CREATE TABLE usuarios_ti (
  id VARCHAR(36) PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  rol ENUM('ADMIN', 'TECH') NOT NULL DEFAULT 'TECH',
  sede_codigo VARCHAR(10) NOT NULL DEFAULT 'SL01',
  foto_url LONGTEXT NULL,
  activo TINYINT(1) DEFAULT 1,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO usuarios_ti (id, nombre, username, password_hash, rol, sede_codigo) VALUES
('u-admin', 'Administrador Principal', 'admin', '123', 'ADMIN', 'ALL'),
('u-ruth', 'Ruth', 'ruth', '123', 'TECH', 'SL01'),
('u-sandro', 'Sandro', 'sandro', '123', 'TECH', 'SL01'),
('u-xioma', 'Xioma', 'xioma', '123', 'TECH', 'SL01'),
('u-carlos', 'Carlos', 'carlos', '123', 'TECH', 'SL02');

-- 3. TABLA: INFRAESTRUCTURA INSTITUCIONAL (Sede -> Pabellón -> Piso -> Ambiente -> Oficina)
CREATE TABLE infraestructura (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sede_codigo VARCHAR(10) NOT NULL,
  pabellon VARCHAR(20) NOT NULL,
  piso VARCHAR(20) NOT NULL,
  ambiente VARCHAR(50) NOT NULL,
  oficina VARCHAR(150) NOT NULL,
  CONSTRAINT fk_infra_sede FOREIGN KEY (sede_codigo) REFERENCES sedes(codigo) ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO infraestructura (sede_codigo, pabellon, piso, ambiente, oficina) VALUES
('SL01', 'A', '1', '100', 'Puerta de ingreso'),
('SL01', 'A', '1', '101', 'Informes'),
('SL01', 'A', '1', '101', 'Mesa de partes'),
('SL01', 'A', '1', '102', 'Aula'),
('SL01', 'A', '6', '601', 'Laboratorio de Cómputo'),
('SL01', 'A', '6', '604', 'OFICINA TIC'),
('SL01', 'A', '8', '801', 'Biblioteca'),
('SL01', 'B', '2', '204', 'Sala Docente'),
('SL01', 'B', '3', '305', 'Administración'),
('SL01', 'B', '5', '503', 'ANFITEATRO (ANATOMÍA FISIOLOGÍA)'),
('SL02', 'A', 'S1', 'S104', 'AUDITORIO'),
('SL02', 'A', 'S1', 'S101', 'SALA DE SUSTENTACIÓN'),
('SL02', 'A', '1', '101', 'UNIDAD DE GRADOS Y TITULOS'),
('SL02', 'A', '2', '202', 'RECTORADO'),
('SL02', 'A', '2', '204', 'TIC'),
('SL03', 'A', '1', '-', 'OFICINA TIC'),
('SL03', 'A', '1', '105', 'LABORATORIO'),
('SL03', 'A', '2', '-', 'E.P. MEDICINA HUMANA');

-- 4. TABLA: CATÁLOGOS DINÁMICOS DEL SISTEMA
CREATE TABLE catalogos_sistema (
  id INT AUTO_INCREMENT PRIMARY KEY,
  categoria VARCHAR(50) NOT NULL,
  valor VARCHAR(180) NOT NULL,
  UNIQUE KEY uq_cat_val (categoria, valor)
) ENGINE=InnoDB;

INSERT INTO catalogos_sistema (categoria, valor) VALUES
('canales', 'teléfono'), ('canales', 'correo'), ('canales', 'personal'), ('canales', 'whatsap'),
('colaboradores', 'administrativo'), ('colaboradores', 'docente'), ('colaboradores', 'alumno'),
('servicios', 'Licencia Meet'), ('servicios', 'Proyector'), ('servicios', 'Recarga de tinta'),
('servicios', 'Internet'), ('servicios', 'Impresora'), ('servicios', 'Otros'),
('prioridades', 'ALTA'), ('prioridades', 'MEDIA'), ('prioridades', 'BAJA'),
('estados', 'FALTA POCO'), ('estados', 'YA TA'), ('estados', 'RESUELTO'),
('tiposEvento', 'conferencia'), ('tiposEvento', 'taller'), ('tiposEvento', 'ceremonia'),
('tiposEvento', 'sustentación'), ('tiposEvento', 'otro'),
('equipos', 'LAPTOP'), ('equipos', 'PROYECTOR'), ('equipos', 'MICROFONO'), ('equipos', 'PARLANTE'), ('equipos', 'OTROS'),
('tiposEquipoInventario', 'PC Escritorio'), ('tiposEquipoInventario', 'Laptop'), ('tiposEquipoInventario', 'Monitor'),
('tiposEquipoInventario', 'Impresora'), ('tiposEquipoInventario', 'Proyector'), ('tiposEquipoInventario', 'Scanner'),
('tiposEquipoInventario', 'Switch / Router'), ('tiposEquipoInventario', 'Parlante / Audio');

-- 5. TABLA: STOCK DE TINTAS Y TÓNER POR SEDE
CREATE TABLE stock_tintas (
  id VARCHAR(36) PRIMARY KEY,
  sede_codigo VARCHAR(10) NOT NULL,
  codigo VARCHAR(40) NOT NULL,
  modelo VARCHAR(120) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_tinta_sede FOREIGN KEY (sede_codigo) REFERENCES sedes(codigo) ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO stock_tintas (id, sede_codigo, codigo, modelo, stock) VALUES
('ink-1', 'SL01', 'T544-BK', 'Epson 544 Negro', 3),
('ink-2', 'SL01', 'HP-105A', 'HP 105A Tóner', 1),
('ink-3', 'SL02', 'T544-BK', 'Epson 544 Negro', 4),
('ink-4', 'SL03', 'T544-BK', 'Epson 544 Negro', 3);

-- 6. TABLA: TICKETS DE SOPORTE TI
CREATE TABLE tickets_ti (
  id VARCHAR(36) PRIMARY KEY,
  ticket_number VARCHAR(20) NOT NULL UNIQUE,
  canal VARCHAR(40) NOT NULL,
  sede_codigo VARCHAR(10) NOT NULL,
  pabellon VARCHAR(20) NULL,
  piso VARCHAR(20) NULL,
  ambiente_cod VARCHAR(50) NULL,
  oficina_nombre VARCHAR(150) NULL,
  ambiente_detalle VARCHAR(255) NOT NULL,
  usuario_nombres VARCHAR(100) NOT NULL,
  usuario_apellidos VARCHAR(100) NOT NULL,
  colaborador VARCHAR(50) NOT NULL,
  servicio VARCHAR(100) NOT NULL,
  modelo_tinta VARCHAR(120) NULL,
  tecnico_id VARCHAR(36) NOT NULL,
  prioridad ENUM('ALTA', 'MEDIA', 'BAJA') NOT NULL DEFAULT 'MEDIA',
  estado ENUM('FALTA POCO', 'YA TA', 'RESUELTO') NOT NULL DEFAULT 'RESUELTO',
  observaciones VARCHAR(255) NULL,
  fecha_cierre DATE NOT NULL,
  hora_cierre TIME NOT NULL,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_tk_sede FOREIGN KEY (sede_codigo) REFERENCES sedes(codigo),
  CONSTRAINT fk_tk_tech FOREIGN KEY (tecnico_id) REFERENCES usuarios_ti(id)
) ENGINE=InnoDB;

-- 7. TABLA: REQUERIMIENTOS DE EVENTOS Y AGENDA
CREATE TABLE requerimientos_eventos (
  id VARCHAR(36) PRIMARY KEY,
  ticket_number VARCHAR(20) NOT NULL UNIQUE,
  canal VARCHAR(40) NOT NULL,
  nombre_evento VARCHAR(200) NOT NULL,
  tipo_evento VARCHAR(60) NOT NULL,
  sede_codigo VARCHAR(10) NOT NULL,
  pabellon VARCHAR(20) NULL,
  piso VARCHAR(20) NULL,
  ambiente VARCHAR(180) NULL,
  escuela_profesional VARCHAR(180) DEFAULT 'N/A',
  fecha_evento DATE NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  responsable VARCHAR(150) NOT NULL,
  celular VARCHAR(20) NOT NULL,
  equipos_solicitados JSON NOT NULL,
  tecnico_id VARCHAR(36) NOT NULL,
  prioridad ENUM('ALTA', 'MEDIA', 'BAJA') NOT NULL DEFAULT 'ALTA',
  estado ENUM('FALTA POCO', 'YA TA', 'RESUELTO') NOT NULL DEFAULT 'RESUELTO',
  observaciones VARCHAR(255) NULL,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_ev_sede FOREIGN KEY (sede_codigo) REFERENCES sedes(codigo),
  CONSTRAINT fk_ev_tech FOREIGN KEY (tecnico_id) REFERENCES usuarios_ti(id)
) ENGINE=InnoDB;

-- 8. TABLA: LICENCIAS GOOGLE MEET (POOL DE 100 CUENTAS)
CREATE TABLE licencias_meet (
  id VARCHAR(36) PRIMARY KEY,
  ticket_number VARCHAR(20) NOT NULL,
  nombres VARCHAR(100) NOT NULL,
  apellidos VARCHAR(100) NOT NULL,
  oficina VARCHAR(180) NOT NULL,
  correo VARCHAR(150) NOT NULL,
  fecha_inicio DATE NOT NULL,
  fecha_fin DATE NOT NULL,
  tecnico_id VARCHAR(36) NOT NULL,
  estado ENUM('ACTIVO', 'RETIRADO') NOT NULL DEFAULT 'ACTIVO',
  registrado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_meet_tech FOREIGN KEY (tecnico_id) REFERENCES usuarios_ti(id)
) ENGINE=InnoDB;

-- 9. TABLA: HISTORIAL DE LICENCIAS GOOGLE MEET
CREATE TABLE historial_licencias_meet (
  id VARCHAR(36) PRIMARY KEY,
  fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ticket_number VARCHAR(20) NOT NULL,
  accion ENUM('ASIGNACIÓN', 'RETIRO', 'REACTIVACIÓN', 'EDICIÓN', 'ELIMINACIÓN') NOT NULL,
  usuario_beneficiario VARCHAR(200) NOT NULL,
  oficina VARCHAR(180) NOT NULL,
  correo VARCHAR(150) NOT NULL,
  vigencia VARCHAR(60) NOT NULL,
  tecnico_nombre VARCHAR(120) NOT NULL
) ENGINE=InnoDB;

-- 10. TABLA: PARQUE INFORMÁTICO (INVENTARIO MULTI-SEDE Y AUDITORÍA)
CREATE TABLE parque_informatico (
  id VARCHAR(36) PRIMARY KEY,
  codigo_patrimonial VARCHAR(50) NOT NULL UNIQUE,
  periodo_anio INT NOT NULL DEFAULT 2026,
  sede_codigo VARCHAR(10) NOT NULL,
  pabellon VARCHAR(20) NOT NULL,
  piso VARCHAR(20) NOT NULL,
  tipo_ambiente ENUM('Oficina', 'Salón') NOT NULL DEFAULT 'Oficina',
  ambiente VARCHAR(50) NOT NULL,
  oficina VARCHAR(150) NOT NULL,
  tipo_equipo VARCHAR(80) NOT NULL,
  marca VARCHAR(80) NOT NULL,
  modelo VARCHAR(100) NOT NULL,
  numero_serie VARCHAR(100) NOT NULL,
  especificaciones TEXT NULL,
  anio_adquisicion VARCHAR(10) NULL,
  estado_fisico ENUM('Operativo', 'Bueno', 'Regular', 'En Mantenimiento', 'De Baja') NOT NULL DEFAULT 'Operativo',
  historial_fallas VARCHAR(255) NULL,
  admite_repotenciacion ENUM('Sí', 'No', 'No Aplica') DEFAULT 'Sí',
  nivel_criticidad ENUM('Alta', 'Media', 'Baja') DEFAULT 'Media',
  observacion TEXT NULL,
  perfil_uso VARCHAR(120) NULL,
  responsable VARCHAR(150) NOT NULL,
  verificado_check TINYINT(1) DEFAULT 0,
  fecha_verificacion DATETIME NULL,
  CONSTRAINT fk_eq_sede FOREIGN KEY (sede_codigo) REFERENCES sedes(codigo)
) ENGINE=InnoDB;

-- 11. TABLA: HISTORIAL DE TRASLADOS DE EQUIPOS
CREATE TABLE historial_movimientos_equipos (
  id VARCHAR(36) PRIMARY KEY,
  fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  codigo_patrimonial VARCHAR(50) NOT NULL,
  equipo_descripcion VARCHAR(200) NOT NULL,
  sede_origen VARCHAR(30) NOT NULL,
  ubicacion_origen VARCHAR(255) NOT NULL,
  sede_destino VARCHAR(30) NOT NULL,
  ubicacion_destino VARCHAR(255) NOT NULL,
  motivo TEXT NOT NULL,
  autorizado_por VARCHAR(120) NOT NULL
) ENGINE=InnoDB;

-- 12. TABLA: CIERRES ANUALES DE INVENTARIO
CREATE TABLE cierres_inventario_anual (
  anio INT PRIMARY KEY,
  cerrado_en DATETIME NOT NULL,
  cerrado_por VARCHAR(120) NOT NULL,
  total_equipos INT NOT NULL,
  respaldo_json LONGTEXT NOT NULL
) ENGINE=InnoDB;