# Revisión adversarial de las dos bandas en tiempos largos

**14 de diciembre de 2026. Dictamen favorable.** Revisé [274](274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md), SHA-256 abreviado 3bbf6149e69bcee1. Bajo (1), se prueban (2) y (3) en la ley ordinaria. Se prueba (4) desde [272, (2) y (4)](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md), d2013a5779e9764c, entrada que ya cuenta con [dictamen favorable](revision_272.md). El mismo costo $C a_s$ sirve para la suma de los cuatro errores en ambas lecturas. No encuentro una laguna.

## 1. Qué se transfiere y qué se debe uniformar

Cotejé [13, Ahorro y Delgada](../../avances/auditoria_kpz/prueba/13_bandas.md), 26876aafe01f85b2, y [14, Consulta, Intervalo y transferencia](../../avances/auditoria_kpz/prueba/14_testigos.md), 32ed25d81821bcc7. La [segunda lectura de testigos](../../avances/auditoria_kpz/lecturas/testigos.md), a86d95eda01fbb7d, verifica 13 y la versión b68a13020370b448 de 14. La [lectura de la arista nueva](../../avances/auditoria_kpz/lecturas/arista_nueva.md), 860f8c6e090241d2, coteja la precisión de las consultas en la versión actual de 14. En [274] los tiempos son deterministas. La comparación de las dos bandas se hace íntegramente bajo la ley ordinaria. Las cotas cuantitativas para precios que divergen provienen de la línea del eje.

