# Revisión independiente del ahorro colectivo y del coeficiente de la forma

**13 de diciembre de 2026. Dictamen favorable** para [(1)–(5) de 103](103_ahorro_colectivo_y_coeficiente_de_la_forma.md), versión de prefijo SHA-256 89bc3b69338aea60, tomando como entrada el enunciado simultáneo de [102, §1](102_separacion_en_franjas_cortas.md). No encontré una implicación inválida en la prueba ni en el uso conjunto de [96]–[101] en sus versiones actuales. La demostración interna de [102] se revisa aparte. El paso a la forma requiere además el primer término de [67, (1)] con la mejora de [72, (1)].

Las objeciones principales que examiné fueron la pérdida de visitas en las fronteras de dos ventanas cercanas, el traslado de los cortes desde una cadena modificada a la de visitas, la posible doble contabilización cuando se superponen los tramos entre marcas comunes y el uso de un corte elegido con los relojes en una estimación para una fila fija. Las verificaciones siguen a continuación.

## 1. Ley de la suma y alcance de los insumos locales

Se fija una caja determinista con las dos filas extremas incluidas, $T=m\ell$, $\ell^{3/2}\le m\le\ell^{3/2+1/10000}$. El acoplamiento de $L,V,H_G,\pi,\Sigma$ es el de las mismas marcas físicas. En [97, (1)–(2)](97_llegadas_de_la_canonica_y_datos_exteriores.md) la suma de Mecke distingue la **llegada** en la fila $j=i+2$, con predecesor positivo $i$. Los datos de ambos lados excluyen esa marca y la interpretación en la canónica la reincorpora. Cada salto así contado omite exactamente la fila $r=i+1$, que no vuelve a corresponder a otra llegada por monotonía de las etiquetas.

La región de [99, §1](99_masa_de_los_dos_empates.md) está contenida en la de [97, §2] porque $\eta m/4\to\infty$, con $\eta=\ell^{-1/50}$. La restricción es determinista. La versión a758ef8404ecd74e de [97] usa
$$
                 c=\max(0,\min(k,m_R^-,1+m_R^+)),\qquad
                   k=\lceil\Lambda^2\rceil .
$$
El piso inferior importa al retirar indicadores en [97, §5]. En las dos leyes de [96, (1)–(2)](96_ley_armonica_en_la_terna.md), y en las llegadas buenas por [97, (7)], hay supervivencia en ambas mitades y el piso no altera el costo. En [97, §4] se incluyen en $\mathcal R$ las condiciones de huecos y de cuenta superior en longitud $C_0\Lambda$. Esto permite tomar una marca intermedia pasada a distancia $O(\Lambda)$ con pérdida $O(\Lambda)<k$, incluso si la primera elección óptima de visita podría estar más lejos. Así el costo cobrado en una llegada buena es efectivamente el costo local sin truncar. La unidad del lado futuro corresponde a perder la marca distinguida en $j$.

Para la ley de la suma se requieren las dos integraciones de [97] y [99]. Comprobé los siguientes puntos de enlace.

* El factor armónico de [96] cuenta ambos huecos iniciales de cada lado. En [97, (5)–(7)] el exterior permite todas las opciones relevantes con el mismo peso porque las primeras longitudes que se mueven son interiores a sus tableaux. Las dos ternas de relojes se usan después de retirar el condicionamiento de regularidad, con el error de masa allí indicado. En [96, (8)] los errores con $x=R=\ell^{1/10}$ son $O(k^2\ell^{-1/20}+e^{-c_*k})$. En [96, (4)] el precio de las holguras de [97, (8)] es $O((1+\ell^{3/100})\ell^{-1/20})$. Ambos admiten la precisión $\ell^{-1/100}$ de [97]. No se necesita una ley condicional en el salto escogido de una muestra.
* En [99, §2] el corte con etiqueta $i$ de déficit uno puede quedar dentro del tiempo asignado a esa fila. Lo encierran los cortes tras $i-1$ y tras $i$. Aplicar [98, (1)](98_incrementos_en_dos_direcciones.md) a esos prefijos y sus complementos justifica las dos zonas de pendiente, con error adicional $O(H/(\eta m))$ al desplazar los niveles. [98, (2)] cubre los incrementos de hasta $4H$. En [99, (6)] el desplazamiento de la parte central completa sube la suma en $i$ al menos tanto como las demás y conserva los dos empates. El precio de retirar los pisos se mide por separado para $h=0,2$.
* Con $n=\lfloor\ell^{1/400}\rfloor$, fijar en cero los dos primeros incrementos de ambas sucesiones de [99, §4] da el cociente $A_{n-2}/A_n$. Los dos factores binomiales de (8) aportan $D^{-4}=\ell^{-2}$, con $H_{n-2}/H_n=1+O(1/n)$. Los errores $n/\sqrt H$, $n^{-1/2}$ y $D^{-1}$ tienen exponentes $1/400,1/800,1/2$, todos mayores que $1/1000$. La masa de referencia es $T(1+O(\eta))$ y $T\ell^{-2}=q$.
* En [99, §5], [92, (3)–(5)](92_cota_de_la_perdida_sin_logaritmos.md) da $K(m/\ell^2+\ell^{-3/2})$ para tamaños al menos tres y $K(\eta q+\ell^{-1})$ para tamaño dos en los tiempos extremos. Las omisiones sin salto cuestan $K$ y las llegadas malas en la región cuestan $O(q\ell^{-1/100})$ en número. Para retirar estas últimas de la suma de costos se paga a lo sumo $k$ por cada una, también fuera de la ley armónica.

