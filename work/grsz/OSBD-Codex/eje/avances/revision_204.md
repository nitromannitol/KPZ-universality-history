# Revisión adversarial de [204] · Ventanas del paisaje y ausencia de brazos

**14 de diciembre de 2026. Dictamen favorable.** Revisé [204](204_ventanas_del_paisaje_y_ausencia_de_brazos.md), versión f115984f6044, con [203, (1)](203_cadenas_disjuntas_entre_ventanas_desiguales.md) y [194, (1)](194_curvas_disjuntas_casi_optimas_en_dos_ventanas.md) como entradas. Se sostienen (1)–(3) y las deducciones de §4. La pérdida logarítmica desaparece en (2) para las dos ventanas puntuales, también si se permiten contactos en ambas puntas. Las citas históricas quedan fuera de las hipótesis.

## 1. Cambio de unidades y sucesos

Para los centros deterministas $x,y$ en tiempos $s,t$, en [166, (1) y §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md) se toman $(H,s,x,y-x)$. El cambio desde la carta normalizada es
$$
        (X,u)\longmapsto(x+H^{2/3}X+(y-x)u,\ s+Hu).
$$
Las correcciones del valor se suman por telescopado en cada partición. Por ello cada déficit entre sus propias puntas se divide por $H^{1/3}$ y las separaciones al mismo tiempo se dividen por $H^{2/3}$. Se preservan la disjunción y los contactos. Esto da constantes independientes de la posición, inclinación y duración originales.

En parámetros relativos en $[0,1]$ el déficit es el supremo de las pérdidas en particiones racionales por continuidad. Las restricciones de disjunción en el interior son las de mínimo de distancia positivo en $[1/j,1-1/j]$ para todo $j\ge3$ y cada par de curvas. Para un punto común de partida con separación hasta el tiempo final inclusive se usa $[1/j,1]$. Son condiciones borelianas en los datos y curvas antes de proyectar. Esto justifica la medibilidad en la completación también para el suceso de que $S_{k,B}(b)$ toque un rectángulo fijo, permitiendo que el punto inicial sea variable.

## 2. Paso desde las palabras con extremos elegidos

Para un compacto de posiciones $[-M_0,M_0]$ fijo, la ventana física es $[-M_0w,n\ell+M_0w]$. La duración por fila de la partición igual es $\ell(1+O(M_0 n^{-1/3}))$. Por el argumento de [194, §2], en las $n$ filas todo intervalo de longitud $c\log n$ contiene una marca y cada intervalo de longitud $\le Cn\log n$ contiene $O_C(n\log n)$ marcas, con probabilidad tendiente a uno. En efecto se redondea a intervalos enteros interiores y exteriores respectivamente, y aun la unión por pares de enteros y filas tiene tamaño $O_{M_0}(n^{163})$.

Mezclar los cortes de un libre con la partición igual con peso $4c\log n/\ell$ da intervalos de longitud al menos $2c\log n$ y desplaza los cortes a lo sumo $8cn\log n$. Se permiten filas vacías en la partición original. Tomando las marcas interiores se visita cada fila y sólo se pierden marcas en los dos bordes de cada tramo. Así, uniformemente en las puntas, la diferencia entre los máximos libre y de visitas cerradas está entre cero y $O(n^2\log n)=o(S)$, pues $S=n^{121/3}$. Esta modificación se aplica a los máximos escalares. No se requiere que preserve la disjunción de una familia.

Para las curvas disjuntas en el cerrado se toma un mismo paisaje a lo largo de la sucesión por [87, §1](87_tasa_del_campo_en_un_dominio_creciente.md). Se extrae con fallos sumables en la comparación anterior y en [185, (2)](185_aproximacion_bilateral_de_las_curvas_por_accion.md). Una realización favorable con curvas testigo tiene una separación mínima positiva entre ellas. Cada déficit $a_i$ es no negativo, así que $a_i\le a\le1/2$ en el uso para (1). Se puede usar $D=1$ y recuperar todas las curvas con error uniforme $o(1)$ en sus posiciones y déficit en visitas $\le a_i+O(R^{-3})$ en unidades de $S$.

En estas visitas la abscisa del corte de fila $r$ es $r/n$ en todas las cadenas y no hay corrección afín. Por [184, (4) y §4](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md), una marca en esa fila tiene posición a distancia $O(\log^{2/3}(2+R)R^{-1/2}+\ell/w)=o(1)$ de su corte final. Una coincidencia de marcas obligaría a que las dos curvas distaran $o(1)$ en el mismo tiempo $r/n$. Por ello las cadenas son eventualmente disjuntas. Su pérdida total frente a sus propios libres es $\le(a+o(1))S$.

