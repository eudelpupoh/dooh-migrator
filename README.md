# dooh-migrator

Migraciones Flyway de la base de datos `dooh_admin`, en SQL plano. No es un proyecto Java: se ejecuta con la imagen oficial `flyway/flyway`, sin compilar nada.

```
sql/
  V1__init.sql ... V19__link_budget_action_campaign_consumption.sql
```

## Uso

Se lanza desde el `docker-compose.yml` de `admin`, como servicio `migrator`, automáticamente antes de `api` y `seeder`:

```sh
docker compose up -d        # migra y arranca la API
```

Otros comandos de Flyway:

```sh
docker compose run --rm migrator info
docker compose run --rm migrator validate
docker compose run --rm migrator repair
```

## Reglas

- **No renombrar ni editar** un fichero ya aplicado: Flyway valida el checksum contra `flyway_schema_history` y fallará.
- Ficheros nuevos: `V20__descripcion.sql`, `V21__...`, en orden creciente.
- La versión de Flyway está fijada en la imagen (`11.7.2-alpine`, la misma que gestionaba Spring Boot 3.5.16). No cambiar de versión sin probar `validate` contra una copia de la base real.
- Los finales de línea importan (checksum). Guardar los `.sql` en LF.
- `admin-api` ya no lleva Flyway: si no se han aplicado las migraciones, la API falla al arrancar por `ddl-auto: validate`.
