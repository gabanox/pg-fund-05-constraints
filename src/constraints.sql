-- Lab 5: Constraints y Validaciones
-- Conectate a la base de datos: \c lab_constraints
-- Completa cada ejercicio reemplazando los comentarios con SQL valido

-- ============================================
-- Ejercicio 1: Tabla departamentos
-- Crea una tabla 'departamentos' con:
--   - id: SERIAL, clave primaria
--   - nombre: VARCHAR(100), NOT NULL y UNIQUE
--   - codigo: VARCHAR(10), NOT NULL y UNIQUE
--   - presupuesto: DECIMAL(12,2), NOT NULL, debe ser mayor o igual a 0
-- ============================================

-- Escribe tu SQL aqui:


-- ============================================
-- Ejercicio 2: Tabla empleados
-- Crea una tabla 'empleados' con:
--   - id: SERIAL, clave primaria
--   - nombre: VARCHAR(100), NOT NULL
--   - email: VARCHAR(150), UNIQUE
--   - salario: DECIMAL(10,2), con CHECK que sea mayor a 0
--   - departamento_id: INT, FOREIGN KEY referenciando departamentos(id)
--   - fecha_ingreso: DATE, con DEFAULT de la fecha actual (CURRENT_DATE)
--   - activo: BOOLEAN, DEFAULT true
-- ============================================

-- Escribe tu SQL aqui:


-- ============================================
-- Ejercicio 3: Tabla proyectos
-- Crea una tabla 'proyectos' con:
--   - id: SERIAL, clave primaria
--   - nombre: VARCHAR(200), NOT NULL
--   - descripcion: TEXT
--   - fecha_inicio: DATE, NOT NULL
--   - fecha_fin: DATE
--   - presupuesto: DECIMAL(12,2), CHECK mayor a 0
--   - CHECK constraint: fecha_fin debe ser mayor que fecha_inicio
-- ============================================

-- Escribe tu SQL aqui:


-- ============================================
-- Ejercicio 4: Tabla asignaciones
-- Crea una tabla 'asignaciones' con:
--   - id: SERIAL, clave primaria
--   - empleado_id: INT, NOT NULL, FOREIGN KEY a empleados(id)
--   - proyecto_id: INT, NOT NULL, FOREIGN KEY a proyectos(id)
--   - rol: VARCHAR(50), NOT NULL
--   - horas_asignadas: INT, CHECK entre 1 y 40
--   - UNIQUE constraint compuesto: (empleado_id, proyecto_id)
-- ============================================

-- Escribe tu SQL aqui:


-- ============================================
-- Ejercicio 5: Prueba tus constraints
-- Inserta datos validos y luego intenta insertar datos
-- que violen cada constraint para verificar que funcionan
-- ============================================

-- Datos validos:
-- INSERT INTO departamentos (nombre, codigo, presupuesto) VALUES ('Ingenieria', 'ING', 500000.00);
-- INSERT INTO departamentos (nombre, codigo, presupuesto) VALUES ('Marketing', 'MKT', 200000.00);
-- INSERT INTO empleados (nombre, email, salario, departamento_id) VALUES ('Ana Garcia', 'ana@empresa.com', 4500.00, 1);
-- INSERT INTO empleados (nombre, email, salario, departamento_id) VALUES ('Carlos Lopez', 'carlos@empresa.com', 3800.00, 2);

-- Pruebas de violacion (descomenta una a una para probar):
-- INSERT INTO departamentos (nombre, codigo, presupuesto) VALUES ('Ingenieria', 'ING2', 100000);  -- viola UNIQUE nombre
-- INSERT INTO empleados (nombre, email, salario, departamento_id) VALUES ('Test', 'test@e.com', -100, 1);  -- viola CHECK salario > 0
-- INSERT INTO empleados (nombre, email, salario, departamento_id) VALUES ('Test', 'test@e.com', 1000, 999);  -- viola FK departamento
