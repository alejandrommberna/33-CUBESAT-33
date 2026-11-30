# 33 CUBESAT 33

CubeSat 1U hecho en casa. La estructura va impresa en 3D en PETG con una Bambu Lab A1 mini. Lleva dos
paneles solares que se despliegan con un solo servo, una batería de dos 18650 en paralelo y, como
ordenador de a bordo, una Heltec WiFi LoRa 32 V3.

![CubeSat con los paneles abiertos](01-estructura/imagenes/cubesat_abierto.png)

## Subsistemas

Cada carpeta es un subsistema, como en un satélite real. Si lo piensas como una gira, cada uno tiene
su equivalente en el montaje de un bolo:

| Carpeta | Subsistema | Qué hace | En un bolo sería… | Estado |
|---|---|---|---|---|
| [`01-estructura`](01-estructura) | Estructura (STR) | El chasis: aguanta todo y fija cada pieza en su sitio | El truss y los puntos de rigging | Diseñada, sin imprimir |
| [`02-mecanismos`](02-mecanismos) | Mecanismos (MEC) | Despliega los dos paneles solares con un servo | Los motores que suben la parrilla | Diseñado, sin imprimir |
| [`03-potencia-eps`](03-potencia-eps) | Potencia (EPS) | Genera, guarda, mide y reparte la energía | Generador, distros y dimmers | Arquitectura decidida, sin montar |
| [`04-ordenador-obc`](04-ordenador-obc) | Ordenador de a bordo (OBC) | El cerebro: decide qué está encendido y guarda los datos | La mesa de control | Hardware elegido |
| [`05-comunicaciones`](05-comunicaciones) | Comunicaciones (TT&C) | El enlace de radio con tierra | El intercom con producción | Por definir |
| [`06-actitud-adcs`](06-actitud-adcs) | Actitud (ADCS) | Saber hacia dónde mira el satélite | Saber hacia dónde apunta cada cabeza móvil | Por definir |
| [`07-carga-util`](07-carga-util) | Carga útil | Lo que el satélite viene a hacer: cámara o sensor | El espectáculo | Por definir |
| [`08-termico`](08-termico) | Control térmico (TCS) | Mantener cada pieza dentro de su rango de temperatura | La ventilación de los racks | Por definir |
| [`09-estacion-tierra`](09-estacion-tierra) | Segmento terreno | La estación que recibe y manda desde tierra | Producción, al otro lado del intercom | Se reutiliza la de telemetria-868 |

## Resumen técnico

- **Formato:** 1U, 100 × 100 × 113,5 mm, con rieles de 8,5 mm en las esquinas.
- **Fabricación:** PETG, capa de 0,20 mm, todas las piezas sin soportes.
- **Energía:** dos placas solares de ~1 W desplegables y batería 1S2P de 18650 (3,0–4,2 V).
- **Despliegue:** servo MG996R, con corredera, bielas y palancas en las bisagras.
- **Ordenador:** Heltec WiFi LoRa 32 V3 (ESP32-S3 + radio SX1262) con una PCB propia de sensores:
  MPU6050, BME280 y GPS.

## Estado

Todo está diseñado y comprobado por ordenador: choques entre piezas, holguras e impresión sin soportes.
**Todavía no hay nada impreso ni montado.**

## Proyectos relacionados

- [ordenador-vuelo](https://github.com/alejandrommberna/ordenador-vuelo): el ordenador de vuelo con
  la misma Heltec y los mismos sensores. Es la base del OBC.
- [telemetria-868](https://github.com/alejandrommberna/telemetria-868): el enlace de radio a 868 MHz y
  la estación de tierra con seguimiento.
