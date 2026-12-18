# Revisión adversarial independiente de [366] · Curvatura hasta cualquier potencia menor que uno

**15 de diciembre de 2026 UTC. Dictamen favorable como implicación desde [365, (2)].** Revisé [366, §§1–5](366_curvatura_con_cualquier_potencia_menor_que_uno.md), SHA-256 `34a54b37624bbec6b580af41975a7f5e09194d5ab2bbd81cfb48ddb370dd14c0`. Se sostienen las tres estimaciones de (1) y los errores relativos de §5. No hallé brechas en las dos iteraciones ni un uso de la comparación temporal fuera de su banda polinómica.

## 1. Insumos y versiones

Los identificadores abreviados son prefijos SHA-256.

* [208, (1) y (3)–(5)](208_forma_dual_y_curvatura_media.md) `e6d08132f68154dd` fija la dualidad con el signo de la pendiente, la localización de los apoyos y las dos expansiones necesarias.
* [282, (1), (2) y (4)](282_transitos_en_unidades_del_eje_y_escala_local.md) `3d1fa026e6cc9e0e`, [284, §§2–4](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md) `c4a94a736373f5e1` y [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) `4357eff51d482a00` dan las unidades, los momentos, la construcción con entrada al inicio de una losa y el reloj adaptado.
* [325, (1), (3)–(5) y (9)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) `9c3bed007210d13f`, con [dictamen favorable](revision_325.md) `0b147763dccae370`, da la curvatura clásica con cotas bilaterales, la amplitud acotada por ambos lados y las identidades físicas.
* [356, (1)–(2) y §2](356_tasa_de_potencia_para_el_perfil_y_la_varianza.md) `733ee2be61913f35`, con [dictamen favorable](revision_356.md) `da59bec4b95d56bd`, aporta el perfil con amplitud común. Verifiqué que sustituir en memoria la referencia «§§2–3, 6 y 7.1» por «§§2–3» recupera exactamente el SHA-256 revisado `f3b5eb01426915af055a67b21b10d66cd0c38ee63a8944eeb59069676c091005`.
* [359, (2)](359_el_exceso_de_contacto_a_una_potencia_de_logaritmo_del_flujo.md) `f4823a18f9148d94`, con [dictamen favorable](revision_359.md) `8513903a0029fb10`, da el error del producto de velocidad y varianza. [365, (1)–(2)](365_invertir_el_flujo_y_cortar_en_la_primera_marca_de_entrada.md) `0a99609b86b4df27`, con [dictamen separado favorable desde 364, (1)](revision_365.md) `9c8d38bafd5166c5`, da la comparación temporal de la inversa. Tomo (2) como lema y verifico la inversión de (1) y todos los usos de (2).
* Cotejé en sólo lectura [potencia, §7.3](../../avances/auditoria_kpz/lecturas/potencia.md) `b6560cef93dbce3f` y [transporte_puntual, §7.3](../../avances/auditoria_kpz/lecturas/transporte_puntual.md) `a8d33bae0861f05e`. Se traslada el argumento algebraico y analítico de diferencias altas después de disponer del piso y techo de curvatura. Los exponentes y los precios de los errores se recalculan con lemas del eje.

La dependencia principal está bien ordenada. [325] ya obtuvo el piso, techo y continuidad con la comparación previa de [284] y la identificación a tasa anterior de [305], [323]–[324]. Se puede reutilizar su construcción con [356] y usar el piso en [365]. La comparación temporal de [365, (2)] sólo entra después de probar la regularidad en todos los radios. En [356, §2] las potencias de las comparaciones marcadas de [353, §§3–4](353_tres_filas_para_transferir_la_frecuencia_de_los_exteriores.md) `7d1b081c41fe09dd` y [354, (1) y (4)](354_prolongar_el_empalme_y_comparar_areas_a_tasa_de_potencia.md) `726899f860164c9b` se obtienen con $M_r=c^{-1/2}=M/\sqrt{C_M(p)}\asymp M$, $r/M_r\to-1$ en cualquier ampliación compacta fija. Se puede fijar $b$ en una ampliación desde el comienzo. En el perfil de [356, (2)] se vuelve a la unidad $M$ común.

## 2. Prueba del error espacial

Pongo $p_z=p+Hz$, $H=n^{-1/2}$, $T=n/w_H(p)$, $m=\lfloor C_M(p)T\rfloor$. Con $A_i$ y $X(z)$ de [284, §2], al sumar la entrada $S_{p_z}(i,0)/\sqrt n$ y restar $zi/n$ se cancela exactamente el cambio de precio en la fila de origen. Queda la altura en el destino corregida por $pm-TV_M(p)$ y dividida por $\sqrt n$ en las unidades de [282]. Por la ley ordinaria,
$$
  \mathbb E X(z)
  =\frac{T(V_M(p_z)-V_M(p))-Hzm}{\sqrt n}
  =Q(z)-\frac{z(m-C_M(p)T)}n .
