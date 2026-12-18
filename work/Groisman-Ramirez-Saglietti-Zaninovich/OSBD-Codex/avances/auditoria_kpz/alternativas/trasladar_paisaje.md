# Traslación vertical del paisaje dirigido en ventanas de tiempo

## 1. Afirmaciones y alcance

Escribimos $R=\mathcal L$ para el paisaje dirigido estándar y $\mathcal K$ para un compacto no vacío de consultas $q=(x,s;y,t)$ con $s<t$. Se usa la variación total con valores entre cero y uno. Una **losa común** es una elección fija de tiempos $u<v$ con $s<u<v<t$ en todo $\mathcal K$. Por compacidad hay margen positivo.

**Teorema de la losa común.** Si existe esa elección, para cada constante real $\delta$ se cumple
$$
  d_{\rm TV}\left(\operatorname{Ley}(R|_{\mathcal K}+\delta),
                   \operatorname{Ley}(R|_{\mathcal K})\right)
                 \le C_{\mathcal K}|\delta|.
  \tag{TV del paisaje}
$$
Es la ley en $C(\mathcal K)$. Incluso cabe observar conjuntamente los dos trozos exteriores enteros, que quedan intactos. Se incluyen aquí las consultas con tiempos en $(-\infty,u]$ y las de tiempos en $[v,\infty)$, cada una de duración positiva. La constante es para la ley conjunta. No se impone una cota determinista uniforme en la realización de los exteriores.

**Consecuencia sin losa común.** Para cualquier familia determinista de consultas $q_i\in\mathcal K$, signos $\epsilon_i\in\{-1,1\}$ y niveles reales $a_i$,
$$
  \mathbb P\left\{b<\sup_i\big(\epsilon_i R(q_i)-a_i\big)
                              \le b+\eta\right\}\le C_{\mathcal K}\eta
               \qquad(b\in\mathbb R,\ \eta>0).
  \tag{Barreras mixtas}
$$
Se admite tamaño arbitrario, incluso infinito, sin separación entre las consultas. En §6 se da la consecuencia para OSBD bajo la ley ordinaria. La prueba de las dos afirmaciones para el paisaje es independiente de OSBD.


