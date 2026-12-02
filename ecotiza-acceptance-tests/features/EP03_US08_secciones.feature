# language: es
@EP03 @US08
Característica: US08 - Organizar el tablero por secciones
  Como cotizador
  Quiero organizar los componentes de un tablero en secciones
  Para armar la cotización de forma ordenada y no omitir componentes

  Antecedentes:
    Dado que el tablero "TAB-01 Bombas" tiene las secciones base
      | orden | seccion      |
      | 1     | PLC          |
      | 2     | Alimentación |
      | 3     | Tablero      |
      | 4     | Cables       |

  @AT-US08-01
  Escenario: Crear una sección personalizada
    Cuando agrega la sección "Comunicaciones"
    Entonces la sección "Comunicaciones" aparece en la posición 5 del tablero

  @AT-US08-02
  Escenario: Reordenar y renombrar secciones
    Cuando mueve la sección "Cables" por encima de la sección "Tablero"
    Y renombra la sección "Alimentación" como "Alimentación 24 VDC"
    Entonces las secciones se muestran en el orden:
      | orden | seccion             |
      | 1     | PLC                 |
      | 2     | Alimentación 24 VDC |
      | 3     | Cables              |
      | 4     | Tablero             |

  @AT-US08-03
  Escenario: Eliminar una sección sin componentes
    Dado que la sección "Cables" no tiene componentes
    Cuando elimina la sección "Cables"
    Entonces la sección "Cables" ya no aparece en el tablero

  @AT-US08-04
  Esquema del escenario: Eliminar una sección con componentes exige confirmación
    Dado que la sección "PLC" contiene 2 componentes
    Cuando elimina la sección "PLC"
    Y el usuario <respuesta> la eliminación de los componentes
    Entonces <resultado>

    Ejemplos:
      | respuesta | resultado                                             |
      | confirma  | la sección "PLC" y sus 2 componentes dejan de existir |
      | cancela   | la sección "PLC" conserva sus 2 componentes           |

  @AT-US08-05
  Escenario: Cada componente se muestra agrupado bajo una única sección
    Dado que el tablero tiene los componentes:
      | seccion      | part_number |
      | PLC          | PLC-001     |
      | Alimentación | FUE-024     |
    Cuando el cotizador abre el tablero
    Entonces "PLC-001" aparece únicamente bajo la sección "PLC"
    Y "FUE-024" aparece únicamente bajo la sección "Alimentación"
