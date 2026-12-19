# Pérdida de movilidad a tiempos menores que la escala local

**Sin (CU).** Para pendientes $r$ en un compacto interior, escribimos $c=v'(r)$, $j=v(r)$, $w_h=v'(r+h)-v'(r-h)$. Usamos el tránsito centrado $X_r(t)$ de [franja](franja.md). Sea una sucesión con $h\downarrow0$, $B=h^{-1}$, $R=B^2$, $r$ variable y $T>0$ tal que
$$
                        T w_h/R\longrightarrow0 .
 \tag{Corto}
$$
Mostraremos un fenómeno rígido en esta sucesión, y en [duplicación](duplicacion.md) veremos que (Corto) se conserva al multiplicar $h$ por una constante fija. Toda la prueba usa la ley ordinaria de la recta.

## 1. Una mejora de la estimación local

Para todo $s\ge0$, sin promediar sobre centros vecinos, se tiene
$$
              \sup_{|z-r|\le h/2}U_z(s)
                   \le C(B+h s w_h) .
 \tag{LocalExacto}
$$
En efecto para un punto $z$ del interior de $[r-h,r+h]$ usamos (Retroaccion) de [réplicas](replicas.md) con paso $(h-|z-r|)/2$ y $\epsilon=1/4$. Al seguir la rama que maximiza, después de $l$ pasos la distancia al borde es $\ge 2^{-l}(h-|z-r|)$. Toda oscilación empleada está acotada por $w_h$. La suma de los costos para $|z-r|\le h/2$ es a lo sumo $C\sum_{l\ge0}4^{-l}(2^l B+h s w_h)$. Se itera a parámetros fijos. El resto va a cero para cada $s$ por ejemplo por (DifusivoLibre) en tiempo y espacio. Esto demuestra (LocalExacto).

En particular para $0\le s\le R/w_h$ y $|z-r|\le h/4$, utilizando paso $h/4$ en (MomentoFranja), (SalirFranja) y (DeficitFranja),
$$
 \begin{gathered}
   \mathbb E |X_z(s)|^p\le C_p B^p,\\
   \mathbb P\{\text{algún óptimo de equilibrio a destino fijo sale de su
                 franja de radio }aR\}\le C_p a^{-p},\qquad a\ge1.
 \end{gathered}
 \tag{EscalaPropia}
$$
La franja se centra a velocidad $v'(z)$ y las constantes son uniformes en **toda** la duración indicada. Por (Corto) se incluye $s=NT$ para cada $N$ fijo a partir de un índice dependiente de $N$.


## 2. Una losa corta tiene un camino de costo pequeño

Sea $m=\lfloor cT\rfloor$. Para cada $\delta,\epsilon>0$ fijos, hacia la celda $|y-m|\le\delta R$ con tiempo final $T$ existe con probabilidad tendiente a uno un camino desde tiempo cero de precio
$$
                   Z_r=H(\pi)+r\Delta i-jT\ge-\epsilon B .
 \tag{CasiGratis}
$$
El origen es libre y la celda se puede trasladar por cualquier entero.

Si la ausencia tuviera probabilidad al menos $p>0$ en una subsucesión, tomemos un intervalo de $N$ losas, dirección $c$ y destino $\lfloor cNT\rfloor$. Por (EscalaPropia), con probabilidad $\ge 9/10$ hay un camino de precio total $\ge -D B$ confinado en $|i(u)-cu|\le D R$ para $D$ grande fijo independiente de $N$. En efecto usamos un óptimo de equilibrio y la oscilación de entrada en la franja por [DifusivoLibre](difusivo.md). Por (FranjaLibre) en ambas orientaciones y (LocalExacto), fijamos además $D'$ grande tal que con probabilidad $\ge 9/10$ todos los prefijos y los sufijos en esa franja, con inicio cero o final $NT$ fijos respectivamente, tienen precio $\le D'B$. De nuevo $D'$ no depende de $N$.

En cada losa se cubre la sección final de la franja con $k=k(D,\delta)$ celdas trasladadas. Por asociación de sucesos decrecientes la probabilidad de ausencia en todas las celdas es al menos $p^k$. Para la asociación se puede truncar a un número finito de filas y usar el paso a Poisson de Harris o la asociación de procesos de Poisson. Al abrir el origen a todas las filas basta el límite monótono. Entre losas hay independencia. Fijemos $M$ entero con $M\epsilon>D+2D'$. Para un $N$ fijo suficientemente grande, la probabilidad de que se dé la ausencia conjunta en $M$ losas consecutivas supera $1/2$, por grupos disjuntos de $M$ losas. Pero en ese caso el camino del primer requisito, si se da también el segundo, tiene precio total a lo sumo $(2D'-M\epsilon)B<-D B$. Esto prueba (CasiGratis).


