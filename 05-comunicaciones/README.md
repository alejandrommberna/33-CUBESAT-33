# 05 · Comunicaciones (TT&C)

El enlace de radio con tierra: el satélite manda telemetría (cómo está) y recibe telecomandos (qué
tiene que hacer). En un bolo sería el intercom con producción.

## Punto de partida

- **Radio:** la SX1262 que ya lleva la Heltec WiFi LoRa 32 V3.
- **Enlace:** el de [telemetria-868](https://github.com/alejandrommberna/telemetria-868), que ya
  funciona: sub-banda de 869,4–869,65 MHz, 2-GFSK a 9,6 kbit/s con 4,8 kHz de desviación y datos
  cifrados.
- **Antena:** puede ir dentro, porque el PETG deja pasar la radio. Lo que tapa son las piezas
  metálicas: el servo y las varillas, arriba, y las placas solares en los laterales ±X.

## Pendiente

- Decidir si se mantiene el mismo enlace o se cambia (modulación, velocidad, potencia).
- Formato de la trama de telemetría: qué datos van y cada cuánto.
- Telecomandos desde tierra (por ejemplo: desplegar paneles, cambiar de modo).
- Dónde va la antena y cómo sale el cable.
