# Constraints y Validaciones

## Descripcion
Aprende a usar constraints: NOT NULL, UNIQUE, CHECK, FOREIGN KEY y DEFAULT para mantener integridad de datos.

## Instrucciones

### Conexion a PostgreSQL
```bash
psql -U postgres -h localhost
# Password: postgres
```

Luego conectate a la base de datos del laboratorio:
```sql
\c lab_constraints
```

### Ejercicios

Abre el archivo `src/constraints.sql` y completa cada ejercicio:

1. **Tabla departamentos**: Crea una tabla con constraints NOT NULL y UNIQUE en nombre y codigo
2. **Tabla empleados**: Crea una tabla con FOREIGN KEY a departamentos, CHECK en salario (> 0) y DEFAULT en fecha_ingreso
3. **Tabla proyectos**: Crea una tabla con CHECK constraint compuesto (fecha_fin > fecha_inicio) y CHECK en presupuesto
4. **Tabla asignaciones**: Crea una tabla con FOREIGN KEYs compuestas a empleados y proyectos, y UNIQUE compuesto
5. **Prueba tus constraints**: Inserta datos validos e intenta violar cada constraint

### Conceptos clave

| Constraint | Descripcion | Ejemplo |
|-----------|-------------|---------|
| NOT NULL | El campo no puede ser vacio | `nombre VARCHAR(100) NOT NULL` |
| UNIQUE | No se permiten valores duplicados | `email VARCHAR(150) UNIQUE` |
| CHECK | Valida una condicion | `CHECK(salario > 0)` |
| FOREIGN KEY | Referencia a otra tabla | `REFERENCES departamentos(id)` |
| DEFAULT | Valor por defecto | `DEFAULT CURRENT_DATE` |
| PRIMARY KEY | Identificador unico (NOT NULL + UNIQUE) | `id SERIAL PRIMARY KEY` |

### Ejecutar tu solucion
```bash
psql -U postgres -h localhost -d lab_constraints -f src/constraints.sql
```

## Validacion
```bash
./validate.sh
```
