# Revisión independiente de [352] · Masa de contacto con protección local

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [352, §§1–4](352_masa_local_de_contacto_uniforme_sin_restriccion_de_volumen.md), SHA-256 c66d0a17f425c5dbd2e54d08ccf7d5e4ebac8b40e5a3d093dd497c53ac7dda92. La primera versión leída, ae6abdd9e079d250, requería distinguir la versión de N200 revisada por la fuente de la consultada actualmente. Cotejé la precisión incorporada en §1 y comprobé por la huella que ése es el único cambio. Considero demostradas (1)–(6) con las entradas previas, sin objeciones pendientes.

La afirmación uniforme es para cada precio y par de puntas deterministas, con la época menor trasladada a cero. Las constantes son independientes del horizonte, el volumen, las dos puntas y la relación entre $M$ y $\rho$, por encima de dos umbrales fijos. La ley de partida es la ordinaria. La conclusión sobre la ley con punto en (6) usa las puntas $0,n$ de [322]. Se conserva un error **aditivo** en (1) y (5). No se obtiene una cota determinista para cada realización del exterior.

## 1. Versiones y dependencias

Las siguientes huellas son prefijos SHA-256. Verifiqué el alcance de los enunciados usados y los pasos de las pruebas anteriores que se modifican al imponer $A_v$.

