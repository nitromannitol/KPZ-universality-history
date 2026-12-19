# 140 · Proyecciones libres y coste de una ganancia sobre toda la ventana

15 de diciembre de 2026, versión 1. BD bilateral de adhesión lateral, retornos a los mismos relojes independientes de tasa uno, ley ordinaria. Tomamos las escalas (620), con precios $q$ en compactos interiores con margen, $c=v'(q)$, $B_t=\sigma_t(q)$, $L_t=B_t^2$, $B=B_T$, $L=L_T$, $m_t$ entero más próximo a $ct$. La fuente de la simplificación es prueba_kpz/fuentes/ganancia.md v1 §§1–4 y su suplemento (G5)–(G6), en paralelo a los capítulos 16–17 de la prueba. Conservamos el origen de la idea de los ceros en 090 v1 §1.

## 1. Orden lógico de la nueva prueba

Deducimos (640) sin el piso de varianza de (622). Bastan los techos y (625) de 089 v1 §§1–2, (630) y la identidad de la recta de pares posterior a (632) en §3, y la asociación de §5. Usamos asimismo 001 y 002 v2, 046 v1 §1, 085 v1 §6, 086 v1 §§6–13, 087 v1 §4, 088 v1 §6, 135 v1 §§1–5, 138 y 139 v1 hasta (1009) y la primera línea de (1008). De 090 v1 usamos la construcción de §1 hasta (641), la respuesta de §2 con penalización nula y la suma de §4. Para el suplemento de cuatro coordenadas se precisa además 091 v1 §§1–4.

Sea $\mathcal H$ un límite uniforme local en ley del campo $\mathcal H_T$ de 090 §1. El ajuste, el control de celdas lejanas (641), la invariancia por traslación común y la asociación usan sólo techos de momentos. Por (630) a parejas fijas aproximadas en la malla, transposición de la regla de pares por inversión del tiempo y reflexión de la clásica se conserva también la ley bajo $(x,y)\mapsto(-y,-x)$, como al final de 090 §3. En vez de (642) usamos
$$
          \mathbb E\mathcal H(x,y)<0\qquad(x,y\ \text{prefijados})
 \tag{1011}
$$
por (1008), convergencia de medias y (625) en una celda de interpolación. No se supone ninguna ley inicial al evaluar el núcleo.

Supongamos para llegar a contradicción que $\mathcal H\le0$ en todo el plano casi seguramente. Sea
$$
    S_I=\sup_{x\in I,\ y\in\mathbb R}\mathcal H(x,y),\qquad
      A_I=\{S_I=0\}
$$
para $I$ intervalo compacto de longitud positiva. Por (641) y suma sobre celdas, cuando $|y|\to\infty$ el campo tiende a $-\infty$ uniformemente en $x$ en cada compacto, casi seguramente. El conjunto de primeras coordenadas de los ceros es cerrado y $A_I$ expresa su impacto en $I$.

## 2. Ampliar el grupo y trasladarlo

Si $I=[a,b]$ está estrictamente a la izquierda de $J$ probaremos
$$
             \mathbb P(A_I\cap A_J)\le\mathbb P(A_I)\mathbb P(A_J).
 \tag{1012}
$$
Tomemos $\epsilon>0$ menor que la separación, $M=\lfloor\epsilon L\rfloor$ e $I^\epsilon=[a-\epsilon,b+\epsilon]$. En la regla de pares tomamos las ofertas $\lfloor-qi\rfloor$ para $i/L\in[a,b+\epsilon]$ y para $i/L\in J$, dos grupos. En el ensayo $l=0,\ldots,M$ desplazamos las primeras ofertas a $i-l$ sumándoles $ql$. El precio terminal es $qj-Tv(q)$ para ambos. Sean $F_l,G$ sus máximos y $U_{l,z}=\max(F_l,G+z)$.

