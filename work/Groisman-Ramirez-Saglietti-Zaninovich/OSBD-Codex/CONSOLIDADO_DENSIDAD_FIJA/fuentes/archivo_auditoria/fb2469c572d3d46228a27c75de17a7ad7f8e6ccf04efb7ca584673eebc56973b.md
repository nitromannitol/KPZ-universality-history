
## Precios en el segundo sorteo

Para cada par de puertos ponemos
$$
       Z^+=0,\qquad Z^-=\tfrac12\big[P(q')+Q(q')-P(p)-Q(p)\big].
$$
Así $|Z^-|\le2D$. Entre $Z^\nu+P(T^\nu)$ gana el signo menos y entre $Z^\nu+Q(T^\nu)$ gana el más. La ventaja en ambos casos es la mitad de la diferencia en (Puertos), al menos $d/2$.

Fijaremos una altura $H$ grande antes de $\pi,\sigma$. Pedimos en (Premios) tolerancia $\varepsilon_0$, penalización de (Inactivo) al menos uno y radios $r_0$. En la primera losa breve pedimos $H$ en el centro único. En la segunda pedimos $H$ en los dos centros. Para cada nivel $1\le l\le m$ pedimos en los dos centros los valores
$$
            H-U_l^\nu-\mathbf1_{\{l=1\}} M^\nu
                              +\mathbf1_{\{l=m\}} Z^\nu
 \tag{Ajuste-hileras}
$$
redondeados a una malla fija con error $\le\varepsilon_0$. Los $U_l^\nu,M^\nu$ son los de la referencia. Las alturas pedidas difieren de $H$ a lo sumo en $C_0=A_0+2D+3$, incluyendo los redondeos. Se toma $H\ge H_0+C_0$ y $H_{\max}=H+C_0$ en (Premios).

Hay una cantidad acotada de posibles consultas por opción de fechas, enumerando todos los niveles, parejas de puertos y parejas de alturas redondeadas. En las dos primeras losas se eligen exactamente los mismos requisitos y eventos locales para las dos cajas, transportados de una celda canónica. Las mallas y las fechas pueden elegirse comunes para los tamaños $n,n'$ en sus índices comunes. Para $n\le n'\le2n$ se tiene $\log_2 n'\le N+1$, por lo que basta reducir al comienzo el presupuesto de índices excepcionales si ambos se miden con $N$.

Se usa una vez (Premio-exterior) con la lista así determinada. Tomamos $\pi$ suficientemente chico para su conclusión y para que $2(m+2)\sqrt\pi<1/2$. Después fijamos $\sigma$ suficientemente pequeño para (Premios) y las restricciones precedentes. Se imponen como condición exterior todas las de (Datos-exteriores), (Puertos), (Fondo-exterior) y (Premio-exterior). Son condiciones con la frecuencia pedida. Se toma la primera opción de fechas que ambos exteriores admitan, **antes** de generar la referencia.

En la segunda muestra, dado el par de exteriores y toda la referencia, volvemos a sortear con ley ordinaria las partes de las losas breves dentro de los recintos. En las dos primeras se hace el sorteo común y en las demás se hace independiente entre ambientes. Hay independencia entre losas distintas. Para cada requisito local $E$ su costo en probabilidad es $\ge p>0$ uniforme, con la lista de premios ya decidida en la referencia. Son dos eventos locales compartidos y $2m$ independientes. Condicionado en el éxito de todos, la suma de las cotas de fallo de $G$ es $\le2(m+2)\sqrt\pi$, pues para cada losa los otros requisitos locales son independientes y en las compartidas se usa un solo $E$ y se pagan ambos fallos. Por (Referencia-común) el evento de éxito conjunto tiene probabilidad al menos
$$
                  p_*=(p_c/2)\,p^{2m+2}\big(1-2(m+2)\sqrt\pi\big)>0 .
 \tag{Costo-empalme}
$$
Se vuelve a sortear también si falló la referencia, en cuyo caso no se reclama éxito. Los premios prescriben un evento a verificar en el nuevo sorteo. El relleno final en cada recinto conserva la ley ordinaria dada la pareja de exteriores.

## Caminos candidatos

En las dos realizaciones finales tomamos un destino, de precio de salida $P_e=P$ o $Q$. Calculamos el valor como suma de $f$, premio en toda la caja y precio de salida, con las normalizaciones ya fijadas. El cálculo vale para la realización de éxito y también si se reemplaza una hija y se prueba una palabra en la zona admitida en (Valor-medio). En este último caso basta por ahora que la modificación quede en $|x|\le1/2$, con margen temporal $\beta/2$ en la losa media y las dos pruebas locales. Localizaremos primero la separación sin tal reemplazo.