$$
Esto verifica el signo y el tamaño del redondeo. La convexidad da $0\le Q(z)\le |z|$ para $|z|\le1/4$.

La hipótesis de [282, (4)] se satisface con centro $p$ y radio $H$ pues $T w_H(p)=n$. La diferencia entre $m$ y la posición característica a $p_z$ es a lo sumo $n+1$. Por (2) de la misma nota, el desplazamiento del destino cuesta $O_q(\sqrt{n+1})$ en norma de orden $q$ antes de normalizar. Así $\|X(z)\|_q\le C_q$. El fallo de confinamiento de algún origen óptimo en $[-nL,nL]$ tiene probabilidad $\le C_q (L-2)^{-q}$ para $L\ge3$, incluidos empates. Al recortar y poner el piso $-L$ la pérdida absoluta está acotada por $|X(z)|+L$ sobre la unión de ese fallo con $\{X(z)<-L\}$ y vale cero afuera. Cauchy–Schwarz y los momentos de orden arbitrario dan $O_N(L^{-N})$, incluso sin acceso dentro del recorte. Estas cuentas de [284] valen para $n,L$ enteros grandes sin su antigua parametrización por $\rho$.

Con $L=\lceil n^\alpha\rceil\le n$ se cumple $|p_z-p|\le H/4\le(nL)^{-1/4}$. Por [356, (2)] en $[-1,1]$ y cambio de escala browniano se paga $C\sqrt L(nL)^{-e_2}$ en el máximo recortado, que es 1-Lipschitz en la entrada. Se acopla a cada $z$ por separado, independientemente de los relojes de la losa. El precio de $A_i$, la ley de la losa y la amplitud $\Gamma=\Gamma_M(p)$ permanecen fijos al variar $z$. Esto da una única función de comparación. La media es finita por el piso, el máximo afín en [282, (4)] y el supremo browniano.

Para $Z=\Gamma\mathcal B$, la variable $N_*=(Z(L)-Z(-L))/(2L)$ tiene varianza $\Gamma^2/(2L)$ y covarianza con $Z(u)$ igual a $u\Gamma^2/(2L)$ en ambos semiejes. La resta de $uN_*$ deja un residuo independiente de $N_*$. La función antes de convolucionar es $L$-Lipschitz en $z$, incluido el término constante del piso. Una derivada débil acotada por $L$ y $k-1$ derivadas en la densidad normal, con norma integral $\le C_k L^{(k-1)/2}$ por el piso de $\Gamma$, dan $C_k L^{(k+1)/2}$. Así queda probado [366, (2)] con $\alpha/2<e_2-d_0$, $\alpha N>d_0$ y $d_0<1$.

## 3. Primer descenso y márgenes de los compactos

Fijado $0<\gamma<b/2$, se pueden elegir $\gamma/2<d_0<e_2<b/4$. Con $n=\lfloor h^{-2+2\theta}\rfloor$, $H\asymp h^{1-\theta}$ y $z_h=h/H\asymp h^\theta$, el factor que devuelve la diferencia de $Q$ a la de $V_M$ es $H w_H\asymp H^2$ por [325, (3)]. La parte afín desaparece. El error de valores se multiplica por $2^k$ y la integración de la derivada de orden $k$ cuesta $z_h^k$. Resultan las potencias
$$
  (2+2d_0)(1-\theta),\qquad
  2(1-\theta)+k\theta-\alpha(1-\theta)(k+1).
$$
Se hacen ambas mayores que $2+\gamma$ en el orden indicado, primero $\theta>0$ pequeño, luego $k\ge4$ grande y al final $\alpha>0$ pequeño, $N$ grande. El piso de $n$ y el techo de $L$ sólo aportan constantes para $h$ pequeño. Los umbrales separados en [282] y [356] permiten hacer $h$ arbitrariamente pequeño a $M$ suficientemente grande fijo. Se elige $h_0$ de modo que $k z_h\le1/4$ en todo el intervalo.

Al despejar la identidad polinómica de [366, (4)] e iterarla $l$ veces se obtiene exactamente
$$
 \Delta_h^j U
   =2^{-lj}\Delta_{2^l h}^j U
    -\sum_{i=0}^{l-1}2^{-(i+1)j}
         P_j(E_{2^i h})\Delta_{2^i h}^{j+1}U .
