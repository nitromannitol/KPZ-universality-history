# Revisión adversarial de la transferencia a OSBD hasta $9/11$

**13 de diciembre de 2026.** Versión de [17](17_campo_9_11.md) con SHA256 f831ec1565c98e137fe3e7ca42364c71ae63ee501748b16e9090c9a396e36fa1. Numeración sin prefijo según esa versión.

**Dictamen favorable a (1)–(8).** Tomo como entradas [16, (1)](16_dos_etapas.md), incluido su alcance en compactos y grados de ventana, [15, (3)](15_centro_canonicidad.md), [08, §§1–2](08_geometria_minima.md) y los resultados del libre [M, (3.1), Prop. 14.14](../notas/osbd_revised.md). El rango es el mismo para la ley puntual y el campo reiniciado, $0<a<9/11$ fijo y las secuencias de [17]. En §§3–4 preciso la recuperación de los relojes del acoplamiento y la convención para $K$ no entero. En §5 separo una salvedad sobre el comentario del umbral. La cota (7) por sí sola da una escala de error, sin demostrar una variación efectiva. Doy allí una prueba adicional de una variación efectiva del centro a lo largo de una sucesión crítica, para auditar aparte si se incorpora.

## 1. El centro y los dos signos

(1) se evalúa en una raíz determinista con filas Poisson de tasa uno independientes. Se impone el paso por las $R$ filas del bloque entre los últimos cruces de **la misma** canónica madre. La pendiente $\lambda$ es tiempo por fila. En la ley física de cada caja, su extremo temporal inferior se excluye y el superior se incluye en la orientación reflejada. [15, (3)] da en cada una de las etapas de [16]
$$
 |v_R(\lambda)-v_0(\lambda)|\le C_\epsilon\ell^\epsilon e_R/R.
$$
Como $e_{R_p}/R_p\asymp\ell^{-(p+1)/2}$ para $p=8/3,3$, los errores respectivos son $O_\epsilon(\ell^{-11/6+\epsilon})$ y $O_\epsilon(\ell^{-2+\epsilon})$. Se obtiene (2). El centro de altura **resta** el costo. Sustituir éste por los dos términos explícitos produce una cota de error normalizada $O_\epsilon(k^{2/3}\ell^{-7/3+\epsilon})$ a un punto. La restricción $a<7/9$ de esa sustitución corresponde a la garantía de la estimación.

**Signo alto de $E^G$.** En la representación de [M, (2.8)] una cadena que toma una marca en cada fila puede salir de cada fila anterior a $M$ en la última marca que tomó en ella. Esas horas aumentan estrictamente y la penúltima salida es estrictamente anterior al extremo superior porque aún falta una marca en $M$. Esto funciona aunque la última marca ocurra en ese extremo. Completar hasta el final recoge al menos el peso de la cadena. La semilla admite ese recorrido, con lo cual
$$
 E^G\le E^S\le D_{\{1,\dots,M\}}.
$$
La inviabilidad de las visitas completas se descarta simultáneamente por [16, (1)]. No se integran alturas infinitas. Para $M=1$ no hay salidas obligadas.

**Signo bajo de $E^G$.** Por [M, (2.9)] se tiene $E^G\ge E^F\ge0$. Hasta $M\le\ell$ basta $M\mathfrak v_\ell(\lambda)\le C$. Para $M>\ell$ se puede suponer $E^F\le Cq_M$ donde $q_M=M/\ell$. Sea $j$ la fila terminal de cualquier óptimo plano. Su peso no supera el libre de $j$ filas a duración $V=M\lambda$. Si $j\le M/2$, incluso el libre hasta $\lceil M/2\rceil$ pierde respecto del de $M$ filas al menos $cM\sqrt\ell-K_{\log}s_M$, con $K_{\log}$ polilogarítmico y $s_M=\sqrt\ell M^{1/3}$. Se usaron las dos colas de [08, §1] en malla entera con redondeo interior y exterior, en pendientes comparables. Esta pérdida supera $Cq_M$. Para $j>M/2$, las mismas cotas, simultáneas antes de seleccionar $j$, dan
$$
 c\sqrt\ell(M-j)\le 2\sqrt V(\sqrt M-\sqrt j)
 \le Cq_M+K_{\log}s_M.
$$

