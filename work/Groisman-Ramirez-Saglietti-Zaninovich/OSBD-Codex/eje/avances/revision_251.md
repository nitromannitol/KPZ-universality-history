# Revisión adversarial de [251] · Resto de la forma de orden $47/22$

**Dictamen favorable tomando [250, (2)] como entrada.** Revisé [251](251_forma_con_resto_de_orden_47_sobre_22.md), SHA-256 64483f68e35c4b3d90c4448ca90929bd08ecbea334e27ec81849d3d9a29cd8c0. Cotejé las interfaces con [248](248_centrar_antes_de_la_ultima_banda_libre.md), [249](249_test_exterior_de_soporte_pequeno.md) y [250](250_probabilidad_de_activar_los_nodos_seleccionados.md), versiones 466963f942d4039b, ddaf3d3136cedcc1 y bfe9a02ea9cba2c4. La prueba interna de [250] recibió [dictamen favorable separado](revision_250.md) en la versión usada. No encuentro una implicación inválida en el balance, el paso a la forma, el signo o las dos cartas de §5. Queda la pérdida arbitraria en (1). El exponente límite no se obtiene fijando $\Gamma=10/33$.

## 1. Árbol y costos de esquina

Se toman raíces y posiciones deterministas en la ley ordinaria de Poisson de tasa uno, con duración $M\ell$ y todas las pérdidas nulas en inviabilidad completa. Las particiones en filas y las fronteras de aplicación de [248] y [250] también son deterministas. Los dos redondeos diádicos dan $R/M\le\ell^{-\theta}$ y $2H_0>\ell^{1/3}$. La división es exacta y $U$ puede elegirse con los márgenes indicados. Para los padres internos, $-2/3<x\le3\Gamma$.

En [129, (3)] ordenar la izquierda en sentido creciente y la derecha en sentido decreciente deja en la esquina sólo exigencias anteriores a $i$ y posteriores a $j$, en dos intervalos. Se satisface así la restricción de [138, §2] para ampliar **ambas** cotas de [127, (1)] porque $H\le\ell^{1+3\Gamma}\le\ell^{2-\zeta}$. En particular el segundo mayorante por pareja a distancia $h\ge\ell^\iota$ es, salvo pérdida arbitraria, $\ell^{-5/2+p}h^{-1/3}$, pues $1+\sqrt{q_H}\asymp \ell^p$. Hay a lo sumo $h$ parejas que cruzan el corte a distancia $h$. Al sumar $h$ hasta $\ell^\iota$ y $h^{2/3}$ hasta $2l$ se obtienen exactamente los dos términos de §2.

El primer cociente sobre $P_H=H\ell^{-11/6-\Gamma}$ es $\ell^{-1/6+\Gamma+2\iota}/H$, a lo sumo $\ell^{-1/2+\Gamma+2\iota}$. Es crucial que $\iota$ pueda elegirse independientemente del ahorro sobre $2$. El segundo con $l=H/2$ tiene exponente $p+2x/3+\Gamma$, admisible hasta $x=-3\Gamma/2$, incluida la igualdad. Allí no se requieren grupos separados. Para $x>-3\Gamma/2$, con el ancho de [251] la potencia relativa es $p+5y/3-x+\Gamma=0$. Esto es suficiente con la pérdida arbitraria de (2).

## 2. Márgenes en las tres diferencias restantes

Con $x=2p+u$ resulta $y=3(p+u-\Gamma)/5\le x$. Por tanto $l\le H/16$ y cada intervalo conservado tiene entre $7H/16$ y $H/2$ filas. En [129, (3)] los huecos son de $l,l,2l$ filas. Una frontera en la mitad del hueco deja al menos $m=\lfloor l/4\rfloor$ filas libres por lado, con $\max J-f\le H$ y márgenes macroscópicos. No quedan exigencias previas en estas diferencias. El parámetro que se pasa a [248] y [250] es el tamaño **del padre**, incluso si en un padre mayor que $\ell$ cada grupo tiene menos de $\ell$ filas.

