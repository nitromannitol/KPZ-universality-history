# Revisión adversarial de [208] · Forma dual y curvatura media

**14 de diciembre de 2026. Dictamen favorable.** Revisé [208](208_forma_dual_y_curvatura_media.md), SHA-256 e6d08132f68154dd058654a5e9b66403ac9d74cde3378c6fdd624d1b34216bd7. Se deducen (1)–(7) de los insumos del eje. La interpretación como medias de derivadas usa adicionalmente el teorema interior del tomo III de densidad fija. No encontré circularidad ni una pérdida de potencia sin contabilizar. Conviene precisar las versiones en las puntas y el sentido de la uniformidad en (2). Doy también el argumento si se quiere colocar el supremo en direcciones dentro de la esperanza.

## 1. Convenciones y primera convergencia

Cotejé el preámbulo del [tomo II de densidad fija](../../avances/objetivo_2/manuscrito_paisaje.md), líneas 34–60, versión 08402d919997f285, y el del [tomo III](../../avances/objetivo_2/manuscrito_forma.md), versión 1c082de9ff1a19bb. Coinciden los relojes ordinarios independientes de tasa uno, el premio de la fila de llegada, los $n=k-1$ avances, el valor $-\infty$ sin conexión, el piso cero de $H^+$ antes de centrar y el signo $+rn$ al partir de $-n$ con dato $h_i=-ri$. El máximo afín usa $H$ crudo. Usar $H^+$ dentro de ese máximo lo haría infinito para $r>0$.

**Precisión de versiones.** [59, §1](59_transferencia_osbd.md) usa $[s,t)$, las visitas de [56, §1](56_forma_de_visitas.md) usan $[s,t]$ y los tomos superiores II, cap. 43, línea 1957, y III, cap. 85, línea 3298, especifican $(s,t]$. En [208] todos los cortes temporales usados para comparar premios son deterministas. Casi seguramente no hay marcas en ellos, simultáneamente sobre las filas y sobre los tiempos de cada sucesión fijada. Así las versiones coinciden para las identificaciones presentes. La igualdad en todo tiempo elegido por los relojes requeriría conservar el lado del corte.

Desde la semilla en cero, o bien se recoge alguna marca en cero y se visitan las $n+1$ filas, o bien la primera marca cobrada está en la fila uno y se visitan las últimas $n$. Ambas clases son admisibles por [59, §2]. Con el convenio anterior el máximo de los dos valores de visitas es exactamente $H$ para $n\ge1$. Si $T\to\infty$, $n/T\to c\in(0,1)$ y $q=n,n+1$, se tiene $T/q\to1/c>1$ y $q/T\to c$. Por [56, (2)] el valor truncado de cada clase dividido por $T$ converge en primera media a $c g(1/c)$. La misma conclusión vale para su máximo, sin independencia. Sigue siendo válida tras traslaciones deterministas.

La perspectiva de $g$ es cóncava, combinando los argumentos $1/c,1/d$ con pesos proporcionales a $\theta c,(1-\theta)d$. Por [56] vale $g\ge\ell$ y $g$ es no decreciente y finita. Esto da $G\ge1$ y límite lateral finito en uno. En cero la expansión de [161, (1)] da el valor uno. No se afirma convergencia de la semilla a lo largo de la frontera de accesibilidad.

## 2. Convergencia afín e integrabilidad

En la lectura hacia atrás, pasar en la primera oportunidad deja el máximo tiempo restante al alcanzar cada fila. Las esperas al cambiar de fila tienen ley exponencial de media uno y son independientes porque cada una usa un reloj nuevo. Así $D_T$ es Poisson de media $T$, se pueden realizar todos los avances entre cero y $D_T$ y $W_T(r)$ es finito y no negativo. Para la minoración se fija una dirección interior que aproxime el supremo. La probabilidad de falta de acceso tiende a cero pues $H^+/T$ converge a un valor positivo.

