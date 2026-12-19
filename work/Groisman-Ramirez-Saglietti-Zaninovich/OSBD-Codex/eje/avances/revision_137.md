# Revisión adversarial de [137] · Dos correcciones hasta $15/19$

**13 de diciembre de 2026. Dictamen favorable con las entradas indicadas.** Revisé [137](137_dos_correcciones_hasta_quince_diecinueveavos.md), prefijo SHA-256 58821243ae65d400. No encontré una pérdida de potencia, un error de signo ni una incompatibilidad de hipótesis en (1)–(8). Tomo [136, (1)–(2)](136_precio_de_dos_omisiones_en_la_malla.md), versión 5cefd1c4237c5d20, como entrada [revisada por separado](revision_136.md). Verifiqué su aplicabilidad y la función de cada factor en los balances. Esa entrada aporta las ganancias de la rama $-3\Gamma/2<x<0$.

Hay dos precisiones de redacción. En §2 el extremo $x=-3\Gamma/2$ para $E_1$ se entiende como supremo por la derecha de la rama de intervalos separados. En §3 conviene escribir el campo sin interpolar como $(B^{G,{\rm raw}}-\chi_2)/\sigma$ evaluando las puntas con **el mismo** $\tau_{\rm esp}$ de (8). La altura cruda sin centrar ni dividir por $\sigma$ no tiene ese límite. La referencia explícita a [59, (1)] permite la lectura correcta.

## 1. Raíz, telescopado y esquina

Fijo $0<\Gamma<1/6$, $0<\theta<\min(\Gamma/10,(1/6-\Gamma)/10)$ y pongo $\alpha=3\Gamma$, $\tau=3\Gamma+\theta$. Así $0<\alpha<1/2$, $\alpha<\tau<1/2$, y
$$
 \ell^{1+\alpha}/2<R\le\ell^{1+\alpha},\qquad
 \ell^{1+\tau}\le M<\ell^{1+\tau}+1,\qquad R/M\le\ell^{-\theta}.
$$
Se usa una sola raíz de $M$ filas de Poisson independientes de tasa uno en $[0,M\lambda]$, con $\lambda/\ell$ en un compacto positivo. Los costos de todos los nodos de §1 se calculan en esa raíz. Los intervalos, las fronteras, los anchos de malla y los presupuestos son deterministas. Los cortes temporales pueden depender de los relojes. El convenio de cero para todos los costos en inviabilidad de la raíz preserva las identidades de diferencias. Reservando por fila un intervalo sucesivo de longitud $\lambda$ y pidiendo en él una marca de esa fila, la probabilidad de inviabilidad es $\le M e^{-\lambda}$. Las convenciones distintas para costos individuales en otras notas sólo producen errores de potencia arbitraria por momentos del total de marcas.

Por [117, (1)–(2)](117_diferencias_mixtas_con_exigencias_previas.md) y la partición diádica,
$$
 D_U-\sum_{i\in U} c_i
      =-\sum_{P}\delta(A_P,B_P\mid\varnothing),
$$
sumando los padres y llamando $A_P,B_P$ a sus mitades. Basta acotar el módulo de la esperanza de cada interacción y sumar $R/H$ veces por nivel. Sólo en la esquina se pasa a esperanza de módulo.

Comprobé [129, (3)](129_cancelacion_y_expansion_con_error_235_sobre_126.md) expandiendo los costos. Al quitar las últimas $l$ filas de $A$ y las primeras $l$ de $B$, la diferencia de $\delta(A,B)$ con $\delta(A',B)+\delta(A,B')-\delta(A',B')$ es
$$
 D_{A\cup B'}+D_{A'\cup B}-D_{A'\cup B'}-D_{A\cup B}.
$$
Es la interacción de la esquina con $A'\cup B'$ ya exigido. Enumerando la esquina izquierda en orden creciente y la derecha en decreciente, los requisitos previos al par $i<j$ son las filas del padre estrictamente anteriores a $i$ y las estrictamente posteriores a $j$. Son dos intervalos, incluidos los vacíos. Ésta es la geometría precisa de la segunda cota de [127, (1)](127_dos_omisiones_de_optimos_con_visitas_previas.md), versión 1389e6ea8700092d. También vale si $l=H/2$.

