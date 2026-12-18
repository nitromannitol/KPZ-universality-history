# Revisión independiente de la tasa puntual y los centros del plano

**13 de diciembre de 2026. Dictamen favorable a [66, (1)–(6)](66_estimaciones_osbd.md) bajo las entradas indicadas.** Tomé como hipótesis [63, (1)](63_densidad_uniforme.md) y [65, (1)](65_tasa_gue.md), que se revisan por separado. Verifiqué su uso, las deducciones de [44], [55], [60] y [61], las dos colas y las conversiones de unidades. No encontré una falla en las tasas ni en las fórmulas de los coeficientes.

En [66, §5] hay una imprecisión de signo en la frase que sigue a (6). La suma de los dos últimos sumandos de $D_d(V)$, incluidos sus signos, es **el negativo** de la media de la referencia cruda. Basta decir que a la media del plano se le resta la media browniana con deriva uno. Las fórmulas y la deducción de (6) ya hacen esa resta correctamente. En §3 de esta revisión preciso también la interpretación de las pruebas con datos aleatorios sin hipótesis de momentos sobre sus traslaciones verticales.

## 1. Dominio y cambio de centro

En [66, §2] la razón de duración nominal es
$$
 \frac{v-u}{d\lambda}=1+2(y-x)d^{-1/3}.
$$
Para el cuadrado completo basta $d_R\ge\max(m_*,\lceil(8R)^3\rceil)$ con $m_*$ de [63]. La razón está en $[1/2,3/2]$, también al tomar los centros de intervalos de la cubierta contenidos en $[-R,R]$. El punto único $(0,0)$ tiene razón uno en todas las alturas. En este último dominio los perfiles de prueba tienen valores reales en el punto, por [29, §1](29_varias_sustituciones.md).

Fijé primero $\nu,\gamma$ y luego $N>\nu$ con la desigualdad estricta de [66, §3]. En [60, (1)](60_centro_fisico_y_topologia.md) se trabaja así con grado $N$ y en [55, §1](55_comparacion_en_ley.md) con grado $N+3$. Como $m_0=\lceil\ell^{1/50}\rceil\le\ell^\nu$ para $\ell$ grande,
$$
 \widetilde e_d=\ell^{-1/500}\max(d,m_0)^{1/(2000(N+3))}
              \le\ell^{-1/500+\nu/(2000(N+3))}\le \ell^{-\gamma}.
$$
Los intervalos $J_d$ de las alturas usadas en [55] contienen $[0.95\ell,1.05\ell]$ por $\ell^{-1/1000}(N+3)\log\ell\to0$. En las alturas menores que $m_0$ se usan $A_d=\lambda+2\sqrt\lambda$, $B_d=1+\lambda^{-1/2}$ según [57, §1](57_centro_de_forma.md). Por [60, (1)] en todo el rango, para cualquier apoyo determinista,
$$
 \sup_{|x|,|y|\le R}
 \frac{|\mathcal Z_{d,\lambda}(v-u)-dg(\lambda)-b_\lambda w_d(y-x)|}{s_d}
 \le C_N(1+2R)\widetilde e_d.
$$
Aquí es necesaria la mejora para la pendiente de [60, (1)]. Usar sólo la segunda desigualdad de [57, (1)] perdería una raíz cuadrada en ventanas de diámetro positivo.

## 2. De visitas a perfiles seleccionados con los relojes

Sea $K_d^0(x,y)$ el peso de visitas en la banda de las $d$ columnas y el intervalo nominal cerrado, con piso cero. Para cada par nominal se toman como intervalo exterior $[u-\Delta,v+\Delta]$ y como interior $(u+\Delta,v-\Delta)$, con $\Delta=B\log(2+\ell)$. El parámetro de perturbación en [61, §1](61_bordes_logaritmicos.md) puede tomarse igual a $2B$. La duración exterior por columna sigue en un compacto positivo por $\ell$. Los tiempos y las filas están en una ventana de grado fijo después de la traslación determinista. La cota de [61, (1)] vale simultáneamente para todas estas parejas y convenciones, también cuando una punta es una marca.

En el acierto, el peso nominal y toda altura permitida quedan entre los mismos extremos y son $\ge d$. En el fallo, con piso cero ambos están entre cero y la cuenta total en la ventana, de momentos a lo sumo polinómicos para cada orden fijo. Tomando la potencia del fallo suficientemente grande en [61] queda para cada $q\ge1$ fijo
$$
 \left\|\sup_{x,y}|\max(0,H(x,y))-K_d^0(x,y)|\right\|_{L^q}
       \le C_q\log(2+\ell).
