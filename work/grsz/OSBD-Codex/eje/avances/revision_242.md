# Revisión adversarial de [242] · Campos de Palm por masa

**14 de diciembre de 2026. Dictamen favorable a (1)–(5) y a la conclusión sobre las dos masas.** Revisé [242](242_palm_por_masa_sin_umbral_de_separacion.md), SHA-256 de prefijo ba19d03b130070d7, tomando [241, §1](241_acoplamiento_relativo_de_campos_y_soportes.md), de75290ce8c9c0b6, como lema con [dictamen favorable separado](revision_241.md). La precisión allí señalada para el radio cero de un entorno no afecta el enunciado usado. No encontré brechas. El costo después de ponderar es $O_{A,\nu}(b^{-40})$ sin dependencia inversa residual en $z$. Se puede usar la misma pareja continua en ambas observaciones y para todos los cortes indicados. Cada escala y cada elección determinista de los parámetros tienen su propio acoplamiento.

## 1. Medias, anclas y significado de las dos leyes

Se mantienen $0<z=\delta n/(2D)=\sqrt{n/N}\le A$, $T=\ell n$, $D=\sqrt{\ell n/2}$, $r=r(1/\ell)$, $\delta>0$. En la ley ordinaria bilateral de [219, §1](219_soportes_y_cuatro_esperas.md), $Z=h^--h^+$ es no decreciente en espacio y no creciente en tiempo. Bajo la convención continua por derecha,
$$
 \alpha_{\rm s}=\frac1D\sum_{j=1}^n\omega_j(0)\,\delta_{j/n},
 \qquad
 \alpha_{\rm t}=\frac1D\sum_{0<u\le T}d(u)\,\delta_{u/T}.
$$
La segunda suma usa el salto completo. Los términos de masa nula se omiten. Por las medias de los gradientes y de las corrientes,
$$
   m_{\alpha_{\rm s}}=n\delta/D=2z,\qquad
   m_{\alpha_{\rm t}}=T\Delta v/D=2z(1+O_{A,\nu}(n^{-1/2})).
$$
En [218, (3)](218_transporte_en_la_escala_de_euler.md), 615beeae259766aa, se usan los índices $-z,0$ y grado $\nu+1$ para $n\le A^2\ell^\nu$. Los apoyos dan $0\le\Delta v-c\delta\le(c_{-z}-c)\delta\le C_A c n^{-1/2}\delta$, con $c=1/\ell$. La segunda desigualdad mantiene el factor $\delta$ incluso cuando $z$ es muy pequeño. Así se obtiene la versión de [220, (3)](220_dos_observaciones_por_unidad.md) requerida sin recurrir al umbral inferior de su comparación discreta.

Al integrar una prueba del ambiente trasladado contra la primera medida y dividir por su **media** se obtiene
$$
 \frac1{n\delta}\sum_{j=1}^n
        \mathbb E[\omega_j(0) f(\Theta_{j,0})]
     =\frac1\delta\mathbb E[\omega_0(0) f]
$$
por estacionariedad y reanclaje. Con la segunda medida la normalización da exactamente la suma de §1 de [242] dividida por $T\Delta v$. Por tanto cada sitio o pago recibe peso proporcional a su masa. La ley temporal conserva las dos lecturas de la actualización y tiene un pago en el origen. No sería válido tratarla como una densidad que pondera el evento de pago en el tiempo determinista cero bajo la ley ordinaria.

Escribí $R=U-L$ para la diferencia continua. La medida $\beta_{\rm s}$ es $dR$ en $(0,1]$. La imagen de $\beta_{\rm t}$ por $s'\mapsto -s'$ es $dR$ en $[-1,0)$, sin problema de bordes por continuidad. Ambas medias son $2z$ por las derivas. [220, §2, (6)](220_dos_observaciones_por_unidad.md), 89e888bc1db0595e, con [revisión favorable](revision_220.md), identifica la ley de $\theta_{\varsigma s'}P$ ponderada por $\beta(ds')/(2z)$ como $\mathcal P_z$ para cada $z>0$. En tiempo se invierte el parámetro de muestreo, conservando el eje espacial del perfil reanclado. En particular el soporte que le corresponde es $F-\varsigma s'$. La identidad browniana se aplica a cada parámetro exactamente, sin pasar un límite de ocupación local simultáneo en $z$.

## 2. Segundos momentos y costo de las realizaciones rechazadas

