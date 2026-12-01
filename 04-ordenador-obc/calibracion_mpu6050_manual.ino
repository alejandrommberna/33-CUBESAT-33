/*
  Calibración del MPU6050 paso a paso (versión de Luis Llamas, corregida)
  Los cambios respecto al original están marcados con  // CAMBIO

  Cómo usarlo:
  1. Desconecta el USB unos segundos y vuelve a conectarlo (con reset no
     basta). Así el MPU arranca con los offsets de fábrica y el bit 0 original.
  2. Placa PLANA, QUIETA y con el chip boca arriba (eje Z hacia arriba).
  3. Monitor serie a 115200, envía cualquier carácter.
  4. Espera a que ax y ay estén cerca de 0, az cerca de 16384 y los giros
     cerca de 0, y a que los offsets solo bailen ±2 (acel.) o ±1 (giro).
  5. Copia los offsets de esa última línea.
*/

// Librerias I2C para controlar el mpu6050
// la libreria MPU6050.h necesita I2Cdev.h, I2Cdev.h necesita Wire.h
#include "I2Cdev.h"
#include "MPU6050.h"
#include "Wire.h"

// La dirección del MPU6050 puede ser 0x68 o 0x69, dependiendo
// del estado de AD0. Si no se especifica, 0x68 estará implicito
MPU6050 sensor;

// Valores RAW (sin procesar) del acelerometro y giroscopio en los ejes x,y,z
// CAMBIO: int16_t en vez de int. En un Arduino UNO un int ocupa 16 bits,
// pero en el ESP32 ocupa 32, y la librería escribe exactamente 16 bits.
int16_t ax, ay, az;
int16_t gx, gy, gz;

//Variables usadas por el filtro pasa bajos
long f_ax, f_ay, f_az;
int p_ax, p_ay, p_az;
long f_gx, f_gy, f_gz;
int p_gx, p_gy, p_gz;
int counter = 0;

//Valor de los offsets
int ax_o, ay_o, az_o;
int gx_o, gy_o, gz_o;

void setup() {
  // CAMBIO: 115200, la misma velocidad que los mensajes de arranque del ESP32
  Serial.begin(115200);   //Iniciando puerto serial
  Wire.begin();           //Iniciando I2C
  sensor.initialize();    //Iniciando el sensor

  // CAMBIO: avisar también cuando falla. Tu chip no devuelve 0x68 en
  // WHO_AM_I (clon / compatible), pero funciona igual, así que seguimos.
  if (sensor.testConnection()) Serial.println("Sensor iniciado correctamente");
  else Serial.println("Aviso: testConnection() falla (chip compatible, no original). Sigo igualmente.");

  // Leer los offsets anteriores
  ax_o = sensor.getXAccelOffset();
  ay_o = sensor.getYAccelOffset();
  az_o = sensor.getZAccelOffset();
  gx_o = sensor.getXGyroOffset();
  gy_o = sensor.getYGyroOffset();
  gz_o = sensor.getZGyroOffset();

  Serial.println("Offsets:");
  Serial.print(ax_o); Serial.print("\t");
  Serial.print(ay_o); Serial.print("\t");
  Serial.print(az_o); Serial.print("\t");
  Serial.print(gx_o); Serial.print("\t");
  Serial.print(gy_o); Serial.print("\t");
  Serial.println(gz_o);

  // CAMBIO: los "nn" del original eran saltos de línea "\n" que perdieron
  // la barra al copiar el código de la web
  Serial.println("\nEnvie cualquier caracter para empezar la calibracion\n");
  // Espera un caracter para empezar a calibrar
  while (true) { if (Serial.available()) break; delay(10); }
  Serial.println("Calibrando, no mover IMU");

  // CAMBIO: precargar el filtro con una lectura real. Si arranca en 0, la
  // primera media sale baja (en tu prueba az = 16173) y la primera
  // corrección va en la dirección equivocada.
  sensor.getAcceleration(&ax, &ay, &az);
  sensor.getRotation(&gx, &gy, &gz);
  f_ax = (long)ax * 32;  f_ay = (long)ay * 32;  f_az = (long)az * 32;
  f_gx = (long)gx * 8;   f_gy = (long)gy * 8;   f_gz = (long)gz * 8;
}

void loop() {
  // Leer las aceleraciones y velocidades angulares
  sensor.getAcceleration(&ax, &ay, &az);
  sensor.getRotation(&gx, &gy, &gz);

  // Filtrar las lecturas (media móvil exponencial: 1/32 acel., 1/8 giro)
  f_ax = f_ax - (f_ax >> 5) + ax;
  p_ax = f_ax >> 5;

  f_ay = f_ay - (f_ay >> 5) + ay;
  p_ay = f_ay >> 5;

  f_az = f_az - (f_az >> 5) + az;
  p_az = f_az >> 5;

  f_gx = f_gx - (f_gx >> 3) + gx;
  p_gx = f_gx >> 3;

  f_gy = f_gy - (f_gy >> 3) + gy;
  p_gy = f_gy >> 3;

  f_gz = f_gz - (f_gz >> 3) + gz;
  p_gz = f_gz >> 3;

  //Cada 100 lecturas corregir el offset
  if (counter == 100) {
    // CAMBIO: "\t" en vez de "t", y además se imprimen los offsets con los
    // que se ha obtenido esta media (son los que tienes que copiar al final)
    Serial.print("promedio:\t");
    Serial.print(p_ax); Serial.print("\t");
    Serial.print(p_ay); Serial.print("\t");
    Serial.print(p_az); Serial.print("\t");
    Serial.print(p_gx); Serial.print("\t");
    Serial.print(p_gy); Serial.print("\t");
    Serial.print(p_gz);
    Serial.print("\t| offsets:\t");
    Serial.print(ax_o); Serial.print("\t");
    Serial.print(ay_o); Serial.print("\t");
    Serial.print(az_o); Serial.print("\t");
    Serial.print(gx_o); Serial.print("\t");
    Serial.print(gy_o); Serial.print("\t");
    Serial.println(gz_o);

    //Calibrar el acelerometro a 1g en el eje z (ajustar el offset)
    // CAMBIO CLAVE: pasos de 2 en vez de 1. El bit 0 de los offsets del
    // acelerómetro está reservado (compensación de temperatura). Con pasos
    // de 1 cambiaba en cada corrección y la lectura saltaba ~1080 LSB arriba
    // y abajo. Sumando o restando 2, el bit 0 se queda siempre como estaba.
    if (p_ax > 0) ax_o -= 2;
    else          ax_o += 2;
    if (p_ay > 0) ay_o -= 2;
    else          ay_o += 2;
    if (p_az - 16384 > 0) az_o -= 2;
    else                  az_o += 2;

    sensor.setXAccelOffset(ax_o);
    sensor.setYAccelOffset(ay_o);
    sensor.setZAccelOffset(az_o);

    //Calibrar el giroscopio a 0º/s en todos los ejes (ajustar el offset)
    // (aquí no hay bit reservado, los pasos de 1 están bien)
    if (p_gx > 0) gx_o--;
    else {gx_o++;}
    if (p_gy > 0) gy_o--;
    else {gy_o++;}
    if (p_gz > 0) gz_o--;
    else {gz_o++;}

    sensor.setXGyroOffset(gx_o);
    sensor.setYGyroOffset(gy_o);
    sensor.setZGyroOffset(gz_o);

    counter = 0;
  }
  counter++;
}
