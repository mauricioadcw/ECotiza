# language: es
@EP04 @US16
Característica: US16 - Aplicar descuento general al tablero
  Como vendedor
  Quiero aplicar un descuento general sobre el precio de venta de un tablero
  Para ajustar el precio durante la negociación sin modificar partida por partida

  Antecedentes:
    Dado que el tablero "TAB-01" tiene costo total 7500.00 y venta total 10000.00

  @AT-US16-01
  Esquema del escenario: Aplicar el descuento recalcula venta y margen
    Cuando el vendedor aplica un descuento general de <descuento>%
    Entonces la venta total pasa a ser <venta_final>
    Y el margen resultante es <margen>
    Y el sistema <advertencia> una advertencia de margen

    Ejemplos:
      | descuento | venta_final | margen | advertencia |
      | 0         | 10000.00    | 25.00% | no muestra  |
      | 10        | 9000.00     | 16.67% | no muestra  |
      | 25        | 7500.00     | 0.00%  | muestra     |
      | 30        | 7000.00     | -7.14% | muestra     |

  @AT-US16-02
  Esquema del escenario: Rechazar descuentos fuera del rango permitido
    Cuando el vendedor ingresa un descuento general de <descuento>%
    Entonces el sistema muestra "El descuento debe estar entre 0% y 100%"
    Y la venta total del tablero sigue siendo 10000.00

    Ejemplos:
      | descuento |
      | -5        |
      | 101       |

  @AT-US16-03
  Escenario: El descuento aplicado queda registrado
    Cuando el usuario "Mariana Salcedo" aplica un descuento general de 10%
    Entonces la cotización registra el descuento 10% con el usuario y la fecha