Para $n\le N$, [228, (2)](228_momentos_relativos.md), e43b28b87d36042f, con longitud $n$ y orden dos da $\mathbb E|\alpha|^2\le C z$ para cada fila, al dividir por $D^2$. Si $N<n\le A^2N$, usé $m=\lfloor N\rfloor$ en [228, (1)] con ventana de factor fijo mayor que $2A^2+2$. El testigo $V=\{|\alpha|>0\}$ es la desigualdad estricta de los dos niveles que definen la masa. En la notación de [228] los numeradores son
$$
 \begin{aligned}
 D|\alpha_{\rm s}|&=R^r(n,0)-R^{r+\delta}(n,0)+n\delta,\\
 D|\alpha_{\rm t}|&=R^{r+\delta}(0,T)-R^r(0,T)+T\Delta v.
 \end{aligned}
$$
Se calculan los momentos en $V$ porque la masa se anula en su complemento. Ambas correcciones deterministas son $O_A(D)$. El resultado es $O_A(1)\le C_A z$ en este rango.

Para $\beta$ se lee el incremento de $R$ desde el extremo izquierdo del intervalo, cero o $-1$ según la fila. Por [220, §2], $|\beta|=2(M-Q)^+$ en ley, donde $Q$ es exponencial de tasa $2z$ independiente del máximo $M$ de un browniano de deriva $z$ en la unidad. De ahí
$$
 \mathbb E|\beta|^2\le 4\mathbb E[M^2\min(1,2zM)]
                \le8z\mathbb E M^3\le C_A z.
$$
Esto verifica (3). En la ley conjunta ordinaria de [241] llamo $G_*$ al evento de éxito simultáneo de esa nota. Para $\lambda=\alpha,\beta$, Cauchy–Schwarz da
$$
 \frac{\mathbb E[|\lambda|\mathbf1_{G_*^c}]}{m_\lambda}
    \le C z^{-1}(z\cdot z b^{-80})^{1/2}=C b^{-40}.
$$
Se necesitan los dos factores de rareza bajo la raíz. No hay hipótesis de independencia del fallo y la masa.

## 3. Retención en celdas y marginales exactas

En $G_*$, si alguna masa es positiva, ambos indicadores grandes de [241] valen uno. Para $\beta$ basta la monotonía de $R$ y para $\alpha_{\rm s}$ la inclusión de los $n$ sitios. Para $\alpha_{\rm t}$ una masa positiva da un pago en la columna cero en tiempo normalizado en $(0,1]$. [241, §1] excluye todo pago en esa caja en la ausencia común. Así puede invocarse el control de campos y módulo del lema. Restando las componentes con centro común se comparan las primitivas en norma uniforme a costo $2b^{-100}$. Aquí se toma el perfil con piso espacial y en tiempo el valor posterior, para que cada átomo al extremo derecho de una celda cuente exactamente una vez.

En $G_*$ cada celda $J$ tiene $|\alpha(J)-\beta(J)|\le4b^{-100}\mathbf1_{A_n}$. Por [227, (1)](227_bloque_corto_en_el_eje.md), cf15b28e0d68f1c8, la presencia en $16bn$ sitios cuesta $\le C z\sqrt b$, incluso si esa longitud supera $N$. Entonces
$$
 \begin{aligned}
 \mathbb E\left[\mathbf1_{G_*}\sum_J
   \left|\frac{\alpha(J)}{m_\alpha}-\frac{\beta(J)}{m_\beta}\right|\right]
 &\le \frac{4b^8 b^{-100}}{m_\alpha}\Pr(A_n)
                +m_\beta |1/m_\alpha-1/m_\beta|\\
 &\le C\big(b^{-91.5}+n^{-1/2}\big).
 \end{aligned}
$$
Es suficiente para (4). La elección $2000\theta<1/50$ en [241, §2] garantiza $n^{-1/2}=O(b^{-40})$ aun con $b=\lceil n^\theta\rceil$.

