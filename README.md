# Prueba técnica - Mellow

## Instrucción para correr el proyecto
- Instalar la ultima versión de flutter, actualmente (**` 3.35.7 `**)
    **` Nota: De preferencia usar FVM da mejor control de versiones  `**
- Correr los siguientes comandos en terminal:
    - flutter doctor (**` Revisar que tengamos instalado todo correctamente `**)
    - flutter clean (**` Limpiamos el proyecto para evitar errores `**)
    - flutter pub get (**` Actualizamos librerias `**)
    - flutter run (**` Con este comando correremos el proyecto desde terminal `**)

## Usuario valido login
- Usuario: valid@gmail.com
- Contraseña: 1234

## NOTA
- En las apis relacionadas al CRUD de usuarios, se implemento un error que se lanza aleatorio


## Detalles prueba tecnica
Ejercicios Frontend - Móvil

Se debe crear una aplicación móvil utilizando el framework de Flutter o React Native
(Typescript) que permita la administración básica de usuarios. La aplicación se debe
considerar “Production Ready”, con la premisa que varios colaboradores trabajarán
simultáneamente en el proyecto.

Esta aplicación debe contar con un sistema de autenticación. Donde únicamente
debe de tener la capacidad de iniciar sesión con correo y contraseña. Este inicio de
sesión, se debe simular que hace una petición a un proveedor como Firebase Auth,
Amazon Cognito, Auth0, Supabase, etc. (NO se debe integrar estos servicios). Se
debe asumir que al iniciar sesión mediante el SDK del proveedor, este expone un
método para obtener el “access token”, el cual será necesario usarse para
autenticar todas las operaciones de la administración de los usuarios, descritas a
continuación.

El proyecto debe permitir realizar operaciones CRUD, simulando llamadas HTTP a
una REST API, pero de forma local, dentro del proyecto. Tomando en cuenta que se
tiene una lista de Usuarios (id, name, age, created_at y updated_at)
predefinida/hardcoded (simulando la base de datos) y en cada respuesta de las
peticiones se deberá asignar un estatus HTTP (solicitud procesada correctamente o
errores). Estas solicitudes CRUD tienen impacto en la lista de usuarios mencionada,
la cual solo vivirá en memoria.

Restricciones/Criterios de aceptación:
● Se debe soportar iOS y Android únicamente.
● Indique cómo poder correr su proyecto de forma local dentro de un
README.MD.
● Entregue los ejercicios mediante un link a un repositorio remoto (puede ser
cualquier proveedor, pero asegurarse que sea público).

● No es necesario utilizar estilos para el frontend o un diseño elaborado. NO se
evalúa este aspecto. Mientras sea suficientemente clara la funcionalidad es
suficiente.
● Puede usar cualquier librería no especificada para la realización de los
ejercicios.
● Si hay algún ejercicio/funcionalidad que no se implemente, indicar el porqué.