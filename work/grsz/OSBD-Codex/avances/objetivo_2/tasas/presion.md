# Resto de potencia para las dos presiones

Con las definiciones de [coeficiente §1](../coeficiente.md), en cada compacto interior de pendientes y para $c=v'(r)$, se cumple con algún $\epsilon>0$
$$
 \boxed{\quad
 \left|\frac{\Delta_b(r)}{b^3}-\frac{\chi(r)^2 v''(r)}{24}\right|
 +\left|\frac{L_c(b)-b g(c)}{b^3}-\frac{\chi(r)^2 v''(r)}{24}\right|
                  \le C b^\epsilon .
 \quad}
 \tag{PresionPotencia}
$$
Se usa (CU) o su verificación separada del tomo III. La vía de [E, §10](../../../notas/E/OSBD_limite_singular.md) ya dio los dos límites sin tasa en el tomo I. Vamos a iterar la versión con una observación central del balance de aquella prueba, sin usar las leyes límite de la semilla ni los límites de presiones centradas.

## 1. Iteración de las losas

Usamos [losa](losa.md) y el funcional $\mathcal D$ de [máximos](maximos.md). Para una matriz de una losa y un vector determinista no negativo de soporte finito ponemos
$$
               (P_K a)_i=\max_k e^{K_{ik}}a_k .
$$
También el nuevo vector tiene soporte finito casi seguramente por el cono de orígenes de cada sitio pedido. En falta de acceso $e^{K_{ik}}=0$. Por composición de máximos,
$$
       \mathbb E_K\mathcal D(P_K a)
              =\mathbb E\max_k a_k e^{(KW)_k}.
$$
Así (MaximosPropios) da
$$
      (\Lambda-C b^\beta)\mathcal D(a)
      \le \mathbb E_K\mathcal D(P_K a)
      \le(\Lambda+C b^\beta)\mathcal D(a),\qquad
           \Lambda=e^{\chi(r)^2 v''(r)/24}.
$$
Partimos del dato $a_i=\mathbf1_{i=0}$ y usamos $l$ losas independientes hacia atrás, obteniendo $a^{(l)}$. En cada una los índices físicos de salida están trasladados en $m=\lfloor c t\rfloor$ respecto del sistema de partida, con $t=b^{-3}$. En la composición se trasladan los índices de cada corte en el múltiplo correspondiente de $m$. Las matrices son independientes de la misma ley por traslación. Condicionando en las losas ya usadas y aplicando las dos desigualdades, para $b$ chico
$$
          (\Lambda-C b^\beta)^l
             \le\mathbb E\mathcal D(a^{(l)})
             \le(\Lambda+C b^\beta)^l ,
 \tag{IterarMax}
$$
pues $\mathcal D(a)=1$. El vector final está dado por
$$
             a_i^{(l)}
       =\exp\{b[H_{0,lt}(i,lm)+r(lm-i)-lt v(r)]\}.
$$
La identidad es en ley con la losa de duración total, por composición con todos los sitios intermedios y aditividad del centrado.

## 2. Pasar a la tasa exponencial

Como $\mathbb E e^{W_i}=1$, para todo vector no negativo finitamente soportado,
$$
               \max_i a_i\le\mathcal D(a)\le\sum_i a_i .
$$
El logaritmo de $\mathbb E\max_i a_i^{(l)}$ dividido por $l$ converge, a $b$ fijo, a $t\Delta_b(r)$ por la definición de la presión afín. La suma de las medias tiene la misma tasa. En efecto los orígenes de avance entre cero y $Dlt$ dan una cota de $(1+Dlt)$ veces la media del máximo. Para avance $u>Dlt$ un camino debe cobrar al menos $u$ marcas, y la esperanza de la suma lejana es a lo sumo
$$
              \sum_{u>Dlt}\sum_{h\ge u} e^{b(1+|r|)h}
                                \frac{(2lt)^h}{h!}
$$
por enumeración inversa de las listas de cobros. Aumentando $D$ se hace menor que $C e^{-lt}$, lo que basta pues $\Delta_b\ge0$. Se deja $l\to\infty$ a cada $b$ fijo. (IterarMax) da
$$
         \left|t\Delta_b(r)-\log\Lambda\right|\le C b^\beta
$$
uniformemente, lo cual prueba la primera mitad de (PresionPotencia).

## 3. El punto de la semilla y el desplazamiento de la pendiente

Sea $U$ fijo y $|z|\le U$. Por [CurvaturaPotencia](curvatura.md) y la primera parte,
$$
 \frac{P(b,r+bz)-bv(r)-b^2 c z}{b^3}
      =\frac12 v''(r)z^2+\frac{\chi(r)^2v''(r)}{24}
                      +O_U(b^{\min(a_1,\beta)}).
 \tag{PromPotencia}
$$
La misma expansión vale al sustituir $P(b,r+bz)$ por $b\int_{-1/2}^{1/2}v(r+bz+\chi(r)b y)\,dy$ por Taylor. Por (Dual) de [coeficiente](../coeficiente.md), el ínfimo de la izquierda en $z\in\mathbb R$ es $(L_c(b)-b g(c))/b^3$. Se toma $U$ suficientemente grande en función del compacto para que la parte principal de ambos extremos supere a la del cero con margen uniforme. A $b$ pequeño la convexidad permite restringir el ínfimo a ese intervalo. El ínfimo de la expresión principal se alcanza en cero, lo que da la segunda mitad de (PresionPotencia) con $\epsilon=\min(a_1,\beta)$. Se deduce asimismo que para toda pendiente minimizante $\widehat r$ se tiene $|\widehat r-r|\le C b^{1+\epsilon/2}$, por la cota inferior cuadrática. Toda la prueba respeta el valor $-\infty$ de los premios inaccesibles.
