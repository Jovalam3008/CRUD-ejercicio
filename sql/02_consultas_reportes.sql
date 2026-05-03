-- Consultas SQL de referencia usadas por la capa Python.
-- En psycopg2 los valores se pasan como parametros, no concatenados al texto SQL.

-- Lectura con busqueda, filtros y paginacion.
-- Parametros: ('%texto%', 'Categoria', limite, offset)
SELECT id, nombre, categoria, precio, stock, activo, created_at, updated_at
FROM public.productos
WHERE nombre ILIKE %s
  AND categoria = %s
ORDER BY id DESC
LIMIT %s OFFSET %s;

-- Creacion.
-- Parametros: (nombre, categoria, precio, stock, activo)
INSERT INTO public.productos (nombre, categoria, precio, stock, activo)
VALUES (%s, %s, %s, %s, %s)
RETURNING id;

-- Actualizacion.
-- Parametros: (nombre, categoria, precio, stock, activo, id)
UPDATE public.productos
SET nombre = %s,
    categoria = %s,
    precio = %s,
    stock = %s,
    activo = %s
WHERE id = %s
RETURNING id;

-- Eliminacion segura por clave primaria.
-- Parametros: (id,)
DELETE FROM public.productos
WHERE id = %s
RETURNING id;

-- Reporte por categoria.
SELECT categoria, productos, unidades, valor_inventario
FROM public.v_reporte_inventario_categoria
ORDER BY valor_inventario DESC, categoria ASC;

-- Reporte de stock bajo con parametro variable.
-- Parametros: (limite_stock,)
SELECT id, nombre, categoria, precio, stock, activo
FROM public.productos
WHERE stock <= %s
ORDER BY stock ASC, nombre ASC;