En esa nota se usa el **padre** como intervalo $U$ de tamaño $H$. Todos sus sitios tienen margen $\ge M/5$. Se puede fijar un margen de proporción menor y $0<\zeta<1/2-3\Gamma$ para la restricción $H\le\ell^{3/2-\zeta}$. La altura $M$ cumple la ampliación de [127, §1] con $c=\Gamma$ y, por ejemplo, $P=2$. Es legítimo tomar $0<\gamma_0<1/6-\Gamma$ en el umbral de distancia. [127, §3] permite todo exponente fijo positivo allí. El rango literal $\ell^{1/8}/2\le h\le2\ell$ de [01, (1)] no alcanzaría para todas las escalas presentes.

Por cada fila izquierda de la esquina hay a lo sumo una derecha a distancia $j-i=h$ y $h\le2l$. Para distancias menores que $\ell^{\gamma_0}$ se paga $C_\epsilon\ell^\epsilon H\ell^{-2+\gamma_0}$. Para el resto, $1+\sqrt{q_H}\asymp\ell^p$ uniformemente y
$$
 l\ell^{-2}\ell^p\sum_{h\le2l}s_h^{-1}
        \le C \ell^p l^{5/3}\ell^{-5/2}.
$$
Se obtiene (3). Dividiendo por $q_H\ell^{-5/6}$ los exponentes sin pérdidas son $-1/6+\gamma_0<-\Gamma$ y, si $x\le-3\Gamma/2$ con $l=H/2$, $2x/3\le-\Gamma$. Esto incluye $H=2$ y las escalas en que no hay ninguna pareja lejana.

## 2. Intervalos separados y márgenes de potencia

Para $-3\Gamma/2<x\le3\Gamma$ calculo
$$
 y=
 \begin{cases}
    3(x-\Gamma)/5 & (x\le0),\\
    3x/10-3\Gamma/5 & (x>0).
 \end{cases}
$$
En ambas ramas $-3\Gamma/2<y\le3\Gamma/10$, $y\le x$ y $p+5y/3-x=-\Gamma$. Es el exponente de la segunda parte de (3) en unidades $q_H\ell^{-5/6}$. Como $1-3\Gamma/2>3/4$, los pisos mantienen $m\asymp l\asymp\ell^{1+y}$ uniformemente. Además $l\le H/16$ y $m\le H/64$. Los tres términos con signo tienen intervalos de longitudes entre $7H/16$ y $H/2$ y hueco $l,l,2l$ respectivamente. A la frontera entera central le quedan $\ge m$ filas libres a cada lado. Tanto los intervalos como $f-m$ y $f+m$ tienen márgenes proporcionales en la raíz.

Escribo $a=a_d$ de (4). Se obtiene
$$
 a-\theta=
 \begin{cases}
  (3\Gamma+2x)/10 &(x\le0),\\
  3\Gamma/10-x/40 &(x>0).
 \end{cases}
$$
Luego $\theta\le a\le 3\Gamma/10+\theta$, $d/s_m\le\ell^{-\theta}$ y
$$
 d/\sqrt\lambda\ \gtrsim\ \ell^{1/3-4\Gamma/5-\theta},
 \qquad 1/3-4\Gamma/5-\theta>1/6.
$$
Se puede tomar, por ejemplo, $0<\eta<\theta/4$ común y $0<\xi<1/20$ todavía reducible. Los factores constantes y polilogarítmicos caben en los márgenes de potencia. Esta verificación es uniforme incluso si $x$ varía con $\ell$ y se aproxima a un extremo.

