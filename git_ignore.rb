# 🛠️ Ejercicio A: Caso Práctico - El Proyecto Contaminado

# Escenario: Estás configurando el repositorio inicial para un nuevo microservicio de Node.js en Buk. Tienes la siguiente estructura de archivos y carpetas en tu proyecto local, y necesitas evitar que la basura y los secretos suban a GitHub.
# Plaintext

# /mi-microservicio
#   ├── package.json
#   ├── index.js
#   ├── node_modules/       <-- (Pesa 500MB, no debe subir)
#   ├── logs/
#   │   ├── error.log       <-- (No debe subir)
#   │   └── access.log      <-- (No debe subir)
#   ├── config/
#   │   ├── database.env    <-- (Secreto, no debe subir)
#   │   ├── api.env         <-- (Secreto, no debe subir)
#   │   └── template.env    <-- (Plantilla vacía para los devs nuevos, ¡ESTE SÍ DEBE SUBIR!)

# Tu Tarea:
# Escribe las líneas exactas que pondrías en tu archivo .gitignore para cumplir con los siguientes 3 requisitos de negocio, usando la sintaxis avanzada (comodines y excepciones) que estudiaste:

#     Ignorar la carpeta de dependencias completa.

#     Ignorar todos los archivos .log sin importar en qué carpeta estén.

#     Ignorar todos los archivos .env dentro de la carpeta config/, excepto el archivo template.env, que sí debe ser rastreado por Git.

# Respuesta:

node_modules/
*.log
config/*.env
!template.env

#-----------------------
# 🎤 Ejercicio B: Desafío Técnico - El Secreto Expuesto

# Escenario: Un desarrollador Junior te llama por Slack en estado de pánico. Ayer por la tarde, accidentalmente hizo git add . y git commit incluyendo un archivo llamado claves_produccion.json, y lo subió (push) a GitHub.

# Hoy en la mañana leyó tu documentación, abrió el archivo .gitignore de su proyecto, y agregó la línea claves_produccion.json. Sin embargo, al modificar el archivo localmente para hacer unas pruebas y correr git status, Git le responde:

# modified: claves_produccion.json

# El Junior te dice: "¡No entiendo! ¡Ya lo puse en el .gitignore! ¿Por qué Git sigue detectando mis cambios en el archivo? ¡Tengo miedo de hacer otro commit y empeorar las cosas!"

# Tu Tarea:
# Como su mentor, respóndele:

#     Explica técnicamente por qué Git está ignorando la regla del .gitignore en este caso específico.

#     Escribe el comando exacto que el Junior debe ejecutar en su terminal para que Git suelte el archivo, comience a respetar el .gitignore, pero sin que el archivo se borre de su computadora física.

# Respuestas:
# 1. Esto sucedió debido a que el archivo fue subido ya a github, añadió muy tarde claves_produccion.json al .gitignore. Git seguirá haciendole el seguimiento al archivo hasta que le de la orden que no lo haga. 
# 2. git rm --cached claves_produccion.json al usar este comando el proximo commit que se realice no tendrá en cuenta ese archivo.