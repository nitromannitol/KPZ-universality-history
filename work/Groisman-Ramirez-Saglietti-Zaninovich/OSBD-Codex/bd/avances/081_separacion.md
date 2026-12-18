# 081 · Control espacial del equilibrio en toda pendiente interior

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta con relojes ordinarios de tasa uno y adhesión lateral. La deriva de interfaz y su cobro se obtuvieron en la investigación paralela de revisiones/traslacion_vertical.md v1 §§1–3. Aquí integramos un único precio real a tiempo finito con dato afín y pasamos después al equilibrio mediante una comparación entre dos edades. Antecedente del método de separar dos grupos y de integrar el precio relativo en otro modelo, [Fluctuations and curvature in planar first-passage percolation, §3](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), archivo del 13 de diciembre, líneas 321–377. Las pruebas de esta nota se hacen para los relojes de BD con retornos y empates.

Usamos 001 v2 §§1–4, 007 v2 §3, 010 v2 §2, 018 v1 §3, 022 v1 §§3–4, 028 v2 §§1–3 y 077 v1 §1. La coalescencia (485) en ese apartado usa 013 v2 §1 y 016 v1 §§1–4. No requiere un control espacial en la escala de (168).

## 1. Resultados y orden de la prueba

Sea $K\subset(-r_*,r_*)$ compacto. Escribimos $\ell(t)=\log(2+t)$. Los perfiles iniciales de pendiente $r\in K$ son la recta $h_i^r(0)=-ri$ o el equilibrio minimizante $\nu^r$ anclado en cero. Los relojes posteriores son independientes de la entrada. Para cualquiera de esos datos sea
$$
        S_n^r(T)=h_0^r(T)-h_n^r(T)-rn.
$$
**Teorema.** Para $1\le p<\infty$ y $n\ge1$ se tiene bajo ambas leyes
$$
      \sup_{r\in K,\ T\ge0}
             \left\|\max_{0\le k\le n}|S_k^r(T)|\right\|_p
                        \le C_{p,K}\sqrt n\,\ell(n)^{3/2}.
 \tag{506}
$$
Esto incluye (168) uniformemente en un entorno de cero, sin distinción por $c_*$. El tiempo y el sitio de referencia se fijan antes del muestreo. En todo el argumento $C$ puede depender de $K$ y del orden del momento.

Para la recta obtendremos primero
$$
      \|S_n^r(T)\|_p\le C_{p,K}\sqrt n\,\ell(T)^{3/2}.
 \tag{507}
$$
Luego se comparan edades $T$ y $2T$ con los mismos relojes de las últimas $T$ unidades. El coste en una arista resulta sumable en edades diádicas con una tasa de potencia, por (507), (485) y (161). Eso deja tomar $T$ polinómico en $n$ en el paso al equilibrio.

## 2. Dos destinos y el precio relativo

Fijemos $T>0$, datos afines y destinos $a<b$, con $n=b-a$. Escribamos $F_j=h_j(T)+rj$ y $X=F_b-F_a$. Todas las $F_j$ tienen la misma ley. Introducimos un parámetro real $z$ y leemos desde un corte $u\in[0,T]$ los dos premios futuros
$$
      p_i=H_{u,T}(i,a)+ra,\qquad
      q_i=H_{u,T}(i,b)+rb-z,\qquad m_i=\max(p_i,q_i).
$$
Los inaccesibles valen $-\infty$. En las filas viables $m_i>-\infty$ asignamos a izquierda $p_i>q_i$ y a derecha $q_i\ge p_i$. Toda fila izquierda precede a toda derecha. En efecto si $i<l$ fueran derecha e izquierda respectivamente, intercambiar las continuaciones en el encuentro de dos óptimos directos hacia $b$ y $a$ daría $p_i+q_l\ge q_i+p_l$, imposible. El encuentro es forzoso por la regla de saltos unitarios hacia la única columna que suena. Los empates van siempre a la derecha.