Se verifica uniformemente
$$
 1+y>1-3\Gamma/2>6/11>1/2,\qquad
 1+y\le1+3\Gamma/10<12/11<6/5 .
$$
Los pisos mantienen $m\asymp\ell^{1+y}$, así que $m\ge\ell^{1/2}$, $m\le\min(\ell^{6/5},H/4)$. En [152, §1] se puede tomar $c_2=\theta$ o menor, $c_1$ menor que $1/2$ y un grado fijo para la raíz. Estos mismos márgenes sirven en [250] hasta $H=\ell$ y en [248] inmediatamente por encima. Para el test de [249, (1)] en [250, §4] el tamaño real de $J$ difiere de $H$ sólo por un factor acotado arriba y abajo y admite el mismo rango tras reducir el exponente inferior.

De $a_d-\theta=(6\Gamma+4u-p)/20\ge0$ y $s_m\asymp\ell^{5/6+y/3}$ sale
$$
 d\asymp\ell^{5/6+p/4-\Gamma/2-\theta},\qquad
 \frac{d}{\ell^p}\gtrsim\ell^{5/6-13\Gamma/8-\theta},\qquad
 \frac d{\sqrt\ell}\gtrsim\ell^{1/3-\Gamma/2-\theta}.
$$
En el límite $\Gamma\uparrow10/33$, $\theta\downarrow0$, las dos últimas potencias tienen exponentes $15/44$ y $2/11$. Por otra parte
$$
 \frac{B_{\rm tope}}{s_M}
 \lesssim\ell^{2\Gamma-5/6+\xi-\theta/3},
$$
con margen $5/22$ antes de las pérdidas en ese límite. Quedan cubiertos los cargos nulos y $B_{\rm tope}=b=\lceil\ell^\xi\rceil$ de [250] para $H\le\ell$, incluidos $0<\xi<1/4$ y $d\ge\sqrt\ell\,\ell^\eta$ para $\eta$ suficientemente pequeño. Para $H>\ell$ se aplican los cargos de [248] y queda $2b\le d\ell^{-\eta}$. En ambas situaciones $d\le s_m\ell^{-\eta}$ tomando $\eta\le\theta$. En el último padre $B_{\rm tope}/d$ tiene exponente $25\Gamma/8-5/6+\theta>0$ para $\xi$ suficientemente pequeño. La sustitución por [248, (1)] es necesaria para esta elección de parámetros.

## 3. Recuento independiente de las siete potencias

Escribo $h=1+x$, $S=5/6+x/3$, $S_m=5/6+y/3$, $D_d=S_m-a_d$ para las potencias respectivas de $H,s_H,s_m,d$. Se tiene $Q_H=\ell^u$ y $b\asymp\ell^{p+\xi}$. Luego las potencias de $T_H$ y $L_H/P_H$ son
$$
 \begin{aligned}
  p+\xi+S-2D_d&=z+\xi,\qquad
 z=7p/6+u/3-5/6+\Gamma+2\theta,\\
 2(p+\xi+u)-S_m-(x-5/6-\Gamma)&=V+2\xi,\qquad
 V=(6\Gamma+4u-p)/5 .
 \end{aligned}
$$
El factor $\sqrt{Q_H}$ sólo multiplica el término $H^{-2/3}$ y $H^{-1}$ sólo se incluye en $x\le0$. En el orden de la tabla de [251], los exponentes completos de los cocientes se reducen a

| Fila | Potencia, incluidas las pérdidas por $b$ |
|---|---|
| 1 | $2\Gamma-2/3+2\theta+(u-p)/6+\xi$ |
| 2 | $2\Gamma-1+2\theta-2x/3+\xi$ para $x\le0$ |
| 3 | $p/2-5/6+2\Gamma+2\theta+\xi$ |
| 4 | $-4\theta+2\xi$ |
| 5 | $4u/5+11p/20+17\Gamma/10-5/6+\theta+3\xi$ |
| 6 | $V+n z+(n+2)\xi$ |
| 7 | $(u-p)/3-1/3+\Gamma+\xi$ |

