# 06 · Actitud (ADCS)

## **MPU6050:**

Primero calibraremos el sensor, ya que este es posible que no esté horizontal al 100%. Para solucionar este problema, se pueden configurar OFFSETS y compensar los errores que podamos tener.

Lo que hará este programa será calcular los valores de offset intentando elimianr el error con la medida real, es decir teoricamente perseguirá ax=0,ay=0,az=1g y gx=0,gy=0,gz=0.

Deberemos colocar el sensor en posición horizontal, el programa realizará 100 lecturas y comprobaremos si los valores son cercanos a los valores que deseamos leer.

-Después de calibrar, estos son los offsets:

mpu.setXAccelOffset(4738);

mpu.setYAccelOffset(5964);

mpu.setZAccelOffset(8340);

mpu.setXGyroOffset(228);

mpu.setYGyroOffset(-93);

mpu.setZGyroOffset(52);

**Filtro de complemento acelerómetro + giroscopio:**

Este filtro es el más usado por su fácil implementación, usaremos el ángulo calculado por el giroscopio + el ángulo calculado por el acelerómetro. 

Esta combinación es debida a que si usamos solo la lectura del acelerómetro, nuestras lecturas serán susceptibles de movimientos rápidos del IMU o fuerzas externas. A si mismo, si usamos solo las lecturas del giroscopio el drift será muy grande.

La ecuación para calcular el ángulo usando el filtro de complemento es: 

![imagen 20261201 174948](imagenes/imagen-20261201-174948.png)

De esta manera estaríamos aplicando un filtro pasa bajos al acelerómetro, amortiguando las variaciones bruscas de aceleración. Y el ángulo calculado por el giroscopio tiene un filtro pasa alto, teniendo gran influencia cuando hay rotaciones rápidas. 



<https://www.youtube.com/watch?v=j6XKsEPyX3o&t=1s>



## **Reaction Wheel:**

La rueda de reacción es un motor con un volante de inercia, si acelera la rueda en un sentido, el cubesat girara en el contrario, esto sirve para apuntar el cubesat donde queramos.

En cubesat profesionales se utilizan 3 ejes, con los que se controlan x y z. En un cubesat amateur carece de sentido por la limitación de simularlo en casa. 



![whatsapp image 2026 12 02 at 02.22.31 2](imagenes/whatsapp-image-2026-12-02-at-02.22.31-2.jpeg)

Para apuntar el cubesat donde nosotros queramos, necesitaremos el ángulo del MPU6050 y con un **DRV8833** controláremos del motor a diferentes velocidades. 

## **DRV8833:**
