# 🛠️ Ejercicio A: Caso Práctico - El Cambio de Contexto (Context Switching)

# Escenario: Estás trabajando en la rama feature/calculo-aguinaldo. Llevas 3 horas programando, tienes 5 archivos modificados, pero el código está a medias y no compila. Aún no quieres hacer un commit porque ensuciaría el historial con código roto.
# De repente, te avisan de un bug crítico en Producción. Tienes que ir a la rama main de inmediato para revisarlo.

# Tu Tarea:
# Escribe la secuencia exacta de comandos (usando el estándar moderno moderno git switch donde aplique) para:

#     Guardar tu trabajo a medias de forma segura sin hacer commit.

#     Moverte a la rama main.

#     Crear y saltar inmediatamente a una nueva rama llamada hotfix/bug-urgente.

#     (Imagina que aquí arreglas el bug y lo subes). Ahora, vuelve a tu rama original feature/calculo-aguinaldo.

#     Restaura tu trabajo a medias exactamente como lo dejaste para seguir programando.


git stash 
git switch -c hotfix/bug-urgente 
(aquí arreglé el problema y lo subí) 
git stash apply

#-------------------------------------------------------
# 🎤 Ejercicio B: Desafío Técnico - El Limbo del Código (Detached HEAD)

# Escenario: Un desarrollador Junior quería revisar cómo funcionaba el módulo de "Liquidaciones" el mes pasado. Buscó el hash del commit antiguo y ejecutó git checkout 9f8a7b6.
# Git le mostró una advertencia sobre un "Detached HEAD" (HEAD separado), pero el Junior la ignoró.

# Estando ahí, encontró el código que buscaba, pero se emocionó, empezó a programar una nueva mejora y ejecutó un git commit exitoso. Ahora, al hacer git status, se da cuenta de que no está en ninguna rama. Entra en pánico: "¡Si me muevo a main ahora, mis cambios quedarán flotando en la nada y los perderé! ¿Qué hago?"

# Tu Tarea:
# Como su mentor, tranquilízalo y explícale:

#     Brevemente, ¿qué significa físicamente estar en un estado "Detached HEAD" respecto a dónde apunta el puntero HEAD?

#     ¿Qué comando exacto le darías para que ejecute ahora mismo, antes de moverse a ningún lado, que le permita "atrapar" ese commit flotante y convertirlo en una rama normal y segura llamada feature/mejora-antigua?

# Respuestas:
# 1. Básicamente apuntó a un commit especifico y no a una rama, por ende el HEAD se puede decir que fisicamente "no está en ningún lado". 
# 2.
git stash 
git switch -c feature/mejora-antigua
git stash apply