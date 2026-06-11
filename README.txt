PRUEBA TÉCNICA SOFKA – EJERCICIO 2

AUTOMATIZACIÓN DE PRUEBAS API CON KARATE

Autor: Walter Emilio Cardona

Descripción

Se desarrolló una automatización de pruebas API utilizando Karate Framework para validar los servicios de registro y autenticación de usuarios de la plataforma Demoblaze.

Objetivo

Validar el correcto funcionamiento de los servicios expuestos por la API de Demoblaze mediante la ejecución automatizada de escenarios funcionales.

Herramientas utilizadas

- Karate Framework
- Maven
- Java 17
- Demoblaze API

Escenarios implementados

1. Crear nuevo usuario
   - Registro exitoso de un nuevo usuario.
   - Validación de respuesta HTTP.

2. Intentar crear usuario existente
   - Validación del mensaje de error cuando el usuario ya existe.

3. Login con usuario y contraseña correcta
   - Validación de autenticación exitosa.
   - Verificación de generación de token.

4. Login con usuario y contraseña incorrecta
   - Validación del mensaje de error por credenciales inválidas.

Estructura del proyecto

src
└── test
    ├── java
    │   └── demoblaze
    │       └── DemoblazeTest.java
    └── resources
        └── demoblaze
            └── demoblaze.feature

Ejecución

Desde la raíz del proyecto ejecutar:

mvn clean test

Reporte

Una vez finalizada la ejecución, Karate genera automáticamente el reporte HTML en:

target/karate-reports/

Resultados obtenidos

- 4 escenarios ejecutados.
- 4 escenarios exitosos.
- 0 escenarios fallidos.
- Validación exitosa de registro y autenticación.

Archivos entregados

- Código fuente Karate
- README.txt
- conclusiones.txt