En la mayoración, por cada par de la malla con $m-n\le\delta T+1$, falla la conexión previa con probabilidad a lo sumo $2^{\delta T+1}e^{-2\delta T}$ por la exponencial de parámetro $1/2$. La unión para $\delta$ fijo cuesta $O_\delta(T)$ ensayos. El tramo añadido cobra un premio no negativo, y cambiar $rn$ por $rm$ cuesta a lo sumo $|r|(\delta T+1)$. Cada dirección ancla converge a $j\delta/(1+4\delta)$, estrictamente interior porque $j\delta\le1+2\delta$. Se puede mayorar el premio ampliado por su versión con piso. Aplicar la primera convergencia en la lista finita da exactamente la cota de §1 y permite después enviar $\delta$ a cero.

En $m+1$ filas hay $\binom{2m}{m}$ palabras débiles de longitud $m$. Para cada una, incluso con repeticiones de fila, el número esperado de realizaciones de marcas distintas en tiempos estrictamente ordenados es $T^m/m!$. La unión es incondicional, sin fijar $D_T$. Añadir la cola de $D_T$ da una cola exponencial en $m$ para $W_T(r)>(1+|r|)m$ si $m\ge AT$ con $A>8\mathrm e$. Esto da integrabilidad uniforme tras dividir por $T$. En un compacto de pendientes, una malla finita de paso $\epsilon$ y las constantes de Lipschitz $D_T/T$ y uno permiten incluso poner el supremo dentro de la esperanza, con costo adicional $\le2\epsilon$ en media.

## 3. Alcance local uniforme en dirección

Por continuidad y extracción resulta directamente, para $K\Subset(0,1)$,
$$
   \sup_{n/T\in K}\mathbb E\left|H^+(T,n)/T-G(n/T)\right|
                         \longrightarrow0 .
$$
La extracción de índices deterministas por sí sola no justifica intercambiar supremo y esperanza. Para la lectura más fuerte de (2) se puede añadir la siguiente verificación.

Encerramos $K$ en $[a,b]\subset(0,1)$ y tomamos $\delta>0$ pequeño frente a $a$ y $1-b$. Rodeamos cada $n$ de la banda por $m_-\le n\le m_+$ en la malla $\lfloor j\delta T\rfloor$, con distancias $\le\delta T+1$. Simultáneamente para todos ellos se tiene acceso de $m_-$ a $n$ en la losa final de longitud $4\delta T$ anterior a $T$ y de $n$ a $m_+$ en la posterior de igual longitud, salvo fallo $O(T e^{-c\delta T})$ por la cota anterior. Por composición de los premios crudos y aplicación posterior del piso,
$$
 H^+((1-4\delta)T,m_-)\le H^+(T,n)
                 \le H^+((1+4\delta)T,m_+).
$$
Las direcciones de la lista de anclas están en un compacto interior común. Al dividir por $T$ y usar (2) para esa lista, el supremo de errores es a lo sumo $o_{\mathbb P}(1)+O_K(\delta)+O_K(\omega_G(C_K\delta))$ con el módulo de continuidad en dicho compacto. Se envía $\delta$ a cero. La misma cuenta de palabras en las filas $0,\ldots,m$ controla $\max_{n\le bT}H^+(T,n)\ge m$ para $m\ge AT$ y permite pasar a primera media. Los usos efectivos del resto de [208] sólo necesitan la primera lectura.

## 4. Dualidad y potencias

Si $A$ es una superpendiente de $G$ en $c$, dividir $G(d)\le G(c)+A(d-c)$ por $d$ da la superpendiente $b=G(c)-cA$ de $g$ en $1/c$. Es la inversa exacta de (3). Así $r=-A$ realiza el mínimo, $v(r)=b$ y $c$ es subgradiente de $v$ allí. Para $r=-m$ muy negativo la prolongación a $[0,1]$ tiene valor $<1$ en uno, mientras $G(c)-mc>1$ para $c>0$ suficientemente pequeño según $m$. La acotación de $G$ excluye todo intervalo $[\varepsilon,1]$ para $m$ grande. Esto vale para todos los maximizadores.

