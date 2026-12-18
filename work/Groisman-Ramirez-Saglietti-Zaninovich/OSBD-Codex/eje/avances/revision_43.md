# Revisión adversarial de [43] · Centros afines y primera altura de la inducción

**13 de diciembre de 2026. Dictamen favorable en el régimen de [40, §1](40_armado_por_bordes.md)** para las implicaciones de [43](43_consistencia_de_centros.md), versión con SHA256 3958457820bda84709bcb00a4f638517ff8101e0e315341f167ad215cab581b5. Verifiqué los signos, la recuperación de la pendiente con los dos desplazamientos, el argumento entero y la curvatura de la suma límite. Las hipótesis probabilísticas de [43, §4] permanecen como entradas. En particular (7) se refiere al máximo **después** de restar a cada pieza su propio centro en la duración efectiva.

Las precisiones incorporadas junto a (11)–(12) durante la revisión recogen los dos cuantificadores necesarios. La deducción (8)–(11) se entiende ya desde (9) con $t,\ell\to\infty$ y $e_t\to0$ uniformemente en los índices utilizados. En (12) el control del crecimiento de $e$ debe valer hasta cada altura intermedia, por ejemplo para todas las parejas del rango. En §5 muestro qué falla si se debilita cualquiera de ellos. Los parámetros de [44, §1](44_base_de_la_induccion.md) satisfacen ambas condiciones. Su elección de centros en la base basta para iniciar esta inducción particular, como se detalla en §4.

## 1. Uniformidad en pendiente para una altura

Uso $s_m,w_m$ de [43, (1)], incluido el factor dos en $w_m$. La recta browniana se escribe
$$
 \mathcal T_{m,\lambda}(V)=V+2m\sqrt\lambda+
                                     (V-m\lambda)/\sqrt\lambda .
$$
Por escalamiento de los movimientos de [28, §1](28_suavizado_browniano.md), para $V=m\lambda+w_m z>0$,
$$
 \frac{P_m^{\rm raw}(V)-\mathcal T_{m,\lambda}(V)}{s_m}
 \ \stackrel d=\
 m^{1/6}\big[L_m^B(0,1+2zm^{-1/3})-2\sqrt m-2zm^{1/6}\big].
$$
Cada incremento de deriva uno contribuye su duración y las duraciones suman $V$. La media cruda es $V+\sqrt V\,\mathbb E L^B_m(0,1)$. La prueba (B) de [39, §1](39_pruebas_de_distancia.md) en las coordenadas de [44, (3)], con soportes $\{0\},\{z\}$, $|z|\le1$ y umbral $-\infty$, da (2). Hace falta que la media cruda de cada modelo se refiera a los mismos extremos físicos al cambiar de pendiente, o que el cambio sea de orden $e_m s_m$ como permite la nota. Si hay inviabilidad de probabilidad positiva, la esperanza del núcleo crudo con valor $-\infty$ no es finita. Aquí se debe usar un núcleo finito, por ejemplo el de piso de [44, §2], y verificar aparte el error de composición.

Escribamos $D_m(V)$ para la diferencia de medias crudas y $L_\lambda(V)=mU_m(\lambda)+V_m(\lambda)(V-m\lambda)$. Para el paso local de §2, $m|\lambda-\mu|\le\min(w_m(\lambda),w_m(\mu))/4$ implica $|\mu/\lambda-1|\le m^{-1/3}/2$. Caben los dos valores $T_0=m\mu$, $T_1=T_0+w_m(\mu)/4$ en el intervalo común de duraciones. Se tiene
$$
 \max_{r=0,1}|L_\mu(T_r)-L_\lambda(T_r)|
    \le C e_m(s_m(\mu)+s_m(\lambda)).
$$
En $T_0$ se lee el residuo de valor centrado en la pendiente de partida. La diferencia de las dos evaluaciones es $(V_m(\mu)-V_m(\lambda)) w_m(\mu)/4$, lo que controla la pendiente incluso sin regularidad en $\lambda$.

Con $c\ell\le\lambda,\mu\le C\ell$ se puede partir el segmento dentro del intervalo admitido en $k\le C'(1+Z)$ pasos de longitud a lo sumo $c\ell m^{-1/3}/2$. Todos los $s_m$ son comparables y lo mismo vale para $w_m$. Hasta el paso $r$ la variación de pendiente es $\le C r e_m s_m/w_m$. En la suma de residuos se debe añadir
$$
 m\sum_{r=0}^{k-1}(V_m(\lambda_r)-V_m(\lambda))
                           (\lambda_{r+1}-\lambda_r),
