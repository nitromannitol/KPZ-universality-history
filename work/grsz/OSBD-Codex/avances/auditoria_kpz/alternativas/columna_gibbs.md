# Contacto con una columna a través de dos puentes

Sustitución del corolario 1.3 de la nota de densidades en N297 y N317. No se pretende demostrar la dominación para sucesos generales del proceso de incrementos. La nueva desigualdad se usa para el único suceso donde hace falta.

## 1. Comparación

Para tratar los contactos con $G(x)=A(x,1-w;y,1)$ basta una comparación para **barreras superiores** de sus incrementos. La misma estimación vale para la columna de $R$. Dado $z$, fijemos $D=w^{2/3}$ y levantemos la ley de $G$ a la del ensamble de líneas parabólicas de Airy por la representación anterior. Sólo se usa la ley de esta columna y se puede hacer la construcción independientemente de todas las variables auxiliares independientes de ella. Sean
$$
     m_\pm=\frac{G(z\pm D)-G(z)}D.
$$
Fijamos el exterior a la primera línea en $(z-D,z+D)$, incluidas las líneas inferiores, y el valor $G(z)$. Si $B_-,B_+$ son dos brownianos independientes anclados en cero de varianza dos por unidad, para cualesquiera barreras continuas $b_\pm$ fijas se cumple
$$
 \begin{aligned}
 &\mathbb P\{G(z\pm t)-G(z)\le b_\pm(t),\quad 0\le t\le D/2
                              \mid \text{datos fijados}\}\\
 &\qquad\le 2\,\mathbb P_B\{B_\pm(t)+m_\pm t\le b_\pm(t),
                                    \quad 0\le t\le D/2\}.
 \end{aligned}
 \tag{Columna}
$$
Se piden ambos signos a la vez. También se admiten intervalos de prueba más cortos.

Por [Corwin y Hammond, versión 2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12), antes de fijar el centro la primera curva en ese intervalo tiene ley de puente browniano entre los dos extremos condicionado a permanecer estrictamente sobre la segunda. En esa referencia se multiplica la curva parabólica por $2^{-1/2}$ para usar varianza uno. En nuestras unidades la varianza es dos y se conserva al cambiar las escalas por $w^{1/3},w^{2/3}$ e invertir el eje. Al fijar el centro quedan dos puentes independientes sometidos cada uno a la correspondiente condición inferior.

Para ver que se puede quitar esa condición en un mayorante, en cada malla finita los valores del puente se generan de izquierda a derecha por interpolación entre el último valor y el extremo final, más normales independientes con coeficientes positivos. Son funciones crecientes de esas normales. Dos pruebas crecientes de variables independientes tienen covarianza no negativa por inducción, empezando con la fórmula de covarianza con dos copias de una variable. Una creciente y otra decreciente tienen covarianza no positiva. Pasando a un conjunto numerable denso y escribiendo la separación estricta de la segunda línea como unión de márgenes uniformes positivos se obtiene la desigualdad también para las pruebas continuas en tiempo. La prueba superior de (Columna) es decreciente y la condición inferior es creciente. Queda por comparar los puentes libres. En su primera mitad leída desde $z$, el puente con deriva de la cuerda tiene densidad a lo sumo $\sqrt 2$ respecto del browniano con esa deriva. Es el cociente de la densidad de alcanzar el extremo en la mitad restante por la inicial en el tiempo total, evaluada esta última en la media. El producto da (Columna).

Separadamente, para $K(x)=G(x)+(x-y)^2/w$,
$$
 \mathbb P\left\{\sup_{|x-z|\le h}|K(x)-K(z)|>b\sqrt h\right\}
       \le C e^{-c b^2},\qquad h>0,\quad b\ge1.
 \tag{Módulo-columna}
$$
En efecto, [DOV v7, (104)](https://arxiv.org/pdf/1812.00309v7#page=57) en la escala de la duración da la misma cota entre dos puntos con $h$ su distancia, con constantes absolutas. El cambio de escala en altura cancela la raíz del espacial. En ambas mitades del intervalo se suman los fallos en las aristas de paso $2^{-n}h$ a tolerancia $C_0(b+\sqrt n)2^{-n/2}\sqrt h$. Hay $O(2^n)$ aristas por nivel. Basta tomar $C_0$ grande y sumar los incrementos a lo largo de las mallas, ajustando después las constantes.

## 2. En la prueba de unicidad

En N297, con $w\ge\gamma$ y $|z|\le C+L$, se puede reemplazar el párrafo anterior a (Dos-máximos) por el siguiente.

En $[z-2q,z+q]$ las oscilaciones de $C_1,C_2,G_i$ son a lo sumo $\alpha$ salvo excepción rápida. Para $C_1,C_2$ basta reflexión. Para $G_i$ aplicamos (Módulo-columna) con $h=2q$ y $b=u$, usando $w\ge\gamma$. El costo de la parábola es $O_\gamma((1+L)q)=o(\alpha)$ y $\alpha/\sqrt q=u^{5/2}$. En $h=D$ con el mismo $b$ resulta además $|m_\pm|\le C_\gamma(1+L+u)$ salvo excepción rápida.

Tras deducir (Dos-máximos), se procede así.

Restrinjamos estas condiciones a $|x-z|\le u^{-28}<D/2$. Se pagan los fallos del módulo y de las pendientes en la ley original. Para el resto basta la prueba superior de (Dos-máximos), conservando la segunda desigualdad y la cota de las pendientes. A $C_1,C_2$ fijados se puede aplicar (Columna) a la primera desigualdad. En ese mayorante, dados el exterior de la columna y su centro, $C_1,C_2$ siguen siendo los brownianos independientes originales y los incrementos sustitutos de $G_i$ usan dos nuevos brownianos independientes con las derivas $m_\pm$. En cada rama reescalamos el tiempo a duración uno y multiplicamos las alturas por $u^{14}$. Las derivas resultantes son acotadas, ya que $L=u^{10}$.

El costo tras reflexión sigue siendo $C_\gamma(4\alpha u^{14})^4$. Las dos derivas de una columna pueden ser distintas. Se usa la cota uniforme **condicional a los extremos**, y se promedia al final el producto de las dos probabilidades. No se pide independencia de las pendientes ni independencia de las dos ramas de la curva de Airy.

## 3. Con tiempos y etiquetas variables

En N317 §5.2 se usa $w\ge 1/u$, $|y|+|z|\le C u^{10}$, $\alpha=\sqrt\ell u^4$ y $q=\ell u^3$. El incremento de la parábola entre dos puntos a distancia a lo sumo $D$ del centro tiene constante Lipschitz $\le C u^{11}$, de modo que su oscilación en $[z-4q,z+3q]$ es $o(\alpha)$. La misma prueba con $b=u$, primero en $h=4q$ y luego en $h=D$, permite la excepción $C e^{-cu^2}$ y las cotas
$$
 \operatorname{osc}_{[z-4q,z+3q]}G\le \alpha,\qquad
                  |m_\pm|\le C u^{11}.
$$
En el segundo caso $u/\sqrt D\le u^{4/3}$. Como $u^{-28}<D/2$, (Columna) y la reflexión a derivas acotadas tras reescalar dan el costo $C(5\alpha u^{14})^4$. El mismo argumento vale para el intercambio con derivas crecientes de N323 §2.

En particular no se ha usado (Columna) para el suceso de oscilación pequeña, que contiene dos desigualdades de signo distinto. Se exige ese control al principio y tras inferir la barrera con centro fijo se descarta de los requisitos impuestos a los puentes. Se conserva la prueba superior en esos puentes y todos los requisitos sobre $C_1,C_2$ que no dependan de ellos.

