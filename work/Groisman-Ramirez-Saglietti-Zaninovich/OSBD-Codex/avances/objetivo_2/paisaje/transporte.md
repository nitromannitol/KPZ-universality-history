# Transporte de discrepancias y espera de la corriente

Conservamos las hipótesis, la ley ordinaria y las notaciones de [horizonte](horizonte.md). Esta vez observamos también los eventos temporales de discrepancia de salida, como en el [Objetivo 1, §84](../../prueba_objetivo.md). Para evitar confundir el tiempo de Euler con la escala del paisaje, ponemos
$$
 N=\frac{2\chi}{\delta^2},\qquad B=\frac{\chi}{\delta}=\sigma\sqrt{N/\tau},
              \qquad t_0=N/c .
$$
Anclamos en el sitio y tiempo cero cada una de las alturas. Para el tiempo físico $s$ definimos
$$
 d_i(s)=h_i^\rho(s)-h_i^{\rho+\delta}(s),\qquad
 F_\delta(x,t)=d_{\lfloor Nx\rfloor}(t_0 t)/B.
$$
La función $d$ es no decreciente en el sitio (sus incrementos son las masas de discrepancia) y no creciente en el tiempo (el tamaño de cada envío es no decreciente en el gradiente). Las dos monotonicidades son simultáneas en el acoplamiento de [A, §3](../../../notas/A/OSBD_integrabilidad_bulk.md).

## 1. Comparación sin error vertical

Para $s\ge0$ fijemos un destino $i$ y orígenes óptimos $I_\pm$ en el tiempo cero para las entradas de pendientes $\rho+\delta$ y $\rho$, respectivamente ($+$ significa la mayor pendiente). Comparar los dos máximos usando como candidato en uno el ganador del otro da
$$
                   d_{I_+}(0)\le d_i(s)\le d_{I_-}(0).
 \tag{Entre}
$$
En particular una meseta de $d(0)$ se transmite sin ningún error en su altura a los destinos para los que ambos orígenes caen en ella.

Para $A<\infty$ y $0<\epsilon<1/3$ fijos, salvo probabilidad $O_{A,K,\epsilon,p}(N^{-p})$ para cada $p>0$, se tiene simultáneamente para $|i|\le AN$, $0\le s\le A t_0$,
$$
 d_{\lfloor i-cs-N^{2/3+\epsilon}\rfloor}(0)
       \le d_i(s)
       \le d_{\lceil i-cs+N^{2/3+\epsilon}\rceil}(0).
 \tag{Banda}
$$
En efecto en tiempos físicos enteros $s\ge1$ se aplica [G, (OriM)](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) a las dos entradas, con (PresionFinal) a potencia tres. La desviación respecto de $i-s v'(\rho_\pm)$, con $\rho_+=\rho+\delta,\rho_-=\rho$, tiene normas $q$ acotadas por $C_{K,q}s^{2/3}$. La diferencia entre los dos centros es $O_{A,K}(N\delta)=O_{A,K}(\sqrt N)$. Al umbral $N^{2/3+\epsilon}/2$ se une sobre $O_{A,K}(N^2)$ consultas, tomando $q$ suficientemente grande. Se incluye el entero siguiente al último tiempo. Se usa (Entre) y se completan los tiempos intermedios por monotonía en $s$ y luego en $i$. Así no se eligen orígenes condicionados en una época de discrepancia.

## 2. La misma medida transportada

Por [horizonte, §§3–4](horizonte.md), en $t=0$ el perfil $F_\delta$ y sus sitios de incremento positivo convergen conjuntamente a $M(x)-M(0)$ y $\operatorname{supp}dM$. Con (Banda) esto da
$$
               F_\delta(x,t)\Longrightarrow M(x-t)-M(0)
 \tag{EulerD}
$$
en compactos de espacio y tiempo, primero en $t\ge0$. En efecto el margen de (Banda) en las unidades de $x$ tiende a cero y el límite inicial es continuo. Se entiende convergencia local uniforme tras interpolación, con diferencia uniforme respecto de las funciones originales tendiente a cero en probabilidad. Esto último se deduce también por las dos desigualdades, usando mallas de interpolación que se hacen finas en las coordenadas reescaladas.

En un sitio reescalado $x$ fijo, sea $\mathcal E_\delta(x)$ el conjunto de tiempos en unidades de $t_0$ en que el reloj de $\lfloor Nx\rfloor$ produce un envío mayor para $\rho+\delta$ que para $\rho$. Conjuntamente con (EulerD),
$$
 \mathcal E_\delta(x)
                  \ \Longrightarrow\
            \{t:x-t\in\operatorname{supp}dM\}.
 \tag{EventosD}
$$
El conjunto se considera como cerrado en la recta y se admiten listas finitas de sitios. La medida que coloca en cada evento la diferencia de los envíos dividida por $B$ converge a la imagen de $dM$ por $z\mapsto x-z$. Igualmente en cada corte temporal fijo los sitios reescalados de discrepancia convergen al soporte trasladado por $t$ y sus masas divididas por $B$ a la medida trasladada.