## 3. Las traslaciones que se podrían repetir

Por diagonalización podemos tomar $\delta=\epsilon=\delta_i\downarrow0$ en (CasiGratis), con $i$ el índice de la sucesión. Elegimos por los relojes de la losa una pareja de extremos y un camino testigo en el éxito, con una regla que se traslada con la celda. En el fallo asignamos extremos $0,m$ sin exigir camino. Se puede buscar por distancia creciente de la fila inicial al cero y desempatar por el menor índice y luego por el orden de los saltos de la lista, que es finita en las filas de acceso. Denotemos por $D_i$ la fila inicial. Para mostrar que $D_i/R\to0$ en probabilidad vamos a usar el mismo procedimiento a través de $k$ losas con $k$ fijo arbitrario.

En un equilibrio ordinario fijamos el destino $k m$ en la última losa. Se busca el testigo hacia la celda de ese centro, se usa como nuevo centro su fila inicial en el corte anterior y así sucesivamente. Llamemos $x_l$ a esos centros en orden temporal, $x_k=km$. Por independencia de los relojes de cada losa respecto de los posteriores y traslación por enteros,
$$
              x_{l-1}=x_l-m+D_{i,l},\qquad
              x_0=\sum_{l=1}^k D_{i,l}
$$
con los $D_{i,l}$ independientes de ley $D_i$, independientes también del perfil a tiempo cero. Ponemos
$$
 \begin{aligned}
   X^{(k)}&=h_{km}(kT)-h_0(0)+rkm-jkT,\\
   S(x)&=h_x(0)-h_0(0)+rx .
 \end{aligned}
$$
La variable $X^{(k)}$ está centrada y tiene segunda norma $\le CB+C\sqrt{k}$ por (EscalaPropia) y (DifusivoLibre), ya que el error en la fila de llegada es a lo sumo $k$. La cota de límite superior para $\|X^{(k)}\|_2/B$ es independiente de $k$.

En el éxito de todas las búsquedas,
$$
                     X^{(k)}\ge S(x_0)-k\delta_i B-\sum_{l=1}^k O_l ,
$$
donde $O_l$ es la oscilación corregida por $r$ a tiempo $lT$ en radio $\delta_i R+1$ alrededor de $x_l$. El centro depende sólo de las losas posteriores, de modo que $\mathbb E O_l\le C(\sqrt{\delta_i} B+1)$. El fallo de alguna búsqueda tiene probabilidad $o(1)$ para cada $k$ fijo. En el fallo no se requiere ninguna norma sobre $S(x_0)$, pues el fallo y $x_0$ los determinan las losas y la entrada está centrada en todas las filas. Tomando partes positivas en el éxito y usando que la primera norma de cada $S(x)$ es al menos $d\sqrt{|x|}$ para $|x|$ suficientemente grande, obtenemos
$$
           \limsup_i\mathbb E\left[
                 \sqrt{|x_0|/R}\,\mathbf1_{\{\text{éxito de las }k\}}\right]
                                \le C
 \tag{SumaTraslaciones}
$$
con $C$ independiente de $k$. El piso de primera norma resulta de (PisoLibre) y la cuarta norma de (DifusivoLibre) por interpolación, y al centrar se divide por dos para la parte positiva.

En particular $D_i/R$ es ajustada al tomar $k=1$. Pasando a cualquier límite $D$ se obtiene de (SumaTraslaciones) por truncación y por la convergencia de leyes producto
$$
                    \mathbb E\sqrt{|D_1+\cdots+D_k|}\le C
                 \qquad(k\ge1)
$$
para copias iid. Esto implica $D=0$ casi seguramente. En efecto las sumas son ajustadas, por lo que sus funciones características son equicontinuas en cero. Puesto que son $\phi_D(u)^k$, se tiene $|\phi_D|=1$ cerca de cero. La variable es constante y el ajuste fuerza la constante cero. Queda demostrado $D_i/R\to0$ en probabilidad.


## 4. Un límite cero para el tránsito y para los excesos

Para toda sucesión $|z-r|\le h/4$,
$$
                        \|X_z(T)\|_1=o(B).
 \tag{TransitoInmovil}
