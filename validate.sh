#!/bin/bash

# Validacion Lab 5: Constraints y Validaciones
# Verifica que las tablas y constraints existan correctamente

DB="lab_constraints"
PASS=0
FAIL=0
TOTAL=10

echo "============================================"
echo "  Validacion: Constraints y Validaciones"
echo "============================================"
echo ""

run_query() {
    sudo -u postgres psql -d "$DB" -tAc "$1" 2>/dev/null
}

check() {
    local description="$1"
    local query="$2"
    local expected="$3"

    result=$(run_query "$query")

    if [ "$result" = "$expected" ]; then
        echo "  PASS: $description"
        PASS=$((PASS + 1))
    else
        echo "  FAIL: $description"
        echo "        Esperado: $expected"
        echo "        Obtenido: $result"
        FAIL=$((FAIL + 1))
    fi
}

# Verificar que la base de datos existe
echo "--- Verificando tablas ---"

check "Tabla 'departamentos' existe" \
    "SELECT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'departamentos');" \
    "t"

check "Tabla 'empleados' existe" \
    "SELECT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'empleados');" \
    "t"

check "Tabla 'proyectos' existe" \
    "SELECT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'proyectos');" \
    "t"

check "Tabla 'asignaciones' existe" \
    "SELECT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'asignaciones');" \
    "t"

echo ""
echo "--- Verificando constraints ---"

# Check NOT NULL on departamentos.nombre
check "NOT NULL en departamentos.nombre" \
    "SELECT is_nullable FROM information_schema.columns WHERE table_name = 'departamentos' AND column_name = 'nombre';" \
    "NO"

# Check UNIQUE on departamentos.nombre
check "UNIQUE en departamentos.nombre" \
    "SELECT COUNT(*) FROM information_schema.table_constraints WHERE table_name = 'departamentos' AND constraint_type = 'UNIQUE';" \
    "2"

# Check FOREIGN KEY on empleados.departamento_id
check "FOREIGN KEY en empleados -> departamentos" \
    "SELECT COUNT(*) FROM information_schema.table_constraints WHERE table_name = 'empleados' AND constraint_type = 'FOREIGN KEY';" \
    "1"

# Check CHECK constraint on empleados (salario > 0)
check "CHECK constraint en empleados (salario > 0)" \
    "SELECT COUNT(*) FROM information_schema.table_constraints WHERE table_name = 'empleados' AND constraint_type = 'CHECK';" \
    "1"

# Check CHECK constraint on proyectos (fecha_fin > fecha_inicio)
check "CHECK constraint en proyectos (fecha_fin > fecha_inicio)" \
    "SELECT COUNT(*) FROM information_schema.table_constraints WHERE table_name = 'proyectos' AND constraint_type = 'CHECK';" \
    "2"

# Check composite FOREIGN KEYs on asignaciones
check "FOREIGN KEYs en asignaciones (empleado + proyecto)" \
    "SELECT COUNT(*) FROM information_schema.table_constraints WHERE table_name = 'asignaciones' AND constraint_type = 'FOREIGN KEY';" \
    "2"

echo ""
echo "============================================"
echo "  Resultado: $PASS/$TOTAL pruebas pasaron"
echo "============================================"

if [ $PASS -eq $TOTAL ]; then
    echo "  EXCELENTE! Todos los constraints estan correctos!"
    exit 0
else
    echo "  Revisa los ejercicios marcados como FAIL"
    exit 1
fi