$$
En el primer descenso, $a=2^l h\in[h_0/2,h_0]$. El primer término vale $O_j(h^j)$ por acotación uniforme de $V_M$. La suma cuesta $O(h^{2+\gamma})$ por $j-2-\gamma>0$ hasta $j=3$ inclusive. La traslación de cada punto base por el polinomio tiene tamaño a lo sumo $(j-1)2^i h$ y la duplicación en el término inicial mantiene la base. Al encadenar órdenes basta un margen $O(k^2 h_0)$ para todas las traslaciones, los extremos de las diferencias y los centros de (5). Se reserva también margen para $H=O(h_0^{1-\theta})$. Pueden fijarse primero intervalos compactos anidados en el semieje y después disminuir $h_0$ según el orden elegido. El número de duplicaciones, sin cota al tender $h$ a cero, no aumenta el margen exigido.

Al expandir los numeradores en [366, (5)] los coeficientes en orden creciente de posición son $(1,-4,6,-4,1)$ y $(-1,3,-3,1)$. La primera igualdad da un error $O(h^\gamma)$ sumando por mitades hasta el límite clásico de [325]. La segunda, al comparar centros a distancia $h$, da el mismo orden para $V_M''(p+h)-V_M''(p)$. Para $h<0$ basta empezar en el centro menor.

## 4. Inversa en la banda polinómica

En un compacto negativo [208, (5)] da por separado $V_M(p)=-1/p+O(M^{-3})$ y $C_M(p)=p^{-2}+O(M^{-3})$. Para el segundo desarrollo se usa la localización del maximizador $v'(Mp)$ a precio $Mp$. No se deriva un resto. Dado el compacto objetivo se toma un intervalo positivo que contenga con margen su imagen por $-1/p$, y una ampliación positiva para las diferencias. Se elige un intervalo negativo mayor cuya imagen por $-1/p$ cubra estrictamente esa ampliación. Para $M$ grande también la cubre $V_M$, con $C_M$ separado de cero, y $q=V_M(p)$ queda en el intervalo positivo interior. El argumento de §3 se aplica en la ampliación negativa necesaria.

La inversa cumple $F(q)=-1/q+O(M^{-3})$ y $F'(q)=1/C_M(F(q))=q^{-2}+O(M^{-3})$. La fórmula
$$
 F''(q)=-\frac{V_M''(F(q))}{C_M(F(q))^3}
$$
transfiere el módulo del primer descenso, pues $F$ y $C_M$ son uniformemente Lipschitz. Integrar $F''(q+hu)$ contra $(1-|u|)\,du$ en $[-1,1]$ da $\mathcal D_h F(q)$ y el error $O(h^\gamma)$ de (6).

Fijo $\delta<\delta'<1$ con $\delta>0$ y $D_0>1/\gamma$. Con nuevos parámetros en $M^{-D_0}\le h\le 1/M$,
$$
 \tfrac12 M^{2(1-\theta)}\le n\le M^{2D_0(1-\theta)}\le M^{2D_0}.
$$
Se satisfacen todos los umbrales de [365, (2)] con $D=2D_0$, $0<\alpha<1/4$ y $M$ suficientemente grande, ya que $L\to\infty$ uniformemente, $L\le n^{1/4}$ y $kz_h\le1/4$. El paso de $Q$ a $F$ tiene signo negativo y factor $\sqrt n/m$ con $m=\lfloor n^{3/2}\rfloor$. En valor absoluto y tras dividir por $h^2$ cuesta a lo sumo $C h^{-2\theta}$. Esto incluye el redondeo del destino.

Recalculé los cuatro términos de (8), con $K=\lceil(\log M)^{500}\rceil$.

| Procedencia | Cota salvo constante | Radio más costoso bajo (9) |
|---|---|---|
| Recorte | $h^{2\alpha(1-\theta)N-2\theta}$ | $M^{-1}$ |
| Lista temporal | $h^{1-3\theta}\log M$ | $M^{-1}$ |
| Comparación de corriente | $M^{-1}h^{-2\theta-\alpha(1-\theta)}K^{1500}$ | $M^{-D_0}$ |
| Diferencia del comparador suave | $h^{(k-2)\theta-\alpha(1-\theta)(k+1)}$ | $M^{-1}$ |

En la tercera fila basta $1-D_0(2\theta+\alpha)>\delta'$. Junto con $1-3\theta>\delta'$ se logra primero con $\alpha=0$. Se elige luego $k$ con $(k-2)\theta>\delta'$, se toma $0<\alpha<1/4$ suficientemente pequeño y se aumenta $N$. Quedan holguras estrictas para los logaritmos. Todos los parámetros son fijos antes de tomar $M$ grande. Para el segundo descenso, el margen de traslaciones es $O(k^2/M)$, además del margen $O(M^{-1+\theta})$ para las perturbaciones $Hz$.

