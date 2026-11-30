// =============================================================================
//  CubeSat 1U impreso en 3D
//   · Módulo superior: despliegue de 2 paneles con UN servo (MG996R). Servo
//     tumbado bajo la tapa -> pasador en ranura (yugo escocés) -> corredera
//     -> 2 bielas -> palancas en las bisagras -> los dos paneles abren a la vez.
//   · Cuerpo: base + rieles + laterales ±X con ranuras para bandejas cada 5 mm.
//   · Laterales ±Y atornillados (unen cuerpo y módulo), bandejas y traversas
//     para sensores o cámara en las cinco caras.
// =============================================================================
//  CÓMO USARLO
//   · Abre este archivo en OpenSCAD (gratis, openscad.org).
//   · Cambia PIEZA para ver/exportar cada pieza (o usa el panel "Customizer").
//   · "montaje" muestra el CubeSat entero; "montaje_modulo", solo el módulo
//     superior. Mueve "apertura" de 0 a 1 para abrir los paneles
//     (o Ver > Animar con FPS 10 y Pasos 50: usa $t).
//   · F6 (renderizar) y luego F7 (exportar STL). Cada pieza ya sale orientada
//     para imprimir sin soportes.
//
//  EJES (en el montaje)
//   X = a lo ancho (paneles en X- y X+) · Y = fondo (la cara del mecanismo
//   es -Y, la de delante) · Z = altura (0 = base del cubo, 113,5 = tapa)
//   Unidades: milímetros.
// =============================================================================

/* [Qué mostrar] */
PIEZA = "montaje"; // [montaje, montaje_modulo, modulo_superior, cuerpo, lateral_y, bandeja, bandeja_18650, traversa, panel_xneg, panel_xpos, biela, prueba_holgura, todas_para_imprimir]
// 0 = cerrado, 1 = abierto (solo en "montaje")
apertura = 0; // [0:0.01:1]
// Usar $t de la animación de OpenSCAD en vez de "apertura"
animar = false;
// Ver sin los laterales ±Y (para ver dentro)
sin_laterales_y = false;

/* [Placa solar: MIDE LA TUYA] */
// Lado paralelo a la bisagra (máx. ~92)
placa_ancho = 80;
// Lado perpendicular a la bisagra (máx. ~84)
placa_alto = 80;
// Solo para dibujarla en el montaje
placa_grosor = 3;

/* [Servo MG996R: mide el tuyo] */
servo_largo = 40.7;            // cuerpo, sin las orejetas (40,3–40,7 según fabricante)
servo_ancho = 20;              // (19,7–20)
servo_largo_orejetas = 54;     // de punta a punta de las orejetas
servo_dist_tornillos = 48.75;  // entre agujeros, a lo largo (48–49,5: los agujeros de las orejetas son grandes y lo absorben)
servo_sep_tornillos = 10;      // entre los dos agujeros de cada orejeta
servo_eje_desde_extremo = 10;  // del centro del eje al extremo más cercano del cuerpo
servo_alto_delante = 10.2;     // de la cara de apoyo de las orejetas a la cara de arriba de la caja
servo_alto_detras = 26.8;      // de la cara de apoyo de las orejetas al fondo del servo
servo_grosor_orejetas = 2.5;
// De la cara de apoyo de las orejetas a la cara exterior de la bocina, con la bocina puesta
bocina_cara = 17.5;
// Radio del agujero de la bocina donde va el pasador (entre 7 y 14)
radio_bocina = 10;

/* [Impresión] */
// Holgura de piezas que giran o deslizan (0,2–0,4 según tu impresora)
holgura = 0.3;
// Holgura (por lado) entre la corredera y los tubos, que se imprimen ya montados.
// Si sale pegada, súbela a 0,4; si baila mucho, bájala a 0,3. Pensado para capa de 0,2 mm.
holgura_corredera = 0.35;
$fn = 48;

/* [Ocultos] */
// ---- Tornillería ----
d_eje = 3;      // varilla de acero Ø3: ejes de bisagra
d_tubo = 4.8;   // tubos guía, impresos fundidos con la tapa y la pared del servo
d_m2 = 2;       // tornillos M2 de las articulaciones
d_piloto = 2.4; // agujeros para los tornillos que trae el servo (rosca chapa)

// ---- Cubo 1U (CubeSat Design Specification) ----
cubo = 100;
alto_cubo = 113.5;
riel = 8.5;
tapa = 2;
z_base_modulo = 85;          // el módulo ocupa de aquí hasta la tapa (~28,5 mm)

// ---- Geometría del mecanismo (calculada para que no llegue al punto muerto;
//      NO cambiar sin recalcular la cinemática) ----
eje_x = 51.5;     // ejes de bisagra en X = ±51,5 (1,5 mm fuera de la cara)
eje_z = 94;       // altura de los ejes de bisagra
L = 8;            // palanca: del eje de la bisagra al pivote de la biela
a0 = 10;          // ángulo de la palanca con el panel cerrado (hacia dentro y 10° arriba)
s = 44;           // pivotes de la corredera en X = ±44
R = 9;            // biela: distancia entre agujeros
zc = 98.55;       // altura del eje del servo (mitad del recorrido de la corredera)