Llamemos $S_D^T$ al máximo de $[P_T(i,j)+q(j-i)-Tv(q)]/B$ con $i/L\in D$ y destino libre. Para una lista fija de intervalos compactos no degenerados, $S_D^T$ converge conjuntamente a $S_D$. En una caja compacta el techo se compara por (275) con el clásico con coste $O(1/B)$ y desplazamiento de una fila. Para el piso basta una malla fija fina en el interior de los intervalos y (630) con acceso. Se refina la malla por continuidad del campo límite. Por (641) las celdas lejanas de llegada aportan valores menores que cualquier constante prescrita con probabilidad tendiente a uno al ampliar la caja uniformemente en $T$. Una oferta puntual en la caja es acotada en probabilidad, también por (630) y acceso. Se concluye como en (646). Para **todo** $l$,
$$
              S_I^T-1/B\le F_l/B\le S_{I^\epsilon}^T,\qquad
              S_J^T-1/B\le G/B\le S_J^T .
$$

Además $\mathbb E|F_l|\le C B$ por (641) integrado y sumado en las celdas terminales para la parte positiva. Para la negativa se ensaya una sola pareja en la ventana usando (630) y el techo de momentos, y en su fallo exponencial de acceso se puede esperar en el origen con pérdida $O(T)$.

Para $0<\delta<1$, telescopando en $l$ e integrando en $I_\delta=[-3\delta B,3\delta B]$,
$$
 \frac1M\sum_{l=0}^{M-1}\int_{I_\delta}\mathbb E(U_{l+1,z}-U_{l,z})\,dz
                      \le\frac{6\delta B}M\mathbb E |F_M-F_0|
                      \le C\delta/\epsilon .
$$
Tomemos un índice determinista $l$ de sumando mínimo. Si $\mathcal C_l$ pide un destino óptimo común,
$$
 \lim_{\delta\downarrow0}\limsup_{T\to\infty}
            \mathbb P\{\mathcal C_l,\ |F_l|,|G|\le\delta B\}=0
$$
a $\epsilon$ fijo a lo largo de la subsucesión. En efecto, en ese suceso el intervalo $1/8<F_l-G-z<1/4$ está contenido en $I_\delta$ para $T$ grande. Una cota inferior $\eta>0$ para la probabilidad habilitaría (643) con $\zeta=\eta/8$ y $\lambda=0$, imposible para $\delta$ pequeño. Las familias iniciales están a distancia divergente.

Sin destino óptimo común, dos ganadoras no pueden encontrarse por la posibilidad de intercambiar los sufijos. Tampoco pueden usar saltos opuestos en una marca por (631). Omitiendo permanencias derechas de premio nulo, cuando ambas superan $-\delta B$ hay certificados disjuntos de estos sucesos crecientes. Por las desigualdades con $S_D^T$ y paso en abiertos, la probabilidad de $A_I\cap A_J$ es a lo sumo el límite inferior de la de ambos excesos. La probabilidad de superar $\delta B$ tiende a cero por el techo supuesto. Por la desigualdad de ocurrencia disjunta de 086 §6 y paso de las marginales en cerrados,
$$
       \mathbb P(A_I\cap A_J)
          \le\mathbb P(S_{I^\epsilon}\ge-\delta)\mathbb P(S_J\ge-\delta)
                           +o_{\delta\downarrow0}(1).
$$
Se hace $\delta\downarrow0$ y luego $\epsilon\downarrow0$ usando el cierre de la proyección. Esto da (1012).

## 3. La proyección es demasiado escasa

Sea $p(r)$ la probabilidad de no impactar en un intervalo cerrado de largo $r$, independiente de su posición. Tenemos $p(1)>0$. Por (1011) en cada punto de $[0,1]\times[-R,R]$ hay probabilidad positiva de valor estrictamente negativo y por continuidad también la hay para el supremo en algún entorno compacto del punto. Un subcubrimiento finito y la asociación de esos sucesos decrecientes dan probabilidad positiva de supremo estrictamente negativo en el rectángulo. Para $R$ grande el supremo en $[0,1]\times\{|y|\ge R\}$ es menor que $-1$ con probabilidad positiva por (641). Se puede combinar esta condición con la otra por la misma asociación.

Por (1012) para complementos, con dos intervalos de largos $b,r$ separados por un hueco $r$,
$$
          p(b+2r)\le p(b)p(r),\qquad
          p(1)\le p(r)^{\lfloor1/(2r)\rfloor},\qquad
          1-p(r)\le Cr\quad(0<r\le1).
 \tag{1013}