## 5. Segundo descenso, suma y consecuencias físicas

En la identidad iterada de §3 elijo ahora $l=\lfloor\log_2(1/(Mh))\rfloor$. Así $a=2^l h\in[1/(2M),1/M]$ y todos los pasos entre $h$ y $a$ permanecen en la banda. Para $R=F+1/q$ se tiene $\|\Delta_a R\|_\infty\le C aM^{-3}$ por el control de $R'$. Las otras $j-1$ diferencias sólo cuestan $2^{j-1}$. La parte suave cuesta $O_j(a^j)$, luego para $j\ge4$
$$
  2^{-lj}|\Delta_a^j F|
   \le C_j 2^{-lj}(a^j+aM^{-3})
   \le C_j 2^{-l(j-2)} h^2 M^{-2}.
$$
La suma de términos intermedios usa $\sum_i2^{-i(j-2)}<\infty$ y da el costo $O(h^2M^{-\delta'})$ hasta orden cuatro. El extremo inferior del intervalo terminal importa en la comparación $aM^{-3}\le 2a^2 M^{-2}$. El orden cuatro basta para la suma de radios y evita exigir la misma cota terminal para el orden tres.

En $a=1/M$ se tiene exactamente $\mathcal D_a(-1/q)=-2/[q(q^2-a^2)]$, mientras que $|\mathcal D_a R|\le2\|R'\|_\infty/a$. Por tanto el error inicial respecto de $-2/q^3$ es $O(M^{-2})$. Por la primera identidad de (5), al ir por mitades hasta el último radio $\ge M^{-D_0}$, cada cambio cuesta $O(M^{-\delta'})$. Quedan a lo sumo $(D_0-1)\log_2 M$ cambios y un radio final menor que $2M^{-D_0}$. La comparación con $F''$ allí cuesta $O(M^{-D_0\gamma})$. En conjunto,
$$
 |F''(q)+2/q^3|\le C\big(M^{-2}+M^{-\delta'}\log M+M^{-D_0\gamma}\big)
 \le C_\delta M^{-\delta}.
$$
Para que la constante dependa sólo del compacto y de $\delta$ puede fijarse una vez $\gamma=b/4$ para esta parte. Al volver con $q=V_M(p)$, el término principal de $-C_M(p)^3 F''(q)$ es $2p^{-6}/(-1/p)^3=2/|p|^3$. Los reemplazos de $C_M,V_M$ cuestan $O(M^{-3})$.

Para $B=B_p(U)$, el umbral del tramo constante de [285, §2] es uniformemente acotado. Con $h=1/B$, [325, (4)] garantiza $h^2=O(U^{-2/3})$ independientemente del tamaño de $M$. Se cumple
$$
  \frac{B^3}{U}=\frac{1}{4h}\int_{-h}^{h}V_M''(p+s)\,ds
     =|p|^{-3}+O_\delta(h^2+M^{-\delta}).
$$
La cancelación lineal es la del término principal suave al promediar simétricamente. El error uniforme de curvatura conserva su orden. La raíz cúbica es Lipschitz en el rango obtenido.

Finalmente $M=c^{-1/2}$ y [208, (4)] dan $p_M=r(c)/M=-1+O(M^{-3})$. Para $0<\epsilon<1/2$ se toma $\delta=1-2\epsilon$, y valores mayores de $\epsilon$ siguen por debilitamiento. Así $v''(r(c))=M^{-3}V_M''(p_M)$ tiene principal $2c^{3/2}$. Por [359, (2)] y [208, (4)], $c\chi(r(c))=1+O(K^{1500}/M)$, con principal uno en la normalización por fila. Ambos errores relativos son $O_\epsilon(c^{1/2-\epsilon})$. La dualidad da $G'(c)=-r(c)$, $G''(c)=-1/v''(r(c))$ y $g''(\ell)=c^3G''(c)$ con $\ell=1/c$. Los principales son negativos, $-1/(2c^{3/2})$ y $-1/(2\ell^{3/2})$. Al sustituir en $\sigma^3=v''\chi^2/2$ y $\tau=2\sigma^2/\chi$ resultan $c^{-1/6}$ y $2c^{2/3}$ con el mismo error relativo.

**Alcance.** Las cotas son uniformes sobre compactos fijos de precios reducidos en el semieje abierto, para magnitudes deterministas obtenidas de la ley ordinaria. No requieren un acoplamiento simultáneo de los precios. No se obtiene el extremo $\delta=1$, una cota hasta $p=0$ ni una tasa de convergencia de la ley del paisaje.