Por tanto los dos datos necesarios son
$$
      \mathbb E N_{\rm resto}\le C q\ell^{-1/200},
      \qquad \mathbb E\Sigma=\kappa q+O(q\ell^{-1/1000}),
$$
donde $N_{\rm resto}$ cuenta las filas omitidas por $\pi$ que no corresponden a una llegada buena en la región. Una llegada buena de costo cero sigue correspondiendo a una fila. No hay paso de concentración de $\Sigma$.

## 2. Elecciones simultáneas y construcción desde la canónica

Se pueden imponer en un mismo acierto las duraciones de [90, §2](90_costo_de_visitar_todas_las_filas.md), la reparación de [44, (4a)](44_base_de_la_induccion.md), los huecos y la viabilidad, [61, (1)](61_bordes_logaritmicos.md) y [102, §1]. Para el pago final de una excepción de probabilidad $O_A(\ell^{-A})$ basta por ejemplo $A=20$ después de las uniones. En efecto la cuenta total tiene media $m^2\ell\le\ell^5$ y norma segunda $O(\ell^5)$, mientras $0\le\Sigma\le mk$. Se fija primero la precisión y luego las constantes y potencias logarítmicas, incluido $M_0$ de [90]. Eventualmente $M_0\ll H$ y los huecos admitidos son mucho menores que $R$. Se excluyen además las coincidencias de tiempos y las diferencias exactamente $R,2R,3R$ entre marcas, eventos nulos para los parámetros deterministas.

Sea $I_t=[t-R,t+R]$ la ventana de una llegada buena. La permanencia en $i$ antes y en $j$ después, durante $3R$ en cada lado, excluye otra llegada buena a distancia $\le3R$. Los intervalos $[t-2R,t-R)$ y $(t+R,t+2R]$ quedan fuera de todas las ventanas. En ellos hay marcas de $i,j$ respectivamente, y $\pi$ debe recogerlas pues se podrían insertar en caso contrario. Así se conserva la visita a ambas filas al sustituir la parte de $I_t$ por un óptimo de la terna que visita $r$. Esto cubre también el caso de dos saltos que comparten la fila de llegada del primero y partida del segundo.

Con los cortes de primera llegada de [92, §1] sólo hay que mover los dos cortes tras $i$ y $r$, ambos antes en $t$. Se pueden tomar en la primera y última marcas elegidas de $r$ dentro de $I_t$, respectivamente. Las parejas de índices de corte de distintas sustituciones son disjuntas, y los intervalos de sustitución están en el orden de las filas. Las marcas conservadas a ambos lados garantizan la compatibilidad con las fronteras vecinas. Cada corte se desplaza a lo sumo $R$ en total. El peso de la cadena así obtenida es exactamente $L-\Sigma$ por la igualdad local de [97, §6].

Al dividir las filas en bloques de altura $d$ entre $M_0$ y $2M_0$, la duración anterior en $[d\ell/2,2d\ell]$ cambia en a lo sumo $2R$. La nueva pendiente está en $[\ell/4,4\ell]$ y $2M_0\le\lfloor\ell^{1/20}\rfloor$. En un bloque todavía incompleto, [44, (4a)] permite sustituir por visitas perdiendo a lo sumo $C_A d^2\Lambda$ frente al libre local, que domina el peso actual. No se requiere que la cadena modificada sea óptima. Las bandas son disjuntas en filas y las puntas temporales comunes no generan repetición de marcas. Hay a lo sumo $N_{\rm resto}$ bloques así tratados. Queda $(L-V-\Sigma)_+\le K N_{\rm resto}$ en el acierto, que da la primera cota de (1) con margen $1/200-1/250=1/1000$ para absorber $K$.

## 3. Marcas comunes y suma sin superposición de las pérdidas

