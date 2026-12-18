# Revisión independiente de [154] · Tres correcciones

**Dictamen favorable.** Revisé [154](154_tres_correcciones_hasta_veintitres_veintinueveavos.md), prefijo SHA-256 c2451c6548b555f5. Rehice la descomposición, los balances y el cambio de centro, verificando los dominios de las entradas citadas. No encuentro una pérdida omitida ni una aplicación fuera de rango. Se obtiene (3) para cada $\epsilon>0$ y el campo con ese centro para cada $0<a<23/29$ fijo. La cota no da el extremo $a=23/29$.

## 1. Raíz, árbol y esquina

Entiendo $U$ como **intervalo** determinista de filas consecutivas, según [140, §1](140_reduccion_del_residuo_a_intervalos_cortos.md). Se conservan la raíz original, los márgenes $\ge M/5$ y los ceros conjuntos en inviabilidad. El nuevo $H_0$ excede el rango de [140, (1)], pero se usa directamente [138, (4)](138_margenes_mas_alla_de_tres_medios.md) y se prueba de nuevo la reducción hasta las hojas. En efecto $0<\alpha=3\Gamma<\tau=3\Gamma+\theta<2/3$ y $H_0\mid R$ por las dos elecciones diádicas. No hace falta divisibilidad de $M$. El cociente $R/M\le\ell^{-\theta}$ tiene margen fijo. Con $\zeta=1/4$ vale $\alpha<1-\zeta$ y $H\le R<\ell^{5/3}<\ell^{2-\zeta}$. El margen espacial de las filas en la raíz se puede tomar, por ejemplo, $1/10$.

En [129, (3)](129_cancelacion_y_expansion_con_error_235_sobre_126.md) la enumeración de la esquina desde los extremos exteriores deja como exigencias previas dos intervalos exteriores al par, admitiendo los vacíos. Justo esa geometría admite [138, §2] a tamaño $H$. A distancia $h$ hay $\le h$ parejas. Por las dos cotas de [127, (1)](127_dos_omisiones_de_optimos_con_visitas_previas.md) extendidas allí, los precios antes de pérdidas son
$$
 \ell^{-2}\sum_{h\le\ell^\delta}h\lesssim\ell^{-2+2\delta},
 \qquad \ell^{p-5/2}\sum_{1\le h\le2l} h^{2/3}
                 \lesssim\ell^{p-5/2}l^{5/3},
$$
donde en la segunda estimación se extendió la suma numérica tras aplicar la cota sólo para $h>\ell^\delta$. Como $H\ge2H_0\ge\ell^{1/4}$ y $3\delta<1/6$, la primera cabe en $H\ell^{-2-\delta}$. Al dividir la segunda por $q_H\ell^{-5/6}$ salen $2x/3$ si $l=H/2$, $x\le-3\Gamma/2$, y $p+5y/3-x=-\Gamma$ en el otro régimen.

## 2. Condiciones y cinco potencias de [152]

En el régimen separado $-3\Gamma/2<y\le3\Gamma/10$ y $y\le x$. Así $l\le H/16$ y cada grupo recortado conserva al menos $7H/16$ filas. Todos los huecos tienen al menos $l$ filas, por lo que se pueden dejar $m$ libres a cada lado de una frontera determinista. Para el grupo derecho $J$, $\max J-f\le H$. Las partes enteras dan $m\asymp\ell^{1+y}$ uniformemente, con $1-3\Gamma/2>2/3$ y $1+3\Gamma/10<6/5$. También $m\le H/64$.

Con $x=2p+u$ resulta
$$
 a_d-\theta=3\Gamma/10+u/5-p/20\ge0,\qquad
 y/3-a_d=p/4-\Gamma/2-\theta.
$$
Por tanto $d/s_m\le\ell^{-\theta}$ y el exponente de $d$ supera $2/3$, mientras que $2p\le3\Gamma<2/3$. Elijo $\xi>0$ suficientemente pequeño para los topes y luego un margen $\eta>0$ común. Para $x\le0$ se usan cargos cero, $b=B=\lceil\ell^\xi\rceil$, $\xi<1/4$, y se cumple $D\ell^\eta\le d$. Para $x>0$ rigen los cargos de [126, §4] extendidos por [138, §1]. En ambos casos valen todos los márgenes de [152, §1](152_seleccionar_nodos_con_los_dos_exteriores.md), con $H/M\le\ell^{-\theta}$. Estas elecciones son uniformes aunque $x$ varíe con $\ell$.