// ---- Capas en profundidad (Y) ----
y_bocina = -11.5;            // cara exterior de la bocina: 2 mm por detrás de la corredera
y_apoyo = y_bocina + bocina_cara;          // cara de apoyo de las orejetas del servo (= 6)
y_pared = y_apoyo - servo_grosor_orejetas;  // cara TRASERA de la pared: el servo entra por detrás (= 3,5)
g_pared = 3;                                // la pared va de y = 0,5 a 3,5
x_eje_servo = -(servo_largo/2 - servo_eje_desde_extremo);   // eje del servo; así el cuerpo queda centrado
x_pared = 30;
y_cor_atras = -13.5;         // corredera y palancas: de -17,5 a -13,5 (brazos)
y_cor_delante = -17.5;
y_cuerpo_delante = -19;      // cuerpo central de la corredera: de -19 a -13,5
y_guia = -18;                // tubos guía: un poco por delante de la corredera para que quepa el buje
y_biela = -17.5;             // bielas: de -20,5 a -17,5
g_biela = 3;
x_guia = 25;                 // tubos guía en X = ±25
z_tubo = z_base_modulo + 0.5 + 2.5;     // = 88: el tubo va de la orejeta inferior (pared)...
z_orejeta_sup = 109.1;                  // ...a la superior (tapa)
// La corredera se imprime en su sitio, 0,2 mm (una capa) por debajo de la orejeta
// superior y de unos apoyos que se rompen al liberarla. Queda 0,5 mm por encima
// de su recorrido normal.
zs_impresion = z_orejeta_sup - 0.2 - 4;   // = 104,9

// ---- Cuerpo del CubeSat ----
g_lat = 5;                   // grosor de laterales y base (llevan dentro el canal de las tuercas)
cara_lat = 44;               // cara exterior de los laterales: 6 mm por dentro de los rieles
z_base = 10;                 // cara exterior de la base: los rieles hacen de patas de 10 mm (debajo cabe
                             // una traversa con un sensor de hasta 5,5 mm sin tocar la mesa)
z_suelo = z_base + g_lat;    // = 15, cara de dentro de la base
c_riel = cubo/2 - riel/2;    // = 45,75, centro de los rieles
// Ranuras de las bandejas (en los laterales ±X): nervios de 2,6 mm cada 5 mm
z_nervio0 = z_suelo + 8;  paso_ranura = 5;  n_nervios = 12;  fondo_ranura = 3;  g_nervio = 2.6;   // 11 ranuras
bandeja_lado = 77;  g_bandeja = 2;
// Canal de tuercas para las traversas: ranura M3 en la piel de fuera y canal de 6 mm
// donde la tuerca desliza sin poder girar. Traversa de 4,5 mm = tornillo M3 × 8.
x_canal = 30;  piel = 1.2;  canal_fondo = 2.6;  canal_ancho = 6;  ventana = 6.6;
traversa_largo = 70;  traversa_ancho = 12;  g_traversa = 4.5;
// Pestañas con tuerca donde se atornillan los laterales ±Y (4 abajo en el cuerpo, 4 arriba en el módulo)
x_tornillo_lat = 37;  z_tornillo_abajo = z_suelo + 4;  z_tornillo_arriba = 103;
// Laterales ±X (bajo los paneles solares): isogrid abierto. Nervios de 2,4 mm,
// triángulos de 17,9 mm de lado y un agujero en cada nudo para atornillar
// sensores (M3 roscando en el plástico, 4,5 mm de rosca: no asoma por dentro).
iso_h = 15.5;  iso_a = 2*iso_h/sqrt(3);  iso_u0 = -31;  iso_cols = 4;
iso_v0 = 19;   iso_v1 = 81;              // entre el marco de abajo y el de arriba
iso_nervio = 2.4;  iso_nudo = 7;  iso_agujero = 2.7;  iso_rosca = 4.5;
iso_v1_y = 108.5;                        // en los laterales ±Y el isogrid sube hasta casi la tapa
y_columna = 31;                          // las ranuras de las bandejas van de |y| = 31 a 39

// ---- Comprobaciones ----
assert(placa_ancho <= 92, "placa_ancho: máximo ~92 mm (no cabe entre los soportes de bisagra)");
assert(placa_alto <= 84, "placa_alto: máximo ~84 mm (tocaría la base del cubo)");
assert(radio_bocina >= 7 && radio_bocina <= 14, "radio_bocina entre 7 y 14 mm");
assert(bocina_cara >= 12 && bocina_cara <= 24, "bocina_cara: revisa la medida (12–24 mm)");
assert(servo_ancho + 2*holgura <= 21.5, "servo demasiado ancho para el hueco de ~26 mm");

// =============================================================================
//  CINEMÁTICA (la misma que en la simulación 3D)
// =============================================================================
// phi = ángulo de apertura del panel (0 cerrado, 90 abierto)
function punta(phi) = [-eje_x + L*cos(a0 - phi), eje_z + L*sin(a0 - phi)];   // pivote de la palanca (lado X-)
function z_corredera(phi) = let(p = punta(phi), dx = p[0] + s) p[1] + sqrt(R*R - dx*dx);
function ang_servo(phi) = acos((z_corredera(phi) - zc) / radio_bocina);       // 0° = bocina hacia arriba

phi_actual = 90 * (animar ? (($t < 0.5) ? 2*$t : 2 - 2*$t) : apertura);

echo(str("Corredera: cerrado z=", z_corredera(0), "  abierto z=", z_corredera(90),
         "  recorrido=", z_corredera(0) - z_corredera(90), " mm"));
