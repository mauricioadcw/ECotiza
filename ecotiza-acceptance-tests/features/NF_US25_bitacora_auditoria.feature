# language: es
@NF @EP06 @US25
Característica: US25 - Registrar bitácora de auditoría (no funcional)
  Como jefe de cotizadores
  Quiero que el sistema registre quién y cuándo modificó cada dato comercial
  Para contar con trazabilidad completa ante revisiones o reclamos

  @AT-US25-01
  Esquema del escenario: Registrar la modificación de datos auditados
    Cuando el usuario "Andrés Farfán" modifica <entidad>
    Entonces la bitácora registra usuario, fecha y hora y acción "modificar"
    Y registra los valores anterior y nuevo

    Ejemplos:
      | entidad                      |
      | una cotización               |
      | el margen de ganancia        |
      | el descuento de un proveedor |
      | un tipo de cambio            |
      | una lista de precios         |

  @AT-US25-02
  Esquema del escenario: Los registros de la bitácora no se pueden alterar
    Dado que existe un registro de bitácora
    Cuando un usuario intenta <accion> el registro desde la aplicación
    Entonces el sistema rechaza la operación

    Ejemplos:
      | accion   |
      | editar   |
      | eliminar |

  @AT-US25-03
  Escenario: Consultar la bitácora con filtros
    Dado que la bitácora contiene los registros:
      | usuario         | entidad    | fecha      |
      | Andrés Farfán   | margen     | 2026-11-02 |
      | Andrés Farfán   | cotización | 2026-11-03 |
      | Mariana Salcedo | cotización | 2026-11-03 |
    Cuando filtra por usuario "Andrés Farfán", entidad "cotización" y fecha "2026-11-03"
    Entonces la consulta devuelve 1 registro
