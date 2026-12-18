# Momentos de alturas y masa sobre un suceso de discrepancia

**14 de diciembre de 2026.** Se conserva el factor de presencia de una discrepancia al integrar las oscilaciones de las alturas ordinarias. Se usan dos semillas por comparación, también en tiempo físico.

## 1. Enunciado

Trabajamos bajo [227] y escribimos $M=\sqrt\ell$. Tomamos $1\le m\le N$ real, $C_0\ge2$ fijo, dos puntos deterministas $(x,s),(y,t)$ en la ventana de sitios $|j|\le C_0m$ y tiempos $0\le a\le C_0\ell m$, y el evento
$$
                        V=\{Z_y(t)>Z_x(s)\}.
$$
Si $\rho$ es $r$ o $r+\delta$, definimos
$$
        R^\rho(j,a)=h_j^\rho(a)-h_0^\rho(0)-a v(\rho)+\rho j .
$$
Para todo punto determinista de la ventana, $p\ge1$ fijo y $z\ge1$,
$$
 \begin{split}
      \Pr(V,\ |R^\rho(j,a)|>z M\sqrt m)&\le C_p z^{-p}\sqrt{m/N},\\
      \mathbb E\big[\mathbf1_V |R^\rho(j,a)|^p\big]
                         &\le C_p (M\sqrt m)^p\sqrt{m/N}.         \tag{1}
 \end{split}
$$
Las constantes dependen también de $\nu,C_0$. El evento $V$ se exige sólo sobre los dos puntos prefijados. No se afirma en (1) una cota para el supremo del campo.

En particular tomemos el par $(B_m,L_m)$ en cualquiera de las dos formas siguientes,
$$
  (B_m,L_m)=
     \begin{cases}
     (Z_m(0)-Z_0(0),\ m) &\text{en espacio, }m\text{ entero},\\
     (Z_0(0)-Z_0(\ell m),\ \ell m) &\text{en tiempo}.
     \end{cases}
$$
Entonces para cualquier $a>0$ fijo,
$$
       \Pr\{B_m>0\}\asymp\sqrt{m/N},\qquad
       \mathbb E B_m^a\asymp_a (M\sqrt m)^a\sqrt{m/N}.             \tag{2}
$$
Aquí $L_m$ denota la longitud física de la observación. El único sitio $m=1$ está incluido en espacio, de modo que $p_s\asymp N^{-1/2}$ en [225]. Se requieren $N,\ell$ suficientemente grandes, sin otro límite en $m$.

## 2. Localización adicional

Usamos [226, (2)] con $m_0=1$ y $A_0\le C_\nu$ por [227]. En la localización $G$ se puede pedir además la de todos los orígenes hacia una lista fija de puntos en esa ventana para cualquiera de las dos pendientes, con la dirección de cada una y su propia duración desde $-T$. El número de puntos debe estar acotado por una constante prefijada. En efecto en [226, §3] se agrega esa misma lista en cada corte $-T_j$. Para la implicación de masa previa se siguen usando sólo los dos puntos de $V$. El costo de (5) y el del último fracaso allí se suman también sobre los nuevos destinos. Así, si $C_0\ell m\le T/10$, los dos primeros renglones de [226, (2)] se mantienen con el mismo factor $\sqrt{L/N}$ y con la ventana de localización aumentada en esa forma.

Para $1\le z\le\ell^{\nu+1}$ tomamos
$$
       B=B_0 z^{1/2},\qquad W=B m,\qquad K=(W/2)^{3/2},\qquad
       T=\ell K,\qquad D=B^{1/8},
$$
con $B_0$ fijo suficientemente grande según $C_0$ para tener $D W\le K/8$, $C_0\ell m\le T/10$. Se cumple $K\le\ell^{P}$ para un grado fijo ampliado. Además
$$
          L\le C(m+D W+K/\sqrt N)\le C B^{3/2}m
$$
en la notación de [226], pues $m\le N$. En consecuencia $\Pr(V)\le C\sqrt{m/N}$ al usar $z=1$. Para cada $z$ el costo de $V$ y fallo de las localizaciones pedidas es
$$
                      \le C_q D^{-q}B^{3/4}\sqrt{m/N} .          \tag{3}
$$
Por otra parte, en $V\cap G$ debe haber masa en el intervalo del pasado de [226, (4)] con $j=0$. Llamemos $U$ a este suceso, que se mide a tiempo $-T$ y tiene probabilidad $\le C B^{3/4}\sqrt{m/N}$.

## 3. Semillas para un incremento

Escribimos $c_\rho$ para la dirección de $\rho$. Se usa $c_\rho/c\to1$. Descomponemos $R^\rho(j,a)$ en el incremento espacial centrado entre cero y $j$ a tiempo cero, y la corriente centrada de $j$ durante $[0,a]$. Incluimos los tres destinos en $G$ para la pendiente $\rho$.

Elijamos dos columnas deterministas $i_L,i_R$ en torno a $-c_\rho T$ a distancia $2 D W$ a cada lado, redondeando hacia afuera. Al aumentar $B_0$, en $G$ todos los orígenes de esas tres consultas están entre ellas. En efecto los centros se desplazan en $\le C m$ y el radio pedido es $D W$. Para los incrementos de altura consideremos las diferencias análogas de los premios de semilla desde $i_L,i_R$ a tiempo $-T$.