El óptimo plano visitó las filas $1,\ldots,j-1$ al salir de ellas. Su prolongación con tiempos vacíos después de $j$ es testigo de $D_{\{1,\ldots,j-1\}}\le E^F$ en la caja **de $M$ filas**. Se aplica [16, (1)] en esa misma caja, con la pendiente original, sin condicionar en $j$. La diferencia de centros cumple
$$
 (M-j+1)\mathfrak v_\ell(\lambda)
 \le C K_{\log}(\ell^{-1}+M^{1/3}/\ell+q_M\ell^{-3/2})
 \lesssim K_{\log}e_M ,
$$
pues $\ell^{-3/2}\le M^{-1/3}$ para $M\le\ell^{9/2}$. Esto da (3) con los dos signos y todos los perfiles.

## 2. Ley puntual

Se toman $k$ natural y tiempos deterministas, con $\ell=t/k$. Para cada sucesión permitida, $k=\ell^{\nu+o(1)}$, $\nu=a/(1-a)$, y cabe elegir $\nu<Y<9/2$. En el acoplamiento de [M, (2.16)–(2.17)] la diferencia en (4) es $(k\mathfrak v_\ell(\ell)-E^G)/\sigma_0$. La reflexión preserva el perfil y el peso a la vez para todos los perfiles. La escala $\sigma_0=\sqrt\ell\,k^{1/3}$ da los márgenes de potencia
$$
 1/2+\nu/3,\qquad 1-\nu/6,\qquad 3/2-\nu/3 .
$$
Los tres son positivos. Con $\epsilon$ menor que el mínimo, dejando holgura para el $o(1)$ del exponente de $k$, la discrepancia cae como potencia fuera de un fallo de potencia arbitraria. Como $k\to\infty$ y $tk\to\infty$, [M, (3.1)] se aplica con $\widehat\sigma^3=\sqrt{t/k}(\sqrt t+\sqrt k)^2$. Su cociente con $\sigma_0^3$ es $(1+\ell^{-1/2})^2$. Resulta (5) por convergencia en probabilidad de la discrepancia, incluso con un perfil elegido mediblemente a partir de los relojes. La tasa anterior se refiere a (4), sin tasa de convergencia a Tracy–Widom.

## 3. Campo original, extremos marcados y par de redondeos

La fórmula de [M, §14.2] en filas $i,\ldots,j$ es
$$
 B^{G,{\rm raw}}((u,i),(v,j))
 =\max_{i\le p\le j}\{G(p-i+1)+B^{S,{\rm raw}}((u,p),(v,j))\}.
$$
A extremos temporales de malla determinista, casi seguramente sin marcas, reflejar $(u,i)\mapsto(-u,-i)$ en toda la ventana produce las filas y tiempos de [M, (2.10)–(2.14)] tras trasladar el origen de cada caja. La fila terminal reflejada es $d=j-p+1$ y el aporte $G(p-i+1)=G(M-d+1)$ con $M=j-i+1$. Las leyes de las filas se preservan y el evento de (3) vale para todos esos pares de vértices a la vez.

**Prueba contra un atajo en los extremos.** En dos filas, con una única marca de la segunda fila en $u$, la semilla de $[u,v)$ puede llegar en $u$ y da altura 1. En la caja reflejada esa marca queda en la primera fila en la hora final. La semilla reflejada exigiría una salida de la primera fila estrictamente anterior a esa hora. Es inviable. Por eso la identidad de reflexiones a tiempos deterministas no se aplica directamente a todos los tiempos elegidos mirando las marcas. El encierro de [17] resuelve este caso.

En una ventana de $N$ filas y longitud temporal $W$, la unión sobre las celdas de paso $\Delta$ da probabilidad $\le C(W+\Delta)N^2\Delta$ de alguna celda con dos o más marcas por el segundo momento factorial de Poisson. Para grados de ventana fijos, $\Delta=\ell^{-B}$ con $B$ grande permite cualquier potencia de excepción. Con las filas intactas, el valor de cada perfil crece por inclusión del intervalo de tiempo. Se conserva la opción de inicio en $p$, se prolonga en $p$ y en $j$, y sigue admitida una llegada inicial en $u$. El libre entre los dos redondeos cambia a lo sumo en dos por eliminación de marcas. Con $D_{\rm ext},D_{\rm int}$ usados aquí sólo para los defectos de OSBD redondeados, resulta
$$
 D_{\rm ext}-2\le P^{\rm raw}-B^{G,{\rm raw}}\le D_{\rm int}+2.
$$
El argumento evita acotar la variación de la altura de semilla al borrar marcas.

