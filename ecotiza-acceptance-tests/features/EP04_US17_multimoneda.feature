# language: es
@EP04 @US17
Característica: US17 - Gestionar tipos de cambio y multimoneda
  Como cotizador
  Quiero que el sistema convierta los precios de lista a la moneda de la cotización
  Para cotizar en la moneda que solicita el cliente sin conversiones manuales

  Antecedentes:
    Dado que el jefe de cotizadores registró los tipos de cambio vigentes:
      | origen | destino | tipo_cambio | vigencia_desde |
      | USD    | PEN     | 3.75        | 2026-11-01     |
      | EUR    | PEN     | 4.10        | 2026-11-01     |

  @AT-US17-01
  Esquema del escenario: Convertir el precio de lista a la moneda de la cotización
    Dado una cotización en <moneda_cotizacion>
    Cuando agrega un ítem con precio de lista <lista> en <moneda_lista>
    Entonces el precio de lista convertido es <convertido>

    Ejemplos:
      | moneda_cotizacion | lista   | moneda_lista | convertido |
      | PEN               | 1000.00 | USD          | 3750.00    |
      | PEN               | 200.00  | EUR          | 820.00     |
      | PEN               | 500.00  | PEN          | 500.00     |
      | USD               | 750.00  | PEN          | 200.00     |

  @AT-US17-02
  Escenario: La cotización conserva el tipo de cambio con el que fue creada
    Dado que la cotización "COT-0001" se creó con tipo de cambio USD-PEN 3.75
    Cuando el jefe de cotizadores registra el nuevo tipo de cambio USD-PEN 3.80
    Entonces "COT-0001" sigue mostrando el tipo de cambio 3.75
    Y una cotización nueva convierte 1000.00 USD a 3800.00 PEN

  @AT-US17-03
  Escenario: Los totales muestran la moneda y el tipo de cambio utilizados
    Cuando el cotizador abre la cotización "COT-0001" en PEN
    Entonces los totales se expresan en "PEN"
    Y se muestra el tipo de cambio utilizado