* En [126, §§1 y 4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) se imponen los dos intervalos separados con $A_0=B_0=\varnothing$. Para $x>0$ se usa $H_0=H$ y los centros enteros redondeados de esa nota, con $b\le C\ell^{p+\xi}$, $B\le C\ell^{2p+\xi}$. Por $2p\le3\Gamma<1/2$ se cumple $B\le d\ell^{-\eta}$. El apartado §4 cubre los cortes de déficit $\le20B$ en $f$ y la cota inferior suplementaria en $f+m$, pues las alturas exigidas son $\le\ell^{3/2}$ y se conservan los márgenes. Para $x\le0$ valen $H\le\ell$, $b=B=\lceil\ell^\xi\rceil$ y centros cero por [136, §1], pidiendo pérdidas menores que $\xi$ en la regularidad de las caras.
* [130, §1 y (9)](130_dos_cadenas_disjuntas_con_una_salida_comun.md), versión 89ff194cf1a01285, admite estos $m,d$ y el hueco contiene la banda de $m$ filas que termina en $f$. El ensayo de brecha mala produce dos cadenas con salida común elegida con los relojes. El resultado que da la cuarta potencia es (1) de esa nota, aplicado en su §6. La segunda potencia de (2) se refiere al extremo determinista de una sola cara. Para las subbandas de longitud comparable con $m$ se puede reducir el exponente de separación.
* En [134, §§1–3](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md), versión ea0e4100e2c76963, se pueden tomar $c=\Gamma$, $0<c_2<\theta$, $c_0=1/10$ y $c_1=1/2$. Para el intervalo derecho $J$ se usa en (1) su longitud real $h=|J|$, con $h\asymp H$, $l$ de lectura igual a $f$ y $r=\lfloor m/2\rfloor$. Se cumple $\ell^{1/2}\le r\le\min(h,c_0M/20)$ para $\ell$ grande y $f+r\le\min J$. En particular se mantiene la hipótesis de raíz de [133, (1)](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md). El reemplazo (4) de [134] se usa en el producto contra el peso de la malla, preservando la duración. No se deduce de él un nuevo límite superior de $\mathcal D$ para cualquier test.
* En la rama $x\le0$ vale además $\sqrt\lambda\,\ell^\eta\le d$ como pide [136, §1]. Los radios de las dos aplicaciones de remuestreo de esa nota caben uniformemente. En particular $r_1=\lceil(d/\sqrt\ell)^3\rceil\asymp m\ell^{-3a}$ crece como potencia y $r_1/m=O(\ell^{-3\theta})$. Para $r_0=\lceil\ell^\delta\rceil$ con $\delta$ suficientemente pequeño se cumple $r_0\ll m$ y $s_{r_0}\ll d$ con margen de potencia. El factor $q_H^2$ de [136, (1)] sólo se toma en los dos errores de malla. El factor adicional $q_H$ en la duración procede de [136, (2)]. El término residual contra el peso sigue con un solo $q_H$.

## 3. Las cuatro potencias de (5)

Se tiene $m^{2/3}\lesssim\ell^{2/3+\Gamma/5}$, con $2/3+\Gamma/5<5/6$. Tanto en [134, (4)] como en [136, (2)] se absorbe $\ell^{-5/6}$ en $C m^{-2/3}$. Escribo $Q=\ell^u=\min(1,q_H)$. Rehaciendo la sustitución en las dos ramas encuentro estas cuatro contribuciones en el orden de (5), antes de las pérdidas arbitrarias y salvo constantes,
$$
 \frac{b s_M}{d^2}q_H m^{-2/3},\qquad
 \frac{b^2 Q^2}{s_m}\left(\frac d{s_m}\right)^4,\qquad
 \frac{b^3 Q^2 s_M}{s_m d^2},\qquad
 q_H Q H^{-1/3}\frac b{s_m}.
$$
Para $x>0$, $Q=1$ reproduce [130, (9)] con [134, (4)]. Para $x\le0$, $Q=q_H$ da las dos omisiones en los términos segundo y tercero de [136, (1)] y la activación izquierda en la duración de [136, (2)]. El primer término usa siempre un solo $q_H$. En $x=0$ coinciden las potencias de ambos cálculos. No se multiplican probabilidades de testigos como si fueran independientes.

Usando $q_H=\ell^x$, $s_m\asymp\ell^{5/6+y/3}$, $s_M\asymp\ell^{5/6+\tau/3}$ y $d=s_m\ell^{-a}$, divido por $q_H\ell^{-5/6}$ y omito por ahora la parte $\xi$ de la potencia de $b$. Obtengo
$$
 \begin{aligned}
 E_1 &=p-2/3+\tau/3-4y/3+2a,\\
 E_2 &=u-y/3-4a,\\
 E_3 &=3p-x+2u-5/6+\tau/3-y+2a,\\
 E_4 &=p+u-(1+x)/3-y/3 .
 \end{aligned}
$$
En $E_1$ se usó $m$ en la corrección de retardo y en $E_4$ el tamaño del intervalo para la duración. Sustituyendo por separado,
$$
\begin{array}{c|cc}
 &-3\Gamma/2<x\le0 &0<x\le3\Gamma\\ \hline
 E_1+\Gamma&-2x/5+17\Gamma/5-2/3+7\theta/3
             & x/20+17\Gamma/5-2/3+7\theta/3\\
 E_2+\Gamma&-4\theta &-4\theta\\
 E_3+\Gamma&4x/5+16\Gamma/5-5/6+7\theta/3
             &3x/20+16\Gamma/5-5/6+7\theta/3\\
 E_4+\Gamma&7x/15+6\Gamma/5-1/3
             &x/15+6\Gamma/5-1/3
