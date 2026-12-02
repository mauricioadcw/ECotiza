# language: es
@EP03 @US07
Característica: US07 - Crear tablero dentro de un proyecto
  Como cotizador
  Quiero crear uno o varios tableros dentro de un proyecto
  Para cotizar cada tablero de forma independiente dentro de la misma oferta

  Antecedentes:
    Dado que el cotizador "Andrés Farfán" inició sesión
    Y existe el proyecto "PRY-0001" en estado "Borrador"

  @AT-US07-01
  Escenario: Crear un tablero con datos válidos
    Cuando crea el tablero "Tablero de bombas" con 2 unidades
    Entonces el tablero queda asociado al proyecto "PRY-0001"
    Y el tablero contiene las secciones "PLC", "Alimentación", "Tablero" y "Cables"
    Y todas las secciones del tablero están sin componentes

  @AT-US07-02
  Esquema del escenario: Rechazar tableros con datos inválidos
    Cuando intenta crear el tablero "<nombre>" con <unidades> unidades
    Entonces el sistema muestra el mensaje "<mensaje>"
    Y no se crea el tablero

    Ejemplos:
      | nombre            | unidades | mensaje                                  |
      |                   | 1        | El nombre del tablero es obligatorio     |
      | Tablero de bombas | 0        | La cantidad debe ser un entero mayor a 0 |
      | Tablero de bombas | -2       | La cantidad debe ser un entero mayor a 0 |
      | Tablero de bombas | 1.5      | La cantidad debe ser un entero mayor a 0 |

  @AT-US07-03
  Escenario: Los tableros de un proyecto mantienen subtotales independientes
    Dado que el proyecto "PRY-0001" tiene los siguientes tableros:
      | tablero            | unidades | subtotal_venta |
      | TAB-01 Bombas      | 2        | 3853.33        |
      | TAB-02 Ventilación | 1        | 1200.00        |
    Cuando el cotizador modifica un ítem del tablero "TAB-01 Bombas"
    Entonces el subtotal del tablero "TAB-02 Ventilación" sigue siendo 1200.00
