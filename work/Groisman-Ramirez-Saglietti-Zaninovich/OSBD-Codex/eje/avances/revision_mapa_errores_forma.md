# Revisión independiente del mapa de errores de la forma física

**Dictamen favorable con una precisión menor de frontera.** Revisé el [mapa](mapa_errores_forma.md), versión SHA-256 3a249586c0f6c54f7f9944957e74fa661d40243743b459b91c1f44da491d2ba4, §§1–3 y el cálculo de umbrales de §4. Rehice el balance a partir de los lemas anteriores, en particular [156, (1)] y [138, (4)], y lo cotejé con [157](157_reducir_la_forma_a_una_pareja_con_error_de_orden_veintiun_decimos.md), [160](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) y [161](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md), versiones f83216a8fc8c0283, 1372af17861c2b17 y d76daca9c3cc9f84. No encontré una brecha en el exponente $21/10$, los signos, las dos restricciones activas ni los umbrales de convergencia. Las propuestas de §4, puntos 1 y 2, quedan fuera de este dictamen.

En la tabla de §2, para la primera parte de la esquina basta $3\delta_0\le1/3$ si se admiten pérdidas arbitrarias. La desigualdad estricta escrita allí da margen de potencia, que en el rango efectivo de [157] sobra. Recomiendo agregar «para tener margen» y explicitar al comienzo de la tabla $1/4<\Gamma<4/15$ y $0<\theta<\min(10^{-3},(4/15-\Gamma)/10)$ fijos, como en [157, §1]. Las constantes pueden depender de estos parámetros.

## 1. Signo y normalización

Los relojes son independientes de tasa uno. Los extremos de la raíz y el intervalo central se fijan de antemano. Las pérdidas de cada subconjunto se miden en la raíz entera de duración $M\ell$ y se anulan **todas** en inviabilidad completa. Así las identidades de [117, (1)–(2)] persisten en la excepción. Para distinguir esta convención de la de [56, (2)], en inviabilidad el libre menos el máximo de visitas con piso cero es el libre. El precio de ese cambio en las raíces usadas es menor que cualquier potencia por la cola de la suma de $M$ exponenciales y los momentos del total de marcas. $\ell+2\sqrt\ell$ y $g(\ell)$ son formas límite por fila, por [67, (2)] y [56, (1)–(2)].

Para $\Delta_M(I)=\mathbb E_M D_I-\sum_{i\in I}\mathbb E_M c_i$ y dos hijos consecutivos $A,B$ se tiene
$$
 \Delta_M(A\cup B)=\Delta_M(A)+\Delta_M(B)-\mathbb E_M\delta(A,B\mid\varnothing).
$$
Al agregar $j$ al prefijo $[a,j-1]$ de una hoja y recorrer ese prefijo en orden decreciente, el término restado es $Z_{j-1}+\sum_{i=a}^{j-2}\delta(i,j\mid[i+1,j-1])$, por [142, (2)]. La calibración [138, (4)] agrega $\Delta_M(U)/R$ al centro individual para obtener el costo. De aquí proviene el signo menos ante la media de la pareja en el costo, y el signo más en $g$.

En [157, (1)] se admite $M'=N_\ell=\lceil\ell^{120}\rceil$ tomando por ejemplo $P=121$, con $i'=\lfloor N_\ell/2\rfloor$ y márgenes proporcionales. [160, (1)] usa esa pareja determinista sin otras visitas. Con $p(\ell)=(1+\sqrt\ell)^{-2}$ resulta
$$
 \begin{aligned}
 v_{\rm cost}
   &=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                  +O_\epsilon(\ell^{-21/10+\epsilon})\\
   &=\kappa\ell^{-1}-b_P\ell^{-3/2}
              +(c_{\rm ind}-J_*)\ell^{-2}
                  +O_\epsilon(\ell^{-21/10+\epsilon}).
 \end{aligned}
$$
En [143, (1)] los coeficientes resultan de invertir $\kappa^{-1}-A x+B x^2+O(x^3\log(2/x))$ y multiplicar por $x^2/(1+x)^2$, $x=\ell^{-1/2}$. En [147, (1)] las partes de la interacción son las medias límite de las partes positiva y negativa del funcional. [162, §2] y [163, (1)] dan $J_*<0.290595-0.33412=-0.043525$. Con $c_{\rm ind}>0.735$ de [149, §3] esto implica $c_{\rm fis}>0.7785$. El coeficiente de $\ell^{-2}$ en $g$ es $-c_{\rm fis}$. Ambos signos ocurren con probabilidad positiva para la pareja en la raíz grande para $\ell$ suficientemente grande por [160, (1)] por partes, [162, (3)] y [163, (1)].

