# Segunda lectura de N321 · Potencia para la semilla de OSBD

15 de diciembre de 2026. Revisé [la candidata](mejora_semilla.md) completa, líneas 1–376, SHA-256 `6ae2dc10ccfe8cfbfe4b1d1f47ae978d0a31e129537aa3c977c3fa59de48f184`. Los números de línea cuentan los blancos desde uno.

**Dictamen favorable.** Obtengo (Semilla-potencia) para rectángulos inferiores de cualquier lista finita en una ventana fija de la salida de una semilla, con un exponente positivo uniforme en el cardinal, los niveles reales, la fase y el precio interior. En particular se obtiene la potencia para GUE con el centrado por la dirección efectiva. No encontré una obstrucción en (Futuro), en la representación de Gibbs, en las integraciones firmadas ni en el telescopio. Los puntos que requieren más cuidado son el signo del incremento en la reflexión, el uso de la escala corta en los gradientes de la losa larga, la normalización **antes** del corte de Airy y la retirada de los errores geométricos **antes** de pagar la variación total. Detallo cómo justifico cada uno.

La entrada cuantitativa sobre masas es el teorema (Masas) en N293.5–34, con las leyes de entrada y los niveles que allí se especifican. Tomo como resultados previos las estimaciones del núcleo auditado en 01, 24, 25, 27, 60 y 61, las unidades de 74 y, para el cambio de centro en una ventana, la tasa de regularidad de N245. Se verifican aquí el uso concreto de esas estimaciones, sus escalas, las identidades adicionales y las citas externas. No se rehace la demostración desde cero de cada una de estas entradas, en particular de (Masas) o de las cotas de equilibrio que la preceden. La prueba no necesita la tasa de semilla de N314, una convergencia cualitativa de OSBD al paisaje ni un acoplamiento cuantitativo de hojas.

## 1. Unidades y orden de los parámetros

En N321.7–37 se escribe $B_s=s^{1/3}, N_s=s^{2/3}$ para las potencias físicas. Denoto por $\mathsf B_s(z),\mathsf R_s(z)$ las unidades propias de 25–27. Por 61.5–11 a precio $z$ en un compacto interior ampliado, $\mathsf B_s(z)\asymp B_s,\ \mathsf R_s(z)\asymp N_s$ para $s\ge1$. Se puede ampliar el compacto en varias etapas. Por 74.5–10, $c=v'(r)\in(0,1)$, la curvatura tiene piso y techo positivos locales, $\sigma,\tau$ y sus inversas son acotadas y $\tau^2=2\sigma v''(r)$. Las cotas son uniformes en cada parámetro determinista, que puede depender de $T$. No se une un continuo de precios en los mismos relojes.

La evolución es la ordinaria de 01.5–22. En $H_{a,b}(i,j)$ se cuentan las marcas de $(a,b]$ y se conserva $-\infty$ sin acceso. Las sumas de puntuaciones centradas son exactas al concatenar por la misma fila. $H^+$ se usa en la conclusión real con piso, antes del centrado. Para la semilla $\lfloor\theta\rfloor=0$ con $0\le\theta<1$. En todas las reflexiones se trabaja a tiempos extremos deterministas, casi seguramente libres de marcas en todas las filas. En un corte temporal interior la marca, si la hay, pertenece al tramo anterior.

Llamo excepción a una probabilidad $\le C e^{-dD^3}$ para $D_0\le D\le(\log T)^{1/3}$ y tiempos físicos entre $\sqrt T$ y $T$. Los factores polinómicos en $D$ se absorben reduciendo $d>0$. No se absorbe de ese modo un factor polinómico en $T$. Las dos uniones grandes sobre filas en (Futuro) tendrán exponentes mucho mayores. Las constantes de geometría, de las ventanas, del costo de las pruebas firmadas y de los pisos se fijan antes de elegir $D^3=a\log T$.

## 2. Techo, máximo libre y comparación de equilibrios

### 2.1. Conversión de (Subdividir), N321.42–60 y 103–117

Con $\omega(\pi)$ la oscilación transversal física respecto de la velocidad $c_z$, incluyendo los lados de los saltos como en 24.3–19, la cota de 25.39–55 se aplica a caminos de duración $s=nt$ que tocan una celda de ancho $\mathsf R_s(z)$. En particular se puede imponer sólo que terminen en ella. Con costo $\le C e^{-d(n+u)}$ se obtiene simultáneamente
$$
 \frac{Z_z(\pi)}{B_s}
 \le \frac{\mathsf B_t(z)}{B_s}(C_0n+u)
    - k\frac{\mathsf B_t(z)}{B_s}
             \frac{\omega(\pi)}{\mathsf R_t(z)} .
$$
En efecto la oscilación de 25 es $\omega(\pi)/\mathsf R_s(z)$. En la prueba de 25 se multiplica a índices de celdas fijos por independencia de las sublosas, luego se suman dichos índices mediante la pérdida geométrica por cambio de celda. La celda de llegada no requiere fijar una fila. Esto es esencial para que no aparezca $N_s$ como factor de pérdida.