En cada hilera $\nu$ se alcanza por lo menos
$$
 \begin{gathered}
             A_\nu-E_0,\qquad
       A_\nu=V+(m+2)H+Z^\nu+P_e(T^\nu),\\
       E_0=3\lambda+10(m+3)\varepsilon_0<d/100 .
 \end{gathered}
 \tag{Candidato}
$$
Se elige en cada losa breve el activo del centro correspondiente con premio a distancia a lo sumo $\varepsilon_0$ por debajo del pedido. Se unen sus puntas por óptimos de los conectores. La entrada contribuye $V$ con error $\le\varepsilon_0$ y la losa media $M^\nu$ con error $\le4\varepsilon_0$ por el módulo y (Valor-medio). Los conectores de la hilera dan los $U_l^\nu$ con error $\le\varepsilon_0$ cada uno y la salida da el precio del puerto con error $\le3\lambda$ por (Salida-puerto). Al sumar se cancelan los $U_l^\nu$ y $M^\nu$. El error acumulado aparte de la salida es a lo sumo $(1+4+m+(m+2)+m)\varepsilon_0$, incluyendo los redondeos.


## Forzar todos los premios

Un camino que evita $U_C$ vale a lo sumo $D$ por (Datos-exteriores), también con las modificaciones interiores. Para otro camino sea $Z$ el máximo de $|x|$ a lo largo de la caja y $b_*$ la cantidad de losas breves en que es activo. Su valor es a lo sumo
$$
 \begin{aligned}
   & b_*(H+C_0+1)+2D(1+Z)^{3/4}+C'(1+Z)^\xi\\
   &\hspace{30mm}{}-k'\big[Z-W-2(m+2)\big]^+ .
 \end{aligned}
 \tag{Omitir}
$$
Los dos datos de borde dan los términos de exponente $3/4$. En cada losa breve inactiva rige (Inactivo). En los conectores rige (Fondo-madre) o (Techo-medio). Por tanto fuera de los tramos activos se conserva una penalización por unidad de oscilación acotada por abajo por $k'>0$. Como el camino visita $|x|\le W$, la suma de las oscilaciones domina $Z-W$. En cada tramo activo se consumen a lo sumo $2r_0\le2$ de oscilación. Esto da (Omitir) con $C',k'$ independientes de $H,\pi,\sigma$ y del $q$ suficientemente chico.

El supremo en $Z\ge0$ de los tres últimos términos de (Omitir) es un número finito $C''$. Por (Candidato) basta exigir
$$
        (m+2)H-A_0-3D-E_0
            >\max\{D,\ (m+1)(H+C_0+1)+C''\}
$$
para que todo ganador sea activo en **todas** las losas breves. Así se fija $H$ antes de la lista de consultas y la elección de $\pi,\sigma$.

## Excluir todo cruce

Para un camino activo en todas las losas breves escribimos $\nu_0,\ldots,\nu_m$ para los signos de los centros usados en las losas de dos centros. Sea $J$ el número de cambios de signo. En cada losa activa restamos de la altura pedida, aumentada en $\varepsilon_0$, el premio efectivo del camino. Llamemos $\Lambda$ a la suma de esas diferencias no negativas, incluyendo la losa de centro único. El mismo cálculo que el de (Candidato), ahora por arriba, da el mayorante
$$
 \begin{aligned}
     A_{\nu_m}+E_0-\Lambda-9J
        +M^{\nu_0}-M^{\nu_1}
                -2A_0\mathbf1_{\{\nu_0\ne\nu_1\}} .
 \end{aligned}
 \tag{Costo-cruces}
$$
En efecto en cada paso $l$ se resta el premio $U_l^{\nu_l}$ del conector hacia el centro de **llegada** desde su propia hilera. Si hubo cruce, el conector usado da a lo sumo $-10-2A_0$ por (Cruzar-hileras), frente a $U_l^{\nu_l}\ge-1$. Se pierde al menos $9+2A_0$, guardando el segundo sumando sólo en el primer paso. La losa media aporta $M^{\nu_0}$ y el ajuste en $l=1$ resta $M^{\nu_1}$. La diferencia queda absorbida aun si se cruzó allí.

Comparando con (Candidato) para el mismo signo terminal, todo ganador tiene $J=0$ y $\Lambda\le2E_0$. Por la ventaja $d/2>2E_0$ entre signos, gana siempre la hilera menos hacia el primer destino y la más hacia el segundo. En particular en cada losa breve el premio de todo ganador supera la altura pedida menos uno. Estos cálculos valen sin elegir desempate y en todas las versiones de prueba.

