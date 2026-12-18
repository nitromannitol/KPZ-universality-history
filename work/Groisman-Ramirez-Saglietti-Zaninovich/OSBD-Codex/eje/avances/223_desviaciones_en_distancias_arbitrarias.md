# Desviaciones de tamaño lineal a distancias arbitrariamente grandes

**14 de diciembre de 2026.** Para separaciones de pendiente de orden al menos una potencia fija de $\ell^{-1}$, se elimina la limitación en el tamaño máximo de los bloques. La idea es hacer un número finito de comparaciones con bloques de longitud elevada a $3/2$. No se necesitan estimaciones de curvatura a separaciones menores que toda potencia.

## 1. Enunciados

Usamos $M=\sqrt\ell$, $c=1/\ell$, $r=r(c)$, $v=v(r)$ y $X_m=h_m(0)-h_0(0)+rm$ en el equilibrio ordinario de [211]. Para $A\ge1$ fijo definimos
$$
                   B_A=200(A+2).
$$
Para todo $p>0$ fijo, $\ell$ suficientemente grande y sin cota superior en $m$, se cumplen
$$
 \begin{split}
   \Pr\{|X_m|>u M m\}&\le C_{A,p}m^{-p}
   &&(m\in\mathbb N,\ m\ge\ell^{B_A}),\\
   \Pr\{|h_0(\ell m)-h_0(0)-v\ell m|>u M m\}
                       &\le C_{A,p}m^{-p}
   &&(m\in\mathbb R,\ m\ge\ell^{3B_{A+3}}),
 \end{split}                                                     \tag{1}
$$
para $u\ge\ell^{-A}$. La segunda cota usa [216, (2)] para el momento de un gradiente. En la primera basta la estacionariedad ordinaria de [211, (1)]. Las constantes y el inicio del rango de $\ell$ pueden depender de $p,A$. No se concluye una estimación en escala $\sqrt m$ para $m$ mayor que todas las potencias.

## 2. Insumos uniformes y conversión del error de semilla

Usamos dos estimaciones previas de la línea superior. Denotamos
$$
 \mathcal G(T,j)=\inf_s\{T v(s)-sj\},\qquad J(s)=v(s)-s/2 .
$$
La primera función coincide con $T G(j/T)$ para $0<j<T$ por [208, (3)]. La segunda es positiva y de orden $1+|s|$ por las cotas de $v$ de la fuente. Para pendiente arbitraria $s$, $T\ge1$ e $y\ge0$, el máximo afín de [208, (1)] satisface
$$
    \Pr\{|W_T(s)-T v(s)|>(1+|s|)y\}
                 \le C(1+T)\exp(-b\min(y^2/T,y)).                \tag{2}
$$
Además, sea $T$ grande, $0\le z\le b_0 T$ y $a=C_0\sqrt{T(\log(\mathrm e+T)+z)}$. Con fallo $\le C e^{-z}$, para todos los avances enteros $0\le j\le T$ desde cero se cumple
$$
                       H(T,j)\ge\mathcal G(T-a,j-a/2).             \tag{3}
$$
Las constantes de (2)–(3) son absolutas. En (3) un miembro derecho $-\infty$ da la cota vacía.