Para el perfil $h=h(u)$ formamos
$$
 \begin{aligned}
   C_z&=\max_i(h_i+m_i)=\max(F_a,F_b-z),\\
   R_z(u)&=\max\big\{\max_{i\ {\rm izq}}(h_i+p_i),
                       \max_{i\ {\rm der}}(h_{i-1}+q_i)\big\}.
 \end{aligned}
 \tag{508}
$$
La asignación de clases usa sólo el futuro. Una marca al tiempo de corte se incluye en el pasado. El primer máximo es independiente del corte. En el segundo se desplaza sólo el territorio derecho, de manera que las dos filas contiguas de distinto tipo, cuando existen, consultan la misma altura. En el tiempo terminal
$$
                R_z(T)=\max(F_a,F_{b-1}+r-z).
$$
En el inicial escribimos $R_z^*=\max(F_a,F_b+r-z)$. Como el desplazamiento de la altura afín suma $r$ en toda fila derecha,
$$
             0\le R_z^*-R_z(0)
                         \le |r|\mathbf1_{\{|X-z|\le |r|\}} .
 \tag{509}
$$
En efecto se descartan candidatos antes de aplicar ese desplazamiento. Si la diferencia global supera $|r|$ en módulo, el ganador original se retiene y sigue ganando. En el resto basta comparar con su lectura tras el cambio.

## 3. Deriva al pasar una marca

Con $U_i$ la operación de BD en la columna $i$, $U_i^*$ suma uno al valor en $i$ de una lista y transmite por máximo a los vecinos el valor anterior en $i$. Es el adjunto para el máximo de sumas. Denotamos por $R(h,p,q)$ el segundo máximo de (508), con sus clases. En un corte determinista evaluamos en la misma configuración sin marca agregada
$$
  \mathcal D R=
        \sum_i[R(U_i h,p,q)-R(h,U_i^*p,U_i^*q)].
$$
Una marca real atravesada al avanzar el corte desaparece del futuro y entra en el pasado. Sumando los cambios y aplicando Mecke,
$$
          \mathbb E[R_z(T)-R_z(0)]
                       =\int_0^T\mathbb E\mathcal D R\,du .
 \tag{510}
$$
La suma de cambios es finita casi seguramente por los dos conos terminales ampliados una columna. En la fórmula con marca agregada, para que el cambio sea efectivo se necesita acceso futuro desde $i$ o $i+1$. Los premios y distancias en el futuro se acotan por los conos y sus longitudes. En cada corte determinista el futuro es independiente del perfil previo y la norma de todo orden de cada gradiente es uniformemente acotada por 010 §2. Esto basta para sumar e integrar en valor absoluto a $T,n,z$ fijos, incluso en un intervalo acotado de $z$, restando una altura común para todas las comparaciones.

Si falta una clase pongamos $\Gamma=0$. En otro caso sea $k$ la última fila izquierda, $l=k+1$, $e=p_k$ y $f=q_l$ con $f=-\infty$ si $l$ está vacía. Entonces
$$
   -\mathcal D R=\Gamma=
   \begin{cases}
    (\max(h_k+1,h_l)+f-R_z(u))^+,& e>f,\\
    (\max(h_{k-1},h_k+1)+e-R_z(u))^+,& f\ge e .
   \end{cases}
 \tag{511}
$$
La igualdad $-\mathcal D R=\Gamma$ vale también si falta una clase. En ese caso sigue faltando después de un adjunto por preservación de la prioridad de la clase única. Si es izquierda las contribuciones se cancelan a igual índice, si es derecha se cancela el adjunto en $i$ con el directo en $i-1$ al sumar incrementos sobre el valor sin marca.

