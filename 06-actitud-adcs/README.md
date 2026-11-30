# 06 · Actitud (ADCS)

Saber hacia dónde mira el satélite (determinación) y, si se quiere, girarlo (control). En un bolo
sería saber hacia dónde apunta cada cabeza móvil.

## Lo que hay

- **MPU6050** en la PCB de sensores: giróscopo y acelerómetro.
- **GPS:** da la posición, no la orientación.
- **Actuadores:** ninguno de momento.

## A tener en cuenta

- **En órbita el acelerómetro no sirve para saber hacia dónde mira.** Todo el satélite cae a la vez,
  así que marca casi cero. Lo útil es el giróscopo, que mide cuánto gira.
- Los CubeSats reales suelen usar magnetómetro y sensores solares para saber su orientación, y
  magnetopares para girar.

## Pendiente

- Decidir el alcance: solo medir la orientación, o también controlarla.
- Si se mide la corriente de cada placa por separado, las dos placas pueden hacer de sensor solar
  sencillo: la que más da es la que mira al sol.
