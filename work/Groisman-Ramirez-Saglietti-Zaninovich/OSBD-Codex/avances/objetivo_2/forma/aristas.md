# Aristas estrictas para dos destinos en el espacio y el tiempo

**Sin (CU).** Para el equilibrio ordinario, localmente en $r<r_*$, demostramos la versión de (AristaCercana) de [Objetivo 1 §81](../../prueba_objetivo.md) que necesitamos. Los dos destinos $F,G$ son fijos y sus tiempos pueden ser distintos. Usamos $F,G$ también para sus valores finales desde la entrada estacionaria. Durante todo el cálculo se usan alturas enteras, ancladas antes de las losas y las modificaciones. Trasladamos a cero el menor de los tiempos terminales.

## 1. La arista y su precio

En el corte $u\in[-N,0)$ escribimos $P_k,Q_k$ para los premios futuros hacia $F,G$. Para $j=i+1$ usamos en [testigos](testigos.md)
$$
 \begin{aligned}
 J_i(u)&=\{P_i,Q_j\text{ finitos},\ P_i+Q_j>P_j+Q_i\},\\
 b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\qquad
 D_i=\max_k(h_k(u)+b_{i,k})-h_i(u).
 \end{aligned}
$$
En particular $b_{i,i},b_{i,j}\ge0$ y $\mu(1)<\infty$ por el cono de $F$. El resultado, con $B=100$ en el peso, es
$$
  \boxed{\qquad
       A=\sup_{z\ge0}\frac{\mu(D_i\le z)}{\exp((\log(2+z))^{100})}\le C ,
                 \qquad N>0.\qquad}
 \tag{AristaLibre}
$$
La constante es independiente de ambos destinos y tiempos. El alto exponente del logaritmo no se optimiza.

**Un nivel en cada corte.** Para todo entero $l$ clasificamos las filas viables en $Q_k\le P_k+l$ y $Q_k>P_k+l$, y llamamos $M_l^F,M_l^G$ a los máximos en las dos partes de $h_k+P_k$ y $h_k+Q_k$ respectivamente. El vacío da $-\infty$. Ambos son no decrecientes en el corte, como en [tiempo §3](momentos_tiempo.md) siguiendo la continuación óptima de su propio lado. Una fila viable pertenece a una de las dos partes si al menos uno de los premios es finito.

Para cada corte y nivel hay a lo sumo una arista con $J_i$ y
$$
                        Q_i-P_i\le l<Q_j-P_j.
 \tag{UnCruce}
$$
Para tiempos iguales es Monge, en la orientación correspondiente de los dos destinos. Para tiempos distintos, supongamos primero que $F$ es el destino temprano, de fila $x$. La segunda clase, entre las filas con acceso a $F$, se caracteriza porque para algún $y$ en el corte temprano,
$$
        H(k,y)+C_y>H(k,x)+l,
$$
donde $C_y$ es el premio desde $y$ hacia el destino tardío y $H$ va del corte $u$ al temprano. Para $y\le x$ esto es un intervalo inicial en esa lista de filas, y para $y\ge x$ uno final, por Monge y el intercambio que garantiza los accesos al comparar. Las filas con acceso a $F$ forman un intervalo, porque la cadena de avances más rápida desde cada fila intermedia puede seguir un camino que llega a $x$ desde una fila menor. Las filas restantes con acceso sólo a $G$ pertenecen todas a la segunda clase. Por tanto la primera clase es un intervalo en la lista viable. Si $G$ es el destino temprano, se intercambian los papeles y se usa el complemento con nivel $-l-1$ por integralidad. Ahora es la segunda clase la que forma un intervalo. En ambos casos se prueba (UnCruce), incluyendo los accesos unilaterales. No se presupone un orden global de los dos premios de tiempos diferentes.


## 2. Escalas y competidores

Definimos $g_0(y)=\lceil\exp((\log(2+y))^4)\rceil$ sólo en esta prueba. Para $z\ge0$ tomamos enteros
$$
 \begin{gathered}
 h=r_0\lceil1+z\rceil,\qquad
 P=g_0(h),\qquad W=10P,\qquad Z=W^4,\\
 L=g_0(Z),\qquad S=2L g_0(L),\qquad a=S/2 .
 \end{gathered}
 \tag{EscalasLibres}
