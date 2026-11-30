# 03 · Potencia (EPS)

Genera, guarda, mide y reparte la energía de todo el satélite. En un bolo sería el generador, los
distros y los dimmers. Se monta **a mano con módulos**, sin PCB propia.

## Arquitectura

```
Placa −X ──|>|──┐
Placa +X ──|>|──┴── CN3791 (cargador solar con MPPT)
                         │
                         ▼
        ┌──── OUT+ / OUT− ────┐◄──── USB-C (solo en tierra)
        │    módulo TC4056    │
        │ (TP4056 + DW01A +   │
        │  8205A: protección) │
        └───── B+ / B− ───────┘
                   │
            INA226 (shunt)
                   │
         2 × 18650 en paralelo (1S2P)

Del nodo OUT+ / OUT− sale el bus de batería, de 3,0 a 4,2 V:
   ├─ Pololu S9V11F3S5          → 3,3 V  Heltec y sensores (siempre encendida)
   ├─ Pololu S9V11F3S5 (SEL)    → 5 V    GPS y cámara      (EN desde la Heltec)
   └─ Pololu U3V70F6            → 6 V    servo MG996R      (EN, solo al desplegar)
```

La energía hace siempre el mismo recorrido: **se genera** (placas), **se carga** (CN3791),
**se guarda** (protección y batería), **se mide** (INA226) y **se reparte** (reguladores).

## Componentes

| Bloque | Componente | Qué hace |
|---|---|---|
| Generar | 2 placas solares de ~1 W (6 V, ~0,17 A cada una) | Convierten la luz en electricidad. Solo producen con sol |
| Antirretorno | 2 × diodo Schottky (p. ej. 1N5819), uno por placa | Válvula antirretorno: la corriente sale de la placa pero no entra. Una placa a la sombra no se come la corriente de la otra, y de noche la batería no se descarga hacia las placas. Schottky porque pierde ~0,3 V en vez de 0,7 V |
| Cargar (BCR) | Módulo CN3791 para placa de 6 V | Carga a 4,2 V en dos fases: primero corriente constante y, al llegar arriba, tensión constante mientras la corriente baja. El MPPT mantiene la placa en su tensión de máxima potencia: Vmppt = 1,205 × (1 + R1/R3). Acepta placas de 5 a 9 V |
| Proteger + cargar en tierra | Módulo TC4056 USB-C con protección (TP4056 + DW01A + 8205A) | Es el diferencial del cuadro: corta por sobrecarga (4,28 V), por descarga profunda y por más de 3 A o cortocircuito. Su USB-C sirve para cargar en la mesa, como el conector umbilical de un CubeSat real |
| Guardar | 2 × 18650 en paralelo (1S2P) | La batería: de 3,0 V (vacía) a 4,2 V (llena), ~3,6–3,7 V lo normal. En paralelo, misma tensión que una celda y el doble de capacidad: dos depósitos de gasoil unidos por abajo |
| Medir | INA226 | Mide tensión y corriente de la batería (lo que entra al cargar y lo que sale al consumir) y se lo pasa a la Heltec por I2C. Es el amperímetro fijo del distro |
| Repartir 3,3 V | Pololu S9V11F3S5 | Buck-boost: sube o baja según haga falta para dar 3,3 V fijos, porque la batería empieza por encima (4,2 V) y acaba por debajo (3,0 V). Esta línea no se apaga nunca: alimenta a quien da las órdenes |
| Repartir 5 V | Pololu S9V11F3S5 con SEL a 5 V | El mismo módulo, en 5 V. GPS y cámara |
| Repartir 6 V | Pololu U3V70F6 | Elevador potente para los picos del servo. Con EN en bajo corta del todo: el servo no consume nada en reposo |

Los pines **EN** son como canales de dimmer controlados por DMX, con la Heltec haciendo de mesa:
decide qué línea está encendida en cada momento para no gastar batería.

## Por qué 1S2P y no 2S1P

Se planteó 2S1P (7,2 V nominales, 6,0–8,4 V) y se descartó:

- **El cargador solo puede bajar la tensión,** como un dimmer: nunca da más que lo que le entra. Una
  placa de 6 V basta para cargar a 4,2 V (1S), pero no a 8,4 V (2S).
