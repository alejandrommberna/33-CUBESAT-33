# 01 · Estructura (STR)

El chasis del satélite: aguanta todo y fija cada pieza en su sitio. En un bolo sería el truss y los
puntos de rigging.

CubeSat de 100 × 100 × 113,5 mm, todo impreso en PETG. Arriba lleva el módulo de despliegue (ver
[`02-mecanismos`](../02-mecanismos)). Debajo va el cuerpo, con ranuras para las bandejas de electrónica
cada 5 mm. Los cuatro laterales son un isogrid abierto con agujeros para atornillar sensores. En la
base puedes atornillar una traversa para un sensor o una cámara que mire hacia abajo.

![CubeSat cerrado](imagenes/cubesat_cerrado.png)

## Archivos

| Archivo | Qué es |
|---|---|
| `cad/cubesat_1u.scad` | Diseño paramétrico de **todo** el CubeSat en OpenSCAD (gratis, openscad.org), mecanismo incluido. Cambia `PIEZA` para ver cada pieza: `montaje` es el CubeSat entero y `apertura` (0–1) abre los paneles. `sin_laterales_y` quita delante y detrás para ver dentro. |
| `stl/*.stl` | Piezas de la estructura listas para imprimir, ya orientadas. No hace falta activar soportes. Las del mecanismo están en `../02-mecanismos/stl/`. |
| `imagenes/` | El CubeSat cerrado, abierto y por dentro, el isogrid y todas las piezas. |
| `visor3d/` | Visor 3D interactivo en el navegador (ver abajo). |

## Piezas a imprimir (todo el satélite)

| Pieza | Cant. | Cómo | Ajustes |
|---|---|---|---|
| `../02-mecanismos/stl/prueba_holgura.stl` | 1 | **Primero de todo**, unos minutos | Igual que el módulo |
| `../02-mecanismos/stl/modulo_superior.stl` | 1 | Boca abajo, tal cual | 4 perímetros, 30 % |
| `stl/cuerpo.stl` | 1 | De lado, apoyado en la cara de delante, tal cual | 4 perímetros, 25 % |
| `stl/lateral_y.stl` | 2 | Plano (delante y detrás son la misma pieza) | 3 perímetros, 25 % |
| `stl/bandeja_18650.stl` | 1 | Plana | 3 perímetros, 30 % |
| `stl/bandeja.stl` | 2 o más | Plana | 3 perímetros, 30 % |
| `stl/traversa.stl` | 1 | Plana | 4 perímetros, 50 % |
| `../02-mecanismos/stl/panel_xneg.stl` + `panel_xpos.stl` | 1 + 1 | Tal cual | 3 perímetros, 15 % |
| `../02-mecanismos/stl/biela.stl` | 2 | Tal cual | 4 perímetros, 100 % |

PETG, **capa de 0,20 mm** (también la primera) y sin soportes. Es la altura de capa para la que están
pensados los huecos de la corredera. Todas las piezas caben en una A1 mini. En total son unas
20 horas de impresión (aproximado): las más largas son el cuerpo y el módulo.

Agujeros: los de Ø3 a presión salen a 2,9 mm. Si no entra la varilla, pásales una broca de 3 mm. Los
que giran salen a 3,3 mm, los de M3 a 3,4 mm y los de M2 a 2,2 mm. Los horizontales pueden salir un
poco ovalados: repásalos con la broca.

## Tornillería y material (todo el satélite)

| Cant. | Qué | Para qué |
|---|---|---|
| 8 | Tornillo M3 × 10 + tuerca M3 | Laterales de delante y detrás (4 cada uno) |
| 2 | Tornillo M3 × **8** + tuerca M3 | Traversa de la base. Tiene que ser de 8 mm: uno de 10 toca el fondo del canal y no aprieta |
| Los que hagan falta | Tornillo M3 × 6 | Sensores en el isogrid de los laterales (roscan en el plástico, sin tuerca) |
| 4 | Tornillo M2 × 8 + tuerca autoblocante M2 | Articulaciones palanca–biela y biela–corredera |
| 1 | Tornillo M2 × 12 | Pasador de la bocina |
| 2 | Varilla Ø3 × 98 mm (lisa o roscada M3) | Ejes de las bisagras |
| 1 | Servo MG996R con su bocina de brazo doble y sus 4 tornillos | Se atornilla con sus propios tornillos, sin las gomas |
| 2 | Placas solares de 1 W + cinta de doble cara fuerte (tipo VHB) | |
| | Bridas finas (2,5 mm) | Sujetar las 18650 y placas sin agujeros |

