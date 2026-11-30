# 04 · Ordenador de a bordo (OBC)

El cerebro del satélite: lee los sensores, decide qué está encendido, despliega los paneles, guarda
los datos y se los pasa a la radio. En un bolo sería la mesa de control: no genera la luz, pero
decide qué canal está encendido en cada momento.

## Decidido

- **Placa:** Heltec WiFi LoRa 32 V3 (ESP32-S3 + radio SX1262), programada con PlatformIO.
- **Sensores:** PCB propia con MPU6050 (giróscopo y acelerómetro), BME280 (presión, temperatura y
  humedad) y GPS por UART.
- **Base de partida:** el firmware de [ordenador-vuelo](https://github.com/alejandrommberna/ordenador-vuelo),
  con el mismo hardware.
- **Sitio:** bandeja de la ranura 6 (55,6 mm desde la base).
- **Alimentación:** línea de 3,3 V del EPS, que no se apaga nunca, por el pin de 3,3 V de la Heltec
  (no por su conector de batería).

## Lo que tiene que hacer

| Tarea | Con qué |
|---|---|
| Medir la batería (tensión y corriente) | INA226 por I2C |
| Encender y apagar la línea de 5 V (GPS, cámara) | GPIO al EN del S9V11F3S5 de 5 V |
| Encender la línea de 6 V solo para desplegar | GPIO al EN del U3V70F6 |
| Desplegar los paneles | PWM al servo. Código en [`02-mecanismos`](../02-mecanismos) |
| Apagar cargas si la batería baja de ~3,2 V | INA226 + EN de 5 V y 6 V |
| Leer los sensores y mandar la telemetría | I2C, UART y la radio SX1262 |

## Pendiente

- Repartir los GPIO: señal del servo, EN de 5 V, EN de 6 V, I2C compartido (sensores + INA226).
- Definir los modos del satélite (por ejemplo: arranque, despliegue, normal y batería baja) y cuándo
  se pasa de uno a otro.
- Firmware.