Para las dos clases, $R_z(u)=\max_i(h_i+\widetilde m_i)$ donde la lista es $p_i$ a la izquierda de $k$, $\max(e,f)$ en $k$ y $q_{i+1}$ a la derecha. Para un adjunto en $i<k$ la lista combinada cambia por $U_i^*$ y para $i>l$ por $U_{i-1}^*$. En efecto los máximos entre filas de una misma clase se mantienen en ella y una fila vacía que recibe una oferta toma su clase. En la fila compartida basta el máximo con la otra contribución. Tras esas cancelaciones queda un solo incremento directo, en $k$, menos los incrementos de los dos adjuntos en $k,l$. Con $b_k=\max(h_{k-1},h_k+1,h_l)$ el primero es $(b_k+\max(e,f)-R_z(u))^+$.

Si $e>f$, el adjunto en $k$ pasa $l$ a izquierda y da exactamente el incremento directo. El de $l$ conserva $k$ a izquierda, luego el valor $f$ se propaga hacia la derecha y sube uno en su propia fila, consultando respectivamente $h_l,h_k$. Esto da la primera línea de (511), nula en un hueco. Si $f\ge e$, el de $l$ convierte $k$ en derecha aun en empate y da el incremento directo. El de $k$ conserva $l$ a derecha y produce la segunda línea de (511). Esto comprueba el signo sin identificar la deriva con el intercambio de dos perfiles enteros de 044.

## 4. Pagar cada contacto mediante un salto

Usaremos para $d\ge2$ par
$$
    \int_{\mathbb R}|z-r|^{d-2}\int_0^T
                 \mathbb E\Gamma(u,z)\,du\,dz
        \le C_d \ell(T)^3\,
                  \mathbb E (|X|+\ell(T))^{d-2}.
 \tag{512}
$$
La potencia cero vale uno. El control es uniforme en la distancia entre destinos.

En un ambiente ordinario, anclado una vez al comienzo, definimos a lo largo de los cortes
$$
    M_A(u,z)=\max_{i:\,p_i>q_i}(h_i+p_i),\qquad
    M_B(u,z)=\max_{i:\,q_i\ge p_i}(h_i+q_i).
$$
Se admite $-\infty$ en vacío. Cada máximo es no decreciente con el corte y está acotado por $C_z$. En efecto se continúa desde un sitio de la clase considerada por una ruta óptima a su destino. La continuación conserva su clase, pues perder la prioridad en el corte posterior permitiría impugnar la prioridad al comienzo de esa ruta mediante el mismo prefijo. Esto usa exactamente la misma convención de desempate en todos los cortes. Además la altura al corte nuevo es al menos la ganada siguiendo el prefijo. El argumento vale a ambos lados de cada marca.

Consideremos un corte con $\Gamma>0$. Los dos valores $e,f$ son finitos. Vamos a añadir dos marcas consecutivas a efectos de la lectura, la segunda en el tiempo $u$, conservando $p,q$ para el futuro posterior a ellas.

* Si $f\ge e$ tomamos la entrada de cobro $h^*=h$. Añadimos primero en $k$ y después en $l$. Antes de la segunda se usan los premios $U_l^*p,U_l^*q$. La fila $k$ ya no es izquierda. Toda fila que sigue a izquierda lo era y conserva su precio pues el adjunto transmite una oferta de derecha. La primera marca sólo subió $k$. Así $M_A(u-,z)\le R_z(u)$. Después de la segunda $M_A(u,z)\ge b_k+e\ge R_z(u)+\Gamma$.
* Si $e>f$ tomamos la entrada de cobro $h^*=\mathcal S h$, con $(\mathcal S h)_i=h_{i-1}$. Añadimos primero en $l$ y después en $k$. La primera marca sube la altura de $l$ a $b_k$. Antes de la segunda, $U_k^*$ pasa $l$ a izquierda y las filas que siguen a derecha conservan sus precios. Luego $M_B(u-,z)\le R_z(u)$ y después $M_B(u,z)\ge b_k+f\ge R_z(u)+\Gamma$.