$$
cuyo módulo es $\le C k^2 e_m s_m$ porque $m|\lambda_{r+1}-\lambda_r|\le Cw_m$. Se obtiene (3). El uso de pendientes intermedias es determinista. No hace falta un evento probabilístico simultáneo en $\lambda$ para este argumento de medias.

Para $\mu=V/m$ se tiene $Z=2(\lambda/\ell)|z|$. Rehaciendo la identidad de la tangente de [08, §2](08_geometria_minima.md),
$$
 \frac{m[a(\mu)-a(\lambda)-b(\lambda)(\mu-\lambda)]}{s_m(\lambda)}
 =-m^{2/3}(\sqrt{\mu/\lambda}-1)^2
 =-\frac{4z^2}{(1+\sqrt{\mu/\lambda})^2}.
$$
La corrección de los centros se controla por la segunda desigualdad de (3). El coste $CR^3m^{-1/3}$ al aproximar por $-z^2$ corresponde sólo a la fracción explícita, pues $|\mu/\lambda-1|=2|z|m^{-1/3}$ y la razón queda en un compacto positivo. El coste total añade $Ce_m(1+R)^2$. Para la cota superior lejana se absorbe $2Ce_m z^2$ en la penalización y se deja $2Ce_m$ como constante. Todo ello requiere que $\mu$ esté en el intervalo de pendientes disponible.

## 2. Aditividad aproximada sin error de redondeo

Supongo $m_0\ge1$ entero y $m\ge12m_0$. Entonces $u=\lfloor m/6\rfloor\ge 2m_0\ge2$. En $[u,3u]$ tomemos la recta $L(k)=ak+b$ de interpolación usada en [43, §3]. Para la punta más próxima $l$ a $k$, tanto $l$ como $r=2k-l$ están en dicho intervalo. Las descomposiciones $2k=k+k=l+r$ sólo emplean cocientes entre $1/3$ y $3$ y alturas totales $\le6u\le m$. La resta de las dos desigualdades de (5) da
$$
 |F(k)-(F(l)+F(r))/2|\le E.
$$
Como $L$ satisface exactamente la igualdad de punto medio y el residuo se anula en $l$, $\sup|F-L|\le E+\frac12\sup|F-L|$ en el intervalo entero. Se obtiene $2E$, y $|F(2u)-2F(u)|\le E$ da $|b|\le 3E$. Así $|F(k)-ak|\le5E$ en todo el intervalo.

Para $m/2\le j\le m$ las tres partes equilibradas están entre $\lfloor j/3\rfloor\ge u$ y $\lceil j/3\rceil\le 2u+2\le3u$. Con parte menor $v\ge2$ el cociente de la suma de dos partes por la tercera está entre $2v/(v+1)$ y $2(v+1)/v$, dentro del rango. Las dos aplicaciones de (5) y las tres aproximaciones lineales dan $17E$. En (6) basta por tanto la constante $68$. La recta se evalúa en los propios enteros de cada descomposición. Ningún error se multiplica por $|a|$.

En particular para demostrar (6) en una altura nueva $m$ sólo se necesita la aditividad para sumandos $\ge u$ y sumas $2u\le t\le m$. La única hipótesis que compara pendientes de dos alturas en cada uso de §4 se refiere a los sumandos, ambos $\le m-u<m$.

## 3. Devolver los centros y recuperar los dos coeficientes

Se fijan $\lambda,i,j$ y en cada ensayo $z$ es determinista. Los centros y por tanto el $q$ que se va a insertar son deterministas. Para $0<r\le1$ la convexidad, bajo las hipótesis de finitud de las esperanzas, da
$$
 \frac{\Psi_t(0)-\Psi_t(-r)}r
 \le\frac{\Psi_t(q)-\Psi_t(0)}q
 \le\frac{\Psi_t(r)-\Psi_t(0)}r
                  \qquad(0<|q|\le r).
$$
Con $C_0$ fijo y $C_0e_t\le r$, por (8) se deduce
$$
 \limsup\ \sup_{|q|\le C_0e_t}
      \frac{|\Psi_t(q)-\Psi_t(0)|}{e_t}\le C_0 r/16.
$$
Se usan $e_t>0$, $t,\ell\to\infty$ y $e_t\to0$ uniformemente en el régimen elegido. Si $e_t=0$ en algún caso, en él sólo se usa $q=0$ y no se divide. Mandar $r$ a cero prueba (10). En particular, para cualquier $C_0$ fijado se puede hacer el error $\le e_t$ aumentando el umbral de $\ell$. Si $C_0$ dependiera de $\ell$ sin control, la conclusión sería inválida aun para una cuadrática exacta. Por ejemplo $C_0=e_t^{-1/2}$ permite $q=\sqrt{e_t}$.