Partimos de la representación finita de [N361 §§2–5](trasladar_hoja.md). Reemplazamos el uso de la proposición 6.1 de [Dauvergne, Ortmann y Virág v7, DOV](https://arxiv.org/pdf/1812.00309v7) por el lema 6.2 y un argumento cuantitativo. El costo de la traslación sirve también sobre sucesos raros que la transformación conserva. Se sumarán tales costos al retirar recortes de una composición.

## 2. Paso en las primeras $k$ líneas compensadas

Sea $\mathcal A$ el ensamble **parabólico** de Airy de [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15), y $B_i(z)=\mathcal A_i(z)+z^2$. Es estacionario en $z$ tras esa compensación. Para cualquier combinación lineal $V$ de incrementos en tiempos deterministas, de un número finito de líneas de $B$, vale
$$
       \mathbb E V=0,\qquad
       \mathbb E e^{\lambda V}\le e^{s^2\lambda^2/2}
                       \qquad(\lambda\in\mathbb R),
   \tag{Incrementos libres}
$$
con $s^2$ la varianza de la misma combinación en movimientos brownianos independientes de varianza dos por unidad.

En efecto, en las curvas $A_i^n(z)+z^2$ de N361 se tiene la cota para las combinaciones centradas por (Lineal). Todos los tiempos físicos están en un intervalo positivo para $n$ grande. El centrado de cada combinación es acotado en $n$ por la tensión de la variable sin centrar que da DOV y la cota subgaussiana de la centrada. De ahí la integrabilidad uniforme que permite pasar las esperanzas. El límite está centrado por estacionariedad, con integrabilidad de cada altura, que también se sigue del lema 5.1(i) de la referencia de §3, por estacionariedad y por el orden entre las líneas para los índices iniciales. Finalmente se pasa la cota de Laplace mediante truncación.


Para $l>0$ denotamos por $M_k(z,l)$ el supremo de las sumas de incrementos de $B$ a lo largo de caminos de $(z,k)$ a $(z+l,1)$. Entonces, con constantes absolutas,
$$
     \mathbb P\{M_k(z,l)\ge C\sqrt{w l}\}\le C e^{-cw}
                               \qquad(w\ge k\ge1).
     \tag{Paso}
$$
Para probarlo, se parametriza el camino por $k-1$ tiempos no decrecientes en $[z,z+l]$, permitiendo empates. Denotemos su suma por $U(t)$ para el vector $t$ de saltos. Es continua en ese simplex. En (Incrementos libres) $U(t)$ tiene parámetro de varianza $2l$, y $U(t)-U(t')$ tiene parámetro a lo sumo $4\sum_i|t_i-t'_i|$. En efecto, en el cálculo libre ambos integrandos coinciden fuera de la unión de los intervalos entre tiempos correspondientes. En el interior, si difieren, las dos contribuciones son sobre líneas distintas.

En nivel $j\ge0$ redondeamos hacia abajo en $k2^j$ intervalos iguales, conservando el extremo derecho. Hay a lo sumo
$$
             {k2^j+k-1\choose k-1}\le (C_0 2^j)^k
$$
vectores posibles, y cada uno determina su predecesor en nivel $j-1$ cuando $j\ge1$. El parámetro para la diferencia con el predecesor es a lo sumo $8l2^{-j}$. En el nivel inicial se compara con cero. Para $A$ absoluto suficientemente grande, la probabilidad de que alguna diferencia supere $A\sqrt{w l(j+1)}\,2^{-j/2}$ en algún nivel es por tanto a lo sumo
$$
          \sum_{j\ge0}(C_0 2^j)^k e^{-A^2 w(j+1)/16}
                          \le C e^{-cw}.
$$
Fuera de ese suceso se suman los umbrales y se pasa al límite por continuidad. Aumentar la constante da (Paso) con desigualdad débil.


## 3. Profundidad con control del ancho

En la representación de N361 para el cuadrado $[-D,D]^2$, $D\ge1$, trasladamos ambas coordenadas en $D+1$ antes de pasar a $S_n$. Así $X=Y=2D+1$, $Y_0=1$, $a=0$, $b=Y+1$. La ley límite se conserva al deshacer la traslación. Recordemos que $K_n$ es el índice en $\hat a$ del óptimo más a la derecha de la pareja extrema $(X,Y)$, después de los saltos en ese instante. Tenemos, con constantes absolutas,
$$
       \limsup_{n\to\infty}\mathbb P(K_n>k)\le C e^{-ck}
                                   \qquad(k\ge C D^3).
       \tag{Profundidad exponencial}
$$
El límite superior se toma a $D,k$ fijos. En particular para $p\ge1$,
$$
       \sup_{m\ge1}\limsup_{n\to\infty}\mathbb E(K_n\wedge m)^p
                                  \le C_p D^{3p}
       \tag{Truncación}
$$
por sumación de las colas hasta cada $m$ fijo.

En efecto, de N361 §3 tomamos la implicación
$$
   K_n>k \quad\Longrightarrow\quad
   S_n(X,Y)\le F_k^n(X,Y)+G_k^n(a,Y).
$$
Para $k$ fijo tenemos las convergencias marginales
$$
 \begin{aligned}
 F_k^n(X,Y)&\Rightarrow 2XY-X^2+M_k(0,X),\\
 G_k^n(a,Y)&\Rightarrow B_k(a)-Y^2+M_k(a,Y-a),\\
 S_n(X,Y)&\Rightarrow -(X-Y)^2+\xi ,
 \end{aligned}
$$
donde $\xi$ tiene ley Tracy–Widom GUE. En cada línea se entiende una representación de la respectiva ley, sin hipótesis de independencia ni de acoplamiento entre renglones.


El primer límite es [DOV, lema 6.2, (33)](https://arxiv.org/pdf/1812.00309v7#page=30). El paso allí es en $\mathcal A$, de modo que los incrementos de la parábola dan $-X^2$. Para el segundo se escribe exactamente
$$
  G_k^n(a,Y)=A_k^n(a)+A^n[(a,k)\to(Y,1)].
$$
Sirven el teorema 2.1 y la continuidad del máximo sobre el simplex fijo. Los dos términos de parábola suman $-a^2-(Y^2-a^2)$. El último límite se sigue del teorema 1.3 y las simetrías de la hoja.

Por [Dauvergne y Virág, *Bulk properties of the Airy line ensemble*, v4, lema 5.2](https://arxiv.org/pdf/1812.00311v4#page=23), para la constante positiva $\kappa$ de esa referencia,
$$
        \mathbb P\{B_k(a)\ge -\kappa k^{2/3}/2\}\le C e^{-ck}.
$$
En efecto, $\kappa=(3\pi/2)^{2/3}$. Para $y=\kappa k^{2/3}/2$ el suceso de la izquierda es que haya al menos $k$ puntos en $[-y,\infty)$ en la sección a tiempo fijo. La desviación respecto de $(y/\kappa)^{3/2}$ es por lo menos $(1-2^{-3/2})k$, mayor que el múltiplo requerido de $\log(y\vee 2)$ para $k$ grande. Aplicamos directamente el lema para evitar un desfase en (43) de esa fuente, donde se imprime más de $k$ en vez de al menos $k$. La cota de cola inferior de $\xi$ en [DOV, teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) da la misma estimación para $\xi\le -\kappa k^{2/3}/8$. Para $k\ge C_1 D^3$ con $C_1$ grande, (Paso) con $w=k$ da asimismo esa cota para cada uno de los dos pasos al menos $\kappa k^{2/3}/8$, pues $X,Y-a\le3D$.


Por Portmanteau en semirrectas cerradas, poniendo $h=\kappa k^{2/3}/8$, salvo probabilidad de límite superior a lo sumo $C e^{-ck}$ se tienen simultáneamente
$$
      F_k^n(X,Y)<2XY-X^2+h,\qquad
      G_k^n(a,Y)<-Y^2-3h,\qquad
      S_n(X,Y)>-(X-Y)^2-h .
$$
Esto excluye $K_n>k$ y prueba (Profundidad exponencial).

## 4. Costo restringido a un suceso

Denotemos por $S^D_n$ la versión de $S_n$ en el cuadrado original, con la traslación de argumentos de §3. Se puede añadir cualquier variable exterior $O$ independiente de las líneas. Sea $Z_n$ una función medible de éstas y de $O$ con valores en un espacio $C(\mathcal K)$. Para $0<\delta\le1$ usemos la transformación $\Theta_k$ de N361 §4 con la función $\psi$ que sube linealmente de cero a $\delta$ en $[0,1]$, se mantiene en $\delta$ hasta $Y$ y baja linealmente a cero en $[Y,Y+1]$. Mantiene $O$ intacta. En $\{K_n=k\}$ queda $K_n=k$ y $S^D_n$ aumenta exactamente en $\delta$ en todo el cuadrado.

Supongamos que en el suceso $E_n\cap\{K_n=k\}$ la transformación lleva a $E_n$ y aumenta $Z_n$ en una constante $d_\delta$ para cada $k$. Tanto el suceso como la observación pueden depender de $O$. Entonces para todo test medible $0\le g\le1$ y $n>m$ suficientemente grande para el cuadrado se tiene

$$
 \begin{aligned}
 &\left|\mathbb E\left[\mathbf1_{E_n}
               \big(g(Z_n+d_\delta,O)-g(Z_n,O)\big)\right]\right|\\
 &\qquad\le \mathbb P(K_n>m)+
       C\delta\, \mathbb P(E_n)^{1/2}
                    (1+D\|K_n\wedge m\|_2).
 \end{aligned}
 \tag{Costo restringido}
$$

En efecto, en (Densidad) de N361 $\eta=\sqrt2\delta$. Para la media de $V_k$ se mantiene la cota absoluta de la segunda derivada para $z\ge0$. Se resta el valor de la primera derivada en cero y se usa $\int|\psi'|=2\delta$, por lo cual $|\mathbb E V_k|\le C D k\delta$. La estimación simultánea de N361 §5 da
$$
             V_k+k\eta^2/4\le C\delta(D k + U_n),
                    \qquad \sup_n\mathbb E U_n^2\le C
$$
con $U_n$ no negativo, por la cola exponencial de esa sección. Integrando sobre las imágenes disjuntas de $E_n\cap\{K_n=k\}$, $k\le m$, se obtiene
$$
  \mathbb E[\mathbf1_{E_n} g(Z_n,O)]
   \ \ge\
  \mathbb E[\mathbf1_{E_n\cap\{K_n\le m\}}
                  g(Z_n+d_\delta,O)\,e^{-V_{K_n}-K_n\eta^2/4}].
$$
La ley de partida es la original. Restar, usar $(1-e^{-x})_+\le x_+$ y aplicar Cauchy–Schwarz prueba una dirección. Usar $1-g$ da la otra. Es suficiente la inclusión de imágenes en $E_n$. Si $E_n$ es seguro, $Z_n=S^D_n$ y $d_\delta=\delta$, (Truncación) deja un costo a lo sumo $CD^4\delta$ en la ley límite.


## 5. Quitar los recortes sin pérdida de exponente

Fijamos la losa común, $d=v-u>0$. Sean $O$ los dos trozos exteriores descritos en §1, vistos como elementos de espacios de funciones continuas con convergencia uniforme en compactos. La independencia de incrementos en intervalos temporales disjuntos del paisaje permite fijarlos manteniendo la ley de la hoja central. Para la afirmación sobre los trozos enteros basta considerar primero fronteras de una partición finita, usar composición en cada lado y extender por continuidad desde un conjunto numerable.

Pongamos, para $q\in\mathcal K$ y $D\ge1$,
$$
 \begin{aligned}
 H(q,p,r)&=R(x,s;p,u)+R(p,u;r,v)+R(r,v;y,t),\\
 Z_D(q)&=\max_{|p|,|r|\le D} H(q,p,r).
 \end{aligned}
$$
El campo $Z_D$ es continuo. Por composición simultánea el supremo sin recorte es $R(q)$. De [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58), como se detalla en N361 §7, hay $U\ge1$ con momentos de todos los órdenes y constantes deterministas tales que simultáneamente
$$
 \begin{aligned}
     H(q,0,0)&\ge-CU,\\
     H(q,p,r)&\le C U (1+|p|+|r|)^{1/4}-c(p^2+r^2).
 \end{aligned}
$$
En particular, para cada $M>0$,
$$
 \mathbb P\left\{\exists q\in\mathcal K,\ p,r\in\mathbb R,\
  \max(|p|,|r|)\ge D,\ H(q,p,r)\ge H(q,0,0)\right\}
              \le C_M D^{-M}.
 \tag{Recorte simultáneo}
$$
Esto vale antes de fijar $O$. Además $Z_D=R|_{\mathcal K}$ para todo $D$ suficientemente grande en casi toda realización.


Para un test continuo $0\le g\le1$ pongamos
$$
          I_D=\mathbb E[g(Z_D+\delta,O)-g(Z_D,O)].
$$
Basta tratar $0<\delta\le d^{1/3}$. En la diferencia $I_{2D}-I_D$ aproximamos **conjuntamente** el término central en ambas cajas mediante
$$
             d^{1/3} S_n^{D_*}(p d^{-2/3},r d^{-2/3}),
             \qquad D_*=\max(2D d^{-2/3},1),
$$
independiente de $O$. Usamos superíndice $n$ para los correspondientes $H^n$ y $Z_D^n,Z_{2D}^n$. En virtud de la ley de escala de la hoja central, la convergencia uniforme en ley de la hoja en el cuadrado y la continuidad de la maximización sobre compactos,
$$
        (Z_D^n,Z_{2D}^n,O)\ \Rightarrow\ (Z_D,Z_{2D},O).
$$
El suceso a emplear es
$$
  E_n=\left\{\max_{\substack{q\in\mathcal K\\
                      D\le\max(|p|,|r|)\le2D}}
              [H^n(q,p,r)-H^n(q,0,0)]\ge0\right\}.
$$
Está definido por una condición cerrada sobre los datos continuos que convergen. Por Portmanteau y (Recorte simultáneo),
$\limsup_n\mathbb P(E_n)\le C_M D^{-M}$.


Fuera de $E_n$, $Z_D^n=Z_{2D}^n$. Por tanto la resta de los incrementos de $g$ se anula allí. En cada nivel $K_n=k$ la transformación de §4 con desplazamiento normalizado $\delta d^{-1/3}$ aumenta ambas observaciones en $\delta$ y mantiene $E_n$, pues deja inalteradas todas las diferencias de su definición. Aplicamos dos veces (Costo restringido) con esa misma caja $D_*$ y el mismo $E_n$. Pasamos primero a límite superior en $n$ y después llevamos $m$ a infinito usando (Profundidad exponencial) y (Truncación). Resulta
$$
              |I_{2D}-I_D|
                    \le C_{\mathcal K,M}\delta D^{4-M/2}.
$$
En el miembro izquierdo se pasa al límite la diferencia de las cuatro esperanzas **sin indicadores**. No se requirió continuidad de una elección de óptimos ni excluir empates en el límite.

Para $I_1$ basta la versión con suceso seguro en una caja fija. Sumando las diferencias para $D=2^j$, $j\ge0$, con $M=12$, y pasando a $R|_{\mathcal K}$ por (Recorte simultáneo), se obtiene la cota $C_{\mathcal K}\delta$ en tests continuos. Las leyes conjuntas son probabilidades en espacios polacos, luego la misma cota vale en variación total. Para el signo opuesto se traslada el test. Para desplazamientos mayores se aumenta la constante. Esto prueba (TV del paisaje).


## 6. Barreras y premios de OSBD

Si $q_0\in\mathcal K$ es fijo y hay losa común, pongamos $X=R(q_0)$ y $Y=(R|_{\mathcal K}-X,O)$. Condicionalmente a $Y$ escribamos $\mu_Y$ para la ley de $X$. Se obtiene incluso
$$
 \mu_Y(dx)=f_Y(x)\,dx\ \text{c.s.},\qquad
             \mathbb E\,\operatorname{VarTot}(f_Y)\le 2C_{\mathcal K},
                 \qquad \mathbb E\,\|f_Y\|_\infty\le C_{\mathcal K}.
      \tag{Altura condicional}
$$
Aquí $\operatorname{VarTot}$ es la variación de la función en sentido distribucional y la norma es esencial. Para justificarlo, para una medida de probabilidad $\mu$ en la recta consideremos
$$
       D(\mu)=\sup_{\phi\in C_c^1,\ |\phi|\le1}\int\phi'\,d\mu .
$$
Basta una familia numerable por aproximación simultánea de funciones y derivadas en compactos de soporte creciente. Para toda selección medible según $Y$ entre un número finito de esos tests, (TV del paisaje) aplicada a $(X,Y)$ y $(X+\delta,Y)$ da
$$
       \mathbb E[\phi_Y(X+\delta)-\phi_Y(X)]\le 2 C_{\mathcal K}\delta
                               \qquad(\delta>0).
$$
Dividiendo y pasando al límite, escogemos el test de mayor integral de la derivada en cada ley condicional. Incluimos el cero y aumentamos la lista. Así $\mathbb E D(\mu_Y)\le 2 C_{\mathcal K}$.


Cuando $D(\mu)$ es finito, toda convolución de $\mu$ con un mollificador positivo liso de soporte compacto e integral uno tiene derivada de norma $L^1$ a lo sumo $D(\mu)$ por dualidad, ya que la convolución adjunta conserva la cota uno. La densidad regularizada tiende a cero en ambos infinitos, así que su altura es a lo sumo $D(\mu)/2$. Por aproximación de la identidad y prueba contra funciones continuas positivas de soporte compacto, $\mu\le (D(\mu)/2)\,dx$. Su densidad tiene variación $D(\mu)$ por definición, y se puede tomar conjuntamente medible por diferenciación sobre intervalos diádicos. Esto prueba (Altura condicional).

Para (Barreras mixtas) cubrimos $\mathcal K$ por un número finito de compactos con sendas losas comunes, tomando cajas pequeñas alrededor de cada punto. Agrupamos las consultas por caja y por signo. En cada grupo no vacío con niveles acotados inferiormente, el supremo es $\pm X$ más una función medible de $Y$ para esa caja. Basta (Altura condicional), o comparar la probabilidad de una semirrecta antes y después de trasladar el campo en $\pm\eta$ por (TV del paisaje). Si los niveles no tienen cota inferior, el supremo es infinito. La función supremo se puede evaluar en un subconjunto numerable denso del gráfico de consultas, signos y niveles. Para el supremo global se suman los costos de franja de los grupos finitos en número.

La cota incluye restricciones estrictas y no estrictas. En efecto, el caso en el que las restricciones difieren por un empate en su umbral tiene probabilidad cero para el paisaje. Para la comparación con un campo discreto se reserva un margen estricto en la franja.


**OSBD a densidad fija.** Sea $P_T$ cualquiera de las lecturas (cruda, con piso $H^+$ o interpolada) de [N348 §1](potencia_campo.md) en su escala y centrado. Sean $1\le p<\infty$ y $\rho_p>0$ la potencia de la norma $p$ de esa prueba. Para la misma familia y cualesquiera signos de comparación $\triangleleft_i\in\{<,\le\}$, se obtiene
$$
 \begin{aligned}
 \big|&\mathbb P\{\epsilon_i P_T(q_i)\triangleleft_i a_i\ \forall i\}\\
     &-\mathbb P\{\epsilon_i R(q_i)\triangleleft_i a_i\ \forall i\}\big|
            \le C_{\mathcal K,p}T^{-p\rho_p/(p+1)} .
 \end{aligned}
 \tag{Rectángulos mixtos}
$$
El precio y la fase son deterministas, con uniformidad exterior sobre cada compacto interior de precios y todas las fases. Los relojes son ordinarios. Se admiten conjuntos finitos de tamaño sin restricción y familias deterministas infinitas con eventos medibles en las respectivas leyes completadas. Si las consultas y sus restricciones se eligen con datos independientes, la afirmación vale tras fijar esos datos bajo la misma condición de medibilidad.

En efecto, en el acoplamiento de N348 §9, excepto un suceso de probabilidad a lo sumo $CT^{-p\rho_p}\eta^{-p}+Ce^{-cT}$, todas las diferencias son de módulo a lo sumo $\eta$ y hay acceso en todo el compacto. Fuera de ese suceso, si las decisiones difieren, el supremo de referencia está en $[-\eta,\eta]$. Aplicamos (Barreras mixtas) y escogemos $\eta=T^{-p\rho_p/(p+1)}$. También se puede condicionar la probabilidad de OSBD al acceso simultáneo en la lista, con un cambio exponencialmente pequeño.

La referencia es continua, pero los valores de OSBD conservan al tiempo finito sus posibles átomos. (Rectángulos mixtos) no afirma convergencia en variación total de estas leyes a la del paisaje.