Sea $\mu$ la ley de partida del acoplamiento ordinario. Las dos probabilidades ampliadas son $\mu(d\omega)\alpha_\omega(ds)/m_\alpha$ y $\mu(d\omega)\beta_\omega(ds')/m_\beta$. En cada realización de $G_*$ y celda se retiene el mínimo de los pesos normalizados y se usan las dos restricciones a la celda divididas por sus respectivas masas brutas. Se omiten los términos de mínimo cero. La medida conjunta así integrada tiene cada marginal dominada por su probabilidad ampliada. Le falta masa a lo sumo igual a la suma de la cota de fallo ponderada por $\alpha$ y (4). Las marginales residuales tienen la misma masa total, por lo que basta su producto dividido por esa masa si es positiva. Este último paso se hace después de integrar, pues las masas residuales pueden ser distintas en cada realización. En la parte retenida se tiene una sola realización de $G_*$ y $|s-s'|\le b^{-8}$. El argumento prueba el costo afirmado para cada una de las dos filas.

## 4. Efecto de las dos traslaciones sobre campos y cerrados

Con $\varsigma=+1$ en espacio y $-1$ en tiempo, las lecturas transformadas son las siguientes. Escribo las expresiones de la derecha en el ambiente original.
$$
 \begin{array}{c|ccc}
  &\text{campo en }(x,t)& \text{soporte espacial}&
       \text{soporte temporal}\\ \hline
 {\rm s}&P_n(x+s,t)-P_n(s,0)&F_t^n-s&E_{j+ns}^n\\
 {\rm t}&P_n(x,t+s)-P_n(0,s)&F_{t+s}^n&E_j^n-s .
 \end{array}
$$
Se usa $\lfloor n(x+s)\rfloor=\lfloor nx\rfloor+ns$ en la primera fila. Los centros espaciales y temporales se restan exactamente. En la lectura por izquierda sólo se toma ese límite en el primer término, y en $F^n$ si corresponde. Para un pago en el origen el campo temporal en $(0,0-)$ contiene el negativo de los saltos normalizados de ambas alturas. Reanclarlo también por la izquierda eliminaría indebidamente esa información. La fórmula del soporte temporal registra la caída usando las dos lecturas en la marca.

Todas las consultas entran en el radio $b+1\le2b$ de [241]. En la parte retenida el error del campo respecto de
$$
       P(x-t+\varsigma s')-P(\varsigma s')
$$
es $\le2b^{-100}+2b^{-3}$. Se usan dos comparaciones de campo con coordenada $s$ y dos veces el módulo entre los argumentos correspondientes con $s,s'$. Esos argumentos tienen módulo $\le2b+1$ y las distancias son $\le b^{-8}$. La misma cuenta sirve para interpolación espacial. La validez para tiempos de pago seleccionados por la medida se debe al evento de [241] simultáneo para todos los tiempos y ambos lados.

Para los cerrados, las predicciones correspondientes a la coordenada de muestreo discreta $s$ son
$$
        t+F-\varsigma s,\qquad j/n-F+\varsigma s .
$$
Más explícitamente, para comparar con las predicciones finales se cambia $s$ por $s'$ en estas dos expresiones. Si se parte de un punto discreto en $[-b,b]$, al deshacer el traslado su coordenada tiene módulo $\le b+1$, y [241, (1)] da un punto de referencia a distancia $\le4b^{-8}$. Luego la sustitución cuesta a lo sumo $b^{-8}$. Si se parte de un punto de referencia final, primero se pasa a la predicción con $s$ y después se deshace el traslado. La coordenada a ensayar tiene módulo $\le b+1+b^{-8}\le2b$ para $b$ grande. Los índices de corte también están en rango, dado que $|t+s|\le b+1$ y $|j+ns|\le (b+1)n$. Así en los dos sentidos basta $5b^{-8}$ y hay margen en $6b^{-8}$. Se usa distancia al cerrado completo. No se trunca el posible vecino al intervalo de prueba.

## 5. Una referencia común y medibilidad

El perfil continuo reanclado tiene exactamente la misma ley en las dos filas. Se pueden desintegrar ambos acoplamientos respecto de ese perfil en $C_{\rm loc}(\mathbb R)^2$ y pegar los núcleos condicionales sobre una sola copia de $\mathcal P_z$. Las marcas y las alturas reancladas, sus límites laterales y las coordenadas de muestreo admiten códigos borelianos estándar como en [220, §4]. Si se conservan también los datos originales y la indicadora de retención, la intersección de los dos éxitos tiene probabilidad al menos $1-C b^{-40}$ por unión, sin pedir una cota de fallo condicional al perfil. El soporte es función medible de la diferencia de sus componentes por los incrementos en intervalos racionales, así que también es común. No hay que construir una realización ordinaria única que soporte las dos observaciones discretas a la vez.

## 6. Momentos tras ponderar

El testigo $V=\{|\alpha|>0\}$ usa dos puntos deterministas del ambiente original en cada fila. Para (5) utilicé la prueba de [238, §§4–5](238_transporte_relativo_desde_un_corte_comun.md), 238d6d23b52ede92, con constante de ventana entera que exceda $B+4$. Hay margen para el piso espacial, el nodo siguiente de la interpolación y las dos puntas de cada intervalo temporal de malla. Al trasladar el inicio al menor tiempo de esa caja se conserva $V$. En la malla, para $\lambda=r$ o $r+\delta$, se resta el valor reanclado y centrado de [228, (1)] en la consulta $(0,0)$ al valor en $(i,u)$, usando para ambos la misma ancla anterior. Al pasar al centro pedido, la corrección es
$$
              (\rho-\lambda)i+(v(\lambda)-w)u
                       = O_{A,B}(\delta n)=O_{A,B}(D).
$$
Se tiene $\Pr(V)\le C_A z$ por [228] si $n\le N$, y por $z\ge1$ en el resto. Para $N<n\le A^2N$ cabe la misma caja usando $\lfloor N\rfloor$ con constante ampliada. Por tanto cada consulta normalizada cuesta $O_{A,B,q,\nu}(z)$ en momento de orden $2q$ sobre $V$.

Entre tiempos de malla separados por $\ell$ se usa la descomposición en conteo de marcas y exceso no decreciente de [238, §4]. El valor centrado en cualquier tiempo intermedio se controla por los dos valores extremos, el máximo del Poisson compensado y $\ell|w-1|=O_A(\sqrt\ell)$. Para el máximo se usa [238, (5)] con el mismo testigo. La estimación incluye ambas lecturas de cada salto. Sumando sobre $O_B(n^2)$ consultas e intervalos se obtiene (5), con la potencia $n^2$ para el momento y sin factor de tamaño $\ell$.

Sea $S$ el supremo de (5). En el ambiente trasladado el supremo del campo en el compacto de radio $B$ es $\le2S$. Por (3) y (5), para cada fila su momento de orden $q$ es a lo sumo
$$
        \frac{2^q}{m_\alpha}
          (\mathbb E|\alpha|^2)^{1/2}
          (\mathbb E[\mathbf1_V S^{2q}])^{1/2}\le C_q n .
$$
El perfil de referencia tiene momentos acotados uniformemente para $0<z\le A$ en ese compacto ampliado. Para $q>2p/\theta$ fijo y $n$ tal que $b\ge B$, el segundo término del mayorante de Hölder en §4 de [242] satisface
$$
     n^{p/q}b^{-40(1-p/q)}
       \le b^{p/(q\theta)-40+40p/q}
       \le b^{1/2-40+20\theta}\le b^{-3}.
$$
El primer término $b^{-3p}$ cumple la misma cota para $p\ge1$. Al extraer la raíz de orden $p$ se obtiene (2). La construcción no requiere ajustar el acoplamiento al valor de $q$.

## 7. Masas a cada lado y alcance

A tiempo cero posterior la diferencia continua vale $-2M_-(1)$ en $-1$, cero en el origen y $2M_+(1)$ en uno. Las masas normalizadas de $(-n,0]$ y $(0,n]$ son incrementos de la diferencia de los dos perfiles discretos en esos nodos. El primer intervalo incluye el sitio muestreado en la ley espacial. La cota (2) las controla en todas las normas fijas. En la referencia explícita variar $z$ hasta cero con los mismos cuatro brownianos cambia cada componente en $v$ en a lo sumo $3z|v|$. Si se obtuvo la pareja por desintegración, se puede adjuntar la cuaterna por su ley condicional dada la pareja. En un recuadro de radio $B$ el error adicional es $\le6Bz$. Por reflexión e independencia se obtienen las dos copias independientes de $2|V_0|$ con $V_0$ normal estándar. Esta última comparación al bajar $z$ corresponde a perfiles y masas. Por sí sola la norma uniforme de perfiles no controla sus soportes.

Cotejé el 14 de diciembre de 2026 el [tomo IX de densidad fija, cap. 197 §§2–3](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y la [revisión de IX, §§5 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorable bajo sus hipótesis. La restricción previa a presencia se aplica aquí mediante [241]. La ponderación de las excepciones y el acoplamiento por celdas se justifican con las cotas relativas del eje. No se importa una constante uniforme de curvatura interior, ni se usa la ley por punto de [240] en lugar de la ley por unidad.
