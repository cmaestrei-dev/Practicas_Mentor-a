# 🛠️ Ejercicio A: Caso Práctico - Integración de Reloj Control

# Escenario: Estamos construyendo el endpoint POST /api/v1/attendances para que los dispositivos físicos de "reloj control" (biométricos) de las empresas envíen las marcas de entrada y salida de los trabajadores a Buk en tiempo real.

# Tu Tarea:
# Indica qué Código de Estado HTTP exacto y qué Estructura de JSON (Body) devolverías en cada uno de los siguientes tres escenarios distintos:

#     Escenario 1: El reloj biométrico envía el JSON perfectamente formado y el registro de asistencia se guarda exitosamente en nuestra base de datos.

#     Escenario 2: El reloj biométrico envía la petición, pero por un error de configuración del hardware, el JSON no incluye el campo obligatorio employee_rut.

#     Escenario 3: La petición viene con todos los datos correctos y el token de autenticación (api_key) es válido (sabemos quién es el cliente). Sin embargo, esa empresa tiene una deuda impaga y su acceso a la escritura de nuevos datos ha sido bloqueado temporalmente por el sistema.


#Escenario 1:
// HTTP 201 Created
{
  "success": true,
  "data": {
    "employee_id": "12345",
    "timestamp": "2026-02-23T08:01:12",
    "type": "check_in",
    "device_id": "reloj_01"
  }
}

#Escenario 2:
// HTTP 400 Bad Request
{
  "error": {
    "code": "MissingRequiredParameter",
    "message": "The request is missing a required parameter.",
    "target": "employee_rut",
    "innererror": {
      "code": "NameBlankError",
      "db_reference": "IDX_USR_001"
    }
  }
}

#Escenario 3:
// HTTP 403 Forbidden
{
  "error": {
    "code": "AccessTemporarilyBlocked",
    "message": "You do not have permissions for that resource.",
  }
}



-------------------------------------------------------------------------

# 🎤 Ejercicio B: Desafío Técnico - El "Pecado" en Producción

# Escenario: Estás revisando un nuevo microservicio creado por un desarrollador Junior para la generación masiva de liquidaciones de sueldo en PDF. El endpoint POST /api/v1/payrolls/generate_pdfs actualmente responde de la siguiente manera cuando el servidor de base de datos sufre una caída temporal (timeout):

# Respuesta del servidor:
# HTTP

# HTTP/1.1 200 OK
# Content-Type: application/json

# {
#   "success": false,
#   "error_code": "DB_TIMEOUT",
#   "message": "Fallo al generar PDFs: No se pudo conectar a la base de datos."
# }

# Tu Tarea:
# Responde a las siguientes preguntas como si estuvieras explicándoselo al desarrollador Junior en una sesión de mentoría:

#     Basado en tu investigación sobre "El Pecado del 200 OK", explica dos consecuencias graves que esta respuesta exacta traerá a nuestros equipos de Infraestructura (DevOps) y a los clientes que consumen la API.

#     ¿Qué código HTTP específico debería devolver este endpoint en este escenario de "DB Timeout" y por qué?

#     Explica conceptualmente la diferencia entre devolver un error de la familia 4xx versus uno de la familia 5xx en términos de "de quién es la culpa" y cómo afecta a nuestros acuerdos de nivel de servicio (SLA).

#Respuesta 1: Debido a que los codigos HTTP están estandarizados al utilizar el 200 OK pese a haber un error claro afecta a nivel de testing debido a que los scripts están diseñados de tal forma que solo detecten errores de la familia 500 o 400, esto significa que este error en especifico pasaría desapercibido y no se tomarían las acciones necesarias para solucionarlo, lo que a su vez afectaría a los clientes que consumen la API ya que no recibirían los PDFs generados y no sabrían el motivo del fallo.
#Respuesta 2: Debería devolver el 500 Internal Server Error ya que este codigo es utilizado para indicar que el servidor ha encontrado una situación que no sabe cómo manejar, lo que es el caso de un timeout en la base de datos.
#Respuesta 3: Los errores de la familia 400 indican que el usuario realizó alguna solicitud incorrecta al sistema, los errores de la familia 500 indican que el sevidor o sistema tuvo algún inconveniente para realizar la solicitud que le pidió el usuario. Solo los errores ocasionados por el servidor (familia 500) afectarían a nuestros acuerdos de nivel de servicio (SLA) ya que indican que el problema está en nuestro sistema y no en la solicitud del usuario, lo que significa que es nuestra responsabilidad solucionar el problema para cumplir con los SLA establecidos.
