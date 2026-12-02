# language: es
@NF @EP10 @US41
Característica: US41 - Proteger y aislar los datos de cada empresa (no funcional)
  Como jefe de cotizadores
  Quiero que la información de mi empresa esté protegida y aislada de otras empresas
  Para evitar la fuga de precios, costos y márgenes

  @AT-US41-01
  Esquema del escenario: Un usuario no accede a datos de otra empresa
    Dado que el usuario pertenece a la empresa "Empresa A"
    Cuando intenta abrir <recurso> de la empresa "Empresa B"
    Entonces el sistema responde "Acceso denegado" y no muestra datos

    Ejemplos:
      | recurso                |
      | un proyecto            |
      | una cotización         |
      | una lista de precios   |
      | un reporte de márgenes |

  @AT-US41-02
  Escenario: Las contraseñas se almacenan cifradas y la comunicación usa HTTPS
    Cuando se registra un usuario con la contraseña "Cotiza#2026"
    Entonces la base de datos almacena únicamente el hash de la contraseña
    Y toda comunicación usa HTTPS con TLS 1.2 o superior

  @AT-US41-03
  Escenario: La sesión expira por inactividad
    Dado que el usuario inició sesión
    Cuando permanece 30 minutos sin actividad
    Entonces la sesión expira y se solicita iniciar sesión nuevamente