$$
En esta fórmula $H(x,y)$ es la altura de [66]. La cota usa el argumento de [61, §6] directamente sobre la ventana anterior y admite $d$ fijo. El costo normalizado es $O_q(\ell^{-\gamma})$ porque $s_d\ge c\sqrt\ell$. La selección de $G_{x,y}$, de las inclusiones de puntas y de las perturbaciones puede depender de los relojes. El centro permanece en los argumentos nominales.

Para $d\ge m_0$, [55, (1)] da la comparación para las visitas con el piso negativo y su centro original, en diámetro $2R$ fijo o diámetro de prueba uno en el punto. En la ventana de duraciones comparables, la viabilidad simultánea de [44, §2](44_base_de_la_induccion.md) falla menos que cualquier potencia prefijada. El costo de cambiar al piso cero está acotado por $\ell^{10+4(N+3)}$ veces el indicador de fallo en crudo. Se absorbe incluso en $L^q$ para cada orden fijo.

Para $1\le d<m_0$, el intervalo físico abarcador tiene longitud $O_R(d\ell)$. El acoplamiento de [44, §§3 y 4.1] y las visitas de [44, (4a)] se aplican desde una columna, con fallos de potencia arbitraria. En las unidades de [66] la suma de los errores es a lo sumo
$$
 C_A\left(\ell^{-19/100}d^{2/3}+
              \ell^{-1/2}d^{5/3}\log(2+\ell)\right)
 \le C'_A\left(\ell^{-19/100+1/75}+
              \ell^{-1/2+1/30}\log(2+\ell)\right)
 =o(\ell^{-\gamma}).
$$
En el fallo se paga con las cuentas y la suma de las oscilaciones brownianas, de momentos polinómicos en esa caja. La referencia con deriva uno tras restar $\mathcal T$ es exactamente [28, (1)](28_suavizado_browniano.md) por escalamiento. El argumento no exige convergencia a la hoja en alturas acotadas.

Para núcleos acotados, aun discontinuos, la diferencia de los supremos frente a los mismos perfiles es a lo sumo la distancia uniforme de los núcleos. La parte positiva sobre cualquier umbral conserva esa desigualdad. Sumando estos costos a la comparación de leyes de [55] en las alturas en que se usó, y el cambio de centro de §1, resulta [66, (4)]. Para perfiles de prueba deterministas, el supremo con piso es integrable, pues tras restar $\max f_1+\max f_2$ está acotado en módulo por la norma del núcleo. El paso a la media en (4) y en (2) se justifica restando $(-z)_+$ y usando $|(x-z)_+-(-z)_+|\le |x|$ cuando $z\to-\infty$.

## 3. Dos datos de prueba, umbrales y funciones de distribución

Con las selecciones conjuntamente borelianas de [66, §2], los sucesos de superación de un nivel por el supremo son proyecciones de conjuntos borelianos y son medibles en la compleción como en [58, §5](58_campo_de_visitas.md). La toma de supremo evita exigir que el núcleo seleccionado alcance sus máximos. En la referencia continua con perfiles semicontinuos superiores el máximo sí se alcanza. Para el cuadrado se aplican [63, (1)] y la unión sobre $O_R(1)$ pares de intervalos unitarios, descartando las restricciones vacías. Resulta $\Pr(M_P\in[z,z+u])\le C_R u$ uniformemente en $z$.

En el punto único, para $d<m_*$ tomé
$$
 T=d^{-1/2}\sum_{j=1}^d(B_j(1)-B_j(0)),\qquad
 W_j(t)=B_j(t)-B_j(0)-td^{-1/2}T \quad(0\le t\le1).
$$
$T$ es normal estándar y el vector de procesos $W$ es independiente de $T$ por covarianza nula y gaussianidad conjunta. Todas las particiones de la unidad de tiempo reciben el mismo sumando $d^{-1/2}T$. Tras maximizar y multiplicar por $d^{1/6}$ se suma $d^{-1/3}T$ a una variable independiente. La densidad queda acotada por $d^{1/3}/\sqrt{2\pi}$, uniformemente en los finitos $d<m_*$. Esto incluye $d=1$.

Sea $\delta$ el costo de (4). La rampa formada restando dos ensayos de parte positiva a distancia $u>0$, dividida por $u$, está entre los indicadores de exceder estrictamente el umbral superior y el inferior. La comparación en ambos sentidos da
$$
 F_P(z-u)-2\delta/u \le F_Q(z)
                     \le F_P(z+u)+2\delta/u .
$$
No se presupone continuidad de $F_Q$. La cota de intervalo de $M_P$ y $u=\ell^{-\gamma/2}$ prueban (5). La versión cruda difiere de la de piso cero sólo en el fallo común de viabilidad de §2. Esto cubre también la posible masa en $-\infty$ en (1). Para las salidas finitas con entrada $f_1$ común se puede imponer $f_2(y_i)=-\min_{j:y_j=y_i}z_j$ y $-\infty$ fuera de la lista. El evento pedido es exactamente $M_Q\le0$, aun si un supremo en $x$ no se alcanza. Se paga una sola vez (5).

