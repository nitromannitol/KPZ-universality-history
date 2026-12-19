# Revisión adversarial de [50] · Consistencia a partir de dos medias

**13 de diciembre de 2026. Dictamen favorable.** Revisé [50](50_cierre_centros.md) con SHA256 3f0fbebb84989aff408d63b2b70953f8ecc4dd84c7921a755491b005402975f3. Las dos medias de (1) bastan para incorporar la altura $m$ a [43, (11)–(12)](43_consistencia_de_centros.md). Se puede fijar $A_0$ antes de $C_*$ y luego el umbral de $\ell$. No encontré una implicación inválida ni un uso circular de las pruebas de la altura nueva. En particular se puede recuperar la media de la suma cruda sin imponer ninguna cota previa sobre los candidatos $A_m,B_m$.

Entiendo los supuestos de [49, §1](49_propagacion_fuerte.md) a alturas menores como en [su revisión](revision_49.md). Para cada $m_0\le d<m$ se dispone de las cuatro pruebas en **todas** las pendientes de $J_d$ y de la comparación de alturas en los intervalos comunes. Aunque las comparaciones finales aquí se hacen a $\lambda\in J_m$ fija, [45, §1](45_momentos_por_franjas.md) y [46, §3](46_tubos_y_cortes.md) usan también otras pendientes en las alturas menores. Conviene dejar explícito ese cuantificador. La conclusión vale en cada $\lambda$ donde se tenga (1), uniformemente en las elecciones de altura y pendiente admisibles. No se requiere un evento probabilístico común en $m,\lambda$ para comparar medias deterministas.

Los §§1–4 auditan el argumento escrito. El §5 da por separado una mejora para revisión independiente. Se puede bajar la dependencia lineal en $C_*$ a la potencia $p/((2-\rho)h)$, obtener una versión de (B) con esa pérdida a la altura nueva y adelantar la verificación de las tres pruebas fuertes si fuera útil para la inducción.

## 1. Dos piezas con centros propios

Pongo $t=i+j>m_b$ y $\tau=i/t\in[1/5,4/5]$, $t\le m$. Ambas piezas tienen altura estrictamente menor que $m$. La referencia y las visitas son las de [44, §§1–2](44_base_de_la_induccion.md), a pendiente de duración por fila $\lambda$, con $w_d=2\lambda d^{2/3}$ y $s_d=\sqrt\lambda\,d^{1/3}$. Se usan productos de leyes independientes de las dos franjas. El traslado físico al inicio de la segunda es $i\lambda$. La primera pieza en unidades del padre se evalúa en $(0,x)$, la segunda en $(x,z)$, y a cada una se le resta su **propio centro en su duración efectiva**. En el modelo real se usa el peso finito $K_d^f$ con piso al final de la franja de $d$ filas.

En [48](48_ventanas_en_productos.md) se puede tomar $b=2$, $\kappa\le5$, $R=1$, $T_0=32$ y $\Phi_{-\infty}$ para los dos perfiles puntuales. El término $q(x-\tau z)$ tiene parte lineal de coeficiente de módulo $\le1$ y una constante que desaparece en la diferencia de medias. Se cumple $T_0\ge20+4R$ y $W>T_0$ eventualmente. Los diámetros propios usados hasta $W$ están acotados por $8W5^{2/3}\le R_e$. La comparación de las esperanzas en $[-T_0,T_0]$ se hace con dos cambios sucesivos de factores. Al condicionar en el otro, el perfil de corte es semicontinuo superior de máximo real, incluso si se produce inviabilidad en el crudo, por el piso. Las dos pruebas (B) cuestan juntas a lo sumo
$$
 e_t\sum_{r=1}^2
       \tau_r^{1/3}(2T_0\tau_r^{-2/3})^p\le C_p e_t T_0^p .
$$
Aquí $(\tau_1,\tau_2)=(\tau,1-\tau)$. Se usó $e_i,e_j\le e_t$.