Se evalúa en $(p,u)=(0,-3\Gamma/2),(0,0),(3\Gamma/2,0)$ por afinidad en cada tramo, admitiendo el primer extremo por límite. Para las filas 1, 2, 3, 4, 5 y 7, los supremos al llevar $\Gamma$ a $10/33$ y las pérdidas a cero dan $-2/33,-1/11,0,0,-3/44,-1/33$, respectivamente. La fila 3 y el control de $T_H$ imponen el mismo máximo $z_*$. El cero de la fila 4 se retira manteniendo $\theta>0$. En la fila 6 los máximos de $V$ y $z$ pueden estar en puntos distintos. La suma de sus cotas $6\Gamma/5+n z_*$ es una cota superior válida.

Una elección explícita para verificar los cuantificadores es $\Delta=10/33-\Gamma>0$, $\theta=\Delta/10$, de modo que $z_*=-51\Delta/20$ y $3\Gamma+\theta<1$. Con esta elección las filas 1, 2, 3, 4, 5 y 7 tienen margen estricto antes de $\xi$. Se elige
$$
 n=1+\left\lfloor\frac{6\Gamma}{-5z_*}\right\rfloor .
$$
Si $\rho>0$ es el mínimo de los siete márgenes antes de $\xi$, usando la cota suficiente para la sexta fila, se impone $(n+2)\xi<\rho/2$ y se disminuye $\xi$ para los márgenes de §2. Se fija después $\eta>0$ y se toman las pérdidas arbitrarias de los lemas suficientemente pequeñas. En particular $T_H\le1$ para todo padre considerado. Las constantes y el umbral de $\ell$ pueden crecer con $n$ y con $1/\Delta$. El orden de cambios es fijo al tomar el límite en $\ell$ y no se necesita ninguna uniformidad en $n$. Las tres diferencias se pagan en módulo de esperanza. La esquina se paga en esperanza de módulo y allí se conserva la pérdida de (2).

## 4. Calibración, hojas y signo

En el árbol $\Delta_M(A\cup B)=\Delta_M(A)+\Delta_M(B)-\mathbb E_M\delta(A,B)$. Por generación el costo una vez dividido por $R$ es $(R/H)P_H/R=\ell^{-11/6-\Gamma}$ salvo pérdidas arbitrarias. La suma es sobre $O(\log\ell)$ generaciones. [138, (4)] permite $\alpha=3\Gamma<\tau=3\Gamma+\theta<1$, conserva el signo positivo de $\Delta_M(U)/R$ en el costo y agrega el mismo orden $1/(\ell s_R)$. Aquí se usa el centro $\kappa_D p(\ell)$ antes de desarrollarlo.

En las hojas deterministas de tamaño $H_0\le\ell$, [142, (2)] resta las vecinas y las otras diferencias mixtas, con los intervalos interiores deterministas de [141, (1)]. Por [142, (1)] queda tras normalizar $O_\epsilon(\ell^\epsilon H_0\ell^{-5/2})$. En las $R/H_0-1$ fronteras se aplica [127, (1)] a las dos filas sin exigencias anteriores, a costo normalizado $O_\epsilon(\ell^\epsilon H_0^{-1}\ell^{-2})$. Los márgenes sobre $47/22$ son $1/33$ y $13/66$, respectivamente.

Para [144, (1)] con $r=\lceil\ell^{9/8}\rceil$ y $M\ge\ell^{9/5}$ los dos ahorros adicionales sobre $2$ son $3/8$ y al menos $(9/5-9/8)/3=9/40$. Se puede fijar grado $121$ para incluir $N_\ell=\lceil\ell^{120}\rceil$ con el techo. Ambas parejas son interiores con márgenes fijos. La comparación se hace para las medias con signo. Se suman $R-1$ errores y se divide por $R$. Completar la unidad faltante cuesta a lo sumo $C_\epsilon\ell^{-2+\epsilon}/R$ por [127, (1)] o [160, (1)].

