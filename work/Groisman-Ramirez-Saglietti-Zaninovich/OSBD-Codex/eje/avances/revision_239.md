# Revisión adversarial de [239] · Presencia y colas relativas

**14 de diciembre de 2026. Dictamen favorable a (1)–(3).** Revisé [239](239_presencia_y_colas_relativas_en_los_dos_cortes.md), versión 2c302b38d07cea4f. Tomé por lemas [237, (2)](237_ley_relativa_de_un_bloque_ocupado.md), 9d9cb4568350f8f5, y [238, (1)](238_transporte_relativo_desde_un_corte_comun.md), 238d6d23b52ede92, con dictámenes separados favorables para esas versiones en [revisión de 237](revision_237.md) y [revisión de 238](revision_238.md). No encontré una brecha. La potencia común puede elegirse en función de $\nu$ solamente. La constante y el umbral admiten dependencia en $A$ fijo. Los resultados son uniformes para los parámetros deterministas admitidos.

## 1. Dos testigos sobre una misma realización

Con las convenciones de [219, §1](219_soportes_y_cuatro_esperas.md), 60afbb69e4a05e5a, $h^-$ tiene pendiente $r$ y $h^+$ pendiente $r+\delta$. La diferencia $Z$ es no decreciente en el sitio y no creciente en el tiempo. Así $E$ mide presencia en $(0,n]$ y $F$ mide al menos un pago positivo en la columna $n$ durante $(0,u]$. El ancla se conserva al comparar niveles. La columna de $F$ sólo se traslada al calcular su probabilidad marginal.

Pongo $\epsilon_0=\min(\epsilon,1/12)$, $a=n^{2/3+\epsilon_0/4}$ y $j=\lceil 2a+2\rceil$. Para $n$ grande $j<n/2$. En [238] basta la caja con $B=2$, porque $u/\ell<n+1\le2n$. Las desigualdades deterministas
$$
 -j+a\le n-u/\ell,\qquad n-u/\ell+a\le j
$$
dan el encierro requerido. Si $D$ es el fallo de ese encierro, [238, (1)] con las parejas de $E$ y $F$ por separado da
$$
 \Pr(D\cap(E\cup F))\le \Pr(D\cap E)+\Pr(D\cap F)
    \le C_p\sqrt{n/N}\,n^{-p}.
$$
El fallo $D$ es el mismo suceso observable aunque los sucesos auxiliares de las dos aplicaciones del lema difieran. Se usa aquí su extensión explícita a $N<n\le AN$. No hace falta que $F$ implique una presencia espacial prefijada antes de aplicar el lema.

Fuera de $D$, ambos sucesos contienen $\{Z_n(0)>Z_j(0)\}$ y están contenidos en $\{Z_n(0)>Z_{-j}(0)\}$, entendiendo las inclusiones restringidas al éxito. Los dos comparadores son anidados en todo el espacio muestral. Por eso el costo restante es a lo sumo la diferencia de sus probabilidades incondicionales. Por traslación espacial, concavidad en [230, §2](230_retornos_y_momentos_de_palm.md), 7bcdb99df5d1d878, y [227, (1)](227_bloque_corto_en_el_eje.md),
$$
 p_{n+j}-p_{n-j}
 \le \frac{2j}{n-j}p_{n-j}
 \le C\sqrt{n/N}\,n^{-1/3+\epsilon_0/4}.
$$
El último paso sólo exige el mayorante $C\sqrt{(n-j)/N}$, válido incluso si $n-j>N$. Basta $p=1$ en el costo de $D$.

En [230, (4)] se evalúan las longitudes $n$ y $u$ en escalas $N$ y $H$. Como $n/N\le u/H<2n/N$ y $n/N\le A$, ambas probabilidades están entre $c_A\sqrt{n/N}$ y $C\sqrt{n/N}$. Esto da (1) para $n$ acotado ajustando la constante. En la convención de supremo sobre sucesos la distancia de variación total de los dos condicionamientos sobre la realización completa es
$$
 1-\frac{\Pr(E\cap F)}{\max(\Pr(E),\Pr(F))}
 \le \frac{\Pr(E\triangle F)}{\max(\Pr(E),\Pr(F))}.
$$
La identidad usa las dos densidades respecto de la misma ley ordinaria. Se conserva la posición de todos los relojes al hacer esta comparación.

## 2. Presencia a ambos lados de la escala $N$

Para $m$ entero en $[1,N]$ el suceso de [237, (2)] es el mismo de [239], pues el centrado por el punto medio se cancela en la diferencia y la escala es positiva. Para $N<m\le(A+1)N$ entero, $D_m=\sqrt{\ell m/2}$ da
$$
 r_{-\sqrt{m/N}}=r+\frac{2D_m}{m}\sqrt{m/N}=r+\delta,\qquad r_0=r .
$$
En [222, (2)](222_atomo_con_tasa.md), 6e2e5492bab73e25, el bloque $[0,1]$ corresponde a los gradientes $1,\dots,m$. Su igualdad equivale a masa nula por el orden de todos los sumandos. El argumento de $S_*$ es $m/N$. Para $\ell$ suficientemente grande, $m\le\ell^{\nu+1}$ y los índices de módulo $\le\sqrt{A+1}$ están en la ventana de [222] porque $m>N\to\infty$. Su error absoluto $O(m^{-4\gamma_{\nu+1}})$ está dominado por el mismo error multiplicado por $\sqrt{m/N}$ en este rango. Así se cruza $N$ aunque sea no entero.

