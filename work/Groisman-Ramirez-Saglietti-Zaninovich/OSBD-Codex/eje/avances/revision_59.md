# Revisión adversarial de [59] · transferencia a OSBD

**13 de diciembre de 2026. Dictamen favorable** a [59, (1)–(8)](59_transferencia_osbd.md), SHA-256 ee11e302642973a4889104e38d46cb483728e58c85d42e7a398b3b6910a1c5d6. No encontré una implicación inválida. La orientación de la marca, la fila adicional y el término lineal del centro son correctos. Es importante conservar la distinción entre la altura en $t$ y su límite izquierdo en la aplicación puntual. En §6 explicito esa igualdad casi segura a tiempo determinista y la convención para puntos no admisibles.

Para la transferencia tomo como entradas [57, (1)–(2)](57_centro_de_forma.md), [58, (2)–(3)](58_campo_de_visitas.md) y la comparación determinista de centros [43, (4)](43_consistencia_de_centros.md) bajo [55, §1, parte 2](55_comparacion_en_ley.md). La construcción de la forma procede de [56, (1)–(2)](56_forma_de_visitas.md). Los dictámenes de [57](revision_57.md) y [58](revision_58.md) cubren esas dos entradas por separado. Los §§7–9 siguientes aportan consecuencias adicionales para su propia revisión.

## 1. Identidad determinista con los sufijos

Cotejé [M, §§2.1, 2.4, 14.2](../notas/osbd_revised.md) con la [fuente TeX de M](../tex/osbd_revised.tex), en particular (2.1)–(2.5), (2.12) y la definición de $B_Q^G$ antes del Corolario 14.4. La columna de la marca es la de **llegada**. Se toman las columnas $i,\ldots,j$, se reinicia inmediatamente antes de $u$ y se observa inmediatamente antes de $v$, usando $[u,v)$. La primera llegada desde $p$ a $p+1$ puede ser en $u$. Las siguientes son estrictamente posteriores. No se usa una reflexión en ventanas elegidas por los relojes.

Para el intervalo semiabierto $J=[u,v)$ escribo $C_J(d)$ para el máximo con visita obligatoria a cada una de las $d$ últimas columnas, en orden y con tiempos estrictamente crecientes. Uso $C_J(0)=0$ y $-\infty$ en inviabilidad si $d>0$. Entonces, con $M=j-i+1$, valen las identidades
$$
 \begin{split}
 B^{G,{\rm raw}}
   &=\max_{i\le p\le j}\left\{G(p-i+1)
                    +\max(C_J(j-p+1),C_J(j-p))\right\},\\
 B^{S,{\rm raw}}&=\max(C_J(M),C_J(M-1)),\\
 B^{F,{\rm raw}}&=\max_{0\le d\le M} C_J(d).
 \end{split}                                                    \tag{R1}
$$

En efecto, una trayectoria iniciada en $p$ puede recoger o no alguna marca en $p$, pero debe tomar al menos una marca en cada columna desde $p+1$ hasta $j$. La lista que recoge es por tanto una de las dos clases de (R1). Recíprocamente, en una cadena de cualquiera de esas clases se toma como llegada a cada columna posterior a $p$ la primera marca de esa columna en la cadena. Se completan las marcas no listadas durante cada permanencia, lo cual sólo puede aumentar el valor. Esto comprueba (R1) también en la convención de [M, (2.12)], que cuenta todas las marcas durante las permanencias. La opción de dejar pasar una marca en la recursión de [59, §2] es redundante porque el valor anterior de la propia columna ya está dominado por el actualizado. Se obtiene el mismo máximo. Para $p=j$ está incluida la cadena vacía y para $i=j$ se recupera la cuenta de la única columna.

Por ejemplo, en dos columnas con una sola marca en la segunda justamente en $u$, la semilla vale uno mientras $C_J(2)=-\infty$. Si sólo hay una marca en la segunda en $v$ la semilla vale $-\infty$. Estos casos impiden tanto exigir una primera visita en $i$ como incluir la marca de $v$ en la caja original. El encierro de [59, (4)] conserva ambas convenciones. Vale a la vez para todos los intervalos y perfiles en la realización localmente finita sin coincidencias entre columnas. Basta intersectar los sucesos habituales de regularidad en ventanas enteras acotadas y conjuntos finitos de columnas.

