# Revisión independiente de [314] · Historia de los comparadores

**15 de diciembre de 2026 UTC. Dictamen favorable a (1)–(4).** Revisé [314](314_la_porcion_del_pasado_que_detecta_un_fallo.md), SHA-256 02d39a8a2efe1004704c3a3cd641dea160ae72ff953be242d6d9150e1a37d9d7. Comprobé respecto de 6614fdd2fbcb76b6 la precisión de §3 sobre el intercambio antes del centrado. Con esa precisión no encuentro una brecha. Cada $E_k$ se puede decidir sólo con los relojes de la franja temporal declarada. La cobertura de la oscilación es casi segura para cada ensayo determinista. El tiempo que cubre la unión entera de los $E_k$ no está acotado.

## 1. Alcance y comparación de radios

Trabajé con [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, en la ley ordinaria estacionaria. Cotejé en sólo lectura el [capítulo 40 de la línea interior](../../avances/auditoria_kpz/prueba/40_pasado.md), c514ad9164977e02, y la [segunda lectura de coronas, §1](../../avances/auditoria_kpz/lecturas/coronas.md), 9590ef00c149b581. Los identificadores breves son prefijos SHA-256. La adaptación usa la variación de velocidad en las unidades del eje y evita depender de un compacto de precios físicos. El $M$ central es común a todas las evoluciones, también cuando $C_M(z)\ne1$.

Por [285, (3) y (5)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, con $\eta=1/12$ sirven $\theta=8/25$ y $\Theta=7/20$. Para $L$ grande el tiempo $T_L=t_p(\sqrt L)$ queda por encima de la meseta inicial y $B_p(T_L)=\sqrt L$. La acotación de las velocidades en el compacto da $T_L\ge cL$. Escribo $s=s_k$, $u=u_k$, $B'=B_p(s)$, $R'=(B')^2$ y $\rho=2^{-\theta/2}$. Entonces
$$
 R'\ge L,\qquad a=uB'\ge c b^\theta (b2^k)^{\theta/2},\qquad
 a/B'=u\le L^{-1/2}.
$$
Se puede tener $\rho a\ge1$ desde $k=0$ eligiendo $b_0$ fijo grande. El caso de $k$ arbitrariamente grande con $M,L$ fijos exige permitir $a$ no acotado. En [286, (2)](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256, la restricción superior es $a\le\epsilon B'$, garantizada por el umbral de $L$. Aplicando esa fórmula a tiempo $s$ con $a,\rho a$, y luego [285, (5)] entre $s$ y $2s$ a cada precio, resulta $R_z(2s)\le C a^{2\eta}R'$ para los cinco precios. No se requiere comparabilidad absoluta entre los radios de los distintos precios.

Por [283, (1)–(2)](283_duplicacion_uniforme_de_la_variacion_de_velocidad.md), 194247a162f267fe, la masa de $dC_M$ entre precios consecutivos de un signo es al menos $c w_u(p)$. En efecto el intervalo tiene radio $(1-\rho)u/2$ y centro a distancia $\le u$ de $p$. Con ese centro y radio $2u$ se cubre $[p-u,p+u]$, a costo de una dilatación fija. La comparación con $p$ admite el mismo cálculo. Se toma $2u$ dentro del régimen de pequeños radios y los centros en la ampliación compacta. Por [285, (3)] y el factor cuatro,
$$
 s w_u(p)\ge c a^{1-\eta}s w_{1/B'}(p)=4c a^{1-\eta}R' .
$$
Esto da (3) aun cuando $u$ sea menor que cualquier potencia prefijada de $M^{-1}$.

## 2. La recta más antigua en el corte intermedio

Sea $F_z(y)$ la salida en altura dividida por $M$ de la recta $-zi$ iniciada a edad $v=s$ o $2s$. Con $H$ físico y $-\infty$ para falta de acceso,
$$
 F_z(y)+zy-Mj_zv
   =\max_i\{H_{M^2(u_*-v),M^2u_*}(i,y)/M+z(y-i)-Mj_zv\}
   =: W_z(y).
$$
En [282, (4)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, se toma como precio base el propio $z$ y $h=1/(2B_z(v))$. Se cumple $v w_h(z)\le4B_z(v)^2=h^{-2}$, así que $\|W_z(y)\|_m\le C_m B_z(v)$. La versión para trayectorias de [286, (1)] en un marco determinista que pasa por $y$ en la salida, con $(1+v)/v\le2$, da para todo óptimo de esa recta
$$
 \sup_{0\le t\le v}\frac{|\pi(u_*-t)-y+C_M(z)t|}{R_z(v)}
 \le C\left(Z_v+\frac{W_z(y)^-}{B_z(v)}\right).
$$
El término $Z_v$ denota el control de [286]. Esto demuestra (4) en toda la duración, en particular a $t=s$ para la recta de edad $2s$. No se atribuye ley estacionaria a la recta evolucionada. Para el equilibrio verdadero basta la segunda línea de [282, (4)] a base $p$, absorbiendo en la constante el factor cuatro del radio.

El mayor precio tiene mayor velocidad y su fila predicha a edad $s$ queda más a la izquierda. El menor hueco al comparar dos destinos se minora por
$$
 d a^{1-\eta}R'-L-2C H a^{2\eta}R'.
$$
Con $H=c_*a^{1-3\eta}$ se toma primero $c_*$ pequeño y luego $b_0$ grande para que $H\ge1$ y el hueco sea positivo. Son suficientes los dos destinos extremos por orden dentro de cada familia, incluidos los empates. Como $(1-3\eta)\theta/2=3/25$, basta un momento $m\ge\max(1,25q/3)$ para el costo $C_q(b2^k)^{-q}$. Se usan sólo una cantidad fija de extremos y comparadores por nivel. El umbral de $M$ puede depender de $m$ y es común a todos los $k,b,L$ admisibles.

## 3. Intercambio y localidad

Hacia una punta fija el cono es finito casi seguramente a toda duración finita. Alcanzar una fila $n$ sitios más atrás exige $n$ marcas ordenadas en filas consecutivas y la exploración hacia atrás dispone de tiempo físico finito. La elección inferior se obtiene restringiendo a ese cono y usando mínimo y máximo como en [308, §2](308_ramas_y_localizacion_uniforme_del_contacto.md), f0e7c89fde017d84, también para precios iniciales reales. En los eventos de rectas la exploración entera y los desempates son funciones de las marcas de la losa. Se puede definir la elección por truncaciones estabilizadas, con un valor fijo en el conjunto excepcional.

Con $z_1>z_2$ e $i<i'$ se cruzan los elegidos hacia $i'$ e $i$ respectivamente. Los saltos unitarios obligan a una coincidencia en una misma cara. Permutando desde ella se conservan los datos de entrada, los prefijos de distinta duración y la suma de cobros, asignando la marca de corte una vez por cada camino que la cobra. La optimización da
$$
 F_{z_1}(i')+F_{z_2}(i)\le F_{z_1}(i)+F_{z_2}(i').
$$
Con los dos centrados propios, la permutación modificaría la suma de premios en $(z_1-z_2)(i-i')$. La precisión incorporada en la línea 61 excluye ese error. Se centra luego con $p$ común. Como contraste finito, para dos precios $-1/2,-1$ y cobros de valor uno enumeré en cuatro filas todas las palabras de hasta seis marcas, todos los cortes interiores entre marcas y ambas asignaciones de horizonte largo. De 50976 comparaciones de perfiles, en 2529 pares de destinos se verificó la inversión estricta de posiciones al corte. La desigualdad de incrementos se cumplió en los 2529, incluidos 2266 casos de igualdad. La justificación general es el intercambio.

Para cada par fijo sean $A_k,D_k$ los incrementos centrados con $p$ de las rectas de signo positivo y negativo. Sin fallos de orden entre rectas se tiene $A_k\le A_{k+1}$ y $D_{k+1}\le D_k$. Por Borel–Cantelli los fallos de comparación con el equilibrio verdadero cesan casi seguramente, sin necesitar independencia. En consecuencia para todo $k$ grande $A_k\le\Delta h\le D_k$, y por el encaje $A_0\le\Delta h\le D_0$. Esto vale para todos los pares de $I$. Sólo se incluyen en $E_k$ los fallos de orden entre rectas, más las dos pruebas iniciales de oscilación para $k=0$. El horizonte más lejano es $s_{k+1}=2s_k$. La entrada verdadera y los eventos auxiliares para el confinamiento no intervienen en la decisión. La localidad es temporal y permite consultar todas las filas.

## 4. Oscilación en el primer horizonte

A radio $L^{-1/2}$ los centros $p,z_0^\pm$ distan a lo sumo un radio. Inclusión y duplicación en ambas bases dan $t_z(\sqrt L)\asymp T_L$, luego $\sqrt L\le B_z(s_0)\le C b^{2\Theta}\sqrt L$. En el marco centrado en el extremo temporal final sobre el centro de $I$, [286, (1)] domina simultáneamente todas las partes positivas de $W_z(y)$. Para las negativas, con la fila inicial más próxima a la característica del centro, toda llegada está dentro de $L+1\le 2R_z(s_0)$ del destino característico. Sirve [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b, para toda la ventana. Se usa el momento con piso multiplicando por el indicador de acceso total y se paga el fallo por separado.

La oscilación a precio común es a lo sumo $2\max_{y\in I}|W_z(y)|+u_0L$ y $u_0L\le\sqrt L$. La probabilidad de superar $b\sqrt L$ queda acotada por
$$
 C_m b^{-m(1-2\Theta)}+C e^{-d M^2 s_0}.
$$
Como $1-2\Theta=3/10$ y $s_0\ge c b^2 L$, el orden ya elegido basta para (1). La unión casi segura admite ensayos deterministas numerables. Una selección posterior entre ensayos requiere cubrir previamente los fallos correspondientes. $\square$