$$
El parámetro $h$ sin índice es una tolerancia y $P$ sin índice una duración. Escribimos $D(s)=\exp(\kappa\sqrt{\log s})$, $R_s=s/D(s)^8$ como en [bandas](bandas.md). En cada paso de $h$ a $P$, de $Z$ a $L$ y de $L$ a $a$, el $D$ del tiempo siguiente domina toda potencia del parámetro precedente. Todos los logaritmos involucrados están acotados por $C(\log(2+h))^{64}$.

Llamamos error a un costo $\le C_b A\exp(-(\log h)^b)$ para cada $b>0$ fijo. Se admite multiplicar por cualquier potencia fija de $S$, de $\exp((\log(2+Z))^{100})$ o de sus análogos con otros exponentes de logaritmo fijos. Por [testigos §§1–4](testigos.md), en presencia de $D_i\le Z$ se pagan como errores los fallos de bandas y de ahorro característico a duraciones $P,L,a,S$ en las pruebas que siguen. También se pagan como errores los fallos pequeños a escala $h$ de sucesos de relojes en esas losas y los excesos de gradientes por encima de $h$ en sitios prefijados o fijados por el futuro a antigüedades deterministas. Para los sucesos de relojes se usa (PruebaPeso), para gradientes (SitioPeso). La elección de un índice posterior a la observación de la losa requerirá una unión sobre la lista completa.

Escribimos $Y=h_i(u)$ y omitimos el tiempo en $h_k(u)$. Sea $E$ la conjunción
$$
 \begin{aligned}
 h_k+b_{i,k}&\le Y-3h &&(|k-i|>W),\\
 h_k&\le Y+Z,\qquad b_{i,k}\le Z,\qquad h_k+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{aligned}
 \tag{Cercar}
$$
Así $E$ implica $D_i\le Z$. Mostramos
$$
                  \mu(D_i\le z)\le C\mu(E)+\text{error}.
 \tag{MoverArista}
