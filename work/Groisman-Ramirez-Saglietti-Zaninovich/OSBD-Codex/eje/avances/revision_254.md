# Revisión adversarial de [254] · Exceso de contacto truncado

**Dictamen favorable desde las entradas interiores indicadas.** Revisé [254](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), SHA-256 5e8145f894c93269236e48ac3ce4ec33ec1a79cb88112f8e4d3cd9ec3395a4ed. Se obtiene (3) con constante absoluta simultánea en $n$ y en las pendientes consideradas. Se deduce (6). El paso pendiente es exactamente el de (7), que bajo (1)–(2) resulta equivalente al límite $c\chi(r(c))\to1$. La prueba no presupone ese límite. No encuentro una brecha en la palabra, la contracción o el traslado.

## 1. Entradas y ley

Consulté en sólo lectura el [tomo I](../../avances/objetivo_2/manuscrito_equilibrio.md), 2e10e3e000ea06df, el [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, y la [prueba reunida](../../avances/prueba_objetivo.md), 7aee037f6303ef62. Los [controles de I](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, §§3–7, son favorables bajo (CU). Los [de III](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a, respaldan su descarga en compactos interiores. La [auditoría ulterior](../../ESTADO_ACTUAL.md) sigue abierta al 14 de diciembre. Este dictamen comprueba las interfaces y el argumento nuevo, sin repetir la cadena completa de demostraciones interiores.

* En [A, §§3.1–3.2](../../notas/A/OSBD_integrabilidad_bulk.md), 0ee03802ef56c913, y en I.1 §1 se tienen gradientes enteros de media real $\rho$ y flujo ordinario $v(\rho)=\mathbb E f_i$. Para cada losa determinista se empieza con el gradiente estacionario independiente de los relojes posteriores. Se fija una altura en la entrada y todo desplazamiento vertical común se cancela. Los precios son los premios sin centrar, con $-\infty$ en falta de acceso. La recta, la tasa uno y el sitio y el tiempo ordinarios son esenciales.
* I.3 §1 coincide con las definiciones de $B,D,I$ de [254]. En I.1 §§2, 5.1, con $x^-=X_a$, $y^-=X_b$ y $(e-d)^+=r$, el cambio del potencial $(b-a)^+$ da precisamente $B$. El borde terminal sumado es $f_n$ y el inicial se anula para $n$ fijo. Así $\int B\,d\lambda=v$, sin factor dos. El mínimo en la integral en $z$ tiene el único quiebre posible en un entero. La suma izquierda deja la mitad del incremento total, $I-D=B/2$. La identidad para $\int D$ es I.1 (3).
* En I.14, para la separación creada al añadir $j$, los caminos óptimos elegidos exigen $h_i\ge h_j$, $P_i\ge1+P_j$ y $Q_i<1+Q_j$. En la última desigualdad el empate elegiría $i$ al corte inmediatamente posterior. Las dos alturas con la marca son $h_i+P_i$ y $1+h_i+Q_j$. Resultan $X_a=f_i$, $d_a=0$, $X_b=(f_i-(1+Q_j-Q_i))^+\le f_i-1$ y $d_b=f_i-X_b$, también si $Q_i=-\infty$. Luego $B\ge1$ en $E$. En $[-T,0]$, por Mecke en $j$ con la entrada fijada, $\int E$ cuenta en esperanza las separaciones reales. El desempate inferior común y la orientación a la derecha dan una única separación si los orígenes en $-T$ coinciden y ninguna en otro caso. I.8 (DosOrigenes) da probabilidad de desacuerdo tendiente a cero para cada $n$ fijo. Basta también §22 (DensidadMonge) de la prueba reunida por unión sobre $n$ pares vecinos. Éste es el uso de I.21 §1, anterior en dependencias a I.18. No se requiere el minorante estricto de I.21. Se puede pues integrar el peso **no negativo** $B-E$ con masa $v-1$.
* En I.19 §1 (VarLim) converge la sucesión $M_n=\int I\,d\lambda=v/2+D_n$ y $c\chi=2M_\infty$. También III.90 §2, III.92 §2 (OrigenesLibres) y III.101 (VarianzaLibre) dan las entradas correspondientes sin asumir (CU), antes de III.102–103. El rango interior es $\rho<r_*$, con $c=v'(\rho)\in(0,1)$. El argumento sólo llama a estos resultados para cada pendiente fija, sin transportar sus constantes. No interviene el límite de semilla ni una estimación al eje de la varianza.

## 2. Álgebra local y palabra

Para el destino $a$ se tienen exactamente
$$
 h_a^j=\max(F,J+P_j),\qquad
 H_a^{\rm vec}=\max(h_a^j,H+P_i),\qquad
 h_a^{ij}=\max(H_a^{\rm vec},H+1+P_j).
$$
Las mismas identidades valen con $b,G,Q$. Si $D>0$, $X_a>0$ obliga a $H_a^{\rm vec}=H+P_i>h_a^j$ y $d_b>d_a$ obliga a $H_b^{\rm vec}=H+1+Q_j-d_b$. Quedan finitos $P_i,Q_j$. La integralidad da la unidad en la cota de $F$. Comparar con $H+Q_i$ y $J+Q_j$ da (4). El sitio original $i$ da $X_a\le f_i$. Los precios cruzados ausentes no requieren restar infinitos del mismo signo.

Hay una comprobación más fuerte del descarte $f_i=1$. Con $l=H-J$,
$$
 0\le X_b\le l+1-d_b,\qquad
 0\le X_b+z\le l-d_a\le l\quad(0\le z<r).
$$
Estos enteros son distintos. Así $D\le l(l+1)/2$, de donde **$1\le l\le f_i-1$** en el soporte de $D$. Se obtiene (5) y el caso $l=0$ de §3 es superfluo, aunque su cuenta es correcta. También $1\le t=d_a+1\le d_b\le l+1$. Si se desea, el mismo argumento permite reemplazar $f_i\le L$ en (3) por $H-J\le L-1$ manteniendo $k_i\le L$. Basta esta última cuenta para el costo y el tamaño del integrando.

Con vacío en las cuatro filas, las $l$ marcas de $j$ dejan antes de $u'$ la pareja $(h_i,H-1)$, con $h_i\le H-2$. Esto excluye $E$ en el ensayo en $u'$ por el propio predecesor de $j$. Los ensayos $j,ji,ij$ dejan inmediatamente las parejas $(h_i,H),(H,H),(H,H+1)$. Tras la letra ordinaria $j$ crece en una la segunda componente y las $t$ letras de $i$ dan la primera componente $H+t-1,H+t,H+t$, usando $h_{i-1}=H-1$. El vacío en las guardas impide cualquier propagación al exterior hasta $u$. Los precios desde $u$ siguen fijados, y los puntajes restantes en cada destino tienen cotas $F,G$ originales.

La comparación mínima para $a$ en la primera y tercera variantes es $t\ge2+P_j-P_i$, cierta por definición de $d_a$. Para $b$ basta $t\le1+Q_j-Q_i$ en todas. Esto cubre igualdad en ambas comparaciones. Al tomar diferencias resultan $(X_a,X_b,d_a,d_b)=(1,0,0,1)$ y $B-E=1$. La nueva marca hipotética de $j$ queda fuera de la palabra ordinaria.

Como contraste finito adicional recalculé las actualizaciones sucesivas para $h_i=P_i=Q_j=0$, $h_{i-1}=-1,\ldots,5$, $h_j=-3,\ldots,7$, precios cruzados en $\{-\infty,-4,\ldots,6\}$ y máximos de los otros sitios hacia cada destino en $\{-\infty,-1,0,2,4,7\}$. De $399168$ datos, $21397$ dieron $D>0$. En todos se verificó el resultado del ensayo, incluidos $6781$ con algún precio cruzado ausente. Esta prueba incluye datos de precios arbitrarios y sólo controla errores finitos.

## 3. La ley tras las dos operaciones

Fijados $i,u$ y un ancla anterior a $u-1$, una cadena con $m$ marcas reales hacia las dos puntas tiene probabilidad de existencia a lo sumo $2\cdot3^m/m!$ por medidas factoriales. Sin cadenas largas el cono queda en una banda finita, luego es finito casi seguramente. Para detectar $k_i>L$ basta la banda de distancia $L+1$ a las puntas. Cualquier cadena que saliese de la banda ya tendría al menos $L+1$ marcas en su tramo final dentro de ella.

La contracción mantiene el orden de cada par en la misma fila o en filas vecinas. El único cruce peligroso sería con una marca exterior anterior dentro de la unidad y ésta tendría una cadena por la marca movida. La relación de precedencia conservada permite recuperar la lista exacta de marcas movidas y luego sus tiempos originales. A cada fila final se le aplica el mismo argumento de finitud de antecesores. En este conjunto finito la actualización depende sólo de esos órdenes y de la entrada, de modo que se conservan todas las alturas a $u-$ por intersección numerable. Las cuatro filas de la palabra quedaron vacías en el último intervalo pues todas sus marcas de la unidad tienen acceso directo a alguna de las dos puntas ficticias.

Dados el exterior de la banda en la unidad, la entrada y los conteos por fila, la densidad sobre el producto de símplices ordenados es constante. La imagen restringida a $k_i\le L$ tiene densidad relativa a lo sumo $(1-\tau)^{-L}=(1+1/L)^L\le e$ por inyectividad y jacobiano por piezas. Cualquier restricción adicional de partida sólo disminuye la medida imagen. Esto verifica la adaptación de §79.3 de la prueba reunida a dos puntas. No hace falta que los tiempos contraídos sean independientes del contacto.

Sea $A=\{D>0,f_i\le L\}$ en $u$ y $V$ el vacío prescrito. Tras la cota de densidad se vuelve a la ley ordinaria sobre $A\cap V$. Se fijan ahora la entrada y todos los relojes exteriores al rectángulo de cuatro filas en el intervalo final, incluidos los posteriores a $u$. Las alturas en el ambiente vacío y sus enteros $l,t$ son funciones de esos datos. La razón de probabilidades entre la palabra y el vacío es
$$
 \frac{(\tau/2)^{l+1+t}}{l!(1+t)!}
 \ \ge\ \left(\frac{\tau}{2L+2}\right)^{2L+1}.
$$
La segunda mitad prescribe una secuencia ordenada de etiquetas, por lo que se divide por $(1+t)!$. Se cancelan los factores exponenciales de las cuatro filas. Como hay una sola palabra exigida a exterior fijo y el peso de llegada es no negativo en todo ambiente, se obtiene
$$
 \mathbb E[D(i,u)\,{\bf1}_{\{f_i\le L,\,k_i(u)\le L\}}]
 \le e L^2\,\mathbb P(A\cap V)
 \le e L^2 [2(L+1)^2]^{2L+1}\mathbb E[(B-E)(i,u-\tau/2)] .
$$
No se condiciona en un punto extraído de la medida de contacto. Para $-T<u<0$ se puede usar una sola entrada anterior a $-T-1$. La traslación a $(-T-\tau/2,-\tau/2)$ conserva Lebesgue y deja el mismo índice $i$. Tonelli, (1) y monotonía en $T$ dan (3).

## 4. Consecuencias y límite exacto del argumento

En [208, (1)–(4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, $G(c)=c\,g(1/c)$ es la forma por tiempo y $v$ es el mismo límite para la entrada afín que en I. El apoyo tiene signo $r(c)=-G'(c)$ por III.103 §1, $r(c)\sim-c^{-1/2}$ y $v(r(c))-1\sim\sqrt c$. El costo explícito anterior tiene logaritmo $O(L\log L)$. Esto da (6) y permite la generalidad anunciada para $L(c)$.

Más precisamente, sea $d(c)=(c\chi(r(c))-v(r(c)))/2$. Para cada $L$ fijo se tiene
$$
 d(c)-(CL)^{CL}(v(r(c))-1)
 \le \liminf_n R_n(c,L)\le\limsup_n R_n(c,L)\le d(c).
$$
Por tanto al tomar $\limsup_{c\downarrow0}$ en cada término se obtiene el mismo valor, incluso en los reales extendidos. El límite exterior en $L$ de (7) es redundante. Se puede usar cualquier subsucesión divergente **a $c$ fijo**, incluso dependiente de $c,L$. Un solo tamaño $n(c)$ con $n(c)\to\infty$ al variar $c$ exigiría otra estimación. El escape demostrado es del conjunto donde **ambas** variables están acotadas. La cola pendiente es una unión.

El peso $D\,d\lambda$ ve una arista y fecha seleccionadas. La cola ordinaria de un par local no da una cota sobre esa integral por la masa infinita de $d\lambda$. En §79.4 el resto usa el volumen del horizonte y constantes locales, e I.3 (Peso) depende del compacto. Aun III.78 (ContactoLibre) y III.90 §2 dan constantes locales y cuentan antecesoras de una punta en su formulación. Nada de esto autoriza quitar el recorte en (6) uniformemente al eje. Tampoco se deduce de esta comparación un equivalente de $v''$ o la ley de semilla para las sucesiones del objetivo B.