Los modelos de [59, §§1–2](59_transferencia_osbd.md), ee11e302642973a4, y [01, Caminos](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, dan los mismos máximos en los cortes deterministas. La entrada de semilla sin acceso da $-\infty$. Cada avance cobra en la fila de llegada y el término afín lleva signo $+r$ por avance. Si se admiten certificados que omiten permanencias, cobrarlas todas sólo mejora el premio y conserva trayectoria y ocupación. Las épocas deterministas no tienen marcas casi seguramente, también para casi todo corte integrado en (4) por Tonelli. El perfil ordinario de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, tiene gradiente medio $r$ y corriente media $j$ por unidad de tiempo. Se usa una sola ancla para comparar alturas. La versión en diferencias por el pasado se explicita en [03, primer apartado](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad.

Fijado $\kappa>0$, (1) equivale para $M>1$ a
$$
 \log s\ge64\,\kappa^{-2}\log^2 M.
$$
En particular $M^8\le L_s=s^{o(1)}$, $R_s=s^{1-o(1)}$ y $a_s=s^{1/2-o(1)}$. El régimen no exige una cota superior en $s$. En lo que sigue se toma $B$ fijo para cada desigualdad de probabilidad y se aumenta el exponente pedido a las entradas antes de toda unión polinómica. El caso de tiempos largos de (4) permite aumentar el umbral de $M$ según $B$ como en [272].

## 2. Localización de los ganadores

Sea $\mathcal T=\{s\}\cup([\sqrt s,s]\cap\mathbb Z)$. Hacia un destino fijo, el mayor avance viable a duración $t\in\mathcal T$ tiene ley $\mathrm{Pois}(t)$ por [208, §1](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd. El exceso sobre $3t$ cuesta $Ce^{-dt}$. Por [223, (3)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, con su [verificación §1](revision_223.md), se admite $z=t^{1/10}$ y el recorte $p$ es $O(t^{11/20})$. En particular
$$
 \frac{1+p}{ct}\le C M^2 t^{-9/20}=o(1),\qquad
 \frac{M(1+p)}{t^{2/3}}\le C M t^{-7/60}=o(1).
$$
Las estimaciones son uniformes en $\mathcal T$. La dirección $(m_t-p/2)/(t-p)$ pertenece a $[c/2,2c]$, donde [208, (3)–(4)] da módulo Lipschitz $CM$ para $G$. La erosión finita garantiza acceso. Al volver a $tG(c)$ se paga $O(M(1+p))$, incluido el piso de $ct$. Como $G(c)=j-rc$ y $r(m_t-ct)\ge0$, se obtiene (5) con fallo $\le Ce^{-t^{1/10}}$.

En el corte $v-t$ escribamos
$$
 e_l(t)=h_{y-l}(v-t)-h_{y-m_t}(v-t)-r(l-m_t).
$$
Su módulo es el error espacial de longitud $n=|l-m_t|$ con extremo izquierdo $k=y-\max(l,m_t)$. Si $n=0$ es nulo. Para $0\le l\le3t$ la norma a orden $q=\lceil(\log s)^{B+2}\rceil$ está acotada por $CM^2\sqrt t(\log s)^{D_B}$ por [270, (1)](270_dos_signos_espaciales_por_entrada_desde_una_fila.md), cb8d5c8ffd249c16. El cociente con $t^{2/3}$ tiende a cero. Markov deja fallo $\le e^{-q}$ a $s$ grande. Esto paga simultáneamente los $O(s^2)$ pares $t,l$ en (6).

Si el segmento final de un óptimo de equilibrio tiene avance $l$ y cobro $H_t$, por composición realiza el máximo con la entrada de $v-t$. De lo contrario se podría mejorar la trayectoria completa. Comparando con el candidato $m_t$, tenemos
$$
 H_t+rl+e_l(t)\ge H_{v-t,v}(y-m_t,y)+r m_t\ge tj-t^{2/3}.
$$
Ensayamos ambos precios $r'=r\pm t^{-1/8}$ antes de seleccionar el signo. Por [208, (5)] se cumple $v(r')\le2$. En [267, (1)](267_martingala_inversa_y_certificado_de_la_forma.md), 751f46097f96af2e, el logaritmo del momento exponencial centrado es $\le2\mathrm e^2t\alpha^2$ para $0<\alpha\le1$. Con $\alpha=t^{-1/3}/(4\mathrm e^2)$ cada fallo a altura $t^{2/3}$ cuesta $\le e^{-d_1t^{1/3}}$.

Para aplicar [268, (1)](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, basta fijar una sola cota superior de precio en el interior, por ejemplo $r(1/2)$. El intervalo entre $r$ y $r'$ queda a su izquierda para $M$ grande. De $v'(r)=c$, por dualidad y diferenciabilidad, y $\log(2+t^{1/8})\ge(\log s)/16$, se deduce
$$
 0\le v(r')-v(r)-c(r'-r)
     \le C t^{-1/8}e^{-d\sqrt{\log s}}
$$
con $d$ igual a un cuarto de la constante del módulo. Al comparar con el máximo afín al precio elegido con el signo de $l-ct$ se obtiene
$$
 |l-ct|\le3t^{19/24}+Ct e^{-d\sqrt{\log s}}=o(R_s)
$$
para $8\kappa<d$. Entre dos consultas sucesivas la monotonía permite agregar a lo sumo $c$ al máximo error de los extremos. Hasta $\lceil\sqrt s\rceil$ se agrega a lo sumo $c\lceil\sqrt s\rceil=o(R_s)$. Esto cubre ambos lados de cada salto y el extremo inicial aunque $s$ sea real. Vale para todos los empates. Para $W_y$ basta una sola comparación en $t=s$, usando (5) directamente sin $e_l(s)$. Sólo queda localizado el **origen** de cada ganador libre. Su recorrido intermedio no se usará en (7).

## 3. Tolerancia de (7), independencia y centrado

Para los orígenes en la banda inicial se tiene $|l-m|\le R_s+1$. Las diferencias entre las dos réplicas en cada cara tienen longitud $\lceil4R_s\rceil$. El costo de [270] para todas las consultas finas de §3, con el orden anterior y cualquier exponente fijo $D$ requerido, satisface
$$
 \frac{M^2\sqrt{10R_s+10}\,(\log s)^D}{a_s}
        \le C L_s^{-3/4}(\log s)^D=o(1).
$$
En la intersección de éxitos,
$$
 X_y+js=\max_\pi\{H(\pi)+r\Delta i+e_{\Delta i}(s)\}.
$$
Todo óptimo del perfil queda en la banda, luego su premio sin entrada está al menos en $X_y+js-a_s$. Es positivo por (5) y $j\ge1$, de modo que el piso de $V_y$ está inactivo. En la otra dirección, los ganadores de $W_y$ y $V_y$ tienen origen en la banda inicial. Cada uno tiene premio $\le X_y+js+a_s$. Se obtiene (7) sin suponer la localización completa del libre.

Con $y'=y+\lceil4R_s\rceil$, al restar los $X$ se cancelan las medias de las diferencias espaciales en las dos caras. Así $|X_y-X_{y'}|\le2a_s$ y $|V_y-V_{y'}|\le4a_s$. Las dos variables $V$ se leen en regiones deterministas disjuntas de fila y tiempo. El hecho de que cierta fila pueda pertenecer a ambas regiones en épocas distintas mantiene independientes los incrementos respectivos de su reloj. Las restricciones se verifican en cada intervalo de constancia y en ambos lados de cada salto, usando sólo las marcas del recinto. La igualdad de leyes resulta de traslación entera. Para toda mediana $d_s$,
$$
 \Pr(|V_y-d_s|>4a_s)\le 2\Pr(|V_y-V_{y'}|>4a_s).
$$
Se cruzan los excesos estrictos con los semiejes cerrados de la otra réplica, lo que permite átomos. La independencia aquí es incondicional, previa al recorte por los sucesos de éxito.

Por la cuenta de [255, §2](255_rareza_relativa_uniforme_para_gradientes_positivos.md), f770f6d51e20defc, y $r<0$, $0\le d_s\le\lceil16s\rceil$ a $s$ grande. La corriente centrada en $y$ menos el incremento espacial centrado desde $y-m$ hasta $y$ en la entrada da exactamente $X_y$. Así $\mathbb E X_y=0$, y por [269, (1)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, y [270, (1)],
$$
 \|X_y\|_2\le C\sqrt s\,(\log s)^{3/2}
          + CM^2\sqrt m\,(\log s)^{12}\le Cs .
$$
El aporte a la primera norma de $X_y+js-d_s$ sobre el fallo es $o(1)$ por Cauchy–Schwarz, usando por ejemplo $B=2$ para la probabilidad conjunta. En el éxito su módulo es $\le5a_s$. Esto da $|d_s-js|\le6a_s$ eventualmente. Se pueden usar $10a_s$ para $|V_y-js|$, $11a_s$ para $|X_y|$ y $12a_s$ para cada uno de $|W_y-js|$ y $|H(\pi)+r\Delta i-js|$. Así el mismo umbral total $45a_s$ sirve al volver a deducir (2) desde los controles de la losa y del perfil.

## 4. Exclusión en una región prescrita

En (3) entiendo fijada la época terminal $v$ de la losa de §1. El volumen de la región dentro de la losa es $D\le C_0sL_s$. La finitud del cono de cada una de las puntas y la finitud local permiten ordenar las palabras admisibles y escoger el primer testigo del evento $F$ de existencia antes de la perturbación. La ocupación en cada tramo constante es la integral del indicador de una sección temporal determinista entre dos tiempos medibles.

Condicionalmente al ambiente original en $F$, las marcas agregadas sobre la fila ocupada están en un conjunto ya determinado de volumen al menos $\epsilon s$. Sus permanencias añaden una Poisson de media al menos $\epsilon\sqrt s/L_s$ al cobro, sin variar el avance. La probabilidad de ganar al menos la mitad de ese mínimo es $\ge1/2$ para $s$ grande. El margen $\epsilon/(2L_s)-L_s^{-2}>45L_s^{-3}$ garantiza entonces que alguno de los $W$ de la lista exceda $js+45a_s$. Sea $U$ este evento de máximos. Con $N$ el conteo en la región y $\lambda=1/(\sqrt sL_s)$, la densidad de la ley aumentada es $\mathcal D=e^{-\lambda D}(1+\lambda)^N$. Se tiene
$$
 \tfrac12\Pr(F)\le\mathbb E[\mathcal D\,{\bf1}_U]
 \le e^{\lambda^2D/2}\Pr(U)^{1/2}
 \le e^{C_0/(2L_s)}\Pr(U)^{1/2}.
$$
La unión sobre $C_0s^2$ terminales y la raíz conservan el tipo de fallo. Esta prueba requiere la región y la lista prescritas para los relojes ensayados. Si se dibuja la región a partir de un ganador en esos mismos relojes, la densidad precedente no da esa estimación.

## 5. Transferencia integrada

Se mantiene el par $A,w$ de [272, (1)] y el umbral entero $z\ge0$. Una vez fijados $u,i$ y la información $\mathcal G_u\vee\mathcal F_{u-a-s}$ de [272], la fila $y=y_i(u)$ está determinada sobre $J_i$ y los relojes de la losa tienen la ley ordinaria. La información pasada usa el perfil en diferencias. Los controles de $V_y,W_y$ obtenidos en §3 son sucesos de esos relojes solos, aunque la demostración de la probabilidad ordinaria usó un equilibrio. Lo mismo ocurre con los conos, la semilla de (5) y las dos comparaciones afines. Para todos ellos se usa [272, (2)] con duración determinista $a+s$.

Para $e_l(t)$ se toma en [272, (4)] $k=y-\max(l,m_t)$, $n=|l-m_t|>0$, antigüedad $a+t$ y escala $4s$. Se cumple $n\le 3s$ y $4s\ge M^8$. La orientación inversa sólo cambia el signo del error. La misma prueba sirve para el control fino de entrada con $t=s$ y $|l-m|\le R_s+1$. Los errores $M^2\sqrt n(\log(4s))^{C_2}$ caben respectivamente en $t^{2/3}$ y $a_s$ por §§2–3 para cada exponente fijo. Se prueban todas las longitudes antes de la selección. Esto conserva la elegibilidad de $k$ aun si el ganador depende de toda la losa.

Por ejemplo, para el exponente final $B$ podemos pedir $b=B+102$ a las probabilidades ordinarias de relojes y al exponente $b_0$ de [272, (4)]. Como $2+a+t\le(2+a)(2+s)$, tras $O(s^2)$ pruebas la pérdida total, aparte de $C_b A w(z)$, se domina por
$$
 \exp\!\left\{C\log^{100}(2+a)+C'\log^{100}(2+s)
                  +O(\log s)-\tfrac12(\log s)^b\right\}.
$$
Esto da (4) conservando el costo en $a$ y sin introducir un factor por horizonte. La banda se recupera mediante §2, y $V_y$ ya transferido con su centro $js$ permite repetir (7) y las cuatro cotas de §3. Bajo la medida de aristas no se invoca independencia de las dos réplicas ni una media nula de $X_y$.

**Alcance.** Las cotas son uniformes para consultas individuales en los rangos fijados. En (4) la fila puede ser elegida de modo conjuntamente medible por los relojes posteriores a $u$. La duración $s$ y la antigüedad $a$ se fijan de antemano. El factor $A$ controla una integral y la pérdida por antigüedad sigue explícita. La nota no deduce de (4) una cota de $A$ uniforme en el horizonte, ni la pequeñez del fallo cuando $a$ crece sin control respecto de $s$.