Con $\overline V=(iV_i+jV_j)/t$, al restituir los dos centros la suma cruda de las piezas reales en el corte $x$ es exactamente
$$
 \mathcal T_{t,\lambda}(t\lambda+w_tz)+iU_i+jU_j+w_tz\overline V
      +s_t\{F_t(x)+q(x-\tau z)\},
 \qquad q=(w_t/s_t)(V_i-V_j).
$$
En efecto $\overline V-\tau(V_i-V_j)=V_j$ y las partes comunes de las pendientes se suman en la duración total. En el modelo browniano queda sólo la primera recta y $s_tG_t(x)$. En cada ley se maximiza antes de tomar la media. Por la condición 1, para $z=0,1$,
$$
 tU_t-iU_i-jU_j+w_tz(V_t-\overline V)
  =s_t\{\Psi_t(q)-\mathbb E\sup_xG_t(x)\}+O(e_t s_t).
$$
El miembro derecho es $O(e_ts_t)$ por (7) y (10). Primero en $z=0$ se obtiene la primera línea de (9). La diferencia de las dos igualdades da $w_t|V_t-\overline V|\le C e_t s_t$. Se multiplica por $t/w_t$ la desigualdad con $w_t$ a la izquierda para obtener la segunda línea. Basta conocer las dos comparaciones de medias para el mismo par $(U_t,V_t)$, sin un acoplamiento simultáneo en $z$.

La constante en (9) puede fijarse a partir de las de 1–2 y del margen uno que se dejó en (10). El umbral a partir del cual funciona depende de $C_0$ y de la convergencia cualitativa en 3. Si las constantes de 1–2 dependieran del tope que se pretende cerrar, este cálculo por sí solo no demostraría el cierre.

## 4. Primera altura inductiva y alturas alejadas

En (5) para las funciones $k\mapsto kU_k$ y $k\mapsto kV_k$ se puede tomar respectivamente
$$
 E_U=C_1e_m s_m,\qquad E_V=C_1e_m m s_m/w_m .
$$
En efecto $s_t=\sqrt\lambda\,t^{1/3}$ y $t s_t/w_t=t^{2/3}/(2\sqrt\lambda)$ son crecientes, y aquí se supone $e_t$ no decreciente. Aplicar §2 a ambas funciones da (11) con $C_2=136 C_1$ admisible, porque $a,b$ no varían con la altura.

**Cierre por inducción fuerte.** Se necesita una base. Por ejemplo, supóngase que (11) se conoce con constante $L$ para $2m_0\le k<12m_0$ y que $m_0\to\infty$. Al tratar $m\ge12m_0$ supóngase ya (11) con ese tope en todas las alturas anteriores del rango. Para los sumandos del §2 escribo $u\le i\le j\le4i$, $t=i+j\le m$. Si $j\le2i$ basta (11) en $j$. Si $j>2i$ se usa primero (11) en $2i$ y luego en $j$. Todos estos índices están entre $2m_0$ y $m-1$ y no se redondea un punto medio. Puesto que $|V_i-V_j|=|B_i-B_j|$ y $w_t/s_t=2\sqrt\lambda\, t^{1/3}$,
$$
 \frac{w_t}{s_t}|V_i-V_j|
 \le L e_t\left[(t/j)^{1/3}
      +{\bf1}_{j>2i}(t/(2i))^{1/3}\right]\le 3L e_t .            \tag{R1}
$$
Así $C_0=3L$ es suficiente en todos los usos de (9). Primero se fija $L\ge C_2$ que cubra también la base. Después se elige $\ell$ para (10) con ese $C_0$ en todas las ternas necesarias. Se requieren las condiciones 1–3 para las sumas usadas, incluso las que caen en alturas anteriores a $m$. Si ya se tiene una base común más larga, las sumas dentro de esa base satisfacen (9) directamente con cero en ambos lados izquierdos. Para sumas nuevas las condiciones 1–3 siguen siendo entradas externas a (R1).

**Compatibilidad con la base propuesta en [44, §§1–3](44_base_de_la_induccion.md).** Allí $m_0=\lceil\ell^{1/50}\rceil$, $m_b=\lfloor\ell^{1/20}\rfloor$ y $m_b/m_0\to\infty$. La elección $A_k=a,B_k=b$ hasta $m_b$ da (11) con cero para todas las parejas de ese rango. En la primera altura nueva $m_b+1$ se tiene $\lfloor m/6\rfloor\ge2m_0$ y la condición 4 vale hasta con cero para todos los sumandos. En las alturas posteriores rige (R1). Los intervalos $J_k$ son decrecientes, de modo que una pendiente de $J_m$ está en todos los $J_k$ empleados. Para $t\le\ell^\nu$, $e_t=\ell^{-1/500}t^\xi\le\ell^{-1/1000}$ con $\xi<1/(1000\nu)$. Esto da el régimen uniforme necesario. Esta observación comprueba la base de consistencia de centros. No audita la prueba del acoplamiento probabilístico de [44].

