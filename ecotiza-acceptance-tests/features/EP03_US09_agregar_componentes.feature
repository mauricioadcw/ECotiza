# language: es
@EP03 @US09
Característica: US09 - Agregar componentes a una sección
  Como cotizador
  Quiero agregar a una sección los componentes que obtengo del catálogo
  Para armar la lista de equipos sin digitar precios ni descripciones

  Antecedentes:
    Dado que el cotizador está editando la sección "PLC" del tablero "TAB-01"
    Y el catálogo contiene el producto:
      | marca   | part_number | descripcion          | proveedor   | moneda | lista   |
      | Marca A | PLC-001     | CPU compacta 14E/10S | Proveedor 1 | PEN    | 1000.00 |

  @AT-US09-01
  Escenario: Agregar un componente del buscador con una cantidad válida
    Cuando busca "PLC-001" y lo agrega con cantidad 2
    Entonces la sección "PLC" muestra una línea con:
      | marca   | part_number | descripcion          | cantidad | precio_lista |
      | Marca A | PLC-001     | CPU compacta 14E/10S | 2        | 1000.00      |

  @AT-US09-02
  Esquema del escenario: Rechazar cantidades inválidas
    Cuando intenta agregar "PLC-001" con cantidad "<cantidad>"
    Entonces el sistema muestra "La cantidad debe ser un entero mayor que cero"
    Y la sección "PLC" no agrega ningún ítem

    Ejemplos:
      | cantidad |
      | 0        |
      | -3       |
      | 1.5      |
      | abc      |

  @AT-US09-03
  Esquema del escenario: Un componente repetido ofrece sumar la cantidad
    Dado que la sección "PLC" ya contiene "PLC-001" con cantidad 2
    Cuando agrega nuevamente "PLC-001" con cantidad 3
    Y el usuario elige "<opcion>"
    Entonces la sección "PLC" muestra una sola línea de "PLC-001" con cantidad <final>

    Ejemplos:
      | opcion         | final |
      | Sumar cantidad | 5     |
      | Cancelar       | 2     |
