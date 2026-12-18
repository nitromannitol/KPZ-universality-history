# Premios altos y tasa de desviaciones por la derecha

**Sin (CU).** Para constantes locales uniformes $C,d,a>0$, $T$ grande, $|n-cT|\le D R_T$ con $D\ge1$ fijo, y $B_T\le x\le a T$,
$$
       e^{-C N_T(x)}\le
       \mathbb P\{ H(T,n)+rn-jT\ge x\}
                   \le C e^{-d N_T(x)} .
 \tag{DerechaLibre}
$$
El suceso exige acceso desde cero. Las unidades de altura y longitud son las de [escalas](escalas.md). Las constantes pueden depender de $D$. La tasa se define por
$$
        x=T\,w_{1/b}(r)/b,\qquad
        N_T(x)=T/t_r(b)=x/b .
 \tag{TasaPropia}
$$
El número $b$ existe y es único en $[h_0^{-1},B_T]$ tomando $a$ suficientemente pequeño por compacidad, continuidad y crecimiento estricto. Se tiene $N_T(B_T)=1$ y, para $\lambda\ge1$ en el dominio,
$$
          d\lambda^{1+\omega}\le
             \frac{N_T(\lambda x)}{N_T(x)}
                   \le C\lambda^{2-\omega}
 \tag{ExponenteTasa}
$$
con $\omega>0$ fijo. En efecto en la razón de umbrales el factor de razón de las inversas de $b$ aparece con potencias entre $1+\alpha$ y $1+\beta$ por (RadiosRelativos). En la razón de tasas se multiplica $\lambda$ por ese factor. Basta escoger $\omega\le\min(1/(1+\beta),\alpha/(1+\alpha))$.

## 1. Un suceso de partida

Existen $\delta,p>0$ y $A<\infty$ tales que para todo $s$ suficientemente grande y toda pendiente del compacto, hay un desplazamiento **determinista** $m$ con
$$
         |m-cs|\le A R_s,\qquad
            \mathbb P\{\mathcal H_s(0,m)\ge\delta B_s\}\ge p .
 \tag{SubirLibre}
$$
Revisamos las hipótesis de [presión §§1–3 y 5](../presion.md). Tomamos una sucesión de fallo con $\delta=p\downarrow0$ y $A\to\infty$ y extraemos la pendiente y una losa límite. El perfil centrado de entrada $X$ a longitud $R_s$ y altura $B_s$ tiene ajuste, momentos arbitrarios y comparación convexa en ambas orientaciones por [difusivo §3](difusivo.md). Se puede reemplazar $R_s$ por su parte entera por el ajuste. El campo límite continuo $L(x,y)$ de premios centrados entre puntas que varían en la coordenada transversal es independiente de $X$ y existe por [puentes](puentes.md) después de extraer. Tiene la simetría de reflexión y la asociación por las listas de cobros y las interpolaciones crecientes. En lugar de la penalización cuadrática de (Celda) de aquella prueba, aquí basta
$$
  \mathbb P\{\sup_{[i,i+1]\times[k,k+1]} L>-d_0|k-i|\}
                    \le C e^{-d_1|k-i|}.
$$
Esto y las normas uniformes del máximo positivo se siguen de (ExcesoTotal) de [premio superior](premio_superior.md), disminuyendo $d_0$ y ampliando las celdas por redondeo. El acceso es simultáneo en cada compacto al pasar al límite.

Se obtiene $Y(y)=\sup_x(X(x)+L(x,y))$ con $\mathbb E Y(0)=0$ y $Y-Y(0)$ de ley $X$. Basta [escalas §3](escalas.md) para la localización en una lista finita de destinos y los momentos de tránsito estacionario. La continuidad y localización del límite en compactos se siguen de la penalización lineal y la oscilación espacial $O_q(\sqrt l)$ en longitud $l\ge1$. Por el fallo supuesto se tiene $L(x,y)\le0$ casi seguramente a puntos racionales y luego en todas partes. Recordamos la contradicción para esta penalización.

