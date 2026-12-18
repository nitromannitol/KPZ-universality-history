# Revisión adversarial de [189] · Variación de las curvas al cambiar el déficit

**13 de diciembre de 2026. Dictamen favorable a (1), (2) y §6.** Revisé [189](189_variacion_de_las_curvas_al_cambiar_el_deficit.md), versión d0a56cad2d25, con [183, §2](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), [186, §§1–2](186_inclinaciones_y_diametro_de_incrementos.md) y [188, (1)](188_cubrimiento_por_coeficientes_de_las_curvas.md). Las constantes son uniformes para puntas y umbrales deterministas en los dominios indicados, con $m\ge1$ determinista en (2). Conviene precisar la remisión a [186, (4)] y corregir la comparación informal de las dos tasas. Ninguna de esas precisiones afecta las cotas ni el argumento de los saltos.

## 1. Proyecciones, pruebas y medibilidad

Una lista centrada $\xi$ en la malla de nivel $J$ tiene suma de pesos $F(\xi)-(y-x)^2/(t-s)$, por la cancelación del término mixto de la energía en [186, §1]. Por [183, §2], al unir los nodos por geodésicas se obtiene una curva cuyo déficit es exactamente $\max F-F(\xi)$. En sentido recíproco la suma en la malla es al menos la acción de la curva. La igualdad de la proyección con $A(q)$ vale en el mismo evento para todos los niveles y umbrales, incluso cero.

Sea $D_J$ la distancia de Hausdorff proyectada. Las familias están anidadas y son compactas no vacías. Olvidar nodos es una contracción sobreyectiva en las dos familias, por lo que $D_J$ crece hasta un límite acotado por la distancia total. Fijada una curva de la familia mayor, tomemos en la menor curvas con error proyectado mínimo en cada nivel. Una subsucesión converge uniformemente por compacidad. En cada tiempo diádico relativo, el error de su límite es a lo sumo $\lim_J D_J$, pues ese tiempo aparece en todos los niveles suficientemente altos. Por continuidad y luego supremo sobre la curva inicial, se obtiene la igualdad. Con desigualdad estricta, $E=\bigcup_J\{D_J>r\}$ es unión creciente. Se pueden pasar las cotas en probabilidad sin costo por $J$.

Si una lista está a distancia $>r$ de $A(q-\delta)$, difiere en algún nodo interior por más de $r$ de un máximo cualquiera. Sus aproximantes diádicos izquierdos desde el nivel cero recorren a lo sumo un enlace por nivel. Al telescopar la diferencia de las listas se obtiene (3) para alguna prueba, tomando $0<c_*<6/\pi^2$. Esto funciona también para $\delta=q$.

Para una prueba fija sea $v$ su representante en el producto de $Q$. Con $p_\theta=\theta v/2$,
$$
 F_\theta(\eta+p_\theta)=P(\eta+p_\theta)-Q(\eta)+\theta^2 Q(v)/4.
$$
La estacionariedad como proceso de [186, §1] se aplica en la malla completa. Se obtiene la ley conjunta de los tres conjuntos de nivel $q,q-\delta,0$ por traslación común en $+p_\theta$. La distancia y la diferencia de los valores de $\lambda$ son invariantes. Para un evento con la restricción adicional $\xi\in U$ en inclinación cero hay que trasladar también $U$ en $+p_\theta$.

A $J$ fijo la energía controla $\|\xi\|_\infty^2/(t-s)$ y el crecimiento de $P$ es subcuadrático por [183, (2)]. Hay coercividad uniforme en $|\theta|\le1$ para cada muestra. El máximo $N$ es continuo en el parámetro y medible por supremo racional. La separación estricta equivale a
$$
     \max_{\|w\|_\infty\le r} F_\theta(\xi+w)<N(\theta)-q+\delta
$$
por compacidad de la bola y del conjunto de nivel. El máximo de la izquierda es continuo en centro y parámetro y medible por evaluación densa. Para la existencia de ambos testigos basta agotar por cajas compactas y exigir margen $\ge1/k$ en cada condición estricta, tomando la unión sobre $k$. En cada caja se minimiza una suma de partes positivas de violaciones continuas. El mínimo se calcula en un conjunto numerable denso y el valor cero equivale a factibilidad. Esto incluye la pertenencia a bolas cerradas fijas o trasladadas en $p_\theta$. Queda justificada la integración en muestra e inclinación.

## 2. Longitud por celda

