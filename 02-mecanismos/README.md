# 02 · Mecanismos (MEC)

Despliega los dos paneles solares con un solo servo. En un bolo serían los motores que suben la
parrilla: un único motor y un sistema de poleas que mueve dos cosas a la vez.

![Módulo abierto](imagenes/modulo_abierto.png)

El servo MG996R va tumbado bajo la tapa. Su bocina mueve una **corredera** arriba y abajo (un yugo
escocés: el pasador de la bocina corre dentro de una ranura). La corredera tira de dos **bielas**, y
cada biela gira la **palanca** de una bisagra. Los paneles pasan de cerrados (pegados a los
laterales ±X) a abiertos (en horizontal, mirando hacia arriba).

El diseño está en [`../01-estructura/cad/cubesat_1u.scad`](../01-estructura/cad/cubesat_1u.scad)
(`PIEZA = "montaje_modulo"` para ver solo el módulo).

## Archivos

| Archivo | Qué es |
|---|---|
| `stl/modulo_superior.stl` | Tapa, pared del servo, tubos guía y corredera en **una sola impresión** |
| `stl/panel_xneg.stl`, `stl/panel_xpos.stl` | Soportes de las placas solares, con su palanca |
| `stl/biela.stl` | Bielas (imprime 2) |
| `stl/prueba_holgura.stl` | Prueba rápida de los huecos de la corredera. Imprímela antes que nada |
| `imagenes/` | Módulo abierto, detalle del mecanismo y cómo sale de la impresora |

Ajustes de impresión y tornillería: en [`01-estructura`](../01-estructura).

## Antes de imprimir: mide

**Servo.** Las medidas del MG996R cambian un poco según el fabricante. Mide el tuyo y corrige el
bloque *Servo MG996R* del `.scad` si algo no cuadra. La más importante es `bocina_cara`: con la bocina
puesta, la distancia desde la cara de abajo de las orejetas (la que mira al fondo del servo) hasta la
cara exterior de la bocina (17,5 mm por defecto). Comprueba también `servo_grosor_orejetas` (2,5 mm),
`servo_ancho` (20 mm) y `servo_eje_desde_extremo` (10 mm). Vale cualquier MG996R con 48–49,5 mm entre
los agujeros de las orejetas. Si cambias algo, vuelve a exportar `modulo_superior`.

**Placas solares.** Pon sus medidas en `placa_ancho` (lado paralelo a la bisagra, máx. 92 mm) y
`placa_alto` (máx. 84 mm) y vuelve a exportar `panel_xneg` y `panel_xpos`. Por defecto están para
placas de 80 × 80 mm.

## El módulo superior

La corredera se imprime ya metida en los dos tubos, con 0,35 mm de hueco alrededor de cada uno, y
queda atrapada entre la orejeta de la tapa y la de la pared. Mientras se imprime, la corredera se
apoya en las orejetas de arriba y en 14 pinchos de Ø1,6 que cuelgan de la tapa, con una capa vacía de
0,2 mm en medio. Así no hacen falta tornillos para las guías.

![Cómo sale el módulo de la impresora](imagenes/modulo_impresion.png)

**Prueba de holgura.** Es un trozo del módulo con los mismos huecos: un tubo con un bloque impreso
alrededor. Si al sacarla el bloque se despega con un empujón y desliza, el módulo saldrá bien. Si
sale soldado, sube `holgura_corredera` a 0,4; si baila mucho, bájala a 0,3. Después vuelve a exportar
la prueba y el módulo.

**Al sacar el módulo de la impresora, libera la corredera:**
1. Con la pieza boca abajo, como sale de la cama, empuja la corredera con los pulgares hacia el fondo
   (hacia las orejetas de la pared). Se despega de los pinchos con un pequeño clic.
2. Si cuesta, mete un destornillador plano fino entre la tapa y la corredera, junto a los tubos, y haz
   palanca con suavidad.
3. Súbela y bájala varias veces hasta que deslice suave. Los restos de los pinchos se quedan en la
   tapa y no molestan.

**Montaje del módulo:**
1. **Bocina en el servo (antes de meterlo).** A la bocina de brazo doble córtale un brazo entero; el
   otro déjalo 3–4 mm más largo que el agujero que vayas a usar. Manda el servo a 90° y encaja la
   bocina apuntando a lo largo del servo, hacia el lado largo del cuerpo (el contrario al extremo
   donde está el eje). Pon su tornillo central.
2. **Servo por detrás.** Mete el servo por la parte de atrás del módulo, con la bocina por delante:
   bocina y cuerpo pasan por el hueco de la pared y las orejetas se quedan en la cara de atrás.
   Atorníllalo desde atrás con sus 4 tornillos, sin las gomas.
3. **Paneles.** Pon cada soporte entre sus dos soportes de bisagra y pasa la varilla de 98 mm desde
   delante. Tiene que girar libre.
4. **Bielas.** Une la punta de cada palanca con el extremo de la corredera: tornillo M2 por delante y
   tuerca autoblocante detrás. Apriétala lo justo para que gire sin holgura.
