# Revisión independiente de [294] · Estados del corte y separación de signos

**15 de diciembre de 2026 UTC. Dictamen favorable para brechas y umbrales enteros.** Revisé [294](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), SHA-256 c28b9e9480cf3a27fa8b2ed5971a1c2b07b7d358787376370dd54dc4078dad6e. Se sostienen (1)–(8) en el dominio discreto usado. Hay que explicitar en (2) que $d,e$ son enteros positivos. Una extensión literal a valores reales es falsa. Esta precisión no afecta a las fórmulas posteriores. En §4 detallo la existencia de etiquetas arbitrariamente lejanas, también en la ley condicional crítica.

Tomé de [293, §§1–2 y (4)](293_corte_libre_y_dos_colas_con_etiquetas_de_visita.md) la ley de las dos caras alrededor de la última caída, las reglas de las colas y la transferencia con su error por signos. Cotejé esos usos en los cortes e425d7c55c742405 y 88223dc73b50c656, con identificadores cortos dados por prefijos SHA-256. La precisión del §5 de la segunda versión sobre el truncamiento físico no altera los insumos usados aquí. Su demostración tiene [dictamen propio](revision_293.md). No se usa la identificación del campo de OSBD.

## 1. Masa del estado en el origen

En $\mathcal Q_\mu$ las mitades de $(L,R)$ son independientes al excluir la caída determinista de cero. En el futuro, la cola $X(0-)$ usa $Q^+$ y los incrementos posteriores a cero de $N'_1$. En el pasado, $Y(0-)$ usa $Q^-$ y los incrementos anteriores de $N'_2$. La caída central afecta únicamente a $Y(0+)$ y a su etiqueta. Por ello $a$ y $b$ son independientes con la misma ley. El orden entre $P$ y $Q$ dentro de cada mitad impide usar sin más la geométrica de la cola ordinaria.

Para $1<\mu\le2$, sea $q=1/\mu$ y escribamos $D_t=d+P(t)-Q(t)$, $E_t=e+Q(t)-N'(t)$ en la base sin condicionar. Con $d,e\in\mathbb Z_{\ge1}$ la primera salida del cuadrante estricto se produce en un eje. El generador interior aplica los incrementos $(1,0),(-1,1),(0,-1)$ con pesos $\mu,\mu,1$. Anula $d$, $(d+e)q^e$ y $e q^{d+e}$. En el segundo término los coeficientes, después de extraer $q^e$, son $\mu(q-1)+q^{-1}-1$ ante $d+e$ y $\mu-q^{-1}$ para la constante. En el tercero se obtienen los mismos dos coeficientes ante $e$ y la constante tras extraer $q^{d+e}$. Son cero. La combinación $F_q$ se anula en ambos ejes y satisface
$$
 0\le F_q(d,e)=d(1-q^e)-e q^e(1-q^d)\le d
$$
por $1-q^d\le d(1-q)$ y $e q^e(1-q)\le 1-q^e$.

La parada a tiempo acotado queda dominada por $d+P(t)$ en el intervalo hasta $t$. El cambio de ley con densidad $D_t/d$ sobre supervivencia de $D$ da exactamente
$$
 \frac{F_q(d,e)}d
  =\mathbb E^{(d)}\!\left[
      \mathbf1_{\{\min_{s\le t}E_s>0\}}\frac{F_q(D_t,E_t)}{D_t}
     \right],
$$
entendiendo cero al morir. La desviación de $Q(n)/n$ de $\mu$ a tiempos enteros sigue teniendo cola sumable al multiplicar por el peso a lo sumo $1+P(n)/d$. La monotonía extiende la ley fuerte. El auxiliar sigue siendo independiente. Así $E_t/t\to\mu-1>0$, y en supervivencia perpetua el error del cociente respecto de uno queda acotado por $(1+E_t)q^{E_t}\to0$. El integrando se anula finalmente en la muerte. La convergencia dominada prueba (2) para cada $q<1$.

**Dominio de (2).** Si $d$ no es entero, un paso puede cruzar cero sin tocarlo. El peso afín con muerte entonces pierde la identidad armónica. Si $e$ no es entero, el suceso de (2) usa en realidad $\lceil e\rceil$. Por ejemplo con $d=1,q=1/2,e=3/2$ tiene probabilidad $F_q(1,2)=1/2$, mientras $F_q(1,3/2)=1-7/(8\sqrt2)$. Basta escribir «para enteros $d,e\ge1$». En los usos de la nota $d=j_0+1$ o $d=j(t)+1$ y se toman diferencias en $e=n,n+1$ con el valor de borde cero.

