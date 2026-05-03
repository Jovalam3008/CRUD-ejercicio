# Informe del proyecto: CRUD Streamlit + Supabase PostgreSQL

Este informe describe, paso a paso y por secciones, la creación, ejecución y despliegue del proyecto. En los espacios marcados con `<Inserta captura>` puedes pegar capturas de pantalla cuando conviertas este archivo a Word.

**Índice**
- Resumen
- Requisitos previos
- Estructura del proyecto
- Preparación del entorno local
- Instalación de dependencias
- Configuración de la base de datos en Supabase
- Inicializar esquema y datos semilla
- Ejecutar la aplicación localmente
- Navegación y uso de la app
- Explicación por bloques de archivos
- Validaciones y seguridad
- Pruebas rápidas
- Despliegue (resumen de pasos)
- Mantenimiento y buenas prácticas
- Apéndice: archivos de interés

**Resumen**
- Objetivo: Implementar operaciones CRUD sobre la tabla `productos` usando Python, Streamlit y PostgreSQL (Supabase).
- Tecnologías: `Python`, `Streamlit`, `psycopg2`, `Supabase` (PostgreSQL).

**Requisitos previos**
- Tener Python 3.8+ instalado.
- Acceso a una terminal (PowerShell recomendado en Windows).
- Cuenta y proyecto en Supabase para la base de datos.

**Estructura del proyecto**
- `app.py` — Página principal (crear, listar, filtrar, paginar, eliminar, reportes).
- `pages/1_Editar_producto.py` — Página para actualizar registros.
- `db.py` — Capa de conexión y consultas SQL parametrizadas.
- `validators.py` — Validaciones de datos antes de operaciones.
- `sql/01_schema.sql` — Script de creación de tabla, índices, triggers, vista y datos semilla.
- `sql/02_consultas_reportes.sql` — Consultas de referencia para CRUD y reportes.
- `.streamlit/secrets.toml.example` — Plantilla para credenciales locales.

**1. Preparación del entorno local**
1. Clona o descarga el repositorio en tu máquina.
2. Abre una terminal en la carpeta del proyecto.
3. Crea y activa un entorno virtual (Windows PowerShell):

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Si PowerShell bloquea la política de ejecución:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

Alternativa (ejecutar sin activar):

```powershell
.\.venv\Scripts\python.exe -m streamlit run app.py
```

**2. Instalación de dependencias**

```powershell
pip install -r requirements.txt
```

**3. Configuración de la base de datos en Supabase**
1. Crea un proyecto en Supabase.
2. En el panel del proyecto, abre `SQL Editor` y ejecuta el contenido de `sql/01_schema.sql`.

<Inserta captura>

3. Ve a `Connect` en el dashboard del proyecto y copia la cadena de conexión PostgreSQL.
4. Copia `.streamlit/secrets.toml.example` como `.streamlit/secrets.toml` y pega la cadena en `db_url`. Reemplaza `TU_PASSWORD` por la contraseña real y asegúrate de que la cadena incluya `sslmode=require`.

Ejemplo en `.streamlit/secrets.toml`:

```toml
[supabase]
db_url = "postgresql://postgres.PROJECT_REF:TU_PASSWORD@aws-0-us-east-1.pooler.supabase.com:5432/postgres?sslmode=require"
```

<Inserta captura>

Nota: Si tu contraseña contiene caracteres especiales (`@`, `#`, `/`, `%`), codifícalos en formato URL.

**4. Inicializar esquema y datos semilla**
- Ejecutar `sql/01_schema.sql` crea la tabla `productos`, índices, triggers y datos semilla.
- Verifica en el panel de Supabase -> `Table Editor` que la tabla `productos` esté poblada.

<Inserta captura>

**5. Ejecutar la aplicación localmente**

```powershell
streamlit run app.py
```

Abre en el navegador: `http://localhost:8501`

<Inserta captura>

**6. Navegación y uso de la app (paso a paso)**
- Página principal (`app.py`):
  - Crear producto: completar el formulario con nombre, precio, stock, etc., y enviar.

<Inserta captura>

  - Listado y filtros: usar los controles para filtrar por nombre o categoría y navegar páginas.

<Inserta captura>

  - Eliminar: al intentar eliminar se solicita escribir `ELIMINAR` como confirmación.

<Inserta captura>

- Editar producto (`pages/1_Editar_producto.py`): seleccionar registro, editar campos y guardar.

<Inserta captura>

- Reportes: generar y visualizar la vista de reporte definida en `sql/01_schema.sql`.

<Inserta captura>

**Explicación por bloques de archivos principales**

