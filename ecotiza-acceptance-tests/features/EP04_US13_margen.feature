# language: es
@EP04 @US13
Característica: US13 - Configurar margen de ganancia
  Como jefe de cotizadores
  Quiero definir un margen global y ajustarlo por tablero
  Para calcular el precio de venta alineado con la política comercial

  Antecedentes:
    Dado que el margen global de la empresa es 25%
    Y el tablero "TAB-01" contiene un ítem con costo unitario 920.00

  @AT-US13-01
  Escenario: Un tablero sin margen propio hereda el margen global
    Cuando el cotizador no especifica margen para "TAB-01"
    Entonces el ítem muestra el precio de venta unitario 1226.67

  @AT-US13-02
  Escenario: El margen del tablero prevalece sobre el global
    Cuando el jefe de cotizadores define 30% como margen de "TAB-01"
    Entonces el ítem muestra el precio de venta unitario 1314.29

  @AT-US13-03
  Esquema del escenario: Validar el rango del margen
    Cuando registra el margen <margen>%
    Entonces el sistema <resultado>

    Ejemplos:
      | margen | resultado                                     |
      | 0      | guarda el margen                              |
      | 99     | guarda el margen                              |
      | -1     | muestra "El margen debe estar entre 0% y 99%" |
      | 100    | muestra "El margen debe estar entre 0% y 99%" |

  @AT-US13-04
  Escenario: Cada cambio de margen queda registrado
    Cuando el usuario "Andrés Farfán" cambia el margen global de 25% a 30%
    Entonces se registra el cambio con:
      | usuario       | valor_anterior | valor_nuevo | fecha_hora |
      | Andrés Farfán | 25%            | 30%         | actual     |