\end{array}
$$
El mayor valor límite de la primera línea se obtiene por la derecha en $-3\Gamma/2$. La tercera y la cuarta crecen hasta $3\Gamma$. Resulta en las dos columnas $E_j+\Gamma\le-\Delta$ con
$$
 \Delta=\min\{4\theta,\ 4(1/6-\Gamma)-7\theta/3,\
              5/6-73\Gamma/20-7\theta/3,\ 1/3-7\Gamma/5\}>0 .
$$
Se puede fijar $0<\xi<\min(1/20,\Delta/12,\epsilon/20)$ y pedir en cada cota final auxiliar una pérdida menor que $\min(\Delta/4,\epsilon/4)$, reduciendo las pérdidas internas según $\xi$. Los factores de $b$ cuestan a lo sumo $3\xi$. Se fijan las potencias de excepción antes de sumar, teniendo en cuenta el grado de la ventana y los momentos. Los márgenes de los insumos son comunes a todos los padres. La esquina admite igualdad en el exponente objetivo, por lo que allí se reserva también parte de $\epsilon$ para los niveles. Como $(R/H)q_H=q_R$ y hay $O(\log\ell)$ niveles, resulta (1) con la pérdida pedida. Esto sólo estima el módulo de la diferencia de medias en un intervalo determinista.

## 4. Transferencia de la media y definición de la forma

Comprobé la interfaz y los precios de [135, (1)](135_transferencia_a_la_escala_de_cada_incremento.md), versión 8dc746dabf92a7c5. Se tiene $0<\alpha<1/2$, $\alpha<\tau<1$ y la ley y márgenes de [128, §3](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md). Basta un $U$ determinista admisible por pendiente, sin exigir que $R$ divida $M$. La transferencia más antigua de [128, (5)] sólo daría aquí una ganancia $\le\theta/3$. Verifiqué por qué [135] conserva $\Gamma$ incluso con $\theta$ mucho menor.

1. En [135, (3)] el radio $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$ con $0<\delta<\min(\alpha/2,\epsilon/10,1/20)$ divide $R$ para $\ell$ grande. El costo del padre es el de los hijos menos el incremento $X_h$ porque se usan los cruces de una única canónica en cada raíz. Al restar los costos individuales de radio $R$ también hay que **restar** los $W_{i,h}$, ya que suman $\widehat c_i^{\,R}-\widehat c_i^{\,r}$. Se conservan las marcas de anclaje, la obligación de visitar $i$ y el mismo tope logarítmico. [06, (3)], [08, (2)] y [112, (2)] dan, a alturas $h$ entre $r$ y $R$, el cambio de pendiente relativo de orden $h^{-1/3}$ y a lo sumo $1+q_h$ omisiones, salvo polilogaritmos para ambas cotas. Los términos $q_h h^{-1/3}$ y $q_h\ell^{-5/6}$ están dominados por $1+\sqrt{q_h}$. Por cancelación del centro en $X_h$ y pérdidas menores que $\delta/2$ se retiran los recortes. Esto vale con error integrable arbitrario también en la raíz de $M_0=\lceil\ell^{120}\rceil$ filas, fijando el grado de ventana para incluir sus tiempos.

2. Para cada raíz de altura $N\in\{M,M_0\}$ y cada $h\le R$, cabe la banda de $9h$ con márgenes al menos $N/10$ para $\ell$ grande. En [12, (2)](12_reinsercion.md) se puede usar el test uno y retardo $\lfloor N/100\rfloor$, menor que media longitud del prefijo y al menos $h\ell^{\theta/2}$. Las dos pendientes son la misma $\lambda$. Se elige un mismo horizonte auxiliar para cada par de reglas homólogas. Los precios $g$ de [12, (G)] para $F_r,X_h,W_{i,h}$ son respectivamente $q_r\ell^{-5/6}$, $q_h/s_h$, $1/(\ell s_h)$. El primero admite el redondeo de [10, (11)] con margen de exponente $<\delta$, y el tercero usa [20, §3] con $r$ diádico en $[\ell,\ell^2]$. Para el segundo se usa [14, (7)](14_separacion_visitas.md) en los vértices deterministas de los recortes, con padre central $h\ge2r$, hijos iguales, $\beta=1$, $c_4<\delta$, $\zeta<1/20$. Por [06, (3)] y [10, (1)] se dispone de $B_u=\ell^{\xi'}(1+\sqrt{q_u})$ con $\xi'>0$ tan pequeño como se quiera. Para $\ell\le u\le h$ vale $B_u/s_u\lesssim\ell^{-3/4+\xi'}$ y la suma diádica de $B_u^2/s_u$ es $O(\ell^{2\xi'}q_h/s_h)$. Los términos de tamaños pequeños quedan absorbidos. El paso a extremos móviles usa [02, §2, (TRm)] sobre el puntaje recortado, legible en las $3h$ filas centrales. Estos precios son válidos para los supremos requeridos por (G).

