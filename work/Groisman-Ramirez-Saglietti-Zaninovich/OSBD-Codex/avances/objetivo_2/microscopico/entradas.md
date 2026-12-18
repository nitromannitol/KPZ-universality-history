# Precios para entradas con crecimiento lineal

## 1. Una cota que permite cualquier coeficiente fijo

Usamos las unidades de la celda de [muestreo](muestreo.md). La duración de referencia es $S=R^{3/2}$, la unidad espacial $R$, la de alturas $B=\sqrt R$. En las coordenadas $x=x_C(i,t)$ de la celda tomamos una losa de relojes frescos de duración $\lambda S$, $0<\lambda\le1$. El premio máximo centrado dividido por $B$ se escribe $P(x,y)$, con la coordenada final $y$ relativa a su tiempo. Para todo $A>0$ fijo, en $R$ suficientemente grande según $A$, hay una variable $V\ge1$ de esos relojes con momentos de todo orden fijo uniformemente acotados tal que
$$
          P(x,y)\le V(1+|y|)^{1/20}-A|x-y|
                                        \quad\text{para todo }x,y.
 \tag{LinealFresca}
$$
En efecto, en una losa de duración $S$ que la incluye usamos (Trayecto) de [coronas §1](../coronas.md) a pendientes $r_0\pm A/\sqrt R$, tirando el descuento de oscilación. Los dos marcos móviles están a distancia $O_A(1)$ en estas unidades, por (CU). Al volver al precio $r_0$ el término de tangente, según el signo, vale
$$
    \frac{\lambda S\,[v(r_0+\gamma)-v(r_0)-c\gamma]}{\sqrt R}
                         -\gamma\sqrt R(y-x),\qquad
                      \gamma=\pm A/\sqrt R .
$$
Se toma el mínimo y se absorbe el primer costo en $V$. Para que la variable sólo use la losa solicitada, se puede tomar la mínima constante suficiente, con piso uno. Las cotas de (Trayecto) y (Enlace) a pendiente $r_0$ se pueden tratar del mismo modo para una duración fijada.


Sea $f$ una entrada determinista con $|f(x)|\le C_0(1+|x|)$ y $F(y)=\max_x(f(x)+P(x,y))$. Entonces
$$
          |F(y)|\le C_{C_0} V(1+|y|),\qquad
          |x-y|\le C_{C_0} V(1+|y|)\quad\text{en cada ganador}.
 \tag{Crecer}
$$
Aumentamos $V$ para incluir (Enlace). Tomando $A=C_0+1$ obtenemos el techo con descuento $-|x-y|$. Para el piso usamos el enlace con oscilación y pérdida $\le C V(1+|y|)^{1/20}$, que permite evaluar el dato inferior. Esto prueba las cotas. En particular, en una celda con la acotación de [muestreo](muestreo.md),
$$
    \mathbb E[Z_C^2\mid\mathcal F_{-T_C}]\le C_L R,\qquad
                          p_C\le C_L\sqrt R,
 \tag{CostoMadre}
$$
por evaluación de ambas entradas en las puntas terminales, ya que las constantes de anclaje se cancelan. La primera desigualdad es para la continuación ordinaria.

Si $\lambda$ está en un compacto de $(0,1]$, la oscilación de $F$ en cada compacto a distancia $\le h$ es pequeña en probabilidad al bajar $h$ después de crecer $R$, uniformemente en $f$. En efecto por (Crecer) primero se localizan todos los ganadores en un compacto y allí basta el módulo de $P$ en la salida y acceso simultáneo por [módulo §1](../cuantitativo/modulo.md). El argumento sólo usa un máximo con el mismo conjunto de candidatos.


## 2. Conservar dos precios separados y alisar las entradas

Partimos de dos entradas admisibles $f^+,f^-$ de una misma celda. En una fracción inicial $a$ de su duración, $0<a<1/10$ suficientemente pequeña y fija, usamos la continuación ordinaria. Escribimos $g^\pm$ para las dos salidas. Tomamos dos posiciones
$$
                 z_1=-D-2,\qquad z_2=D+2
$$
y en cada corte el sitio de coordenada más próxima. Con probabilidad al menos $3/4$, en ambos perfiles se tiene
$$
 |g^\pm(x)|\le C(1+|x|),\qquad
 (g^--g^+)(z_2)-(g^--g^+)(z_1)\ge d_0 .
 \tag{DosPrecios}
$$
En efecto fijamos un tope para la variable de (Trayecto) y (Enlace) en unidades de $S$ con fallo $<1/10$. Para $y$ de módulo $\le D+3$ y en las dos entradas, el premio con entrada desde $x$ es a lo sumo
$$
         C_{D,L}+L |x-y|- k(2a)^{-1/3}|x-y| .
$$
El enlace da un piso $-C_{D,L}$ en el máximo, con constantes que incluyen aquel tope y son independientes de $a$ al tomar $S\ge1/a$. Se elige $a$ para que todos los ganadores hacia $z_i$ partan a distancia $<1$ de la posición $z_i$. La diferencia de salidas en cada $z_i$ está entre las diferencias de las dos entradas en los respectivos ganadores por evaluación cruzada. El orden de esa diferencia inicial y la masa suficiente dan la segunda conclusión. La primera se pide por (Crecer) con fallo adicional $<1/10$.

Para cualquier precisión fija $\epsilon>0$ podemos además exigir oscilación de ambos $g^\pm$ a lo sumo $\epsilon$ dentro del radio $u$ de cada $z_i$, con probabilidad conjunta con (DosPrecios) al menos $2/3$, para $u$ suficientemente chico y $R$ suficientemente grande. Es la última afirmación de §1 ahora con $a$ ya fijada.

