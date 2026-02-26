# 🛠️ Ejercicio A: Caso Práctico - Refactorización del Módulo de Vacaciones

# Escenario: Estamos auditando un microservicio antiguo (legacy) que gestiona las solicitudes de vacaciones (Time-off requests) de los trabajadores. El desarrollador original no conocía los estándares REST y dejó los siguientes endpoints que actualmente funcionan, pero son una pesadilla de mantener:

#     GET /api/v1/getAllTimeOffRequestsByEmployee?employee_id=89 (Trae todas las vacaciones del empleado 89)

#     POST /api/v1/createNewVacationRequest (Crea una nueva solicitud)

#     POST /api/v1/updateVacationStatus/456 (Cambia el estado de la solicitud 456 a "Aprobada")

#     POST /api/v1/deleteVacation/456 (Elimina la solicitud 456)

# Tu Tarea:
# Reescribe estos 4 endpoints aplicando estrictamente la filosofía REST (sustantivos en plural, métodos HTTP correctos y uso adecuado de la jerarquía de URLs).

# Pista para el #1: Piensa en la relación jerárquica. Las vacaciones le pertenecen a un empleado específico.

#Respuestas:
#GET /api/v1/employees/89/vacations 
#POST /api/v1/employees/89/vacations
#PATCH /api/v1/employees/89/vacations/456/status
#DELETE /api/v1/employees/89/vacations/456

--------------------------------------------------------------------------

# 🎤 Ejercicio B: Desafío Técnico - El Directorio de Empleados

# Escenario: Estás en una entrevista técnica para el rol de Software Analyst en nuestro equipo de Integraciones. Te plantean el siguiente requerimiento:

# "Necesitamos que los administradores de RRHH puedan buscar empleados en el sistema. Tienen que poder filtrar por el ID del departamento (department_id), por el estado del trabajador (active=true o false), y necesitamos que la respuesta esté paginada (ej. página 2, límite de 50 por página) porque algunas empresas tienen más de 10,000 colaboradores. Además, esta petición solo puede hacerla un usuario autenticado."

# Tu Tarea:
# Responde a las siguientes preguntas del entrevistador:

#     Diseño de la URL: Escribe la ruta completa exacta (Path y Query Params) que diseñarías para realizar esta búsqueda específica.

#     Arquitectura de Parámetros: Un candidato anterior sugirió enviar todos estos filtros de búsqueda (department_id, active, page) dentro del Request Body usando un método POST para "que la URL no se vea tan fea". Explícale técnica y arquitectónicamente por qué hacer esto para una búsqueda rompe los principios REST.

#     Seguridad: ¿En qué parte exacta de la petición HTTP enviarías el token de seguridad del usuario autenticado y por qué?

# Instrucciones: Analiza bien la semántica de las URLs y la naturaleza de cada tipo de parámetro (Path, Query, Body, Headers). Tómate tu tiempo y envíame tus respuestas. ¡Éxito!


#Respuesta 1:
#GET /api/v1/employees?$filter=departmentId eq 123 and active eq true&$orderBy=name&$skip=50&$top=50
#Respuesta 2: Primero que todo rompe la regla de usar el verbo HTTP correcto (POST para creación y GET para lectura). Segundo REST busca a demás de estandarizar las URL también que sean comprensibles hasta para los usuarios finales, de tal manera que si enviaramos los filtros por medio del header esto no sería tan intuitivo para los usuarios finales, además de que no es una práctica común en REST.
#Respuesta 3: Lo correcto para enviar el token sería por medio del Header ya que este se utiliza para metadatos que no forman parte del recurso en sí, sino del contexto de la comunicación o la seguridad. Y en este caso el token debe ir en la sección de Authorization del Header.