echo(str("Servo (bocina r=", radio_bocina, " mm): cerrado ", ang_servo(0), "°  abierto ", ang_servo(90), "°"));

// =============================================================================
//  PIEZAS (dibujadas en su posición de montaje, con el panel cerrado)
// =============================================================================

// ---------------------------------------------------------------- 1. ESTRUCTURA
// Tapa + tramos superiores de los 4 rieles + soportes de bisagra + orejetas
// superiores de los tubos guía.
module soporte_bisagra(sx, sy) {
    // pegado a la cara exterior del riel, de la tapa hasta 4 mm por debajo del eje
    x0 = sx > 0 ? cubo/2 : -cubo/2 - 4.5;
    y0 = sy > 0 ? 43 : -49;
    translate([x0, y0, eje_z - 4]) cube([4.5, 6, alto_cubo - (eje_z - 4)]);
}

module estructura_superior() {
    difference() {
        union() {
            translate([-cubo/2, -cubo/2, alto_cubo - tapa]) cube([cubo, cubo, tapa]);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*(cubo/2 - riel/2) - riel/2, sy*(cubo/2 - riel/2) - riel/2, z_base_modulo])
                    cube([riel, riel, alto_cubo - z_base_modulo]);
            for (sx = [-1, 1], sy = [-1, 1]) soporte_bisagra(sx, sy);
            // pestañas para los tornillos de arriba de los laterales ±Y
            for (sx = [-1, 1], sy = [-1, 1]) mirror([sx < 0 ? 1 : 0, 0, 0]) mirror([0, sy < 0 ? 1 : 0, 0])
                translate([31, 33, 95]) cube([cara_lat - 31, 6, alto_cubo - tapa - 95 + 0.01]);
            // pivotes de centrado: entran en los rieles del cuerpo
            for (sx = [-1, 1], sy = [-1, 1]) translate([sx*c_riel, sy*c_riel, z_base_modulo - 4.5]) cylinder(d=3, h=4.51, $fn=24);
            // orejetas superiores de los tubos guía (el tubo apoya debajo)
            for (sx = [-1, 1])
                translate([sx*x_guia - 4, y_guia - 4, z_orejeta_sup]) cube([8, 8, alto_cubo - tapa - z_orejeta_sup + 0.01]);
        }
        // tuercas de los tornillos de arriba de los laterales ±Y
        for (sx = [-1, 1], sy = [-1, 1]) tornillo_lateral(sx, sy, z_tornillo_arriba, tuerca_desde_abajo=true);
        // ejes de bisagra Ø3 a presión (agujero 0,1 más pequeño)
        for (sx = [-1, 1])
            translate([sx*eje_x, -cubo/2 - 1, eje_z]) rotate([-90, 0, 0]) cylinder(d=d_eje - 0.1, h=cubo + 2, $fn=24);
        // paso de cables (servo y paneles)
        translate([0, 28, 100]) cylinder(d=10, h=20);
    }
}

// --------------------------------------------------------------- 2. PARED SERVO
// Pared vertical unida a la tapa. El servo entra POR DETRÁS con la bocina ya
// puesta: el cuerpo pasa por el hueco (abierto por abajo) y las orejetas apoyan
// en la cara trasera, atornilladas con los tornillos que trae el servo.
// Delante lleva las orejetas inferiores de los tubos guía, con una escuadra a
// 45° para que se impriman sin soportes.
module pared_servo() {
    z0 = z_base_modulo + 0.5;
    z_techo = alto_cubo - tapa;
    y_delante = y_pared - g_pared;
    difference() {
        union() {
            translate([-x_pared, y_delante, z0]) cube([2*x_pared, g_pared, z_techo - z0 + 0.01]);
            // refuerzos delante de los agujeros de los tornillos del servo (más rosca)
            for (sx = [-1, 1], sz = [-1, 1])
                translate([sx*servo_dist_tornillos/2, y_delante + 0.01, zc + sz*servo_sep_tornillos/2])
                    rotate([90, 0, 0]) cylinder(d=7, h=3, $fn=32);
            for (sx = [-1, 1]) mirror([sx < 0 ? 1 : 0, 0, 0]) {
                // orejeta inferior del tubo guía
                translate([x_guia - 4, y_guia - 4, z0]) cube([10, y_delante - (y_guia - 4) + 0.01, 2.5]);
                // escuadra a 45° (en la impresión queda por debajo de la orejeta)
                translate([x_guia - 3, 0, 0]) rotate([90, 0, 90]) linear_extrude(8)
                    polygon([[y_delante + 0.01, z0 + 2.5], [y_delante + 0.01, z0 + 2.5 + 13.5], [y_delante - 13.5, z0 + 2.5]]);
            }
        }
        // hueco del cuerpo del servo, abierto por abajo
        translate([-(servo_largo + 2*holgura)/2, y_delante - 5, z0 - 1])
            cube([servo_largo + 2*holgura, g_pared + 10, zc + (servo_ancho + 2*holgura)/2 - (z0 - 1)]);
        // agujeros para los 4 tornillos del servo (entran por detrás, a través de las orejetas)
        for (sx = [-1, 1], sz = [-1, 1])
            translate([sx*servo_dist_tornillos/2, y_pared + 1, zc + sz*servo_sep_tornillos/2])
                rotate([90, 0, 0]) cylinder(d=d_piloto, h=g_pared + 5, $fn=16);
    }
}