- **Con 1S, las placas van en paralelo:** las corrientes se suman y cada una carga aunque la otra
  esté a la sombra. Plegadas, las placas miran a lados opuestos (±X), así que casi siempre solo le
  da el sol a una. En paralelo sigue entrando ~1 W.
- **Con 2S, las placas tendrían que ir en serie** (6 + 6 = 12 V). En serie la corriente es la misma
  para las dos, así que una placa a oscuras bloquea toda la cadena, como las guirnaldas antiguas. Solo
  cargaría con los paneles desplegados y las dos placas al sol.
- **1S no necesita balanceo** y todo existe en módulo. La única opción buena para 2S con las placas en
  paralelo (un cargador elevador BQ25887) es un chip QFN que no se puede montar a mano.
- **Lo que se paga:** el reparto necesita buck-boost para 3,3 V y un elevador para el servo, en vez
  de bucks sencillos. Pero también son módulos, y el elevador solo trabaja unos segundos.

## Cómo conectarlo

- **B+ / B− del módulo TC4056: solo la batería** (a través del shunt del INA226).
- **OUT+ / OUT−: todo lo demás.** La salida del CN3791 y el bus que alimenta los reguladores. Así,
  tanto la carga como el consumo pasan por la protección.
- **La Heltec se alimenta por su pin de 3,3 V** desde el S9V11F3S5. No conectes también la batería a
  su conector JST.

## Reglas de montaje

1. **Antes de unir las dos celdas en paralelo, ponlas a la misma tensión.** Si una está más cargada,
   al conectarlas se pasan una corriente muy grande de golpe.
2. **La línea del servo** (bus → U3V70F6 → MG996R) va con cable de 0,5 mm² o más y un condensador de
   470–1000 µF junto al servo. Es la línea de potencia, como la acometida de los dimmers: no la mezcles
   con la señal.
3. **Todas las masas a un único punto,** para que los picos del servo no metan ruido en la Heltec ni
   en los sensores.
4. **La primera vez que conectes la batería,** la protección puede arrancar "disparada" y no dar
   tensión por OUT. Se despierta metiendo 5 V por el USB-C o con el CN3791 cargando al sol.

## Lo que tiene que hacer el software (Heltec)

- **Corte por batería baja:** cuando el INA226 marque unos 3,2 V, apagar las líneas de 5 V y 6 V. El
  corte del módulo de protección (suele estar en 2,4–2,5 V) es solo el último seguro.
- **Encender la línea de 6 V solo para desplegar** y apagarla al terminar.
- **No dejar que el servo se bloquee contra el tope.** Bloqueado pide ~2,5 A a 6 V, que son unos 5 A
  de batería: la protección corta a 3 A y se apaga todo, Heltec incluida. Moviéndose pide unos 1,7 A
  de batería, que pasan bien. Si se quiere ir sobrado, se puede usar una protección 1S de 5–10 A.

## Carga por sol y por USB a la vez

Funcionan juntos sin problema: son dos mangueras llenando el mismo depósito, cada una con su boya.

- Las corrientes se suman, y los dos paran en 4,2 V. Si uno se pasara, la protección corta a 4,28 V.
- Sin USB, el TP4056 se duerme y apenas consume. Sin sol, los diodos Schottky impiden que la batería
  se descargue hacia las placas.
- Con el satélite encendido mientras carga, puede que el LED verde no llegue a encenderse: el
  cargador ve el consumo como si fuera carga. Es normal.
- El TP4056 es lineal y se calienta (más de 1 W a 1 A). Si cargas por USB con el satélite cerrado,
  quita la tapa o no lo dejes horas.

## Pendiente

- Confirmar la tensión de las placas (Voc y Vmp de la etiqueta). Si son de 5 V, ajustar la
  resistencia del MPPT del CN3791.
- Comprobar el corte por descarga del módulo TC4056 (no viene en el anuncio).
- Esquema de conexiones módulo a módulo: qué pin va a dónde y qué GPIO de la Heltec controla cada EN.
- Balance de potencia: consumo de cada subsistema frente a lo que dan las placas.
