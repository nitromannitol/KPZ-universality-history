# Momentos de todos los órdenes en el equilibrio cerca del eje

**14 de diciembre de 2026.** La prueba comienza por desviaciones entre la escala difusiva y una fracción de la escala lineal. Para las muy grandes se traslada una de las leyes de comparación hacia el eje. Sólo se usa una estimación de momentos de la línea superior para un equilibrio auxiliar fijo.

## 1. Resultados y separación de insumos

Usamos las convenciones de [211], $\ell=1/c$, $M=\sqrt\ell$, $r=r(c)$, $v=v(r)$ y $X_n=h_n(0)-h_0(0)+rn$. La ley en toda la nota es la ordinaria en un corte determinista. Sean $\nu\ge1$ y $p\ge1$ fijos. Para $\ell$ grande y $1\le n\le\ell^\nu$,
$$
          \Pr\{|X_n|> z M\sqrt n\}\le C_{p,\nu} z^{-p}
                         \qquad (1\le z\le\sqrt n/8).             \tag{1}
$$
Aquí sólo suponemos las propiedades de [211, §1], sin una cota a priori de momentos superiores para el gradiente.

Tomamos ahora las leyes ordenadas en las pendientes, incluyendo un equilibrio auxiliar fijo de pendiente $r_*$ mayor que todas las que se usan cerca del eje, en el que $\eta_0^+$ tiene momentos de todo orden. La notación $r_*$ es local a la prueba, distinta del extremo del intervalo de pendientes de densidad fija. Precisamos este insumo y su alcance en §5. Entonces
$$
  \|\eta_0^-\|_{L^p}\le C_p M,\qquad
  \|\eta_0^+\|_{L^p}\le C_p,\qquad
  \left\|\max_{|i|\le n}|X_i|\right\|_{L^p}\le C_{p,\nu} M\sqrt n . \tag{2}
$$
En particular la probabilidad de (1) se acota del mismo modo para todo $z\ge1$. Estas conclusiones se refieren a los equilibrios de [212] con el acoplamiento ordinario. La nota no usa convergencia de la varianza a pendiente fija.

## 2. Precios desde una columna desplazada

Fijamos un entero $L=256$. Escribimos $u=z/\sqrt n\in[n^{-1/2},1/8]$, y
$$
                k=\lceil 128 L n/u\rceil,\qquad T=k\ell.
$$
En las dos comparaciones se toma una columna $a$ de origen y tres destinos $y$ del modo siguiente,
$$
 \begin{array}{c|c|c}
          &a&y\\ \hline
   \text{arriba}& n-k+\lfloor uk\rfloor &0,\ n,\ n+Ln\\
   \text{abajo}& -k-\lfloor uk\rfloor &-Ln,\ 0,\ n .
 \end{array}
$$
Sean
$$
 \begin{split}
       C(a,y)&=H_{0,T}(a,y)-Tv+r(y-a),\\
       P(a,y)&=T G((y-a)/T)-Tv+r(y-a),
 \end{split}
$$
con $G$ de [208], la forma de semilla por tiempo.

