# Abrir los intervalos de uno en uno · Prueba directa y tasa de (IB)

Bajo (CU), en el equilibrio ordinario a pendiente $\rho\in K$ compacto interior y con las convenciones de [browniano §1](browniano.md), para cada $A,p>0$ tenemos
$$
 \boxed{\displaystyle
   d_{\rm BL}\big(\mathcal L(B_n|_{[-A,A]}),
           \mathcal L(\sqrt{\chi(\rho)} B|_{[-A,A]})\big)
                 \le C_{K,A,p}\,(\log(2+n))^{-p}.}
 \tag{IBcuantitativo}
$$
Aquí $d_{\rm BL}$ usa el supremo sobre funciones acotadas en módulo por uno y de constante Lipschitz a lo sumo uno para la distancia uniforme. Esta demostración usa (VarLim), (Comparar) y el argumento de (Factorizar). Evita la extracción de núcleos y la ecuación límite de [contactos](contactos.md). Se trata de otra identificación de la ley a partir de los mismos lemas de comparación.

## 1. Pruebas de muchas filas

Para una función acotada $F(h)$ de una lista finita de alturas, invariante por constantes, sean $L_k$ constantes de Lipschitz en cada coordenada por separado. Entonces
$$
      \left|\int B_{ab}F\,d\lambda-v\mathbb E F\right|
                \le C_K \sum_k L_k,\qquad a<b .
 \tag{UnidadLista}
$$
Si hace falta se agregan los destinos $a,b$ con constantes cero. En [contactos §§3–4](contactos.md), al integrar la diferencia de funciones con la coordenada $b$ activa se paga $\sum_{k\ne b} L_k I_{kb}^\circ$ por la cuenta de áreas. Al cambiar a $F(h)$ en los tramos donde difieren los indicadores se paga a lo sumo
$2m_i^2\mathbf1_{\{X_a>0,\ d_b>d_a\}}\sum_k L_k$. La sustitución final en la integral de $0$ a $f_b$ cuesta $L_b\mathbb E f_b^2/2$. El paso al pasado infinito se hace a lista fija y el término de borde inicial se anula en ese límite. Por (Peso), el resultado es independiente de la longitud de la lista.

Sea $d=b-a$, $n^{4/5}\le d\le C_A n$, con todas las filas de $F$ a distancia a lo sumo $C_A n$ de $a$. Para $n$ grande, por traslación caben en $[-d^2,d^2]$. Para todo $p>0$,
$$
 \left|\int I_{ab}F\,d\lambda-M_\infty(\rho)\mathbb E F\right|
 \le C_{K,A,p}(\log n)^{-p}
               \left(\|F\|_\infty+\sqrt n\sum_k L_k\right).
 \tag{Lista}
$$
En efecto el argumento de (TestExterior) de [comparación §5](comparacion.md) se aplica simultáneamente a todas las filas en $[-d^2,d^2]$. La unión para el cono sigue siendo polinómica, usando si hace falta el radio $2d^4$ al corte superior. Las alturas en las dos actualizaciones se anclan en el mismo corte inferior, por lo que el error al omitir la losa es $\le d^{9/20}\sum_k L_k$ en el buen suceso. Los fallos cuestan $O_{K,p}((\log d)^{-p})$ por la misma transferencia (Palabra). Como $d^{9/20}/\sqrt n=O_A(n^{-1/20})$, con (Comparar), (UnidadLista) y (VarLim) resulta (Lista) por la cuenta de covarianza de (Factorizar). Estas cotas valen también para $F$ dependiente de $n$.

## 2. Desplazar a la derecha parte de los argumentos

Fijamos $l=\lfloor n^{9/10}\rfloor$, $m$ filas ordenadas $a_1\le\ldots\le a_m$ en $[-(A+1)n,(A+1)n]$ con repeticiones permitidas. Para $a=(a_i)$ ponemos
$$
 A_i=(a_i,a_i+l]\cap\mathbb Z,\qquad
 Q_i(a)=\frac{1}{l\sqrt n}\sum_{k\in A_i}(h_k+\rho k).
$$
Las alturas pueden llevar un ancla común. Sea $G$ de clase $C_b^3$ en $\mathbb R^m$, invariante por suma de constantes. Para $0\le r\le3$, sean $H_r$ los supremos de los valores absolutos de las derivadas parciales de orden $r$, incluyendo repeticiones, y $H_0=\|G\|_\infty$. Usamos $D_G=\sum_{r=0}^3 m^r H_r$. Para un grupo derecho $J=\{i_0+1,\ldots,m\}$, $1\le i_0<m$, ponemos $\partial_J=\sum_{i\in J}\partial_i$ y
$$
       s_{ij}=\frac1{l^2}\sum_{u\in A_i,\ k\in A_j}\operatorname{sgn}(k-u).
