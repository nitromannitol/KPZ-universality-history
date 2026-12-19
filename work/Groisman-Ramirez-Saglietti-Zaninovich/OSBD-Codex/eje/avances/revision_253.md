# Revisión independiente de [253] · Resto de orden $13/6$

**14 de diciembre de 2026. Dictamen favorable bajo [252, (2)].** Revisé [253](253_forma_con_resto_de_orden_13_sobre_6.md), SHA-256 abreviado cd9cfe7ba0b046be, tomando como entrada [252, (2)](252_amplificar_con_las_visitas_exteriores_fijas.md), 0ae71438f3f3acc1. Esta entrada recibió [dictamen favorable separado](revision_252.md) en la versión usada. Cotejé [248](248_centrar_antes_de_la_ultima_banda_libre.md), [250](250_probabilidad_de_activar_los_nodos_seleccionados.md) y [251](251_forma_con_resto_de_orden_47_sobre_22.md), versiones 466963f942d4039b, bfe9a02ea9cba2c4 y 64483f68e35c4b3d. No encontré una implicación inválida en el nuevo balance ni en sus consecuencias. El orden $13/6$ lleva pérdida arbitraria. La precisión de orden $5/2$ mencionada en §3 corresponde a los dos términos calibrados, con la distinción de raíces indicada en §4 de este informe.

## 1. Tamaños, redondeos y esquina

Se trabaja en la ley ordinaria de $M=\lceil\ell^{1+3\Gamma+\theta}\rceil$ filas de Poisson independientes de tasa uno, con duración $M\ell$. La raíz, el intervalo interior $U$, las fronteras y todos los tamaños se eligen determinísticamente. Uso el convenio de cero conjunto en inviabilidad de [117, §2](117_diferencias_mixtas_con_exigencias_previas.md). Los tamaños diádicos de [251, §2] cumplen
$$
 \tfrac12\ell^{1+3\Gamma}<R\le\ell^{1+3\Gamma},\qquad
 \tfrac12\ell^{1/3}<H_0\le\ell^{1/3}.
$$
Luego $R/M\le\ell^{-\theta}$ permite los márgenes $M/5$, $H_0$ divide a $R$ y cada padre satisface $2H_0\le H\le R$, $-2/3<x\le3\Gamma$. Para $0<\zeta<1-3\Gamma$ el padre cabe en el rango $H\le\ell^{2-\zeta}$ de [252].

La descomposición [129, (3)](129_cancelacion_y_expansion_con_error_235_sobre_126.md) es una identidad en la raíz completa. Enumerando la mitad izquierda en orden creciente y la derecha en orden decreciente, las visitas anteriores a cada pareja de la esquina forman dos intervalos exteriores deterministas. Por eso se puede aplicar [252, (2)] sin exigir un máximo en las visitas previas. Los tres términos restantes se cobran en módulo de esperanza. Todos los cocientes se toman respecto de $P_H=\ell^{x-5/6-\Gamma}$.

* El primer precio de la esquina, dividido por $P_H$, es $\ell^{-7/6-x+\Gamma+2\iota}\le\ell^{-1/2+\Gamma+2\iota}$, con exponente negativo.
* Para $x\le-3\Gamma/2$ y $l=H/2$ desaparecen los tres términos restantes. El segundo precio relativo tiene potencia $2x/3+\Gamma\le0$.
* Para $x>-3\Gamma/2$ su potencia es $5y/3-x+\Gamma$. Vale cero hasta $x=2\Gamma$ y $2\Gamma-x\le0$ por encima. En los puntos de igualdad queda permitida la pérdida de [252, (2)].

## 2. Aplicabilidad de [248] y [250]

En este último rango $-3\Gamma/2<y\le x$ y $y\le3\Gamma/5$. Los pisos conservan $l,m\asymp\ell^{1+y}$ uniformemente porque $1-3\Gamma/2>1/2$. Además $1+3\Gamma/5<6/5$. Se tienen $l\le H/16$, $\ell^{1/2}\le m\le\min(H/4,\ell^{6/5})$ para $\ell$ grande. Los tamaños de los grupos están en $[7H/16,H/2]$ y las separaciones son $l,l,2l$ filas libres. Con la frontera $f$ a mitad del hueco quedan al menos $m$ libres por lado, $\max J-f\le H$ para el grupo derecho $J$, y márgenes macroscópicos en $f-m,f,f+m$. En [152, §1](152_seleccionar_nodos_con_los_dos_exteriores.md) se puede tomar $c_1=1/3$ y $c_2=\theta$. En los tres términos las exigencias previas están vacías. El tamaño de referencia de [248] y [250] es $H$, incluso si el padre supera $\ell$ y ambos grupos tienen menos de $\ell$ filas.

