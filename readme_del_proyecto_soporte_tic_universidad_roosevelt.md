# SOPORTE TIC — Universidad Roosevelt

Sistema web integral de gestión de **Soporte Técnico TI**, **Requerimientos de Eventos**, **Licencias Institucionales Google Meet (Pool 100)** y **Parque Informático Multi-Sede (`SL01`, `SL02`, `SL03`)**.

## Estructura del Repositorio

* `index.html`: Aplicativo web SPA completo (Frontend con Tailwind CSS, SheetJS para lectura de Excel `.xlsx`/`.xls`, generación de constancias HTML/PNG y gestión integral).
* `soporte_tic_database.sql`: Script relacional completo para MySQL 8.0+ / MariaDB 10.5+ (`soporte_tic_uroosevelt`).
* `README.md`: Documentación de despliegue y credenciales.

## Despliegue en Servidor

1. **Base de datos:** Importar `soporte_tic_database.sql` en MySQL / MariaDB (`mysql -u root -p < soporte_tic_database.sql`).
2. **Servidor web:** Ubicar `index.html` en la carpeta pública de Apache (`/var/www/html/soporte-tic/`), Nginx (`/usr/share/nginx/html/soporte-tic/`) o IIS.

## Credenciales Iniciales

| Usuario | Contraseña | Rol | Sede |
| :--- | :--- | :--- | :--- |
| `admin` | `123` | Administrador TI | Todas (`SL01`, `SL02`, `SL03`) |
| `ruth` | `123` | Técnico TI | `SL01` |
| `sandro` | `123` | Técnico TI | `SL01` |
| `xioma` | `123` | Técnico TI | `SL01` |
| `carlos` | `123` | Técnico TI | `SL02` |