$$
Tomamos signo cero en la diagonal. Vamos a probar
$$
\begin{aligned}
 c n\,\mathbb E\big[G(Q(a+\mathbf1_J))-G(Q(a))\big]
  &= M_\infty\sum_{i\in J,\, j\le m}s_{ij}\mathbb E\partial_{ij}G(Q(a))
                  +O_{K,A,p}\big(D_G(\log n)^{-p}\big).
\end{aligned}
 \tag{Grupo}
$$
Las constantes en esta nota son independientes de $m$.

**Transporte.** El incremento de $Q_i$ para $i\in J$ es $-Y(A_i+1)/(l\sqrt n)$, donde $Y(A)$ suma los gradientes centrados de $A$. Por Taylor y (EspP), $n$ veces el incremento esperado de $G$ es
$$
       -\frac{\sqrt n}{l}\sum_{i\in J}
           \mathbb E[Y(A_i)\phi_i]+O_K\left(D_G(\sqrt n/l+1/l)\right),
       \qquad \phi_i=\partial_iG(Q(a)).
$$
El primer error viene de los dos bordes al trasladar $Y$. Denotamos por $X(A)$ la suma de $f_k-v$ sobre $A$. Para reemplazar $cY(A_i)$ por $X(A_i)$ usamos la primitiva
$R_i(t)=\int_0^t(X(A_i)-cY(A_i))(s)\,ds$. Por [varianza §§4 y 5.3](varianza.md),
$\sup_{t\le l}\|R_i(t)\|_2\le C_K l^{4/3}$. El generador en tiempo satisface
$$
 \|\mathcal L\phi_i\|_2
   \le C_{K,\epsilon}
   \left(\frac{m H_2}{\sqrt n}\,l^{-1/2+\epsilon}
                           +\frac{m^2 H_3}{ln}\right).
$$
En el término de primer orden la parte común $v/\sqrt n$ se cancela por invariancia. El resto usa (Transporte). En el de segundo orden cada pareja de ventanas tiene a lo sumo $l$ filas comunes y $\|f_k^2\|_2\le C_K$. Podemos calcular con ancla fija al inicio del tramo de tiempo, pues los tests son invariantes. Integrando $R_i\phi_i$ por partes hasta $l$ y usando estacionariedad se obtiene
$$
 |\mathbb E[(X(A_i)-cY(A_i))\phi_i]|
 \le C_K l^{1/3} H_1+C_K l^{4/3}\|\mathcal L\phi_i\|_2 .
$$
Como en [varianza §4](varianza.md) los términos compensados tienen media cero, con momentos finitos a lista y tiempo fijos. Tras sumar y multiplicar por $\sqrt n/l$ el costo es a lo sumo
$$
 C_{K,\epsilon} D_G\left(\sqrt n\,l^{-2/3}
                       +l^{-1/6+\epsilon}+n^{-1/2} l^{-2/3}\right).
$$

**Inserciones.** Para cada $u\in A_i$ aplicamos (FlujoVarios) de [contactos §4](contactos.md) a $\phi_i$. El error al cambiar el extremo terminal por $f_u\phi_i$ cuesta en esperanza a lo sumo $C_K m H_2/(l\sqrt n)$. La suma sobre las filas $v_0$ de los supremos de las derivadas $\partial_{h_k h_{v_0}}\phi_i$ está acotada por
$$
              \frac{m H_3}{ln}\sum_j\mathbf1_{k\in A_j}.
$$
Por (Area) se multiplica esta cota por $m_{\rm loc} I_{ku}^\circ$ y se suma sobre $k\ne u$, con $m_{\rm loc}$ el peso local de las dos filas de prueba en (Peso). Por tanto el resto integrado es $\le C_K m^2 H_3/n$ por $u$. El término principal, ya con el signo menos del traslado y el factor $\sqrt n/l$, es
$$
       \frac1{l^2}\sum_{i\in J,\,j\le m}
         \sum_{u\in A_i,\,k\in A_j,\ k\ne u}
         \operatorname{sgn}(k-u)\int I_{ku}^\circ\,\partial_{ij}G(Q(a))\,d\lambda .
