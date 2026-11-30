include <../cad/cubesat_1u.scad>
PARTE = "";
if (PARTE=="tapa") estructura_superior();
if (PARTE=="pared") pared_servo();
if (PARTE=="tubos") tubos_guia();
if (PARTE=="servo") {
    translate([-servo_largo/2, y_apoyo - servo_alto_delante, zc - servo_ancho/2]) cube([servo_largo, servo_alto_delante + servo_alto_detras, servo_ancho]);
    translate([-servo_largo_orejetas/2, y_apoyo - servo_grosor_orejetas, zc - servo_ancho/2 + 0.5]) cube([servo_largo_orejetas, servo_grosor_orejetas, servo_ancho - 1]);
    translate([x_eje_servo, y_apoyo - servo_alto_delante + 0.01, zc]) rotate([90, 0, 0]) cylinder(d=6, h=bocina_cara - servo_alto_delante - 2);
}
if (PARTE=="ejes") for (sx = [-1, 1]) translate([sx*eje_x, -cubo/2, eje_z]) rotate([-90, 0, 0]) cylinder(d=d_eje, h=cubo);
if (PARTE=="bocina") bocina_mg996r();
if (PARTE=="pasador") translate([0, 2.5, radio_bocina]) rotate([90, 0, 0]) cylinder(d=2, h=12);
if (PARTE=="panelL") panel_xneg();
if (PARTE=="panelR") panel_xpos();
if (PARTE=="corredera") corredera();
if (PARTE=="biela") biela();
if (PARTE=="cuerpo") cuerpo();
if (PARTE=="latYpos") lateral_y();
if (PARTE=="latYneg") mirror([0, 1, 0]) lateral_y();
if (PARTE=="bandeja18650") translate([0, 0, z_bandeja(0)]) bandeja_18650();
if (PARTE=="bandeja") bandeja();
if (PARTE=="bateria") translate([-20, -32.5, z_bandeja(0) + g_bandeja + 9.7]) rotate([-90, 0, 0]) cylinder(d=18.6, h=65);
if (PARTE=="traversa") en_base() translate([0, 10, 0]) mirror([0, 0, 1]) traversa();
echo(datos = [zc, eje_x, eje_z, L, a0, s, R, radio_bocina, y_biela, x_eje_servo, y_bocina, z_bandeja(6), z_bandeja(10), placa_ancho, placa_alto, ph]);
