# Revisión independiente de [325] · Varianza y curvatura hasta radio cero

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [325](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md), SHA-256 `9c3bed007210d13ffc667660959a69a149b49d4c0f210ec3a7f03da8fef2bc6e`. Comprobé la precisión de §4 sobre $d_2$ incorporada tras la versión `79ca6794dab679d6`. Se sostienen (1)–(9), con umbrales separados de los tamaños, en cada compacto ampliable del semieje de precios reducidos negativos. No encontré una brecha ni una dependencia circular.

## 1. Insumos, versiones y orden lógico

Los identificadores abreviados son prefijos SHA-256. Revisé los pasos cuantitativos de [325] tomando las siguientes entradas en los alcances ya auditados.

| Fuente | Versión | Uso |
|---|---|---|
| [208, (1),(3)–(5)](208_forma_dual_y_curvatura_media.md) | `e6d08132f68154dd` | Dualidad y localización de todos los apoyos |
| [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md) | `b426b9325e78f91f` | Inversas a precio fijo |
| [269, §1](269_momentos_temporales_con_perdida_logaritmica_uniforme.md) | `cbc8c04d04311e8d` | Ley ordinaria y fuentes de las identidades |
| [271, §§1–2](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md) | `c7842253db8d9aeb` | Velocidades y orden a dos precios |
| [277, §1](277_capas_enteras_para_una_lista_espaciotemporal.md) | `7a8765dc3f5fc850` | Definición de $\epsilon_M$ |
| [278, (1)–(2), §4](278_corriente_browniana_en_toda_duracion_divergente.md) | `5fa9c61ca189ef26` | Corriente temporal física e interpolación |
| [279, (1)–(3), §3](279_viaje_uniforme_y_perfil_browniano_sin_grado.md) | `4f5f067faf61517a` | Momentos espaciales y orientación del perfil |
| [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md) | `3d1fa026e6cc9e0e` | Tránsitos de equilibrio a radio auxiliar |
| [284, §§2–5](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md) | `c4a94a736373f5e1` | Criterio con una amplitud común en cada caja |
| [285, §§1–3](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) | `4357eff51d482a00` | Reloj, comparación de potencias y criterio de suma |
| [286, §2](286_cotas_simultaneas_de_tramos_con_reloj_variable.md) | `e6572efdd3fd8256` | (3) a todo tiempo reducido, incluida la parte acotada |
| [290, §§1–4](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) | `4fbb368284592d60` | Paisaje a escala adaptada |
| [292, §2](292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md) | `42a3b49bbff0fb89` | Definición de escalas y alcance del empalme |
| [304, (1),(4)](304_transporte_de_ventanas_a_precios_reducidos.md) | `570a3d53be911229` | Exceso y ecuación de transporte |
| [305, §§1–4](305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md) | `b475554bbd3bd301` | Apertura de ventanas, identificación de varianza |
| [323, (1)](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md) | `55afe5052117095f` | Comparación de masas |
| [324, (1)](324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md) | `2673da7a335c1002` | Factorización con suma de costos, cardinal arbitrario |

La primera aplicación de [284] emplea el perfil de [279], cuyo error tiene una parte constante en la longitud a $M$ fijo. Basta para [285, §§1–2], en particular para las potencias del reloj y la curvatura relativa. [286, (3)] usa esas potencias y los tránsitos de [282]. Carece de hipótesis sobre la existencia de $\chi$ o sobre [285, (9)]. El uso posterior de [286] para fortalecer la comparación corriente-perfil es por tanto legítimo. La versión previa de [279] ya tenía prueba por [217] a grado fijo y dos bandas para los tiempos restantes.

La geometría usada en [323]–[324] requiere [290] a la escala $B_p(T)$. En la sucesión testigo de [290, §3] basta [285, (8)] a $T=M^2$. El criterio abstracto y la referencia son los de [la revisión de 290, §§1–4](revision_290.md). Los resultados de [305] se invocan una vez verificadas las dos premisas por [323] y [324]. En la segunda aplicación de [284] se dispone así de la amplitud y del error sumable. La identificación condicional de [276, §4] por (VarianzaLibre) no entra en [277]–[279] ni en [304, (1)].