Una celda $U$ debe permanecer fija para todas las inclinaciones de la misma prueba en una muestra. Si contiene un testigo en $\theta$, su diámetro $\le r$ excluye todo punto de $A_\theta(q-\delta)$. Luego $q-\delta\le G_U(\theta)\le q$. Basta la desigualdad débil de la izquierda aunque el supremo en $U$ no se alcance.

Para $\theta'>\theta$, usando un máximo $\xi^*$ de $F_\theta$,
$$
 G_U(\theta')-G_U(\theta)
 \ge(\theta'-\theta)\big(\lambda(\xi^*)-\sup_U\lambda\big).
$$
En el signo positivo de la separación, el paréntesis supera $b_n/2$ por la oscilación en la celda. Para $\theta'<\theta$ se usa $\inf_U\lambda$ en el mismo cálculo y el signo negativo de la separación da crecimiento al menos $(\theta-\theta')b_n/2$. Entre dos inclinaciones del primer tipo se aplica la comparación desde la menor, y entre dos del segundo tipo desde la mayor. Cada conjunto tiene diámetro a lo sumo $2\delta/b_n$ en la recta. La suma de sus longitudes exteriores es a lo sumo $4\delta/b_n$, aun si cambian los máximos o los testigos y aunque los conjuntos sean disconexos.

## 3. Cota de las listas y número de pruebas

En toda la comparación con $|\theta|\le1$, el déficit original satisface
$$
 d\le D+\theta(\lambda(\xi)-\lambda(\xi^0))
   \le D+C_B(1+M+\sqrt d)
$$
por [183, (4)] aplicada a la lista y a un máximo original. Se absorbe $C_B\sqrt d$ y se obtiene $d\le A m$ para $M\le m$, con $A$ fijo según $B,D$. Incluye a los máximos inclinados. Para $h=(t-s)2^{-n}$ usamos directamente [183, (6)] en las curvas completadas. Tras descontar la recta,
$$
 |\lambda(\xi)|/\sqrt h
 \le C_B\left(\sqrt h+\sqrt d+
  \sqrt M\,h^{1/6}\log^{1/3}\big(C_B(2+M+\sqrt d)/h\big)\right)\le C_{B,D}m .
$$
Se separan $\log(C_B/h)$ y $\log(2+M+\sqrt d)$ y se usa $0<h\le2B$. La remisión alternativa a [186, (4)] requiere cuidado porque allí $|\theta|\le2/\sqrt h$, intervalo que para $h>4$ no contiene todo $[-1,1]$. La vía de [183, (6)] ya indicada en [189] cubre todo el rango. Para $h>4$ basta incluso [183, (4)].

Por (3) se requiere $2^{n/2}\le C m n^2/r$. Como $n^2\le C_0 2^{n/4}$ se obtiene $2^n\le C'(m/r)^4$. Sumando las cantidades de enlaces de todos esos niveles se mantiene esa cota salvo constante. Además $n\le C\log(2m/r)$.

El cubrimiento de [188, (1)] se aplica al déficit original $\le A m$. La suma de los déficits locales de cada nivel es a lo sumo $A m$ por aditividad de la acción y composición. En el conteo de [188, §3], con $N\asymp N_*(m,r)$, esto deja cotas de norma uno $C N 2^{k/4}$ en dimensión $N2^{-k}$ para niveles gruesos y $C N2^{-k/2}$ en dimensión $N2^k$ para niveles finos. En estos últimos se usa que la segunda parte de [188, (2)] es a lo sumo un cuarto del paso de redondeo, por lo que el déficit local controla cada coeficiente no nulo. Los logaritmos de los recuentos suman $O(N)$. Los centros son deterministas, y evaluarlos y quitar la recta preserva el radio en norma del máximo. Para $c=4,8$, $N_*(m,r/c)\le C_c N_*(m,r)$. No aparece dependencia en $J$.

En cada bola de radio $r/4$ la imagen por $\lambda$ tiene diámetro $\le r$, por su constante de Lipschitz dos. Bastan $O(1+r/b_n)$ franjas de ancho $b_n/2$. Las intersecciones tienen las dos propiedades de §2. El número de pruebas, el de franjas y el factor $1/b_n$ aportan sólo factores polinómicos en $m/r$, absorbibles porque $\log(2m/r)\le C N_*(m,r)$.

## 4. Dos promedios distintos

Para (1), si $T_\lambda(\theta)$ es el evento de testigos sin restricción adicional, la unión y la identidad de ley para cada $\theta$ dan
$$
 \Pr(D_J>r)\le \tfrac12\,\mathbb E
     \sum_\lambda\int_{-1}^1 {\bf1}_{T_\lambda(\theta)}\,d\theta .
$$
En esta suma se incluyen inicialmente todas las pruebas hasta $J$. El truncamiento de niveles y las celdas con $m=\lceil M\rceil$ se usan después, para acotar en cada muestra la suma de las integrales en $\theta$. La cota por longitudes exteriores es suficiente. Se obtiene (4) sin suponer invariancia condicional dada $M$.

Para $m\le r^{-4}$, Young y $\log(2m/r)\le5\log(2/r)$ dan
$$
 C N_*(m,r)\le\eta m^{3/2}+C_\eta r^{-3}\log(2/r).
$$
Para $m>r^{-4}$ se tiene $r^{-1}<m^{1/4}$ y $N_*(m,r)\le C m^{9/8}\sqrt{\log(2m)}=o(m^{3/2})$ cuando $m\to\infty$, uniformemente en ese rango. Se puede pagar $\eta m^{3/2}+C_\eta$ también tras multiplicar por la constante fija. Como $\lceil M\rceil\le2M$, se elige $\eta$ con $2^{3/2}\eta$ menor que la constante exponencial de la cola de [183, (2)]. Esto prueba (1).

Para (2), con $m$ determinista, primero se paga $\Pr(M>m)$ una sola vez y se restringen las búsquedas en inclinación cero a los niveles indicados y a la unión determinista $U_m$ de bolas de radio $r/8$. Se quita $M\le m$ antes del cambio de ley. Para cada prueba se promedia ahora el evento de testigos con $\xi\in U_m+p_\theta$. Por Cauchy en el intervalo y su complemento, $Q(v)=h(1-h/(t-s))$ incluso en la malla fina, pues se puede realizar la igualdad con pendientes constantes en cada parte. Así $\|v\|_\infty\le\sqrt{(t-s)Q(v)}\le2B$. El segmento de vectores $p_\theta$ admite una red de radio $r/8$ con $O_B(1/r)$ elementos. Sumando esos vectores a los centros originales y ampliando el radio a $r/4$ se obtiene un conjunto fijo para todo el promedio. La cota de longitud por celda vuelve a ser aplicable, sin condición sobre $M$. Se recupera (4) con ese $m$, lo que da (2).

## 5. Saltos y alcance

Por compacidad y anidamiento, en un intervalo acotado de umbrales el límite por la derecha es la intersección superior, igual a $\mathcal C_z(q)$, y el de la izquierda es la clausura de la unión inferior. Hay salto si y sólo si alguna curva de déficit exactamente $q$ tiene una bola abierta que excluye todas las curvas de déficit menor. Ésta es la condición de mínimo local no estricto entre curvas con las puntas prescritas.

Si $q_i-\delta_i<q<q_i$, se tiene
$$
 \mathcal C_z(q_i-\delta_i)\subseteq\mathcal C_z(q-)
 \subseteq\mathcal C_z(q)\subseteq\mathcal C_z(q_i).
$$
Por ello un salto $>r$ en ese intervalo implica $E(q_i,\delta_i,r)$. Para la parte de un nulo prefijado en $[1/j,j]$ se usa $D=j+1$ en (1). El costo se acota por una constante fija por la suma de longitudes del cubrimiento, arbitrariamente pequeña. Esto da probabilidad exterior cero incluso si el nulo no es boreliano. La unión numerable en $j$ y $r$ racional positivo $\le1$ agota todos los saltos positivos en ese conjunto. Tomando como conjunto nulo un solo nivel se obtiene la afirmación puntual. El evento de probabilidad uno puede depender del conjunto nulo y del par de puntas.

## 6. Precisión sobre la comparación después de (2)

La frase sobre una mejora cuando la precisión aumenta lentamente puede inducir a una comparación falsa. Sea $L=\log(1/\delta)$. Con $r=L^{-1/4}$ y $U=r^{-3}\log(2/r)=o(L)$, la derecha de (1) es $\exp(-L+O(U))$. Para que el primer término de (2) sea tan pequeño se necesitaría $m^{3/2}\ge cL$. Entonces $N_*(m,r)\ge c'\sqrt{LU}\gg U$ y el segundo término supera la derecha de (1) para $L$ grande.

Sugiero especificar un régimen donde la ventaja sí se verifica. Con $r=L^{-1/2}$ y $m=\log L$ se tiene $N_*(m,r)=O(L^{3/4}(\log L)^{5/4})=o(L)$. La cota (2) tiende a cero en este ejemplo y (1) resulta trivial.
