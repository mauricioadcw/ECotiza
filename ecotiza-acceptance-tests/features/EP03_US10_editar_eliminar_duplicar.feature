# language: es
@EP03 @US10
Característica: US10 - Editar, eliminar y duplicar ítems y tableros
  Como cotizador
  Quiero editar la cantidad de un ítem, eliminarlo o duplicar un tablero
  Para ajustar la cotización ante cambios del requerimiento sin rehacer el trabajo

  Antecedentes:
    Dado que el tablero "TAB-01 Bombas" en estado "Borrador" tiene margen 25%
    Y la sección "PLC" contiene los ítems:
      | part_number | cantidad | costo_unitario |
      | PLC-001     | 2        | 920.00         |
      | MOD-010     | 1        | 600.00         |

  @AT-US10-01
  Escenario: Editar la cantidad de un ítem recalcula los subtotales
    Cuando cambia la cantidad de "MOD-010" de 1 a 2
    Entonces la sección "PLC" muestra costo 3040.00 y venta 4053.33
    Y el tablero muestra costo 3040.00 y venta 4053.33

  @AT-US10-02
  Escenario: Eliminar un ítem recalcula los subtotales
    Cuando elimina el ítem "MOD-010"
    Entonces la sección "PLC" muestra costo 1840.00 y venta 2453.33

  @AT-US10-03
  Escenario: Duplicar un tablero copia secciones, ítems y parámetros
    Cuando duplica el tablero "TAB-01 Bombas"
    Entonces existe el tablero "Copia de TAB-01 Bombas"
    Y el tablero copiado contiene las mismas secciones, ítems y margen 25%

  @AT-US10-04
  Esquema del escenario: La eliminación de un tablero depende del estado de la cotización
    Dado que la cotización está en estado "<estado>"
    Cuando intenta eliminar el tablero "TAB-01 Bombas"
    Entonces el sistema <respuesta>

    Ejemplos:
      | estado   | respuesta                                                      |
      | Borrador | solicita confirmación y elimina el tablero al confirmar        |
      | Emitida  | impide la eliminación y muestra "La cotización ya fue emitida" |
