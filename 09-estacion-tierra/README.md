# 09 · Segmento terreno (estación de tierra)

La estación que recibe la telemetría y manda los telecomandos. En un bolo sería producción, al otro
lado del intercom.

## Lo que hay

Se reutiliza la estación de [telemetria-868](https://github.com/alejandrommberna/telemetria-868):

- Antena Yagi en un pan-tilt con servos, para seguir al satélite.
- Receptor RTL-SDR Blog V4 por cable al Mac, con GNU Radio.
- ESP32 con la web y el seguimiento de órbitas.
- Alimentación solar con celdas 18650.

## Pendiente

- Adaptar el receptor al enlace final del satélite (ver [`05-comunicaciones`](../05-comunicaciones)).
- Mandar telecomandos: el RTL-SDR solo recibe, así que hace falta un transmisor en tierra (por
  ejemplo, otra Heltec).
- Pantalla de telemetría del satélite: batería, modos, sensores.