- `app.py` — Bloques principales:
  - Imports y configuración: carga de librerías, lectura de `secrets`, inicialización de conexión.
  - Funciones helper de UI: componentes y utilidades para paginación, filtros y presentación.
  - Formularios de entrada: bloques que construyen los formularios de creación y búsqueda.
  - Handlers CRUD: funciones que reciben datos de formularios y llaman a `db.py` para ejecutar consultas.
  - Renderizado de listados y reportes: bloques que muestran tablas, gráficos y opciones de exportación.

- `db.py` — Bloques principales:
  - Configuración de conexión: lectura de `db_url` desde `secrets` y creación del pool/connection.
  - Abstracciones de ejecución: funciones que ejecutan consultas parametrizadas (`fetch`, `execute`, `fetchone`).
  - Funciones CRUD específicas: `create_producto`, `get_productos`, `update_producto`, `delete_producto` (o nombres similares).
  - Manejo de errores y cierre de conexiones: asegurarse de rollback/commit y liberación de recursos.

- `validators.py` — Bloques principales:
  - Validadores por campo: funciones para nombre, precio, stock, etc. (tipos, rangos, longitudes).
  - Validación compuesta: funciones que validan una entidad `producto` completa antes de insertar/actualizar.
  - Mensajes de error y normalización de datos.

- `pages/1_Editar_producto.py` — Bloques principales:
  - Carga del registro: lectura del producto seleccionado desde `db.py`.
  - Formulario de edición: campos pre-llenados y controles de validación.
  - Submit handler: aplica validaciones y llama a `db.py` para actualizar.

- `sql/01_schema.sql` — Bloques principales:
  - Creación de tabla `productos`: definición de columnas, tipos y restricciones.
  - Índices y triggers: índice para búsquedas y trigger que actualiza `updated_at`.
  - Vistas y datos semilla: vista para reportes y filas de ejemplo para pruebas.

- `sql/02_consultas_reportes.sql` — Bloques principales:
  - Consultas de referencia para listados y filtros.
  - Consultas agregadas para reportes (totales, agrupaciones, métricas).

- `.streamlit/secrets.toml.example` — Bloque:
  - Plantilla para almacenar `db_url` en el entorno local; nunca subir al repositorio.

<Inserta captura>

**Compatibilidad y conversión a Word**

- El archivo está escrito en Markdown simple para facilitar su conversión a Word.
- Recomendación: usar `pandoc` para convertir a `.docx` manteniendo formato y marcadores de imagen.

Ejemplo de comando para convertir a Word con `pandoc`:

```powershell
pandoc informe.md -o informe.docx
```

Si quieres que inserte encabezados específicos para Word (por ejemplo, estilos) o que genere directamente el `.docx`, puedo hacerlo aquí.

**7. Validaciones y seguridad**
- `validators.py` contiene validaciones servidor-side que evitan entradas inválidas (tipos, rangos, máximos).
- `db.py` usa consultas parametrizadas con `psycopg2` para evitar inyección SQL.
- Las credenciales nunca deben subirse al repositorio; usar `.streamlit/secrets.toml`.

<Inserta captura>

**8. Pruebas rápidas**
- Prueba de creación: crear 3 productos de prueba y verificar su aparición en el listado.
- Prueba de edición: modificar precio y verificar `updated_at` si el trigger lo actualiza.
- Prueba de eliminación: eliminar un producto y comprobar que ya no aparece.

<Inserta captura>

**9. Despliegue (resumen de pasos)**
- Opciones: Streamlit Cloud, Fly.io, Render, o desplegar en VPS con Docker.
- Recomendación rápida (Streamlit Cloud):
  1. Subir el repositorio a GitHub.
  2. Crear una app en Streamlit Cloud y vincular el repo.
  3. En la configuración de la app, añade las variables de entorno o carga el archivo `secrets.toml` con la cadena `db_url` (en la interfaz de Streamlit Cloud usar "Secrecies").
  4. Asegúrate de que la base de datos Supabase permite conexiones desde la ubicación de despliegue.

<Inserta captura>

**10. Mantenimiento y buenas prácticas**
- No dejar credenciales en repositorio.
- Mantener `requirements.txt` actualizado.
- Revisar y ejecutar `sql/02_consultas_reportes.sql` para consultas útiles y optimizaciones.
- Añadir pruebas unitarias para validadores y para las funciones de `db.py` si se abstraen.

**Apéndice: archivos de interés (revisar)**
- `app.py`
- `pages/1_Editar_producto.py`
- `db.py`
- `validators.py`
- `sql/01_schema.sql`
- `sql/02_consultas_reportes.sql`
- `.streamlit/secrets.toml.example`

Coloca las capturas en los marcadores `<Inserta captura>` correspondientes según la sección.

---

Informe generado a partir de `README.md`. Si quieres que incluya capturas de ejemplo, explicaciones más detalladas de cada función (por ejemplo, explicar `db.py` línea a línea) o un índice al inicio, dímelo y lo añado.