$$
En las $P$ unidades pasadas añadimos para cada prueba por separado un Poisson de tasa $12h/P$ en la banda determinista de radio $R_P$ hacia $i$. Con $D_i\le z$, salvo error, un óptimo original hacia $i$ queda dentro de ella por (BandaEstirada). La cantidad de nuevos cobros disponibles en la fila ocupada por ese camino tiene media $12h$, así que se pueden ganar $6h$ con probabilidad condicional al menos $3/4$. La densidad de la ley aumentada respecto de la ordinaria en la banda de volumen $V$ es $e^{-\lambda V}(1+\lambda)^m$, con $\lambda=12h/P$ y $m$ el conteo aumentado al evaluarla tras la adición. Se tiene $\lambda^2 V\le C h^2/D(P)^8$. Por Chernoff la probabilidad de densidad superior a dos bajo la ley aumentada es pequeña a escala $h$. En efecto el logaritmo tiene media $O(\lambda^2 V)$, y una desviación constante exige variar el conteo en al menos $d/\lambda$, con costo $\le C\exp(-d'\min(1/(\lambda^2 V),1/\lambda))$. Este suceso en términos del reloj ordinario y los auxiliares se descuenta bajo $D_i\le z$ por (PruebaPeso).

Fuera de errores la adición no mejora sitios a distancia mayor que $W$, pues la banda está en $[i-2P,i+2P]$ y un avance adicional de $8P$ en tiempo $P$ a tasa a lo sumo dos cuesta una probabilidad exponencialmente pequeña. En las filas a distancia $\le W$ el número máximo de cobros hacia cada una a tasa a lo sumo dos es $\le 40P$ salvo fallo exponencial por (Cam). Se imponen también $|\eta|\le P$ en radio $60P$ en el corte inicial y el final ordinario. Por comparación con la vertical los cambios de alturas en el corte cuestan entonces $\le C P^2$, y las diferencias ordinarias desde $i$ en radio $W$ están acotadas en módulo por $C P^2$. Con $D_i\le z$ esto da también $b_{i,k}\le z+C P^2$ allí. Así, con la ganancia en $i$, se obtiene (Cercar) en el ambiente aumentado. Conservando la densidad hasta dos y retirando el resto de condiciones se deduce (MoverArista).


## 3. Cajas ocupadas por una trayectoria

Fijamos en $u-S$ el perfil de entrada y fijamos el futuro posterior a $u$. Elegimos un óptimo $\chi$ desde esa entrada hacia $i$ en $u$ por prioridad determinista de certificados. Cada certificado da la lista de cobros y decisiones, admitiéndose omitir marcas verticales, sin que ello mejore el óptimo. Se permite la lista vacía. El cono finito permite elegir primero el mejor premio y luego por un orden medible de las listas que no depende de las otras marcas.

Por Mecke múltiple, a lista insertada $\pi$ fija, el suceso $E_\pi$ de que se cumpla $E$ y se elija esa lista es decreciente en las marcas del fondo. En efecto la selección prohíbe certificados preferibles, los cuales de existir se conservan al agregar marcas. El valor de $Y$ en (Cercar) se sustituye por el de $\pi$, denotado $Y_\pi$, sin más restricciones que cotas superiores sobre las otras alturas. Cuando se integran las probabilidades de $E_\pi$ sobre las listas, la entrada y el futuro, con los pesos de $\mu$, se obtiene precisamente $\mu(E)$. Esta operación se puede efectuar primero por número de marcas, palabra de decisiones y filas, integrando los tiempos ordenados. Se usa Tonelli. Así no se aplica asociación condicionando en un suceso de buen comportamiento del entorno.

Dividimos las $S$ unidades en $S/L$ tramos de duración $L$. En cada uno tomamos cajas de anchura $\lceil R_L\rceil$ en la coordenada $x-i+c(u-t)$ para la fila $x$ al tiempo $t$, con paredes en múltiplos de esa anchura. Se conservan las cajas que tocan $[-4R_S,4R_S]$ en esa coordenada. Sea $\mathcal B$ su unión, usando bordes semiabiertos para las medidas, de volumen $\le C S R_S$. En cada tramo se retiran todas las cajas conservadas cuyo cierre toca $\pi$, incluyendo ambos sitios en un avance y ambos lados de un corte temporal. Escribimos $\mathcal U_\pi$ para las retiradas y $\mathcal R_\pi$ para las restantes. No hay marcas de la lista en $\mathcal R_\pi$.

Una lista es regular si en cada tramo se retiran a lo sumo $C_0$ cajas, con $C_0$ grande fijo. El costo de $E$ con $\chi$ no regular es un error. Por (BandaEstirada) en las últimas $S$ unidades basta considerar en los cortes todas las filas en radio $3S$. Hacia cada una en cada tramo aplicamos (BandaEstirada) a duración $L$, con costo total de fallo admitido por [testigos §4](testigos.md). Como cada prefijo de $\chi$ realiza la altura ordinaria, el rango en coordenada lateral en cada tramo es $\le 2R_L+2$ fuera de esos fallos. Esto basta para la regularidad. Las secciones de $\mathcal U_\pi$ tienen en ese caso tamaño $\le C R_L$.


## 4. Rivales lejanos

Sea $Q_\pi$ el evento de que exista una trayectoria desde la entrada a alguna fila a distancia $\le W$ de $i$ en $u$, con valor incluyendo la entrada al menos $Y_\pi-2Z$ y tiempo de ocupación de $\mathcal R_\pi$ al menos $S/4$. Se permiten las marcas de la lista. Probamos
$$
                    \mu(E)\le 4\mu(E,Q_\chi^c)+\text{error}.
 \tag{RivalExterior}
$$
Para cada lista fija en Mecke aumentamos en $\mathcal R_\pi$ la tasa del fondo en $\lambda=40Z/S$. Si antes se tenían $E_\pi$ y $Q_\pi$, al testigo de $Q_\pi$ se le pueden agregar cobros de media al menos $10Z$, sin cambiar su movimiento. Con fallo $\le C e^{-dZ}$ se alcanza un valor superior a $Y_\pi+Z$, que impide $E_\pi$. Usando también la monotonía de $E_\pi$ se tiene, antes de cualquier condicionamiento en la selección,
$$
      \mathbb P_+(E_\pi)\le
       \mathbb P(E_\pi,Q_\pi^c)+C e^{-dZ}\mathbb P(E_\pi).
$$
El último término reintegrado es un error por $\mu(E)\le w(Z) A$.

La densidad de $\mathbb P_+$ multiplica a $\mathbf1_{E_\pi}$ bajo la ley ordinaria. En $\mathcal R_\pi$ el conteo del fondo es el de todos los relojes pues allí no hay marcas de la lista. De vuelta en el ambiente original exigimos para $\mathcal B$ y cada caja por separado que el conteo se aparte del volumen $V$ en a lo sumo $(1+\sqrt V)(\log S)^{B_2}$, donde $B_2$ se toma tan grande como haga falta para el exponente de error solicitado. Chernoff y (PruebaPeso) lo permiten, pues el costo de probabilidad antes de ponderar es $\le C\exp(-d(\log S)^{B_2})$ por prueba, y el número de cajas es polinómico en $S$. Para una lista regular restamos de la unión sólo $O(S/L)$ cajas. El logaritmo de la densidad en módulo en esa realización es
$$
 \begin{aligned}
 &\le C\lambda^2 S R_S+
    C\lambda(\log S)^{B_2}\big(\sqrt{S R_S}+(S/L)\sqrt{L R_L}\big)\\
 &\le C Z^2/D(S)^8+
    C Z(\log S)^{B_2}\big(D(S)^{-4}+D(L)^{-4}\big)=o(1).
 \end{aligned}
$$
Se usaron los volúmenes máximos de las cajas, aumentando constantes para el uno en la tolerancia. Con (EscalasLibres), $D(L)$ domina a $Z$ y a toda potencia de $\log S$ juntas. Para cada exponente prefijado basta entonces que $h$ sea suficientemente grande. La integral de la izquierda de la comparación de $\mathbb P_+$ es al menos $\mu(E)/2$ menos errores, lo que da (RivalExterior). En (RivalExterior) y lo que sigue las estimaciones se requieren sólo para $h$ grande según el exponente de error elegido. Para $h$ acotado se amplían las constantes usando $\mu(E)\le w(Z) A$.

## 5. Rivales cercanos y disjuntos

Sea $Q_\pi'$ la existencia en una de las dos mitades de longitud $a$ de una trayectoria sin cobros de $\pi$ en la mitad, que llegue a radio $3S$ de $i$ al final de la mitad, ocupe $\mathcal U_\pi$ por tiempo al menos $a/2$ y tenga premio centrado a precio $r$ al menos $-\sqrt a/D(a)^2$. Entonces
$$
                         \mu(E,Q_\chi')\le\text{error}.
 \tag{RivalInterior}
$$
En efecto sólo se necesitan las listas regulares. A lista fija la prueba es creciente en el fondo y $E_\pi$ es decreciente. Por Harris la probabilidad de intersección está acotada por el producto. Se puede justificar Harris para los relojes por los conteos en celdas de refinamientos finitos y convergencia de martingalas, acoplando los puntos uniformes de manera creciente en cada conteo. La prueba sobre el fondo fresco tiene probabilidad pequeña a escala $a$ por (PocoTiempo) de [bandas](bandas.md), pues $C R_L\le D(a)$ eventualmente y hay $O(S)$ destinos en la lista. Al reintegrar el otro factor da a lo sumo $\mu(E)\le A w(Z)$, absorbido en el error.


## 6. El conteo

En $E$, salvo errores, pedimos $|h_j-Y|\le h$ y que todos los óptimos de equilibrio hacia las filas en radio $W$ de $i$ durante la losa estén contenidos en $\mathcal B$, en radio $3S$ en el corte medio y con premio centrado en cada mitad al menos $-\sqrt a/D(a)^2$. Para ello se usan [testigos §4](testigos.md), $W=o(R_S)$, y la prueba de ambas mitades para todos los sitios de corte en la lista de radio $3S$. Los prefijos realizan la altura ordinaria y las dos mitades se leen con sus propias entradas de equilibrio.

Elegimos el nivel $l$ entero más cercano a $b_*=Q_j-P_i$ en el intervalo de (UnCruce). En $E$ su distancia a $b_*$ es $\le Z+1$, porque $Q_i-P_i-b_*\le b_{i,i}\le Z$ y $b_*-(Q_j-P_j)\le b_{i,j}\le Z$. Las diferencias $F-Y-P_i$ y $G-Y-Q_j$ están respectivamente en $[0,Z]$ y $[-h,Z]$ usando $i,j$ como competidores. Luego
$$
       |l-(G-F)|\le5Z,\quad M_l^F(u)\ge F-Z,\quad
                                   M_l^G(u)\ge G-2Z .
 \tag{NivelesLibres}
$$
Los ganadores de ambos lados están en radio $W$ por (Cercar), pues más lejos tendrían precio corregido más altura a lo sumo $Y-3h$. Sus alturas ordinarias son al menos $Y-Z-h\ge Y-2Z$.

Supongamos además que no ocurren $Q_\chi,Q_\chi'$. Si ninguno de los dos máximos aumentara durante la losa, unos óptimos desde sus ganadores al comienzo permanecerían en sus propios lados y realizarían en cada corte la altura ordinaria y el máximo de su lado. En efecto, perder la clasificación a lo largo de una continuación óptima es imposible por empalme, y un puntaje mejorado al llegar a un corte aumentaría el máximo correspondiente. Para estos dos caminos vale el argumento de (OrdenEncuentros) de [extinción de marca §5](../../extincion_marca.md). Si se puede pasar del primero al segundo siguiendo un trozo de $\chi$ entre encuentros, se obtiene $M_l^G\le M_l^F+l$. Las alturas en los encuentros son las ordinarias y se usa la comparación de premios del primer origen. Si se puede pasar del segundo al primero, se obtiene $M_l^G>M_l^F+l$ por el segundo origen. No pueden ocurrir ambos órdenes. Por tanto en una de las dos mitades uno de los caminos evita a $\chi$ por completo, contando los instantes anterior y posterior a las marcas. El argumento se desarrolla antes de ambos destinos.

Ese camino termina la losa con altura al menos $Y-2Z$ y permanece en $\mathcal B$. Como no se cumple $Q_\chi$, pasa menos de $S/4$ en la parte exterior a las cajas retiradas. En la mitad disjunta ocupa las retiradas por al menos $S/4=a/2$, sin cobrar allí marcas de la lista y con el premio requerido por $Q_\chi'$. Esto es imposible. Alguno de los dos máximos aumentó durante las últimas $S$ unidades.

El conteo final se hace en una sola realización, con las alturas ancladas antes de $-N-S$. Por (NivelesLibres) hay a lo sumo $10Z+1$ niveles en todo el intervalo, ya que $G-F$ es común. A nivel fijo (UnCruce) deja a lo sumo una arista por corte. El último aumento de uno de los dos máximos antes del corte tiene valor posterior a distancia $\le2Z$ de su cota final, por (NivelesLibres). Cada máximo no decreciente tiene a lo sumo $2Z+1$ aumentos así por integralidad, aun con un salto desde $-\infty$, y cada aumento se cobra por longitud de tiempo a lo sumo $S$. El cono en el horizonte extendido es finito. Sumando y usando (MoverArista), (RivalExterior) y (RivalInterior) se obtiene
$$
              \mu(D_i\le z)\le C S Z^2+C' e^{-\log h} A .
$$
Las constantes aquí son uniformes en $r_0$ una vez grande, pues las pruebas sólo usan $h$ y $z\le h$. Elegimos $r_0$ fijo con $C'/r_0\le1/2$. Se tiene $\log(S Z^2)\le C_{r_0}(1+\log(2+z))^{64}$. Al dividir por $w(z)$ y tomar supremos se sigue $A\le C''+A/2$, con $A$ finito de antemano. Queda (AristaLibre).

## 7. Amplitudes de contacto

En los símbolos de [tiempo §2](momentos_tiempo.md) para la pareja ordenada $F,G$, si $X_F>0$ y $d_G>d_F$ entonces $J_i$ y $D_i\le f_i(u-)$ se cumplen en el ambiente sin las dos inserciones. En efecto escribimos $b_i'=h_i+f_i$ para la nueva altura en $i$. La primera condición da $b_i'+P_i>F$ y $d_F=(1+P_j-P_i)^+$, y la segunda implica $1+b_i'+Q_j>G$, $d_G\le(1+Q_j-Q_i)^+$. Así $P_i,Q_j$ son finitos y hay desigualdad estricta de la arista, aun sin accesos cruzados. Además $F-P_i\le b_i'$ y $G-Q_j\le b_i'$ por integralidad. El máximo en $D_i$ es $\max(F-P_i,G-Q_j)$, como se quería.

Sea $m_i=f_i+f_{i+1}$ y $k_i$ la cantidad de antecesoras en la unidad anterior, en el sentido de [tiempo §3](momentos_tiempo.md). Se obtiene para algún $d>0$
$$
      \int_{-N}^0\mathbb E\sum_i
       \mathbf1_{\{X_F>0,\ d_G>d_F\}} e^{d(m_i+k_i)}\,du\le C .
 \tag{ContactoLibre}
$$
En cada clase $n\le m_i+k_i<n+1$ basta $D_i\le n+1$. Si $n$ es grande, o bien uno de los dos gradientes tiene módulo al menos $n/4$, o $k_i\ge n/4$. Se aplican (SitioPeso) o (PruebaPeso) a duración uno con (TamanoPasado) de [Objetivo 1 §79.3](../../prueba_objetivo.md). El factor $w(n+1)$ es $e^{o(n)}$ y se elige $d$ suficientemente pequeño. La cota vale para cada orientación de los destinos. En particular no requiere que el posterior sea el de la izquierda.