$$
Para la segunda se itera desde $b=r$ sin superar la unidad. La simetría de §1 da la cota en la proyección terminal. Para dos copias independientes, por unión sobre intervalos de largo $r$ en un compacto, la probabilidad de contacto entre proyección terminal de la primera e inicial de la segunda es $\le C r^{-1} r^2$ para todo $r$ pequeño. Luego no se tocan casi seguramente.

Así se cumple (649) y se aplican (650)–(651) de 090 §4 con la misma contradicción. Precisamos que para el piso de probabilidad en (651) bastan el techo de momentos de la semilla, el acceso y (985) desde la recta con paso $h_{2mT}(q)$ en cada uno de los $2m-1$ cortes, con unión a $m$ fijo. Descartamos el techo hipotético y se obtiene (652) de 090 §5 por compacidad, traslación y paso en abiertos en los pares racionales. La estimación (1013) se refiere exclusivamente a la hipótesis descartada.

## 4. Elegir la duración a partir de la cantidad de repeticiones

Escribimos $Z^*_{s,t}(i,j)=H_{s,t}(i,j)+q(j-i)-(t-s)v(q)$ sin piso. Dados $A,D>0$ fijos, queremos (640) para $Z^*_{0,T}$ con $|i|,|j-m_T|\le A L$. Para un entero $n$ grande tomemos $t$ tal que $L_t=L/n$. Es decir
$$
                 h_t=\sqrt n\,h_T,\qquad
          \frac{nt}{T}=\frac{U(q,h_T)}{U(q,\sqrt n\,h_T)}
                                    \le C n^{-\alpha/2}.
$$
Al tomar $n$ fijo grande y luego $T$ grande se tiene $nt\le T/2$ y se aplica (652) a duración $t$. Partimos del sitio $m_{T/4}$ en la fecha $T/4$ y repetimos $n$ veces el desplazamiento $l$ de esa fórmula en losas sucesivas. Con probabilidad $\ge p_1^n$ el premio corregido suma al menos $\zeta n B_t=\zeta\sqrt n B$. La punta final dista de la característica a lo sumo $1+n A_1 L_t=1+A_1 L$. Las posiciones intermedias se eligen antes de ver el ambiente.

En los dos intervalos de extremos, de largos entre $T/4$ y $3T/4$, se puede enlazar toda la ventana respectiva con su punta fijada con pérdida $\le C_{A,A_1}B$ y probabilidad al menos $1/2$. Basta (625) con el techo puntual, acceso y la comparación de escalas de 088 §6, cubriendo con un número acotado de ventanas. La constante es independiente de $n$. Se fija $n$ con $\zeta\sqrt n\ge D+2C_{A,A_1}$ y se concatenan las conexiones. La independencia de las losas da (640) con probabilidad $\ge p_1^n/4$.
## 5. Un piso contra predictores a partir de una sola oferta

En la lectura $Y=h_y(T)-f_{l_0}+q(y-l_0)$ de (986), con $l_0$ entero más próximo a $y-cT$, admitimos cualquier dato de entrada $f$ independiente de la losa y con la hipótesis de (985) para $A=C_p$ en cada orden fijo. Admitimos también $Y=H^+_{0,T}(x,y)+q(y-x)$ con $|y-x-cT|\le A_0 L$. Llamemos $\mathcal G$ a la información de la entrada, trivial para la semilla.

Por (986) con el paso adaptado o el techo de la semilla, $\|Y-Tv(q)\|_p\le C_p B$. Por Markov, salvo entradas de probabilidad $\le\gamma$ con $0<\gamma<1$, se tiene $b=\mathbb E(Y\mid\mathcal G)\le Tv(q)+C_\gamma B$. Aplicamos (640) en el ambiente futuro a la semilla dada o a la única oferta desde $l_0$ a $y$ en la cual se cancela la contribución inicial. Con nivel $D=C_\gamma+1$ resulta
$$
        \mathbb P\{Y\ge b+B\mid\mathcal G\}\ge p_\gamma>0,\qquad
           \inf_z\mathbb E(|Y-z|\mid\mathcal G)\ge p_\gamma B/2
 \tag{1014}
$$
fuera de la excepción indicada. Se usa la triangular con la media condicional, o el núcleo condicional de los relojes futuros. Por integración y Jensen se obtienen (622) y (623) con su forma condicional. El plano y el tránsito estacionario en la característica son casos particulares. Por (630) se conserva también el piso de semilla para el núcleo de pares.