## El cuerpo

![Por dentro](imagenes/cubesat_interior.png)

- **Cuerpo:** una sola pieza con la base, los cuatro rieles y los laterales ±X (los de los paneles).
  Esos laterales son un **isogrid abierto**: triángulos como los de los paneles de los satélites, que
  dejan ver el interior. Tienen 10 agujeros por cara para atornillar sensores.
- **Ranuras de las bandejas:** 11 alturas cada 5 mm, en cuatro columnas en las esquinas. La bandeja
  apoya por las cuatro esquinas.
- **Laterales de delante y detrás (±Y):** van de la base a la tapa y se atornillan con 4 M3 × 10
  cada uno: 2 abajo, al cuerpo, y 2 arriba, al módulo. Son los que mantienen unido el CubeSat.
  Quitando el de delante, las bandejas entran deslizando. El centro es el mismo isogrid abierto, con
  15 agujeros M3: por delante se ve el mecanismo y por detrás el servo.
- **Pivotes de centrado:** el módulo lleva cuatro pivotes en los rieles que encajan en el cuerpo.

![Isogrid del cuerpo](imagenes/cuerpo_isogrid.png)

**Montaje del cuerpo:**
1. **Tuercas.** Mete una tuerca M3 en cada una de las 8 pestañas de las esquinas:
   - en las del cuerpo, desde arriba;
   - en las del módulo, desde abajo (sujétala con el dedo mientras entra el tornillo).
2. **Módulo encima del cuerpo,** con los pivotes en sus agujeros.
3. **Lateral de detrás,** con 4 M3 × 10. A partir de aquí el módulo ya no se mueve.
4. **Bandejas.** Mete cada bandeja por delante, deslizando por las ranuras. El hueco de atrás de cada
   bandeja es para pasar cables entre bandejas y hacia el módulo (servo y paneles).
5. **Lateral de delante,** con 4 M3 × 10. Sujeta las bandejas por delante para que no se salgan.

**Dónde va cada cosa** (alturas desde la base del CubeSat):

| Ranura | Altura de la bandeja | Propuesta |
|---|---|---|
| 0 (la más baja) | 25,6 mm | Batería (2 × 18650 en paralelo) y módulos del EPS. Lo más pesado, abajo |
| 6 | 55,6 mm | Ordenador de a bordo: Heltec + PCB de sensores |
| 10 (la más alta) | 75,6 mm | Libre: electrónica de la cámara o lo que añadas |

Una 18650 ocupa unos 21 mm de alto: deja libres las 4 ranuras de encima de la batería. Cambiar una
bandeja de altura es sacarla y meterla en otra ranura.

**Antenas:** el PETG deja pasar la radio, así que la antena del LoRa y el GPS pueden ir dentro. Lo
que tapa son las piezas metálicas: el servo y las varillas, arriba, y las placas solares en los
laterales ±X. El GPS recibe mejor atornillado por fuera en el isogrid de delante o de detrás.

## Sensores: isogrid y traversa de la base

La base tiene dos canales a ±30 mm del centro. Dentro de cada canal va una tuerca M3 que desliza pero
no puede girar. La traversa se pone donde quieras (de delante a atrás) y se aprieta con dos M3 × 8.
El sensor se sujeta a la traversa con tornillos M2 (roscan en los agujeros de 2,2 mm, que forman una
rejilla cada 5 mm) o con bridas finas.