La contribución resultante al costo $v=\ell+2\sqrt\ell-g$ es $-\ell^{-2}j(\ell)$. Por [143, (1)] y [160, (1)], el coeficiente de $\ell^{-2}$ en $v$ es $c_{\rm ind}-J_*>0.7785$ por [163, (1)]. En $g$ entra con signo negativo. Los términos desechados de orden $5/2$ con pérdida arbitraria son absorbibles. Para cada $\epsilon>0$ se puede fijar primero $\Delta<\min(2/55,\epsilon/3)$ y asignar el resto de la tolerancia a las pérdidas y la suma de niveles. Se obtiene $11/6+10/33=47/22$, una ganancia de $2/55$ sobre [161, (1)].

## 5. Centros en las dos cartas y umbrales

En la altura, con $k$ columnas y $k-1$ avances, sea $X=(h(t,k)-kg(\ell))/(\sqrt\ell\,k^{1/3})$. Con el centro nuevo la variable es $X+d$ con
$$
 d=k^{2/3}(g(\ell)-g_3(\ell))/\sqrt\ell
      =O_\epsilon(k^{2/3}\ell^{-29/11+\epsilon}).
$$
[75, (1)] se usa en $z-d$, también con el valor crudo $-\infty$ y perfiles medibles elegidos con los relojes. [63, (1)] con $m=\infty$ y ambos perfiles puntuales en cero da la cota de Lipschitz de $F_{\rm GUE}$. Esto justifica la desigualdad de §5 para todo grado fijo.

En [59, (1)] la diferencia de centros es $K(t-s)(g-g_3)+(b_\ell-\beta)\tau(y-x)$. La cota $|b_\ell-\beta|\lesssim\ell^{-2}$ proviene de [115, (2)] con pérdida menor que $1/2$, independientemente de la expansión del valor. La división por $\sigma\sim\sqrt\ell K^{1/3}$ da los dos precios declarados, para $\tau\sim2\ell K^{2/3}$.

En [209, (1)] el centro exacto es $b_\ell T(t-s)+(g-\ell b_\ell)(j-i)$, ya que $v(r)=b_\ell$ y $r=-g+\ell b_\ell$ por [208, (3)]. Escribiendo $\Delta i=j-i$ con los índices efectivos, la diferencia con el nuevo centro es
$$
 (g-g_3)\Delta i+(b_\ell-\beta)\{T(t-s)-\ell\Delta i\}.
$$
En cada compacto fijo $\Delta i=K(t-s)+2K^{2/3}(y-x)+O(1+R)$ y $R=o(K^{2/3})$ por [184, §1]. Por tanto $|\Delta i|=O_{\mathcal C}(K)$ y la llave es $O_{\mathcal C}(\ell K^{2/3})$. Es esencial agrupar primero los dos sumandos de pendiente. Las perturbaciones temporales admitidas conservan los tiempos nominales en el centro. El divisor es $S=\sqrt\ell K^{1/3}$ y se mantiene la reflexión $L(x,s;y,t)=\mathcal L(-x,s;-y,t)$. El acoplamiento de [87, (1)] sirve a ambas cartas con unidades exactas. Los equivalentes deterministas de [59] permiten el cambio de coordenadas que se aproxima a la identidad y la continuidad en compactos. La conclusión de [251] es uniforme en probabilidad sobre compactos fijos, sin trasladar automáticamente la tasa de [209, (2)] en todo su dominio creciente.

Para $\nu<87/22$ se escoge $\epsilon<29/11-2\nu/3$. La contribución de la pendiente tiende a cero porque $\nu<9/2$. Con $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ el criterio $a/(1-a)<87/22$ equivale a $a<87/109$. Es suficiente para ambas lecturas. La igualdad y una eventual optimalidad siguen abiertas por estas estimaciones. El resultado usa el alcance previo de [59], [75] y [209] a grado fijo y conserva separado el acoplamiento con el libre de [116].