Para ampliar hasta $W$, [48, (7)–(8)] se aplica a cada uno de esos dos cambios con $B_1=1$, $B_2=C_*$ y $e=e_t$. No se han trasladado los centros de las piezas. Con $a_h=(2-\rho)h$ y $k$ fijo tal que $a'_k=(2-\rho_0)k>p+1$, el resultado combinado es
$$
 |\Psi_t(q)-\Psi_t^B(q)|\le C e_t
        \left[T_0^p+C_*T_0^{p-a_h}+T_0^{p-a'_k}\right].             \tag{R1}
$$
La constante depende de los exponentes y del compacto de fracciones, sin dependencia de $A_0,C_*$. En efecto los fallos de los exteriores en (7) se multiplican por la prueba (B) de la pieza variada. Las constantes de esos fallos sólo requieren los momentos de [48, (4)], uniformes por [44, §4] y [45, (2)] tras aumentar el umbral de $\ell$. Para las series basta $a_h>p+1$, cierto por [49, §1]. No se requiere (9) de [48] ni ningún paso al límite en las fracciones pequeñas. Con $T_0=32$ se obtiene (2) de [50] uniformemente en $|q|\le1$.

## 2. El paso a las medias crudas y los candidatos

Es importante distinguir (R1) de la retirada del tope en una suma **antes** de centrar. Escribo $V=t\lambda+w_tz$ y defino
$$
 D_t(V)=\mathbb E K_t^f(0,V)-\mathbb E P_t^{\rm raw}(0,V).
$$
El uso del piso es imprescindible aquí. A duración finita hay probabilidad positiva de que una fila esté vacía y la esperanza del crudo de visitas con valor $-\infty$ no sería finita.

En la franja real tomemos pesos de las piezas y del padre con las mismas filas, usando puntas cerradas. Para todo $|x|\le W$ las duraciones parciales $i\lambda+w_t x$ y $j\lambda+w_t(z-x)$ son comparables con las nominales, pues $W t^{-1/3}=o(1)$ uniformemente. Por [44, §2] hay viabilidad simultánea para todas esas puntas y para el padre salvo excepción de orden arbitrario. La pendiente verdadera del padre $\mu=V/t$ satisface $|\mu-\lambda|/\ell=O(t^{-1/3})=o(\ell^{-1/1000})$, admisible en [46, §1]. Por (1) de esa nota con origen en la primera punta, el desplazamiento del corte de un óptimo respecto de $\tau z$ en unidades $w_t$ está acotado por $CZ$ con momentos uniformes de todo orden fijo. Se usaron $w_t(\mu)/w_t(\lambda)=1+o(1)$ y $d_{**}/t=o(1)$. Así el corte cae en $[-W,W]$ salvo excepción menor que cualquier potencia prefijada de $\ell^{-1}$. Lo mismo vale en la referencia por [44, §4] o [46].

En el acierto valen las dos igualdades por composición cruda de [44, (2)]. En la excepción los módulos de los pesos con piso y de los máximos en la ventana tienen momentos polinómicos por el piso y las cuentas totales. En el browniano sirven las oscilaciones y el término de deriva. Cauchy–Schwarz da error $O_L(\ell^{-L})$ en cada media para cualquier $L$ fijo. Se puede imponer que la suma de esos dos errores cueste $\le e_t s_t$ pues $e_t\ge\ell^{-1/500}$. La comparación de pesos se hace sin los candidatos de altura $m$, evitando necesitar cotas para éstos en la excepción.

La vía alternativa de [50, §2] usando [48, §2] también es válida. Para $u=\lfloor t/2\rfloor$ y $d=i,j$, $u,d<m$ y los cocientes $u/d,d/u$ están acotados. El cambio al centro de $u$ en la pieza $d$ tiene suma de módulos de coeficientes en unidades de $d$
$$
 \frac{d|A_d-A_u|+w_d|B_d-B_u|}{s_d}
   \le C A_0 C_* e_d.
$$
En efecto se aplica [43, (12)] en $\min(d,u)$ y se cambia de escala con cociente acotado. En la reunión se conserva **ese mismo centro** por fila y duración, el provisional de [45, (1)]. El factor $A_0 C_*$ sólo determina aquí desde qué $\ell$ se permiten los cambios y se absorbe la excepción. No entra como prefactor en (R1). La coincidencia de las esperanzas crudas no se inferiría de reunir directamente los dos productos con centros distintos.

## 3. La derivada a escala pequeña

Por [28, (1)](28_suavizado_browniano.md) y el [Teorema 1.3 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=3), en toda sucesión con $\tau\to\tau_0\in[1/5,4/5]$ y $z$ fijo las dos piezas brownianas convergen conjuntamente en compactos a hojas independientes con factores de escala $\tau_0^{1/3}$ y $(1-\tau_0)^{1/3}$. Las dos alturas divergen uniformemente porque $t>m_b$. Los argumentos espaciales y factores de escala variables convergen a lo largo de la subsucesión y se mantienen en compactos al restringir $x$ a un compacto. La ley normalizada de referencia no depende de $\lambda$. Hay integrabilidad uniforme de los máximos en cada compacto por [48, (4)].

Para $T\ge32$, sea $Y_T$ la suma de las dos normas del error frente a las parábolas en $[-2T,2T]^2$. En $T\le|x|\le\min(2T,W)$ la diferencia del peso inclinado con el del testigo $\tau z$ es a lo sumo $2Y_T-cT^2$, pues
$$
 -\frac{x^2}{\tau}-\frac{(z-x)^2}{1-\tau}
     =-z^2-\frac{(x-\tau z)^2}{\tau(1-\tau)}.
$$
La media de la parte positiva se acota por $C_k\mathbb E Y_T^k/T^{2(k-1)}\le C_k'T^{k\rho_0-2(k-1)}$. Tomar $k$ grande permite sumar en los anillos diádicos hasta el último truncado. Para las hojas límite vale la misma cota en cada anillo fijo por convergencia en ley en compactos y truncación de los momentos. Sumándola y usando el testigo también para la parte negativa se obtiene un supremo integrable en la recta.

Si $G$ es la suma límite, $G(x)+z^2+(x-\tau_0z)^2/c_0$, $c_0=\tau_0(1-\tau_0)$, es un proceso estacionario en $x$ por independencia y el [Lema 9.1 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=46), usando también la simetría de inversión en la segunda hoja. La identidad
$$
 -\frac{(x-\tau_0 z)^2}{c_0}+q(x-\tau_0 z)
    =-\frac{(x-\tau_0z-c_0 q/2)^2}{c_0}+\frac{c_0q^2}{4}
$$
da (3) en el límite por traslación del supremo sobre toda la recta. La aproximación por anillos acaba de justificar ese paso desde las ventanas. La uniformidad de (3) para cada $q$ fijo se deduce por subsucesiones, pues de toda sucesión se extrae otra con $z$ fijo y $\tau$ convergente.

Para detallar el orden de las constantes sea $C_{\rm w}$ tal que (2) vale con $C_{\rm w} C_* e_t$. Para cada $0<r\le1$ fijo, sea $\delta_\ell(r)$ el supremo del error absoluto de (3) en las inclinaciones $\pm r$ sobre todos los índices admisibles. Se tiene $\delta_\ell(r)\to0$. Para $C_0e_t\le r$ la convexidad de $\Psi_t$ encierra cada secante entre las de $-r$ y $r$, luego
$$
 \sup_{|q|\le C_0 e_t}
 \frac{|\Psi_t(q)-\Psi_t(0)|}{e_t}
 \le C_0\left(\frac r{16}
      +\frac{\delta_\ell(r)+2C_{\rm w} C_* e_t}{r}\right).        \tag{R2}
$$
Entra $1/16$ porque $\tau(1-\tau)/4\le1/16$. Con $C_0,C_*$ fijos y $e_t\le\ell^{-1/1000}$ se hace primero $\ell\to\infty$ y luego $r\downarrow0$, obteniendo (4). Para un presupuesto de una unidad basta fijar $r$ con $C_0r/16<1/2$ y después aumentar $\ell$ según las constantes. No se necesita tasa del límite de las hojas ni convergencia de la ley conjunta del núcleo con visitas. Sería improcedente sustituir $C_*$ por una sucesión creciente sin un control nuevo de (R2).

## 4. Recuperación de coeficientes, constantes y orden inductivo

Escribo $U_d=A_d-a$, $V_d=B_d-b$ como en [43, (1)] y $\overline V=(iV_i+jV_j)/t$. En las unidades de la altura total, el término residual de inclinación es
$$
 q=\frac{w_t}{s_t}(V_i-V_j),\qquad
 |q|\le (t/\min(i,j))^{1/3} A_0 C_* e_{\min(i,j)}
       \le 5^{1/3} A_0 C_* e_t.
$$
Se ha usado sólo la cota de partida de [43, (12)] entre los sumandos menores. Tomemos $C_0=5^{1/3}A_0 C_*$ en (R2). La igualdad exacta
$$
 V_i x+V_j(z-x)=z\overline V+(V_i-V_j)(x-\tau z)
$$
y la aditividad de la tangente libre dan, por §2,
$$
 D_t(t\lambda+w_tz)
 = iU_i+jU_j+w_t z\overline V
       +s_t\big(\Psi_t(q)-\Psi_t^B(0)\big)+\varepsilon_t,
 \qquad |\varepsilon_t|\le e_t s_t .                            \tag{R3}
$$
En el otro sentido,
$$
 |D_t(t\lambda+w_tz)-tU_t-w_t z V_t|\le e_t s_t
$$
para $z=0,1$ por (1) si $t=m$, y por (B) con umbral $-\infty$, perfiles puntuales y diámetro uno si $m_b<t<m$. Las dos evaluaciones usan el mismo par determinista de coeficientes a cada altura. Sumando los dos errores anteriores, la unidad obtenida en (R2) y (2) a $q=0$, se llega a
$$
 |tU_t-iU_i-jU_j+w_t z(V_t-\overline V)|
       \le (3+C_{\rm w} C_*) e_t s_t .
$$
Usar $z=0$ y luego restar las dos expresiones da (5), con $C_1=2(C_{\rm w}+2)$ admisible porque $C_*\ge2$. Para $t\le m_b$ los dos residuos son cero por los centros de [44, §3]. No intervienen $A_0,C_*$ en $C_1$.

Para cada tope $m_b<n\le m$, con la misma pendiente $\lambda\in J_m\subset J_n$, se pueden usar todas las descomposiciones de [43, §3] hasta $n$. Se tiene $m_b\ge12m_0$ eventualmente. Los errores en las dos aplicaciones a $dU_d,dV_d$ se acotan por
$$
 E_U=C_1 C_* e_n s_n,\qquad E_V=C_1 C_* e_n n s_n/w_n
$$
por monotonía en $n$. El argumento entero de [43, §3] da una constante de 68 en su (6), como se comprueba en [revisión de 43, §2](revision_43.md). Por tanto vale [43, (11)] con $C_2 C_*$, $C_2=136 C_1$, a **todos los topes** hasta $m$, incluyendo los de la base por igualdad exacta en los índices definidos. No basta usar el nuevo $C_2$ sólo en el último tope y el presupuesto anterior $A_0$ en los restantes.

Para $m_0\le i\le j\le m$ considérese $d_0=i$, $d_{k+1}=\min(2d_k,j)$ hasta alcanzar $j$. Al trasladar la cota en $d_{k+1}$ a las unidades de $i$, los dos sumandos reciben factores $(i/d_{k+1})^{2/3}$ y $(i/d_{k+1})^{1/3}$. Se acota la suma por el mayor de los factores multiplicado por la cota conjunta. Como $d_{k+1}\ge 2^k i$ y $e_{d_{k+1}}/e_i\le2^{(k+1)\xi}$, se puede tomar
$$
      C_3=C_2\frac{2^\xi}{1-2^{-(1/3-\xi)}}.
$$
Esto incluye el último paso truncado y da [43, (12)]. El parámetro $A_0\ge\max(1,C_2,C_3)$ se fija antes de $C_*$. Después se puede fijar $C_*$ según el umbral de [49, §5] y por último $\ell$ según ambos. Las estimaciones previas a (R3) eran uniformes en todos los índices utilizados, por lo que este umbral no se itera de una altura a la siguiente.

Si se tienen además las pruebas puntuales a diámetro uno en $J_m$, los dos desplazamientos empleados en [43, §2] quedan cubiertos para las pendientes vecinas y se obtienen allí (3)–(4) con las constantes de ese argumento. La demostración de (5) no usó esa comparación en pendiente a altura $m$. Tampoco se utilizó [49] en la altura actual, donde para su versión escrita seguirá haciendo falta (B) hasta $R_c$.

## 5. Variante para revisión independiente · Pérdida sublineal en la constante de las pruebas fuertes

Sea
$$
           a_h=(2-\rho)h,\qquad \delta=p/a_h<1.
$$
Mantengo exactamente los supuestos de [50]. Las siguientes deducciones son opcionales para esa nota.

### 5.1. Consistencia mejorada

En (R1) se puede tomar $T_0=32 C_*^{1/a_h}$. Es fijo antes de $\ell$, cabe en $W$ y cumple las restricciones con inclinación. Las constantes de (R1) eran independientes de $T_0$, pues su primer término se obtuvo con (B) al diámetro real del ensayo y los otros por [48, (7)–(8)]. De ahí
$$
              |\Psi_t(q)-\Psi_t^B(q)|\le C C_*^\delta e_t,
                   \qquad |q|\le1 .                             \tag{R4}
$$
En efecto $C_*T_0^{-a_h}=32^{-a_h}$ y $T_0^{-a'_k}\le1$. En (R2) se puede seguir usando la estimación lineal y el mismo $C_0=5^{1/3}A_0C_*$, haciendo su contribución a lo sumo $e_t$. Reemplazar sólo la comparación en cero por (R4) da (5) de [50] con $C_1' C_*^\delta$ en vez de $C_1 C_*$. Al repetir el argumento entero y la suma geométrica, [43, (11)–(12)] valen con $C' C_*^\delta$ en todos los topes hasta $m$ en la pendiente de trabajo. Se mantiene la independencia de $C'$ respecto de $A_0,C_*$.

Incluso sin pruebas puntuales adicionales a altura $m$, la identidad (R3) se aplica en $t=m$ para $|z|\le1$. Para este uso basta tomar un par fijo de sumandos equilibrados. Los §§1–3 se extienden sin cambio en las cotas a ese compacto de $z$, extrayendo $z\to z_0$ al usar la continuidad de la referencia. Usando ahora (5) ya recuperada con $z=0,1$, resulta
$$
  |D_m(m\lambda+w_mz)-mU_m-w_m z V_m|
          \le C'' C_*^\delta e_m s_m \qquad(|z|\le1).
$$
Si (1) de [50] vale en todas las pendientes de $J_m$, esto da [43, (3)–(4)] con esa pérdida en los términos de error. Con las pruebas puntuales adicionales del enunciado se puede evitar dicha pérdida.

### 5.2. Una versión de (B) con la misma pérdida

Para $1\le R\le R_c$, perfiles admisibles con soportes en un mismo intervalo de longitud $\le R$ y cualquier umbral, afirmo bajo los mismos supuestos
$$
     |\Delta\mathbb E\Phi_z(M)|\le C C_*^\delta e_m R^p.          \tag{R5}
$$
En esta fórmula $z$ es el umbral de [48]. Usamos dos mitades equilibradas. En la pieza $d$ sea $Q_d$ la ley con centro propio y $Q_d'$ la ley centrada con los dos coeficientes de $m$. Por §5.1 en un intervalo de longitud $r\in[1,R_e]$ la norma del desplazamiento afín cumple
$$
                   L\le C' C_*^\delta e_d r=o(1).
$$
Se tiene [48, (3)] con $A=C'C_*^\delta$ y los momentos uniformes de los exteriores. A altura $m$ ya se justificaron los centros, de modo que están disponibles [45] y [46] en esa altura, con las cuatro pruebas exigidas únicamente a alturas menores. Reunir al último tope en [48, §2] permite pasar del núcleo de $m$ al producto de las dos $Q_d'$ con error absoluto menor que toda potencia prefijada, y análogamente en la referencia.

Telescopemos ese producto en el tope $W$ y en cada posición intercalemos **sólo en esa posición**, con el exterior fijo en su ley correspondiente, la ley $Q_d$. Hay dos contribuciones.

* En $Q_d-P_d$ se aplica el argumento de (R1) con $T_0=32 R C_*^{1/a_h}$. Ahora no hay inclinación. El paso en la ventana inicial se acota con (B) a diámetro $\le C T_0$ pues se condiciona en la otra pieza y todos los soportes recibidos caben allí. Las estimaciones de [48, (7)–(8)] para ampliar a $W$ son uniformes en $R$ si $T_0\ge4R$. Se tiene $T_0\le W$ eventualmente, incluso para $R=R_c$, ya que $C_*$ es fijo. El costo es $\le C C_*^\delta e_m R^p$ por la misma cuenta que (R4).
* En $Q_d'-Q_d$ se tiene (B) con costo $\le L$. Por [39, (8)](39_pruebas_de_distancia.md) y la cota de una sola ley de la pieza se tiene (U) con costo $\le C L(1+D/r^\rho)^{-h}$. Para $D<8L$ basta $3L$ y $L\le1$. Así se puede usar [48, (6)] con $e=e_m$, $B_1=B_2=C C_*^\delta$ y el mismo exponente $p\ge1$. En esta segunda diferencia se empieza en $T_0=32R$, sin el factor dependiente de $C_*$. Se paga de nuevo $\le C C_*^\delta e_m R^p$.

Los productos intermedios no tienen que reunirse. En particular la ley $Q_d$ intercalada se usa sólo para comparar, en la misma ventana $W$. La suma de las dos posiciones prueba (R5). Para $R_c\le R\le R_e$ basta la saturación de [39, (9)].

### 5.3. Alcance respecto de [49]

Si se desea probar (C), (U), (S) antes de disponer de (B) con prefactor uno en la altura nueva, en [49] el único uso cuantitativo de (B) a esa altura para $R\le R_c$ está en $X\le\Lambda$. En efecto las pruebas de los fallos en los §§2–4 de [49] se aplican a las piezas menores. En el caso $X\le\Lambda$ los tres costos están acotados por $3C C_*^\delta e_m R^p$ usando (R5). Tras elegir $k,\Lambda$ en [49] con la cota lineal de centros, basta aumentar $C_*$ para que
$$
                    C_*^{1-\delta}\ge3C(1+\Lambda)^h .
$$
Esto recupera las tres pruebas fuertes a altura $m$ desde (1) y los supuestos anteriores. Se trata de una posibilidad de reordenar el paso inductivo. **Falta aún el prefactor uno en (B)**. Realimentar (R5) en su propio argumento sustituiría el prefactor inicial uno por uno mayor y no da por esa sola vía una constante uniforme de inducción.