Para condicionar en datos de los que dependen $f_1,f_2,z$ basta conservar cada una de las dos leyes marginales de los ambientes dados **todos** esos datos. No basta la independencia por separado de cada perfil con el ambiente. El encierro de §2 es simultáneo en las elecciones internas de OSBD, de manera que basta conservar la ley de los relojes para esa parte. Los errores condicionales son uniformes y se pueden promediar. Una precisión sobre integrabilidad es pertinente si los datos externos tienen desplazamientos verticales de media infinita. La diferencia de (4) se entiende entonces condicionalmente como dice [66], o se resta a cada ensayo la misma cantidad $(\max f_1+\max f_2-z)_+$ antes de promediar. Los residuos son integrables por la norma del núcleo. Sin esta convención, sumar por ejemplo una constante aleatoria positiva de media infinita al primer perfil, independiente de ambas franjas, puede convertir una resta de esperanzas incondicionales en $\infty-\infty$.

## 4. Comparación puntual, ambos signos y transporte

Con $Y_d=P_d(0,0)$ sea $\mu_d=\operatorname{Ley}(Y_d)-\operatorname{Ley}(Z)$. De [65, (1)] se deduce
$$
 \int(1+|x|^p)\,|\mu_d|(dx)\le C_p d^{-2/3}
$$
para todo $p\ge1$ fijo. Como la masa total es cero se puede restar $(-v)_+$ en el ensayo de parte positiva al nivel $v$. Se obtiene costo $O(d^{-2/3})$ independiente del umbral, además del mismo orden en la función de distribución y en los momentos de ambas partes. Tomar los perfiles cero en el punto y usar [66, (4)–(5)] prueba (1)–(2) por suma de errores. Con $k=t^{a+o(1)}$, $\ell=t/k$ y grado fijo $\nu>a/(1-a)$, los dos exponentes en (1) son $(1-a)\gamma/2+o(1)$ y $2a/3+o(1)$ respecto de $t$. Esto da el rango abierto anunciado.

Todos los momentos fijos de $Y_d,Z$ están acotados uniformemente. Incluso basta [65, (1)] aplicado primero a $Y_1$, normal trasladada, y después a los otros $d$. Para $X_G$ en $d\ge m_0$ se usa [55, §1, parte 3] en el origen y las cotas en $L^q$ de §§1–2. Para $d<m_0$ se usa el acoplamiento de §2 con el mismo orden de momento. Los topes quedan uniformes en $G$. Estos argumentos usan el piso cero antes de centrar. Con semilla en $d>1$ la ausencia de marcas en la columna final ya da probabilidad positiva de valor $-\infty$.

Para demostrar (3) se puede repetir (4)–(5) con $\gamma<\gamma'<1/500$ eligiendo otro grado auxiliar $N'$ si hace falta. Las variables $X_G,Y_d$ son las mismas, pues $g$ y la ley browniana son independientes de ese grado. Para el signo negativo de (4) se usa
$$
 (-x-v)_+=(x+v)_+-(x+v).