El $R_z(u)$ en esas comparaciones es siempre el del ambiente sin las dos marcas. Los $M$ son del ambiente modificado, con entrada $h^*$. Para el segundo caso, **a $u$ fijo**, se puede realizar la pareja $(h,h^*)$ por $(\mathcal S^{-1}\bar h,\bar h)$ con $\bar h$ un perfil ordinario de edad $u$ desde la recta, salvo una constante común. Esto se debe a la traslación de la ley y la independencia del futuro. En el primero basta tomar $h=h^*=\bar h$.
En cada orientación hacemos esta sustitución antes de considerar la unidad anterior al corte. Al final los $M$ se estimarán sobre una sola evolución ordinaria por orientación, con los mismos precios en todos los cortes. No se ha identificado el perfil trasladado en todos los tiempos con un segundo proceso de los mismos relojes.

### 4.1. Truncamiento

Para un corte fijo sean $\mathcal I_u$ las filas con acceso posterior a $a$ o $b$ y $G$ uno más el máximo de los módulos de los gradientes de $\bar h$ en esas filas y a distancia a lo sumo cinco. Entonces
$$
             \mathbb P(G>s)\le C(1+T)e^{-c s}.
$$
Bastan los alcances retrospectivos, la independencia y 010 §2. Para $u\ge1$ incluimos también en $G$ el máximo, en las mismas filas, de los conteos de antecesoras en $(u-1,u)$ de cada terna de columnas vecinas centrada en ellas. La misma cota, cambiando constantes, vale por 018 §3 y la independencia entre esa unidad y el futuro.

En ambas orientaciones sea $\bar F_j$ la lectura ordinaria compensada desde $\bar h$ usando el futuro original y $\bar X=\bar F_b-\bar F_a$, de ley igual a $X$. Si $\Gamma>0$, entonces
$$
     \Gamma\le C G,\qquad |z-\bar X|\le C G,\qquad
     |R_z(u)-\max(\bar F_a,\bar F_b-z)|\le C G .
 \tag{513}
$$
En efecto la última cota se debe al desplazamiento de a lo sumo una fila en las alturas de entrada. Además $h_k+\max(e,f)\le R_z(u)$ y el incremento en (511) es positivo aun usando el menor de $e,f$. Por tanto los dos candidatos $\bar h_k+e,\bar h_l+f$ están a distancia $\le C G$ del máximo ordinario. Esto da (513) porque cada uno se acota por la lectura de su propio destino.

Tomemos $B=\lceil C_d'\ell(T)\rceil$. Por (513) la integral en $z$ con su peso a corte fijo se acota por $C_d G^2(|\bar X|+G)^{d-2}$. Se ha sumado sólo sobre dos orientaciones, pues para cada $z$ hay a lo sumo una interfaz. La norma de cualquier orden fijo de $\bar X$ es $O_d(1+T)$ por el cono aplicado a cada lectura afín compensada, independientemente de $n$. Así por Cauchy y la cola de $G$ la contribución de $G>B$ a la integral completa es $O_d(1)$ tomando $C'_d$ grande. Para $G\le B$ y $0<u<\min(1,T)$ el coste ya está en (512), con sólo el factor $B^2$.

### 4.2. Cambio de configuración y suma de saltos

Restan los tiempos $u\ge1$ con $G\le B$. Fijado el índice de la primera marca de la pareja, aplicamos la compresión de 018 §3 en $(u-1,u)$ a las antecesoras de su terna, con $\delta=1/(B+1)$. Se mantiene el orden relativo de marcas iguales o vecinas y la altura al corte no se altera. La terna queda vacía en $(u-\delta,u)$. La medida imagen restringida está dominada por $\mathrm e$ veces la ley ordinaria, pues el número de marcas movidas es $\le B$ y la familia se recupera en la imagen. Elegimos el instante de la primera marca uniforme en ese hueco, con coste de densidad $B+1$. Esta marca conmuta con todas las posteriores originales hasta $u$. La segunda se pone exactamente en $u$. Resultan los perfiles requeridos en §4.

