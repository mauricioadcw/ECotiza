# language: es
@EP04 @US14
Característica: US14 - Calcular costo y venta por ítem
  Como cotizador
  Quiero que el sistema calcule el costo y la venta de cada ítem
  Para eliminar la verificación manual de fórmulas

  Fórmulas aplicadas:
    costo_unitario = precio_lista x (1 - descuento) x factor_importacion
    venta_unitaria = costo_unitario / (1 - margen)

  @AT-US14-01
  Esquema del escenario: Calcular costo y venta de un ítem
    Dado un ítem con precio de lista <lista>, descuento <desc>%, factor <factor>
    Y un margen de <margen>% y cantidad <cant>
    Cuando el cotizador agrega el ítem a la sección
    Entonces el costo unitario es <costo_u> y la venta unitaria es <venta_u>
    Y el costo total es <costo_t> y la venta total es <venta_t>

    Ejemplos:
      | lista   | desc | factor | margen | cant | costo_u | venta_u | costo_t | venta_t |
      | 1000.00 | 20   | 1.15   | 25     | 3    | 920.00  | 1226.67 | 2760.00 | 3680.00 |
      | 500.00  | 10   | 1.10   | 30     | 2    | 495.00  | 707.14  | 990.00  | 1414.29 |
      | 2500.00 | 35   | 1.20   | 20     | 1    | 1950.00 | 2437.50 | 1950.00 | 2437.50 |
      | 80.00   | 0    | 1.00   | 40     | 10   | 80.00   | 133.33  | 800.00  | 1333.33 |

  @AT-US14-02
  Escenario: Los valores se actualizan al modificar la cantidad
    Dado un ítem agregado con costo unitario 920.00 y venta unitaria 1226.67
    Cuando cambia la cantidad de 1 a 3
    Entonces el costo total se actualiza de inmediato a 2760.00
    Y la venta total se actualiza de inmediato a 3680.00

  @AT-US14-03
  Esquema del escenario: No calcular si falta un parámetro
    Dado que no está configurado "<parametro>"
    Cuando el cotizador agrega un ítem a la sección
    Entonces el ítem queda sin calcular
    Y el sistema señala "Falta configurar: <parametro>"

    Ejemplos:
      | parametro               |
      | descuento del proveedor |
      | factor de importación   |
      | margen de ganancia      |