Si $\sup_y L(0,y)=0$ casi seguramente, por reflexión se tiene $\max_x L(x,0)=0$. Un primer punto de máximo $x_*$ elegido por la losa tiene momentos de todo orden por la cota de celdas. Por independencia y centrado, $Y(0)\ge X(x_*)$ implica igualdad. Entonces $X(x_*+1)-X(x_*)\le-L(x_*+1,0)$, imposible por el soporte superior no acotado al condicionar en $L$. Por continuidad del supremo en el origen, traslación y asociación de las condiciones decrecientes en $L$, resulta para algún $h>0$ que en cada celda unitaria de posibles inicios con probabilidad al menos $\epsilon>0$ hay pérdida $\ge h$ para toda llegada. En efecto se impone primero en un intervalo pequeño y se cubre la celda por traslaciones de él.

Para $M_l=\max_{[0,l]} X$ con $l$ entero grande, por [contactos §4](contactos.md), (Pocos), con probabilidad $\ge\pi>0$ se pueden cubrir los inicios que alcanzan $M_l-h$ por $k_h$ celdas unitarias con $k_h$ fijo. Dado el perfil, la probabilidad de perder $h$ en todas esas celdas es al menos $\epsilon^{k_h}$ por asociación. En los otros casos no hay ganancia desde el interior. Así la media del máximo sobre $[0,l]$ de la salida con inicios restringidos a ese intervalo es a lo sumo $\mathbb E M_l-h\pi\epsilon^{k_h}$.


Para pasar al máximo sin restricción usamos el mayorante $M_l-h\mathbf1_{\{\text{éxito de la pérdida}\}}$ en el interior. La corrección positiva a este mayorante cuesta $o(1)$ en media. En efecto los incrementos de $X$ son ergódicos bajo traslación entera con reanclaje, por (MezclaLibre) de [mezcla](mezcla.md) aplicado a dos funciones cilíndricas acotadas Lipschitz de incrementos en compactos a distancia $k$. En la malla la función de un compacto tiene constante $O(1/B_s)$ en las diferencias de alturas y soporte $O(R_s)$, con distancia proporcional a $kR_s$ al otro bloque para $k$ grande. Queda $O(k^{-1/2})$ al pasar al límite. Por densidad se tiene mezcla. El supremo en cada semieje es infinito casi seguramente, pues su finitud es invariante y no puede tener probabilidad uno por el piso $d\sqrt l$ para la media de la parte positiva de $X(\pm l)$ y su segunda norma $\le C\sqrt l$. De aquí $M_l-X(0),M_l-X(l)\to\infty$ en probabilidad. Las ganancias potenciales sobre la altura de cada borde desde su semieje exterior, incluyendo $h$, tienen partes positivas integrables de ley independiente de $l$. Para distancia de índices $k$ se usan $O(1+k)$ parejas de celdas, un término espacial de norma $q$ a lo sumo $C_q\sqrt{1+k}$ y la pérdida $d_0 k$ salvo error exponencial. Sumar a orden $q>6$, usando Cauchy–Schwarz en la excepción y las cotas de los máximos positivos de $L$, basta para la integrabilidad. Al restar la distancia del máximo al borde la esperanza positiva tiende a cero por integrabilidad uniforme. Resulta $\mathbb E\max_{[0,l]}Y<\mathbb E M_l$, contradicción. Así se demuestra (SubirLibre).


## 2. Concatenar y corregir la velocidad

Hay $L$ fijo grande y $q_0$ tal que, para $q\ge q_0$ entero y $s=T/((1+L)q)$ suficientemente grande,
$$
       \mathbb P\{\mathcal H_T(0,n)\ge(\delta/2)q B_s\}
                                      \ge p^q/2 .
 \tag{ConcatenarLibre}
$$
Usamos $q$ éxitos de (SubirLibre) en losas independientes. Para la última losa, de longitud $t=Lqs$, el desplazamiento pedido $m'=n-qm$ cumple
$$
           |m'-ct|\le A q R_s+D R_T\le(A+1)q R_s