Para comprobarlo en $t>0$, se usan (Banda) y la convergencia conjunta inicial con indicadores racionales de (Atomo). En cualquier subsucesión se puede realizar casi seguramente esa convergencia pasando a una extracción, con el éxito eventual de (Banda) en los compactos. Esto puede hacerse sorteando los datos restantes condicionalmente en los datos iniciales realizados. La convergencia de las medidas se sigue de la de los incrementos y la continuidad del límite. Todo intervalo con incremento límite positivo acaba conteniendo un evento, usando un subintervalo interior con incremento positivo. En un abierto de constancia del perfil límite inicial se toma un intervalo racional de incremento nulo en su interior. En el correspondiente intervalo discreto el perfil inicial resulta exactamente constante para todo índice grande. Por (Banda) el perfil es idéntico a esa misma constante en toda región con $x-t$ separado de los bordes dentro de dicho intervalo. Esto excluye la aparición de eventos aislados o sitios de discrepancia que converjan a puntos del complemento del soporte. Un argumento numerable da la convergencia de cerrados. Con las mismas dos pruebas se obtiene la convergencia conjunta del cierre del conjunto de pares espacio-tiempo de sitios ocupados y del conjunto de pares de eventos, ambos al cerrado $\{(x,t):x-t\in\operatorname{supp}dM\}$, en la topología de Fell. Para la inclusión inferior basta usar intervalos de aumento positivo en cortes horizontales o verticales racionales dentro de cada rectángulo abierto que toca el conjunto límite. En el conjunto de pares tomamos las coordenadas físicas reescaladas de cada sitio y marca.

Para mirar tiempos bilaterales en un compacto se aplica el mismo argumento comenzando en tiempo reescalado $-A$ estrictamente anterior. Se resta de cada altura su propio valor en cero en ese corte inicial, de manera que las entradas sean independientes del ambiente posterior. Al final se resta el valor de la diferencia correspondiente a $(0,0)$. Por estacionariedad la entrada en ese corte tiene la misma ley ordinaria. El límite del perfil es $M(x-t-A)-M(-A)$, que como proceso con los soportes correspondientes tiene la ley anunciada por estacionariedad de los incrementos de $M$. Esto último se sigue directamente trasladando el browniano con deriva en la fórmula de máximo y restando la constante del ancla. Agotando compactos se tienen (EulerD) y (EventosD) en toda la recta temporal.

## 3. Espera ordinaria y cola uniforme

Sea $\mathcal T_\delta=t_0\inf(\mathcal E_\delta(0)\cap(0,\infty))$ el tiempo físico desde el instante ordinario cero hasta el primer evento, y $J_\delta^{\leftarrow}$ la distancia entera al primer sitio discrepante en la lista $0,-1,-2,\ldots$, contando uno para el sitio cero. Entonces
$$
         \mathcal T_\delta/t_0-J_\delta^{\leftarrow}/N
                   \longrightarrow0\quad\text{en probabilidad}.
 \tag{Pareja}
$$
En efecto, $J_\delta^{\leftarrow}$ tiene la ley de $J_\delta$ por traslación de los intervalos vacíos, sin usar simetría por reflexión. Es por tanto ajustado tras dividir por $N$. Es exactamente el primer entero $m\ge1$ para el que $d_{-m}(0)<d_0(0)$. En la banda de §1 aplicada a $i=0$, si $cs\le J_\delta^{\leftarrow}-N^{2/3+\epsilon}-2$ la corriente aún no ha tenido evento, y si $cs\ge J_\delta^{\leftarrow}+N^{2/3+\epsilon}+2$ ya ha tenido uno. Fijando primero $A$ grande se aplica la banda con probabilidad arbitrariamente cercana a uno en el intervalo requerido. Esto da (Pareja). Así
$$
        \frac{c\delta^2\mathcal T_\delta}{2\chi(\rho)}
                         \Longrightarrow J_*,
          \qquad \mathbb E e^{-sJ_*}=\frac{2}{1+\sqrt{1+2s}} .
 \tag{EsperaTemporal}
$$
El sitio espacial hacia la izquierda es importante para (Pareja). Se trata de una afirmación en el mismo acoplamiento.

De hecho se tiene
$$
           \boxed{\mathbb P(\mathcal T_\delta>s)
                         \le C_K\exp(-k_K\,s\delta^2)}
                          \qquad(s\ge0).
 \tag{ExpTemporal}