## 2. Precios previos al balance de los grupos

1. **Pareja en la raíz grande.** En [160, §§1–2] la clase inicial $F_0$ se trata aparte. En las otras clases la distancia temporal tiene orden $h^2$, con $h$ diádico hasta $\ell^{1/2-\eta}$, $0<\eta<1/10$ fijo, incluyendo las separaciones menores que uno en $h=1$. Tomar $L_0=\ell^{1-2\eta}$ en [141, (2)] da $\ell^{-5/2+\eta+\epsilon}$ antes de normalizar, incluso para las ausencias de llegada. Para la comparación entre $\ell$ y $2\ell$ se mantienen los recortes comunes. En [160, §§3–4] los precios de [159, (2)] son $K/h$ en el primer radio de una clase con $h\ge1$ y $K/\sqrt r$ en los cambios tras $r$, con $K$ polilogarítmico. Para $h=0$ se usa [146, (3)]. Salvo excepciones de masa de potencia arbitraria, la variación relativa de las densidades de [160, (4)] es a lo sumo $K\sqrt{s/\ell}$ hasta $W=\ell^{1-\eta}$. El costo es $K/\sqrt\ell$ por paso geométrico incluyendo el inicial, y $K/\sqrt W$ de $W$ a $\ell^{20}$. El horizonte $\ell^{40}$ es auxiliar para la transferencia. Hay $O(\log^2\ell)$ términos **por comparación**. Las diferencias normalizadas a argumentos $2^j\ell$ se suman en serie geométrica si $\eta+\epsilon<1/2$. Se escogen ambas pérdidas suficientemente pequeñas para [160, (1)]. Las clases se separan en la ley física antes de transferir sus integrales. La conclusión por partes vale en la raíz $N_\ell$. Para cambiar de raíz basta la media con signo.
2. **Cambio de raíz.** En [144, (1)] con $r=\lceil\ell^{9/8}\rceil$ los dos ahorros sobre $2$ son $3/8$ y al menos $(1.54-9/8)/3=83/600$. Los márgenes se satisfacen porque $M\asymp\ell^{1+3\Gamma+\theta}$ y la otra raíz es mayor. Hay $R-1$ sustituciones con prefactor $1/R$. La unidad faltante cuesta $O_\epsilon(\ell^{-2+\epsilon}/R)$ por [127, (1)] en dos filas. Para lograr $5/2$ con ambos términos de [144, (1)] harían falta al nivel de potencias $r\ge\ell^{3/2}$ y $M\wedge M'\ge\ell^3$. A radio fijo, agrandar la raíz menor mejora solamente el segundo término.
3. **Hojas.** En [141, (1)] están permitidas las imposiciones interiores deterministas de [142, (2)] y $H_0\le\ell$. Tras dividir por $R$, las $R/H_0$ hojas cuestan a lo sumo $C_\epsilon\ell^\epsilon H_0\ell^{-5/2}$ y sus $R/H_0-1$ fronteras a lo sumo $C_\epsilon\ell^\epsilon H_0^{-1}\ell^{-2}$. Son los órdenes $13/6$ y $7/3$. Para obtener $5/2$ por ambas cotas tomando $H_0$ de potencia $a_0$ harían falta a la vez $a_0\le0$ y $a_0\ge1/2$. Las diferencias mixtas con imposiciones interiores ya contienen las exigencias múltiples. No se deduce un precio absoluto sumable para cada orden de inclusión y exclusión.
4. **Calibración.** [138, (4)] admite $\alpha=3\Gamma<\tau=3\Gamma+\theta<1$. La suma por duplicaciones entre $2R$ y $R_4\asymp\ell^4$ cuesta $O_\epsilon(\ell^\epsilon/(\ell s_R))$, de exponente $11/6+\Gamma$. Los dos términos finales de [138, §3] tienen órdenes $5/2$ y $7/3$, respectivamente, por $(1+\sqrt{R_4/\ell})/R_4$ y $\ell^{-1}R_4^{-1/3}$. Están incluidos en el mayorante de (4). El requisito $R\gtrsim\ell^3$ para llegar a $5/2$ con el primer precio rebasa por sí solo las hipótesis de (4).

## 3. Cota de esquina y validez de la malla