**Pasos de razón dos.** Con $k_0=i,\ k_{r+1}=\min(2k_r,j)$ hasta llegar a $j$, al aplicar (11) en $k_{r+1}$ y volver a las unidades de $i$ los dos costes son a lo sumo
$$
 C_2 e_{k_{r+1}} (i/k_{r+1})^{2/3},\qquad
 C_2 e_{k_{r+1}} (i/k_{r+1})^{1/3}.
$$
Si las primeras alturas quedan por debajo de $2m_0$, en la base común el coste es cero. Con una base más general se puede usar (11) en $2m_0$ para las dos alturas de ese paso. El crecimiento $e_k/e_i\le(k/i)^\xi$ en todas las alturas usadas y $\xi<1/3$ permiten sumar las dos series geométricas, incluido un último paso truncado. Se obtiene (12) para las pendientes simultáneamente disponibles.

## 5. Dos pruebas de los cuantificadores

**Si no se exige que $e_t\to0$.** La condición 3 enunciada únicamente sobre sucesiones de error decreciente no permite deducir (9) sobre otras sucesiones. Para comprobarlo en la regla de dos piezas, fijemos $\lambda=\ell$, $i=t/3,\ j=2t/3$ con $t$ múltiplo de tres y $e_t=1$. Tomemos todas las duraciones no negativas y escribamos $d_z=\mathbb E\sup G_t$ para $z=0,1$. Se pueden elegir piezas reales deterministas, por tanto independientes, con
$$
 F_t(x)=d_0+(d_1-d_0)z
$$
en todo el intervalo admisible. Basta sumar a la recta propia de la pieza $k=i,j$ el término $s_t[c_k+(d_1-d_0)(V-k\lambda)/w_t]$ con $c_i+c_j=d_0$. Estas funciones de duración quedan fijadas en la pendiente de prueba. Tomemos $U_i=U_j=0,\ V_i=s_t/(2w_t),\ V_j=0$. El peso real en la altura total se define como el máximo de las sumas crudas. Se fijan $U_t,V_t$ por las dos medias exactas en $z=0,1$. Las condiciones 1, 2 se cumplen con error cero y la 4 con $C_0=1/2$. La 3 no impone nada en esta sucesión. Para $z=0$, la punta derecha admisible es $j\lambda/w_t$ y
$$
   \frac{tU_t-iU_i-jU_j}{s_t}
        =\Psi_t(1/2)-\Psi_t(0)=\frac{j\lambda}{2w_t}
        =\frac{t^{1/3}}6.
$$
Luego no hay una cota uniforme de (9) con esa lectura. El ejemplo concierne a la regla abstracta y queda excluido por los parámetros de [40], [44].

**Si se controla $e_j/e_i$ sólo en la pareja final.** Sean $0<\xi<1/3$, $j/i\to\infty$, $e_k=\epsilon$ hasta $i$ y $e_k=\epsilon(j/i)^\xi$ de $i+1$ a $j$. Se puede hacer $e_j\to0$. En una misma pendiente pongamos $B_k=b$ para todo $k$, $A_k=a$ hasta $i$ y $A_k=a+(s_i/i)e_j$ después. Se cumple (11) con constante $2^{2/3}$, pues sólo los rangos con $i<k\le2i$ pueden detectar el salto y allí $e_k=e_j$. La pareja final satisface la razón requerida, pero el miembro izquierdo de (12) vale $e_j$, de orden mayor que $e_i$. El crecimiento debe imponerse en todas las parejas pertinentes, como se hace al usar la potencia fija de [40].

## 6. Curvatura del máximo de dos hojas

En las unidades de la altura total, $s_i/s_t=\tau^{1/3}$ y $w_t/w_i=\tau^{-2/3}$. Análogamente en la segunda pieza aparecen $1-\tau$ y los argumentos de corte y final $(x,z)$. Esto concuerda con $\mathcal S_\epsilon(u,v)=\epsilon\mathcal S(u/\epsilon^2,v/\epsilon^2)$ en [36, §2](36_inclinacion_de_la_hoja.md). Es una hipótesis de [43, §5] que la **función de los cortes** converge en ley localmente con esas escalas. Las dos medias de la condición 1 no dan esa convergencia.

