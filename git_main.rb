# 🛠️ Ejercicio A: Caso Práctico - El Guardián del Corte Final (Branch Protection)

# Escenario: Te han asignado como el Arquitecto de un nuevo microservicio crítico de Buk (el motor de cálculo de impuestos anuales). Acabas de inicializar el repositorio en GitHub y necesitas configurar las Reglas de Protección de Rama (Branch Protection Rules) para la rama main.

# No quieres que nadie (ni siquiera tú, por accidente) rompa las "Tres Reglas de Oro" que anotaste en tus apuntes.

# Tu Tarea:
# Basado en la teoría de los Pull Requests y la Integración Continua (CI), nombra y explica brevemente 3 reglas de protección específicas que activarías en la configuración de GitHub para la rama main.
# (Pista: Piensa en qué debe pasar obligatoriamente ANTES de que un código pueda ser fusionado en main).

#Respuestas:
#Primero el uso de ramas de funciones de corta duración, segundo nunca integrar código roto, tercero sincronizar y verificar antes de fusionar. 


#----------------------------
# 🎤 Ejercicio B: Desafío Técnico - Emergencia en la Sala de Proyección (The Broken Main)

# Escenario: Son las 11:00 AM del martes. Un líder técnico con permisos de Administrador entró en pánico por un bug menor, decidió saltarse todas las reglas de protección y forzó un git push directo a main con un "arreglo rápido".

# El resultado: El "arreglo" rompió todo. El sistema de CI (Integración Continua) se puso rojo, las pruebas fallaron y ahora main no es desplegable. El equipo entero está bloqueado porque nadie puede crear nuevas ramas a partir de un main roto.

# El líder técnico, asustado, te dice: "¡Perdón! Voy a ejecutar git reset --hard HEAD~1 y luego un git push --force a main para borrar mi commit defectuoso de la historia como si nunca hubiera existido."

# Tu Tarea:
# En tu rol de Lead Analyst, detenlo inmediatamente y explícale:

#     El concepto de inmutabilidad: ¿Por qué hacer un git push --force (reescribir o borrar la historia pública) en la rama main es un pecado capital que arruinará el entorno local de todos los demás desarrolladores del equipo?

#     La solución segura: ¿Qué comando de Git (que crea un nuevo commit para deshacer los cambios del commit anterior de forma segura) debería usar en su lugar para arreglar main respetando la historia oficial?

#Respuestas:
# 1. Nunca se debe eliminar nada directo desde el main, esto afectará de manera directa a todo el equipo de trabajo. A demás se verá afectado el despliegue del programa. 
# 2. git revert HEAD