- **Meter las tuercas:** cada canal tiene una ventana cuadrada por debajo, en el lado de delante.
  Mete la tuerca por ella y deslízala con un destornillador fino hasta donde vaya la traversa. La
  tuerca no aprieta si queda justo en la ventana.
- **Cables del sensor:** la base tiene una ranura de 6 × 50 mm. En los laterales, por cualquier
  triángulo.
- **Laterales (isogrid):** aquí no hay traversa, los sensores se atornillan directos a los agujeros
  de los nudos (10 en cada lateral ±X y 15 delante y detrás):
  - M3 roscando en el plástico; los agujeros son ciegos, 4,5 mm de rosca, para que el tornillo no
    asome por dentro y no choque con las bandejas;
  - el tornillo tiene que medir el grosor de la placa + 4 mm (con una PCB de 1,6 mm, M3 × 6);
  - los nudos van a 15,5 mm en horizontal y a 17,9 mm en vertical; si tu sensor no casa, taladra los
    nervios donde te haga falta;
  - en los laterales ±X, con el panel cerrado quedan 8,6 mm entre la pared y el panel: el sensor
    tiene que caber en eso. Delante y detrás, hasta 6 mm no sale de los rieles.
- **Base:** las patas de los rieles miden 10 mm. Con la traversa puesta, el sensor puede medir hasta
  5,5 mm sin tocar la mesa.

## Cómo está calculado

- **Medidas exteriores:** 100 × 100 × 113,5 mm, con rieles de 8,5 mm en las esquinas, como un 1U
  real. Los laterales quedan 6 mm por dentro de los rieles.
- **Base de 5 mm:** por dentro lleva el canal de la tuerca de la traversa. Ese canal tiene 6 mm de
  ancho, así que la tuerca (6,35 mm entre esquinas) desliza pero no gira.
- **Ranuras de las bandejas:** nervios de 2,6 mm cada 5 mm, que dejan 2,4 mm para bandejas de 2 mm,
  solo en las esquinas (de |y| = 31 a 39). La bandeja apoya 2,5 mm a cada lado. Los nervios de delante
  tienen entrada a 45° y los de detrás entrada en altura, para recoger la bandeja cuando llega.
- **Isogrid:** nervios de 2,4 mm y triángulos de 17,9 mm de lado. Está girado 90° (nervios verticales
  y diagonales) porque el cuerpo se imprime de lado: así todos los triángulos se imprimen sin soportes
  y los de arriba son puentes de menos de 12 mm.
- **Para imprimir sin soportes:**
  - el cuerpo se imprime de lado, así las ranuras salen verticales y limpias;
  - unas cuñas y escuadras a 45° sujetan los rieles y las patas que quedan arriba.
- **Comprobado por ordenador:** ninguna pieza choca con otra con los paneles cerrados, a medias y
  abiertos, y las bandejas entran por delante sin tocar nada. Nada de esto está impreso ni probado
  todavía.

![Cómo sale el cuerpo de la impresora](imagenes/cuerpo_impresion.png)

## Visor 3D

`visor3d/index.html` muestra el CubeSat en 3D en el navegador: puedes girarlo, abrir y cerrar los
paneles y ocultar los laterales para ver dentro. Lee la geometría de `geometria.json`, así que no se
abre con doble clic: lánzalo con un servidor local desde esa carpeta.

```bash
cd 01-estructura/visor3d
python3 -m http.server 8000
# y abre http://localhost:8000 en el navegador
```

Si cambias el diseño, vuelve a generar la geometría: exporta cada `PARTE` de `partes.scad` a
`visor3d/stl/<parte>.stl` con OpenSCAD (con `-D '$fn=28'`) y ejecuta `python3 codificar.py`
(necesita `trimesh` y `numpy`).

## Pendiente

- Comprobar que la bandeja inferior admite las **dos** 18650 y los módulos del EPS (la
  `bandeja_18650` actual está pensada para una celda).
- Imprimir la prueba de holgura y la primera estructura.

![Todas las piezas](imagenes/piezas.png)