// ------------------------------------------------------------ 3. SOPORTE PANEL
// Nudillo de bisagra + placa donde se pega el panel + palanca. Lado X-.
// El lado X+ es su imagen en espejo. Se imprime con la cara del panel en la cama.
pw = placa_ancho + 4;
ph = placa_alto + 6;
module panel_xneg() {
    difference() {
        union() {
            // nudillo: gira libre sobre el eje Ø3 (va entre los rieles)
            translate([-eje_x, -41, eje_z]) rotate([-90, 0, 0]) cylinder(r=3.5, h=82);
            // placa de apoyo del panel (cara exterior en X = -55)
            translate([-55, -pw/2, eje_z - ph]) cube([2.4, pw, ph]);
            // palanca
            hull() {
                translate([-eje_x, y_cor_atras, eje_z]) rotate([90, 0, 0]) cylinder(r=3, h=4);
                translate([punta(0)[0], y_cor_atras, punta(0)[1]]) rotate([90, 0, 0]) cylinder(r=2.8, h=4);
            }
        }
        translate([-eje_x, -50, eje_z]) rotate([-90, 0, 0]) cylinder(d=d_eje + holgura, h=100, $fn=24);
        translate([punta(0)[0], 0, punta(0)[1]]) rotate([90, 0, 0]) cylinder(d=d_m2 + 0.2, h=30, $fn=16);
        // muescas para no tocar los soportes de bisagra (solo si la placa es ancha)
        for (sy = [-1, 1]) translate([-60, sy > 0 ? 41.5 : -50, eje_z - 8]) cube([10, 8.5, 20]);
        // paso de los cables del panel
        translate([-60, 0, eje_z - 12]) rotate([0, 90, 0]) cylinder(d=4, h=10, $fn=20);
    }
}
module panel_xpos() { mirror([1, 0, 0]) panel_xneg(); }

// ---------------------------------------------------------------- 4. CORREDERA
// Dibujada con sus pivotes a z = 0. Ranura horizontal para el pasador de la
// bocina, dos bujes que deslizan por los tubos guía y dos brazos con los
// pivotes de las bielas. Se imprime ya montada, dentro del módulo superior.
module corredera() {
    difference() {
        union() {
            translate([-29, y_cuerpo_delante, -4]) cube([58, y_cor_atras - y_cuerpo_delante, 8]);
            for (sx = [-1, 1]) hull() {
                translate([sx*27 - 1, y_cor_delante, -3]) cube([2, 4, 6]);
                translate([sx*s, y_cor_atras, 0]) rotate([90, 0, 0]) cylinder(r=3, h=4);
            }
            // bujes de los tubos guía: salen solo hacia delante (la cara trasera sigue plana)
            for (sx = [-1, 1]) intersection() {
                translate([sx*x_guia, y_guia, -4]) cylinder(r=4.5, h=8, $fn=40);
                translate([sx*x_guia - 5, y_guia - 5, -5]) cube([10, y_cor_atras - (y_guia - 5), 10]);
            }
        }
        // ranura del pasador (deja moverse a la bocina hasta r = 12 mm)
        hull() for (sx = [-1, 1]) translate([sx*13, 0, 0]) rotate([90, 0, 0]) cylinder(d=d_m2 + 0.4, h=40, center=true, $fn=16);
        // agujeros de los bujes: deslizan por el tubo guía
        for (sx = [-1, 1]) translate([sx*x_guia, y_guia, -5]) cylinder(d=d_tubo + 2*holgura_corredera, h=10, $fn=48);
        // pivotes de las bielas
        for (sx = [-1, 1]) translate([sx*s, 0, 0]) rotate([90, 0, 0]) cylinder(d=d_m2 + 0.2, h=40, center=true, $fn=16);
    }
}

// -------------------------------------------------------------------- 5. BIELA
// Plana, a lo largo de X, agujeros a R = 9 mm. Hacen falta dos.
module biela() {
    difference() {
        hull() { cylinder(r=2.8, h=g_biela); translate([R, 0, 0]) cylinder(r=2.8, h=g_biela); }
        for (x = [0, R]) translate([x, 0, -1]) cylinder(d=d_m2 + 0.2, h=g_biela + 2, $fn=16);
    }
}

// ------------------------------------------------------- 6. MÓDULO SUPERIOR
// Tapa + pared del servo + tubos guía en UNA pieza, con la corredera impresa
// ya metida en los tubos (queda atrapada entre las dos orejetas).
module tubos_guia() {
    for (sx = [-1, 1]) translate([sx*x_guia, y_guia, z_tubo - 0.01]) cylinder(d=d_tubo, h=z_orejeta_sup - z_tubo + 0.02, $fn=48);
}
// Apoyos para imprimir la corredera: cuelgan de la tapa y acaban una capa por
// encima de ella. Se rompen al liberarla y no estorban en el recorrido.
module apoyos_impresion() {
    for (x = [-18 : 6 : 18]) translate([x, -16.25, z_orejeta_sup]) cylinder(d=1.6, h=alto_cubo - tapa - z_orejeta_sup + 0.01, $fn=12);
    z_brazo = zs_impresion + 3 + 0.2;      // los brazos son 1 mm más bajos que el cuerpo
    for (sx = [-1, 1], x = [33, 39, 45]) translate([sx*x, -15.5, z_brazo]) cylinder(d=1.6, h=alto_cubo - tapa - z_brazo + 0.01, $fn=12);
}
module modulo_fijo() {
    estructura_superior();
    pared_servo();
    tubos_guia();
}
module modulo_superior() {
    modulo_fijo();
    apoyos_impresion();
    translate([0, 0, zs_impresion]) corredera();
}