Pongo $V=u-y/3+\Gamma$. En los tres intervalos de [253, §2] se obtiene, respectivamente,
$$
 V=6\Gamma/5+4x/5,\qquad V=6\Gamma/5-x/5,\qquad V=4\Gamma/5.
$$
Por tanto $0\le V\le6\Gamma/5$ y $a_d=V/4+\theta\ge\theta$. De $d=s_m\ell^{-a_d}$ sale
$$
 D_d=5/6-\Gamma/4-u/4+5y/12-\theta.
$$
Esto da las tres expresiones de la primera tabla. Su mínimo supera $1/2$ con holgura para $\theta$ pequeño, mientras que $p\le3\Gamma/2<1/2$. Así $2b\le d\ell^{-\eta}$, $d\ge\sqrt\ell\,\ell^\eta$ y $d\le s_m\ell^{-\eta}$ con $\xi,\eta$ suficientemente pequeños. En $H\le\ell$ se usan los cargos nulos y $b=B_{\rm tope}=\lceil\ell^\xi\rceil$, $\xi<1/4$. En $H>\ell$ se redondean los cargos de [248, §1] y
$$
 \frac{B_{\rm tope}}{s_M}\lesssim
 \ell^{2p+\xi-5/6-\Gamma-\theta/3}
 \le\ell^{2\Gamma-5/6+\xi-\theta/3}=o(1).
$$
Es esencial usar [248, (1)] directamente. En $H=R$, $B_{\rm tope}/d$ crece al menos como una constante por $\ell^{3\Gamma-5/6+\theta}$. El requisito anterior de [126, (1)] que subsiste en la tercera viñeta de [138, §1] fallaría. [248] usa la cota simultánea [138, (1)] para los cargos y transporta sólo $2b$ en la fibra. La calibración [138, (4)] tampoco requiere el margen antiguo.

## 3. Balance de las siete potencias

Escribo $S=5/6+x/3$, $S_m=5/6+y/3$. Con $b\asymp\ell^{p+\xi}$, los exponentes de $T_H$ y $L_H/P_H$ son $z+\xi$ y $V+2\xi$, donde
$$
 z=p+S-2D_d
 =\begin{cases}
 x/3-5/6+\Gamma+2\theta,&x\le2\Gamma,\\
 5x/6-5/6+2\theta,&x>2\Gamma.
 \end{cases}
$$
El máximo sobre el intervalo continuo es $z_*=5\Gamma/2-5/6+2\theta$. Recalculé los cocientes a partir de los sumandos de [248, (1)] y [250, (2)]. En el orden de [253], antes de las pérdidas arbitrarias externas, las potencias exactas son las siguientes.

| Fila | Exponente |
|---|---|
| 1 | $z+1/6-2x/3+\Gamma+u/2+\xi$ |
| 2 | $z-1/6-x+\Gamma+\xi$ sólo para $x\le0$ |
| 3 | $z-x/3+\Gamma+\xi$ |
| 4 | $-4\theta+2\xi$ |
| 5 | $V+p-D_d+3\xi$ |
| 6 | $V+nz+(n+2)\xi$ |
| 7 | $\Gamma-1/3+(u-p)/3+\xi$ |

La primera fila tiene pendientes $1/6,-1/3,1/6$ en los tres intervalos. La segunda se maximiza por límite en $-3\Gamma/2$ y la tercera es constante hasta $2\Gamma$ y luego creciente. En la quinta, quitando $-5/6+\theta+3\xi$, las potencias son $17\Gamma/10+4x/5$, $17\Gamma/10+x/20$ y $4\Gamma/5+x/2$. Se recuperan los tres máximos publicados. Para la sexta basta sumar las dos cotas superiores de $V$ y $nz$ aunque alcancen el máximo en sitios distintos. La séptima tiene máximo en cero. El término de borde $H^{-1}$ no se extrapola a $x>0$.

