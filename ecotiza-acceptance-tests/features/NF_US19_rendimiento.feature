# language: es
@NF @EP04 @US19
Característica: US19 - Recalcular cotizaciones con rapidez (no funcional)
  Como cotizador
  Quiero que el sistema recalcule la cotización de forma inmediata
  Para mantener fluido mi trabajo aun con tableros extensos

  @AT-US19-01
  Escenario: Recalcular un tablero grande tras modificar un ítem
    Dado un tablero con 300 ítems
    Cuando el cotizador modifica la cantidad de un ítem
    Entonces los subtotales y totales se recalculan en menos de 2 segundos

  @AT-US19-02
  Escenario: Cargar la pantalla de cotización con usuarios concurrentes
    Dado que 20 usuarios están conectados de forma concurrente
    Cuando cada usuario abre la pantalla de cotización de un tablero de 300 ítems
    Entonces la pantalla carga en menos de 3 segundos para cada usuario

  @AT-US19-03
  Escenario: Mostrar progreso si el recálculo es lento
    Dado que el recálculo de un tablero tarda más de 5 segundos
    Cuando el cotizador espera el resultado
    Entonces el sistema muestra un indicador de progreso hasta que finaliza