Fijo un óptimo de visitas $\rho$ en el acierto. Para cada llegada acompañada, las dos marcas comunes elegidas en los grupos de [103, §3] tienen etiquetas y tiempos $p_1<p_2$, $u_1<u_2$. Escribo $d=p_2-p_1+1$. Se tiene
$$
   2H+3\le d\le4H+1,\qquad
   s_{p_1-1}\le u_1\le s_{p_1}\le s_{p_2-1}\le u_2\le s_{p_2},
$$
donde $s_a$ es el corte tras $a$ filas en $\pi$. Por [90, §2],
$$
          (d-2)\ell/2\le u_2-u_1\le2d\ell.
$$
Ambas alturas $d-2,d$ superan $M_0$, la pendiente es admisible y $d\le\lfloor\ell^{1/20}\rfloor$ para $\ell$ grande. Las dos marcas extremas se pueden agregar a cualquier cadena local que las omita. Son los extremos de tiempo y de etiqueta en el rectángulo cerrado y no hay coincidencias. La porción de $\rho$ visita toda fila interior por monotonía. Un mejor óptimo local del tipo correspondiente se podría pegar en $\pi$ o en $\rho$, conservando cada marca extrema una sola vez. Esto prueba la optimalidad local de ambas porciones.

Para esta llegada sola, sustituir en $\pi$ el tramo cerrado por el de $\rho$ da, por [44, (4a)], déficit a lo sumo $C_A(4H+1)^2\Lambda=o(\ell^{3/100})$. Así se usa la tolerancia $B$ de [97], aunque el déficit global de $\rho$ pueda ser mucho mayor. Se tiene $u_1<t-3R$ y $u_2>t+3R$ por las etiquetas de los dos grupos y la permanencia de $\pi$. Para un corte dentro de $(u_1,u_2)$ las etiquetas compatibles quedan entre la de la última marca anterior y la de la primera posterior. En los dos extremos de $I_t$ estas marcas son las mismas en la cadena sustituida y en $\rho$, pues el tramo compartido incluye las dos puntas. Por tanto [97, §§2 y 6] obliga a los mismos cortes $i,j$ en $\rho$. Toda marca de $\rho$ en $I_t$ pertenece a la terna y toda visita a $r$ tiene que hacerse allí.

La ganancia al reemplazar en $\rho$ su parte en $I_t$ por el libre de esa terna es entonces al menos $c$. Para dos ventanas consecutivas en orden temporal se cumple $j_{\rm anterior}\le i_{\rm siguiente}$ por la canónica. Si en la separación quedan marcas de $\rho$, sus etiquetas están entre esos dos valores por los cortes recién verificados. Si no queda ninguna, la desigualdad entre etiquetas basta. Así las sustituciones simultáneas producen una cadena libre de peso al menos $V+\sum_{\rm acompañadas}c$, lo que prueba (4). Los rectángulos definidos por las marcas comunes sólo se usan uno por vez para certificar los cortes. Incluso elegir las mismas marcas comunes en dos certificaciones no repite ningún sumando de la ganancia.

## 4. Excepciones de costo grande y de separación

Para cada llegada de $\Sigma$, la fila $r=i+1$ está en $\mathcal I$ de [101, §1](101_remuestreo_de_bandas_de_omision.md), porque $i$ queda al menos a $\eta m/4$ de los bordes y $\eta m\to\infty$. La omisión en $\pi$ implica $O_r$. Por la inyectividad en $r$, $\Sigma\le k Z$ incluso fuera del acierto. Con $b=D\ell^{1/5000}$ se obtiene de [92, (1)] y [101, (1)]
$$
 \begin{split}
    \Pr(L-V>b)
       &\le C q/b\le C\ell^{1/10000-1/5000}=C\ell^{-1/10000},\\
   \mathbb E[\Sigma\mathbf1_{\{L-V>b\}}]
       &\le k\|Z\|_2\Pr(L-V>b)^{1/2}\le K q\ell^{-1/20000}.
 \end{split}
$$
El segundo momento es el del número de filas con alguna omisión óptima, suficientemente grande para mayorar la suma de la canónica. La primera media sólo requiere la cota superior de pérdida de [92].

En $L-V\le b$ los dos déficits son $\le b<B_0$. Las fronteras de las particiones de los dos grupos tienen índices $f$ en
$$
            [r-2H-1,r-H-1]\quad\text{o}\quad [r+H,r+2H].
$$
Se tiene $|r-f|\ge H$ y $2\ell^{1/4}\le f\le m-2\ell^{1/4}$, ya que $\eta m\ge\ell^{3/2-1/50}$. Para cada $r$ hay a lo sumo $2(\lceil\Lambda\rceil+1)$ posibilidades deterministas. Si falta una marca común en alguno de los grupos, [102, §1] da en una de estas fronteras dos tiempos de corte separados por al menos $W$. Para cada uno el perfil $X_f+Y_{f+1}$ domina el peso de su cadena, por la convención cerrada y la separación de las filas. Así se obtiene $A_f(b)$ con la tolerancia de las cadenas originales. El umbral mayor $B_0$ se usa para habilitar [102].