También contrasté en memoria con fracciones exactas las cotas de la tabla en las dos puntas de cada uno de los tres tramos, para $\Gamma=10/33,1/3$ y $\theta=0,1/100$, separando los dos factores de la sexta fila. Pasaron las 176 comparaciones. El rango continuo y las pérdidas se justifican por las fórmulas afines anteriores.

Para verificar el orden de elección, sea $\Delta=1/3-\Gamma\in(0,1/33)$ y tomemos $\theta=\Delta/10$, $\zeta=\Delta$, $\iota=(1/2-\Gamma)/4$. Entonces $3\Gamma+\theta<1$ y $z_*=-23\Delta/10$. Las cotas globales de las filas 1, 2, 3, 4, 5 y 7 sin las pérdidas en $\xi$ son respectivamente
$$
 -9\Delta/5,\quad -14\Delta/5,\quad -23\Delta/10,\quad
 -2\Delta/5,\quad -1/15-11\Delta/5,\quad -\Delta .
$$
Tomamos $n$ entero mayor que $6\Gamma/(-5z_*)$. Si $\rho$ es el menor margen de las siete cotas, basta imponer $(n+2)\xi<\rho/2$ y reducir $\xi$ además para los márgenes de §2. Se fija $\eta>0$ suficientemente pequeño y después las pérdidas de las entradas. En particular $z+\xi<0$ y $T_H\le1$ para todo padre del rango. El orden $n$ es fijo antes de tomar $\ell$ grande. No se pasan los límites con $\Gamma$ o $n$ variables en $\ell$.

## 4. Calibración, signos y alcance del orden $5/2$

Con $\Delta_M$ de [135, §1](135_transferencia_a_la_escala_de_cada_incremento.md) la reducción exacta por padre es $\Delta_M(A\cup B)=\Delta_M(A)+\Delta_M(B)-\mathbb E_M\delta(A,B)$. Hay $R/H$ padres por generación. Se suman sus medias y se divide por $R$, con costo $P_H/H=\ell^{-11/6-\Gamma}$ salvo pérdidas. Los $O(\log\ell)$ niveles se absorben tomando antes pérdidas menores. En [138, (4)](138_margenes_mas_alla_de_tres_medios.md) se admite $\alpha=3\Gamma<\tau=3\Gamma+\theta<1$. Allí $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$ y el término $\Delta_M(U)/R$ se suma al costo individual calibrado. La fórmula a emplear conserva $\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}$ sin sustituirla por el desarrollo de dos términos.

En las hojas de tamaño $H_0\le\ell$, [142, (1)–(2)](142_reduccion_a_una_pareja_de_vecinas.md) resta la suma de $Z_i$ y trata las parejas no consecutivas con exigencias interiores deterministas de [141, (1)](141_interaccion_de_filas_no_consecutivas.md). Por fila cuesta $O_{\epsilon'}(\ell^{\epsilon'}H_0\ell^{-5/2})$. Para incluir las $R/H_0-1$ vecinas a través de fronteras se usa [127, (1)](127_dos_omisiones_de_optimos_con_visitas_previas.md) en las dos filas y con visitas previas vacías, a costo por fila $O_{\epsilon'}(\ell^{\epsilon'}H_0^{-1}\ell^{-2})$. Los órdenes son $13/6$ y $7/3$.

En [144, (1)](144_cambio_de_raiz_de_la_interaccion_vecina.md) ambas parejas son interiores. Con $r=\lceil\ell^{9/8}\rceil$ y $M\ge\ell^{9/5}$ los dos ahorros sobre $2$ son $3/8$ y al menos $(9/5-9/8)/3=9/40$. Se permite grado $121$ para incluir $N_\ell=\lceil\ell^{120}\rceil$. El cambio de raíz cuesta por fila $O_{\epsilon'}(\ell^{-2-9/40+\epsilon'})$ porque se suman $R-1$ errores y se divide por $R$. Completar $(R-1)/R$ a uno cuesta $O(\ell^{-2}/R)$ por la acotación de $j(\ell)$. Ambos costos son absorbibles y se obtiene la expresión de §3 de [253] con signo menos para $\ell^{-2}j(\ell)$ en $v$.

