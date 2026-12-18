# Revisión independiente de [129]

**13 de diciembre de 2026. Dictamen favorable.** En [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) no encontré una brecha en la reducción a intervalos, la ganancia de potencia, la transferencia a la forma ni los dos centros explícitos. La conclusión usa [126, (3) y §4], [127, (1)] y [128, (4)–(5)] con los alcances que detallo abajo. No requiere [130]. Los §§1–4 de este dictamen conciernen al argumento presentado. El apartado final es un **plan de trabajo separado**, sin resultados adicionales certificados.

## 1. Identidades, orientación y contabilidad

En la ley de la raíz determinista de $M$ filas y duración $M\lambda$, con los relojes de Poisson de tasa uno independientes, tomo $\lambda/\ell$ en un compacto fijo de $(0,\infty)$. Uso las convenciones de [117, §§1–2], incluidos los ceros conjuntos en inviabilidad. Se tiene $D_\varnothing=0$ y $c_i=D_{\{i\}}$. El signo de la diferencia en cada padre es
$$
 D_{A\cup B}-D_A-D_B=-\delta(A,B\mid\varnothing).
$$
Por consiguiente $D_U-\sum c_i$ es la **suma negativa** de las interacciones en los nodos internos. Tras tomar esperanzas se paga a cada altura $H$ exactamente $(R/H)q_H=q_R$ en unidades de [129, (2)]. Hay $O(\log\ell)$ alturas. Se puede pedir una pérdida menor en (2) y absorber el logaritmo en (1). Usar el módulo antes de la esperanza en todos los sumandos cambiaría la afirmación necesaria.

Al restar de $\delta(A,B)$ los tres primeros términos de [129, (3)], con sus signos, queda
$$
 D_{A\cup B'}+D_{A'\cup B}-D_{A'\cup B'}-D_{A\cup B},
$$
justamente la diferencia con requisitos $A'\cup B'$. En la expansión de la esquina por [117, (2)], el orden creciente a la izquierda y decreciente a la derecha da en cada par $i,j$ los requisitos $P\cap(-\infty,i)$ y $P\cap(j,\infty)$. Son dos intervalos, incluyendo el caso vacío. En [127, (1)] se admite igualdad con esos conjuntos extremos. Esta verificación importa para la segunda cota, que no cubriría arbitrariamente las filas entre $i$ y $j$. Las identidades subsisten si $l=H/2$ y si todos los costos son cero por inviabilidad.

## 2. La esquina y la escala de separación

Con $\gamma=2/63$, $\alpha=3\gamma$ y $\tau=6\gamma$, el grado de $M$ cabe por ejemplo con $c=3\gamma$, $P_{\rm grado}=2$ en [127, §1] y [128, §1]. No se aplica la estimación antigua de [117, §2] que pedía $\tau<1/100$. Todos los padres tienen márgenes $\ge M/5$ y $2\le H\le R\le\ell^{1+3\gamma}<\ell^{3/2-1/4}$. En [127] sirven $\zeta=1/4$ y exponente de separación $1/20$.

Por cada una de las $l$ filas posibles de la izquierda hay a lo sumo una fila de la derecha a distancia $r$ dada. La suma de $r^{-1/3}$ hasta $2l$ es $O(l^{2/3})$. Así se obtiene, salvo $C_\epsilon\ell^\epsilon$,
$$
 l\ell^{-2+1/20}+\ell^{-5/2}B_H l^{5/3}.
$$
Al dividir por $q_H\ell^{-5/6}=H\ell^{-11/6}$ el primer término cuesta a lo sumo $\ell^{-7/60}$. Para el segundo, si $l\asymp\ell^{1+y}$ el exponente es $p+5y/3-x$. Hasta $x=-3\gamma/2$ se usa $y=x$, $p=0$ y queda $2x/3\le-\gamma$. Esto incluye $H=2$ sin invocar la separación para un par adyacente.