3. El costo de cambiar la raíz en cada sumando queda en $g\,s_h/s_M$ salvo pérdidas, con $h=r$ en las hojas. Por nivel de $X_h$ se multiplica por $R/h$ y para $W_{i,h}$ por $R$, dando $q_R/s_M$ para cada familia. Las $R/r$ hojas cuestan $O(\ell^{\delta/3}q_R/s_M)$. Eligiendo las pérdidas y $\delta$ pequeños y sumando niveles se obtiene [135, (4)]. Para recuperar $\Delta_M(U)=\mathbb E_M D_U-\sum_{i\in U}\mathbb E_M c_i$ a partir de $\mathbb E_M F_R(U)$ se paga $O_\epsilon(\ell^\epsilon q_R/s_R)$ por [128, (1)] con $c_1<\theta,c_2<\alpha$ y [20, (6)] con radio $R$. Las filas están a distancia $\ge2R$ de las puntas. En la otra raíz, la cota por fila de la prueba de [20, (3)] con test uno y retardo $\lfloor M_0/100\rfloor$, junto con [21, (7)], da $\mathbb E_{M_0}c_i=\kappa_D p(\lambda)+O(\ell^{-30})$ como en [123, §3](123_transferencia_de_la_diferencia_de_medias_a_la_forma.md). Por tanto en cada hoja admisible $U'$ de tamaño $R$ en esa raíz
$$
 \mathbb E_{M_0}D^\pi(U')=R\kappa_D p(\lambda)+\Delta_M(U)
                         +O_\epsilon(\ell^\epsilon q_R/s_R),
 \qquad p(\lambda)=(1+\sqrt\lambda)^{-2}.
$$

4. El árbol de [123, §4] desde $R_3=2^{\lfloor3\log_2\ell\rfloor}$ hasta $R$ tiene hojas admisibles y en cada nodo se exigen **todas** las visitas. Vale [22, (8)] con $c_1<\alpha$, $H_*=R_3$, referencia $\lambda$ y [115, (1)](115_arranque_directo_y_pendiente_de_apoyo.md) para $Y=7/2$. Se mantiene el centro auxiliar de [115, §2] con residuo $\ell^{-10}$ en [22, (A)]. El precio por fila hasta el padre de altura $R_3$ es, salvo pérdidas, $\sum_{h=2R,4R,\ldots,R_3}1/(\ell s_h)\lesssim1/(\ell s_R)$. Por [115, (2), (6)] la calibración respecto de $v(\lambda)$ a la altura $R_3$ cuesta $O_\epsilon(\ell^{-2+\epsilon})$ por fila, pues el cambio de pendiente relativo es $O_{\log}(R_3^{-1/3})$ y $|v'|\lesssim\ell^{-2}$ casi en todas partes. Se usa la estimación simultánea en la caja escogida por la canónica. Como $s_R\le\ell$ el costo queda incluido en [135, (1)].

Con $q_R/R=\ell^{-1}$, $s_R\asymp\ell^{5/6+\Gamma}$, tanto el precio de transferencia como $|\Delta_M(U)|/R$ quedan en $O_\epsilon(\ell^{-11/6-\Gamma+\epsilon})$. Para una pérdida final $\epsilon$ se fija primero $\Gamma$ con $0<1/6-\Gamma<\epsilon/2$, luego $\theta$ en el rango anterior y pérdidas acumuladas menores que $\epsilon/2$. No hace falta uniformidad al variar $\Gamma,\theta$ hacia sus extremos.

Finalmente [03, (7), (13)](03_puente_todas_las_escalas.md) da $\kappa_D p(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}+O(\lambda^{-2})$ con las constantes de [114, §1](114_segundo_termino_de_la_forma_y_centrados.md). El resto es uniforme por comparabilidad. Así se obtiene (6) con $v(\lambda)=\lambda+2\sqrt\lambda-g(\lambda)$ y la forma física de [56, (1)–(2)](56_forma_de_visitas.md).

## 5. Ley puntual, perfiles y campo

En [59, (3)](59_transferencia_osbd.md) se usa $k$ para el número entero de columnas, incluyendo ambas puntas. La diferencia del numerador de (7) respecto del de [59, (3)] vale $k(v_2(\ell)-v(\ell))$ con $\ell=t/k$. Por tanto en (7) se resta $b_P k/\ell^{3/2}$. El denominador es $\sqrt\ell\,k^{1/3}$ y el error normalizado es $O_\epsilon(k^{2/3}\ell^{-5/2+\epsilon})$. Se mantiene la ley de los relojes de Poisson independientes de tasa uno de [59, §1] y el perfil de reinicio $G(1)=0$, $-\infty\le G(i)\le0$ en las demás columnas. El encierro entre semilla y plano da la misma ley límite para elecciones medibles con los relojes. El posible valor $-\infty$ en inviabilidad se interpreta como en [59], con probabilidad tendiente a cero, o se modifica sólo allí.

En el campo, para $T=K\ell$, $z=(x,s;y,t)$, conviene explicitar
$$
 \Phi(x,s)=(Ts+\tau_{\rm esp}x,\lfloor Ks\rfloor),\qquad
 B_2^G(z)=
 \frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_2(z)}{\sigma}.