$$
En efecto en el testigo de §3 se tiene $\Delta i=cT+o_{\mathbb P}(R)$ y
$$
       Z_z= Z_r+(z-r)(\Delta i-cT)
              -T(v(z)-v(r)-(z-r)c)\ge-o_{\mathbb P}(B)
$$
con probabilidad tendiente a uno, pues $T h w_h=o(B)$. El testigo arranca a distancia $o_{\mathbb P}(R)$ del cero y termina a esa distancia de $\lfloor v'(z)T\rfloor$. Por (DifusivoLibre) a ambos extremos, primero a radio $\eta R+2$ fijo en unidades de $R$ y después $\eta\downarrow0$, los errores espaciales son $o_{\mathbb P}(B)$. Luego la parte negativa del tránsito es $o_{\mathbb P}(B)$ y por (EscalaPropia) es también $o(B)$ en media. Basta el centrado.

Para una celda inicial de radio $o(R)$ en torno a cero, todos los prefijos de cualquier duración en $[0,T]$ desde allí, **sin restricción espacial posterior**, tienen $Z_z\le o_{\mathbb P}(B)$ simultáneamente. Vale el mismo resultado para todos los sufijos con llegada en una celda de radio $o(R)$ en torno a $m$. Se permiten traslaciones por enteros y las dos caras de una marca. Para los sufijos se usa la lista de precios $zi$ en la celda final. La martingala $M_s$ de [franja §1](franja.md) satisface
$$
                  \mathbb E|M_T|\le\mathbb E|X_z(T)|+o(B)
$$
por la misma resta de dos máximos, ahora con oscilaciones espaciales $o(B)$ en las dos puntas. El valor inicial $V_z(A)$ es $o(B)$ por la oscilación espacial y el anclaje. Jensen y Doob dan la afirmación a todas las duraciones. Para los prefijos basta la inversión de las listas con un error de una fila y $|z|$ en el precio como en [oscilación §3](oscilacion.md).

Por lo tanto existe una sucesión determinista $\eta_i\downarrow0$, con $\eta_i R\ge2$, tal que con probabilidad tendiente a uno hay una trayectoria que cumple los tres requisitos
$$
 \begin{aligned}
        |i(u)-cu|&\le\eta_i R\qquad(0\le u\le T),\\
        |Z_r(\text{prefijo})|&\le B,\qquad
        |Z_r(\text{sufijo})|\le B
                       \qquad\text{en cada corte}.
 \end{aligned}
 \tag{Barrera}
$$
En efecto se usa el testigo de §3, con ambas puntas en celdas deterministas de radio $o(R)$ con probabilidad tendiente a uno. En la descomposición en prefijo y sufijo, los dos precios $Z_r$ son $\le o_{\mathbb P}(B)$ y la suma es $\ge -\delta_i B$, de modo que los dos son también $\ge-o_{\mathbb P}(B)$. Se aplica el mayorante a los prefijos a $z=r\pm h/4$ para obtener en todos ellos
$$
              (h/4)|\Delta i-cu|\le o_{\mathbb P}(B)+h T w_h .
$$
Aquí $\Delta i$ es el avance hasta el tiempo $u$. Esta estimación y el origen del testigo dan el primer requisito ampliando $\eta_i$ si hace falta. El suceso de existencia en (Barrera) es medible en los relojes de esa franja.

## 5. El costo de una conexión transversal

Con tiempo inicial cero y final $T$, consideremos dos celdas de radio $o(R)$ con centros $a,b$ tales que $|b-a-cT|/R\to d>0$ finito. Para cada $L>0$ fijo,
$$
     \mathbb P\{\exists\,\pi\text{ entre las celdas con }Z_r\ge-LB\}
                                  \longrightarrow0 .
 \tag{CruceCostoso}
$$
Por traslación y redondeo basta tomar $b=m$, $a/R\to d$ o $-d$ pasando a subsucesiones. En el suceso escrito, el tránsito $X_r(T)$ es al menos $S(\lfloor a\rfloor)-LB$ menos las oscilaciones en ambas puntas, que son $o_{\mathbb P}(B)$. Por [difusivo §3](difusivo.md), la probabilidad de $S(\lfloor a\rfloor)>(L+1)B$ tiene límite inferior positivo. En efecto en cada límite subsecuencial, tras extraer también la pendiente, la ley domina en orden convexo una normal no degenerada, de modo que tiene soporte superior no acotado. Se usa Portmanteau en el intervalo abierto. Este último suceso es independiente de la existencia de conexión. Una subsucesión con probabilidad de conexión separada de cero contradiría (TransitoInmovil).