En un compacto $\mathcal C\subset U$ la duración $h=t-s$ está separada de cero y $|\zeta|=|y-x|$ es acotada. Las ventanas necesarias crecen como potencias de $\ell=T/K$. Las filas son las de ambos extremos incluidos, de modo que en los dos redondeos
$$
 M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1=Kh+O(1),\quad
 V=Th+\tau\zeta+O(\Delta),\quad
 \left|\frac{V}{M\ell}-1\right|\le C_{\mathcal C}K^{-1/3}.
$$
Para $n$ grande $M\le\ell^Y$ con el mismo criterio de §2. Aplicando [15, (3)] a $V/M$ y $\ell$ se obtiene (7) con el sumando $O(\ell^{-1})$ de la longitud en filas y los otros dos de la pendiente. Tras dividir por $\sigma\asymp\sqrt\ell K^{1/3}$, el residuo de pendiente vale $O_\epsilon(K^{2/3}\ell^{-23/2+\epsilon})$. El término principal está acotado por $C_\epsilon K^{1/3}\ell^{-3/2+\epsilon}$. Por los márgenes de §2 ambos son despreciables, al igual que $2/\sigma$ y el error normalizado de (3). Así se prueba (6) porque
$$
 B_n^G-P_n=\frac{Kh\mathfrak v_\ell(\ell)-(P^{\rm raw}-B^{G,{\rm raw}})}{\sigma}.
$$
El mismo $K,T,\ell$ se conserva en todos los rectángulos y en ambos redondeos.

**Parámetro $K$.** [M, §14.2] fija $K$ natural. Si en [17] se admiten $K>0$ reales, se pone $K'=\lfloor K\rfloor$, $d=K'/K$ y $T'=dT$. Así se conservan $\ell,\beta$ y $\tau'=d^{2/3}\tau$, $\sigma'=d^{1/3}\sigma$. El cambio $(x,s)\mapsto(d^{-2/3}x,d^{-1}s)$ y el análogo en el extremo final preservan exactamente tiempos, filas y los dos centros. Los campos originales son $d^{1/3}$ veces los nuevos en los puntos transformados. Este cambio tiende localmente a la identidad. El resultado del libre para enteros y la continuidad del paisaje alcanzan también para esta convención.

## 4. Reconstrucción de los relojes y sentido de la convergencia

Para la ley condicional conviene indicar los datos medibles que se conservan. Es suficiente la construcción en el espacio de gráficos cerrados de [revisión de 06, §6](revision_06.md) y [revisión de 08, §7](revision_08.md), con la vertical compactificada en ambos extremos. La convergencia de gráficos al de una función continua finita excluye cualquier desviación uniforme sobre un compacto, por extracción de las bases y valores. No hace falta una ley boreliana del campo con saltos para la métrica uniforme.

**Alternativa explícita a partir de [M, Prop. 14.14].** Para cada $n$ basta el vector de evaluaciones del libre en el conjunto numerable
$$
 D_n=\left\{
 \left(\frac{u-Ts}{\tau},s\,;\,\frac{v-Tt}{\tau},t\right):
 u,v,s,t\in\mathbb Q,\ u<v,\ s<t
 \right\}.
$$
En efecto para cada fila $i$ se pueden elegir racionales $s<t$ en $(i/K,(i+1)/K)$. El valor sin centrar en esos puntos es exactamente $Q_i([u,v))$. La ley numerable conjunta de [M, Prop. 14.14] conserva todas esas cuentas. El mapa de una configuración de relojes al vector es boreliano, por evaluación en cajas finitas, e inyectivo por las cuentas en intervalos racionales. Tiene inversa boreliana sobre su imagen por Lusin–Souslin, pues las configuraciones localmente finitas de cada fila y el producto numerable son espacios estándar de Borel. Aplicando esa inversa se recuperan relojes con la ley gráfica de cada $n$, con acuerdo en todas las evaluaciones de $D_n$ casi seguramente.