$$
En la resta de leyes se paga la cota de (4) y la de las medias. Para $p=1$ se toma $v=0$. Para $p>1$, integrar $p(p-1)v^{p-2}(x-v)_+$ desde cero hasta infinito da $x_+^p$, por integración directa hasta $x_+$. El peso es integrable en cero aun para $1<p<2$. Hasta $L=\ell^\eta$, el error entre $X_G$ y $Y_d$ para cualquier signo es $O_p(\ell^{-\gamma'}L^{p-1})$. El resto de cada integral está dominado en esperanza por $\mathbb E|X|^q L^{p-q}$ para $X=X_G,Y_d$ y $q>p$. Basta $\eta(p-1)<\gamma'-\gamma$ y $q>p+\gamma/\eta$. Se añade después el error de $\mu_d$ directamente en la potencia, evitando multiplicar $d^{-2/3}$ por $L^{p-1}$.

Para el transporte se usan dos cuantiles generalizados del mismo uniforme. La probabilidad de que $v$ quede entre ambos, incluyendo el menor y excluyendo el mayor, es $|F_1(v)-F_2(v)|$, también con átomos. La mínima integral de $|v|^{p-1}$ en un intervalo de longitud $a$ se da al centrarlo en cero y es $a^p/(p2^{p-1})$. Por Tonelli resulta la mayoración de [66, §4] para el costo de potencia $p$. Aplicando la desigualdad triangular a las distribuciones acumuladas, para $X_G,Y_d$ se paga
$$
 C_p\ell^{-\gamma'/2}L^p+C_q L^{p-q},
$$
por (5) y las dos colas de orden $q$, usando $F$ a izquierda y $1-F$ a derecha. Se eligen $\eta p<(\gamma'-\gamma)/2$ y $q>p+\gamma/(2\eta)$. Para $Y_d,Z$ se usa la masa cero de $\mu_d$ en el semieje positivo y luego Tonelli en ambos lados,
$$
 \int_{\mathbb R}|v|^{p-1}|F_{Y_d}(v)-F_Z(v)|\,dv
          \le \frac1p\int_{\mathbb R}|x|^p|\mu_d|(dx)
          \le C_p d^{-2/3}.
$$
Esto prueba la cota para $W_p^p$ con los exponentes indicados.

## 5. Las dos medias del plano y la alternativa puntual

Por [28, (1)] se tiene $m_d=d^{1/6}(\mathbb E L_d^B(0,1)-2\sqrt d)$. La media de la referencia cruda con deriva uno en duración $V$ es exactamente
$$
 R_d(V)=V+\sqrt V(2\sqrt d+d^{-1/6}m_d).
$$
Así $D_d(V)=\mathbb E h_F(V,d)-R_d(V)$. En el plano la altura ya es no negativa. Las dos duraciones $V_0=d\lambda$ y $V_1=d\lambda+w_d$ satisfacen $1\le V_i/(d\lambda)\le3$. En ambas, la diferencia entre la media del plano y la de visitas con piso cero es $O(\log(2+\ell))$ por [61], también en alturas fijas.

Para $d\ge m_0$, sean $\bar A_d,\bar B_d$ los coeficientes de [55, (3)]. Cambiar la media real en esos dos ensayos introduce errores $\delta_0,\delta_1$ de módulo $O(\log(2+\ell))$. Se tiene
$$
 d(A_d^F-\bar A_d)=\delta_0,\qquad
 w_d(B_d^F-\bar B_d)=\delta_1-\delta_0 .
$$
Por [60, (1)] con esos coeficientes, y §1, resulta (6). Para $d<m_0$ se acoplan directamente las dos duraciones con la referencia por [44, (4)–(4a)]. El segundo par puede estar fuera de la ventana de razón $[1/2,2]$ de [66, §2]. La cota de duración $\le3d\lambda$ y la longitud física $O(d\ell)$ bastan para [44]. Así
$$
 |D_d(V_i)|\le C\big(d\ell^{31/100}+d^2\log(2+\ell)\big)
                          \le C s_d\ell^{-\gamma}.
$$
El efecto de estos dos errores sobre los coeficientes brownianos se calcula igual que con $\delta_i$. [60, (1)] en las alturas extendidas da (6). En particular $m_1=-2$, $R_1(V)=V$ y $D_1(V)=0$, como exige la dinámica de una sola columna.

El desplazamiento normalizado de centro resultante es $O_R(\ell^{-\gamma})$ en toda la ventana. En (4) se paga ese costo por la propiedad Lipschitz y en (5) se vuelven a usar las dos rampas. Las cotas puntuales de §4 siguen entonces con los mismos exponentes, pues (6) también se puede usar con $\gamma^\prime$ y los coeficientes del plano no dependen de esa elección. Para el campo de [59, (1)](59_transferencia_osbd.md) con $d=\lfloor K\rfloor$ se usa que $K/d$, $\tau/w_d$ y $s_d/\sigma$ son acotados para $K$ grande. Se obtiene el orden determinista afirmado para el **cambio de centro**. En el punto,
$$
 dA_d^F=\mathbb E h_F(d\lambda,d)-s_d m_d.
$$
Sustituir sólo aquí $m_d$ por $\mathbb E Z$ agrega un traslado de módulo $O(d^{-2/3})$ en unidades normalizadas. Para (1) se usa la densidad acotada de $Z$, por [63, (1)] en infinito o pasando las cotas de intervalo de $Y_d$ al límite por [65, (1)]. Para (2) basta Lipschitz. Para ambas partes de (3), un traslado $a$ de módulo acotado cambia cada momento de parte positiva o negativa en a lo sumo $C_p|a|(1+\mathbb E|X|^{p-1})$, y el costo de transporte de potencia $p$ queda acotado por $2^{p-1}$ veces el costo anterior más $2^{p-1}|a|^p$. No se necesita trasladar la comparación (4) contra $Y_d$ con este último cambio para conservar (1)–(3).

Revisé [66] con prefijo SHA-256 04a75d45d7bc7ff2, con los enunciados de [63] y [65] de prefijos e0da2775 y 86d598ce, respectivamente. La versión de [61] utilizada, c149ea05, ya precisa la lectura cronológica del corte derecho.