$$
Detallamos el refuerzo de cola. Para $s$ grande, en el sistema de pendiente $\rho$ hasta el destino cero, la probabilidad de que algún origen óptimo esté a la derecha de $-cs/2$ es $\le C e^{-k s}$. Para la cota superior de los premios de esos candidatos, sólo hay que considerar $-cs/2\le i\le0$. En $H_{0,s}(i,0)-\rho i-sv(\rho)$ se cambia a pendiente $\rho-a$ con $a>0$ fijo pequeño. La cota superior pasa a ser
$$
       W_s^0(\rho-a)-s v(\rho-a)
                  +s[v(\rho-a)-v(\rho)]-a i
           \le W_s^0(\rho-a)-s v(\rho-a)-4e s
$$
para $e>0$ uniforme, pues $c$ está separado de cero. Por (PresionFinal) y supermultiplicatividad aplicadas a un parámetro positivo fijo pequeño según $e$, el primer término centrado es menor que $es$ salvo probabilidad exponencial. Por (EspP) la entrada centrada $h_i^\rho(0)+\rho i$ es a lo sumo $es$ simultáneamente en todos esos sitios con el mismo tipo de error. Esos premios con entrada quedan por debajo de $sv(\rho)-2es$.

Para el minorante del máximo completo se fija una duración $l$ grande con
$$
          \mathbb E W_l^0(\rho)\ge l(v(\rho)-e/4)
$$
uniformemente en $K$, por [F, (Pu)](../../../notas/F/OSBD_Bernstein_apertura.md) en la dirección característica, (PresionFinal) y acceso. En detalle, el origen a distancia $\lfloor cl\rfloor$ da un candidato a ese máximo libre con déficit esperado $O_K(l^{1/3})$ en acceso, y si falta acceso se usa el vertical de premio no negativo. Concatenamos hacia el pasado $\lfloor s/l\rfloor$ bloques de esa duración optimizando en cada uno el premio lineal desde origen libre hasta el ganador ya fijado. En la fracción restante al inicio se usa el vertical. Las contribuciones lineales de los bloques completos son independientes de ley $W_l^0(\rho)$ por independencia de los relojes y traslación. Son no negativas y tienen segundos momentos acotados uniformemente para $l$ fijo por la cota de palabras. Por Chernoff con parámetro negativo pequeño, la suma supera $s(v(\rho)-e/2)$ salvo probabilidad $\le C e^{-k s}$. Se usa $\mathbb E e^{-\lambda W_l}\le1-\lambda\mathbb E W_l+\lambda^2\mathbb E W_l^2/2$, absorbiendo el tramo restante al tomar $s$ grande. Para el origen alcanzado, salvo probabilidad exponencial por el cono de Poisson, $|i|\le C s$. En toda esa ventana la entrada centrada es al menos $-es/2$ con la precisión indicada por (EspP). El óptimo completo supera por tanto $s(v(\rho)-e)$, lo que excluye los orígenes en cuestión.

Finalmente, si $I_-\le-cs/2$ y no hubo evento en $(0,s]$, (Entre) obliga a una meseta de $d(0)$ hacia la izquierda de longitud al menos $\lfloor cs/2\rfloor$. Por traslación y (ColaFinal) se obtiene (ExpTemporal), aumentando la constante en $s$ acotado. Se sigue la convergencia de los momentos de todo orden positivo en (EsperaTemporal) y la convergencia a cero en toda norma de momento positiva en (Pareja) por integrabilidad uniforme.

## 4. Palm temporal

Sea $a_\delta$ la intensidad de instantes de desacuerdo de salida en el sitio cero y $\mathbb P^*_{\mathcal D}$ la ley de Palm por **evento**. En ella $G$ es el tiempo físico hasta el evento siguiente. La identidad (Eventos) del [Objetivo 1](../../objetivo.md) da $a_\delta\mathbb E^*_{\mathcal D}G=1$ y
$$
            S_\delta^{\rm t}(x)=\mathbb P(\mathcal T_\delta>t_0 x)
                        =a_\delta\mathbb E^*_{\mathcal D}(G-t_0 x)_+ .
$$
Por (EsperaTemporal), $S_\delta^{\rm t}\to S$ de [horizonte §4](horizonte.md). El mismo argumento de secantes y cola de [horizonte §5](horizonte.md), esta vez sin interpolación, da bajo la probabilidad $a_\delta G\,d\mathbb P^*_{\mathcal D}$
$$
    G/t_0\Longrightarrow Z^2,\qquad Z\sim\mathcal N(0,1),
$$
con convergencia de todos los momentos positivos. Bajo Palm por evento sin ese sesgo, $G/t_0$ tiende a cero en todos los momentos positivos por $a_\delta t_0\to\infty$. En especial
$$
   \frac{\delta^2\mathbb E^*_{\mathcal D}G^2}{\mathbb E^*_{\mathcal D}G}
         =\frac{2\chi}{c}+o_K(1),\qquad
   \delta^2\mathbb E\mathcal T_\delta=\frac{\chi}{c}+o_K(1).
$$
Se mantienen el sitio de observación ordinario, la distinción de las leyes de Palm y la uniformidad local en la pendiente. Ninguna de estas fórmulas exige renovación.