Sean $F'_a,F'_b,X',C'_z$ las lecturas y cantidades correspondientes en la nueva configuración. Cada altura terminal ha cambiado respecto de la ordinaria sin inserciones en a lo sumo $C B$ por la cota de gradientes alrededor de las columnas de la pareja y la contracción del máximo. Por (513) sólo puede contribuir
$$
               |z-X'|\le C B .
$$
Además el salto de $M_A$ o $M_B$ señalado en §4 tiene dentro de la banda $[C'_z-C B,C'_z]$ una longitud al menos $\Gamma$, aumentando $C$ si hace falta. Esto vale también si se salta desde $-\infty$, pues $R_z(u)$ sin las dos marcas está a distancia $\le C B$ del $C'_z$ nuevo.

Se suman los posibles índices y se usa Mecke para las dos marcas, integrando sus tiempos. Se conserva la restricción de que la primera sea la última de su columna antes de la segunda. Cada marca real en la configuración nueva tiene a lo sumo dos primeras marcas asociadas, una por vecino. Para $z$ fijo, las longitudes de salto en la banda suman a lo sumo $C B$ para cada máximo por monotonía, con la misma ancla y el mismo $C'_z$ en toda la evolución. En esta cuenta primero se mayora el integrando en la imagen por el indicador de $|z-X'|\le CB$ y la longitud del salto dentro de la banda, con el peso $|z-r|^{d-2}$. Sólo se conservan esos datos de la imagen y la restricción sobre la primera marca. La dominación por $\mathrm e(B+1)$ a índices fijos permite después volver a la ley ordinaria para toda la suma.
Integrar sobre $z$ da como cota
$$
         C_d(B+1)B\,\mathbb E\int_{|z-X|\le CB}
                 |z-r|^{d-2}\,dz\le C_d' B^3\mathbb E(|X|+B)^{d-2}.
$$
Con ello queda demostrado (512). La adición de dos marcas se ha usado sobre cantidades no negativas, así que se puede agotar la recta antes de aplicar la cota de saltos.

## 5. Integrar un solo precio