## 6. Coste uniforme en las cuatro coordenadas

Sea $\mathcal W$ el conjunto de consultas con $0\le s<t\le T$, $t-s\ge\delta T$, $|i-cs|,|j-ct|\le A L$ para $0<\delta<1$, $A>0$ fijos. Para $D$ suficientemente grande, cada entero $1\le k\le d_0T$ y $u=T/k$, se tiene
$$
 \begin{aligned}
   e^{-C k}&\le
     \mathbb P\{\inf_{\mathcal W} Z^*_{s,t}(i,j)\ge D k B_u\}\\
   &\le\mathbb P\{\sup_{\mathcal W} Z^*_{s,t}(i,j)\ge D k B_u\}
        \le C e^{-d k}.
 \end{aligned}
 \tag{1015}
$$
Se toma $d_0>0$ suficientemente pequeño según los parámetros fijos. La cota inferior vale con cualquier $D>0$ fijo.

Por (657), con probabilidad $\ge1/2$ hay acceso y piso $-C_0 B$ en toda la ventana ampliando $A$ en uno y disminuyendo $\delta$ a $\delta/8$. Fijemos esta condición. En cada intervalo completo de la malla de paso $\delta T/8$ pidamos una conexión entre las filas centrales redondeadas con premio corregido $\ge(D+2C_0 C')kB_u$, donde $B\le C'kB_u$ por (654). Cada conexión cuesta probabilidad $\ge e^{-C_1 k}$. En efecto, basta dividir el intervalo en $k$ piezas de largo $\delta u/8$ con las filas más próximas a la característica en cada corte, y pedir (640) a nivel fijo suficientemente grande por (654), con $A=2$ en las piezas. Los desplazamientos difieren a lo sumo en dos de $m_{\delta u/8}$. Disminuimos $d_0$ para aplicar (640).

Todas las condiciones son crecientes por adición de marcas, así que sus probabilidades se pueden multiplicar como cota inferior por asociación. La medibilidad uniforme resulta por partición en las marcas de los conos finitos como en 091 §3. Cada consulta contiene un intervalo completo de la malla con al menos un paso de margen a ambos lados. Los dos enlaces y la conexión entre filas centrales prueban la primera cota.

Para el techo dividimos $[0,T]$ en $k$ losas de largo $u$ y la transversal $i-ct$ en celdas de ancho $L_u$. Sea $V_{ab}$ el supremo de $Z^*/B_u$ en una losa entre las celdas $a,b$, con tiempos libres y $-\infty$ para el conjunto vacío. Por (656) con el diámetro que domina $|a-b|-1$, para $\lambda>0$ pequeño,
$$
                  \mathbb E e^{\lambda V_{ab}}\le C_1 e^{-d_1|a-b|}.
$$
Se admite también el tramo vacío en duración cero. Fijando las losas extremas y las celdas sucesivas, la suma de premios se acota por la de los supremos. Se multiplican sus momentos exponenciales por independencia y se suma desde la última celda, pagando un factor acotado por paso. Hay $\le k^2$ pares de losas extremas y $\le C_A(1+k^{2\Theta})$ primeras celdas posibles por (654). El momento del supremo normalizado por $B_u$ es $\le e^{C_2 k}$ y Markov da el último término de (1015).

Finalmente, sólo después de (795) de 109 v1 §2, se puede poner $k$ igual a un entero de orden $z^{3/2}$ y obtener para $1\le z\le d_2 T^{2/3}$
$$
 \begin{aligned}
  e^{-C z^{3/2}}&\le
       \mathbb P\{\inf_{\mathcal W} Z^*_{s,t}(i,j)\ge z T^{1/3}\}\\
     &\le\mathbb P\{\sup_{\mathcal W} Z^*_{s,t}(i,j)\ge z T^{1/3}\}
                    \le C e^{-d z^{3/2}} .
 \end{aligned}
 \tag{1016}
$$
En efecto $k B_u\asymp k^{2/3}T^{1/3}$. Para el piso se redondea hacia arriba un múltiplo grande y para el techo hacia abajo un múltiplo pequeño, ampliando el prefactor para $z$ acotado. El techo recupera el de 124 v1 §5. El piso exige el premio simultáneamente en toda la ventana, con el mismo orden de coste en el exponente.