Para verificar que el libre reconstruido $P_n'$ converge en el acoplamiento, sea $\mathcal C'$ un compacto con $\mathcal C\subset\operatorname{int}\mathcal C'\subset\mathcal C'\subset U$. Cada punto de $\mathcal C$ se aproxima, para $n$ fijo suficientemente grande, por puntos de $D_n\cap\mathcal C'$ con las mismas filas y tiempos físicos racionales que se acercan a los dos tiempos desde abajo. Se aproximan $s,t$ en las celdas correspondientes de los pisos, por dentro incluso en las fronteras. Por finitud local en esas filas, las marcas de $[u,v)$ son finalmente las mismas, también cuando $u$ o $v$ son marcas. El centro es continuo. Con la continuidad del paisaje,
$$
 \|P_n'-\mathcal L\|_{\mathcal C}
 \le \sup_{D_n\cap\mathcal C'}|P_n-\mathcal L|\longrightarrow0
 \qquad\text{casi seguramente}.
$$
Este argumento no exige que la versión inicial del libre en el acoplamiento esté determinada en todos sus puntos por las evaluaciones numerables. Se forma ahora OSBD con los relojes recuperados. La igualdad de la ley gráfica por $n$ transfiere (6), y el triángulo da (8) **en probabilidad**. Se preserva la ley por índice, sin imponer que los relojes reconstruidos sean comunes entre índices.

En (6) y (8) el supremo en perfiles se realiza en $S$ o $F$. Las evaluaciones son conjuntamente borelianas en configuraciones y parámetros por la descripción finita en cada caja acotada. Las proyecciones sobre parámetros de $\mathcal C$ dan sucesos universalmente medibles. Se toma la compleción. En la interpolación de [17], la sustitución por cero de los valores no finitos puede destruir la monotonía en perfiles. Se usa sólo donde todos los valores pertinentes son finitos, lo que ocurre simultáneamente con probabilidad tendiente a uno por la cota para semilla. Allí el máximo de las cuatro discrepancias cruzadas entre crudo e interpolado de $S,F$ domina el supremo en perfiles y satisface la misma cota con el módulo del paisaje a distancia $2/n$, diámetro de la celda en dimensión cuatro. Se puede poner $+\infty$ en el fallo. Esa mayorante depende sólo de los relojes y por tanto controla también la distancia en la ley original.

Las interpolaciones son borelianas en $C(U)$ por continuidad de sus trayectorias y medibilidad de una base numerable de evaluaciones. Para cualquier elección medible $G_n$, en la ley original $\|I_n^{G_n}-I_n^S\|_{\mathcal C}\to0$ en probabilidad por el encierro entre extremos en los vértices de $\mathcal C'$ y (6). La convergencia a $\mathcal L$ para $I_n^S$ en el acoplamiento, un agotamiento compacto y esa comparación dan la convergencia débil de $I_n^{G_n}$ en $C(U)$. No se impone una elección independiente del entorno. El enunciado se refiere a reinicios del perfil en cada origen.

## 5. Qué se puede probar sobre el comentario del umbral

En $\nu=9/2$ el cociente $K^{1/3}\ell^{-3/2}$ puede ser de orden uno. Esto es una obstrucción al **cálculo de error** de (3) y (7). El módulo de [15, (3)] es una cota superior con pérdida. Por sí solo no acredita que la variación real del centro tenga ese tamaño. Tampoco se puede derivar el resto de (2). A escala relativa $\ell^{-3/2}$, la variación esperada del término $\kappa/\lambda$ es de orden $\ell^{-5/2}$, menor que el resto disponible. Si se desea conservar sólo las entradas usadas en §§1–4, basta decir que en esa escala la cota deja de garantizar un cambio de centro despreciable.

**Resultado adicional sobre el centro determinista.** Usando también [12, (2)](12_reinsercion.md), se puede demostrar que existe una sucesión determinista con $K=\lfloor\ell^{9/2}\rfloor$, $T=K\ell$ y $z=(0,0\,;\,1,1)$ tal que, con los redondeos de filas de [17],
$$
 \frac{(K+1)\mathfrak v_\ell((T+\tau)/(K+1))-K\mathfrak v_\ell(\ell)}
      {\sigma}
 \longrightarrow -2\kappa .                                      \tag{R}
$$
En $z=(0,0\,;\,0,1)$ el mismo cociente, con $T$ en lugar de $T+\tau$, tiende a cero. Este es un resultado de existencia para la función (1), sin afirmar una expansión en cada sucesión ni control de OSBD en el extremo.

**Comparación en un intervalo donde $R$ es fijo.** Sea $L=2^{m/3}$, $m$ entero tendiendo a infinito, y $1<c<2^{1/3}$ fijo. Para todo $x\in[L,cL]$ se usa el mismo $R=2^m=L^3$ en $\mathfrak v_x$. Afirmo que
$$
 \sup_{x,\lambda\in[L,cL]}|\mathfrak v_x(\lambda)-\mathfrak v_L(\lambda)|
 \lesssim L^{-31}.                                                \tag{S}
$$
Para probarlo se aplica [12] con parámetro común $L$, $r=R$ y una banda de $9R$ filas. Como puntaje se toma la pérdida de las visitas completas del bloque central de $R$ filas entre los últimos cruces de la canónica de la banda, truncada a $L^{10}$ incluso en inviabilidad. Se usa cero si la banda no tiene duración. Es una función boreliana de la palabra y los extremos, invariante por traslación, independiente de $\lambda$. Cumple (G) trivialmente con $g=L^{10}$. Aquí no se suman puntajes ni se necesita [13].

Para $M_x=\lceil x^{120}\rceil$, la banda centrada en el bloque de (1) deja márgenes comparables con $M_x$. Se escoge un solo horizonte para todos esos grados polinómicos. Por [12, (2)] con test uno, $m'=\lfloor M_x/10\rfloor$ y pérdida $L$, la diferencia entre la media del puntaje en la raíz física y la media común $z_R(\lambda)$ es a lo sumo
$$
 C L^{11}(R/m')^{1/3}\lesssim L^{-28}.
$$
El parámetro $x$ cambia la altura física, sin tocar la regla de la banda ni la media de referencia. En las raíces de pendiente $\lambda$, [08, (2)] da duraciones características en la banda y el bloque. La canónica restringida es hereditaria. En el bloque [16, (1)] con parámetro $L$ y, por ejemplo, $Y=4$ da costo $\le C L^2+C_\epsilon L^{1+\epsilon}$, usando la cota de tamaño de [15, (3)]. Sólo se invoca [16] en altura $R=L^3$, dentro de una ventana que contiene tiempos de orden $L^{121}$. Así los topes $L^{10}$ y $x^{10}$ dan el mismo valor salvo excepción arbitraria, que se paga con $O(L^{10})$. Resulta
$$
 |R\mathfrak v_x(\lambda)-z_R(\lambda)|\lesssim L^{-28}.
$$
Las constantes son uniformes para cada $x,\lambda$ deterministas del intervalo. Se aplica también en $x=L$ y se divide por $R$ para obtener (S).

**Secante en una pendiente central elegida determinísticamente.** Poner
$$
 \psi(x)=x+2x^{-1/2}(1+x^{-1/2})^{1/3}.
$$
Se parte de $x_0=L$ y se itera $x_{i+1}=\psi(x_i)$ hasta el último $x_N\le cL$, con $cL-x_N=O(L^{-1/2})$. La función $\mathfrak v_L(\lambda)$ es continua en $\lambda$ por la mezcla de palabras de [revisión de 15, §1](revision_15.md). En $[L,x_{N-1}]$ consideremos
$$
 A(x)=\frac{\mathfrak v_L(x)-\mathfrak v_L(\psi(x))}
                {x^{-1}-\psi(x)^{-1}} .
$$
Es continua. La media de $A(x_i)$, $0\le i<N$, con pesos positivos $x_i^{-1}-x_{i+1}^{-1}$ es
$$
 \frac{\mathfrak v_L(L)-\mathfrak v_L(x_N)}{L^{-1}-x_N^{-1}}
 =\kappa+o(1)
$$
por (2), ya que el denominador es comparable con $L^{-1}$. Por valor intermedio existe $\ell\in[L,x_{N-1}]$ con $A(\ell)$ igual a esa media. Se elige uno por cada $m$. Como $\ell^{-1}-\psi(\ell)^{-1}\sim 2\ell^{-5/2}$, (S) da
$$
 \mathfrak v_\ell(\ell)-\mathfrak v_\ell(\psi(\ell))
    =(2\kappa+o(1))\ell^{-5/2}.
$$

**Filas y pendiente efectivas.** Con $K,T,z$ de (R),
$$
 \frac{T+\tau}{K+1}
 =\frac{\ell+2\ell K^{-1/3}(1+\ell^{-1/2})^{1/3}}{1+1/K}
 =\psi(\ell)+O(\ell^{-7/2}).
$$
Este último cambio cuesta $O_\epsilon(\ell^{-11/2+\epsilon})$ en $\mathfrak v_\ell$ por [15, (3)]. El mismo precio basta para pasar de $\ell$ a $T/(K+1)$ en el otro punto. Finalmente $\sigma\sim\ell^2$, $K\sim\ell^{9/2}$ y la fila extra aporta $O(\ell^{-1})$ en altura. Esto prueba (R) y la afirmación para desplazamiento cero.

El ejemplo impide absorber simultáneamente esas dos variaciones de **esta función de centro** mediante una sola corrección dependiente de $h=1$ a lo largo de toda sucesión crítica. Queda abierta la conducta del defecto físico en ese régimen. La reconstrucción numerable de §4 y la prueba (R) son argumentos adicionales de este dictamen. Las conclusiones de [17, (1)–(8)] no precisan (R).

