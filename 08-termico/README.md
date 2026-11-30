# 08 · Control térmico (TCS)

Mantener cada pieza dentro de su rango de temperatura: ni demasiado frío ni demasiado calor. En un
bolo sería la ventilación de los racks.

## Lo que hay

- **Control pasivo:** no hay calentadores ni radiadores. La temperatura depende del sol, de la
  electrónica y del isogrid abierto, que deja circular el aire en tierra.
- **Medida:** el BME280 de la PCB de sensores da la temperatura interior.

## Límites a vigilar

| Qué | Por qué |
|---|---|
| Batería 18650 | Las Li-ion no deben cargarse por debajo de 0 °C ni por encima de unos 45 °C |
| TP4056 (carga por USB) | Es lineal y se calienta más de 1 W cargando a 1 A |
| PETG | Se ablanda hacia los 80 °C |

## Pendiente

- Medir la temperatura junto a la batería (por ejemplo, una NTC pegada a las celdas).
- Decidir si el software corta la carga cuando la batería está demasiado fría o caliente.