Sea $X'=F_{b-1}-F_a$ en los relojes ordinarios, sin modificación. Escribimos $s=z-r$, así
$$
           R_z^*=F_a+(X-s)^+,\qquad
           R_z(T)=F_a+(X'-s)^+ .
$$
Las variables $X,X'$ son centradas. Para $d\ge2$ par y $x$ real,
$$
    \int_{\mathbb R}|s|^{d-2}
          \big[(x-s)^+-(-s)^+-x\mathbf1_{\{s<0\}}\big]\,ds
                    =\frac{|x|^d}{d(d-1)} .
$$
El integrando es no negativo y se anula fuera del intervalo entre cero y $x$ salvo en su borde. Aplicamos la identidad a las dos variables, restando después de tomar las medias. Por (509)–(512),
$$
    0\le\mathbb E |X|^d-\mathbb E |X'|^d
       \le C_d \ell(T)^3\mathbb E(|X|+\ell(T))^{d-2}.
 \tag{514}
$$
La corrección de (509) está localizada en un intervalo de longitud acotada alrededor de $X$, y aporta a lo sumo $C_d\mathbb E(1+|X|)^{d-2}$. Se puede integrar primero en $|s|\le M$ y luego pasar al límite, usando la identidad no negativa en cada extremo y las diferencias de medias no negativas en (509) y (510).

Para $d=2$ la suma en $n=b-a$ de (514) empieza en cero cuando coinciden los destinos y da $\mathbb E |X|^2\le C n\ell(T)^3$. Si (507) vale a orden $d-2$, el lado derecho de (514) es a lo sumo
$$
                    C_d n^{(d-2)/2}\ell(T)^{3d/2}.
$$
Sumar desde uno hasta $n$ cierra la inducción. La monotonía de las normas prueba (507) en todo orden real finito. De hecho en la primera desigualdad de (514) se puede reemplazar la potencia por cualquier función convexa con crecimiento polinómico. Basta integrar contra su medida de segunda derivada, o usar primero máximos de dos funciones afines y aproximar por funciones poligonales.

## 6. Dos edades en los mismos relojes

Acoplamos las rectas de edades $T$ y $2T$ en los mismos relojes finales. Al comienzo de ese intervalo común de longitud $T$ se tienen la recta de edad $T$ y la recta determinista. Sus gradientes son conjuntamente invariantes por traslación, de media $r$, independientes de los relojes siguientes. La diferencia de alturas de entrada $D$ cumple para cada longitud diádica $l\ge1$
$$
                 \|D_l-D_0\|_4\le C\sqrt l\,\ell(T)^{3/2}
$$
por (507). En (161) podemos usar como segunda entrada la recta determinista. En efecto la variación (159) vale para cualesquiera entradas y (160) sólo precisa que los antepasados de la segunda entrada sean ordenados, con una cota en esperanza para la cantidad de cambios. Ésta es $\le C n (1+T)^{-1/6}$ por (485). Los errores de cono desaparecen por momentos de cada gradiente a tiempo fijo y el resto de la descomposición diádica de 028 §3 no usa estacionariedad temporal.

Sea $\eta^r[T]$ el gradiente en tiempo cero desde la recta en $-T$, con un mismo pasado para todas las edades. Para $T\ge2$ la sustitución en (161) con $b=0$ da
$$
 \begin{aligned}
  \mathbb E|\eta_0^r[2T]-\eta_0^r[T]|
     &\le C\ell(T)^{3/2}
             \sum_{l\ {\rm diádico}} l^{-1/2}\min(1,l T^{-1/6})^{3/4}\\
     &\le C\ell(T)^{3/2}T^{-1/12}.
 \end{aligned}
$$
Las dos series son geométricas a cada lado de $l=T^{1/6}$. Al sumar en $2^j T$ se obtiene convergencia en primera media hacia el gradiente estacionario $\eta_0^{r,\mathrm{eq}}$ construido del mismo pasado. Para identificar la versión, acoplamos en $-2^j T$ la recta con la copia estacionaria del pasado anterior. Son conjuntamente invariantes en espacio y la primera distancia tiende a cero por (39). Queda
$$
       \sup_{r\in K}\mathbb E|\eta_0^r[T]-\eta_0^{r,\mathrm{eq}}|
                      \le C_K T^{-1/12}\ell(T)^{3/2}.
 \tag{515}
$$
Por las colas exponenciales de los dos gradientes, para $p\ge1$ la norma $p$ del error es $\le C_p T^{-1/(24p)}$, truncando a un múltiplo grande de $\ell(T)$ y absorbiendo los logaritmos.

Finalmente tomamos $T_n=(2+n)^{24p}$. Para la recta de edad $\le T_n$ tenemos de (507) la cota puntual de (506). La comparación con la edad $T_n$ cuesta a lo sumo $C_p n T_n^{-1/(24p)}$ en la norma del incremento de equilibrio. La misma estimación sirve para comparar cualquier edad mayor con el equilibrio por (515). Para el máximo en $k$ se aplica el resultado puntual a incrementos de toda longitud $l$, en un orden fijo $q>\max(p,2)$. Se extiende $n$ a la siguiente potencia de dos $N$. A escala diádica $l$ el máximo de los módulos en la partición tiene norma $q$ a lo sumo $C_q(N/l)^{1/q}\sqrt l\,\ell(N)^{3/2}$. Como cada prefijo usa a lo sumo uno por escala, la suma geométrica prueba (506).

La nueva tasa (515) no se ha usado como entrada del argumento de contactos. En particular la cota de gradientes de 010 sólo requiere el control de la forma de 003b y 009 con la construcción de 004, y la densidad de cambios de (485) sólo usa energía a horizonte fijo y una estimación de diferencias mixtas entre dos extremos de semilla. El paso a edades crecientes se hizo después de obtener (507) para todo $n,T$.