**Control finito.** Enumeré las 25 388 palabras de longitud cero a siete sobre una a cuatro columnas. Para cada una calculé los $C_J(d)$ examinando todas las subsucesiones y, por separado, apliqué las actualizaciones de [M, (2.1)] para primera entrada cero y el resto en $\{-\infty,-1/2,0\}$. Hubo acuerdo con (R1) en los 620 108 pares de palabra y perfil. En 4676 palabras la semilla difería del máximo con visitas a todas las columnas. Para longitudes al menos dos, usando la palabra completa como exterior, el recorte de las dos letras extremas como interior y las cuatro opciones de inclusión de las letras extremas en la caja, el encierro se cumplió en las 101 496 pruebas. La justificación para longitudes arbitrarias es (R1).

## 2. Redondeos y escala del centro

En un compacto no vacío $\mathcal C\subset U$ hay $\gamma=\min_{\mathcal C}(t-s)>0$ y las cuatro coordenadas están acotadas. Se verifica $\tau/T=O(K^{-1/3})$, luego $v-u\asymp_{\mathcal C}K\ell$ y $M\asymp_{\mathcal C}K$ uniformemente. Las inclusiones de [59, §2] valen incluso en extremos de malla, pues $u^+>u$ y $v^-<v$. Para evaluar la caja interior semiabierta con el mismo lado inferior de (4) basta que $v^-$ no sea marca, hecho simultáneo en la malla determinista numerable de cada índice. Hay una variante que cubre incluso las selecciones de redondeos con los relojes. Toda caja cuyas puntas difieran a lo sumo uno de $u,v$, con cualquiera de las convenciones de inclusión, está entre los intervalos cerrados $[u+2,v-2]$ y $[u-2,v+2]$. Basta usar esos dos intervalos para los pesos de visitas de (4). Los cálculos siguientes admiten estos cambios. No se necesita cota sobre el número de marcas por celda ni retirar una visita al recortar.