$$
El costo total de los dos errores es $O_K(D_G(1/l+1/\sqrt n))$. Para $\partial_{ij}G(Q(a))$ la suma de constantes de Lipschitz en las alturas es $\le mH_3/\sqrt n$. Usamos (Lista) cuando $|k-u|\ge n^{4/5}$. En cada pareja de ventanas la proporción restante es $O(n^{4/5}/l)$ y allí basta $M_{|k-u|}\le C_K$ para $k\ne u$. Esto prueba (Grupo) eligiendo por ejemplo $\epsilon=1/24$. Todos los errores que son potencias negativas de $n$ se absorben en la cota escrita.

## 3. Abrir un hueco equivale a añadir un incremento independiente

Por antisimetría de $s_{ij}$, los términos con $i,j\in J$ se cancelan en (Grupo). Si $a_{i_0+1}-a_{i_0}\ge l$, entonces $s_{ij}=-1$ para $i\in J$, $j\notin J$. Por invariancia de $G$,
$$
       -\sum_{i\in J,\,j\notin J}\partial_{ij}G=\partial_J^2 G.
$$
Sea $T_J G(z)=\mathbb E G(z+\sqrt{\chi/n}\,N\mathbf1_J)$, donde $N$ es normal estándar independiente. Taylor hasta segundo orden cuesta $O_K(D_G n^{-3/2})$. Puesto que $M_\infty/c=\chi/2$, para cualquier hueco inicial $d=a_{i_0+1}-a_{i_0}\ge0$ se obtiene
$$
  |\mathbb E G(Q(a+\mathbf1_J))-\mathbb E T_JG(Q(a))|
    \le \frac{C_{K,A,p}D_G}{n}
                \big((\log n)^{-p}+\mathbf1_{\{d<l\}}\big).
 \tag{Abrir}
$$
Para $d<l$ basta $|s_{ij}|\le1$. La comparación es de esperanzas. No se supone independencia condicional de los bloques originales.

Comenzamos con todos los índices en el menor de los índices finales. En cada corte $i_0$ desplazamos sucesivamente el grupo derecho tantas unidades como la brecha final prescrita en ese corte. Los demás huecos no cambian. Hay $\le 2(A+1)n$ pasos y $\le ml$ con hueco previo menor que $l$. Cada operador $T_J$ preserva la invariancia y no aumenta $D_G$. Telescopamos (Abrir), usando en cada paso el test ya promediado por los incrementos de los pasos posteriores. Al inicio todas las coordenadas de $Q$ son iguales y su valor común desaparece del test. Los normales independientes acumulados dan exactamente los incrementos de un browniano en las posiciones $a_i/n$, desde la primera de ellas. Por invariancia se obtiene
$$
 \left|\mathbb E G(Q(a))
       -\mathbb E G\big((\sqrt\chi B(a_i/n))_{i\le m}\big)\right|
 \le C_{K,A,p}D_G\big((\log n)^{-p}+ml/n\big).
 \tag{NormalLista}
$$

## 4. Interpolar el perfil

Se fija el exponente final $p>0$ y se pone $L=\log(2+n)$. En $[-A,A]$ elegimos una malla de puntos $a_i/n$ que contenga el cero, cubra los dos extremos por fuera y tenga paso a lo sumo $2L^{-4p-4}$ y $m=O_A(L^{4p+4})$ para $n$ grande. Para las dos leyes de perfiles la esperanza de la seminorma de Hölder de exponente $1/4$ en $[-A-1,A+1]$ está uniformemente acotada. Basta sumar $2^{k/4}$ por el máximo de los incrementos de malla a nivel $k$ en la prueba diádica con momento ocho de §2 de [browniano](browniano.md). El error esperado de interpolar en la malla elegida es por tanto $O_{K,A}(L^{-p-1})$.

Aplicamos una función del test de $d_{\rm BL}$ al perfil interpolado con la coordenada de cero restada en todas las posiciones. La función de los $m$ argumentos así obtenida es invariante, acotada por uno y $2$-Lipschitz para la norma uniforme. Reemplazar los valores de la malla por las medias $Q$ en esta función cuesta $O_K(m\sqrt{l/n})$ por (EspP), tomando la misma ancla. Suavizamos la función de $m$ argumentos por convolución con gaussianas independientes de desviación $\epsilon=L^{-p-2}/m$. El error uniforme es $O(m\epsilon)$ y, para la función resultante $G$, $H_r\le C_r\epsilon^{-r}$, $r=1,2,3$, por las normas integrales de las derivadas de los factores gaussianos. Se conserva la invariancia. Así $D_G$ es a lo sumo una potencia fija de $L$. Se usa (NormalLista) con un exponente mayor que esa potencia más $p$. Todos los errores están acotados por $C_{K,A,p}L^{-p}$, lo que prueba (IBcuantitativo).
