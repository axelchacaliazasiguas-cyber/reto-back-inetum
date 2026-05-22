# karate-serverest-challenge

Estructura base del proyecto para pruebas con Karate sobre Serverest.

## Estructura

- `src/test/java/examples/`
  - `users/`
    - `helpers/data-generator.js`
    - `schemas/user-schema.json`
    - `users.feature`
    - `UsersTest.java`
  - `karate-config.js`
  - `logback-test.xml`
- `pom.xml`
- `README.md`

## Ejecutar pruebas

1. `mvn test`

## Notas

- Ajusta `baseUrl` en `src/test/java/examples/karate-config.js` según tu entorno.
- Agrega más escenarios de feature y esquemas JSON según sea necesario.