// ------------------------------------------------------- 7. PRUEBA DE HOLGURA
// Trozo del módulo con los mismos huecos (0,2 mm sobre los apoyos y
// holgura_corredera alrededor del tubo). Se imprime en unos minutos: si el
// bloque sale suelto y desliza, el módulo saldrá bien. Dibujada ya en posición
// de impresión.
module prueba_holgura() {
    translate([-12, -8, 0]) cube([24, 16, tapa]);                                    // "tapa"
    translate([-4, -4, tapa - 0.01]) cube([8, 8, 2.4 + 0.01]);                     // orejeta superior
    for (x = [-8, 8]) translate([x, 0, tapa - 0.01]) cylinder(d=1.6, h=2.4 + 0.01, $fn=12);   // pinchos
    translate([0, 0, tapa + 2.4 - 0.01]) cylinder(d=d_tubo, h=13 + 0.02, $fn=48);   // tubo
    translate([0, 0, tapa + 2.4 + 13]) cylinder(d=9, h=2, $fn=48);                 // tope (orejeta inferior)
    translate([0, 0, tapa + 2.4 + 0.2]) difference() {                             // "corredera"
        translate([-10, -4.5, 0]) cube([20, 9, 8]);
        translate([0, 0, -1]) cylinder(d=d_tubo + 2*holgura_corredera, h=10, $fn=48);
    }
}

// =============================================================================
//  CUERPO DEL CUBESAT
// =============================================================================
// Tornillo M3 horizontal (eje Y) que sujeta un lateral ±Y, con su tuerca en una
// ranura abierta hacia arriba (cuerpo) o hacia abajo (módulo).
module tornillo_lateral(sx, sy, z, tuerca_desde_abajo=false) {
    x = sx*x_tornillo_lat;
    translate([x, sy*cara_lat, z]) rotate([90, 0, 0]) translate([0, 0, sy > 0 ? -1 : 1 - 13])
        cylinder(d=3.4, h=13 + 0.01, $fn=20);
    y0 = sy*34.2;                                     // la tuerca, 1,2 mm por dentro de la pestaña
    translate([x, y0, z]) rotate([90, 0, 0]) translate([0, 0, sy > 0 ? -2.7 : 0])
        hull() { cylinder(d=6.4, h=2.7, $fn=6);
                 translate(tuerca_desde_abajo ? [0, -9, 0] : [0, 6, 0]) cylinder(d=6.4, h=2.7, $fn=6); }
}

// Hueco del canal de tuercas en coordenadas de la pared: u a lo ancho, v a lo
// largo del canal, t hacia dentro (t = 0 es la cara de fuera). La ventana es por
// donde metes la tuerca desde fuera.
module canal_tuercas_local(v0, v1, ventana_en_v1=false) {
    for (su = [-1, 1]) translate([su*x_canal, 0, 0]) {
        translate([-3.4/2, v0, -1]) cube([3.4, v1 - v0, piel + 1.01]);                       // ranura M3
        translate([-canal_ancho/2, v0, piel]) cube([canal_ancho, v1 - v0, canal_fondo]);    // canal de la tuerca
        translate([-ventana/2, ventana_en_v1 ? v1 - ventana : v0, -1]) cube([ventana, ventana, piel + canal_fondo + 1]);
    }
}
// De coordenadas de pared a coordenadas del CubeSat
module en_lateral_x(sx) { mirror([sx < 0 ? 1 : 0, 0, 0]) multmatrix([[0, 0, -1, cara_lat], [1, 0, 0, 0], [0, 1, 0, 0]]) children(); }
module en_lateral_y(sy) { mirror([0, sy < 0 ? 1 : 0, 0]) multmatrix([[1, 0, 0, 0], [0, 0, -1, cara_lat], [0, 1, 0, 0]]) children(); }
module en_base() { translate([0, 0, z_base]) children(); }

// Nervios de las ranuras de las bandejas en el lateral +X, solo en las dos
// esquinas (columnas). Los de delante tienen entrada a 45° hacia los lados; los
// de detrás, entrada en altura para recoger la bandeja cuando llega.
module nervios_bandejas() {
    xi = cara_lat - g_lat;                      // = 39, cara de dentro del lateral
    for (k = [0 : n_nervios - 1]) translate([0, 0, z_nervio0 + k*paso_ranura]) {
        linear_extrude(g_nervio) polygon([[xi + 0.01, -36], [xi + 0.01, -y_columna], [xi - fondo_ranura, -y_columna], [xi - fondo_ranura, -33]]);
        hull() {
            translate([xi - fondo_ranura, y_columna + 2, 0]) cube([fondo_ranura + 0.01, xi - y_columna - 2, g_nervio]);
            translate([xi - fondo_ranura + 0.5, y_columna, 0.7]) cube([fondo_ranura - 0.49, 0.01, g_nervio - 1.4]);
        }
    }
}

// Isogrid de los laterales ±X en coordenadas de pared (u = y, v = z). Girado 90°
// (nervios verticales y diagonales a 30°) para que, con el cuerpo de lado, todos
// los triángulos se impriman sin soportes.
function iso_u(c) = iso_u0 + c*iso_h;
function iso_off(c) = (c % 2) * iso_a/2;
function iso_nudos_en(v0, v1) = [for (c = [1 : iso_cols - 1], k = [-1 : 6])
                let(v = v0 + iso_off(c) + k*iso_a)
                if (v >= v0 - 0.01 && v + iso_nudo/2 <= v1) [iso_u(c), v]];