$$
Las escalas deterministas positivas de (8) son equivalentes a las de [58, §1](58_campo_de_visitas.md), como pide [59, (1)]. Para $B^G$ con centro físico en esas mismas coordenadas y $\beta=1+\ell^{-1/2}$ se tiene
$$
 B_2^G-B^G=
 \frac{K(v_2(\ell)-v(\ell))(t-s)+(b_\ell-\beta)\tau_{\rm esp}(y-x)}{\sigma}
$$
en las evaluaciones finitas. Es importante que el factor $\tau_{\rm esp}$ en el centro sea el de la posición física. La equivalencia asintótica de dos factores distintos por sí sola no acotaría su diferencia en unidades $\sigma$. [115, (2)] con pérdida fija menor que $1/2$ da $|b_\ell-\beta|\lesssim\ell^{-2}$ para todo apoyo. Se obtiene en cada compacto de $s<t$ el precio determinista
$$
 C_{\epsilon,\mathcal C}
  \big(K^{2/3}\ell^{-5/2+\epsilon}+K^{1/3}\ell^{-3/2}\big).
$$
Para $k,K\le\ell^\nu$ con $\nu<15/4$ basta $0<\epsilon<5/2-2\nu/3$ en el primer término, incluido el puntual. El exponente del segundo es $\le\nu/3-3/2<-1/4$. Si $\nu<1$ se puede invocar [59] con el grado $1$.

En el acoplamiento de [58]–[59] la convergencia en probabilidad uniforme en cada compacto sigue valiendo para $B_2^G$, los dos redondeos de tiempo de [59, §2] y simultáneamente todos los perfiles admitidos. En efecto el supremo en perfiles se reduce a los dos extremos y la diferencia de centros es común a todas las evaluaciones. Para las interpolaciones multilineales de mallas deterministas de paso tendiente a cero se usa [59, §6]. En un compacto ampliado, con probabilidad tendiente a uno son finitos todos los vértices para cualquier selección. Allí se preserva el encierro y los pesos convexos de la interpolación sólo añaden el módulo de continuidad del paisaje en la malla. La asignación de cero en vértices inadmisibles o no finitos es inocua para la convergencia. Así se obtiene la ley en $C(\{s<t\})$ con la topología uniforme en compactos incluso para perfiles medibles escogidos vértice por vértice. La formulación para las evaluaciones sin interpolar es la del acoplamiento.

Para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ con $0<a<1$ se tiene $\log_\ell k$ o $\log_\ell K$ tendiendo a $a/(1-a)$. El rango estricto $a/(1-a)<15/4$ equivale a $a<15/19$. El error de (6) no decide el borde ni identifica el coeficiente de orden $\ell^{-2}$. La afirmación de [59] con centro físico para todo $0<a<1$ fijo es independiente de este último cambio de centro.