Los centros físicos se separan exactamente por $n\ell$. Como $w=2W$, las longitudes son $4eW$ y $4fW$. Para $\alpha>0$ fijo, $L=\log(2/\alpha)$ grande y $n$ suficientemente grande, [203] admite $\lambda=n^{80}$, $A\ge80$ fijo, $\log n\ge L^{14}$, parámetro ancho $F$ y pérdida $L^A\alpha S$. Se permiten los dos órdenes de las ventanas y los extremos cerrados. La inclusión en el límite inferior de estos sucesos sobre la extracción basta por Fatou. No hay selección condicional de los relojes a partir del paisaje. Si $L$ queda acotado, $\alpha^m F^{(k^2-1-m)/2}\ge\alpha^{k^2-1}$ está separado de cero y basta ajustar la constante.

## 3. Contactos en las dos puntas

Fijados $\xi>0$ y una sucesión determinista $u\downarrow0$, cada familia testigo restringida a $[s+u,t-u]$ es disjunta en el cerrado y eventualmente tiene las puntas en las ventanas ampliadas. Por [188, §2](188_cubrimiento_por_coeficientes_de_las_curvas.md) cada pérdida local se acota por la global, incluso con puntas elegidas. Definiendo $q=H/(H-2u)$, los parámetros nuevos son
$$
            e'=(e+\xi)q^{2/3},\qquad f'=(f+\xi)q^{2/3},
            \qquad a'=a q^{1/3}.
$$
Para $0<\alpha<1/2$ se puede elegir $\xi$ pequeño y luego $u$ pequeño. Si $1<f'\le2$, se usa en [203] el parámetro ancho uno, pues $4f'W\le8W$ se absorbe en $L^A W$ con el nuevo logaritmo. Esto equivale a tomar $\min(1,\max(f',\alpha'^2))$. Se usa la cota trivial cerca de $\alpha=1/2$.

Para (2) se agrandan ambas ventanas al radio mayor y se aplica [194, (1)] en el cerrado, con la cota trivial cerca de $f=1$. Se toma primero el límite en $u$ y después en $\xi$. En particular, si $e=f=0$, el término $\sqrt{f'\log(2/f')}$ desaparece y queda $C_k a^{k^2-1}$. Para $\alpha=0$ también basta aumentar $a$ en (1) y dejarlo bajar a cero, pues $m>0$. Nunca se exige una separación positiva uniforme al retirar cada vez menos tiempo.

## 4. Rectángulos, horizontes y logaritmos

Se puede tomar $d^3\le1/(8B)$. Hacia adelante los cortes de §3 tienen distancia al origen entre $d^3$ y $2d^3$ para el cercano y entre $1/(2B)-d^3$ y $1/(2B)$ para el lejano. Hacia atrás sirven $v-d^3$ y $v+d^3-1/(2B)$ respectivamente. La duración entre ambos pertenece a $[1/(4B),1/(2B)]$. En [183, (4), (6)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) basta usar el compacto $\mathcal D_{B+1}$ para incluir el horizonte original de longitud $1/B$ aun cuando $|s|=B$.

Con $L=\log(2/d)$, la cola de [183, (2)] permite pedir $M\le C_kL^{2/3}$ salvo fallo $O_k(d^{m+1})$. En el corte cercano, $\sqrt b\sqrt{2d^3}=O(d^2)$ y el término restante del módulo es $O_{k,B}(L^{1/3}d^2 L^{1/3})$. Se añade la anchura $d^2$ del rectángulo. En el corte lejano basta la cota $O_{k,B}(1+M+\sqrt b)$. Se han obtenido ventanas deterministas, y el control probabilístico de su evento se hace sin condicionar a la cota de $M$.

En las nuevas unidades se prueba directamente con [203] a $\alpha=d$ y $f=1$. Las longitudes físicas son a lo sumo $C_{k,B}d^2 L^{2/3}W$ y $C_{k,B}L^{2/3}W$, y el déficit recuperado es $\le(C_Bd+o(1))S$. El exponente $A$ puede fijarse independientemente de $d$. Para cada $d$ se lleva primero $n$ a infinito con el compacto correspondiente, aunque ese compacto crezca al disminuir $d$. De esa manera los factores del acoplamiento desaparecen. Se obtiene (3) y para los $d$ separados de cero basta aumentar $C_{k,B}$.

## 5. Cubrimientos

En cada escala diádica se esperan $O_{k,B}(d^{m-5}\log^C(2/d))$ rectángulos que tocan el conjunto de centros. Multiplicar por $(2d)^\beta$ da una serie sumable para $\beta>5-m$. Para $k=4$ ya es sumable la cuenta porque $m=6$. En tiempo determinista fijo se esperan $O_{k,B}(d^{m-2}\log^C(2/d))$ rectángulos y el diámetro espacial es $d^2$, dando el umbral $\beta>1/2$ para $k=2$ y cuenta sumable para $k=3$. La sumabilidad en esperanza implica sumabilidad casi segura. En los casos de cuenta sumable eventualmente no hay rectángulos ocupados.

Toda estrella genuina se restringe a algún horizonte $1/B$ con $B$ entero, por continuidad, finitud de la familia y déficit local cero. Bastan uniones numerables en $B$, exponentes racionales y las dos orientaciones. El resultado sobre una recta de tiempo fijo es para cada tiempo determinista por separado.