Escribo $x=\log_\ell H-1$, $p=x_+/2$, $u=\min(x,0)$, $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$ y $\delta_0=\Gamma-1/6$. Cada padre de $H$ filas recibe presupuesto $P_H=q_H\ell^{-5/6-\Gamma}=H\ell^{-2-\delta_0}$. Por nivel hay $R/H$ padres. Tras normalizar por $R$ sólo queda sumar $O(\log\ell)$ niveles. [129, (3)] deja tres interacciones sin exigencias previas y una esquina con exigencias en dos intervalos **exteriores** a cada pareja por el orden de las dos listas. Esto permite [138, §2] con $\zeta=1/6$, pues $H\le\ell^{1+3\Gamma}<\ell^{11/6}$. Para cada distancia $h$ hay a lo sumo $h$ parejas a través del corte. Las dos cotas de [127, (1)] así extendidas dan, salvo pérdidas arbitrarias,
$$
 \ell^{-2}\sum_{h\le\ell^{\delta_0}} h
   +\ell^{-5/2+p}\sum_{h\le2l} h^{2/3}
 \ \lesssim\ \ell^{-2+2\delta_0}+\ell^{-5/2+p}l^{5/3}.
$$
La segunda suma amplía el rango sólo después de invocar la cota con $h>\ell^{\delta_0}$. El primer cociente sobre $P_H$ cuesta a lo sumo $C\ell^{3\delta_0-1/3}$, de donde la precisión inicial. El segundo cociente para $l=H/2$ tiene potencia $p+2x/3+\Gamma$, no positiva exactamente hasta $x=-3\Gamma/2$. En el resto, para $l\asymp\ell^{1+y}$ exige $y\le3(x-p-\Gamma)/5$.

Con la igualdad elegida, $-3\Gamma/2<y\le3\Gamma/10$ y $y\le x$. El divisor $16$ permite los redondeos, mantiene los dos grupos entre $H/4$ y $H$ y deja en cada hueco una frontera con $m=\lfloor l/4\rfloor$ filas libres de cada lado. La última fila del grupo derecho dista a lo sumo $H$ de la frontera. Se tienen $\ell^{1/2}\le m\le\ell^{6/5}$ y $H/M\le\ell^{-\theta}$, como exige [152, §1] para [156]. Los márgenes de la raíz son proporcionales y las filas se eligen antes que los relojes.

En $x>0$ usamos $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$ y $B=b+\lceil C(1+q_H)\rceil$ de [126, §4] con [138, §1]. Para $x\le0$ se toman los cargos nulos de [136, §1] y $b=B=\lceil\ell^\xi\rceil$. En ambos casos las potencias de $b,B$ se acotan por $p+\xi,2p+\xi$, respectivamente. Con $x=2p+u$ se obtiene
$$
 \Gamma+u-y/3=(6\Gamma+4u-p)/5\ge0,\qquad
 d\asymp \ell^{5/6+p/4-\Gamma/2-\theta}.
$$
Por tanto $d/s_m\le\ell^{-\theta}$ y $d/\sqrt\ell$ crece con margen de potencia. El mínimo de la potencia de $d/\ell^{2p}$ es $5/6-25\Gamma/8-\theta$. Se fija primero $\Gamma$, luego $\theta$ como arriba y por fin $\xi$ suficientemente pequeño para dejar margen en $B\le d\ell^{-\eta}$ y en las sumas. Se escoge $\eta>0$ menor que todos los márgenes necesarios. Se pueden hacer estas elecciones simultáneamente en la escala variable $H$.

## 4. Optimización independiente

En [156, §§4–6] se cobra el producto con el costo centrado de [155, (1)] mediante los dos primeros términos. El test usa sólo relojes exteriores al intervalo derecho. El tercer término refleja los nodos malos de [130, §6] y [136, §3], el cuarto los vecinos de [156, (6)] y el quinto el resto tras tres iteraciones. El último usa [156, (7)] por el cambio de duración hasta el primer encuentro y $|p'(\ell)|w_H\lesssim q_H H^{-1/3}$. Es esencial controlar el módulo de la esperanza en estos tres grupos. La estimación por partes de la pareja aislada es insuficiente para justificar esa cancelación.

Recalculé los exponentes sin redondear los coeficientes. La potencia de $L_H/P_H$ es $(6\Gamma+4u-p)/5$. Aquí $L_H=b^2\ell^{2u}/s_m$ y $T_H=b s_H/d^2$ tiene potencia $z=7p/6+u/3-5/6+\Gamma+2\theta$. En estas cuentas se quitan las pérdidas arbitrarias por $\xi$ y las constantes. Las expresiones reducidas, con su supremo cuando $\Gamma\uparrow4/15$ y $\theta\downarrow0$, son