$$
para $q$ grande según $L,D$ pues $2\Theta<1$. Para $\epsilon>0$ fijo pequeño, por (Precio) y (RadiosRelativos) podemos encontrar $|z-r|\le\epsilon/B_s$ con $v'(z)=m'/t$ eligiendo $L$ suficientemente grande. Basta $d\epsilon^\beta\ge(A+1)/L$ pues $R_s/s=w_{1/B_s}(r)$. Volver de $z$ al precio $r$ cuesta a lo sumo $\epsilon(A+1)q B_s$ al usar $v(z)\ge v(r)+(z-r)c$. Elegimos $\epsilon(A+1)<\delta/4$. El error de puente a precio $z$ tiene primera norma $\le C B_t(z)\le C'(Lq)^\Theta B_s$ con $H^+$ por (PuentesLibres), (Reloj) y $B_s(z)\asymp B_s$. A $q_0$ grande, por Markov y el acceso se obtiene la corrección con costo $\le(\delta/2)q B_s$ con probabilidad al menos $1/2$. Las elecciones se hacen en el orden $\epsilon,L,q_0$ y después el mínimo de $s$.

Para $b$ de (TasaPropia), elegimos $q=\lceil C_* N_T(x)\rceil$. Se tiene $s\asymp t_r(b)/(C_*(1+L))$ con factores absolutos, de modo que
$$
             qB_s\ge d C_*^{1-\Theta}(1+L)^{-\Theta}x .
$$
Tomamos $C_*$ grande fijo para alcanzar el umbral requerido y $q_0$. Después se reduce $a$ para asegurar que $b$ sea tan grande como se necesite, por la cota inferior uniforme de $w_{1/b_0}$ a cada $b_0$ fijo. (ConcatenarLibre) prueba el minorante de (DerechaLibre).

## 3. Costo superior

Aplicamos (Multiescala) a $b'=C_*' b$ con $C_*'$ suficientemente grande fijo. Si $b'>B_T$ basta aumentar la constante de la cota, pues $N_T(x)=t_r(B_T)/t_r(b)$ está acotado en ese caso. En el otro caso,
$$
              C_0 T/t_r(b')\le C_0 (C_*')^{-2}N_T(x)
                                      \le x/(2 b') .
$$
Así con $u=x/(2b')$ se obtiene el mayorante requerido. En realidad vale para todos los caminos de duración completa $T$ con inicio o final en una celda móvil determinista de ancho $R_T$ o con una visita a ella. No se necesita un extremo fijo.


## 4. Una primera equivalencia de orden para las dos presiones

Con $\lambda>0$ pequeño, $c=v'(r)$, se tiene localmente sin (CU)
$$
    \boxed{\quad d\,\lambda^2 w_\lambda(r)
     \le L_c(\lambda)-\lambda g(c)
     \le \Delta_\lambda(r)
     \le C\,\lambda^2 w_\lambda(r) .\quad}
 \tag{PresionPropia}
$$
Para el extremo derecho se toma $b=d_*/\lambda$ con $d_*>0$ fijo menor que el exponente $d$ de (Multiescala). En la definición de [A §§2.1 y 11, (Sand)](../../../notas/A/OSBD_integrabilidad_bulk.md) el premio $W_T(r)-jT$ es el mayor $Z$ hacia un destino fijo. Integrando la cola de (Multiescala) para $T\ge t_r(b)$,
$$
        \mathbb E\exp(\lambda(W_T(r)-jT))
                        \le C\exp(C T/t_r(b)).
$$
Tomamos $T\to\infty$ y usamos (RadiosRelativos). Para la comparación intermedia se incluye una única pareja a velocidad $c$ en ese máximo y se pasa a la presión. Para el extremo izquierdo se toma $T=n/c$ con $n=\lceil c\,t_r(M/\lambda)\rceil$. La cota inferior de (DerechaLibre) a $x=B_T$ da probabilidad $\ge e^{-C_1}$, y $B_T\ge M/\lambda$. Por concatenación independiente en la misma dirección, como en [A §11.3, (LPt)], se obtiene el piso $(M-C_1)/T$ para la presión centrada. Se fija $M>C_1+1$ y se usa otra vez (RadiosRelativos).

Por (Precio), para cada radio $h$ pequeño el costo de tangencia a la distancia $h$ es comparable a $h w_h(r)$. Así los minimizadores en la dualidad puntual de [A] están a distancia $O(\lambda)$ de $r$ por (PresionPropia), la no negatividad de la presión centrada y la convexidad de $v$. No hace falta ninguna cota de curvatura puntual.

