# Curvas disjuntas casi óptimas en dos ventanas

**13 de diciembre de 2026.** Derivamos una cota para un número fijo de curvas disjuntas de déficit pequeño entre dos intervalos cortos del paisaje. Usamos la recuperación de [185] y dos bandas adicionales en el modelo de Poisson. Los tiempos de entrada y salida de las cadenas en la banda central se seleccionan utilizando únicamente sus propios relojes.

Como antecedente, [Bates, Ganguly y Hammond, teorema 1.16](https://arxiv.org/pdf/1912.04164#page=16) obtienen una cota de exponente principal $(k^2-1)/2$ para geodésicas con posiciones extremas en un conjunto numerable prefijado. Aquí admitimos curvas de déficit positivo y puntas arbitrarias en los intervalos. La pérdida sobre la potencia en el radio es logarítmica. El resultado citado no se usa para la demostración.

## 1. Cota en el paisaje

Fijemos $k\ge2$, tiempos $s<t$, $H=t-s$, centros $x,y\in\mathbb R$ y $0<e\le1$, $a\ge0$. Sean los dos intervalos de radio $e H^{2/3}$ centrados respectivamente en $x,y$ a esos tiempos. Consideramos la existencia de $k$ curvas continuas entre los intervalos, dos a dos disjuntas y de déficit total a lo sumo $a H^{1/3}$. El déficit de una curva se calcula respecto del valor del paisaje para **sus propias puntas** como en [183, §1]. Exigimos que las posiciones de cualesquiera dos curvas sean distintas en todos los tiempos, incluidas las puntas. Sea $\mathcal E$ ese evento. Entonces
$$
       \Pr(\mathcal E)\le C_k\min\left\{1,
              \left(a+\sqrt{e\log(2/e)}\right)^{k^2-1}\right\}.    \tag{1}
$$
No se presupone que las puntas tengan geodésicas únicas ni que se determinen antes que el paisaje.

El evento es medible en la completación por proyección como en [183, §3]. Puede usarse unión sobre separaciones mínimas $\ge1/m$ y sobre cotas enteras para la variable de [183, (2)]. Para la separación se utiliza la continuidad de las curvas en un intervalo compacto.

Por [166, (1) y §4] tomamos $s=x=y=0$, $t=1$, aplicando el cambio temporal y el desplazamiento afín que lleva los centros a cero en las nuevas coordenadas, como en [191, §1]. Basta considerar $e$ pequeño según $k$ y $a\le1$. Escribimos
$$
            L=\log(2/e),\qquad \rho=\sqrt{e L},\qquad
            h=e^{3/2} L^{-1/2}.
$$

## 2. Una banda central y dos ampliaciones

Usamos $n\to\infty$ entero a $e,a$ fijos. Elegimos $K=n$, $\ell=n^{80}$, $S=\sqrt\ell n^{1/3}$, $w=2\ell n^{2/3}$, $A=\ell+2\sqrt\ell$ y $\beta=1+\ell^{-1/2}$. La banda central tiene filas $1,\ldots,n$. Añadimos $b=\lfloor nh\rfloor$ filas antes y otras tantas después. Sean $L_0,L_+$ los máximos libres en las filas y tiempos siguientes,
$$
 \begin{array}{c|c|c}
      &\text{filas}&\text{tiempos}\\ \hline
     L_0&(0,n]&[0,n\ell]\\
     L_+&(-b,n+b]&[-b\ell,(n+b)\ell].
 \end{array}
$$
Aquí libre significa sin visitas obligatorias, sobre la palabra de las marcas.

Usamos [87, (1)] y [185] para las visitas completas, con un mismo paisaje a lo largo de $n$. Los máximos de visitas en la banda central entre tiempos $w x'$ y $n\ell+w y'$, $|x'|,|y'|\le1$, al centrar por $n A+\beta w(y'-x')$ y dividir por $S$, se comparan con $\mathcal L(x',0;y',1)$ con error uniforme $o_{\mathbb P}(1)$. En la caja ampliada el centro correspondiente es $(n+2b)A$ y las puntas del paisaje $(0,-b/n;0,1+b/n)$.

En efecto ambas alturas de caja $d=n,n+2b$ son menores que $m_0=\lceil\ell^{1/50}\rceil$ para $n$ grande. Por [57, (1)] y los centros de base de [55, §1], $d|g(\ell)-A|/S+w|b_\ell-\beta|/S=o(1)$, puesto que $d\asymp n$.

Para $L_0,L_+$ podemos sustituir visitas por libre con costo $o_{\mathbb P}(S)$. Lo verificamos. En la ventana de esas filas y tiempos, con probabilidad tendiente a uno todo intervalo de longitud $c\log n$ de cada fila contiene una marca y todo intervalo de longitud $\le C n\log n$ contiene $O_C(n\log n)$ marcas, para $c$ suficientemente grande. Se usan intervalos interiores o exteriores con extremos enteros, colas de Poisson y unión polinómica. Dados cortes de una cadena libre en $d$ filas, se hace una combinación convexa con los de partición en $d$ tiempos iguales de longitud $\ell$, con peso $2c\log n/\ell$ en la partición igual. Cada nuevo tramo contiene una marca en su interior y los cortes se desplazan a lo sumo $2cd\log n$. Se toman las marcas interiores de todos los tramos, perdiendo a lo sumo $O(n^2\log n)=o(S)$ en los bordes de los tramos. Cualquier cadena libre admite cortes antes del cambio, incluso con filas vacías, por el orden de las marcas.

Por continuidad de $\mathcal L$ y las comparaciones anteriores, en el acoplamiento
$$
 \begin{split}
      (L_0-nA)/S &= \mathcal L(0,0;0,1)+o_{\mathbb P}(1),\\
      (L_+-(n+2b)A)/S &=\mathcal L(0,-h;0,1+h)+o_{\mathbb P}(1).
 \end{split}                                                      \tag{2}
$$

## 3. Eventos de la banda central

Fijamos $P>k^2$. Para un $C_P$ suficientemente grande,
$$
 \begin{split}
 \Pr\left\{\sup_{|x'|,|y'|\le e}
     |\mathcal L(x',0;y',1)-\mathcal L(0,0;0,1)|> C_P\rho\right\}
      &\le C_P e^P,\\
 \Pr\{\mathcal L(0,-h;0,1+h)-\mathcal L(0,0;0,1)> C_P\rho\}
      &\le C_P e^P .
 \end{split}                                                      \tag{3}
$$
Para la primera desigualdad se usa la cola gaussiana a escala de raíz de distancia de los incrementos espaciales de $J$ a tiempos fijos de [87, §6]. En el cuadrado se consideran las mallas diádicas con pasos $e2^{-j}$, $j\ge0$. A lo sumo $C4^j$ aristas por nivel requieren control con umbral $C'_P\sqrt{e 2^{-j}(L+j)}$ cada una. Los fallos suman $O_{P}(e^P)$ y por aproximación sucesiva y continuidad los errores suman $O_{P}(\rho)$, donde las constantes dependen de $P$. Para la parábola se paga a lo sumo $4e^2$. La segunda desigualdad sigue de [87, (12)] sobre la recta de posición cero y $h^{1/3} L^{2/3}=\rho$. Se puede tomar el límite desde tiempos diádicos por continuidad.

En los relojes de la **banda central** se define ahora $\mathcal B_n$, la existencia de $k$ cadenas libres disjuntas en marcas en sus respectivos intervalos $[u_i,n\ell+v_i]$, $1\le i\le k$, con $u_i,v_i$ enteros de módulo $\le ew+1$, tales que
$$
          \sum_i \#\gamma_i
            \ge k L_0+\beta\sum_i(v_i-u_i)
                                      -(a+C_{P,k}\rho)S .          \tag{4}
$$
Con la constante suficientemente grande,
$$
               \Pr(\mathcal E)\le\liminf_n\Pr(\mathcal B_n)
                                                    +C_P e^P.     \tag{5}
$$

Para probar (5) extraemos de una subsucesión para el límite inferior otra con convergencias casi seguras en §2 y acierto eventual de [185] para $D=1$ y $B=2$. Es posible por (2) y las probabilidades de los controles uniformes. Si ocurre $\mathcal E$ elegimos entonces las $k$ curvas. Por [185, (2)] y la comparación de sus máximos de visitas con el paisaje, se pueden tomar cadenas de visitas que convergen uniformemente en la representación de [185] a esas curvas, con peso total al menos
$$
      k n A+\beta w\sum_i(y_i'-x_i')
                          + S\left(\sum_i \mathcal L(x_i',0;y_i',1)-a-o(1)\right),
$$
para los $x_i',y_i'$ de las curvas. Estas cadenas están en las mismas filas y tienen las mismas abscisas de interpolación $r/n$ en los cortes. Por [184, §4] cada marca seleccionada se sitúa en posición reescalada a distancia $o(1)$ de la de su corte final de fila. Como las curvas tienen separación mínima estrictamente positiva, las cadenas son disjuntas en marcas para $n$ suficientemente grande.

En el acierto de la primera línea de (3) se obtiene (4) por (2), tomando $u_i=\lfloor w x_i'\rfloor$, $v_i=\lceil w y_i'\rceil$. El cambio de centro es a lo sumo $2k\beta=o(S)$. Las desigualdades estrictas necesarias para absorber los $o(1)$ se garantizan aumentando $C_{P,k}$, pues $e$ se fijó antes de pasar al límite. El evento de la izquierda de (5) salvo el fallo de (3) implica así $\mathcal B_n$ eventualmente a lo largo de la extracción. Esto da (5). No necesitamos seleccionar las curvas mediblemente en esta implicación.

## 4. Ampliaciones independientes y repulsión

En $\mathcal B_n$ elegimos un testigo de (4) usando sólo los relojes de las filas $1,\ldots,n$, por ejemplo el primero en un orden sobre las listas de enteros e índices de marcas de la ventana finita. En particular, no se usa para la selección el paisaje del acoplamiento. Condicionalmente a todos los relojes de la banda central las dos bandas adicionales conservan su ley producto.

En la banda anterior requerimos duraciones $b\ell+u_i$ desde $-b\ell$ y en la posterior $b\ell-v_i$ hasta $(n+b)\ell$. Prolongamos como en [193, (2) y §3]. En cada banda se usan $k$ longitudes RSK de prefijos o sufijos fijados por la central, con duraciones en $[b\ell/2,2b\ell]$ para $n$ grande. Con probabilidad condicional al menos $1/2$ se consigue en las dos bandas juntas el peso total
$$
                \ge 2kb A+\beta\sum_i(u_i-v_i)-C_k\rho S .         \tag{6}
$$
En detalle, en [113, (1)] se toma un parámetro de cola suficientemente grande según $k$ y se hace unión sobre esas $2k$ consultas. Las cotas en torno a la tangente de [193, §3] se aplican con el tamaño de banda actual. Sus dos errores son
$$
        C_k \sqrt\ell\, b^{1/3}\le C_k h^{1/3} S,\qquad
        C_k\frac{(ew+1)^2}{b\ell^{3/2}}
                         \le C'_k \frac{e^2}{h} S.
$$
Ambos son $O_k(\rho S)$, puesto que $b\ge nh/2$ y $e^2/h=\rho$. No se usa una constante uniforme de [193, (3)] para razones de tamaños que varían con $e$. Se usan sus cotas anteriores a la comparación de escalas.

Las cadenas se emparejan por las etiquetas de sus respectivos tiempos en cada ampliación, ordenando esas etiquetas por separado a cada lado. Por la disjunción de las filas basta la admisibilidad temporal al concatenar. No hay coincidencias entre marcas de filas distintas, y no se exigen visitas a todas las filas. La suma de (4) y (6) da, por Greene para la caja ampliada, con sus longitudes $\lambda_i^+$,
$$
       \sum_{i=1}^k\lambda_i^+
            \ge kL_0+2kb A-(a+C'_{P,k}\rho)S.                     \tag{7}
$$
En particular la probabilidad de (7) es $\ge\Pr(\mathcal B_n)/2$.

Por (2) y (3), $\lambda_1^+=L_+\le L_0+2b A+C_P'\rho S$ salvo fallo $O_P(e^P)+o(1)$ en probabilidad, a $e$ fijo. Es una cota incondicional. Se paga su fallo por separado, sin exigirla condicionalmente a (4). En el resto, (7) implica
$$
            \lambda_1^+-\lambda_k^+
              \le \sum_{i=1}^k(\lambda_1^+-\lambda_i^+)
                                         \le (a+C''_{P,k}\rho)S .
$$
Aplicamos [192, (1)] en la caja ampliada de puntas deterministas. Su escala es $\sqrt\ell(n+2b)^{1/3}\asymp S$ con constantes absolutas. Por tanto
$$
     \tfrac12\Pr(\mathcal B_n)
         \le C_{P,k}(a+\rho+k/S)^{k^2-1}+C_P e^P+o(1).
$$
Pasando al límite en (5) y absorbiendo $e^P$ en $\rho^{k^2-1}$ se obtiene (1).

La comparación de posiciones de las marcas de §3 exige disjunción estricta en el intervalo cerrado. La extensión hacia bandas adicionales en §4 es una operación sobre cadenas de Poisson. No se ha supuesto una propiedad de extensión de geodésicas del paisaje a puntas prefijadas.