Entre el menor y el mayor de cada lista de destinos, sea $w=(y-a)/k-1$. En la primera $|w+u|\le u/32$, en la segunda $|w-u|\le u/32$. En efecto $Ln/k\le u/128$ y $1/k\le u/(128 L n)$. En ambos casos $|w|\ge (31/32)n^{-1/2}$ y $|w|\le 33/256$. Para cualquier pendiente de apoyo de la función cóncava $P(a,\cdot)$ en ese tramo se tiene, por [208, (7)],
$$
        r(c)-r(c(1+w))
           =M\big((1+w)^{-1/2}-1\big)(1+O_{\nu'}(c^\gamma)),
$$
con $\gamma=1/1000$ y cualquier grado fijo $\nu'$ que cubra $n$. Para usar (7) se toma $P$ de esa nota mayor que $\nu'+1$, con el máximo de las dos direcciones como parámetro pequeño. Por la fórmula exacta con denominador $\sqrt{1+w}(1+\sqrt{1+w})$, todas las secantes entre nuestros destinos están en
$$
      [3uM/8,\,3uM/4]\quad\text{arriba},\qquad
      [-3uM/4,\,-3uM/8]\quad\text{abajo}.                        \tag{3}
$$
Se ha usado sólo el encierro de las secantes entre los apoyos de sus extremos.

Para cada $q\ge1$ fijo, salvo probabilidad $\le C_{q,\nu'}z^{-q}$, simultáneamente en las seis pruebas hay acceso y
$$
                  |C(a,y)-P(a,y)|\le u n M/32 .                  \tag{4}
$$
En efecto con $m=y-a\asymp k$ se aplica [60, §3] a $K'=m$, $\ell'=T/m\asymp\ell$ con posiciones cero y tiempos cero y uno, trasladando el origen. El premio con piso cero tiene, tras restar $T G(m/T)=m g(T/m)$, norma de cualquier orden fijo a lo sumo $C M k^{1/3}$. El grado polinómico necesario es fijo pues $k\le C_L n^{3/2}$. El cociente de la escala de error sobre $u n M$ es a lo sumo $C_L z^{-4/3}$. La falta de acceso cuesta $\le C e^{-c_0T}$ por el cono de [208]. Basta Markov con momento suficiente y unión. Los argumentos se aplican para $n$ grande según las constantes fijas. Para los demás $n$ en un intervalo acotado se puede tomar la cota de fallo mayor que uno.

## 3. Una recurrencia hacia intervalos mayores

Trabajamos a la salida de la losa $[0,T]$ con entrada del equilibrio. Escribimos $X_y(T)=h_y(T)-h_0(T)+ry$. Con (4) se verifican estas implicaciones.

* Si $X_n(T)>u nM$, todo origen ganador de $n$ está estrictamente a la derecha del $a$ de arriba. En efecto uno a su izquierda o en él daría por Monge
$$
               X_n(T)\le C(a,n)-C(a,0)<unM
$$
por (3)–(4). Con un origen a la derecha, el mismo intercambio hacia el destino $n+Ln$ da
$$
       X_{n+Ln}(T)-X_n(T)\ge C(a,n+Ln)-C(a,n)> u L n M/4 .
$$

* Si $X_n(T)<-u n M$, todo origen ganador de cero está estrictamente a la izquierda del $a$ de abajo. De lo contrario $X_n(T)\ge C(a,n)-C(a,0)>-u n M$. Con un origen a la izquierda,
$$
         X_0(T)-X_{-Ln}(T)\le C(a,0)-C(a,-Ln)<-u L n M/4 .
$$

Estas comparaciones incluyen los empates por la misma razón que [211, (5)]. Usan los dos premios cruzados con acceso para obtener los ordenados y luego la desigualdad de máximos en la entrada. Por estacionariedad en espacio y tiempo, para cada signo por separado, poniendo $p_\pm(n,z)=\Pr\{\pm X_n> z M\sqrt n\}$,
$$
          p_\pm(n,z)\le C_{q,\nu'}z^{-q}+p_\pm(Ln,4z),           \tag{5}
$$
pues $\sqrt L/4=4$. La recurrencia no requiere independencia entre errores de sucesivos pasos.

Para el $p$ deseado hacemos $m=\lceil p\log_4 z\rceil$ iteraciones. Los parámetros $z_j=4^j z$, $n_j=L^j n$ satisfacen $z_j/\sqrt{n_j}=4^{-j}u$. Además $n_m\le L n z^{4p}\le L n^{1+2p}$. Así se puede elegir de antemano $\nu'>(1+2p)\nu+1$ para todas las pruebas. Por [211, (2)] la última probabilidad es a lo sumo $C_{\nu'}/z_m\le C_{\nu'} z^{-1-p}$. Sumando la serie de los errores con $q=p$ se obtiene (1).

## 4. De las desviaciones moderadas a un gradiente arbitrario

Por el orden con $r_*$ se tiene $\|\eta_i^+\|_{L^p}\le C_p$ para toda pendiente suficientemente negativa. Sea $z$ suficientemente grande, sin cota superior. Tomamos una segunda escala
$$
                  \ell'=z\ell,\qquad M'=\sqrt z\,M
$$
y una pendiente $r'=r(1/\ell')$ que cumple $r'<r$ y $0<-r'\le2M'$ por [208, (4)]. Por orden
$$
                    \Pr\{\eta_1^->z M\}
                       \le \Pr\{-\eta^{r'}_1>\sqrt z\,M'\}.      \tag{6}
$$
En esa ley tomamos $N=\lfloor\sqrt z/8\rfloor$. Se cumple $N\le\ell'$ sin importar cuánto supere $z$ a una potencia de la escala inicial. Si ocurre el evento de la derecha de (6) y además
$\sum_{i=2}^N(\eta_i^{r'})^+\le N M'$, entonces
$$
   X_N^{r'}=-\sum_{i=1}^N\eta_i^{r'}+r'N
                    > (\sqrt z-3N)M'\ge 5 N M'.
$$

La suma excluida tiene probabilidad de exceso $\le C_q(M')^{-q}\le C_q z^{-q/2}$ por la desigualdad triangular en $L^q$. El otro suceso se acota por $C_q N^{-q/2}$ mediante (1) a escala $\ell'$, grado uno y parámetro $\sqrt N/8$, para $N\ge64$. Con $q$ arbitrariamente grande se deduce la primera estimación de (2) integrando en $z$. Esta comparación sólo usa distribuciones marginales ordenadas, por lo que no es necesario realizar todos los $z$ en un espacio común.

Para volver al bloque de longitud $n$, (1) integrado hasta el umbral superior con exponente mayor que $p$ controla el momento $p$ de $X_n/(M\sqrt n)$ en ese rango. Por encima de ese umbral usamos Cauchy–Schwarz y
$$
         \|X_n/(M\sqrt n)\|_{2p}\le C_p\sqrt n,
$$
que se sigue de la suma de las normas de los gradientes. Para $n\ge64$ la probabilidad de la parte restante es a lo sumo $C_q n^{-q/2}$ por (1) al final del rango, suficiente con $q>2p$. Para $n<64$ sirve la suma directa de normas. Por traslación resulta
$$
           \|X_i-X_j\|_p\le C_{p,\nu} M\sqrt{|i-j|}
$$
para distancias hasta $4\ell^\nu$ aumentando el grado fijo. Para el máximo se cubre $[0,n]$ por el intervalo diádico $[0,2^m]$, $n\le 2^m<2n$. La norma de orden $q>\max(p,2)$ del mayor incremento en módulo a nivel $j$ es a lo sumo $C M\sqrt n\,2^{-j(1/2-1/q)}$ por la suma de momentos sobre $2^j$ intervalos. Se suman esos máximos hasta $j=m$ para construir cada suma parcial. Se procede igual en $[-n,0]$. Queda probado (2).

## 5. El único insumo de colas a densidad fija

Para (2) usamos como resultado externo una instancia puntual de (LateralesExp) del cap. 63 §4, tomo III de la línea a densidad fija, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`. En la consulta del 14 de diciembre se revisaron los dictámenes de `../avances/objetivo_2/forma/revision.md`, `02cb90f8783215c3`, §§3, 8, 11 y 37. Los dictámenes son favorables con la corrección incorporada en (LocalExp), donde el primer exponente lleva el factor $C_*^{-1/2}$. El resultado es anterior al cierre de curvatura y al uso de un límite de fluctuaciones. No necesita la línea del eje. Los caps. 55 y 60 de la misma fuente identifican el intervalo de pendientes interiores y el equilibrio a densidad determinista. Se usa [A] §3.2 en la versión de [211] para el orden entre tales equilibrios.

En concreto fijamos de una vez una dirección interior, por ejemplo $1/2$, y $r_*=-G'(1/2)$. Las hipótesis son relojes unitarios independientes en la recta, ley estacionaria ordinaria de esa pendiente y un intervalo compacto interior que la contiene con margen. Para $n=1$ se concluye que $\Pr\{\eta_0^{r_*}>B+z\}\le C e^{-b z}$ para $z\ge1$ con $B,C,b$ fijos. No se aplica esa estimación en $r$ ni en $r'$. El orden en [212, §2] se puede realizar incluyendo $r_*$ y las dos pendientes que se comparan por el mismo promedio temporal con redondeo monótono. Por las identificaciones interiores, para cada una de esas pendientes el minimizador es único, luego la densidad espacial del equilibrio obtenido es determinista. En efecto en la desintegración por densidad de [A, §3.1] todas las componentes minimizan el mismo costo de [211, §2]. La unicidad a densidad determinista da las leyes requeridas. En ese sentido el control superior de $\eta^+$ empleado en §4 tiene exactamente las constantes para el único $r_*$ elegido, sin evaluar una constante local en un compacto que crezca con $\ell$.

La recurrencia (5) difiere de un paso al equilibrio mediante infinitos horizontes. En una iteración hacia tamaños no acotados por potencias de $\ell$, las secantes de (3) quedarían fuera del alcance de [208]. Se corta tras un número de pasos suficiente para el orden de momento pedido y se usa [211] en la misma ley. El corrimiento adicional de §4 se efectúa después de ese cierre finito. Si se prescinde del insumo externo para el lado positivo de un gradiente, se mantienen (1) y la implicación de §4 bajo la cota de ese lado.