En los demás tamaños $y=3(x-p-\gamma)/5$. Para $x\le0$ se tiene $x-y=(2x+3\gamma)/5>0$ y para $x\ge0$ se tiene $x-y=7x/10+3\gamma/5>0$. De ahí $-3\gamma/2<y\le3\gamma/10$, $l\le H/16$ y, uniformemente, $m\asymp l\asymp\ell^{1+y}$ después de los dos redondeos. El término largo de la esquina da exactamente $\ell^{-\gamma}$ en las unidades anteriores. Incluso si $x$ se acerca al umbral inferior con $\ell$, los redondeos siguen costando factores acotados.

## 3. Aplicación de [126] y [128]

Para los tres términos restantes se pueden fijar $f$ en una de las fronteras centrales del hueco y $m=\lfloor l/4\rfloor$. Quedan al menos $m$ filas libres en cada lado. Los extremos de los dos intervalos son deterministas. Se toma $A_0=B_0=\varnothing$ en [126], con $A_1,B_1$ los intervalos efectivos. La cara izquierda termina a lo sumo en $f-m$ en cuanto a las exigencias, y la derecha las empieza en $f+m+1$ o después. Los márgenes de $f-m,M-f-m$ son de proporción fija.

* Por [126, §4], con $H_0=H$, sirven $b\lesssim\ell^{p+\xi}$ y $B\lesssim\ell^{2p+\xi}$ enteros. Los cargos se calculan usando los tamaños **efectivos** de los intervalos. Se incluye la cota inferior en $f+m$ que recupera el cargo de la derecha.
* En [126, §1] es $Z=D_{B_1}$ por los ceros de $B_0$. [128, (4)] se usa con $H'=|B_1|$ y luego $q_{H'}\le q_H$. Sirven $c_1=\gamma$ por $H/M\le\ell^{-3\gamma}$ y $c_3=1/2$ por $\ell^{1/2}\le m\le\ell^{3/2}$ para $\ell$ grande. El supremo de tests de [126] lee las primeras $f$ filas completas, tal como permite [128]. Es una estimación uniforme para cada elección determinista de los intervalos y el corte. No hace falta independencia de esos tests y $D_{B_1}$.
* Con $d=\ell^{5/6+z}$ se tiene $z=7(x-\gamma)/5$ para $x\le0$ y $z=(x-7\gamma)/5$ para $x\ge0$. Por tanto $z\ge-7\gamma/2$ y $z-y/3\le-9\gamma/10$. A su vez $2p\le3\gamma$. Estas cotas permiten $\eta=\gamma/4$ en [126, (1)] con $\xi$ pequeño, incluidos los factores fijos debidos a $m$. Las separaciones requeridas conservan margen de potencia.

En las unidades de §2, al sustituir $s_M\asymp\ell^{5/6+\tau/3}$, $s_m\asymp\ell^{5/6+y/3}$ y $\mathcal D\lesssim \ell^\xi q_H m^{-1/3}$ en [126, (3)], obtengo, omitiendo las pérdidas,
$$
\begin{split}
 E_1&=p-1/3+\tau/3-2z-y/3,\\
 E_2&=2p-x+z-2y/3=-\gamma,\\
 E_3&=E_1+2p-x-1/2.
\end{split}
$$
La diferencia $E_3-E_1$ es $\le 3\gamma/2-1/2<0$. Al sustituir $y,z$ resulta
$$
 E_1+\gamma=6p-3x+4\gamma+(\tau-1)/3
         \le (17/2)\gamma+(6\gamma-1)/3=0.
$$
El peor caso es la aproximación a $-3\gamma/2$ desde arriba. No hay margen uniforme estricto en este último balance. Basta, por ejemplo, elegir $\xi$ y todas las pérdidas disponibles menores que $\epsilon/20$ y además suficientemente pequeñas frente a $\gamma$. Son a lo sumo tres factores de $\ell^\xi$ por término y una pérdida de [126], seguidos de la suma logarítmica. Se obtiene el módulo de la **diferencia de esperanzas** de [129, (1)], con constantes uniformes en la posición de $U$ y en la comparabilidad indicada.

## 4. Transferencia y centros