| Término de [156, (1)] | Potencia relativa | Supremo límite |
|---|---|---|
| $T_Hq_H H^{-2/3}$ | $-p/6-u/3-2/3+2\Gamma+2\theta$ | $0$ |
| $T_Hq_H/s_H$ | $p/2-5/6+2\Gamma+2\theta$ | $-1/10$ |
| $L_H(d/s_m)^4$ | $-4\theta$ | $0$ |
| $L_H b/d$ | $11p/20+4u/5-5/6+17\Gamma/10+\theta$ | $-4/25$ |
| $L_H T_H^3$ | $33p/10+9u/5-5/2+21\Gamma/5+6\theta$ | $-3/50$ |
| $q_HQ_H H^{-1/3}b/s_H$ | $(u-p)/3-1/3+\Gamma$ | $-1/15$ |

En el semieje izquierdo $p=0$ y en el derecho $u=0$. Basta evaluar en $(p,u)=(0,-3\Gamma/2),(0,0),(3\Gamma/2,0)$. El primer extremo se toma por límite. El orden diádico aproxima ambos extremos con error $O(1/\log\ell)$. Resultan los seis supremos del mapa y los umbrales $4/15,10/33,100/303,50/183,1/3$ en las filas con restricción sobre $\Gamma$. El supremo de $z$ coincide con el de la segunda fila, de modo que queda $T_H\le1$. El cero en la tercera fila se retira con $\theta>0$ fijo antes de las pérdidas auxiliares. Se exige que $4/15-\Gamma$ más la suma de las pérdidas, incluido el costo de sumar las escalas diádicas, quede por debajo de la tolerancia del enunciado. Así se alcanza $11/6+4/15=21/10$ con pérdida arbitraria.

**Límite de estos mayorantes.** A la izquierda, en el primer rango que requiere grupos separados, $m\le H$, $d\le s_m$ y $b\ge1$ implican $T_H\ge1/s_H$. Por consiguiente, para pagar la primera fila sólo por ese mayorante se necesita $H^{-2/3}/s_H\le\ell^{-5/6-\Gamma}$ a nivel de potencias, equivalente a $1+x\ge1/3+\Gamma$. Al bajar hasta $-3\Gamma/2$ se recupera $\Gamma\le4/15$. A la derecha, en $x=3\Gamma$, la esquina y la tercera fila exigen $y\le3\Gamma/10$ y $4a_d\ge\Gamma-y/3$ incluso sin los márgenes estrictos. Dan $\log_\ell d\le5/6-\Gamma/8+o(1)$, frente al tope concreto $B\asymp\ell^{3\Gamma}$ en esa escala. También aquí se requiere $\Gamma\le4/15$. Aumentar el número fijo de pasos de [156] sólo mejora la quinta fila. Estas dos obstrucciones corresponden al esquema de cotas empleado y no implican que el resto real tenga ese orden.

## 5. Umbrales y coordenadas

Con $k$ columnas, $k-1$ avances y $\ell=t/k$, [75, (1)] usa el centro $kg(\ell)$ y la unidad $\sqrt\ell\,k^{1/3}$. Para un error determinista de orden $O_\epsilon(\ell^{-Q+\epsilon})$ el cambio normalizado es $O_\epsilon(k^{2/3}\ell^{-Q-1/2+\epsilon})$. Para $k=t^{a+o(1)}$, $0<a<1$ fijo, alcanza $a/(1-a)<3Q/2+3/4$, equivalente a $a<(6Q+3)/(6Q+7)$. Salen $39/49$ con $Q=21/10$ y, condicional a un resto de orden $5/2$, $9/11$. La pérdida arbitraria no decide el extremo ni prueba necesidad. Los grados requeridos en [75] son fijos para estas sucesiones.

En [59, (1)–(2)] el centro adicional a controlar es $b_\ell\tau(y-x)$ y $\tau/\sigma\sim2\sqrt\ell\,K^{1/3}$. Por [115, (2)], sin derivar el resto de la forma, $b_\ell-\beta=\kappa\ell^{-2}+O_\epsilon(\ell^{-5/2+\epsilon})$. En compactos y con $K\le\ell^\nu$ el precio de usar $\beta$ tiende a cero si $\nu<9/2$, en particular si $\nu<39/10$. Esto recupera [161, (4)] y mantiene los perfiles entre semilla y plano y los redondeos de [59]. Al usar el valor exacto, [116, (5)] identifica el término lineal $2\kappa K^{1/3}\ell^{-3/2}(y-x)$. El alcance demostrado de [116, (3)] para el mismo paisaje del libre y OSBD en los mismos relojes y con los centros allí prescritos es $\nu<6$, es decir $a<6/7$. Son afirmaciones distintas. Ninguna de estas sustituciones suprime la hipótesis de grado fijo en los teoremas de partida.
