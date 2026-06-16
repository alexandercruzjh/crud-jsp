# CRUD de Alumnos en JSP

Este proyecto es una aplicación web simple hecha con JSP, JDBC y MySQL para administrar alumnos. Permite crear, listar, editar y eliminar registros desde una interfaz web básica.

## ¿Qué hace el proyecto?

La aplicación conecta con la base de datos `colegio` y trabaja sobre la tabla `alumnos`. Desde la página principal se puede entrar al listado de alumnos, agregar nuevos registros, editar los existentes y eliminarlos.

## Tecnologías usadas

- JSP para las vistas y la lógica del lado del servidor.
- JDBC para conectarse a MySQL.
- MySQL para guardar los datos.
- Tomcat como servidor web.

## Estructura del proyecto

- `index.jsp`: página principal.
- `model/`: contiene la lógica de conexión con la base de datos y las acciones CRUD.
- `pages/`: contiene los formularios visuales para agregar y editar alumnos.
- `database/alumnos.sql`: script para crear la base de datos y la tabla.

## Flujo de funcionamiento

1. El usuario entra en `index.jsp`.
2. Desde ahí accede al listado de alumnos.
3. En el listado puede abrir el formulario para agregar un alumno.
4. El formulario envía los datos a `model/guardar.jsp`.
5. Para editar, se abre `pages/editar.jsp`, que carga los datos actuales del alumno.
6. Al guardar cambios, la información va a `model/actualizar.jsp`.
7. Para borrar un alumno, se ejecuta `model/eliminar.jsp`.

## Base de datos

El archivo `database/alumnos.sql` crea la base de datos `colegio` y la tabla `alumnos` con esta estructura:

- `id`: identificador único, autoincremental.
- `nombres`: nombres del alumno.
- `apellidos`: apellidos del alumno.
- `edad`: edad del alumno.
- `carrera`: carrera o especialidad.

También inserta algunos registros de ejemplo para probar la aplicación.

## Conclusión

Este proyecto implementa un CRUD básico de alumnos con JSP y MySQL. Su estructura está separada en vistas y acciones de base de datos, lo que hace más fácil entender el flujo aunque siga usando una técnica antigua basada en scriptlets JSP.