iso_nudos = iso_nudos_en(iso_v0, iso_v1);
module iso_triangulo(p) { offset(r=1) offset(delta=-(iso_nervio/2 + 1)) polygon(p); }
module iso_huecos_2d(v0=iso_v0, v1=iso_v1) {
    difference() {
        intersection() {
            translate([iso_u0, v0]) square([iso_cols*iso_h, v1 - v0]);
            for (c = [0 : iso_cols - 1], k = [-2 : 6]) {
                v = v0 + iso_off(c) + k*iso_a;
                iso_triangulo([[iso_u(c), v], [iso_u(c), v + iso_a], [iso_u(c + 1), v + iso_a/2]]);
                w = v0 + iso_off(c + 1) + k*iso_a;
                iso_triangulo([[iso_u(c + 1), w], [iso_u(c + 1), w + iso_a], [iso_u(c), w + iso_a/2]]);
            }
        }
        for (n = iso_nudos_en(v0, v1)) translate(n) circle(d=iso_nudo, $fn=32);
    }
}
// Isogrid completo (huecos + agujeros ciegos de los nudos) en coordenadas de pared
module iso_pared(v0, v1) {
    translate([0, 0, -1]) linear_extrude(g_lat + 2) iso_huecos_2d(v0, v1);
    for (n = iso_nudos_en(v0, v1)) translate([n[0], n[1], -1]) cylinder(d=iso_agujero, h=iso_rosca + 1, $fn=16);
}
function z_bandeja(k) = z_nervio0 + k*paso_ranura + g_nervio;   // cara de abajo de la bandeja en la ranura k (0–10)

// ---------------------------------------------------------------- 8. CUERPO
// Base + 4 rieles + laterales ±X (isogrid abierto, bajo los paneles solares) con
// las ranuras de las bandejas en las cuatro esquinas, todo en una pieza. Abierto por delante y por detrás (±Y): ahí van los laterales
// atornillados, y quitando el de delante entran las bandejas. Se imprime de
// lado, apoyado en la cara -Y.
module cuerpo() {
    xi = cara_lat - g_lat;
    difference() {
        union() {
            for (sx = [-1, 1], sy = [-1, 1]) translate([sx*c_riel - riel/2, sy*c_riel - riel/2, 0]) cube([riel, riel, z_base_modulo]);
            translate([-cubo/2, -cubo/2, z_base]) cube([cubo, cubo, g_lat]);                       // base
            for (sx = [-1, 1]) mirror([sx < 0 ? 1 : 0, 0, 0]) {
                translate([xi, -xi, z_base]) cube([g_lat, 2*xi, z_base_modulo - z_base]);           // lateral ±X
                translate([cubo/2 - riel, -(cubo/2 - riel), z_base]) cube([cara_lat - (cubo/2 - riel), cubo - 2*riel, z_base_modulo - z_base]);
                nervios_bandejas();
            }
            // pestañas para los tornillos de abajo de los laterales ±Y
            for (sx = [-1, 1], sy = [-1, 1]) mirror([sx < 0 ? 1 : 0, 0, 0]) mirror([0, sy < 0 ? 1 : 0, 0])
                translate([31, 33, z_suelo - 0.01]) cube([xi - 31 + 0.01, 6, 8.01]);
            // escuadras a 45° entre las patas y la base, por el mismo motivo
            for (sx = [-1, 1], sy = [-1, 1]) mirror([sx < 0 ? 1 : 0, 0, 0]) mirror([0, sy < 0 ? 1 : 0, 0])
                translate([cubo/2 - riel, 0, 0]) rotate([90, 0, 90]) linear_extrude(riel)
                    polygon([[cubo/2 - riel + 0.01, z_base + 0.01], [cubo/2 - riel - z_base, z_base + 0.01], [cubo/2 - riel + 0.01, 0]]);
            // cuñas a 45° entre el lateral ±X y los rieles: el cuerpo se imprime de lado y
            // así el riel de arriba no queda en voladizo
            for (sx = [-1, 1], sy = [-1, 1]) mirror([sx < 0 ? 1 : 0, 0, 0]) mirror([0, sy < 0 ? 1 : 0, 0])
                translate([0, 0, z_base]) linear_extrude(z_base_modulo - z_base)
                    polygon([[cara_lat - 0.01, cubo/2 - riel + 0.01], [cubo/2 - 0.01, cubo/2 - riel + 0.01], [cara_lat - 0.01, cubo/2 - riel - (cubo/2 - cara_lat)]]);
        }
        for (sx = [-1, 1], sy = [-1, 1]) tornillo_lateral(sx, sy, z_tornillo_abajo);
        // laterales ±X: isogrid abierto y agujeros ciegos para los sensores
        for (sx = [-1, 1]) en_lateral_x(sx) iso_pared(iso_v0, iso_v1);
        // canales de tuercas de la traversa de la base (ventana en -Y) y paso de cables
        en_base() canal_tuercas_local(-36, 36);
        translate([-3, -25, z_base - 1]) cube([6, 50, g_lat + 2]);
        // agujeros de los pivotes de centrado del módulo
        for (sx = [-1, 1], sy = [-1, 1]) translate([sx*c_riel, sy*c_riel, z_base_modulo - 5.5]) cylinder(d=3.4, h=6, $fn=24);
    }
}

