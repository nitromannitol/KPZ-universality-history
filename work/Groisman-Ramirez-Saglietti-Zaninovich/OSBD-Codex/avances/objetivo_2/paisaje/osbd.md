# Identificación del campo de OSBD en densidad fija bajo (CU)

Trabajamos en el intervalo abierto $I$ de (CU) con $\rho=\rho_T\in K\Subset I$, $c=v'(\rho)$. Ponemos
$$
       \sigma=\left(\frac{v''(\rho)\chi(\rho)^2}{2}\right)^{1/3},
       \qquad \tau=\frac{2\sigma^2}{\chi(\rho)},\qquad
       \tau^2=2\sigma v''(\rho).
$$
Ambos factores son continuos, positivos y acotados junto con sus inversas en compactos interiores por [browniano](../browniano.md) y [curvatura](../curvatura.md). Son las unidades de altura y posición fijadas por la parábola y por el equilibrio. Por [coeficiente](../coeficiente.md), $\sigma^3/12$ es el coeficiente cúbico de las dos presiones. No se tomará una ley límite de la semilla como dato.

## 1. Enunciado y reducción a una losa

Con los relojes de Poisson del modelo sobre la recta temporal, para $s<t$ sean
$$
 \begin{aligned}
  i&=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
  j=\lfloor cTt+\tau T^{2/3}y\rfloor,\\
  A_T(x,s;y,t)&=
   \frac{H^+_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v(\rho)}
        {\sigma T^{1/3}} .
 \end{aligned}
$$
Aquí $H$ es el premio de semilla entre las filas indicadas, $-\infty$ sin acceso. $H^+$ usa cero en ese caso, sólo para interpolaciones y momentos. El enunciado es
$$
               A_T\ \Longrightarrow\ \mathcal L
 \quad\text{localmente uniforme en las cuatro coordenadas con }s<t,
 \tag{Paisaje}
$$
donde $\mathcal L$ es el paisaje dirigido en la normalización de [la referencia](referencia.md). Se toman interpolaciones continuas como en [G, §§14.1–14.3](../../../notas/G/OSBD_RepQ_mejora_polinomica.md), asintóticamente a distancia uniforme nula en probabilidad de los valores originales en cada compacto interno. La convergencia de leyes es uniforme para $\rho\in K$.

**Reducción.** Por [consecuencias §2](../consecuencias.md) y (PresionFinal) se cumplen el ajuste y la aproximación, también tras cambiar las dos unidades por $\sigma,\tau$. En particular hay acceso simultáneo en los compactos con probabilidad tendiente a uno. Cada límite continuo $A$ tiene composición simultánea por máximo, independencia de las losas de interiores disjuntos y estacionariedad espacial y temporal. En esta última, una traslación temporal en el marco móvil requiere trasladar también las filas por el desplazamiento característico redondeado. El error de una fila desaparece por la aproximación uniforme y el módulo de los campos. En la composición se usan los premios con $-\infty$ y se localiza primero el punto intermedio antes de pasar al límite.

Tomamos una subsucesión convergente también en $\rho$. Para cada $t>0$ fijo el núcleo $D_t$ de [identificación §1](identificacion.md) correspondiente al límite coincide en ley con el límite de una losa del mismo modelo de duración física $S=Tt$, con factores $\sigma,\tau$ y variables $x,y$ en unidades $\tau S^{2/3}$. Se toma $S\to\infty$ a $t$ fijo. Basta probar (Par), (Est) y (Tubos) para cualquier límite $P$ de tales losas unitarias con las mismas constantes. Este orden de límites da uniformidad en la familia de núcleos del límite continuo sin postular autosimilitud de $A$.

## 2. La parábola corregida en cuadrados lejanos

Sea $x=a+x_0$, $y=b+y_0$ con $0\le x_0,y_0\le1$ y $m=b-a$. Para $a,b$ fijos se cambia la pendiente en la losa de duración $S$ a $\rho_*$ dada por
$$
              v'(\rho_*)=c+\tau m S^{-1/3}.
$$
Existe para $S$ suficientemente grande y queda en una ampliación compacta fija de $K$. Escribiendo $d=\rho_*-\rho$, por [curvatura](../curvatura.md),
$$
 d=\tau m S^{-1/3}/v''(\rho)+o(S^{-1/3}).
$$
Por las definiciones y las identidades de las unidades, el término que se suma al centrado nuevo para obtener el original, en unidades de $\sigma S^{1/3}$, es
$$
 \frac{S(v(\rho_*)-v(\rho))-d(j-i)}{\sigma S^{1/3}}
               =-m^2-2m(y_0-x_0)+o(1).