La fuente de (2) es `../notas/C/OSBD_covarianzas_KPZ.md`, §2 (Gauss), SHA-256 abreviado `980be04acc11db79`. Para (3) usamos la etapa (Erosion) del cap. 61 §2 del tomo III, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`, anterior al uso de una constante Lipschitz en un compacto. En este archivo se verifica también (2) en el §1 del mismo capítulo. Las versiones consultadas el 14 de diciembre cuentan con dictámenes independientes favorables en `../avances/objetivo_2/forma/revision.md`, `02cb90f8783215c3`, §§9 y 37. El paso uniforme en (2) es la concentración del máximo dividido por $1+|s|$ en ambos signos. La recursión para (3) compara máximos afines a todas las pendientes mediante esa escala. El compacto en la base de la inducción es siempre $[1/20,19/20]$ con tolerancia fija por el desplazamiento de $a/2$, usando (PuenteForma) del cap. 53, independiente de equilibrios. Ninguna de esas estimaciones usa curvatura ni una cola de las sumas del equilibrio, y sus coordenadas concuerdan por [208, §1]. No usamos el paso final a (Pto) con constantes interiores.

Sean $m\ge\ell^{B_A}$ y $m\le T\le m^{8/5}$ con $c/2\le j/T\le 2c$. Para cada $p>0$ fijamos $z=(p+4)\log m$ en (3). Entonces $a/T=o(c)$ uniformemente, pues $\ell\le m^{1/B_A}$. La dirección $(j-a/2)/(T-a)$ queda en $[c/3,3c]$. Un minimizador $s'$ en ese punto tiene módulo $O(M)$ por [208, (3)–(4)], por lo que
$$
        \mathcal G(T,j)-\mathcal G(T-a,j-a/2)\le a J(s')
                                                   \le C M a .
$$
Por arriba usamos $H(T,j)\le W_T^{(j)}(s)-sj$ con el máximo afín hacia $j$, de la misma ley que $W_T(s)$, y un apoyo $s$ en $j/T$, también $O(M)$. De (2) y (3) resulta
$$
  \Pr\{|H(T,j)-T G(j/T)|>M m^{9/10}\}
                         \le C_{A,p}m^{-p}.                       \tag{4}
$$
Se usa $a\le C_p m^{4/5}\sqrt{\log m}$ y se incluye la falta de acceso como error. Vale por traslación para todo par de columnas deterministas con ese avance. No se han condicionado los relojes en los estados de la entrada.

## 3. Una cota terminal de primera media

Basta inicialmente $\ell^{-A}\le u\le1/8$. Dado $m$ entero del rango de (1), usemos $k=\lceil128m/u\rceil$ y $T=k\ell$. Se cumple $m\le T\le m^{8/5}$ para $\ell$ grande. Definamos
$$
       Y=h_k(T)-h_0(0)-vT+rk,\qquad
       C(a,k)=H_{0,T}(a,k)-vT+r(k-a).
$$
La media de $Y$ es cero por [211, (1)] y $Y\ge C(0,k)$. Por (4) salvo probabilidad de potencia arbitraria, $Y\ge -M m^{9/10}$. Aun en el fallo, $Y\ge X_k-vT$ por monotonía temporal. Se usa el fallo de (4) para el par de semilla, independiente de la entrada estacionaria, y $\mathbb E|X_k|\le C M k$ por [211, (1)], pues $\mathbb E\eta_0^+=v-1$ y $\mathbb E\eta_0=r$. Por tanto
$$
              \mathbb E|Y|=2\mathbb E Y^-\le C M m^{9/10}.
$$

Se tienen también $Y\ge X_a+C(a,k)$ para $a=\pm m$. El centro determinista de $C(a,k)$ es $-T D(c,c(1-a/k))$ en la notación de [208, (6)]. Por esa estimación con $P>A+2$,
$$
             T D(c,c(1-a/k))\le 2 M m^2/k\le u M m/64 .
$$
En efecto $m/k\ge u/129$ y el término principal es $M k(1-\sqrt{1-a/k})^2$. El parámetro pequeño en [208] es el máximo de las dos direcciones. Por (4) y $m^{9/10}=o(um)$, los dos $C(a,k)$ son $\ge-uMm/4$ salvo probabilidad de potencia arbitraria. Como $X_{-m}$ tiene ley de $-X_m$ por estacionariedad, Markov da
$$
           \Pr\{|X_m|>u M m\}\le C_A m^{-1/12}.                  \tag{5}
$$
Aquí $u^{-1}\le m^{A/B_A}$ y $1/10-A/B_A>1/12$. Esta cota vale sin límite superior para $m$ y sin exigir una tasa previa de convergencia del promedio de gradientes.

## 4. Comparadores de longitud creciente

Para pasar de (5) a todo orden fijo ponemos
$$
                m'=\lceil m^{3/2}\rceil,\qquad
                k=\lceil128 m'/u\rceil,\qquad T=k\ell .
$$
Se mantiene $T\le m^{8/5}$ porque $(A+1)/B_A<1/100$. Usamos las dos listas
$$
 \begin{array}{c|c|c}
       &a&y\\ \hline
   +&m-k+\lfloor uk\rfloor &0,\ m,\ m+m'\\
   -&-k-\lfloor uk\rfloor &-m',\ 0,\ m .
 \end{array}
$$
En ambas se tiene $c/2\le(y-a)/T\le2c$. Como en [216, §2], todas las secantes en la variable $y$ del centro $T G((y-a)/T)-Tv+r(y-a)$ tienen pendientes en $[3uM/8,3uM/4]$ en la primera lista y $[-3uM/4,-3uM/8]$ en la segunda. En detalle $w=(y-a)/k-1$ está a distancia $\le u/32$ de $-u$ o $u$, respectivamente, y los apoyos del centro tienen valor
$$
             M((1+w)^{-1/2}-1)(1+O(c^{1/1000}))
$$
por [208, (7)] con $P>A+2$. Sólo se usan separaciones relativas de orden $u$, por muy grande que sea $m$. Los redondeos se absorben con $m'/k\le u/128$ y $1/k\le u/128$.

Con fallo $O_{p,A}(m^{-p})$ las seis semillas tienen acceso y errores $\le uMm/32$ por (4). En el acierto, $X_m(T)=h_m(T)-h_0(T)+rm>u M m$ obliga por el intercambio de [216, §3] a que todo origen ganador hacia $m$ caiga a la derecha del primer $a$. En caso contrario la diferencia quedaría acotada por $C(a,m)-C(a,0)$, estrictamente menor que el umbral. El origen a la derecha implica
$$
 h_{m+m'}(T)-h_m(T)+rm'\ge C(a,m+m')-C(a,m)>u M m'/4.
$$
Análogamente, $X_m(T)<-u M m$ obliga a que todo origen ganador hacia cero caiga a la izquierda del segundo $a$, y entonces
$$
 h_0(T)-h_{-m'}(T)+rm'\le C(a,0)-C(a,-m')<-u M m'/4.
$$
La primera prueba de cada signo se hace con error sobre la escala $u M m$, la segunda con la misma cota de error sobre una distancia mayor. Por estacionariedad las dos probabilidades $p_\pm(m,u)=\Pr\{\pm X_m>u M m\}$ satisfacen por separado
$$
         p_\pm(m,u)\le C_{A,p}m^{-p}+p_\pm(m',u/4).               \tag{6}
$$
Para $u\ge\ell^{-A}$ basta usar $\min(u,1/8)$ en la primera aplicación. Iteramos un número **fijo** $s$ de veces hasta que $(3/2)^s/12\ge p$. Cada umbral intermedio es al menos $\ell^{-(A+1)}$ para $\ell$ suficientemente grande según $p$. Para justificar el uso de (6) con el parámetro $A+1$ desde el segundo tamaño observamos que $(3/2) B_A\ge B_{A+1}$. Lo mismo vale para (5) en el último tamaño, tomando $s\ge1$. El error terminal es $\le C_{A}m^{-(3/2)^s/12}$ y la suma de los $s$ fallos es $\le C_{A,p}m^{-p}$. Se obtiene la primera cota de (1).

## 5. Duraciones reales

Para la segunda cota de (1) sea $T=\ell m$. El cono de influencia de la columna cero desde el tiempo inicial tiene alcance a lo sumo $2T$ salvo fallo exponencial por [208, §1]. En el acierto
$$
       |h_0(T)-h_0(0)-W_T(r)|
                 \le \max_{0\le j\le2T}|X_{-j}|.
$$
Por (2) se tiene $|W_T(r)-vT|\le u M m/2$ salvo fallo de potencia arbitraria en $m$, puesto que $1+|r|\le C M$ y $u^2 m/\ell\ge m^{1-(2A+1)/(3B_{A+3})}$ si $u\ge\ell^{-A}$. En la aplicación de (2) se puede reducir $u$ a $\min(u,1/8)$.

Para $j\ge m^{1/2}$ en el máximo, $j\ge\ell^{B_{A+3}}$ y $um/(2j)\ge u/(4\ell)\ge\ell^{-A-3}$. Usamos la primera cota ya probada con orden mayor que $2p+6$ y estacionariedad espacial. Para $1\le j<m^{1/2}$ usamos $\|X_{-j}\|_q\le C_q M j$ por [216, (2)] y la desigualdad triangular, de modo que el cociente de esa norma sobre el umbral cuesta a lo sumo $C_q \ell^A m^{-1/2}$. Tomando $q$ grande y sumando se obtiene la segunda línea de (1).

La comparación con un horizonte de longitud $m^{3/2}$ es el cambio respecto de la iteración de [216]. Una iteración a razón fija hasta convertir (5) en una potencia arbitraria pediría un número creciente de cambios de umbral y cruzaría el límite de resolución de [208, (7)] si $m$ creciera demasiado rápido. La cota de error del precio de semilla en (4) permite los aumentos de longitud usados aquí y mantiene el control necesario incluso en la comparación más corta.