La versión indispensable es [128, §3, (5)]. La formulación inicial de [123, §1] tenía $\tau<3\alpha/2$ y otra elección de $M$. La versión de [128] admite $\tau=2\alpha<1$, este $R$ diádico y $M=\lceil\ell^{1+\tau}\rceil$ con la posición dada. Con $\rho=\gamma$ en [123, (1)] se tiene $\alpha/3=(\tau-\alpha)/3=\gamma$. El error de [123, (2)] en esa versión lleva exponente $11/6+2/63=235/126$, inferior a $2$ como requiere la absorción de los errores de calibración. Se aplica en particular a $\lambda=\ell$.

Por [114, §1], $g=a_0-v$ y $v_2=\kappa/\ell-b_P/\ell^{3/2}$. En una altura, $k a_0(t/k)=t+2\sqrt{tk}$ y la escala es $\sqrt\ell\,k^{1/3}$. Al sustituir $kg$ por $k(a_0-v_2)$ se obtienen los signos $+\kappa k/\ell-b_P k/\ell^{3/2}$ en el numerador. En [59, (1)] la diferencia del centro físico menos el centro propuesto es
$$
 K(v_2-v)(t-s)+(b_\ell-\beta)\tau_{\rm esp}(y-x),
 \qquad \beta=1+\ell^{-1/2}.
$$
[115, (2)] da $|b_\ell-\beta|=O(\ell^{-2})$ uniformemente en los apoyos. Al dividir por $\sigma\sim\sqrt\ell K^{1/3}$ sobre un compacto y usar $\tau_{\rm esp}\sim2\ell K^{2/3}$, los dos costos son
$$
 O_\epsilon(K^{2/3}\ell^{-149/63+\epsilon}),
 \qquad O(K^{1/3}\ell^{-3/2}).
$$
En la altura sólo se necesita el primero. Ambos tienden a cero para un grado fijo $\nu<149/42<9/2$, escogiendo la pérdida después del grado. Para aplicar [59] cuando el grado es menor que uno se lo puede mayorar allí por uno. Para potencias de tiempo, $a/(1-a)<149/42$ equivale a $a<149/191$ y permite un grado intermedio fijo. El borde no resulta de este argumento.

La perturbación de centros es determinista y uniforme sobre compactos, también en los vértices de una malla en un compacto algo ampliado. Así se conserva [59, (2)–(4) y §6] con los dos redondeos, la convergencia de los crudos en probabilidad en el acoplamiento y la convergencia en ley en la topología de uniformidad en compactos para las interpolaciones, con cero en vértices inadmisibles o no finitos. El encierro uniforme admite elecciones medibles de los perfiles entre semilla y plano dependientes de los relojes. En la altura se usa [59, (3)]. El centro físico conserva por [59] su alcance propio en todo $0<a<1$ fijo.

---

## Plan de mejora separado del dictamen

Son propuestas para desarrollar y someter a control independiente. Las cotas objetivo y los balances condicionales de este apartado no se incorporan a las conclusiones de [129].

### A. Trasladar cada incremento a su escala

La meta es reemplazar [123, (5)] por $C_\epsilon\ell^\epsilon q_R/s_M$ en el régimen de [128, §3]. Se mantendrían [128, (1)] y [20, (6)] a precio $q_R/s_R$ al volver a los costos en la raíz. Esto dejaría en [128, (5)] la ganancia objetivo $\min(\rho,\alpha/3)$ para cada $\tau>\alpha$ fijo.

1. Antes del cambio de raíz tomar $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$ con $0<\delta<\min(\alpha/2,\epsilon/10)$. Llamar $F_h(P)$ al residuo de [123, §3] para el bloque $P$ de altura $h$ con radio individual $h$. En la regularidad común, al dividir $U$ en bloques de $r$ filas se usaría la identidad
$$
 F_R(U)=\sum_{|Q|=r} F_r(Q)-
       \sum_{h=2r,4r,\ldots,R}
         \left[\sum_{|P|=h}X(P)+\sum_{i\in U}W_{i,h}\right].
