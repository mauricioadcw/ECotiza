# language: es
@NF @EP04 @US18
Característica: US18 - Garantizar la precisión de los cálculos (no funcional)
  Como jefe de cotizadores
  Quiero que los cálculos de costos, precios y totales sean exactos y consistentes
  Para confiar en los márgenes reportados

  @AT-US18-01
  Escenario: El redondeo se aplica solo al resultado final de cada línea
    Dado un ítem con lista 1000.00, descuento 20%, factor 1.15, margen 25% y cantidad 3
    Cuando el sistema calcula la línea
    Entonces la venta total de la línea es 3680.00
    Y no es 3680.01, que resultaría de redondear antes la venta unitaria

  @AT-US18-02
  Esquema del escenario: El resultado coincide con el valor de referencia
    Dado un ítem con lista <lista>, descuento <desc>%, factor <factor> y margen <margen>%
    Y cantidad <cant>
    Cuando el sistema calcula la línea
    Entonces el costo total es <costo_t> y la venta total es <venta_t>
    Y la diferencia con el resultado de referencia es 0.00

    Ejemplos:
      | lista    | desc | factor | margen | cant | costo_t  | venta_t  |
      | 1234.56  | 12.5 | 1.18   | 22     | 7    | 8922.78  | 11439.46 |
      | 86.40    | 5    | 1.25   | 18     | 12   | 1231.20  | 1501.46  |
      | 15750.00 | 30   | 1.08   | 15     | 2    | 23814.00 | 28016.47 |
      | 999.99   | 0    | 1.00   | 33     | 3    | 2999.97  | 4477.57  |

  @AT-US18-03
  Escenario: El conjunto de 30 casos de prueba no presenta diferencias
    Dado el conjunto de 30 casos de referencia construidos con cotizaciones reales
    Cuando el sistema calcula cada caso
    Entonces la diferencia con el resultado de referencia es 0.00 en los 30 casos

  @AT-US18-04
  Escenario: El total es idéntico en pantalla, reporte y documento
    Dado que la cotización "COT-0001" tiene un total de venta de 4653.33
    Cuando se consulta el total en pantalla, en el reporte de márgenes y en el documento
    Entonces los tres medios muestran exactamente 4653.33