En [161, §1](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) el defecto por fila es $\kappa/\ell-b_P/\ell^{3/2}+c_{\rm fis}/\ell^2$ hasta $O_\epsilon(\ell^{-21/10+\epsilon})$, con el signo de [148, (1)](148_tercer_coeficiente_fisico_y_campo.md). Para obtener $G$ se resta ese defecto y se multiplica por $c$, dando el exponente $31/10$. El $v$ usado en [114, §1] para ese defecto es distinto de la velocidad afín de [208]. [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md) da $b_\ell=1+\sqrt c+\kappa c^2+O_\epsilon(c^{5/2-\epsilon})$ para todo apoyo. Entonces $r(c)=(b_\ell-G(c))/c$ da el signo y el factor $2\kappa$ de (4).

En $x=\sqrt{c_m}$ resulta $mx=1-2\kappa x^3+O_\eta(x^{4-2\eta})$. Con $0<2\eta<\min(1,\epsilon)$ se obtiene primero $x\sim m^{-1}$, luego $x=m^{-1}+O(m^{-4})$ y al sustituir $x=m^{-1}-2\kappa m^{-4}+O_\epsilon(m^{-5+\epsilon})$. Su cuadrado da el coeficiente $-4\kappa$. El error de evaluar $x^4,x^5,x^6$ en $1/m$ es respectivamente $O(m^{-7}),O(m^{-8}),O(m^{-9})$. También $m(x-m^{-1})^2=O(m^{-7})$. El resto de la forma en $x$ es $O_\eta(x^{31/5-2\eta})$, suficiente para (5).

## 5. Secantes, medias y dependencias

La aplicación de [64, (2)](64_curvatura_de_la_forma.md) usa $L=1/\max(c,d)\asymp1/\delta$ y $H=P$ fijo. Multiplicar por $d$ transforma el término aditivo en $O_P(\delta^{1/2+2P})$ antes del factor $\delta^\gamma$. El término principal es
$$
   \frac{(d-c)^2}{\sqrt c(\sqrt d+\sqrt c)^2}
                   \ge \frac14\delta^{1/2+2P}
       \quad\text{si }|d-c|\ge\delta^{1+P}.
$$
Al sumar con el par invertido los principales dan $(d-c)^2/[\sqrt{cd}(\sqrt c+\sqrt d)]$. El signo de $r(d)-r(c)$ es el de $d-c$ en el rango, y el defecto dual anclado en $r(c)$ es efectivamente $D(d,c)$. Se obtienen las dos fórmulas de (7), con error relativo uniforme en los apoyos y en ambas orientaciones.

El tomo III superior define su forma como $\min_r(v(r)-cr)$ y su velocidad por la media normalizada de $W_T$. Son exactamente $G$ y $v$ por (2)–(3). Cotejé los capítulos 55, 60, 102 y 103 §1 con los [dictámenes de forma](../../avances/objetivo_2/forma/revision.md), versión 02cb90f8783215c3, §§3, 8, 35–39. El capítulo 76 menciona [167]–[168] del eje como comparación metodológica y prueba su estimación con dos bandas disjuntas. El capítulo 102 usa el perfil del 101 y los radios del 85 antes de aplicar (CU) en 103. No encontré dependencia de [208]. Tomé esos teoremas interiores revisados como entradas, sin atribuir a sus constantes uniformidad en el eje.

Se tiene $r=-G'$, $v'(r(c))=c$ y por inversión $-G''=1/v''(r(c))$. Derivar $g(\ell)=\ell G(1/\ell)$ da $g''(\ell)=c^3G''(c)$. Por integración, $(d-c)/(r(d)-r(c))$ es la media de $v''$ en la variable pendiente y la inversa es la media de $-G''$ en la variable dirección. Para $c^{1+A}\le d-c\le c^{1+B}$ y $A>B>0$, $d/c=1+O(c^B)$ y $d^{1+P}=o(c^{1+A})$ si $P>A$. Esto da los dos errores relativos de §4. Las tasas proceden enteramente de (6). Al fijar $c$ y enviar $d$ a $c$, la tolerancia aditiva impide la interpretación puntual de esas tasas. Tampoco se obtiene una escala para la susceptibilidad.