$$
Aquí $X=D^\pi(P_L)+D^\pi(P_R)-D^\pi(P)$ con todas las visitas exigidas en cada bloque, y $W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}$ de [20, §3]. Hay que usar siempre la misma canónica madre y el mismo tope individual, con visita obligatoria y ambos anclajes conservados. Las excepciones por topes, inviabilidad y cortes no legibles se tratarían en ambas raíces como en [123, §3], con [06, (3)], [08, (2)] y [112, (2)].
2. Ensayar [12, (G)] con precios $q_r\ell^{-5/6}$ para las hojas por [10, (7), (11)], $1/(\ell s_h)$ para $W_{i,h}$ por [20, §3], y $q_h/s_h$ para $X$. Para el tercero interesa repetir sólo el argumento de [15, §2, (6)] en las bandas de $9h$ filas y los vértices de recorte de (TRm). Con $2r\le h\le R\le\ell^{3/2}$, [14, (7)] usaría $v_*=v_2$ y $B_u=\ell^\xi(1+\sqrt{q_u})$ por [06, (3)] y [10, (1)]. Verificar la suma de $B_u^2/s_u$ desde $\ell$ hasta $h$, de orden $\ell^{2\xi}q_h/s_h$, y la absorción de $\ell^{-1+\zeta}$ y $q_\ell/s_\ell$. Para (TRm) usar la lectura de [15, §2] en las $3h$ filas interiores, por ejemplo con tope polinómico y cero en cortes ausentes o inviabilidad. La hipótesis inicial de altura grande del teorema de [15] impide citarlo sin hacer esta verificación local.
3. En cada raíz usar [12, (2)] con test uno y retardo de una fracción suficientemente pequeña de esa altura madre. Asegurar regla y horizonte comunes para las dos aplicaciones de cada puntaje, a la misma pendiente. A cada altura los errores de los dos tipos de incrementos se sumarían, salvo pérdidas, como
$$
 \frac Rh\,\frac{q_h}{s_h}\frac{s_h}{s_M}
   +R\,\frac{1}{\ell s_h}\frac{s_h}{s_M}
     =2q_R/s_M .
$$
El término de hojas costaría $q_R\ell^{-5/6}s_r/s_M\lesssim \ell^{\delta/3}q_R/s_M$. Verificar la uniformidad para la raíz auxiliar de $\lceil\ell^{120}\rceil$ filas, absorber las pérdidas y la suma logarítmica antes de continuar [123, §§3–4].

### B. Recuperar dos factores de tamaño en el error de los nodos malos

Para $-3\Gamma/2<x\le0$, donde $\Gamma$ denota una ganancia tentativa, se tiene $H\le\ell$. La meta en [126, (3)] para las tres interacciones sin visitas previas es cobrar por el error de [126, (6)] solamente
$$
 C_\epsilon\ell^\epsilon\frac{b^2}{s_m}
         q_H^2\left(\frac d{s_m}\right)^{\!j},
 \qquad j=1\ \text{con [119, (2)]},\quad
 j=4\ \text{si se acredita [130, (1)]}.                         \tag{P1}
$$
En esta escala intentar $a_i=e_i=0$, $b=B=\lceil\ell^\xi\rceil$ en [126, §4], pidiendo pérdidas menores que $\xi$ en [10, (1)]. El centro de cada cara sería de orden acotado y la cota inferior posterior automática. Se dejan sin cambio el término de correlación y el reemplazo de $\Psi_{j-1}$ por $\Psi_0$ en [126, §3]. Para evitar ambigüedad se usa $n$ como índice de nodo en lo que sigue.

**Condiciones necesarias que convendría conservar.** Sean $g=[C-C_{A_1}]_b$ y $h=[F-F_{B_1}]_b$ no negativos. Definir $Z_L(u)$ por la existencia de una cadena de déficit $\le u$ que en $f$ cruza en un $I_n$ de nodo malo de [125, §2] y tal que $g(t)>0$ para algún $t\in I_n$. Salvo el presupuesto global esta propiedad sólo lee la cara izquierda y la salida en $f$. Sea $Z_R$ la existencia de algún corte relevante de [126] en que $h>0$. Denotar por $\mathcal E_R$ la disjunción de [126, §2] en las $m$ filas posteriores.