**Precisión de lectura.** Los dos desarrollos con resto de orden $5/2$ con pérdida son los de $\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}$ por [143, (1)](143_tercer_termino_del_costo_individual.md) y $\ell^{-2}j(\ell)$ por [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md). Esta última usa la raíz $N_\ell$. La extensión de [160, §1] a otras raíces exige altura al menos $\ell^3$, superior a la $M$ del árbol. Conviene nombrar esos dos términos en la frase sobre sus errores para evitar atribuir orden $5/2$ a las medias finitas en $M$. El texto efectúa correctamente el traslado antes del desarrollo.

En el costo $v$ resulta $c_{\rm ind}-J_*>0.7785$ por [163, (1)](163_signo_estricto_de_la_interaccion_vecina.md), y en la forma física entra con signo negativo. Fijar primero $\Delta<\min(1/33,\epsilon/3)$ y luego pérdidas totales $<\epsilon-\Delta$ da $11/6+\Gamma=13/6-\Delta$ y prueba (1). El exponente de mejora respecto de [251] es $1/33$. Ninguna entrada requiere esta estimación mejorada como hipótesis.

## 5. Altura y cartas del campo

Para $k$ columnas y $k-1$ avances la variable con $kg_3$ es la de [75, (1)](75_tasa_puntual.md) más $k^{2/3}(g-g_3)/\sqrt\ell$. Se aplica la cota de distribución en el umbral trasladado. [63, (1)](63_densidad_uniforme.md) con $m=\infty$ y perfiles puntuales deterministas en cero da la cota de Lipschitz de $F_{\rm GUE}$. Así se obtiene el precio $k^{2/3}\ell^{-8/3+\epsilon}$, incluso para perfiles medibles elegidos con los relojes y valor crudo $-\infty$ en inviabilidad.

En [59, (1)](59_transferencia_osbd.md) el cambio de centro es $K(t-s)(g-g_3)+(b_\ell-\beta)\tau(y-x)$. Se usa $|b_\ell-\beta|\le C\ell^{-2}$ de [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md) con pérdida menor que $1/2$, sin derivar el resto. Dividir por $\sigma\sim\sqrt\ell K^{1/3}$ con $\tau\sim2\ell K^{2/3}$ da los dos precios de [253].

En [209, (1)](209_campo_en_tiempos_fisicos.md), [208, (3)](208_forma_dual_y_curvatura_media.md) identifica $v(r)=b_\ell$ y $-r=g-\ell b_\ell$. Para $a_0=j-i$ efectivo la diferencia de centros es
$$
 (g-g_3)a_0+(b_\ell-\beta)\big(T(t-s)-\ell a_0\big).
$$
Aquí $a_0=K(t-s)+2K^{2/3}(y-x)+O(1+R_{\rm campo})$ en todas las elecciones admitidas, con $R_{\rm campo}=o(K^{2/3})$ por [184, §1](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md). En compactos fijos se tiene $a_0=O(K)$ y la diferencia entre paréntesis es $O(\ell K^{2/3})$. Se conservan los tiempos nominales en el centro aun con perturbaciones. Se obtiene la misma cota dividida por $S=\sqrt\ell K^{1/3}$ y el paisaje $\mathcal L(-x,s;-y,t)$.

El acoplamiento común de [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md) con unidades exactas sirve para las dos cartas. Los equivalentes deterministas de [59] sólo requieren en su carta sustituir $x,y$ por $(\tau/w_K)x,(\tau/w_K)y$ y multiplicar por $s_K/\sigma$, usando continuidad en compactos agrandados. La convergencia uniforme en probabilidad concierne a compactos fijos, simultáneamente entre semilla y plano. El cambio de centro no asegura por sí solo la tasa original en todo el dominio creciente de [209, (2)].

Para $\nu<4$ fijo basta $\epsilon<8/3-2\nu/3$. La potencia de la pendiente es $\nu/3-3/2<0$. Con $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ se puede elegir ese grado si $a/(1-a)<4$, equivalente a $a<4/5$. El borde y la optimalidad del umbral quedan abiertos por este argumento.