Por [219, §3], $B(x)=\mathbb E\min(1,x/V^2)$, donde $V$ es normal estándar. Para $x>0$ el cociente incremental local está dominado por $2/x$ y $V^2$ no tiene átomo en $x$. La densidad de $V^2$ da
$$
 B'(x)=\mathbb E\big[(V^2)^{-1}\mathbf1_{\{V^2>x\}}\big]=\Pi(x),
 \qquad B''(x)=-\frac{e^{-x/2}}{\sqrt{2\pi}\,x^{3/2}} .
$$
Para $m\ge1$ real valen $m/2\le\lfloor m\rfloor\le\lceil m\rceil\le 2m$. Los errores enteros de los dos vecinos tienen por tanto el orden indicado en $m$. Intercalar $P(m)$ entre sus valores vecinos sólo añade la oscilación de $B$ entre $\lfloor m\rfloor/N$ y $\lceil m\rceil/N$, a lo sumo $C/\sqrt{mN}$ por la cota de $\Pi$. La oscilación de la propia función espacial $P$ entre enteros vecinos es de ese orden por [230, (1)] y su interpolación lineal. Para tiempo se toma $u=\ell m$ y se compara con el entero inferior por (1). Por traslación la probabilidad de $F$ es $P_t(\ell m)$, donde el subíndice indica la versión temporal de $P$. Se usa el mismo costo de desplazar el argumento de $B$.

Si $e_{237}$ es el exponente del lema espacial y $\gamma_{\nu+1}$ el de [222] al grado ampliado, puede tomarse
$$
 \alpha=\min(e_{237},4\gamma_{\nu+1},1/6)
$$
en la primera línea, aplicando (1) con $\epsilon=1/6$. La prueba entera y la interpolación siguen valiendo al comenzar con $2A+2$ en lugar de $A$, sin cambiar $\alpha$.

## 3. Inversión de Palm y átomos

La ley de [225, §§1–2](225_intensidades_y_brechas_por_punto.md), 67c32f8ad8ef2079, cuenta cada sitio o evento una vez, cualquiera que sea la masa. En una brecha espacial de longitud entera $g$, los posibles orígenes asignados al punto inicial tienen esperas $g,g-1,\ldots,1$ al siguiente punto. A longitud entera $b$ son $\min(g,b)$ los que lo ven. En tiempo la medida correspondiente es $\min(g,u)$. Así se obtiene [230, §2], incluida la interpolación lineal espacial entre enteros. En tiempo $d=\ell$ sólo convierte el avance $m$ a duración. La intensidad sigue siendo por unidad de tiempo físico.

Sea $T(y)=P(Ry)$, $x=m/N$, de modo que $Rx=dm$. La función $T$ es cóncava. El cociente por la derecha de $\min(G,Ry)$ está acotado por $R$ para cada escala fija y converge a $R\mathbf1_{\{G>Rx\}}$. El término de $G=Rx$ vale cero. Por tanto
$$
 \frac{T(x+xh)-T(x)}{xh}
 \le T'_+(x)=pR P^\circ(G>dm)
 \le \frac{T(x)-T(x-xh)}{xh}.
$$
En un átomo la derivada izquierda contaría también la igualdad. Las dos secantes todavía encierran la derivada derecha.

Con $h=m^{-\alpha/2}$, para $m$ suficientemente grande $h\le1/2$ y $1\le m(1-h)\le m(1+h)\le (2A+2)N$. Los tres errores de evaluación están acotados por $C_A\sqrt x\,m^{-\alpha}$, incluso cuando los argumentos cruzan $N$ en unidades de avance. Dividir la diferencia por $xh$ da $O_A(x^{-1/2}m^{-\alpha}/h)$. Para $B$ las dos secantes difieren de $\Pi(x)$ a lo sumo en $Cxh\,x^{-3/2}$ por la segunda derivada. Se obtiene $e=\alpha/2$. Para $m$ acotado se usa [230, (1)] en $dm\ge1$, que da $pR P^\circ(G>dm)\le C\sqrt{R/(dm)}=C x^{-1/2}$. Con $\Pi(x)\le C x^{-1/2}$ se absorbe también $m^{-e}$ en la constante de ese rango.

Integrando en $[x,2x]$ se ve que $\sqrt{x}\Pi(x)\ge c e^{-A}$ para $0<x\le A$. La tasa relativa es uniforme en cada rango fijo. No se obtiene una constante uniforme al hacer crecer $A$. Para $x\le1$ el error de quitar el exponencial entre $x$ y uno es acotado por $C\int_0^1 y^{-1/2}\,dy$. Por ello $\sqrt{x}\Pi(x)=\sqrt{2/\pi}+O(\sqrt x)$. Al tomar $A=1$ y multiplicar la segunda línea de (2) por $\sqrt{x}$ se obtiene (3), puesto que $R\sqrt{x}=\sqrt{R\,dm}$.

## 4. Procedencia y alcance

Cotejé el 14 de diciembre de 2026 el [tomo IX de densidad fija, cap. 198 §4](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y sus [dictámenes §§6 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorables bajo (CU) y en compactos interiores. La diferencia de presencias anidadas sólo necesita el orden, la estacionariedad y la concavidad verificados arriba. La parte de esa fuente que usaría un tamaño de caja dependiente de $1/\inf c$ queda reemplazada por las dos aplicaciones de [238]. No se importa la constante de ese cono ni la susceptibilidad interior. La identidad de Palm de [230] antecede a los equivalentes relativos, de modo que su uso aquí no es circular.

El resultado temporal de (2) empieza en $u=\ell$. Para $u<\ell$, la referencia de [232, (1)–(2)](232_retorno_temporal_microscopico.md) corresponde a la brecha de Palm por evento. La presencia ordinaria en ese régimen se relaciona con esa cola por [230, §2] y tiene los órdenes de [229, (1)](229_intervalos_temporales_cortos.md). Esta distinción no afecta ninguna estimación de [239].