* En espacio tomemos el incremento desde el menor sitio al mayor, reponiendo luego el signo. Es a lo sumo el de la semilla derecha, por intercambio entre el elegido hacia el mayor y el camino de esa semilla al menor. Es al menos el de la semilla izquierda, usando el elegido hacia el menor.
* En tiempo el incremento de altura es a lo sumo el de la semilla **izquierda** y al menos el de la derecha. Para la primera comparación, el camino de $i_L$ al sitio $j$ a tiempo cero y el elegido hacia $j$ a tiempo $a$ deben encontrarse a más tardar a tiempo cero, pues el segundo empieza débilmente a la derecha y a tiempo cero está a lo sumo en $j$. Se intercambian los sufijos conservando las puntas respectivas de éstos. Para la otra desigualdad se usan el elegido hacia $j$ a tiempo cero y la semilla de $i_R$ a tiempo $a$. Se incluyen los posibles inicios comunes.

Estas comparaciones se hacen con acceso de las semillas y se conservan al centrar. En cada diferencia con origen común se restan los premios
$$
       H_{-T,a'}(i,j')-(T+a')v(\rho)+\rho(j'-i)
$$
hacia las dos puntas. Para cada una, sea $k'=c_\rho(T+a')\asymp K$ y $d=j'-i$. Se tiene $|d-k'|\le C D W$ y $d\in[k'/2,2k']$ por elección de $B_0$. Por [217, (3)] y [208, (6)], el premio centrado con $H^+$ tiene norma de cada orden $q\ge1$ a lo sumo
$$
      C_q M\big(K^{1/3}+(D W)^2/K\big)
                       \le C_q M\sqrt m\, B^{3/4}.                \tag{4}
$$
Para la parte determinista de [217, (3)] tomamos en [208, (6)] un exponente mayor que $P+2$ para absorber el residuo aditivo por $M K^{1/3}$. La falta de acceso cuesta a lo sumo $C e^{-c_1 T}$ por el cono, ya que el cociente entre avance y duración es pequeño.

La excepción de acceso y la de una diferencia que exceda $z M\sqrt m/2$ son pruebas de sólo los relojes posteriores a $-T$. El costo en la intersección con $U$ es a lo sumo
$$
       C_q B^{3/4}\sqrt{m/N}
                   \left((B^{3/4}/z)^q+ e^{-c_1 T}\right).
$$
Esto usa que se ensayan columnas **deterministas**, con las marcas de los mismos relojes. Se suma (3) y se elige $q$ suficientemente grande según $p$, usando $D=B^{1/8}$, $B=B_0 z^{1/2}$. Para el exponencial basta $T\ge\ell$ y $z\le\ell^{\nu+1}$. Resulta la primera cota de (1) en el rango probado.

Si $z>\ell^{\nu+1}$ se pueden usar los momentos de orden arbitrario bajo la ley ordinaria. Por [216, (2)] el incremento espacial centrado tiene normas $\le C_q M\sqrt m$. Para la corriente se usan [217, (1)] y la resta de la fluctuación espacial como en [219, §4] a avance nominal $c_\rho a\le C m$, o la cota maximal de [218, (5)] si $c_\rho a<1$, con las unidades de esa pendiente. Por tanto $|R^\rho(j,a)|$ tiene las mismas cotas. Con $q=p+1$ la estimación de Markov basta porque $z^{-1}\le N^{-1/2}$. Esto prueba la primera línea de (1) en general. Para la segunda se integra la primera a orden mayor que $p$ y se usa $\Pr(V)\le C\sqrt{m/N}$ por debajo de la unidad.

## 4. Masa de un bloque

Tomamos en $V$ los dos extremos en el orden en que $V=\{B_m>0\}$. Las medias son
$$
     \mathbb E B_m=m\delta\quad\text{en espacio},\qquad
     \mathbb E B_m=\ell m\Delta v
                   =m\delta(1+O(N^{-1/2}))\quad\text{en tiempo}
$$
por [225, §1]. Son del orden de $M\sqrt m\sqrt{m/N}$. En el evento de presencia, $B_m$ es la suma de su media y una diferencia de dos incrementos centrados de (1). Se deduce para $a\ge1$ el mayorante de momento de (2). Para $0<a<1$ se interpola con la probabilidad de presencia.

Por Cauchy–Schwarz y la cota del segundo momento se obtiene el minorante de la probabilidad de presencia. Para los demás minorantes sea $Y=B_m/(M\sqrt m)$. Hasta un nivel pequeño $b>0$, el aporte a su media es $\le b\Pr(Y>0)$ y después de un nivel $d>b$ es $\le d^{-1}\mathbb E Y^2$. Eligiendo $b$ pequeño y $d$ grande resulta $\Pr(b<Y\le d)\ge c_2\sqrt{m/N}$. Esto basta para todos los órdenes de (2).

Se comparó con el tomo II cap. 35 §4 de la línea superior, en la versión revisada de [226, §4]. Allí la cota de la oscilación alrededor de la discrepancia usa pruebas simultáneas desde una sucesión de tiempos. Para (1) se hizo la comparación directa de semillas deterministas en dos direcciones a la escala variable $W$. No se trasladaron cotas de oscilación con constantes dependientes de un compacto interior. El uso de [225, §1] en §4 sólo es la identidad de las medias por compensación y [218, (3)]. No se requiere ninguna de las estimaciones de intensidad que se mejoran con esta nota.
