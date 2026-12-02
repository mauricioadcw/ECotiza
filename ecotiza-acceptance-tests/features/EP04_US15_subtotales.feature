# language: es
@EP04 @US15
Característica: US15 - Visualizar subtotales por sección y por tablero
  Como cotizador
  Quiero ver subtotales de costo y venta actualizados en tiempo real
  Para conocer el valor de la oferta sin sumar manualmente

  Antecedentes:
    Dado que el tablero "TAB-01" en PEN tiene margen 25% y los ítems:
      | seccion      | part_number | cantidad | costo_unitario |
      | PLC          | PLC-001     | 2        | 920.00         |
      | PLC          | MOD-010     | 1        | 600.00         |
      | Alimentación | FUE-024     | 3        | 100.00         |
      | Alimentación | BRK-016     | 1        | 150.00         |

  @AT-US15-01
  Escenario: Subtotales por sección y total del tablero
    Cuando el cotizador abre el tablero "TAB-01"
    Entonces el sistema muestra los subtotales:
      | nivel                | costo   | venta   | margen |
      | Sección PLC          | 2440.00 | 3253.33 | 25.00% |
      | Sección Alimentación | 450.00  | 600.00  | 25.00% |
      | Tablero TAB-01       | 2890.00 | 3853.33 | 25.00% |

  @AT-US15-02
  Escenario: Los subtotales se actualizan al modificar un ítem
    Cuando cambia la cantidad de "MOD-010" de 1 a 2
    Entonces la sección "PLC" muestra costo 3040.00 y venta 4053.33
    Y el tablero muestra costo 3490.00, venta 4653.33 y margen 25.00%

  @AT-US15-03
  Escenario: Los montos se muestran con dos decimales y la moneda de la cotización
    Cuando el cotizador abre el tablero "TAB-01"
    Entonces todos los montos se muestran con dos decimales en "PEN"