* Para que un paso descartado importe se necesita $g(x_n)>0$, un corte relevante en $I_n$ y, en la regularidad, nodo malo pues $\psi=1$. Para que falle la coincidencia al final, revisar un intervalo con corte relevante. Con ambas puntas buenas se realiza el perfil correcto por [124, (6)]. Si $g$ es cero en ambas puntas y en todo corte relevante de ese intervalo, tampoco hay error. Si falla, un nodo malo adyacente cubre en su $I_n$ el intervalo y un punto con $g>0$.
* Toda variación de $\Phi$ requiere $\mathcal E_R$ por [126, §2] y también $Z_R$, pues si $h$ se anula en todos los cortes relevantes las dos optimizaciones de $\Phi$ coinciden. Esto sugiere acotar el error de [126, (6)] por $2b(1+N_*)$ en $Z_L(20b)\cap Z_R\cap\mathcal E_R$ y por cero fuera, salvo excepciones. $N_*$ es el número de $I_n$ con corte relevante, truncable a $\ell^{\epsilon'}$ por [119, (3)]. No se impondrían estas condiciones a los pesos de la fibra de [125].

**Remuestreo a una escala elegida según el déficit.** Sería útil justificar el siguiente procedimiento para las dos caras. En una banda privada determinista de $9r$ filas centrada en una fila $i$ con márgenes macroscópicos, sea $O_{i,r}(u)$ la existencia de una cadena de déficit $\le u$ tal que la canónica de la banda entre los cortes de esa cadena omite $i$. Supónganse $r\ge\ell^{c'}$, $M/r\ge\ell^{c'}$ y $u\le K s_r$, con $c'>0$ fijo y $K$ polilogarítmico. Para un número fijo de otras testigos de déficit $\le K s_r$ se querría ganar $C_\epsilon\ell^\epsilon/\ell$ por $O_{i,r}(u)$ conservando las condiciones exteriores de esas otras testigos, a déficit ampliado $K' s_r$.

1. Remuestrear las $9r$ filas con una copia independiente. En la ley conjunta usar [08, (2)] para todas las testigos originales y el óptimo nuevo. Sus duraciones privadas están en $9r\lambda+O_{\log}(w_r)$. Los dos libres de la banda a iguales extremos diferirían en $\le K's_r$ por [113, (1)] simultáneo mediante malla unitaria. Trasladar el óptimo nuevo al sistema antiguo y cada testigo antigua al nuevo, reoptimizando sólo dentro y conservando ambos cortes. Así se conservarían las propiedades exteriores y los cruces de la testigo de omisión pasarían a ser candidatos de déficit $\le K's_r$ en la **caja nueva**.
2. En la entrada de la banda en esa caja, usar [119, (3)] a ancho $w_r\ell^\delta$ con $\delta>0$ arbitrariamente pequeño según la separación de grados. El presupuesto dividido por la raíz del ancho es $\le K'\ell^{-\delta/2}$. Truncar el número de celdas a $\ell^\delta$ con error arbitrario, subdividir a ancho $w_r$ y por duración añadir $O_{\log}(1)$ celdas de salida por entrada fina. Hacer la selección enteramente con la copia nueva y los datos exteriores.
3. Retirar las condiciones de regularidad conjunta antes de condicionar a la caja nueva. La antigua banda es independiente de ésta. Sólo queda pedirle que en alguno de esos pares de celdas exista una canónica que omita $i$. Ensayar [08, (6)] con el intervalo unitario de filas. Si la implementación funciona, el costo por par sería $K/\ell$ y la lista pagaría $\ell^{2\delta}$ y logaritmos. Es importante que la prueba pida la canónica **privada** a extremos variables en las celdas, sin suponer canonicidad de la cadena global de déficit positivo.

**Primero la derecha.** En $Z_R$ concatenar un prefijo óptimo con un sufijo libre canónico en el corte pertinente. Este último tiene que omitir alguna fila $i\in B_1$. Por herencia, para $r_0=\lceil\ell^\delta\rceil$ y $\delta$ muy pequeño se tendría $O_{i,r_0}(20b)$. La banda privada queda a la derecha de $f+3m/4$. Por [08, §§2–3] en el tercio central de las $m$ filas de $\mathcal E_R$ se podría seleccionar entre $K$ fronteras deterministas una $k$ con dos cortes separados a distancia $\ge U=cw_m/\Lambda^3$, $\Lambda=\log(2+\ell)$. Llamar $T_k(v)$ a la existencia de tal separación a déficit $\le v$.

Aquí el remuestreo directo perdería el precio $b$ del casi empate. Antes intentar la amplificación de [01, §3], con $D=\sqrt\lambda$ y $n_0=\lceil\Lambda^{12}\rceil$ filas inmediatamente después de $k$. Para una celda $I$ de entrada de longitud $n_0\lambda$ usar $J_I$ de longitud $5n_0\lambda$. La otra cadena cruza esas filas fuera de $J_I$ pues $U\gg n_0\lambda$. En la representación por lista uniforme, revisar el crecimiento del óptimo restringido por más de $40b$ en $\lceil20n_0^3 b\rceil$ adiciones, frente al competidor exterior fijo. La multiplicidad inversa sería a lo sumo ese número para las $\lfloor D\rfloor$ imágenes con masas comparables. Los cortes se conservan, la banda privada permanece intacta y tampoco se toca el prefijo de $Z_L$. En la imagen requerir $O_{i,r_0}(2D)$, $T_k(2D)$ y $Z_L(2D)$. Para sumar sobre $I$ bastaría contar en la imagen las celdas de $k$ con déficit $\le2D$. Ensayar [119, (3)] con ancho $\lambda\ell^\delta$, truncar a $\ell^\delta$ y luego subdividir a $n_0\lambda$ con un factor $O(\ell^\delta)$.

El paso siguiente sería aplicar el remuestreo anterior a $O_{i,r_0}(2D)$ conservando $T_k$ y $Z_L$ con presupuesto $u_0=K s_{r_0}$. Luego [119, (1)] en $k$ conservaría $Z_L(u_0)$ por ser su propiedad legible hasta $f$. Los factores a buscar por fila, salvo pérdidas arbitrarias, son
$$
 \frac bD\cdot\frac1\ell\cdot\frac{u_0}{\sqrt U}
 \ \lesssim\ K\ell^{\delta/3}\frac b{\ell s_m}.
$$
Sumar sobre $i\in B_1$ y las fronteras. Se necesita $u_0/\sqrt U$ pequeño como potencia y $u_0\ll d$, ambos compatibles con los balances de abajo. Nunca se conservaría un ensayo crudo de omisión al modificar el perfil de esa misma cara en [119].

**Después la izquierda.** En $Z_L(u_0)$ el punto $t$ con $g(t)>0$ está a distancia $\le2d^2$ de una salida casi óptima. Comprobar con [07, (MC3)] la cancelación de las pendientes para obtener $C(t)+F(t)\ge L-Kd$. Completando la canónica de $C(t)$ se obtendría $O_{i,r_1}(Kd)$ para alguna $i\in A_1$, ahora con $r_1=\lceil(d/\sqrt\ell)^3\rceil$, $s_{r_1}\asymp d$. Se busca $r_1/m$ pequeño como potencia. Así la banda queda antes de $f-m/2$. Por la falla de nodo, repetir la duplicación y el argumento de [126, (5)] para otras dos cadenas de déficit $\le Kd$, disjuntas en las $m$ últimas filas antes de $f$, con el mismo corte de salida. Esta salida puede diferir de $t$. El presupuesto ampliado en $Z_L(u_0)$ se absorbe por $u_0\ll d$.

Remuestrear la banda de $i$ conservando disjunción y salida común al menos en las últimas $\lfloor m/2\rfloor$ filas. Aquí se pagaría $1/\ell$ por $i$ y después $(d/s_m)^j$ por el par en la ley restaurada. Para $j=1$ la entrada propuesta es [119, (2)] sin test. Para $j=4$ habría que acreditar [130, (1)] en esa ley. La suma sobre $i\in A_1$ daría el segundo $q_H$ buscado en (P1). Los dos remuestreos se harían en secuencia y se aplicaría la estimación de la izquierda sólo después de volver a una ley original. No se postula independencia de las dos omisiones.

### C. Comprobaciones de potencias para orientar el plan

Conviene intentar una mejora elemental de [128, (4)] en los tres términos de [129]. Allí $|B_1|\asymp H$. En la prueba por filas el retardo podría elegirse proporcional a la distancia real de cada fila a $f$. El radio corto fijo seguiría siendo admisible pues todas las distancias son $\ge m$ y $\le H$. La suma de $u^{-1/3}$ para $u\le H$ es $O(H^{2/3})$. De ahí la meta $\mathcal D\lesssim\ell^\epsilon q_H H^{-1/3}$. Si se desarrollase una versión por fila de potencia $2/3$, interesaría análogamente $q_H H^{-2/3}$. Para esta última hay que revisar aparte los errores locales de [128, §2], en particular $s_n^{-1}$ y $\ell^{-5/6}$, que pueden exceder $H^{-2/3}$.

Supónganse sólo para el balance A, (P1) para $x\le0$, [126, (3)] con la correspondiente potencia $j$ de $d/s_m$ para $x>0$ y $\mathcal D\lesssim\ell^\epsilon q_H H^{-\nu_0}$. Tomar $0<\Gamma<1/6$, $\alpha=3\Gamma$, $\tau=3\Gamma+\theta$ con $\theta>0$ fijo pequeño. En [127] elegir $\zeta<1/2-3\Gamma$ y la potencia de separación menor que $1/6-\Gamma$. Dejar la esquina como en [129] con $\Gamma$ en lugar de $\gamma$. En el resto intentar
$$
 y=\tfrac35(x-p-\Gamma),\qquad
 d=s_m\ell^{-a_d},\qquad
 a_d=\frac{\Gamma+\min(x,0)-y/3}{j}+\theta .
$$
El numerador antes de dividir por $j$ se anula en $x=-3\Gamma/2$ y es positivo a la derecha hasta $3\Gamma$. El suplemento $\theta$ permitiría exigir separación de potencia incluso junto al umbral. En las unidades de [129, §3] la cuenta condicional sería
$$
 \begin{split}
 E_1&=p-\nu_0(1+x)+\tau/3-2y/3+2a_d,\\
 E_2&=-\Gamma-j\theta,\\
 E_3&=3p-x-5/6+\tau/3-y+2a_d .
 \end{split}
$$
En particular, si se usan $j=4$ y $\nu_0=1/3$, el máximo de $E_1+\Gamma$ sería $7\Gamma/2-1/3+7\theta/3$. Si se usa sólo la distancia mínima $m$ en vez de $H$, hay que añadir $(x-y)/3$ antes de maximizar, con lo que el máximo sería $73\Gamma/20-1/3+7\theta/3$. Esto sugiere explorar respectivamente $\Gamma<2/21$ o $\Gamma<20/219$.

Con $j=4$ y la estimación hipotética de potencia $\nu_0=2/3$, los máximos de $E_1+\Gamma$ y $E_3+\Gamma$ serían a lo sumo $4\Gamma-2/3+7\theta/3$ y $5\Gamma-5/6+7\theta/3$. Incluso si se mantuviese sólo $m^{-2/3}$, al reemplazar $x$ por $y$ en el factor de correlación el máximo del primero se conserva en el extremo negativo $x=-3\Gamma/2$. Esta última opción permitiría absorber el costo relativo $\ell^{-5/6}$ de [128, (3)], pues $1+y\le1+3\Gamma/10<5/4$. Seguiría pendiente la mejora de la parte individual. Para estos cálculos se tomaría primero $\Gamma$ estrictamente por debajo del valor sugerido, luego $\theta$ y finalmente las pérdidas auxiliares. No se ha demostrado aquí esa correlación ni se da por verificada ninguna extensión del exponente de [129].