* [208, (3)–(4)](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd, [254, §§1, 2 y 4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) 5e8145f894c93269 y [255, §§2–3](255_rareza_relativa_uniforme_para_gradientes_positivos.md) f770f6d51e20defc para precio, signo, cono y contracción.
* [256, (1) y §§2–4](256_amplificar_un_optimo_entrante_en_la_arista.md) 373005e0fdd0e632, [257, §§3–4](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md) dc4190d0722cda0d y [273, §§1–4](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) a82066016d1b5d79 para semillas, conteos e integración a épocas distintas.
* [272, (1) y §2](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md) d2013a5779e9764c, [274, (1)–(3) y §§2–5](274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md) 3bbf6149e69bcee1 y [275, §§1–7](275_contacto_exponencial_uniforme_a_todas_las_edades.md) 8cf7e13da53c7a22 para los pesos, las bandas, la parte sin exterior y la prueba de déficit alto.
* [351, (1)–(3)](351_consultas_locales_y_un_precio_auxiliar_cerca_del_eje.md) e0381826763a907a para las consultas protegidas y sus errores. [306, §1](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md) 0694ac8c487c7e4c, [307, (1)](307_exceso_de_tramos_y_cola_derecha_uniformes.md) 06e004084e229077, [318, §1](318_las_celdas_y_sus_datos_exteriores.md) 32f6ab8406b10f66 y [322, §1](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md) 3e976362cd99989f para causalidad, unidades, celdas y ley exterior.

Consulté en sólo lectura [la propuesta de masa local, §§1, 3 y 6](../../avances/auditoria_kpz/lecturas/masa_local.md) 6ddede33644b2376. Su §10 identifica como N200 la versión bb0f696a3a9117c0. La [versión actual de la prueba de N200, §§1–2](../../avances/auditoria_kpz/alternativas/masa_local.md) eb5cfed1d42cc0d0 ya exige auxiliares privados para los ensayos. También cotejé [01, líneas 113–134](../../avances/auditoria_kpz/prueba/01_modelo.md) 93ea5f5cd5d0db5a, [03, líneas 23–28](../../avances/auditoria_kpz/prueba/03_equilibrio.md) cf6eb30e13fe82ad y [06, Inversas](../../avances/auditoria_kpz/prueba/06_velocidad.md) 965f6e6cf985d751. El [dictamen de la línea superior](../../avances/auditoria_kpz/DICTAMEN.md) 1e71ae3140f12e54 verifica las entradas de equilibrio y parametrización sin (CU), quedando en curso su auditoría integral. No trasladé constantes de un compacto interior. [275] ya se obtiene sin (1) de [352] y [351] usa [275] al descartar las consultas sin protección. La absorción nueva sólo exige la finitud previa de $\Lambda_A$.

## 2. La ley, el supremo y los umbrales grandes

Con $-N<u<0$ fijo como dominio, los pesos se calculan con los precios posteriores a $u$ y las alturas causales a $u-$. En $J_i$ se tiene exactamente
$$
 d_i=\max(F-P_i,G-Q_{i+1})-h_i(u).
$$
Los precios cruzados pueden valer $-\infty$ si falta acceso. Las diferencias de alturas se definen por el pasado, y en los conteos de muchos cortes se toma una misma ancla anterior a $-N$ menos el horizonte de modificación. Las implicaciones salvo nulos de la ley de cada punto bastan por Tonelli. Después de un cambio que da una densidad, se aplican en la ley de llegada con la misma interpretación.

Por [275, (1)] se tiene para todo entero $z\ge0$
$$
 \mu_z^A(1)\le C(1+z)^{210}\exp[(\log(2+z))^{100}].
$$
Esto garantiza $\Lambda_A<\infty$ sin una hipótesis de volumen. Para $x=\log(2+z)>L^{1/512}$ y $L$ grande,
$$
 210\log(1+z)+x^{100}-x^{1024}\le-\tfrac12 x^{1024}\le-L^2/2 .
$$
El descarte es uniforme en $z>z_*$. Para $z\le z_*$ los errores de [351] ya están integrados en el punto. Hay que comprobar la cantidad de consultas y sus radios, sin multiplicar de nuevo por un número de puntos. En cada traslado se conserva $A_v$ en la configuración pertinente. Sólo se reemplaza por el indicador común de $A_*$ al contar en una única realización ordinaria.

## 3. Rango moderado y precio auxiliar

Sean $z\le\min(z_*,M^{1/20})$, $r=r_0(1+z)$ y $M'=\min(M,z_*^{40})$. Si $M'=M$, basta $2r_0M^{1/20}\le M^{1/10}$. En el otro caso basta $2r_0z_*\le z_*^4$. Ambas exigen sólo umbrales separados para $M,\rho$ tras fijar $r_0$. Se cumple $S=r^{200}\le(M')^{20}$. Para toda constante $D$ fija,
$$
 (M')^D\le\exp(40D L^{1/512})=o(H_\rho),\qquad H_\rho=\exp(L^{1/5}).
$$

**Amplificación.** Con $k_i\le r$ la contracción de [254, §4] sólo mueve marcas de la última unidad a distancia $\le r+2$. Se preservan los órdenes pertinentes y las alturas en $u$. Las inserciones de [256] están en una trayectoria con a lo sumo $S(1+1/r)$ avances o en $i+1$, todas estrictamente antes de $u$ y después de $u-S$. Por tanto el exterior se conserva en cada paso, aun cuando la elección de trayectoria necesite datos de fuera. La marca especial es la última de $i+1$ antes del corte. Quitada ésta, las otras $m=4(z+1)$ están en todo óptimo hacia $i$ y un óptimo de longitud mínima tiene longitud $\le S(1+1/r)+m$. La cota de multiplicidad de [256, §4] sigue siendo una cota con $A_v$ restringido. La densidad de la contracción y Mecke se aplican antes de retirar las restricciones de partida. La cuenta del cruce único de [273, §2] admite los dos órdenes de las épocas. Con $\mathbf1_{A_*}$ en [256, (5)] se paga
$$
 C(r+1)S(z+1)^2
 \left(\frac{S(1+1/r)+m}{(S-1)(1-1/r)}\right)^m\Pr(A_*)
 \le C' r^{203}\Pr(A_*).
$$
El logaritmo del factor elevado a $m$ es $O(m/r+m(m+1)/S)=O(1)$. Para $k_i>r$ se detiene la búsqueda en la marca $r+1$, dentro de radio $r+3$. La cola ordinaria de [255, §3] y [351, (1)] dan el costo anunciado, pues $C\log^{1024}(2+r)=o(r)$.

**Sentido del orden.** Denoto por $r_{\rm eq}(c)$ la función de precio para distinguirla del entero $r$. Se tiene $M'\le M$, luego $r_{\rm eq}(M^{-2})\le r_{\rm eq}((M')^{-2})$. Para los gradientes $\eta_x=h_{x-1}-h_x$ las dos versiones causales en los mismos relojes están ordenadas así. Los incrementos $h_i-h_{i-D_0}=-\sum_{x=i-D_0+1}^i\eta_x$ están ordenados al revés. Un fallo bajo el precio verdadero implica entonces el fallo a precio auxiliar. La masa de la arista sigue calculada a precio verdadero. No se ha identificado su distribución condicionada con un equilibrio del otro precio.

**Recursión y consultas.** Para $r^{196}\le D_0\le4S$ se itera con $D_{j+1}=\lceil D_j^{6/5}\rceil$ hasta el primer $D_J\ge(M')^{24}$. Se tiene $D_0<(M')^{24}$, $D_J\le2(M')^{144/5}$, $J=O(1+\log\log M')$, $b_j=4^{j+1}r^3\le(M')^{1/2}$ y $b_j\le D_j^{1/40}$. La última cota empieza por $196/40>3$ y después usa $D_j^{1/200}\ge4$. En particular $100D_{j+1}b_j^2\le D_j^{13/10}$ para $r_0$ suficientemente grande. Las parejas sucesivas son deterministas trasladadas con $v$ y la suma de las distancias hasta el paso $j$ es $O(D_j)$. Cada semilla se lee entre sus propias filas con tiempo hasta $S+D_j^{13/10}$ hacia atrás, de modo que el soporte cabe en radio $CD_j^2\le\rho/2$. El costo sumado por $D_0$ en [351, (1)] es
$$
 C\Lambda_A w_*(z)\sum_{j<J}
 \exp\{C\log^{1024}(2+D_j)-dD_j^{1/20}\}+\mathfrak e
 \le C'\Lambda_A w_*(z)e^{-d'D_0^{1/20}}+\mathfrak e .
$$
El término negativo absorbe la raíz del precio de [257, (6)] ajustando $d$. No se exige independencia de las semillas.

En el paso final de [257, §3] se pide que la altura derecha menos la izquierda sea $<b_JD_J/2$. Para $Y$ de [351, (3)] el signo es el opuesto. Su centro es $r_{\rm eq}((M')^{-2})D_J=-(1+o(1))M'D_J$ por [208, (4)], por lo que se exige un desvío de al menos $M'D_J/2$. Con $s=m=D_J$, $a=S$ y $a_0=CD_J$ se cubren las posiciones y la antigüedad, y $s\ge(M')^8$. La razón de la tolerancia al desvío es $O((M')^{-11}(\log M')^{C_2})=o(1)$. Con $b_0=1026$, el logaritmo del factor de [351, (3)] es $\le-(\log M')^{1025}$ para $M'$ grande. Se pueden sumar los $\le4S$ valores de $D_0$ conservando cualquier potencia requerida $r^{-q}$. La cantidad de errores aditivos queda controlada por $C S(1+\log\log M')$ con $M'\le z_*^{40}$.

La exploración interrumpida del cono de [257, §4] y las listas de hasta $4S$ retrocesos viven en radio $O(S)$. Las palabras pueden tener muchas más marcas que avances, pero la distancia espacial se limita por los avances. Se aplica [351, (1)] al fallo conjunto de probabilidad $\le Ce^{-d r^{1/2}}$. El costo $C\log^{1024}(2+S)$ es $o(r^{1/2})$. Con los incrementos iniciales ya comprobados, los conteos se usan para el perfil verdadero, y se obtiene (3). Para (2) basta elegir un $q$ positivo fijo y luego $r_0$ grande para ambos fallos. El término principal dividido por $w_*(z)$ tiene supremo $\le C r_0^{203}$.

## 4. Rango alto y magnitud de los fallos

Para $M^{1/20}<z\le z_*$ escribo $x=\log h$. En la notación de [275, (3)] y de [352, §3],
$$
 M\le h^{1/5},\qquad
 \log P,\log Z\asymp x^4,\qquad
 \log L_1\asymp x^{16},\qquad
 \log a,\log S\asymp x^{64}.
$$
Así $\log S=O(L^{1/8})$ porque $64/512=1/8$. Para cualquier $D$ fijo se tiene $S^D\le H_\rho$ eventualmente, incluyendo los factores constantes de los radios, el umbral $Z$ y las antigüedades. En particular todos los cambios locales de los relojes de duración y radio $O(S)$ caben en $\mathcal B_\rho(v)$, hasta las fronteras temporales nulas. Los relojes posteriores a $u$ no cambian.

Para los ensayos hasta umbral $Z$ el pago logarítmico del peso es $O(x^{4096})$ y el de la consulta a radio $CS$ o desplazamiento $a_0=C'S$ es $O(x^{65536})$. Una unión polinómica en $S$ sólo añade $O(x^{64})$. Para pedir error de exponente $b$ en [352, §3], se puede empezar por exponentes mayores que $\max(b,65536)+3$ en las cotas ordinarias y en [351, (3)], antes de elegir los umbrales. Se absorben las constantes y la raíz de la probabilidad de [351, (1)]. Toda cantidad de errores $\mathfrak e$ que se suma aquí se acota por una potencia fija de $S$ y cabe en $\mathfrak e$ reduciendo $\omega$. El uso de exponentes muy grandes es asintótico y no depende de la razón entre $M$ y $\rho$.

En $s=P,L_1,a,S$ se cumple $\sqrt{\log s}\ge x^2$, luego $M\le L_s^{1/8}$ y $s\ge M^8$ para los umbrales indicados. Para reproducir [274, (2)] hay que separar las pruebas de relojes de las que consultan perfiles.

1. Los libres afines y en banda, las semillas y los controles de cono en [274, §§2–3] se cobran por [351, (1)] después de truncar exploraciones en radio $CS$. La salida de ese radio se detecta antes de seguir explorando. Su costo es exponencial en $S$ con $C$ grande, también a tasa a lo sumo dos. Se incluyen las llegadas posibles de los tramos y los tiempos de la lista antes de elegir un óptimo. Las cotas de los máximos sin perfil corresponden a su ley ordinaria.
2. Para [274, (6)] a $t\ge\sqrt s$, las distancias son a lo sumo $3t$ y se usa [351, (3)] con parámetro $4s$, $M'=M$ y $a_0=C'S$. En longitud cero el error es nulo. La tolerancia $O(M^2\sqrt t(\log s)^{C_2})$ es $o(t^{2/3})$ porque $M=s^{o(1)}$ uniformemente. A longitud $O(R_s)$ en los controles finos se tiene
$$
 \frac{M^2\sqrt{R_s}(\log s)^{C_2}}{\sqrt s L_s^{-3}}
       \le L_s^{-3/4}(\log s)^{C_2}=o(1).
$$
Se transfiere la comparación determinista con la entrada, sin condicionar la ley de dos réplicas y exigir después su independencia.
3. Para los gradientes de módulo $>h$ se usa $s=h^2\ge M^8$ y $m=1$. El centro tiene módulo $\le2M$ y $M^2(\log s)^{C_2}\le h^{2/5}(2x)^{C_2}=o(h)$. La antigüedad y la posición caben en $a_0=C'S$. Esto también cubre los gradientes negativos, para los que [351, (2)] no daría la consulta.

Todas estas excepciones se pagan en los candidatos originales con $A_v$ y umbral $Z$. El evento $E$ de [275, (4)] implica esos candidatos por el techo de $h_k+b_{i,k}$ y $e_i\le z$. Por tanto $\mu^A(E)\le\Lambda_A w_*(Z)$.

## 5. Dos cambios de tasa y asociación condicional

**Aumento de la altura en $i$.** La banda de duración $P$ tiene volumen $V\le C P R_P$ y radio $\le2P$. Con $\lambda=12h/P$, $\lambda^2V\le C h^2 L_P^{-8}$. En el ambiente aumentado la cola del logaritmo de la densidad sobre $\log 2$ cuesta $\le C\exp[-d\min(L_P^8/h^2,P/h)]$, pequeña a cualquier exponente de $x$. Se paga sobre el candidato de partida como prueba de relojes y auxiliar privado. Elegido antes del aumento un óptimo en la banda, los nuevos cobros tienen media $12h$, con ganancia $\ge6h$ a probabilidad $\ge3/4$. El éxito de esta ganancia no necesita ser independiente del control de densidad.

Hacia la derecha la influencia fuera de $W=10P$ exige $\ge8P$ avances en duración $P$, y hacia la izquierda no puede propagarse. Se controla la longitud de los caminos interiores por $40P$ a tasa a lo sumo dos, y los gradientes originales al principio y al final en radio $60P$ por $h$. Todos son ensayos en los rangos de §4. Por comparación con la vertical, las diferencias interiores iniciales respecto de $Y=h_i(u)$ y el aumento de cada altura interior cuestan $O(P^2)$. El déficit inicial da $b_{i,k}\le z+O(P^2)$ allí. Los tres techos interiores caben en $Z=W^4$ y el exterior tiene margen por $z-6h\le-3h$. Retiradas las restricciones iniciales y usando la densidad $\le2$, se obtiene la primera línea de (4) con $A_v$ y el futuro preservados.

**Lista plantada y aumento en el resto.** A entrada en $u-S$ y futuro fijos, Mecke factorial suma listas de puntos distintos en orden temporal con sus decisiones, incluida la vacía. El desempate de [275, §4] elige un único certificado por realización aunque las mismas marcas admitan varias decisiones. Se pueden ignorar permanencias en los certificados. Con la lista $\pi$ plantada, su valor $Y_\pi$ es fijo. Todo certificado preferible sigue disponible al agregar puntos, y las restricciones restantes de $E$ son techos frente a $Y_\pi$ para alturas crecientes. De ahí que $E_\pi$ sea decreciente. No se exige que el indicador exterior sea monótono.

Es importante evaluar $A_v$ en el fondo **con** la lista. Las modificaciones de tasa sólo afectan $\mathcal R_\pi$ en radio $O(S)$, sin puntos plantados allí. Por consiguiente el indicador queda fijo al aumentar la tasa del fondo. El argumento sigue siendo válido si alguna lista del desarrollo de Mecke tiene puntos fuera de la protección. A lista fija esos puntos se conservan, y la información exterior del fondo junto con la lista determina el exterior reconstruido. También se puede restringir por adelantado a las listas localizadas, pues su complemento en la configuración completa con $E$ cuesta el error de banda a escala $S$. La lista elegida se localiza en radio $3S$ y la banda a duración $L_1$ en cada tramo controla el número de cajas retiradas por la trayectoria. Cada prefijo de un óptimo realiza la altura ordinaria de su extremo. Esto permite ensayar las bandas a todas las filas terminales del corredor determinista y pagar la irregularidad antes de fijar las listas.

Si se da $Q_\pi$, agregando tasa $40Z/S$ en $\mathcal R_\pi$ el competidor gana en media al menos $10Z$. Ganar más de $3Z$ contradice uno de los techos de $E_\pi$. El error de no ganar lo requerido se integra por $Ce^{-dZ}\mu^A(E)$, admisible ya que $\log w_*(Z)=o(Z)$. Desde fuera de $E_\pi$ no se entra al agregar marcas. Para la cota inferior de la ley aumentada se usa en $\mathcal R_\pi$ el conteo del fondo, idéntico al total con lista. Los buenos conteos de $\mathcal B$ y de sus cajas se imponen en la configuración total. El precio del fallo se paga tras reintegrar por Mecke, sin multiplicarlo por la cantidad de posibles listas. Al restar las $\le CS/L_1$ cajas retiradas, [275, §4] da para el logaritmo de la densidad el tope
$$
 C Z^2 L_S^{-8}+C Z(\log S)^{B_2}
                       (L_S^{-4}+L_{L_1}^{-4})=o(1).
$$
En efecto $\log L_{L_1}\asymp x^8$ domina $\log Z=O(x^4)$ y cualquier múltiplo fijo de $\log\log S$. El factor inferior $1/2$ basta para la segunda línea de (4), con la constante cuatro.

**Asociación.** A lista fija se condiciona en el auxiliar exterior, los relojes del fondo fuera de $\mathcal B_\rho(v)$ y los anteriores a $u-S$. Quedan fijos el futuro, la entrada y $A_v$ en el sistema con la lista. La parte de $|x-i|\le\rho$ en $(u-S,u)$ conserva su ley ordinaria independiente. La entrada puede calcularse en diferencias porque en los techos se resta siempre la misma altura. No se condiciona en la elección de $\pi$, en las bandas de los óptimos ni en conteos típicos.

En una mitad, un camino de $Q'_\pi$ dentro del radio $10S$ que no cobra puntos plantados sigue disponible tras retirarlos. Para la existencia creciente en el fondo se permite omitir cobros verticales. Así se usa sólo la inclusión necesaria. La región de ocupación $\mathcal U_\pi$ se mantiene como dato geométrico de la lista. La existencia restringida se decide en el interior todavía ordinario y se acota extendiendo a filas exteriores frescas si se aplica [274, (3)] en toda la recta. Hay $O(S)=O(a)$ llegadas por mitad y para lista regular la sección tiene $\le C R_{L_1}\le L_a$ filas. En efecto $\log L_a\asymp x^{32}$ domina $\log L_1=O(x^{16})$. El tiempo requerido es $a/2$. De aquí sale una probabilidad pequeña uniforme en la lista regular.

Sea $\mathscr H$ la información fijada y $D_\pi$ la existencia creciente en el fondo. La asociación de Poisson en la región finita da
$$
 \Pr(E_\pi\cap D_\pi\mid\mathscr H)
 \le\Pr(E_\pi\mid\mathscr H)\Pr(D_\pi\mid\mathscr H).
$$
Se aplica la asociación positiva a $E_\pi^c$ y $D_\pi$. El primer factor se reintegra con el indicador exterior y el futuro para dar a lo sumo $\mu^A(E)$, y el segundo admite el precio ordinario anterior. El cálculo evita tanto asociar $A_v$ como imponer que el candidato creciente evite marcas reinsertadas. Es la tercera línea de (4).

**Necesidad del evento restringido y cuenta.** En la contradicción de [275, §6] los dos caminos de los máximos laterales están dentro de $\mathcal B$ en la losa completa por las bandas a escala $S$, $W=o(R_S)$ y los controles de los ganadores. Esa región está dentro de $10S$ puesto que $c<1$ y $R_S=o(S)$. Si ambos máximos permanecen constantes, los empalmes en ambos órdenes con la lista darían desigualdades opuestas, una estricta. Hay una mitad sin encuentro para uno de los caminos. No cobra puntos de la lista en ella. En ausencia de $Q_\pi$ pasa menos de $S/4$ en $\mathcal R_\pi$ en toda la losa y al menos $a/2$ en $\mathcal U_\pi$ en esa mitad. Su premio en ella alcanza el umbral por [274, (2)] a duración $a$ y la lista de extremos en radio $3S$. Se obtiene precisamente el $Q'_\pi$ restringido de esta prueba.

Queda un aumento de máximo lateral con valor posterior en la ventana de [275, (8)]. Con ancla común hay a lo sumo $10Z+1$ niveles posibles por $G-F$ fijo, una arista por nivel y corte por [273, §2], y $\le2Z+1$ aumentos útiles por máximo y nivel, incluyendo el primero desde $-\infty$. Cada aumento cubre longitud $\le S$. En esta ley ordinaria se usa $\mathbf1_{A_*}$ y se obtiene $CSZ^2\Pr(A_*)$ más los errores. Como $\log(SZ^2)=O((1+\log(2+z))^{64})$, el cociente por $w_*(z)$ está acotado. La contribución $C'\Lambda_A/h$ se absorbe para $M$ grande porque $h\ge M^5$. Esto comprueba (2) en el segundo rango.

## 6. Absorción, contacto y celdas

La estimación para $z>z_*$ y (2) en ambos rangos implican
$$
 \Lambda_A\le C\Pr(A_*)+Ce^{-L^2/2}.
$$
Se absorbe la mitad del supremo finito antes de enviar $N$ a infinito. El término $\mathfrak e$ es menor que la cota aditiva escrita. La prueba no suma esa cota una vez por cada umbral.

En la clase $l=m_i+k_i$ del contacto, [275, §7] da $J_i$, $e_i\le f_i$ y $d_i\le f_i$ incluso con un precio cruzado ausente. Para $l>8$ una de $\eta_i^+,\eta_{i+1}^+,k_i$ supera $l/4$, ya que $m_i=2+\eta_i^++\eta_{i+1}^+$. Si $l\le z_*$ se aplican [351, (2)] y [351, (1)] al cono detenido a ese umbral, con soporte de radio $O(l+1)$. El costo es $\le C\Lambda_A w_*(l)e^{-d'l}+\mathfrak e$. Los primeros valores fijos se acotan por $\Lambda_A w_*(l)$. Se elige $d<\min(d',d_0)$ con $d_0$ de [275, (2)]. La serie principal converge porque $\log w_*(l)=o(l)$. En la suma aditiva se tiene
$$
 \log(z_* e^{d z_*})=L^{1/512}+d\exp(L^{1/512})=o(\rho^\omega)
$$
para cada $\omega>0$. Aunque $e^{d z_*}$ puede superar los factores de la convención inicial de [351], esta cuenta directa permite absorberlo. Por encima de $z_*$ el costo sin exteriores es $\le Ce^{-(d_0-d)z_*}$, menor que $Ce^{-cL^2}$ pues $z_*/L^2\to\infty$. El integrando no negativo se agota por monotonía. Queda (1).

Para cada partición numerable se toman las versiones de las esperanzas condicionales integrando la configuración ordinaria en cada recinto. La suma de medias de $w_C$ es finita por [275, (2)] y Tonelli. Con $A_C=\{w_C>C_*\}$ se tiene $\sum_C\Pr(A_C)<\infty$ por Markov. El evento $A_v=A_C$ en su celda es exterior a $\mathcal B_\rho(v)$ por la inclusión de recintos. Aplicando (1) a la familia y restando,
$$
 \sum_C\mathbb E(w_C-C_*)^+
 \le C_*\left(\Pr\Big(\bigcup_C A_C\Big)-\sum_C\Pr(A_C)\right)
               +Ce^{-c_*L^2}\le Ce^{-c_*L^2}.
$$
Esto prueba (5) sin un costo por el número de celdas.

En [318], $S\ge n^{1/4}$ y $R=B_S^2\gtrsim S^{2\theta}\ge n^{\theta/2}$ por [307, (1)]. El margen temporal de la celda en el recinto es $\ge M^2 S$ en unidades físicas. En transversal es $\ge R/2$ para el $W$ fijado allí. El cambio de $i-u/M^2$ en el rectángulo físico es $\le\rho+\rho/M^2\le2\rho$. Por tanto $\rho=n^\delta$ con $0<\delta<\theta/2$ cabe en todos los niveles para $n$ grande, sin relación adicional con $M$.

En el soporte de $I$ vale $I\le m_i^2\le C_d e^{d(m_i+k_i)}$. El paso $du=M^2dt$ está presente tanto en $w_C$ como en $m_C$ de [322, (1)], luego $m_C\le C_dw_C$. Por la densidad exterior de [322, §1],
$$
 \nu_n\{w_{C_j}>2C_*\}
 =\mathfrak m_n^{-1}\sum_C\mathbb E[m_C\mathbf1_{\{w_C>2C_*\}}]
 \le 4 C_d\sum_C\mathbb E(w_C-C_*)^+ .
$$
Se usaron $\mathfrak m_n\ge1/2$ y $w_C\le2(w_C-C_*)^+$ en el evento. La unión sobre $O(\log n)$ niveles, con $L^2=\delta^2(\log n)^2$, da (6) reduciendo la constante del exponente. La excepción sigue siendo aditiva. En particular no fue necesario acotar el volumen de la familia ni la edad de un punto elegido.