$$
El resto tiende a cero uniformemente sobre el cuadrado para cada $a,b$ fijos. En las coordenadas de la nueva característica los dos extremos, tras trasladar las filas por $\lfloor \tau S^{2/3}a\rfloor$, están en un compacto fijo **independiente** de $a,b$. El factor $\sigma$ en el denominador sigue siendo el original. Por [G, §§14.1–14.2](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) las interpolaciones allí son ajustadas y sus supremos tienen momentos uniformes de todos los órdenes en el compacto. Alternativamente, para pasar a los momentos del límite basta volver a extraer en las nuevas coordenadas y usar la aproximación en probabilidad y los momentos de sus interpolaciones.

Al sumar $(x-y)^2$ queda sólo $(y_0-x_0)^2$ además del campo con el nuevo centrado en ese compacto. Se prueba (Par) con constantes independientes de $a,b$. No se ha usado un resto de Taylor uniforme para $m$ arbitrariamente grande antes del límite.

## 3. El equilibrio de entrada en la losa

Sea $|u|\le1$. Se toma, independientemente de los relojes futuros, el equilibrio ordinario $\mu_{\rho'}$ de [A](../../../notas/A/OSBD_integrabilidad_bulk.md), con ancla $h_0(0)=0$, donde
$$
         \rho'=\rho-\frac{2u\sigma}{\tau S^{1/3}} .
$$
En las coordenadas $x_i=i/(\tau S^{2/3})$ su entrada es
$$
 F_S(x_i)=\frac{h_i(0)+\rho i}{\sigma S^{1/3}}
      =\frac{h_i(0)+\rho'i}{\sigma S^{1/3}}+2u x_i .
$$
Por (IB) con pendientes móviles, continuidad de $\chi$ y $\chi\tau/\sigma^2=2$, converge en ley en compactos a $\beta+2u\,\mathrm{id}$, independientemente de $P$. Las partes no enteras de las escalas espaciales se absorben por interpolación y ajuste.

Para $j=\lfloor cS+\tau S^{2/3} y\rfloor$ escribamos
$$
 V_S(y)=\frac{h_j(S)+\rho j-Sv(\rho)}{\sigma S^{1/3}}
       =\max_i\left\{F_S(x_i)+
        \frac{H_{0,S}(i,j)+\rho(j-i)-Sv(\rho)}{\sigma S^{1/3}}\right\}.
$$
La igualdad es la representación de la evolución con un corte, manteniendo $-\infty$ en accesos ausentes. Para un número fijo de destinos en un compacto la lista de $V_S(y)$ converge en ley a la de $P(\beta+2u\,\mathrm{id})(y)$. Justificamos el recorte en esta afirmación.

* Cada $V_S(y)$ tiene momentos de todo orden uniformes allí. A la pendiente $\rho'$ usamos (Transporte) de [varianza §5.2](../varianza.md) para la característica y (EspP) para el desplazamiento adicional $j-Sv'(\rho')=O_K((1+|y|)S^{2/3})$. El centrado determinista que resta es acotado por (CU) y la definición de $\rho'$.
* El argumento de [curvatura §2](../curvatura.md) sirve con constantes modificadas. En el premio se cambia la pendiente a $\rho\pm C S^{-1/3}$, con signo opuesto al de $i$ y $C$ grande fijo. En efecto, para $\lambda$ igual a una de las dos diferencias de pendiente,
$$
 H_{0,S}(i,j)+\rho(j-i)-Sv(\rho)
 \le W_S^j(\rho+\lambda)-Sv(\rho+\lambda)
        +S[v(\rho+\lambda)-v(\rho)]-\lambda(j-i).
$$
   El último par de términos dividido por $\sigma S^{1/3}$ es a lo sumo $C_{K,y,C}-6|x_i|$ para $C$ suficientemente grande. La parte positiva del máximo centrado libre y dividido por $\sigma S^{1/3}$ tiene cola exponencial uniforme por (PresionFinal) y supermultiplicatividad a parámetro $S^{-1/3}$. Por (EspP) y encadenamiento en coronas diádicas, con excepción de probabilidad $\le C_p L^{-p}$ para cada $p>0$, la parte centrada de $F_S$ tiene módulo a lo sumo $|x_i|$ para todo $|x_i|>L$. Así todos los candidatos exteriores están por debajo de $-L$ salvo errores del mismo orden, y $V_S(y)\ge-L$ salvo tales errores.
* En el compacto recortado hay acceso simultáneo con probabilidad tendiente a uno. La convergencia conjunta del perfil y de las interpolaciones de la losa, y la densidad de las mallas dan la convergencia de los máximos restringidos. Se hace crecer $L$, usando también (Global) en el límite. Los momentos anteriores dan integrabilidad uniforme para las medias.

Por estacionariedad espacial y temporal de los gradientes bajo $\mu_{\rho'}$, (IB) da que los incrementos de $V_S$ convergen conjuntamente a los del mismo tipo de entrada, con deriva $2u$. Para la media en $y=0$,
$$
 \begin{aligned}
 \mathbb E V_S(0)
 &=\frac{S(v(\rho')-v(\rho))-(\rho'-\rho)\lfloor cS\rfloor}
             {\sigma S^{1/3}}\\
 &=\frac{2\sigma v''(\rho)}{\tau^2}u^2+o(1)
 =u^2+o(1).
 \end{aligned}
$$
Se usó el desarrollo cuadrático localmente uniforme ya demostrado a partir de (IBcuantitativo). Queda comprobada (Est), incluso con invariancia de los incrementos para las derivas consideradas.

## 4. Copias de la losa del modelo

Verificaremos (Copias) de [referencia §3](referencia.md) con $P$ en lugar de $R_1$. Fijemos $D$ grande y una lista finita de destinos $\mathcal Y$. Para cada $y\in\mathcal Y$, en el modelo de duración $S$ conservamos las marcas $(i,w)$ del tubo determinista
$$
           0\le w\le S,\qquad
           |i-cw-\tau S^{2/3} y|\le D\tau S^{2/3}
$$
y remuestreamos todas las otras de la losa de manera independiente, con una fuente privada para cada $y$. Se conserva la ley de la losa y se obtiene independencia conjunta entre las subfamilias separadas por más de $2D$ en las coordenadas reescaladas.

Para el destino $j=\lfloor cS+\tau S^{2/3}y\rfloor$ y cada uno de los dos orígenes $i_\pm=\lfloor\tau S^{2/3}(y\pm D/4)\rfloor$, se aplica (Tubo) de [anticoncentración §1](../anticoncentracion.md) **cambiando la característica**. Se toma la pendiente $\rho_\pm$ tal que $v'(\rho_\pm)=(j-i_\pm)/S$. Para $D$ fijo y $S$ grande queda en la misma ampliación interior. Tras trasladar al origen correspondiente, el par está exactamente en su característica. Se aplica (Tubo) con radio $(D\tau/3)S^{2/3}$. Las condiciones de ese lema son uniformes aquí, puesto que la separación respecto de la característica nueva es cero, $\tau$ está separada de cero y de infinito y $D$ se fija antes de $S\to\infty$. La recta de cada par dista del eje del tubo determinista a lo sumo $(D\tau/4)S^{2/3}+1$. Por tanto hay acceso y sendas óptimas en el tubo, en ambos ambientes, salvo probabilidad con límite superior $\le C_pD^{-p}$ para todo $p>0$.

Para cada origen intermedio hay acceso, pues se puede esperar en él a que llegue la trayectoria desde el origen inferior y seguirla. Se le toma una óptima, se la agrega a las dos extremas y se ordenan las tres posiciones en cada instante. En cada marca de fila $i$ sólo se puede avanzar desde $i-1$ a $i$, y cada camino cobra si y sólo si está en $i$ inmediatamente después de la marca. Las listas ordenadas son por tanto trayectorias admisibles y la suma de los premios se conserva. Por optimalidad de las tres originales, la mediana es óptima desde el origen intermedio y queda entre las dos extremas originales en cada instante. Así se puede restringir al tubo simultáneamente para todos esos orígenes. En la restricción sólo se usan las marcas mantenidas, incluidas las marcas de llegada. Los premios restringidos de ambos ambientes son idénticos.

Tomamos un límite conjunto de las losas original y remuestreadas, posible por ajuste marginal. La independencia entre subfamilias separadas se conserva. Para cada destino la igualdad de secciones en el límite tiene probabilidad al menos $1-C_pD^{-p}$ por Portmanteau. En detalle, las diferencias de las interpolaciones en el compacto son de supremo menor que cualquier $\eta>0$ salvo el fallo anterior y un error $o(1)$, por la aproximación a los premios originales. Se pasa al abierto donde el supremo es $>\eta$ y después se hace $\eta\downarrow0$. Esto da (Copias) con constantes independientes del número de destinos. La extracción puede depender de la lista y de $D$ como lo permite (Tubos). Se agrega un browniano de entrada independiente de todo. Para $\xi_y$ se usa la copia completa del destino $y$, calculando la corriente con las entradas $|x-y|\le D/4$ y truncando entre $\pm D$. (Recorte) de §2 de identificación a radio $D/4$ y (Copias) dan (Tubos), excluyendo también $|X(y)|\ge D/4$ para asegurar la inactividad del truncamiento menor. Esta última excepción tiene el mismo costo por los momentos de la corriente. Para $D$ acotado basta aumentar las constantes.

## 5. Conclusión

Hemos comprobado las propiedades de la ley del modelo de [identificación](identificacion.md), con uniformidad para las duraciones reescaladas de cada campo subsecuencial. Por [referencia](referencia.md) y el criterio (Transicion) y su §6, cada uno de esos campos tiene la ley del paisaje dirigido. Por ajuste, esto implica (Paisaje). Si la convergencia fallase uniformemente en un compacto interior de pendientes, se elegirían tiempos y pendientes testigos y se volvería a extraer, con la misma conclusión, una contradicción. El resultado es una implicación de (CU).