Recalculé las cinco potencias de las líneas 58–62 con $Q_H=\ell^u$. En la tabla cada fila da $E_i+\Gamma$ como el término fijo más $\Gamma$ multiplicado por el coeficiente de cada extremo de los tramos afines.

| $i$ | Término fijo | $x=-3\Gamma/2$ | $x=0$ | $x=3\Gamma$ |
|---|---:|---:|---:|---:|
| $1a$ | $-2/3+2\theta$ | $5/2$ | $2$ | $7/4$ |
| $1b$ | $-5/6+2\theta$ | $3/2$ | $2$ | $15/4$ |
| $2$ | $-4\theta$ | $0$ | $0$ | $0$ |
| $3$ | $-5/6+2\theta$ | $1/2$ | $11/5$ | $73/20$ |
| $4$ | $-1/3$ | $1/2$ | $6/5$ | $7/5$ |

El primer extremo es el de la prolongación cerrada. En particular la máxima potencia de $1b$ es $-(15/4)(2/9-\Gamma)+2\theta<0$. Las otras cuatro también son estrictamente negativas. Los topes cuestan hasta $3\xi$ en estos cálculos. Se toma esa pérdida y las de [152] por debajo del margen común. Al sumar (2) en cada generación se obtiene el factor $q_R$. El número logarítmico de generaciones se absorbe empezando con pérdidas menores. La división por $R$ y la transferencia [138, (4)] cuestan ambas el orden $\ell^{-11/6-\Gamma}=\ell^{-2-\delta}$ antes de pérdidas. Así se verifica (1).

## 3. Paso a las vecinas y al coeficiente

En [142, (2)](142_reduccion_a_una_pareja_de_vecinas.md) cada pareja no consecutiva usa el conjunto determinista $[i+1,j-1]$ dentro de la hoja de longitud $H_0\le\ell$. Lo permite [141, (1)](141_interaccion_de_filas_no_consecutivas.md) con filas intermedias. Para las vecinas partidas entre hojas se puede aplicar [127, (1)] en cada intervalo de dos filas. Tras dividir por $R$ los errores son $O_\epsilon(\ell^\epsilon(H_0\ell^{-5/2}+H_0^{-1}\ell^{-2}))=O_\epsilon(\ell^{-9/4+\epsilon})$.

Queda $-R^{-1}\sum_{i,i+1\in U}\mathbb E Z_i$. Por $\tau>3/5$ la altura $M$ supera $\lambda^{1.54}$ y todos los índices tienen márgenes fijos. [153, (1)](153_comparacion_de_las_palabras_por_radios.md) da $-(1-1/R)J_*\lambda^{-2}+O_\epsilon(\lambda^{-37/18+\epsilon})$. El error de normalización y el resto de [143, (1)](143_tercer_termino_del_costo_individual.md) son menores. El signo es el de $c_{\rm ind}-J_*$. Para (3) se elige $\Gamma$ según $\epsilon$ y luego $\theta$ y las pérdidas, antes de crecer $\lambda$, pues $11/6+2/9=37/18$.

## 4. Una altura y el campo

Denoto por $R_c$ el radio del dominio, independiente del tamaño diádico $R$. El nuevo centro de [148, §2](148_tercer_coeficiente_fisico_y_campo.md) menos el de [59, (1)](59_transferencia_osbd.md) es $K(v-v_3)(t-s)+(\beta-b_\ell)\tau_{\rm esp}(y-x)$. Uso (3) para el primer término y [115, (2)] para el segundo, sin derivar el resto de la forma. Al dividir por $\sigma\sim\sqrt\ell K^{1/3}$ se obtiene la línea 93, ya que $37/18+1/2=23/9$. En una altura queda sólo el error de forma con $K=k$. Ambos términos se anulan para $\nu<23/6$ con pérdida suficientemente pequeña.

Para la tasa de [87, §1](87_tasa_del_campo_en_un_dominio_creciente.md) basta tomar $R_c=K^\rho$ con $\rho$ menor que el exponente de [87] y
$$
  5\rho<\min\{(23/9-\epsilon)/\nu-2/3,\ 3/(2\nu)-1/3\}.
$$
Se absorben la diferencia de centros y el error de [87] en $R_c^{-4}$, manteniendo el fallo $O(R_c^{-100})$, bajo las escalas y perturbaciones de esa nota. Con simples equivalentes deterministas se conserva la convergencia local uniforme en probabilidad. El cambio determinista vale simultáneamente para ambos redondeos y todos los perfiles en los mismos relojes. Se mantiene la interpolación por el argumento de [59] en compactos ampliados. La traducción $a/(1-a)<23/6$ da exactamente $a<23/29$.
