# language: es
@EP03 @US11
Característica: US11 - Alertar secciones sin componentes
  Como cotizador
  Quiero recibir una alerta cuando una sección esperada no tenga componentes
  Para reducir el riesgo de omitir componentes por error

  Antecedentes:
    Dado que el tablero "TAB-01 Bombas" tiene el siguiente contenido:
      | seccion      | componentes |
      | PLC          | 3           |
      | Alimentación | 2           |
      | Tablero      | 0           |
      | Cables       | 0           |

  @AT-US11-01
  Escenario: La alerta lista las secciones vacías al emitir
    Cuando el cotizador intenta emitir la cotización
    Entonces el sistema muestra una alerta con las secciones "Tablero" y "Cables"

  @AT-US11-02
  Escenario: Una sección marcada como "No aplica" deja de generar alerta
    Dado que marca la sección "Cables" como "No aplica"
    Cuando el cotizador intenta emitir la cotización
    Entonces el sistema muestra una alerta solo con la sección "Tablero"

  @AT-US11-03
  Escenario: La alerta es informativa y permite continuar
    Cuando el cotizador intenta emitir la cotización
    Y confirma que desea continuar pese a la alerta
    Entonces la cotización cambia al estado "Emitida"