Tomando $n=\lceil(M'D)^3\rceil$, con $M'$ fijo, se tiene $t\ge1$ para $T$ grande, $\mathsf B_t/B_s\asymp n^{-1/3}$ y $\mathsf R_t\asymp N_s n^{-2/3}$. Como $\omega(\pi)\ge|j-i-c_zs|$ queda
$$
 \frac{Z_z(i,j)}{B_s}
 \le C n^{2/3}+C n^{-1/3}u
               -k' n^{1/3}|j-i-c_zs|/N_s .
$$
Con $M'=1,u=0$ y $O(1+D)$ celdas para la ventana terminal se sigue (Techo cúbico). Aumentar $M'$ aumenta el descuento lineal. Para (Global cúbico), a precio $r$ se usa $|j-i-cs|\ge \tau N_s|x-y|-2$, se divide por $\sigma$ y se elige $M'$ según el descuento $M$ pedido. Por cada intervalo $y\in[b,b+1]$ con $b$ entero bastan $O(1)$ celdas. Con $u=\eta D^2|b|$, $\eta>0$ fijo suficientemente pequeño después de $M'$, la contribución adicional es a lo sumo $D|y|+D$. El redondeo aporta $O_{M'}(D/N_s)$. La suma de las probabilidades está acotada por
$$
 C e^{-d(M'D)^3}\sum_{b\in\mathbb Z}e^{-d\eta D^2|b|}
          \le C'e^{-d'D^3}.
$$
Esto da el techo para todo $(x,y)$ con las celdas reales de N321.105–111, incluidas las parejas inaccesibles.

Para (Libre), fijado el destino $j$, se explora hacia atrás por $n=\lceil D^3\rceil$ losas, tomando un origen óptimo del máximo afín libre en cada una. Hay finitud por el cono. Se puede escoger el mínimo en un empate. El nuevo destino es medible en lo ya explorado. Condicionalmente en ello el próximo déficit positivo, dividido por $\mathsf B_t(z)$, tiene la misma ley con momento exponencial a parámetro $d_0$ acotado por dos por 27.15–22. Se usaron independencia temporal y traslación entera de filas. Iterar el cálculo condicional da
$$
 \mathbb P\{\text{suma de los déficits normalizados}> C n\}
       \le (2e^{-d_0 C})^n .
$$
La trayectoria concatenada alcanza, tras centrar, al menos la opuesta de la suma física de los déficits. Como $n\mathsf B_t=O(D^2 B_s)$, se tiene (Libre). Con el techo, cualquier óptimo está a distancia $\le C_4D N_s$ del punto $j-c_zs$. Esta cota para **todos** los óptimos del valor global se deduce de las dos cotas de valor, sin suponer que la trayectoria del algoritmo sea un óptimo global.

### 2.2. Cruce para una pareja fija, N321.64–78

Fijados $|j-i-cs|\le K_0N_s$ y $A$ suficientemente grande después de $C_4,K_0$, los precios $z_\pm=r\pm AD/B_s$ están en la ampliación. Los centros de origen para $j$ a $z_-$ y para $-i$ a $z_+$ reflejado quedan respectivamente a la derecha de $i$ y a la izquierda de $-j$, con márgenes mayores que $C_4 D N_s$ y varias filas. Esto sigue de $(c-c_{z_-})s,(c_{z_+}-c)s\ge c_0 A D N_s$ por (CU). Los límites superiores análogos mantienen ambos extremos en ventanas de radio $O(DN_s)$ alrededor de los prescritos. En cada orientación el camino con origen afín libre tiene valor a precio $r$ al menos $-CD^2 B_s$, porque
$$
 Z_r=Z_z-(z-r)(\Delta i-cs)
                   +s[v(z)-v(r)-(z-r)c]
$$
tiene resto no negativo y $|z-r||\Delta i-cs|\le C D^2 B_s$.

La trayectoria reflejada de $l$ a $-i$ tiene avance de orden $s$ y por tanto lista de cobros no vacía. La primera marca se cobra en $l$ o $l+1$ y la última en $-i$. Al invertir los cobros y negar filas, la lista empieza en $i$ y termina en $j'=-l$ o $-l-1$. Se completan permanencias y se pierde en el centrado a lo sumo $|r|$. Así $j'>j$ y el camino directo viene de $i'>i$. Por el cruce de 01.22 existen las dos conexiones intercambiadas, con suma de premios y centrados conservada. El techo simultáneo a precio $r$ en una ventana final determinista de radio $C D N_s$ incluye $j'$ y cubre todo $i'$. La desigualdad
$$
 Z_r(i,j)\ge -CD^2 B_s-Z_r(i',j')
$$
da acceso y (Puente cúbico). No se condiciona la ley del otro premio en que la pareja haya sido elegida. La prueba da control para la pareja fija, suficiente para las aplicaciones que siguen.

### 2.3. (Rectas) y (Semiejes), N321.82–99

En el equilibrio ordinario a precio $z$, $h_{j_0+p}-h_{j_0}+zp$ para $p\ge0$ es el opuesto del incremento centrado de la suma de gradientes. Para $p<0$ se lee un sufijo de la partición de la rama izquierda. 27.77–91 da para ambas ramas, por Markov con orden proporcional a $\min(x^2/n,x)$, cola $Ce^{-d\min(x^2/n,x)}$ para el máximo absoluto hasta radio $n$. Para $n=\lceil D N_s\rceil$ y $x=C D^2 B_s$ el mínimo es $\ge d'D^3$. En la corona de radios $2^bD N_s,2^{b+1}D N_s$ se pide hasta el radio superior redondeado el umbral $\eta 2^b D^2 B_s$, con mínimo $\ge c_\eta 2^bD^3$, pues $B_s\ge D$. Sumar da (Rectas), incluso con $\eta$ pequeño fijo. Se usa un corte determinista ordinario y un ancla determinista. La escala $s$ que figura en el umbral no impone una duración de evolución al equilibrio.

Para $j_0=j-\lfloor c_zs\rfloor$ el máximo que representa el tránsito de equilibrio, restando el valor de entrada corregido en $j_0$, es
$$
 \max_i\{h_i(0)-h_{j_0}(0)+z(i-j_0)+Z_z(i,j)\}.
$$
El competidor $j_0$ tiene piso por (Puente cúbico) a precio $z$. Por (Rectas) inicial y el techo, las opciones restantes valen a lo sumo
$$
 C D^2 B_s -(k_0-\eta)D |i-j_0|/B_s+O(D/B_s).
$$
Tomar $\eta<k_0/2$ deja todos los orígenes óptimos a distancia $\le C_6 D N_s$. Los comparadores de (Puente cúbico) para $z$ pueden usar una ampliación interior adicional, con $C_6$ fijo antes de escoger la separación final de precios.

Cuando el origen óptimo de equilibrio hacia $j$ queda a la derecha de $i$, para cada $k\ge j$ viable el óptimo de $i$ a $k$ cruza el de equilibrio hacia $j$. Intercambiar colas y aplicar la optimalidad de los dos nuevos valores da la cota superior por $h_k-h_j$. Se usa $z_-$ en este caso y $z_+$ para $k<j$ con origen a la izquierda. En un destino inviable la desigualdad es automática. Los orígenes mínimos son no decrecientes, pues una inversión permitiría por el mismo cruce un óptimo con origen menor en la salida menor. Por ello basta pagar los radios en las salidas extremas para separar los orígenes respecto de todo un intervalo determinista de filas.

## 3. Prueba explícita de (Futuro), N321.127–165

La duración real del tramo es $U=T-t_0\ge T/2$. Las unidades de las diferencias serán las de $\sqrt T\le s\le U$. Estas duraciones pueden tener cociente divergente. Sea $i_0=\lfloor\theta+ct_0\rfloor$ y sea $J$ el intervalo de todas las filas finales con $|j-\theta-cT|\le K\tau N_T+2$. Tiene $O(1+N_T)$ filas y
$$
              |j-i_0-cU|\le K'N_U
$$
con $K'$ fijo. Para $T$ grande, $j-i_0$ es positivo, de orden $U$, y la velocidad está en un compacto interior de $(0,1)$. Por el cono de Poisson de 01.9–15 hay acceso directo de $i_0$ a cada $j\in J$ y reflejado de $-j$ a $-i_0$, excepto con costo $C(1+N_T)e^{-dU}\le C'e^{-d'U}$. Se usan los relojes reflejados de **ese mismo** tramo. No se presupone independencia entre ambas orientaciones.

Fijo $z_\pm=r\pm AD/B_U$ con $A$ suficientemente grande en función de $K',C_6$ y del piso de curvatura. Se inician equilibrios auxiliares a estos precios independientes de los relojes de su tramo en la orientación respectiva. En sentido directo se usa §2.3 a escala $U$ para las filas extremas de $J$ y la monotonía. Hacia toda fila $j\in J$ se obtienen los dos orígenes ordenados a ambos lados de $i_0$. En sentido reflejado se usa §2.3 también a escala $U$ hacia **una única fila** $-i_0$. Los dos orígenes quedan fuera de toda la ventana $-J$ uno a cada lado. El desplazamiento del centro es de orden $A D N_U$ y los radios a pagar son de orden $C_6 D N_U$. Hasta aquí sólo se emplea un número fijo de fallos de tipo $Ce^{-dD^3}$ además de la unión de accesos exponenciales en $U$.

En el sentido directo (Semiejes) para $k=j-1$ da
$$
 R_j:=\max(H(i_0,j),H(i_0,j-1))-H(i_0,j)
 \le (h^{z_+}_{j-1}-h^{z_+}_j)_+ .
$$
El lado derecho se mide en el corte **final**, a tiempo determinista y con ley de gradientes ordinaria. Por 27.3–9 para un incremento y el precio acotado, $\max_{j\in J}R_j\le CD^2 B_s$ salvo
$$
 C(1+N_T)e^{-dD^2 B_s}\le C'e^{-d'D^3}.
$$
En efecto $B_s\ge T^{1/6}$ y $D\le(\log T)^{1/3}$, por lo que se absorben $\log(1+N_T)$ y una constante por $D^3$ simultáneamente. No se hizo esta unión con la cola de localización de los orígenes.

Para $i\le j$ la inversión de los cobros da
$$
 H(i,j)\le \max_{\delta=0,1}H'(-j,-i-\delta),\qquad
 H'(-j,-i_0)\le H(i_0,j)+R_j .
$$
La primera usa la primera fila cobrada $i$ o $i+1$ y la última $j$ si hay avance. Con $i=j$ basta la vertical, aun sin marcas. La segunda es la misma operación aplicada desde la orientación contraria. Basta una desigualdad al poder completar permanencias. Si $i>j$, o si falla el acceso a $j$ desde $i$, el techo pedido es inmediato.

Para conservar el signo, escribo $p=i-i_0$, $j^\circ=-i_0$, $k_\delta=-i-\delta$ y $d_\delta=k_\delta-j^\circ=-p-\delta$. En la orientación reflejada (Semiejes) sirve simultáneamente desde **cada** $-j$ hacia el ancla $j^\circ$ y a cualquier otra salida, porque los dos comparadores hacia $j^\circ$ encierran todas las entradas y ya se exigió el acceso al ancla. Con $z(d)=z_-$ si $d\ge0$ y $z_+$ en el otro caso, y $\bar h$ el equilibrio reflejado en su corte final, resulta
$$
 \begin{aligned}
 Z_r(i,j)-Z_r(i_0,j)
 &=H(i,j)-H(i_0,j)-rp\\
 &\le R_j+\max_{\delta=0,1}\big\{
       \bar h^{z(d_\delta)}_{k_\delta}-\bar h^{z(d_\delta)}_{j^\circ}
                         -rp\big\},\\
 \bar h^z_{k_\delta}-\bar h^z_{j^\circ}-rp
 &=\big(\bar h^z_{k_\delta}-\bar h^z_{j^\circ}+z d_\delta\big)
                  +(r-z)d_\delta+r\delta .
 \end{aligned}
$$
El primer paréntesis de la última línea se domina por (Rectas) con la **escala corta $s$**, pues el ancla $-i_0$ es única y determinista y el equilibrio reflejado tiene ley ordinaria en ese corte. El segundo término cuesta $AD(|p|+1)/B_U\le AD(|p|+1)/B_s$. La última corrección es $\le |r|$. Por tanto simultáneamente para $j\in J$ e $i\in\mathbb Z$,
$$
        Z_r(i,j)-Z_r(i_0,j)
             \le C D^2 B_s + C D (|p|+1)/B_s .
$$
Para $i=i(y)$ se tiene $|p|\le1+\tau N_s|y|$. Dividir por $\sigma B_s$ y usar $N_s=B_s^2$ da exactamente (Futuro). No aparece una razón $B_U/B_s$ en la cota final. Puesto que la afirmación resultante sólo depende de las marcas del futuro, la cota de fallo en el espacio ampliado se proyecta a esas marcas. Se podrá condicionar en ese futuro sin retener equilibrios auxiliares.

## 4. Propiedades de la referencia y ley de la entrada

### 4.1. Citas y escalas

Verifiqué las siguientes correspondencias, necesarias en N321.119–125, 171–173, 256 y 347.

* [Dauvergne, Ortmann y Virág v7, definiciones 8.1](https://arxiv.org/pdf/1812.00309v7#page=40) [y 10.1](https://arxiv.org/pdf/1812.00309v7#page=53) identifican la sección de duración uno desde cero con la primera curva del ensamble **parabólico**, con su nivel absoluto. En [los teoremas 2.1 y 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) se precisan la convención parabólica, el orden de las curvas y la marginal GUE de $\mathfrak A(y)+y^2$. No se centra en $\mathfrak A(0)$.
* [DOV v7, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) da la traslación espacial común, la invariancia oblicua y la escala. Combinadas las dos primeras, el residuo $\mathcal L(x,0;y,1)+(x-y)^2$ es estacionario por traslaciones independientes de sus dos argumentos. Por [la proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) en caja fija su supremo en módulo en cada cuadrado unidad tiene cola $Ce^{-dm^{3/2}}$ uniforme. Para índices enteros $(a,b)$ de los cuadrados se impone el umbral $D^2+|b|+|a-b|$. La suma de los fallos cuesta $Ce^{-d'D^3}$ porque la potencia $3/2$ de la suma domina una constante por $D^3+|b|^{3/2}+|a-b|^{3/2}$. Así
$$
 \mathcal L(x,0;y,1)
       \le C D^2+|y|+|x-y|-(x-y)^2 .
$$
Absorber $(1+MD)|x-y|$ en la parábola da (Global cúbico). En la sección desde cero el mismo evento **bilateral** del residuo da (Curva), incluido el piso en un punto fijo. La desigualdad unilateral (Global cúbico) sola no implicaría ese piso.
* La independencia de incrementos y la composición son las de DOV, definición 10.1 y [lema 10.8 y teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=60). Dos hojas independientes de duración uno permiten componer el perfil entero desde la semilla. Con el factor de escala $2^{1/3}$ en el lema 10.2 se obtiene en ley $2^{1/3}\mathfrak A(y/2^{2/3})$. Se usa la ley de funciones continuas, no sólo las marginales puntuales.
* [Dauvergne v4, §2.2, pp. 12–13](https://arxiv.org/pdf/2302.00097v4#page=12) formula la propiedad de Gibbs para puentes de varianza dos, con desigualdad estricta en el intervalo cerrado. Para $k=1$ en $[-2X,2X]$, dada toda la información de las demás curvas y de la primera fuera del intervalo, se condiciona únicamente a superar la segunda curva $L_2$. Los niveles exteriores están fijados por continuidad. También contrasté [Corwin y Hammond, definiciones 2.2–2.3](https://arxiv.org/pdf/1108.2291#page=5) y [teorema 3.1](https://arxiv.org/pdf/1108.2291#page=12). Allí el ensamble parabólico dividido por $\sqrt 2$ tiene puentes de varianza uno. Deshacer esa división da precisamente la varianza dos de N321.

### 4.2. Condicionamiento de Gibbs, N321.171–202

Fijado $X=A_xD$ con $A_x\ge1$ constante, $\widehat F$ coincide con $\mathfrak A$ en $[-X,X]$ y tiene dos prolongaciones de incrementos brownianos de varianza dos independientes entre sí, del ensamble y de los otros experimentos. En particular la prolongación exterior no conserva las condiciones originales de no cruce allí.

Dado el exterior del remuestreo en $[-2X,2X]$, denoto $a_\pm=F(\pm2X)$. Sean $a,b$ los niveles interiores en $-X,X$. Bajo el puente libre de $a_-$ a $a_+$, su densidad es
$$
 \frac{g_X(a-a_-)g_{2X}(b-a)g_X(a_+-b)}
      {g_{4X}(a_+-a_-)} .
$$
Dados $a,b$, los tres puentes libres son independientes. Las probabilidades de superar a $L_2$ en los dos conectores son $p_-(a_-,a)$ y $p_+(b,a_+)$. En el puente central se conserva el indicador entero de superar la barrera. La probabilidad de aceptación en el tramo completo es
$$
        Z/g_{4X}(a_+-a_-),\qquad
 Z=\int k_-(a)g_{2X}(b-a)p_0(a,b)k_+(b)\,da\,db .
$$
Las separaciones estrictas en ambos extremos exteriores y la continuidad de $L_2$ permiten unir esos extremos mediante una curva continua a distancia estrictamente positiva de la barrera. Un tubo uniforme pequeño alrededor tiene probabilidad de puente positiva por soporte, de modo que $Z>0$ casi seguramente. También $Z\le g_{4X}(a_+-a_-)$.

La medida $\mu$ se puede reanclar en $-X$. A incrementos fijos se cambia la variable Lebesgue de $z$ a $a=z+\beta(-X)$ con jacobiano uno. El proceso de diferencias respecto de $-X$ tiene incrementos brownianos independientes a ambos lados. Al desintegrar a su vez en el nivel $b$ en $X$, se obtiene $da\,g_{2X}(b-a)\,db$ multiplicado por el puente libre en el centro y por las leyes de las dos ramas exteriores independientes desde los niveles indicados. Por esa razón la ley condicional de $\widehat F$ es
$$
        \mathbf1_{\{h>L_2\ {\rm en}\ [-X,X]\}}
          \frac{k_-(h(-X))k_+(h(X))}{Z}\,\mu(dh).
$$
No falta un factor $g_{2X}$ ni debe dividirse otra vez por $p_0$.

Se fija $H_0=C_{A_x}D^2$ grande después de $A_x$. Por (Curva), $\sup_{[-2X,2X]}|F|\le H_0$ salvo excepción. Esto implica las condiciones de N321.192–202, incluido el techo de $L_2<F$. Se retiene en el exterior sólo $|a_\pm|\le H_0,\ \sup L_2\le H_0$. En el interior se exige $|F(\pm X)|\le H_0$ y $F\ge-H_0$ en $[-X,X]$. Se recortan así $k_\pm$ y se usa la barrera continua $L_2\vee(-H_0)$. El cambio de $h>L_2$ a $h\ge L_2$ pierde un conjunto de medida $\mu$ nula. Para cada exterior e incrementos fijos, el contacto en presencia de todas las desigualdades débiles fija un único nivel $z=\max_{[-X,X]}(L_2-\beta)$. Este argumento también justifica ignorar extremos de amplitud preestablecida que cambian al escoger versiones de las funciones de nivel. El resultado tras integrar el exterior original es una submedida de $\nu_X$, de masa perdida $\le Ce^{-dD^3}$. El denominador es siempre el $Z$ del remuestreo completo. Recalcularlo con los dos factores ya truncados eliminaría el control siguiente.

## 5. Costo uniforme de la representación por pruebas, N321.204–243

### 5.1. Variación de los conectores

A exterior fijo, los puentes libres con un extremo móvil se realizan con el mismo puente centrado más la cuerda. La cuerda es no decreciente punto a punto al subir ese extremo. Por tanto las dos probabilidades de aceptación laterales son no decrecientes en $a,b$, respectivamente. Escribo $P_-=p_-(a_-,H_0)$ y $P_+=p_+(H_0,a_+)$. Sobre el intervalo de truncamiento las probabilidades son $\le P_\pm$ y su variación a lo sumo $P_\pm$. Cada gaussiana $g_X$ tiene máximo $O(X^{-1/2})$ y variación a lo sumo dos veces ese máximo. La desigualdad de variación de un producto y los dos saltos de recorte dan
$$
  \|k_\pm^*\|_\infty+\operatorname{VarTot}(k_\pm^*)
                  \le C X^{-1/2} P_\pm \le C'P_\pm .
$$

En el cuadrado $\{3H_0\le a,b\le3H_0+1\}$ los dos conectores tienen probabilidades $\ge P_\pm$ y la cuerda central se separa de $L_2$ al menos $2H_0$. El puente centrado de longitud $2X$ y varianza dos tiene norma uniforme de orden $\sqrt X$ en ley por escala. Puesto que $H_0/\sqrt X\to\infty$, $p_0(a,b)\ge1/2$ uniformemente allí para $D$ grande. Los desplazamientos de nivel en los conectores son $\le4H_0+1$ y en el centro $\le1$. Las tres densidades libres se minoran cada una por $e^{-C D^3}$ ya que $H_0^2/X=O_{A_x}(D^3)$ y $\log X=O_{A_x}(1+\log D)$. El cuadrado tiene área uno, luego
$$
 Z\ge e^{-C D^3}P_-P_+ .
$$
Si algún $P_\pm=0$, su factor truncado es idénticamente cero y $Z$ sigue siendo positivo. Si ambos son positivos, se cancelan sus valores por pequeños que sean. Se deducen tanto (Variación) como
$$
           \sup_{a,b}|k_-^*(a)k_+^*(b)|/Z\le e^{C'D^3}.
$$
Ninguna de las dos cotas requiere regularidad cuantitativa de la segunda curva ni de su separación en los extremos exteriores.

### 5.2. Stieltjes y paso a barreras continuas

Cada producto truncado es de variación acotada en toda la recta con soporte en $[-H_0,H_0]$. Al tomar el límite por la derecha en cada punto se obtiene $\widetilde k_\pm$, sin aumentar la variación y sin modificar las integrales respecto de $\mu$ de la fórmula condicional. Las discontinuidades a exterior fijo son a lo sumo numerables y $h(-X),h(X)$ tienen nivel Lebesgue. En particular el salto hacia cero en $H_0$ se representa por la masa firmada correspondiente, aun si el valor primitivo en $H_0$ era positivo. Para $\lambda_\pm=d\widetilde k_\pm$ se tiene
$$
 \widetilde k_\pm(v)=\lambda_\pm((-\infty,v])
        =\int\mathbf1_{\{v\ge b\}}\,\lambda_\pm(db).
$$
Se necesitan **dos** umbrales integrados, uno por extremo. La barrera $L_2\vee(-H_0)$ se impone con una lista densa creciente de pruebas inferiores en $[-X,X]$ que desde el principio contiene $-X,0,X$. En los extremos se toma el máximo con los umbrales adicionales. No hay una descomposición firmada por cada punto interior.

La medibilidad se puede obtener realizando cada puente por una cuerda más el puente centrado. El evento de separación estricta es una prueba de mínimo en un compacto para una función continua. Las probabilidades de aceptación y $Z$ son así funciones borelianas de curvas y extremos. Los límites por derecha se toman en sucesiones fijas descendentes. Para obtener medidas firmadas medibles, la variación acumulada de la versión continua por derecha en cada extremo racional se calcula tomando supremos de sumas sobre particiones racionales y añadiendo ese extremo. La descomposición de Jordan mediante esa variación da dos funciones de distribución medibles y por extensión dos núcleos de medidas finitas. Alternativamente basta demostrar la estimación puntual para cada exterior en la fórmula de probabilidades condicionales, ya medible, e integrar su cota uniforme.

Para verificar Fubini incluso con la medida infinita de niveles, en toda aproximación conservo $h(0)\ge-H_0$ y una sola desigualdad de salida $P_sh(y_0)\le C'D^2$ de la lista no vacía. Para cualquiera de los dos núcleos la masa queda dominada por
$$
       \mathbb E[H_0+C'D^2-P_s\beta(y_0)]_+ .
$$
Es la misma integración de nivel que en N293.17–23 y 72.3–12, con parte positiva antes de la esperanza. La finitud a tiempo $s$ se verifica directamente. Para OSBD se elige un $x_0$ determinista de la fila inicial igual a la fila final de $y_0$, por ejemplo $(j(y_0)+1/2-\theta_0)/(\tau N_s)$ en la carta de N321.105–111. La vertical da $P_s\beta(y_0)\ge \beta(x_0)-s v(r)/(\sigma B_s)$. Para $R$ se elige $x_0=y_0$ y se usa el momento de la sección en diagonal. Es suficiente que la cota sea finita y común en los umbrales firmados. No se multiplica por el error de comparación una cota de esas masas individuales. Tras la división por $Z$, la variación del producto de medidas está uniformemente acotada por $e^{C D^3}$.

Para cada par de umbrales y cada lista finita de la barrera se aplica N293 con fase del tramo, tiempo físico $s$ y la misma lista finita de salidas. Las posiciones y niveles son $O(D^2)$ con constante fijada y $D^2\le(\log T)^{2/3}\ll s^\zeta$ porque $s\ge\sqrt T$. La barrera es continua a exterior fijo, luego el límite decreciente de pruebas finitas impone todas las desigualdades inferiores. La masa inicial es finita por la cota anterior, lo que permite tomar este límite en cada ley. La diferencia queda acotada por $Cs^{-\zeta}$ antes de integrar las dos medidas firmadas. Tomar el módulo, usar (Variación) e integrar el exterior da
$$
 \left|\int\mathbb P_A(P_s h\le g)\,\nu_X^*(dh)
       -\int\mathbb P_R(P_s h\le g)\,\nu_X^*(dh)\right|
       \le C s^{-\zeta}e^{C D^3}.
$$
La misma cota pasa a una lista numerable no vacía por intersección decreciente en las dos leyes de masa $\le1$. El orden de las operaciones evita exigir un costo uniforme en la cardinalidad para algo distinto de (Masas), que ya lo concede en N293.32. La comparación se puede hacer a futuro fijado si éste es independiente del ensamble, los incrementos exteriores añadidos y el núcleo central.

### 5.3. Anticoncentración sin factor de cardinal

Para una lista finita no vacía de posiciones en $[-K,K]$ con $X\ge K$, la prolongación coincide allí con $F$. En la submedida la densidad condicional respecto de $\mu$ está dominada por $e^{C D^3}$ por §5.1. Para cualquier lista real $(b_\nu)$ y cualquier intervalo de longitud $\delta$, la condición
$$
       \max_\nu\{h(y_\nu)-b_\nu\}\in I
$$
tiene a incrementos fijos exactamente $\delta$ de medida Lebesgue en el nivel absoluto. Esto sigue siendo cierto con repeticiones y sin separación mínima de los puntos. Sumando la pérdida inicial del corte se obtiene (Nivel de Airy). Se usa el máximo **de toda la lista** y no una unión de sucesos marginales.

## 6. Ley de cada paso del telescopio, N321.245–312

### 6.1. Identidades exactas de los dos modelos

Para tiempos físicos $s,2s$ del paso escribo
$$
 i_s(x)=\lfloor\theta+cs+\tau N_s x\rfloor,\qquad
 j_{2s}^{[s]}(y)=\lfloor\theta+2cs+\tau N_s y\rfloor .
$$
Al trasladar ambas filas por $-\lfloor\theta+cs\rfloor$ se obtiene la carta de tiempo $s$ y fase $\theta_0=\{\theta+cs\}$ en el medio. Si $2s<T$, el extremo $j_{2s}^{[s]}(y)$ es la fila de entrada del futuro en esas mismas posiciones reales. La igualdad es para todas las caras de los pisos, no sólo casi en toda posición. Para OSBD la composición de 01.22 da
$$
 X^{(s)}_\nu
  \ \stackrel{\rm ley}=\ \frac{B_s}{B_T}
     \sup_{x,y}\{F(x)+P_s^A(x;y)+G_\nu(y)\}.
$$
El precio suma los desplazamientos y el tiempo se suma en el término $-sv(r)$. En las posiciones intermedias se recorre toda la red y no se hace pasar $H^+$ por el supremo. Los posibles orígenes viables en duración positiva son finitos hacia cada fila, con la vertical siempre disponible. Sobre cada celda del origen real se toma el supremo de la función continua con el premio de esa celda.

Con $P_s^R$ la acción sobre $F$ tiene como proceso la ley de $2^{1/3}\mathfrak A(y/2^{2/3})$, independiente del futuro. Al sustituir $y=2^{2/3}z$ se obtiene $j_{2s}^{[s]}(y)=i_{2s}(z)$ y $B_{2s}=2^{1/3} B_s$. Se recupera $X^{(2s)}_\nu$ con el mismo futuro en todas las coordenadas. Ambas leyes de la entrada pueden realizarse con el ensamble de §4 independiente de las dos losas siguientes. No se exige un acoplamiento simultáneo de todos los pasos. En el último, $2s=T$, no se introduce un núcleo de duración cero. Los destinos se leen exactamente en $y_\nu'=2^{2/3}y_\nu$, de modo que en OSBD $j_T^{[s]}(y_\nu')=j_\nu$ y en $R$ la variable final tiene ley $\mathfrak A(y_\nu)$ al volver de escala.

### 6.2. Una sola prueba común de salida

Para $2s<T$ en la lista diádica se cumple $2s\le T/2$. Luego $U=T-2s\ge T/2$, $s\le U$ y aplica (Futuro). Pongo $\lambda=B_T/B_s$ y $c_*=\max_\nu(G_\nu(0)-\lambda b_\nu)$, finito en ese suceso. Se define entonces $G_*(y)=\max_\nu(G_\nu(y)-\lambda b_\nu)-c_*$. Cumple $G_*(0)=0$ y
$$
 G_*(y)\le \max_\nu \{G_\nu(y)-G_\nu(0)\}
                \le C_gD^2+C_gD|y|.
$$
Se puede tener $G_*(y)=-\infty$. Con un número finito de coordenadas, conmutar máximo y supremo da la identidad exacta de eventos
$$
     \{\text{todas las salidas}\le b_\nu\}
  =  \left\{ \sup_{x,y}(F(x)+P_s(x;y)+G_*(y))\le -c_* \right\}.
$$
En el último paso $c_*=\max_\nu(-\lambda b_\nu)$ y sólo se consideran los átomos $y_\nu'$, con altura $\max_{\nu:y_\nu'=y}(-\lambda b_\nu)-c_*$. La altura máxima es cero en un punto determinista $y_*$ de módulo acotado, por ejemplo la primera posición que la realiza. En los demás pasos $y_*=0$. Si dos abscisas distintas activan una misma fila física, se conservan ambas en la comparación. La referencia puede tener valores distintos allí.

En el caso de futuro positivo, tanto la normalización como el indicador de (Futuro) son medibles en la losa futura. Se descarta el fallo por su probabilidad marginal. El núcleo central y la entrada no son condicionados por sus propios controles al fijar este exterior.

### 6.3. Orden de los radios y corte de niveles

Sea $M>C_g+4$ en (Global cúbico), elegido antes del evento central. En el evento de (Curva), del techo central y de (Futuro) cuando corresponde, para todos $x,y$ se tiene
$$
 \begin{aligned}
 F(x)+P_s(x;y)+G_*(y)
   &\le C D^2-\tfrac12 x^2 +(1+C_g)D|y|-MD|x-y|\\
   &\le C_0D^2-\tfrac14 x^2-D|x-y|.
 \end{aligned}
$$
Se usó $|y|\le |x|+|x-y|$. El competidor $x=0,y=y_*$ tiene valor $\ge-C_1D^2$ salvo excepción. La pareja de OSBD es determinista y su desfase respecto de la característica es $\le K_0N_s$ con $K_0$ fijo por el compacto y los pisos. Sirve por tanto (Puente cúbico) para una sola pareja. Para la referencia sirve el control del residuo. Con $|y|>A_yD$, o $|x|>|y|/2$ o $|x-y|\ge|y|/2$, de modo que se puede fijar $A_y$ grande para excluir ese exterior con margen estricto respecto del piso. Luego se fija $A_x$ suficientemente grande para excluir $|x|>A_xD$ también. El valor total está en $[-C_2D^2,C_2D^2]$. Todas estas constantes se pueden tomar independientes de la lista.

En $|y|\le Y=A_yD$ se acopla con $\widehat F$ a radio $X=A_xD$. En cada rama del browniano exterior de varianza dos la martingala $\exp(D B_b-D^2 b)$ acota por $e^{-D^3}$ la probabilidad de aumentar más de $D^2+Db$ en alguna distancia $b\ge0$. Por (Curva), en $|x|>X$ queda
$$
 \widehat F(x)\le C D^2-X^2/2+D^2+D(|x|-X).
$$
Añadir $P_s(x;y)+G_*(y)$ da como máximo
$$
 C_3D^2+C_4D Y-X^2/2+(1-M)D|x|
$$
usando $|x-y|\ge |x|-Y$. Los coeficientes se fijaron antes de $A_x$, que se puede ampliar para que esto esté por debajo del mismo piso. La cota sin $G_*$ da el techo de $P_s\widehat F$ en $|y|\le Y$, incluyendo $|x|\le X$ donde sigue rigiendo (Curva). Todo este control se paga en las leyes originales. Sólo se conserva la ventana de destinos al prolongar. Extender además la maximización en destino con la nueva entrada no estaría justificado por esta cuenta.

Pongo $a=-c_*$. Si $|a|>(C_2+1)D^2$, se reemplaza la prueba por $\mathbf1_{\{a>0\}}$ con el costo geométrico indicado. Es la **misma** función del exterior en los dos experimentos aun si $b_\nu$ son enormes en módulo. En la otra rama se puede recortar el umbral superior a
$$
       g(y)=\min\{a-G_*(y),(C_5+1)D^2\}.
$$
Donde $G_*=-\infty$ la primera cantidad es $+\infty$. El recorte es inocuo bajo (Techo del perfil), y el techo de $G_*$ en la ventana da $g\ge-C_6D^2$. En el último paso basta la lista finita de posiciones activas. En los pasos con futuro, $g$ es constante en celdas cerradas por la izquierda y abiertas por la derecha. $P_s^A\widehat F$ tiene la misma partición. $P_s^R\widehat F$ es continuo casi seguramente, pues los crecimientos brownianos a ambos lados y (Global) de 70.44–51 permiten restringir el supremo a un compacto común cuando $y$ recorre un compacto. En cada ley se pueden tomar las desigualdades en un denso fijo del intervalo, con ambos extremos, aproximando cada punto interior desde la derecha. No se identifica una cara con su valor límite desde la izquierda. Todo esto da también medibilidad de las operaciones, incluidos los casos de un único punto activo o un salto en $Y$.

Finalmente, en esa rama acotada se sustituye la ley de la entrada prolongada por la submedida $\nu_X^*$, pagando por el módulo uno del indicador la masa retirada en cada ley. Se aplica (Transición Airy) **sin exigir ya** los buenos eventos del núcleo central ni de la entrada. La barrera depende de la información exterior independiente. Al integrar y sumar las dos ramas y las excepciones queda
$$
 |\mathbb P(X^{(s)}\le b)-\mathbb P(X^{(2s)}\le b)|
       \le Ce^{-dD^3}+Cs^{-\zeta}e^{C D^3}.
$$
El costo de (Variación) sólo multiplica el error de (Masas). No multiplica la cola de los competidores exteriores, la pérdida en el corte de Airy ni el fallo del control de las losas.

## 7. Inicio, suma y consecuencias, N321.314–358

### 7.1. Inicio al tiempo de orden $\sqrt T$

Con $n_0=\lfloor\log_2\sqrt T\rfloor$ y $s_0=T2^{-n_0}$ se tiene $\sqrt T\le s_0<2\sqrt T$ y para $T$ grande $U=T-s_0\ge T/2\ge s_0$. Se toma el mismo futuro de OSBD en la semilla cruda y en $X^{(s_0)}$, independiente de los dos pasados. Por la composición exacta, al restar $(B_{s_0}/B_T)G_\nu(0)$ queda en ambos casos
$$
 \frac{B_{s_0}}{B_T}\sup_x
                   (Q(x)+G_\nu(x)-G_\nu(0)),
 \qquad Q=P_{s_0}^A(0;\cdot)\quad\text{o}\quad Q=F .
$$
El ancla futura es viable por (Futuro) y en la semilla se parte efectivamente de la fila cero. El piso $Q(0)\ge-CD^2$ se pide en una pareja por (Puente cúbico) o mediante (Curva). Para OSBD el techo al inicio vale $CD^2-(M-1)D|x|$, por (Global cúbico) desde cero. Con $M>C_g+2$ se absorbe (Futuro). Para $F$ se absorbe la misma función lineal en la pérdida cuadrática. Ambos supremos quedan entre constantes por $\pm D^2$ para **toda** la lista. Por $B_{s_0}/B_T\le 2^{1/3} T^{-1/6}$ resulta
$$
 \max_\nu |X_T(y_\nu)-X^{(s_0)}_\nu|\le C D^2 T^{-1/6}
$$
en el evento de éxito, que garantiza también acceso. No se usó la ley límite de un intervalo corto a su propia escala.

### 7.2. Telescopio y exponente

Llamo $\delta_T=C D^2 T^{-1/6}$ a la última cota. Para el rectángulo crudo se usan como minorante y mayorante las probabilidades del vector $X^{(s_0)}$ con niveles $b_\nu-\delta_T$ y $b_\nu+\delta_T$, respectivamente, pagando el fallo del inicio. Se mantienen fijas las dos listas desplazadas durante los $n_0$ pasos diádicos. Los destinos originales siempre satisfacen la misma cota $K$ y el cambio de unidades en el último paso sólo introduce el factor fijo $2^{2/3}$. Al final la diferencia se paga una vez por (Nivel de Airy) aplicado a $\max_\nu(\mathfrak A(y_\nu)-b_\nu)$ en $[-\delta_T,\delta_T]$, tomando $X\ge K$. Se obtiene
$$
 C(1+\log T)\big(e^{-dD^3}+T^{-\zeta/2}e^{C D^3}\big)
             + C D^2 T^{-1/6}e^{C D^3}.
$$
Se pueden elegir $C,d$ comunes a todas las duraciones verificadas. Con $D^3=a\log T$, $0<a\le1$ y $Ca<\min(\zeta/4,1/12)$, sirve por ejemplo cualquier
$$
         0<\rho<\min\{da,\ \zeta/2-Ca,\ 1/6-Ca\}.
$$
Los factores logarítmicos quedan absorbidos al tomar desigualdad estricta. El resultado es uniforme en cualquier lista finita, sin pérdida por repeticiones ni por su cardinal. Los umbrales no se supusieron acotados. Este exponente es de existencia, pues $\zeta$ y las constantes de los costos previos no tienen aquí valores numéricos explícitos.

Por el cono, el costo de una falta de acceso desde la semilla en la ventana final es $\le C(1+N_T)e^{-dT}\le C'e^{-d'T}$ uniformemente, ya que todas las filas están en un cono interior. Allí se puede comparar directamente la versión con piso y la cruda. Para la probabilidad condicionada al acceso de la lista, la diferencia respecto de la ordinaria está acotada por la probabilidad del complemento del acceso por descomposición de la medida. El costo exponencial se conserva.

### 7.3. Centros, interpolación, listas infinitas y transporte

* En $y=0$ y $cT=k-1$, $\lfloor\theta+cT\rfloor=k-1$ para toda la fase permitida. La identidad $Tv(r)-r(k-1)=T G(c)$ y el teorema 2.3 de DOV dan el enunciado de GUE con el centrado exacto y el mismo orden de probabilidad.
* En $|y_\nu|\le K$ sea $d_\nu=j_\nu/T-c=\tau T^{-1/3}y_\nu+O(T^{-1})$. Por N245.5–19 con $0<\epsilon\le1$ local y el piso de curvatura, se tiene $G'(c)=-r$ y la derivada $G''(c)=-1/v''(r)$ es Hölder uniforme en la ampliación. El término
$$
 \frac{Tv(r)-rj_\nu-TG(c+d_\nu)}{\sigma B_T}
 =\frac{T^{2/3}d_\nu^2}{2\sigma v''(r)}
                +O_K(T^{-\epsilon/3})
 =y_\nu^2+O_K(T^{-\epsilon/3}+T^{-2/3})
$$
tiene signo positivo. El último error incluye la fase y el piso y usa $\tau^2=2\sigma v''$. Para el centro por $TG(j_\nu/T)$ se compara con $\mathfrak A(y_\nu)+y_\nu^2$ desplazando los niveles corregidos por el máximo de esos errores. En (Nivel de Airy) se puede escoger ahora otro $a'$ con $Ca'<\min(\epsilon/3,2/3)$, lo que da aún una potencia sin pérdida por cardinalidad. Se conserva el divisor $\sigma(r) B_T$.
* La cota de interpolación $C_p T^{-1/40}$ bajo (CU) viene de 60.170–198 y 61.5–26, 52–65. Su aplicación a fase trasladada, la malla y los conectores se verifican en [N322, §4](revisar_campo.md). La consulta de la semilla es parte del compacto $\{(0,0;y,1):|y|\le K\}$. Basta pedir error $\le T^{-1/80}$ por Markov, desplazar todos los niveles una vez y aplicar (Nivel de Airy) con $Ca'<1/80$. La cota de probabilidad sigue siendo una potencia.
* En dimensión fija $m$, para un exponente de rectángulos $\rho>0$ aplicable a la versión elegida, $b=\rho/(4m)$ da $O_m(T^{2bm})=O_m(T^{\rho/2})$ cajas de lado $\le T^{-b}$ en $(-T^b,T^b]^m$. Las caras se toman $(a,b']$ coordenada a coordenada. La inclusión y exclusión de los $2^m$ ortantes inferiores es exacta aun con átomos. Los momentos de cualquier orden son uniformes por 61.37–48, la cota del interpolado y (Curva) o las marginales de DOV. Al condicionar al acceso de toda la lista se conserva la cota por su probabilidad separada de cero. Con orden $>2m$ la masa exterior es $O_m(T^{-\rho/2})$. Se empareja el mínimo de las masas en cada caja y se completa con el residuo. En el fallo se aplica Hölder con las normas $2p$. Así se obtiene, por ejemplo, $W_p\le C_{m,p}(T^{-b}+T^{-\rho/(4p)})$ en norma máxima. La diferencia de monomios conjuntos se descompone como suma de productos con una diferencia de coordenadas cada vez y se usa Hölder a órdenes fijos. No se afirma transporte con $H=-\infty$ sin acceso.
* Para una lista numerable en el compacto, la intersección decreciente de los primeros rectángulos conserva la cota uniforme de probabilidades. Con una barrera continua en un intervalo cerrado, se toma un denso numerable incluyendo ambos extremos y se usa continuidad por la derecha para OSBD. Si se resta $TG(j/T)$ el perfil sigue siendo constante por celdas en la versión de filas. La comparación en transporte pierde exponente con $m$ y no se extiende por esta misma cuenta a una potencia en norma uniforme para perfiles enteros.

No encontré en N321 una transferencia de tasa que exija cambiar el enunciado. Los buenos eventos de los controles a dos precios son herramientas para la ley ordinaria, el corte de Gibbs es una restricción de masa y el único teorema de comparación de la losa central se usa con datos exteriores independientes de ella. Estos tres órdenes de muestreo deben conservarse en la edición.

## 8. Versiones locales y alcance

Las rutas son relativas a `avances/auditoria_kpz/`. Los horarios son locales de Santiago. Las fuentes externas se identifican con su pasaje y enlace en §4.1.

| Fuente | Pasaje usado | Fecha de copia | SHA-256 |
|---|---|---|---|
| `lecturas/mejora_semilla.md` | N321 · 1–376 | 2026-12-15T04:16:32 | `6ae2dc10ccfe8cfbfe4b1d1f47ae978d0a31e129537aa3c977c3fa59de48f184` |
| `alternativas/finito_barreras.md` | N293 · 5–34, 172–196 | 2026-12-15T03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| `alternativas/finito_entrada.md` | 7–20, 30–42 | 2026-12-15T03:25:44 | `1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b` |
| `prueba/72_transicion.md` | 3–19 | 2026-12-15T03:49:18 | `cc2807d43605314cba211597b0d4f882fe3241260ab28e5055409851ac89297e` |
| `prueba/01_modelo.md` | 5–22 | 2026-12-14T18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `prueba/24_tramos.md` | 3–19 | 2026-12-14T20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| `prueba/25_excesos.md` | 3–55 | 2026-12-14T20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| `prueba/27_bernstein.md` | 3–91 | 2026-12-14T20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| `prueba/60_compacidad.md` | 97–198 | 2026-12-14T18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| `prueba/61_conversion.md` | 5–67 | 2026-12-14T23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| `prueba/70_interfaces.md` | 44–51 | 2026-12-15T00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `prueba/74_osbd.md` | 5–20 | 2026-12-14T22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| `alternativas/potencia.md` | N245 · 5–19 | 2026-12-15T01:15:26 | `93d0ac1ebf1a3cfbc75640b48c241f883dadc4a4d6237771b06ce214ffe4adb4` |
| `prueba/76_conclusion.md` | 11–32, sólo centrados | 2026-12-15T03:49:18 | `0b8d03a06fbd66eff0e750574bfe4e542b6dacead3dd0dec9e3a0e97ce7bd389` |
| `lecturas/revisar_campo.md` | N322 · §4, 101–127 | 2026-12-15T04:25:20 | `1177801fe4d62fb29305c21cc7703a40b98fd79a6996fb786464dd8422fea5c9` |

La consecuencia de potencia en N321 se refiere a un único origen y a rectángulos inferiores en cualquier ventana final fija. El control de listas sin costo de cardinalidad comprende las probabilidades de barreras continuas, sin afirmar que las leyes completas de los perfiles estén próximas a esa tasa en transporte. El control de momentos y transporte se demuestra en dimensión fija. No usé una comparación de salidas de varias entradas en una misma realización de OSBD.