## 2. De las masas al perfil en longitudes grandes

Para $r=Mp$ escribo $M_r=c^{-1/2}=M/\sqrt{c'}$. Por [271, §1], $c'=p^{-2}+O(M^{-3})$. Así $M_r\asymp M$, $r/M_r=p\sqrt{c'}\to-1$ y $H_{M_r}/H_M\to1$ uniformemente. La comparación en [323] mantiene $r$ y $M_r$ al variar la longitud. En [324] cambiar $M_r$ por $M$ en el costo Lipschitz altera sólo una constante. Las dos cotas valen a distancias grandes sin exigir una potencia de $M$.

Para cualesquiera enteros $D'\ge D$ se encadenan las duplicaciones desde $D$ y la comparación final de razón entre uno y dos. El costo se acota por
$$
 C\sum_{k\ge0}e^{-b(\log D+k\log 2)^{1/5}}
   \le C' e^{-(b/2)(\log D)^{1/5}} .
$$
Esto da el límite de masa y su error. El coeficiente de [305, (2)] es $\Gamma^2=2\mathfrak m_\infty/c'$. Para $M,p$ fijos, el perfil satisface $S_p(n,0)=-(h_0-h_n-rn)/M$. La convergencia de [305, (5)] y la cuarta norma uniforme de [279] permiten pasar a segundos momentos y dan $\chi=M^2\Gamma^2=2\mathfrak m_\infty/c$. Por [304, (1)], $0\le 2\mathfrak m_\infty-j_p\le C\epsilon_{M_r}$. Como $j_p=1+O(M^{-1})$ y $c'$ queda en un compacto positivo, se obtiene (5) al tomar la raíz. La tasa de (6) aún no hace falta para esta identificación.

Para comprobar dicha tasa, con $n\ge M^{80}$ y ventana $l=\lfloor n^{9/10}\rfloor$ se tiene $M\le n^{1/80}$. En [304, (4)] los dos costos más grandes, a $\epsilon=1/40$, son $O(n^{-17/200})$ y $O(n^{-1/10})$. El corrimiento de la ventana en [305, §2] añade $O(\sqrt n/l+1/l)$. Los pares a distancia menor que $n^{4/5}$ ocupan proporción $O(n^{-1/10})$. Para los demás $n^{4/5}\le D\le8n$, $D\ge M^{40}$ y $D^2\ge8n$. La suma de costos de $\partial_{ij}G(Q)$ en [305] lleva $1/(M\sqrt n)$, así que la factorización pierde a lo sumo un factor $\sqrt8$ en las terceras derivadas. La tasa de masas y de factorización es $O(e^{-bX})$ con $X=(\log n)^{1/5}$ y $b>0$ común después de reducirlo.

Al abrir un hueco de longitud al menos $l$, el signo de las parejas que atraviesan el corte es negativo. La invariancia del test convierte $-\sum_{i\in J,j\notin J}\partial_{ij}G$ en $\partial_J^2G$. Queda precisamente $\Gamma^2/(2n)$ como coeficiente. Los pasos de hueco corto suman a lo sumo $m l$ para $m$ centros. Así [305, (4)] da costo $C D_G(e^{-bX}+m l/n)$, incluidas las potencias menores y los restos del desarrollo gaussiano.

Con $P=U=\lceil e^{bX/20}\rceil$, $m\le CP$ y desviación $P^{-2}$, una derivada de orden $a\le3$ cuesta $C_a P^{2a}$ en norma integral de la densidad. Hay $m^a$ derivadas ordenadas, luego $D_G\le CP^{10}$. El control de incrementos de orden ocho de [279] da la seminorma de Hölder de exponente $1/4$ acotada en media. Recorte, interpolación, cambio a medias y suavización cuestan juntos $O(P^{-1/4}+P n^{-1/20})$. La apertura cuesta
$$
 C(P^{10}e^{-bX}+P^{11}n^{-1/10})
 \le C'(e^{-bX/2}+e^{11bX/20-(\log n)/10}).
$$
Como $P=o(n)$ la malla de enteros de [305] es admisible. Estos costos dan (6) con exponente reducido. La uniformidad en el cardinal de [324] es indispensable para este paso.

## 3. Duraciones pequeñas y grandes en el puente

Denoto por $Y^y,S^y$ las variables físicas de [279] y por $\mathcal Y$ la altura corregida de [286, §2] a precio reducido $p_r=r/M_r$. Para $u\ge0$, $k=\lfloor u\rfloor$, se verifica
$$
 \frac{Y^y_{M_r^2 u}-S^y_k}{M_r}
  =\frac{h_y(M_r^2 u)-h_{y-k}(0)-j_p M_r^2 u+r k}{M_r}
  =\mathcal Y(y,u)-\mathcal Y(y-k,0).
$$
El uso de $p_r$ hace $C_{M_r}(p_r)=1$, luego $|k-u|\le1$. Para $u$ grande, [286, (3)] con $q=4$ da costo $C(B_{p_r}(u)+1)\le C'(1+u)^{7/20}$ por [285, (5)] con $\eta=1/12$. El paso en [282, (4)] es $1/(2B_{p_r}(u))$ para absorber el cuatro del reloj. Para duración acotada se usa [282, (2)], incluso si $u<1$ y $k=0$. No se extrapola una fórmula asintótica del reloj al origen.

Interpolar en los tiempos físicos enteros cuesta $O(1)$ en cuarta norma por nodo y en las filas cuesta $O(M_r)$. Los incrementos de cada proceso interpolado tienen cuarta norma $\le C M_r\sqrt{|u-v|}$ por [278, §4] y [279, §3], también en distancias que atraviesan un vértice de interpolación. En $a=\lceil n^{1/5}\rceil$ intervalos sobre $[0,2n]$, después de dividir por $M_r\sqrt n$,
$$
 \text{máximo en los nodos}\ \le C(a+1)^{1/4}n^{7/20-1/2}
                                 \le C'n^{-1/10},
 \qquad
 \text{máximo de oscilaciones}\ \le C a^{1/4}a^{-1/2}\le C n^{-1/20}
$$
en cuarta norma. Para la segunda cota se suman los costos de aristas diádicas del intervalo, de razón $2^{-1/4}$ entre niveles. En [278, (2)] con $T=2M_r^2n$ la comparación en $W_1$ añade $C(e^{-bH_M}+n^{-1/16})$, con el factor $\sqrt2$ correspondiente al cambio de duración.

Tomando $y=n$ la inversión exacta es
$$
 M S_p(nx,0)=S^n_{n-nx}-S^n_n,\qquad -1\le x\le1.
$$
Esta transformación cuesta a lo sumo dos en norma uniforme y la resta de la referencia intermedia produce las dos mitades brownianas independientes. El factor de amplitud es $M_r/M=1/\sqrt{c'}$. Por (5) se reemplaza por $\Gamma_M(p)$ con error $O(e^{-bH_M})$. Esto implica (7) con margen en la potencia. El transporte es en ley y el puente usa relojes posteriores al corte. Para [284] se puede tomar una pareja perfil-browniano independiente del futuro mediante ley producto con la losa.

## 4. Unión de tasas y movimiento del precio

Pongo $x=\log n$, $a=x^{1/5}$ y $b_*=\min(x,H_M)$. (7) cuesta $C e^{-d b_*}$. En $x\le 80\log M$, si $x\le H_M$ basta $x^{1/5}\le x$ para $x\ge1$. Si $x>H_M$, se tiene $(80\log M)^{1/5}=o(H_M)$. En el resto se dispone también de (6). Tomar el menor de los errores usa $\max(a,b_*)\ge(a+b_*)/2$. Se obtiene la tasa de (2) a precio central, incluyendo el límite a $M$ fijo.

Para $m=\lfloor n^{1/4}\rfloor$ y $n$ suficientemente grande, $\log m\ge(\log n)/5$ y $\omega_M(\log m)\ge\omega_M(\log n)/5$. El acoplamiento ordenado de [271, §2] paga $m|p-z|$ por la suma de gradientes tras dividir por $M$, y lo mismo por el nuevo centro. Evaluar el módulo en uno es 1-Lipschitz y su media en el límite de referencia es $\sqrt{2/\pi}\,\Gamma_M$. Por tanto la diferencia de amplitudes cuesta $O(e^{-d\omega_M(\log n)}+n^{-1/8})$ para $|p-z|\le n^{-1/4}$. El último sumando se absorbe reduciendo $d$ por $\omega_M(x)\le 2x$ para $x\ge1$. El entero $\lfloor |p-z|^{-4}\rfloor$ conserva la condición de caja al acercar dos precios. Resultan la continuidad y, al usar el mismo browniano para las dos amplitudes, (2). Es un supremo de distancias de leyes, sin exigir una única realización simultánea para toda la caja.

## 5. Parámetros de curvatura y suma a $M$ fijo

Por $\omega_M(x)\ge x^{1/5}$, (2) implica [285, (9)] con cualquier exponente fijo. Para el error preciso de [325] vuelvo al criterio final de [284, §5]. Se admite $\beta=3/2$ por [285, (3)] con $\eta=1/2$, ya obtenido antes de usar (2). Fijo el orden de momentos de [282] suficientemente alto para pagar en [284, §3] $C L^{-q}$ con $q>4(\beta+5)=26$. Estos órdenes son independientes de $\rho$.

Para $l=\log(1/h)$ y $d$ de (2), la versión revisada pide
$$
 0<d_2<\min\{1/16,d/(\beta+8)\},\qquad \rho=e^{-d_2\omega_M(l)} .
$$
Entonces $h^{1/8}\le\rho\le e^{-d_2l^{1/5}}$, uniformemente para $l\ge1$. Con el piso y el techo de [325],
$$
 m\ge h^{-7/4}/2,\quad L\le 2 h^{-1/32},\quad
 m^{-1}\le2h^{7/4}\le2h^{13/16}\le2\rho^{13/2}.
$$
La condición $h^{1/4}\le\rho$ aislada no bastaría para ese último presupuesto. Ahora $m\ge h^{-1}$, $L\le m$ para $h$ pequeño, y $H=m^{-1/2}\le(mL)^{-1/4}$. También $\rho/2\le h/H\le\rho$. El entero $n=mL$ cumple $\log n\ge l$. Con $|z|\le1/4$ el precio $p+Hz$ cae dentro de la caja de (2). El error en $W_1$ es $\le C\rho^{\beta+8}$ con la misma amplitud $\Gamma_M(p)$ para todos esos precios.

El $m$ actual ocupa el lugar de $n$ en [284, §2]. La duración $T=m/w_H(p)$ cumple $T w_H(p)=H^{-2}$ y autoriza [282, (4)] al paso $H$. En [284, (3)] el signo del redondeo es $+z(\lfloor c'T\rfloor-c'T)/m$ al pasar de la media del máximo a $Q(z)$. Su costo cabe en $1/m$. La dilatación del perfil cuesta $\sqrt L\,\rho^{\beta+8}=O(\rho^{\beta+8-1/8})$. El recorte y la comparación con la misma función suavizada dan error $O(\rho^{\beta+5})$ en valores.

En [284, §4], $L^2\rho=O(\rho^{1/2})$. La medida positiva de curvatura del máximo da variación relativa $O(\rho^{1/2})$ de la segunda derivada suavizada respecto de $a=f''(0)$, más un error exponencial en $L^3$. Para $\rho/4\le b\le\rho$ el piso de $\Delta_b Q$ es $d\rho^{\beta-1}$ y cambiar los valores a los suavizados cuesta $O(\rho^{\beta+3})$ en esa diferencia. Se sigue $a\ge d'\rho^{\beta-1}$ y la comparación logarítmica para todos $h/2\le s\le h$. Las secantes de paso $\rho^{3/2}$ pagan $O(\rho^{3/2}a+\rho^{\beta+5-3/2})=O(\rho^{3/2}a)$. Restando en cero y volviendo a la velocidad se obtiene el error $O(hD_h\rho^{1/2})$ incluso en $|u|\le2h$, por $H\rho\le2h$. Así sirve $d_3=d_2/2$ en (8).

La suma desde $l$ es uniforme porque $\omega_M(l+k\log2)$ domina tanto $\omega_M(l)$ como $(k\log2)^{1/5}$. A radio fijo pequeño $h_*$ el desarrollo integrado de [285, §1] da
$$
 D_{h_*}(p)=2/|p|^3+O(h_*^2+M^{-3}/h_*),
$$
con piso positivo y techo finito. Sumando (8) por mitades y una última razón en $[1/2,1]$ se mantienen ambas cotas. La familia $\log D_h$ es uniformemente de Cauchy, con cola $O(e^{-(d_3/2)\omega_M(l)})$. Al exponenciar se conserva el orden del error y el límite $F_M$ es positivo y continuo. En la segunda desigualdad de (8) se puede poner $h=|u|$ para $u\ne0$ y dividir por $u$. Los dos cocientes tienden a $F_M(p)$, dando directamente $C_M'=V_M''=F_M$ en el interior de la ampliación.

Para $|s|\le h$, la secante de $C_M$ desde $p+s$ hasta $p+s+h$ aproxima $F_M(p+s)$ por (8) centrado en $p+s$. Aplicando (8) en $p$ a ambos extremos aproxima también $D_h(p)$, ya que $|s+h|\le2h$. Las dos estimaciones tienen error $O(e^{-d\omega_M(l)})$. Esto da el módulo de (3). A $h=1/M$ el error del desarrollo integrado es $O(M^{-2})$ y $\omega_M(\log M)\ge H_M$. Resulta la aproximación absoluta sin diferenciar ningún resto.

## 6. Reloj y escalas físicas

Para $K$ real suficientemente grande, [285, (5)] asegura uniformemente la inversión exacta, $B=B_p(K)$ grande y $h=1/B$ dentro de la ampliación. Por (3),
$$
 \frac{B^3}{K}=\frac{w_h(p)}{4h}
  =\frac1{4h}\int_{-h}^h\frac{2}{|p+u|^3}\,du+O(e^{-dH_M})
  =|p|^{-3}+O(h^2+e^{-dH_M}).
$$
La cancelación lineal se hace en la función explícita lisa. La cota bilateral inicial $B\asymp K^{1/3}$ permite cambiar $h^2$ por $O(K^{-2/3})$. La raíz cúbica es Lipschitz en el intervalo resultante y da (4).

Al tomar $p$ en un entorno de $-1$ y variar $M$ se cubre un semieje de precios físicos. Por [208, (3)–(4)] todos los apoyos a $c=M^{-2}$ dan $p_M=-1+O(M^{-3})$ y $v'(r(c))=c$. La positividad de $v''$ da unicidad e inversa diferenciable. Como $G(c)=v(r(c))-cr(c)$ y $g(\ell)=\ell G(1/\ell)$, se tiene
$$
 G'=-r,\quad G''=-1/v'',\quad
 g'=G-cG'=v(r),\quad g''=c^3G'',\quad
 v''(r(c))=M^{-3}V_M''(p_M).
$$
Por (1) y (3), $v''(r(c))=2M^{-3}(1+O(e^{-dH_M}))$ y $\chi(r(c))=M^2(1+O(e^{-dH_M}))$. Esto confirma todos los signos y errores relativos de (9). La identidad de masa da $c\chi=2\mathfrak m_\infty\ge j_p\ge1$, que excluye la constante $1/2$ en el equivalente de $c\chi$.

En lectura confronté las líneas 5–10 de [74 archivada](../../avances/auditoria_kpz/revisadas/74_osbd_v1.md), `408431ab65a73087`, y [74 actual](../../avances/auditoria_kpz/prueba/74_osbd.md), `a6be33d5442d2f38`, con [la lectura de ensamblado, línea 24](../../avances/auditoria_kpz/lecturas/ensamblado.md), `95d70f2bfda0fbe2`. Las definiciones son idénticas y dan $\sigma^3=v''\chi^2/2\sim M$, $\tau=2\sigma^2/\chi\sim 2M^{-4/3}$. Aquí sólo intervienen las definiciones. La revisión no resuelve por sí misma las hipótesis interiores del empalme de [292, §2], ni establece una tasa de convergencia al paisaje a partir de la tasa determinista del reloj.