Tomo la identidad de traslación de [36, demostración de (7)](36_inclinacion_de_la_hoja.md) con el alcance cotejado en [revisión de 36, §3](revision_36.md). Con desplazamiento $h=\epsilon^3\theta$ da como procesos en la salida $v$
$$
 \mathcal S_\epsilon(u,v+h)+(v+h-u)^2/\epsilon^3
       \ \stackrel d=\ \mathcal S_\epsilon(u,v)+(v-u)^2/\epsilon^3 .
$$
La inversión necesaria en la otra hoja también se deduce de [28, §1]. Invertir las filas y poner $\widetilde B_k(s)=B_{m+1-k}(1)-B_{m+1-k}(1-s)$ transforma $(x,y)$ en $(-y,-x)$ y conserva $y-x$. Se obtiene la simetría conjunta de $P_m$ en compactos y se pasa a la hoja por la convergencia citada en [28]. Por independencia de ambas hojas, con $c=\tau_0(1-\tau_0)$, es estacionario
$$
    R(x)=F(x)+x^2/\tau_0+(z-x)^2/(1-\tau_0).
$$
La identidad exacta
$$
 F(x)+q(x-\tau_0z)=R(x)-z^2
         -\frac{(x-\tau_0z-cq/2)^2}{c}+\frac{cq^2}{4}
$$
da al tomar el supremo en la recta la traslación **positiva** $cq^2/4$ en ley. La estacionariedad se necesita para trasladar la coordenada de optimización en la recta entera. En una ventana fija aparecería un término de borde.

La integrabilidad señalada en [43, §5] es compatible con la cota de [revisión de 36, §2](revision_36.md) para la proposición 10.6 de DOV. Los factores de escala están separados de cero. En el anillo $2^k\le|x|\le2^{k+1}$ la penalización para $k$ grande es $\ge c'4^k$ para todo $|q|\le1$. La cola de la parte estacionaria tiene prefactor $C2^{12k}$ y decaimiento $\exp(-c'[u/(1+k)^{4/3}]^{3/2})$ en el nivel $u$, por unión de dos estimaciones con tamaños espaciales $O(2^k)$. Integrar desde $c'4^k$ da una suma finita en $k$. El otro sentido se controla evaluando en cero. Uso aquí las entradas bibliográficas de las notas locales, sin una nueva consulta externa.

### Paso a las esperanzas por diferencias acotadas

Hay una verificación de (8) que además evita depender de la integrabilidad por anillos. Para $q$ fijo escribamos $M^q_{t,R}$ para el máximo inclinado sobre $[-R,R]$ y $M^q_R$ para el del proceso límite. Al tomar subsucesión con $\tau\to\tau_0$ y $z$ fijo se tiene
$$
  |M^q_{t,R}-M^0_{t,R}|\le |q|(R+1).
$$
La diferencia es continua en la norma uniforme, con constante dos para la perturbación de la función y error $\le |q||z||\tau-\tau_0|$ al ajustar el punto central. Por convergencia en compactos y la aproximación continua de la hipótesis, la esperanza de la **diferencia** converge a $\mathbb E(M^q_R-M^0_R)$. Se requieren los máximos medibles de la formulación.

Pongamos $\varepsilon_R^q=\limsup_t(\Psi_t(q)-\mathbb E M^q_{t,R})$. La aproximación global supuesta da $\varepsilon_R^q\to0$, también en $q=0$. Para $R'>R$, la diferencia $M^q_{t,R'}-M^q_{t,R}$ es no negativa y converge en ley. Truncando y pasando al límite se obtiene
$$
 \mathbb E(M^q_{R'}-M^q_R)\le\varepsilon_R^q .
$$
Al aumentar $R'$ resulta la misma cota para el supremo en la recta menos el máximo compacto. En particular $M_\infty^q$ es finito casi seguramente y $M_\infty^q-M_\infty^0$ es integrable. La identidad en ley de $M_\infty^q-cq^2/4$ y $M_\infty^0$ da
$$
        \mathbb E(M_\infty^q-M_\infty^0)=cq^2/4
$$
incluso sin estimar las dos esperanzas por separado. Basta truncar ambas variables equidistribuidas a $[-L,L]$ y aplicar dominación por el módulo de su diferencia, pues el truncamiento es 1-Lipschitz. Finalmente se manda $R$ a infinito en la diferencia de máximos compactos con los dos errores $\varepsilon_R^q,\varepsilon_R^0$. Esto justifica (8) por subsucesiones y precisa por qué no se necesita convergencia de un selector de corte.

