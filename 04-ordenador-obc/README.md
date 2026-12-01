# 04 · Ordenador de a bordo (OBC)

Control del satélite y gestión de datos.

**MPU6050:**

Primero calibraremos el sensor, ya que este es posible que no esté horizontal al 100%. Para solucionar este problema, se pueden configurar OFFSETS y compensar los errores que podamos tener. 

Lo que hará este programa será calcular los valores de offset intentando elimianr el error con la medida real, es decir teoricamente perseguirá ax=0,ay=0,az=1g y gx=0,gy=0,gz=0.

Deberemos colocar el sensor en posición horizontal, el programa realizará 100 lecturas y comprobaremos si los valores son cercanos a los valores que deseamos leer. 





***queda saber el ángulo de inclinación con el acelerómetro, ángulo de rotación usando el giroscopio, implementando u filtro de complemento acelerómetro + giroscopio*** 

<https://naylampmechatronics.com/blog/45_tutorial-mpu6050-acelerometro-y-giroscopio.html>









-Después de calibrar, estos son los offsets:

mpu.initialize();

mpu.setXAccelOffset(4738);

mpu.setYAccelOffset(5964);

mpu.setZAccelOffset(8340);

mpu.setXGyroOffset(228);

mpu.setYGyroOffset(-93);

mpu.setZGyroOffset(52);









Rueda de reaccion: 

<https://www.youtube.com/watch?v=j6XKsEPyX3o&t=1s>
