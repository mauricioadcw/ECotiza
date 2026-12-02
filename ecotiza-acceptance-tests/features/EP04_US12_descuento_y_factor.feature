# language: es
@EP04 @US12
Característica: US12 - Configurar descuento de proveedor y factor de importación
  Como jefe de cotizadores
  Quiero configurar para cada proveedor su descuento y su factor de importación
  Para que el sistema calcule el precio de costo sin fórmulas manuales

  Antecedentes:
    Dado que el jefe de cotizadores abre la configuración del proveedor "Proveedor 1"

  @AT-US12-01
  Esquema del escenario: Guardar o rechazar la configuración según su rango
    Cuando registra descuento <descuento>% y factor de importación <factor>
    Entonces el sistema <resultado>

    Ejemplos:
      | descuento | factor | resultado                                         |
      | 0         | 1.00   | guarda la configuración                           |
      | 20        | 1.15   | guarda la configuración                           |
      | 100       | 2.50   | guarda la configuración                           |
      | -5        | 1.10   | muestra "El descuento debe estar entre 0% y 100%" |
      | 101       | 1.10   | muestra "El descuento debe estar entre 0% y 100%" |
      | 20        | 0.95   | muestra "El factor debe ser mayor o igual a 1.00" |

  @AT-US12-02
  Escenario: Un cambio de configuración solo afecta a cotizaciones nuevas
    Dado que la cotización "COT-0001" calculó el ítem "PLC-001" con descuento 20%
    Y el ítem tiene precio de lista 1000.00, factor 1.15 y costo unitario 920.00
    Cuando el jefe de cotizadores cambia el descuento del proveedor a 25%
    Entonces la cotización "COT-0001" conserva el costo unitario 920.00
    Y una cotización nueva con el mismo ítem calcula el costo unitario 862.50

  @AT-US12-03
  Escenario: Cada configuración conserva su fecha de vigencia
    Cuando guarda descuento 25% y factor 1.15 con vigencia desde "2026-12-01"
    Entonces el historial del proveedor muestra la configuración con vigencia "2026-12-01"