// ----------------------------------------------------------- 9. LATERAL ±Y
// Delante y detrás. Va de la base a la tapa del módulo y une las dos piezas con
// 4 tornillos M3 × 10 (en los marcos de los lados). El centro es el mismo
// isogrid abierto que los laterales ±X: se ve el mecanismo (delante) o el servo
// (detrás) y tiene 15 agujeros para atornillar sensores.
// Dibujado en la cara +Y; el de -Y es la misma pieza girada.
module lateral_y() {
    xr = cubo/2 - riel;                         // = 41,5, entre los rieles
    difference() {
        translate([-xr, cara_lat - g_lat, z_suelo]) cube([2*xr, g_lat, alto_cubo - tapa - z_suelo]);
        en_lateral_y(1) iso_pared(iso_v0, iso_v1_y);
        for (sx = [-1, 1], z = [z_tornillo_abajo, z_tornillo_arriba])
            translate([sx*x_tornillo_lat, cara_lat + 1, z]) rotate([90, 0, 0]) cylinder(d=3.4, h=g_lat + 2, $fn=20);
    }
}

// ---------------------------------------------------------- 10. BANDEJAS
// Entran deslizando por las ranuras de los laterales ±X. Rejilla de agujeros de
// Ø2,6 cada 5 mm (tornillos M2,5, M3 roscando o bridas finas), ranuras para
// bridas y un hueco atrás para pasar cables entre bandejas.
module bandeja_base(rejilla=true, x_sin_rejilla=[99, 99]) {
    l = bandeja_lado/2;
    difference() {
        linear_extrude(g_bandeja) offset(r=2) offset(delta=-2) square(bandeja_lado, center=true);
        if (rejilla) for (x = [-35 : 5 : 35], y = [-35 : 5 : 35])
            if (!(abs(x) <= 10 && y > 28) && !(x >= x_sin_rejilla[0] && x <= x_sin_rejilla[1]))
                translate([x, y, -1]) cylinder(d=2.6, h=g_bandeja + 2, $fn=12);
        translate([-10, l - 7, -1]) cube([20, 8, g_bandeja + 2]);                               // paso de cables
        for (x = [-30, 30], y = [-20, 0, 20]) translate([x - 0.9, y - 2, -1]) cube([1.8, 4, g_bandeja + 2]);   // bridas
    }
}
module bandeja() { bandeja_base(); }
// Bandeja de potencia: cuna para una 18650 (a la izquierda) y rejilla para el
// cargador y el buck (a la derecha).
module bandeja_18650() {
    xc = -20;  r = 18.6/2 + 0.3;  zc = g_bandeja + r + 0.4;
    difference() {
        union() {
            bandeja_base(x_sin_rejilla=[-35, -5]);
            for (y = [-24, 24]) translate([xc - 12, y - 3, 0]) cube([24, 6, zc]);
        }
        translate([xc, -40, zc]) rotate([-90, 0, 0]) cylinder(r=r, h=80, $fn=64);
        for (y = [-31, -17, 17, 31]) translate([xc - 13.5, y - 2, -1]) cube([1.8, 4, g_bandeja + 2]);   // bridas
        for (y = [-31, -17, 17, 31]) translate([xc + 11.7, y - 2, -1]) cube([1.8, 4, g_bandeja + 2]);
    }
}

// ---------------------------------------------------------- 11. TRAVERSA
// Se atornilla en cualquier cara con 2 tornillos M3 × 8 a las tuercas del
// canal, a la altura que quieras. Rejilla de Ø2,2 cada 5 mm para el sensor
// (tornillos M2 roscando en el plástico o bridas finas).
module traversa() {
    difference() {
        hull() for (x = [-1, 1]) translate([x*(traversa_largo/2 - traversa_ancho/2), 0, 0]) cylinder(d=traversa_ancho, h=g_traversa, $fn=40);
        for (sx = [-1, 1]) hull() for (d = [-1, 1]) translate([sx*x_canal + d, 0, -1]) cylinder(d=3.4, h=g_traversa + 2, $fn=20);
        for (x = [-25 : 5 : 25], y = [-3, 3]) translate([x, y, -1]) cylinder(d=2.2, h=g_traversa + 2, $fn=12);
    }
}

// =============================================================================
//  MONTAJE (con piezas compradas en gris, solo para ver)
// =============================================================================
module servo_mg996r(theta, con_pasador=true) {
    color("RoyalBlue") {
        translate([-servo_largo/2, y_apoyo - servo_alto_delante, zc - servo_ancho/2])
            cube([servo_largo, servo_alto_delante + servo_alto_detras, servo_ancho]);
        translate([-servo_largo_orejetas/2, y_apoyo - servo_grosor_orejetas, zc - servo_ancho/2 + 0.5])
            cube([servo_largo_orejetas, servo_grosor_orejetas, servo_ancho - 1]);     // orejetas
    }
    color("Gainsboro") translate([x_eje_servo, y_apoyo - servo_alto_delante + 0.01, zc])
        rotate([90, 0, 0]) cylinder(d=6, h=bocina_cara - servo_alto_delante - 2);    // eje estriado
    color("White") translate([x_eje_servo, y_bocina, zc]) rotate([0, theta, 0]) bocina_mg996r();
    // pasador M2 (tornillo) en el agujero de la bocina
    if (con_pasador) color("DimGray") translate([x_eje_servo + radio_bocina*sin(theta), y_bocina + 2.5, zc + radio_bocina*cos(theta)])
        rotate([90, 0, 0]) cylinder(d=2, h=12);
}
// bocina de un brazo, cortada 3,5 mm más allá del agujero (origen: eje, cara exterior)
module bocina_mg996r() {
    rotate([-90, 0, 0]) cylinder(d=10, h=6);                                          // cubo
    hull() { rotate([-90, 0, 0]) cylinder(d=9, h=2.5);
             translate([0, 0, radio_bocina + 1]) rotate([-90, 0, 0]) cylinder(d=5, h=2.5); }
}

