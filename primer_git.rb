# 🛠️ Ejercicio A: Caso Práctico - El Cirujano del Código (Staging Area)

# Escenario: Estás trabajando en tu entorno local (Working Directory) desarrollando una nueva funcionalidad gigantesca: un nuevo módulo de evaluación de desempeño. Has modificado 15 archivos y el código aún está a medias (si lo ejecutas, da error).
# De repente, tu líder técnico te llama urgente: "¡Hay un error ortográfico crítico en la vista principal de la nómina que está en producción! Dice 'Salario Bruto' en lugar de 'Salario Neto'. ¡Arréglalo ya!".

# Vas al archivo payroll_view.html, cambias esa única palabra y guardas el archivo. Ahora, en tu Working Directory tienes 16 archivos modificados: 15 rotos de tu funcionalidad a medias y 1 perfecto con el arreglo urgente.

# Tu Tarea:
# Basado en tu conocimiento del Staging Area (la selectividad), explica paso a paso cómo harías para enviar únicamente el arreglo ortográfico al repositorio local (crear el commit) sin incluir accidentalmente los otros 15 archivos rotos. Nombra los comandos básicos que usarías.

#Respuesta:
# git add payroll_view.html 
# git commit -m "Modificated ortographic error"
# git push

#-------------------------------------------------------

# 🎤 Ejercicio B: Desafío Técnico - El PR Bloqueado (Merge Conflict)

# Escenario: Estás mentoreando a un desarrollador Junior. Él creó una rama llamada feature/exportar-excel a partir de main el lunes. Durante la semana, modificó las líneas 10 a 20 del archivo reportes.rb para agregar la lógica del Excel.

# Hoy viernes, intenta hacer un Pull Request (PR) hacia main en GitHub. Sin embargo, GitHub le muestra un botón rojo gigante que dice: "Cannot automatically merge" (No se puede fusionar automáticamente).

# El Junior está asustado y te dice: "¡Pero si mi código funciona perfecto en mi máquina! ¿Por qué GitHub no me deja hacer el merge si yo no toqué nada más?"

# Investigas un poco y descubres que, el miércoles, otro equipo fusionó en main un código que modificaba las líneas 12 a 15 de ese mismo archivo reportes.rb para arreglar un bug de seguridad.

# Tu Tarea:
# En tu rol de analista y mentor, respóndele al Junior:

#     Explícale conceptualmente qué es un Merge Conflict y por qué ocurrió en este caso específico (¿qué intenta hacer Git y por qué se rindió?).

#     Explícale que el Pull Request está en la nube, pero el problema debe resolverse en su máquina. ¿Cuáles son los pasos lógicos/conceptuales que debe seguir en su entorno local para resolver este conflicto y actualizar su PR?

#Respuestas:
#1. Debido a que el mismo archivo fue modificado por dos desarrolladores en la misma parte del código git no puede decidir cual rama utilizar para generar el merge por ello el conflicto que se generó.
#2. Lo correcto es que antes de realizar estas modificaciones en su maquina local, el desarrollador debió haber hecho un pull para traer los cambios realizados por el otro desarrollador y así evitar el conflicto.