Verifiqué la diferencia de tolerancias al pasar de [100, (1)–(2)](100_listas_de_cortes_y_casi_empates.md) a [101]. Allí $d_*=\lceil\ell^{1/4000}\rceil$ y $\sqrt{b/(d_*D)}=O(\ell^{-1/40000})$. La prueba de [98, §2] llega a ese tamaño con esta tolerancia, aunque $d_*<H/2$. El cambio de una banda cuesta $KD$ al óptimo y $KD\sqrt{d_*}$ a la competidora. Se cumple $b+KD(1+\sqrt{d_*})<B_0$ para $\ell$ grande. La lista en la copia usa el primer costo, con su potencia logarítmica fijada antes del largo de celda. El ensayo de [101, (3)] en la banda original, tras quitar el acierto, es independiente de los datos de la copia. Por el segundo momento de la lista y la probabilidad de dos cortes en la copia se pierde la mitad del exponente $1/700$, lo que da $1/1400$ en [101, (2)]. En la estimación de $Z$ los pares con bandas superpuestas cuestan $Kq$ y los demás $Kq^2$ por [101, §4].

Por tanto basta sumar **probabilidades conjuntas** de $O_r\cap A_f(b)$ para esos pares fijos, sin condicionar en los testigos ni en el acierto. Su contribución en costo es a lo sumo
$$
      2mk(\lceil\Lambda\rceil+1)K\ell^{-1-1/1400}
                                    \le K' q\ell^{-1/1400}.
$$
Por (4) sólo hay que pagar las llegadas no acompañadas. Esta última cota y (5) admiten el exponente $1/30000$, con holgura mínima $1/20000-1/30000=1/60000$ para los logaritmos. Si se deja pendiente [102], el paso que depende de ese insumo es precisamente la implicación desde la falta de una marca común al casi empate en alguna frontera.

## 5. Supremos en los perfiles y paso a la forma

En puntas deterministas cerradas o semiabiertas casi seguramente coinciden las cuentas. Con los pisos cero se cumple $V\le H_S\le H_G\le H_F\le L$ por [59, §2](59_transferencia_osbd.md). Los dos supremos se alcanzan en $S$ y $F$ respectivamente, y
$$
 \begin{split}
    \sup_G(L-H_G-\Sigma)_+ &\le (L-V-\Sigma)_+,\\
    \sup_G(\Sigma-L+H_G)_+ &\le (\Sigma-L+V)_++H_F-V .
 \end{split}
$$
Por [61, (1)] el último costo tiene esperanza $O(\Lambda)$ pagando el fallo como en §2. Es absorbible porque $q\ge\ell^{1/2}$. Al restar las esperanzas de las dos partes positivas y usar [99, (2)] queda (2) de [103], uniformemente también para selecciones medibles de perfiles.

Para la forma se puede usar directamente $\mathcal D_m(m\ell)=\mathbb E(L-V)$ de [67, (1)](67_defecto_medio.md). Por (1) y la media de $\Sigma$, su cociente por $m$ es $\kappa/\ell+O(\ell^{-1-1/30000})$. En la misma duración determinista [67, (1)] y [72, (1) y §5](72_potencia_casi_media.md) comparan esa media con $m v(\ell)$, donde $v(\ell)=\ell+2\sqrt\ell-g(\ell)$ y $g$ es la de [56, (1)–(2)](56_forma_de_visitas.md). Se usa el primer valor absoluto de [67, (1)], sin el término de variación temporal y sin una afirmación de concentración en los relojes.

En efecto, el grado $\nu=2$ admite $m=\lfloor\ell^{3/2+\delta}\rfloor$, dentro del intervalo de [103] eventualmente. Para $\gamma=1/2-1/100000$ se puede fijar en [72, §5] cualquier entero $J>25050$ antes de hacer crecer $\ell$. Con $s_m=\sqrt\ell m^{1/3}$ de [43, (1)](43_consistencia_de_centros.md), el error por fila es
$$
        C\ell^{1/100000}m^{-2/3}
          =O(\ell^{-1-17/300000})
          =o(\ell^{-1-1/30000}).
$$
El redondeo sólo altera la constante de esa cota. Resulta (3) con el signo escrito y la constante de [96, (8)–(9)]. El cálculo identifica la media física. La sustitución de la suma aleatoria por su media dentro de las partes positivas, o la diferenciación del resto, requerirían argumentos adicionales y quedan fuera del enunciado.