Sean $H=t-s$, $e_M=M-KH=1+\{Ks\}-\{Kt\}\in(0,2)$, $V=v-u$ y $V'=v'-u'$. Usando $c_\ell=g(\ell)-\ell b_\ell$ se tiene exactamente
$$
 c_\ell(M-h)+b_\ell V'-\chi(z)
               =-c_\ell h+c_\ell e_M+b_\ell(V'-V).
$$
El último error es $O(1)$ y el anterior $O(\sqrt\ell)$ por [57, (2)]. En unidades de $s_K=\sqrt\ell\,K^{1/3}$ su suma es $O(K^{-1/3})$. Esto da (5) y explica por qué la fila adicional cuesta la ordenada al origen de la recta de apoyo. La duración no recibe un incremento de $\ell$ al cambiar el número de columnas.

Las escalas de [M, (14.5)–(14.6)] y [26, (3)](26_campo_6_7.md) son $\tau=w_K\beta^{1/3}$, $\sigma=s_K\beta^{2/3}$ con $w_K=2\ell K^{2/3}$ y $\beta=1+\ell^{-1/2}$. Cumplen las dos equivalencias requeridas. En el centro de [59] se conserva la pendiente $b_\ell$ multiplicada por la **escala efectiva** $\tau$. El mero equivalente de una pendiente o del desplazamiento físico no justificaría sustituir su producto en el centro.

## 3. Omisiones pequeñas y acoplamiento

Para $0\le h\le\sqrt K$ entero se tiene $d=M-h>0$ finalmente y $l=j-d=i-1+h$. Las filas $(l,j]$ de [58, (1)] son exactamente $i+h,\ldots,j$. Elegir los tiempos del paisaje $(l+1/2)/K$ y $(j+1/2)/K$ devuelve $l,j$ por parte entera, también para índices negativos y $K$ real. Con las coordenadas espaciales de [59, §3] los tiempos físicos son exactamente $u',v'$. Por ejemplo el desplazamiento de la primera coordenada respecto de $x$ es
$$
 \left(\tau/w_K-1\right)x+
      (\{Ks\}+1-h)\ell/w_K+(u'-u)/w_K.
$$
Se usa $\ell/w_K=1/(2K^{2/3})$. El segundo extremo tiene la misma estimación sin el término $1-h$. Los errores de las coordenadas de tiempo son $O((1+h)/K)$. El desplazamiento total es $o(1)$ uniformemente en la lista entera y en las puntas, así que se trabaja en una sola ampliación compacta $\mathcal C'\subset U$.

La convergencia simultánea de [58, (2)] y el módulo de continuidad del paisaje en $\mathcal C'$ dan (6) al aplicar la identidad del §2. En particular no se une una cota puntual sobre los posibles $h$. Como $c_\ell>0$, el máximo de estos sufijos tiene cota superior $\mathcal L(z)+o_{\mathbb P}(1)$ después del centrado y la división por $s_K$. El de $h=0$ en el intervalo inferior alcanza la cota en el límite. Se mantiene el divisor $s_K$ hasta terminar el encierro, pues el término $c_\ell h/s_K$ de una rama particular puede divergir.

## 4. La comparación de las dos rectas de apoyo

Para (7) se fijan $d\asymp K$, $\mu\asymp\ell$, el bloque de filas y $u_0$ antes del ensayo. En este apartado las escalas propias son $s_d(\mu)=\sqrt\mu\,d^{1/3}$ y $w_d(\mu)=2\mu d^{2/3}$. Sus cocientes con $s_K,w_K$ están en compactos de $(0,\infty)$. Para $\theta=V'/d$ y $z_0=(V'-d\mu)/w_d(\mu)$ se tiene
$$
            |z_0|\le C',\qquad
            \theta/\mu=1+2z_0d^{-1/3}.
$$
En particular $\theta>1$ finalmente. Usamos [57, (1)] con parámetro de crecimiento $\mu$ **común a las dos pendientes** $\mu,\theta$, ambas en $[0.95\mu,1.05\mu]$ para $d$ grande. Basta aumentar el grado fijo para que $d\le\mu^{\nu+1}$, puesto que $\mu\asymp\ell$ y $d\le C\ell^\nu$. Los umbrales $m_0$ y los errores $\widetilde e_d$ se toman con ese mismo parámetro.

Para una pendiente de apoyo determinista $b_\mu$ en $\mu$ resulta
$$
 \begin{split}
 &\frac{d g(\mu)+b_\mu(V'-d\mu)-d g(\theta)}{s_d(\mu)}\\
 &\qquad=\frac{4z_0^2}{(1+\sqrt{\theta/\mu})^2}
                  +O\!\left(\sqrt{\widetilde e_d}(1+|z_0|)^2\right).
 \end{split}                                                     \tag{R2}
$$
En efecto las dos correcciones del valor en [57, (1)] cuestan $O(\widetilde e_d)$ y la de la pendiente $O(\sqrt{\widetilde e_d}|z_0|)$ en esas unidades. La diferencia que queda es $\mathcal Z_{d,\mu}(V')-\mathcal Z_{d,\theta}(V')$, con signo opuesto al de [43, (4)]. Para $d<m_0(\mu)$ los dos centros son las tangentes de la referencia por la extensión de [57, §1], y el término explícito de (R2) es exacto para esa diferencia. No se usa regularidad diferencial de $g$. El lado izquierdo es no negativo por concavidad y acotado por una constante por (R2). La otra desigualdad de (8) es simplemente
$$
 d g(\theta)\le d g(\ell)+d b_\ell(\theta-\ell)
                         =c_\ell d+b_\ell V'.
$$
Esta segunda comparación puede abarcar razones $\mu/\ell$ alejadas de uno. Sólo la primera necesita el cambio de carta local.

Las coordenadas $(u'-u_0)/w_d(\mu)$ y $(v'-u_0-d\mu)/w_d(\mu)$ caben juntas en un intervalo fijo. Por estacionariedad desde $u_0$ y [58, (3)] el supremo del módulo del peso con piso, centrado en la primera recta de (8) y dividido por $s_d(\mu)$, tiene momentos uniformes. El peso crudo es a lo sumo el del piso incluso en inviabilidad. Por (8) el supremo de la parte positiva de (7) se acota por esa norma multiplicada por $s_d(\mu)/s_K$ más una constante. Esto prueba (7), incluidos los casos $d\to\infty$ con crecimiento inferior a cualquier potencia de $\ell$. El signo positivo es esencial para pasar del piso al crudo.

## 5. Omisiones grandes y elección según los relojes

Con $L=\ell^{1/4}$, en la ventana ampliada se usan $O_{\mathcal C}(K)$ filas y longitud temporal $O_{\mathcal C}(K\ell)$, pues $KL=o(K\ell)$. Una unión sobre intervalos de arranque entero y longitud $L/2$ da costo $O_{\mathcal C}(K^2\ell e^{-L/2})=o(1)$. Para $L>4$ cada intervalo de longitud $L$ contiene estrictamente uno de los ensayados, ampliando el borde determinista si se necesita. La garantía se obtiene simultáneamente antes de elegir el sufijo.

Para $h>\sqrt K$, $r=\lfloor h/2\rfloor$ y $d=M-h+r$ tenemos $(M-1)/2\le d\le M$. Las $r$ filas añadidas son $i+h-r,\ldots,i+h-1$. Se recorre una por intervalo consecutivo de longitud $L$ desde $u^--rL$, con la última marca estrictamente anterior a $u^-$. Si el sufijo es viable, la concatenación gana incluso $r$ marcas. Para $h=M$ sólo se usan las añadidas, con lo que el valor cero del sufijo vacío también queda cubierto. La desigualdad para el sufijo inviable es inmediata.

En cada terna determinista de enteros $i,j,h$, la banda, $u_0=i\ell-rL$ y $\mu=(M\ell+rL)/d$ son fijos. Se tiene $\ell\le\mu\le C\ell$ y $u_0+d\mu=(j+1)\ell$. Los errores de las puntas respecto de los dos orígenes son
$$
    \{Ks\}\ell+\tau x+(u^--u),\qquad
    (\{Kt\}-1)\ell+\tau y+(v^+-v).
$$
El término $rL$, que podría ser grande en unidades de $w_K$, se ha cancelado exactamente. La prueba de (7) cubre por tanto todas las puntas de la terna en una sola ventana. Las $O_{\mathcal C}(K^3)$ ternas se unen con costo $O(K^{3-q/12})$ al nivel $K^{1/12}$, suficiente con $q>48$. No se supone independencia de los ensayos ni se condiciona en la posición ganadora.

En el acierto, la cota tras restar $\chi$ y dividir por $s_K$ es a lo sumo
$$
   \frac{-c_\ell(h-r)+b_\ell rL}{s_K}
                  +O_{\mathcal C}(K^{-1/3})+K^{1/12}
      \le -c K^{1/6}+O_{\mathcal C}(K^{-1/3})+K^{1/12}
$$
para $K,\ell$ grandes. Se usa $h-r\ge h/2$, $r\le h/2$, $b_\ell\le2$ y $c_\ell\sim\sqrt\ell$. La pérdida diverge uniformemente y el paisaje tiene norma finita en $\mathcal C$ casi seguramente. Esto excluye todas esas ramas frente a la cota inferior de §3.

## 6. Uniformidad, interpolación y una sola altura

Los dos extremos de (4) producen el mismo límite en el acoplamiento de [58] con todos los relojes del índice en su ley original. Por (R1) y monotonía el supremo del error sobre perfiles es el mayor de los errores para $S,F$, aun permitiendo un perfil distinto en cada caja. El encierro prueba la finitud común con probabilidad tendiente a uno. Al cambiar al divisor $\sigma$ se multiplica la cota del error por $s_K/\sigma$ y se agrega $|s_K/\sigma-1|\|\mathcal L\|_{\mathcal C}=o_{\mathbb P}(1)$. No se está deduciendo la convergencia de una evolución conjunta desde datos macroscópicos generales.

Para dejar la topología del manuscrito sin ambigüedades conviene escribir, como en [M, §14.2] y [58, §5], que el campo crudo vale $-\infty$ en argumentos físicos no ordenados o no admisibles. Los vértices no finitos, no admisibles o exteriores a $U$ reciben cero al construir la interpolación en una malla determinista de $\mathbb R^4$. La finitud para cada $n$ sobre un compacto fijo se pide sólo en un evento de probabilidad tendiente a uno. No se presupone viabilidad eventual casi segura.

Los dos extremos son conjuntamente borelianos en parámetros y configuraciones por la recursión finita en ventanas acotadas. Los supremos de sus discrepancias con el paisaje en un compacto son medibles en la compleción, por proyección sobre el espacio de relojes y la función continua. Estas observaciones alcanzan para (2) sin equipar a los campos discontinuos con una ley boreliana en norma uniforme. Para las interpolaciones sea $E_n$ el supremo de los dos errores extremos en una ampliación compacta fija $\mathcal C'$ y $a_n$ la diagonal de una celda. En la finitud común, para toda elección en los vértices, el error de la interpolación respecto del paisaje sobre $\mathcal C$ es a lo sumo
$$
 E_n+\omega_{\mathcal L,\mathcal C'}(a_n).
$$
Para la discrepancia con el campo crudo elegido se paga a lo sumo otro $E_n$. Son cotas simultáneas por variables medibles. Fuera de ese evento no se necesita el orden después del reemplazo por cero.

El agotamiento $[-m,m]^4\cap\{t-s\ge1/m\}$ da convergencia en la métrica local de $C(U)$ para las interpolaciones de la semilla. Para elecciones medibles que usen información adicional, la discrepancia en la ley original con la interpolación de la semilla está acotada sobre el acierto por la máxima diferencia de los dos extremos en los vértices del compacto ampliado. Ésta tiende a cero en probabilidad por la ley conjunta de los relojes preservada en el acoplamiento. Así se obtiene la convergencia débil afirmada aun si la información extra no se acopló.

Para la altura puntual se toma $K=k$, $T=t$, $\ell=t/k$, $\tau=w_K$ y $\sigma=s_K$. Las puntas propuestas se traducen en $(0,0)$ y $(t,k-1)$, exactamente $k$ columnas. El centro y la escala satisfacen
$$
 \chi=(k-1)g(\ell)+b_\ell\ell=k g(\ell)-c_\ell,\qquad
 s_K=\sqrt t\,k^{-1/6},\qquad c_\ell/s_K=O(k^{-1/3}).
$$
Tras trasladar columnas, la salida de la caja es $h_G(t-,k)$. En tiempo determinista $t$ coincide con $h_G(t,k)$ casi seguramente y simultáneamente en los perfiles por ausencia de marca en $t$, como en [M, (2.11)]. También se podría usar el encierro del §2 para la observación terminal inclusiva. Las coordenadas del paisaje tienden a $(0,0;0,1)$ en un compacto interior y [M, (14.1)–(14.2)] da la ley $\mathrm{TW}_{\rm GUE}$ en la normalización de [58]. La semilla puede ser $-\infty$ en inviabilidad. Es lícito usar valores extendidos o sustituir allí la altura por un valor finito medible para la convergencia débil. La diferencia $F-S$ normalizada se anula en probabilidad en la ley gráfica por la convergencia conjunta a la misma variable.

Por último $\log K/\log\ell\to a/(1-a)$ si $K=T^{a+o(1)}$ con $0<a<1$, y análogamente para $k,t$. El grado polinómico necesario se fija por encima de ese cociente límite. No se reclama uniformidad cuando $a$ se aproxima a uno con el índice.

## 7. Consecuencia para los sufijos que pueden competir

En cada compacto y para cualquier $\varepsilon>0$, con probabilidad tendiente a uno **ninguna** rama que omita $h\ge\varepsilon K^{1/3}$ columnas puede quedar a distancia $o(s_K)$ de la altura óptima de ningún perfil admitido. En efecto para $h\le\sqrt K$ la cota superior de (6) deja una brecha de al menos $\varepsilon c_\ell/\sqrt\ell-o_{\mathbb P}(1)$ en unidades de $s_K$ respecto del lado inferior de (4). Las ramas mayores se tratan en §5. El aporte inicial de una rama es siempre no positivo. Así, para cualquier tolerancia determinista $\eta_K s_K$ con $\eta_K\to0$, el máximo de $h/K^{1/3}$ sobre las cadenas a esa tolerancia, los reinicios del compacto y los perfiles tiende a cero en probabilidad, entendiendo la afirmación mediante los mismos eventos simultáneos de comparación. Esto no implica que la semilla use necesariamente una marca en su primera columna.

## 8. Identificación adicional con la forma física del plano

La identidad de sufijos permite relacionar el centro de [59] con la forma $\gamma$ definida en [D, §§1–2](../notas/OSBD_despues_de_3_4.md), sin invocar sus estimaciones de fluctuación. Fijemos aquí una pendiente $\lambda>1$ y hagamos crecer primero $n$, con $M=n+1$ columnas y duración $n\lambda$. Afirmo que
$$
 \frac{h_F(n\lambda,n+1)}{n}
       \longrightarrow
   \Gamma(\lambda):=\sup_{0<x\le1} x\,g(\lambda/x)
             \qquad\text{en }L^1.                              \tag{R3}
$$
El supremo es finito por la cota lineal de [56, §2]. Para cada $x$ fijo una cota inferior se obtiene en (R1) tomando $d=\lfloor xM\rfloor$ filas finales, con valor cero en inviabilidad. Para $n$ grande su duración por fila tiende a $\lambda/x>1$. Los tiempos deterministas no son marcas casi seguramente y la ley de ese bloque es la de [56, (2)]. Así la parte negativa de la diferencia entre la altura dividida por $M$ y $\Gamma(\lambda)$ tiende a cero en media, tomando $x$ tan próximo al supremo como se desee.

Para la cota superior fijemos $J\ge1$ entero y alturas $D_j=\lceil jM/J\rceil$, $1\le j\le J$. Cada $d\in\{1,\ldots,M\}$ se redondea al primer $D_j\ge d$. Las $r=D_j-d\le M/J+1$ filas adicionales se pueden visitar antes de cero en $[-2M/J,0)$ salvo un fallo de probabilidad a lo sumo
$$
        2^r e^{-M/J}\le 2e^{-(1-\log 2)M/J}
$$
por la regla de primeras llegadas de [56, §2]. Para $r=0$ no hay fallo. Se hace la unión sobre los $M$ tamaños deterministas antes de escoger el ganador. Esta prueba usa la extensión de los relojes a tiempos negativos. Todas las cadenas del sufijo original quedan disponibles tras esas visitas. En el acierto el plano queda acotado superiormente por el máximo de los $J$ pesos con cero en inviabilidad de las últimas $D_j$ filas en $[-2M/J,n\lambda]$. La rama vacía también queda cubierta. El costo del fallo en la esperanza dividida por $M$ tiende a cero por Cauchy–Schwarz y el segundo momento uniforme del libre dividido por $M$ de [56, (3)].

Para $J$ fijo, por [56, (2)] cada peso dividido por $M$ converge en media a $x_jg((\lambda+2/J)/x_j)$ con $x_j=j/J$. Por finitud de la lista también converge su máximo. Para una pendiente de apoyo $b_\lambda$ de $g$, la concavidad sobre $[\lambda,\infty)$ da
$$
 x_jg((\lambda+2/J)/x_j)
       \le x_jg(\lambda/x_j)+2b_\lambda/J
       \le\Gamma(\lambda)+2b_\lambda/J .
$$
Haciendo crecer $J$ se obtiene la cota superior en media. Junto con la parte negativa ya controlada y $M/n\to1$ resulta (R3).

En particular si $c_\lambda=g(\lambda)-\lambda b_\lambda\ge0$ para alguna pendiente de apoyo,
$$
       x g(\lambda/x)\le g(\lambda)-(1-x)c_\lambda
                               \le g(\lambda)\qquad(0<x\le1).
$$
Tomar $x=1$ da la igualdad $\gamma(\lambda)=\Gamma(\lambda)=g(\lambda)$. Por [57, (2)] esto vale para toda $\lambda$ suficientemente grande.

Se puede justificar incluso la eventual positividad de $c_\lambda$ sin recurrir a [57]. En la cota de [56, (3)] a duración determinista $d\lambda$ hay a lo sumo $[\exp(1)(\lambda+1)]^d$ redondeos, usando $\binom{\lfloor d\lambda\rfloor+d}{d}$. Cada cuenta superior tiene media $\le d(\lambda+1)$. Tomar el logaritmo del momento exponencial del máximo con parámetro $a>0$ y usar Jensen da por [56, (2)]
$$
     g(\lambda)\le
     \frac{1+\log(\lambda+1)+(\lambda+1)(\exp(a)-1)}{a}.
$$
Con $a=\lambda^{-1/2}$ y $g(\lambda)\ge\lambda$ resulta $g(\lambda)/\lambda\to1$. Además $g(2)>2$ por la regla de primeras visitas en dos filas, recogiendo también todas las marcas de la primera fila entre la primera y la segunda llegada, de media uno como en la [revisión de 56, §4](revision_56.md). Por apoyo, $b_\lambda\le(g(\lambda)-g(2))/(\lambda-2)$ si $\lambda>2$, así que $c_\lambda\ge g(2)-2 b_\lambda$ queda separado de cero por abajo. La identificación permite expresar el centro de [59] mediante la forma física del plano en el régimen de interés. La demostración de (R3) no proporciona una tasa simultánea al crecer la pendiente y la altura, ni sustituye [57]–[58].

## 9. Variante con momentos tras poner cero en las alturas negativas

Esta variante requiere además la cota de momentos locales de las visitas con piso de la [revisión de 58, §6](revision_58.md). Sustituyamos $B^{G,{\rm raw}}$ por $\max(0,B^{G,{\rm raw}})$ **antes** de centrar, y llamemos $B_+^G$ al campo resultante. Entonces en el acoplamiento de [59, (2)] se tiene para cada $1\le p<\infty$
$$
 \left\|\sup_{z\in\mathcal C}\sup_{S\le G\le F}
                  |B_+^G(z)-\mathcal L(z)|\right\|_{L^p}\to0 .
$$
Basta trabajar con $s_K$. Donde la semilla es viable, su altura es no negativa. La viabilidad simultánea en el compacto tiene probabilidad tendiente a uno. Así ya se tiene convergencia en probabilidad. La parte negativa del campo centrado se controla mediante el lado inferior de (4) con piso cero. La parte positiva para $h\le\sqrt K$ se controla por los mismos pesos con piso cero del lado superior, descartando $-c_\ell h/s_K$. En ambos casos la norma de las visitas en el compacto ampliado de §3 tiene momentos de todo orden fijo por la entrada adicional, con el centro de [58]. El plano domina todas las alturas modificadas.

Para $h>\sqrt K$, en el evento de ausencia de huecos de §5, la unión de (7) al umbral $x+c K^{1/6}$ en lugar de $K^{1/12}$ acota por
$$
        C_q K^3(x+c K^{1/6})^{-q},\qquad x\ge0,
$$
la probabilidad de que alguna rama grande centrada y normalizada supere $x$ en dicho evento. Para un orden $m\ge1$ su integral contra $m x^{m-1}\,dx$ es $O(K^{3+(m-q)/6})$, que tiende a cero con $q>m+18$. En el fallo de huecos se domina el plano por la cuenta de todas las marcas de la ventana física y el centro por un polinomio en $\ell$. El fallo exponencial de §5 absorbe sus momentos por Cauchy–Schwarz. Quedan momentos uniformes de cualquier orden fijo para la norma de los campos modificados. También el límite los tiene por convergencia en probabilidad del campo de la semilla y Fatou a lo largo de una subsucesión. La integrabilidad uniforme da la conclusión. No se deducen momentos del valor original $-\infty$ en inviabilidad.