5. **Pasador.** Con el servo aún a 90°, abre los paneles a mano hasta unos 43°: la ranura de la
   corredera queda delante del agujero de la bocina. Mete el M2 × 12 por la ranura hasta el agujero que
   esté a **~10 mm del centro** y enróscalo en la bocina (si no hay ninguno cerca, taladra uno de
   1,8 mm). Si usas otro agujero, pon su distancia en `radio_bocina` (7–14 mm).
6. **Placas solares.** Pégalas en la cara exterior de cada soporte; los cables pasan por el agujero de
   Ø4.

![Detalle del mecanismo](imagenes/detalle_mecanismo.png)

## Ángulos del servo

El servo gira simétrico alrededor de 90° (bocina horizontal):

| Agujero de la bocina | Cerrado | Abierto |
|---|---|---|
| 8 mm del centro | 90° − 47° = 43° | 90° + 47° = 137° |
| **10 mm (por defecto)** | **90° − 36° = 54°** | **90° + 36° = 126°** |
| 12 mm | 90° − 29° = 61° | 90° + 29° = 119° |
| 14 mm | 90° − 25° = 65° | 90° + 25° = 115° |

Si tu servo gira al revés, intercambia cerrado y abierto. Prueba primero con pasos pequeños y los
paneles a mano, y ajusta los valores finales unos grados, porque cada servo es un poco distinto.

```cpp
#include <ESP32Servo.h>

Servo servo;
const int PIN_SERVO = 7;            // señal del servo: cualquier pin libre de la Heltec
const int PIN_EN_6V = 6;            // EN del elevador de 6 V (U3V70F6): comprueba que está libre
const int CERRADO = 54, ABIERTO = 126;

void desplegarPaneles() {
  digitalWrite(PIN_EN_6V, HIGH);    // enciende la línea de 6 V del servo
  delay(50);                        // deja que se estabilice
  servo.attach(PIN_SERVO, 500, 2500);   // rango típico del MG996R
  for (int a = CERRADO; a <= ABIERTO; a++) {   // despacio: ~1,5 s en total
    servo.write(a);
    delay(20);
  }
  delay(300);
  servo.detach();                   // deja de mandar pulsos
  digitalWrite(PIN_EN_6V, LOW);     // corta la línea de 6 V: el servo ya no consume nada
}

void setup() {
  pinMode(PIN_EN_6V, OUTPUT);
  digitalWrite(PIN_EN_6V, LOW);     // al arrancar, el servo siempre apagado
}
```

## Alimentación del servo

Sale de la línea de 6 V del EPS (elevador Pololu U3V70F6, ver [`03-potencia-eps`](../03-potencia-eps)).

- Funciona de 4,8 a 7,2 V. Al moverse tira de 0,5–1 A y, bloqueado, hasta unos 2,5 A a 6 V.
- **No lo dejes bloquearse contra el tope.** Bloqueado, el elevador saca unos 5 A de la batería, la
  protección del EPS corta a 3 A y se apaga todo el satélite, incluida la Heltec. Por eso los ángulos
  de arriba se ajustan para que el servo llegue al final sin empujar.
- Condensador de 470–1000 µF junto al servo y cable de 0,5 mm² o más.
- La señal de 3,3 V del ESP32 la entiende sin problema. Une las masas.
- Córtale la alimentación después de desplegar: parado y alimentado, consume y vibra.
- **Ojo con la fuerza.** El mecanismo necesita ~0,5 kg·cm y el MG996R da 9–11. Si algo se atasca, rompe
  el plástico antes de pararse. Mueve primero los paneles a mano para ver que todo va suave, y en las
  primeras pruebas usa pasos pequeños.

## Cómo está calculado

- **Palanca** de 8 mm: con el panel cerrado apunta hacia dentro y 10° hacia arriba, para no llegar al
  punto muerto.
- **Biela** de 9 mm.
- **Recorrido de la corredera:** 11,7 mm.
- **Servo:** el eje queda a 10,35 mm a la izquierda del centro para que el cuerpo del MG996R quede
  centrado. Entra por detrás porque por delante ya está la corredera.
- **Sin soportes:** el hueco del servo está abierto por abajo y las orejetas de los tubos llevan una
  escuadra a 45°.
- **Comprobado por ordenador:**
  - el mecanismo no choca en ninguna posición, de cerrado a abierto;
  - el servo con la bocina puesta entra por detrás;
  - la corredera sale separada del resto (0,2 mm arriba y 0,35 mm alrededor de los tubos).

  Nada de esto está impreso ni probado todavía.
- **No cambies** `eje_x`, `eje_z`, `L`, `a0`, `s`, `R` ni `zc` sin recalcular la cinemática. Las medidas
  de las placas, del servo y del cuerpo sí puedes cambiarlas.

## Pendiente

- Imprimir la prueba de holgura y el módulo.
- Medir el servo real y ajustar los ángulos de cerrado y abierto.