## 2. Densidad de prefijo sin condicionar por un dato futuro

Con $\xi=1-q$ y $d\ge1$ entero se obtiene de (3)
$$
 \xi^2 H_q(n,d-1)
   =d\xi-q(1-q^d)+n\xi(1-q^d).
$$
El miembro derecho multiplicado por $q^n$ es $F_q(d,n+1)-F_q(d,n)$. Al dividir por $d$ se obtiene (5). Para $d=1$ se reduce a $\xi^2(n+1)q^n$, cuya suma vale uno. Quedan confirmados (1) y su normalización.

En tiempo hacia afuera, sea $i(t)$ la cola que se alimenta desde el infinito y se lee hacia el origen. A un $t$ determinista se calcula enteramente con incrementos del tramo posterior a $t$. Condicionado en las tres letras originales hasta $t$, el futuro del par ordenado parte de $d'=D_t$ por cociente de densidades a dos tiempos, con el auxiliar futuro independiente. De aquí la masa condicional de (5). En la base sin orden $i(t)$ es independiente del prefijo y tiene ley $\pi_n=\xi q^n$. Es crucial agregar a los datos del prefijo **el estado terminal**, antes de cambiar de variables. La densidad en esos datos aumentados es
$$
 {\bf1}_{\{\min_{s\le t}D_s>0\}}\,\frac{d'}d
      \frac{F_q(d',n+1)-F_q(d',n)}{d'\pi_n}
  ={\bf1}_{\{\min_{s\le t}D_s>0\}}\frac{\xi H_q(n,d'-1)}d .
$$
Así se cancela el factor $d'$. Ponderar sólo el prefijo y suponer que la geométrica terminal sigue independiente a posteriori daría un peso distinto.

Al reconstruir la cola desde $n$ hacia el origen se conocen también las etiquetas de $Q$. La inversión ordinaria se verifica como en [91, §1](91_dos_tableaux_y_el_indice_del_salto.md), 5d55adf6de27a5f6. En la siguiente tabla la primera columna indica lo que ocurre en la lectura hacia el origen, y la segunda lo que se ve hacia afuera.

| Paso hacia el origen | Paso hacia afuera | Registro de salida |
|---|---|---|
| Oportunidad $Q$ usada, baja de $k+1$ a $k$ | $N$ sube $i$ de $k$ a $k+1$ | $Q$ etiquetada, $j$ baja |
| Oportunidad $Q$ sin uso en cero | $E$ con $i=0$ | $Q$ sin etiqueta, $j$ baja |
| Nacimiento $N'$ de $k$ a $k+1$ | $E$ con $i>0$, baja a $k$ | Sin $Q$, $j$ se conserva |
| $P$ | $P$ | $j$ sube |

La inversión es biyectiva dados el estado en la punta de partida y las letras de cada lectura. Los factores de espera son iguales. El producto de tasas con la masa terminal en la lectura inversa se convierte en el producto de tasas de la lectura hacia afuera con la masa de su estado inicial por $\mu\pi_{k+1}=\pi_k$, incluyendo el paso de cero a cero a tasa $\mu$. En la base ordinaria se tienen así $i_0\sim\pi$ y relojes independientes de tasas $\mu,\mu,1$ para $P,E,N$, independientes de $i_0$. La supervivencia de $D$ equivale a que $j$ permanezca no negativa. Dividiendo la densidad aumentada por el cociente de masas iniciales $\xi H_q(i_0,j_0)/(j_0+1)$ sale (4), con denominador $H_q(i_0,j_0)$ en la versión general.

## 3. Proceso condicional y marcas de la caída

Comprobé también la normalización de cada transición. Con $H=H_q$ vale
$$
  (2\mu+1)H(i,j)
   =\mu H(i,j+1)+H(i+1,j-1)
      +\mu\begin{cases}
                H(i-1,j)&i>0,\\
                H(0,j-1)&i=0.
           \end{cases}
$$
En efecto, con $S_l=\sum_{v=0}^{l-1}q^v$, $S_0=0$, los tres cambios de $H$ son $S_{j+2}+i q^{j+1}$, $-(i+1)q^j$ y $-S_{j+1}$, respectivamente. La suma ponderada es cero, incluso a $j=0$ usando el valor muerto. Las probabilidades de las tres letras son sus tasas ordinarias multiplicadas por $H_{\rm nuevo}/((2\mu+1)H_{\rm actual})$. La superposición conserva la tasa $2\mu+1$ en tiempo continuo. Las letras transformadas dependen del estado. A $q=1$ la identidad sigue valiendo, con $H_1=(j+1)(1+i+j/2)$ como en [96, §1](96_ley_armonica_en_la_terna.md), 545722a6baa0a6fa. Ésta es la extensión desde un estado elegido. No existe una ley de probabilidad inicial crítica dada por (1).

El cuarto reloj usa el auxiliar de la otra cola en cada semieje y queda independiente de las tres letras. El par condicionado se desintegra como producto porque $a$ y $b$ pertenecen a mitades independientes, cada uno a su propia terna, y los otros dos auxiliares de semieje son independientes de esas ternas. El dato que se pasa a la otra mitad queda determinado al fijar $a,b$. La tabla para tiempos estrictamente separados de cero es

| Mitad hacia afuera | $P$ | $Q$ | $(i_0,y_0)$ | Déficit libre |
|---|---|---|---|---|
| Pasado | $L$, etiqueta 1 | $R$, etiqueta 2 | $(b,a)$ | $j$ |
| Futuro | $R$, etiqueta 2 | $L$, etiqueta 1 | $(a,(b-1)^+)$ | $1+j$ |

Los tipos de etiqueta en la tabla corresponden a los saltos que sí llevan etiqueta. El salto de $R$ en cero tiene etiqueta 2 exactamente si $b>0$ y consume una unidad cuando existe. Cambia $J$ de 0 a 1 aun si no consume. No se registra como letra de ninguna de las dos ternas. El tiempo hacia afuera del pasado invierte los límites laterales. Las etiquetas de $P$ se deciden con $y$ inmediatamente antes de ese $P$, nunca con la cola posterior a su posible descenso.

## 4. Colas y existencia de los mínimos

Desde $j_0=0$ y tras $m$ letras, $H_q(i,j)\le(j+1)(1+i+j/2)$, con $j\le m$ e $i\le i_0+m$. Al dividir por $1+i_0$ queda $C(1+m)^2$, uniformemente incluso en $q=1$ e $i_0$ sin cota. Bajo los relojes de base, si hay una marca del cuarto reloj en la primera mitad de un intervalo y un $P$ en la segunda, necesariamente se etiqueta algún $P$ del intervalo. Si se consumió antes la unidad nacida, ya hubo tal etiqueta. La probabilidad de la excepción en longitud $u$ es a lo sumo $2e^{-u/2}$. Para $Q$ basta una letra $N$, con excepción $e^{-u}$. La transferencia de esos costos por (4) usa Cauchy–Schwarz y el momento cuarto del número de letras más uno, que crece como máximo en $C(1+u)^4$. Queda $Ce^{-cu}$.

Para justificar etiquetas sucesivas, se puede aplicar el mismo argumento al intervalo $[k,k+u]$ usando la densidad desde cero hasta $k+u$. Para cada entero $k$ fijo la pérdida sigue siendo polinómica en $1+k+u$ y la probabilidad de ausencia tiende a cero. Intersectando en $k$ se obtienen infinitas etiquetas de cada tipo en cada semieje. La finitud local y la existencia de un competidor dan los conteos de [293, (2)] en cualquier compacto. Los ínfimos de valores enteros no negativos se alcanzan, incluso a $q=1$.

Para $W^\pm$ se toma $u=m/C_1$ con $C_1$ grande. El suceso de pasar al menos $m$ saltos $P$ sin etiqueta exige que la primera etiqueta tarde al menos $u$ o que haya al menos $m$ letras hasta $u$. El segundo costo es exponencial porque $2\mu+1\le5$. Por tanto $W^\pm$ tienen cola exponencial uniforme. Al corte $0-$,
$$
 l(0-)=W^-,\qquad
 r(0-)=\mathbf1_{\{b=0\}}(1+W^+),\qquad
 d'_{12}\le W^-+\mathbf1_{\{b=0\}}(1+W^+).
$$
Se sigue (6) reduciendo el exponente. También $0\le d'_i\le d'_{12}$ y $|Z'|\le d'_{12}$.

## 5. Signos y pesos en (7)

Si $a>0$, el primer $P^-$ encuentra $y>0$ y $W^-=0$. Si $b>0$ se tiene $r(0-)=0$. En cada caso una pérdida individual es cero y la otra a lo sumo $d'_{12}$, por lo que $Z'\le0$. Si se cumplen ambos, ya $d'_{12}=0$. Son condiciones de soporte, sin presuponer un signo estricto para cada estado permitido.

La ley conjunta de $(a,b)$ asigna masa $\xi^4(a+1)(b+1)q^{a+b}$. Para $\mu=1+\ell^{-1/2}$, $\xi=q/\sqrt\ell$, de modo que el prefactor físico $\ell^2$ deja $q^4$. Queda una sola vez el vértice en cada fórmula y para la parte negativa una suma adicional por cada eje con $m\ge1$. Por [147, §1](147_coeficiente_de_interaccion_entre_vecinas.md), f93c535cc799e160, y [160, §1](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md), 1372af17861c2b17, se usa $u^-=\max(-u,0)$ dentro de la esperanza. [293, (4)] da ya el error $O(\ell^{-4})$ para cada parte después de la normalización. La cota (6) basta para convergencia absoluta de (7) a $q<1$ fijo. Por sí sola no permite intercambiar la suma sobre los ejes con el límite crítico.

## 6. Verificación de (8) con ambos lados de cada salto

Sea $C=L(0-)+R(0-)$. Para un corte $s$ con el lado fijado, sean $u$ la última etiqueta 1 del prefijo y $v$ la primera etiqueta 2 del sufijo. Son distintos casi seguramente. Exactamente
$$
 L(s)-l(s)=L(u+),\qquad R(s)-r(s)=R(v-).
$$
La monotonía de $R$ permite maximizar el valor de una sola obligación izquierda justo en $u+$, y la de $L$ permite hacerlo para la derecha en $v-$. En el pasado, $u+$ está justo antes de $P^-$ en orientación exterior y $v-$ justo después de $Q^-$. En el futuro son respectivamente después de $Q^+$ y antes de $P^+$. El competidor $v=0$ existe sólo si $b>0$. Esto da las primeras dos líneas de (8).

Con ambas obligaciones, todo corte suministra el par $u<v$. Recíprocamente, para etiquetas cualesquiera $u<v$, tomar un corte entre ellas permite reemplazarlas por las más próximas al corte y sólo mejorar la suma $L(u+)+R(v-)$. Por tanto se puede minimizar sobre todos los pares ordenados, aunque haya otras etiquetas intermedias. Su déficit es
$$
 C-L(u+)-R(v-)
    =J(u+)+\#R((u,v))
    =J(v-)+\#L((u,v)).
$$
Se cuentan todas las marcas del tipo indicado, excluyendo estrictamente ambos extremos. En el futuro la primera expresión da $1+D^+$ al minimizar. En el pasado la segunda da $D^-$, pues $v$ se lee antes de $u$ hacia afuera. En los pares $u<0\le v$ conviene el mayor $u$ y el menor $v$ disponibles por monotonía. El valor es precisamente el costo en $0-$, igual a $W^-+w_b$. Si $b=0$, la caída central cuenta una unidad por ser intermedia. Si $b>0$, se toma $v=0$ y esa caída es el extremo excluido. Así se obtiene la tercera línea de (8) y los dos valores de $(e_b,w_b)$. Sólo se requieren el orden de las marcas y la existencia de etiquetas, ya verificada para la ley crítica condicional.

Como comprobación finita adicional enumeré en memoria las 451 palabras de longitud hasta cinco de letras $P,Q$ etiquetadas o sin etiqueta con $j\ge0$ en todos los prefijos. Para cada pareja de palabras y cada uno de los dos estados de etiqueta de la caída central comparé (8) contra el mínimo directo sobre todos los cortes, dando valor infinito a las obligaciones imposibles. Hubo 406 802 comparaciones, 352 532 con ambas obligaciones viables y ninguna discrepancia. Este cotejo incluye etiquetas arbitrarias que no necesariamente provienen de las colas. Comprueba las convenciones combinatorias finitas y se suma a la demostración para la ley de las cadenas.