module montaje_modulo(phi) {
    zs = z_corredera(phi);
    pL = punta(phi);
    color("Silver") modulo_fijo();
    // paneles (soporte + placa solar)
    for (lado = [-1, 1]) {
        translate([lado*eje_x, 0, eje_z]) rotate([0, -lado*phi, 0]) translate([-lado*eje_x, 0, -eje_z]) {
            color("Coral") if (lado < 0) panel_xneg(); else panel_xpos();
            color("MidnightBlue") translate([lado*(55 + placa_grosor/2), 0, eje_z - ph/2 - 1])
                cube([placa_grosor, placa_ancho, placa_alto], center=true);
        }
    }
    color("MediumSeaGreen") translate([0, 0, zs]) corredera();
    // bielas: de la punta de cada palanca al pivote de la corredera
    for (lado = [-1, 1]) {
        p = [-lado*pL[0], pL[1]];          // pL es la punta del lado X- (x negativa)
        q = [lado*s, zs];
        a = atan2(q[1] - p[1], q[0] - p[0]);
        color("LightSteelBlue") translate([p[0], y_biela, p[1]]) rotate([0, -a, 0]) rotate([90, 0, 0]) biela();
    }
    // ejes de bisagra (acero)
    color("DimGray") for (sx = [-1, 1]) translate([sx*eje_x, -cubo/2, eje_z]) rotate([-90, 0, 0]) cylinder(d=d_eje, h=cubo);
    servo_mg996r(ang_servo(phi));
}

module montaje_cubesat(phi) {
    montaje_modulo(phi);
    color("Silver") cuerpo();
    if (!sin_laterales_y) for (sy = [-1, 1]) color("Silver", 0.95) mirror([0, sy < 0 ? 1 : 0, 0]) lateral_y();
    // bandejas: potencia abajo (ranura 0), ordenador de vuelo (6) y una libre (10)
    color("SandyBrown") translate([0, 0, z_bandeja(0)]) bandeja_18650();
    color("Wheat") for (k = [6, 10]) translate([0, 0, z_bandeja(k)]) bandeja();
    color("DarkSlateGray") translate([-20, -32.5, z_bandeja(0) + g_bandeja + 9.7]) rotate([-90, 0, 0]) cylinder(d=18.6, h=65);  // 18650
    // traversa de ejemplo en la base
    color("Gold") {
        en_base() translate([0, 10, 0]) mirror([0, 0, 1]) traversa();
    }
}

// =============================================================================
//  ORIENTACIÓN PARA IMPRIMIR (sin soportes de la impresora)
// =============================================================================
module imprimir(nombre) {
    // boca abajo: la tapa sobre la cama
    if (nombre == "modulo_superior")     translate([0, 0, alto_cubo]) rotate([180, 0, 0]) modulo_superior();
    if (nombre == "panel_xneg")          translate([0, 0, 55]) rotate([0, -90, 0]) panel_xneg();
    if (nombre == "panel_xpos")          translate([0, 0, 55]) rotate([0, 90, 0]) panel_xpos();
    if (nombre == "biela")               biela();
    if (nombre == "cuerpo")              translate([0, 0, cubo/2]) rotate([90, 0, 0]) cuerpo();     // de lado, sobre la cara -Y
    if (nombre == "lateral_y")           translate([0, 0, cara_lat]) rotate([-90, 0, 0]) lateral_y();   // cara de fuera sobre la cama
    if (nombre == "bandeja")             bandeja();
    if (nombre == "bandeja_18650")       bandeja_18650();
    if (nombre == "traversa")            traversa();
    if (nombre == "prueba_holgura")      prueba_holgura();
}

if (PIEZA == "montaje") montaje_cubesat(phi_actual);
else if (PIEZA == "montaje_modulo") montaje_modulo(phi_actual);
else if (PIEZA == "todas_para_imprimir") {     // solo para ver todas las piezas juntas (no caben en una cama)
    imprimir("modulo_superior");
    translate([125, 0, 0]) imprimir("cuerpo");
    translate([-110, 0, 0]) imprimir("lateral_y");
    translate([-110, 115, 0]) imprimir("lateral_y");
    translate([0, 115, 0]) imprimir("bandeja_18650");
    translate([90, 115, 0]) imprimir("bandeja");
    translate([180, 115, 0]) imprimir("bandeja");
    for (i = [0 : 2]) translate([240, -40 + i*20, 0]) imprimir("traversa");
    translate([-60, -150, 0]) imprimir("panel_xneg");
    translate([45, -150, 0]) imprimir("panel_xpos");
    for (i = [0, 1]) translate([140, -80 + i*10, 0]) imprimir("biela");
    translate([170, -80, 0]) imprimir("prueba_holgura");
}
else imprimir(PIEZA);
