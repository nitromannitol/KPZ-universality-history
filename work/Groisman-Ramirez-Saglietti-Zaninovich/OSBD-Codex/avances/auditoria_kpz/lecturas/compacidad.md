# Segunda lectura independiente de la compacidad y de la localización por prolongación

14 de diciembre de 2026, Santiago. La Parte I reconstruye OSBD desde los originales. La Parte II contrasta separadamente la alternativa del §5 de [la lectura de referencia](referencia.md). Al final figura el corte de fuentes. Los números de línea corresponden a los Markdown, contando los blancos.

**Dictamen.** Verificada la implicación cuantitativa de [G, 2650–2750](../../../notas/G/OSBD_RepQ_mejora_polinomica.md), [consecuencias, 34–53](../../objetivo_2/consecuencias.md) y [osbd, 13–33](../../objetivo_2/paisaje/osbd.md) en el régimen $B=T^{1/3}$. La conclusión aquí comprende ajuste, aproximación de los crudos, composición simultánea, traslaciones e independencia. Verificada también la alternativa de los cinco premios para ambas leyes, con el campo completo reescalado antes de tomar su sección unitaria. La identificación final de la ley y las pruebas de los insumos de §1 quedan fuera de este dictamen. En particular, declarar (CU) por sí sola no reemplaza la auditoría de esos insumos.

Hay una reducción útil para la prueba mínima. Los puentes inferiores **puntuales** y el exceso superior **lineal** bastan, junto a la geometría. Se puede prescindir aquí de los árboles de puentes, de los tubos de óptimas y de la regularidad del proceso con nacimiento obligatorio. La comparación espacial que se necesita es unilateral desde un único destino determinista, simultánea frente a todos sus vecinos. Para (Est) se puede evitar también invocar (Transporte).

## Parte I. Campo de OSBD

### 1. Hipótesis y orden de las implicaciones

Sea $K$ un compacto de pendientes, con ampliaciones compactas fijas dentro del intervalo abierto de trabajo. Se toman sucesiones deterministas $r=r_T\in K$, $c=v'(r)$, Poisson ordinario independiente en filas y con intervalos $(a,b]$. Los controles se entienden uniformes en esas pendientes. En particular no se elige una pendiente mirando los relojes. Usamos $B=T^{1/3}$, $R=T^{2/3}$, de modo que $R^2=TB$.

1. **Forma.** $v$ convexa diferenciable en el intervalo, $v'$ con secantes en $[\kappa,\Gamma]\subset(0,\infty)$ y velocidades interiores separadas de 0 y 1 en las ampliaciones. En $J$ imagen de una ampliación, $g(d)=v(z)-dz$ para $v'(z)=d$. Véanse A, 89–116, y F, 168–181. Por inversión e integración de $g'(d)=-z$,
   $$
   \frac{(d-v'(z))^2}{2\Gamma}\le v(z)-zd-g(d)
   \le\frac{(d-v'(z))^2}{2\kappa}.
   \tag{1}
   $$
   Aquí $z$ es cualquier pendiente en la ampliación y $d\in J$. También $v(z+h)-v(z)-hv'(z)$ queda entre $\kappa h^2/2$ y $\Gamma h^2/2$.
2. **Exceso lineal.** $W_w^j(z)=\max_i\{H(i,j)+z(j-i)\}$ en una losa de duración $w$. Basta
   $$
   \sup_{z,j}\mathbb E\exp\{w^{-1/3}(W_w^j(z)-wv(z))\}\le C
   \qquad(w\text{ grande}).
   \tag{2}
   $$
   Se deduce de $\Delta_b(z)\le Cb^3$ para $0<b\le b_0$ en la ampliación, [prueba_objetivo, 1187–1194](../../prueba_objetivo.md). En efecto, para $b>0$ se concatena hacia atrás el ganador de la última losa con un ganador libre de la anterior en la fila de corte elegida. Condicionando en la última losa, la ley del segundo valor es independiente de esa elección por traslación. El momento exponencial se supermultiplica y queda acotado por $\exp(wP(b,z))$ iterando a múltiplos de $w$ (B, 22–35). Tomar $b=w^{-1/3}$. No se usa coeficiente cúbico exacto ni minorante de presión.
3. **Puente.** Para todo $q\ge1$ finito, con $m/w$ en un compacto interior de $J$,
   $$
   \|(wg(m/w)-H^+(w,m))^+\|_q\le C_q w^{1/3}.
   \tag{3}
   $$
   Ésta es la especialización de [F, 183–205, (Pu)](../../../notas/F/OSBD_Bernstein_apertura.md), cuya demostración no se presume verificada aquí. Con presión cúbica en la ampliación se elige $M\ge1$ constante y $b=(Mw)^{-1/3}$ para $w$ grande, con margen fijo en velocidades. La falta de acceso se trata aparte. Para $m\ge0$ los primeros avances consecutivos requieren $m$ exponenciales independientes de tasa uno (A, 38–51 y 71). Su suma excede $w$ con probabilidad $\le C e^{-d w}$ en ese compacto.

Sólo estas tres entradas y las reglas del modelo intervienen en §§2–6. La primera parte de la ruta propuesta admite directamente (2)–(3) como hipótesis, sin deducir una de la otra. Para la normalización parabólica de §7 se añade $v\in C^2$, con Taylor uniforme en compactos, y $\chi$ continua positiva. Para §8 se añaden equilibrio, un momento espacial y (IB). Las referencias correspondientes se precisan allí.

### 2. Ventanas superiores en las dos orientaciones

Para losas deterministas usaremos indistintamente $Q=H$ y $Q_{a,b}(i,j)=H_{-b,-a}(-j,-i)$. El segundo núcleo tiene la misma ley puntual por desplazamiento y duración. No se supone igualdad en ley de los campos. Ambos tienen composición por máximo en los sitios de corte e inequación de cruce
$$
 Q(k,y)+Q(p,z)\ \ge\ Q(k,z)+Q(p,y)
 \qquad(k\le p,\ y\le z).
 \tag{4}
$$
En el original los caminos de extremos cruzados se encuentran por los saltos unitarios sin marcas simultáneas. Intercambiar las continuaciones conserva el premio total, asignando la marca de llegada al tramo que llega. La transposición con inversión de ambos órdenes preserva (4). En todas las composiciones se usa $-\infty$ en los pares inviables. La representación por trayectorias y la finitud de los conos están en A, 75–96. Hacia delante el mayor avance se obtiene usando la primera llegada posible en cada nueva fila.

Escribamos $W_w^j(z;Q)$ para el máximo libre asociado. En la orientación invertida, reflejando las listas de marcas, tenemos para los mismos relojes reflejados $H'$
$$
 W_w^j(z;Q)\le\max\{W_w^j(z;H'),\ W_w^{j-1}(z;H')+z\}.
 \tag{5}
$$
En efecto, para el premio de $-j$ a $-i$ con $i<j$, la primera marca cobrada está en $-j$ o $-j+1$. La lista invertida y reflejada visita todas las filas desde $i$ hasta $j$ o $j-1$. Es admisible para la semilla ordinaria, posiblemente cobrando marcas adicionales. Se añade $z$ en la segunda opción para compensar la unidad. Para $i=j$ basta el primer término, incluso sin marcas. Es la desigualdad que se necesita de [C, 1230–1244, (Rev)](../../../notas/C/OSBD_covarianzas_KPZ.md). Sólo se usa con tiempos deterministas. Así (2) vale para ambos $Q$. Por (3) desde el origen $j-\lfloor wv'(z)\rfloor$ y (1), el déficit de $W_w^j$ tiene norma $O_q(w^{1/3})$. En el fallo exponencial basta $W_w^j\ge0$.

Para un intervalo entero $I$ de diámetro $\le C_0 w^{2/3}$, vale
$$
 \left\|\left(\max_{j\in I}\{W_w^j(z;Q)-wv(z)\}\right)^+\right\|_q\le C_{q,C_0}w^{1/3}.
 \tag{6}
$$
Se prolonga el ganador de la ventana en una losa independiente de duración $w$ hasta un único sitio cercano al centro de $I$ más $wv'(z)$. Condicionado en el pasado en la orientación usada, la nueva porción centrada y con pendiente $z$ vale al menos $-Cw^{1/3}$ con probabilidad $\ge1/2$, por (1), (3) y acceso. La superación de $Lw^{1/3}$ en la ventana cuesta entonces a lo sumo dos veces la probabilidad de superar $(L-C)w^{1/3}$ en el sitio fijo prolongado, acotada por (2) a $2w$. Esto prueba (6) y es la parte necesaria de F, 418–427. En particular, para
$$
 U_w(i,j)=Q(i,j)+r(j-i)-wv(r)
$$
con $|j-i-cw|\le C_0 w^{2/3}$, la versión $U_w^+$ que usa $Q^+$ tiene $\|U_w^+(i,j)\|_q\le C_{q,C_0} w^{1/3}$. En la excepción sin acceso el valor de relleno centrado es $O(w)$.

### 3. Incrementos en vértices sin minorantes simultáneos

Todas las duraciones largas $w$ están entre $d_0T$ y $d_1T$ con $d_0>0$ fijo. El par base $(i,y)$ tiene $|y-i-cw|\le C R$. Sea $T^{-1/10}\le\delta\le\delta_0$, con $\delta_0$ pequeña. En la última porción fijamos
$$
 u=\delta T,\qquad h=\delta^{-3/4}R/T,\qquad
 uh=\delta^{1/4}R,\qquad M=uh^2=\delta^{-1/2}B.
$$
Tenemos $h\le T^{-31/120}$, $u\ge T^{9/10}$ y $w-u\asymp T$. Los cambios de pendiente quedan en la ampliación y todos los errores que siguen se acotan por $C_p\delta^p$ para cualquier $p>0$, aumentando los órdenes de momento. Las afirmaciones se hacen para un par base determinista por vez.

**Corte de candidatos altos.** Sea $b=\kappa/8$. Para $\epsilon>0$ suficientemente pequeño, salvo el error indicado, todo trayecto hasta $z$ con $|z-y|\le2\delta R$ cuyo premio centrado en la losa larga sea $\ge-\epsilon M$ tiene desplazamiento $m$ en el último tramo tal que
$$
 |m-cu|\le b uh. \tag{7}
$$
En efecto, con $e=\operatorname{sgn}(m-cu)$ y $0<\theta<1$ fijo pequeño, su premio centrado es a lo sumo
$$
 [W_{w-u}^{z-m}(r;Q)-(w-u)v(r)]
 +[W_u^z(r+e\theta h;Q)-uv(r+e\theta h)]
 +\tfrac12\Gamma\theta^2 M-\theta h |m-cu|.
 \tag{8}
$$
Son las dos porciones contiguas de los mismos relojes. Elegimos $\Gamma\theta/2\le b/4$. La segunda fluctuación es $\le\epsilon M$ en ambos signos por (6), pues $4\delta R\le4u^{2/3}$. Para $lR\le |m-cu|<(l+1)R$, la primera se acota por $\epsilon M+\theta h|m-cu|/4$ salvo error
$$
 C_{q,\epsilon,\theta}(\delta^{-1/2}+l\delta^{-3/4})^{-q}.
$$
Los sitios $z-m$ de esa corona caben en un número acotado de ventanas de diámetro $O(R)$, incluso para $l$ grande. La suma desde $l=0$ es $O_q(\delta^{q/2})$ para $q>1$. En la violación de (7), (8) queda $\le 2\epsilon M-\theta bM/2<-\epsilon M$. Esto prueba (7) con $\epsilon<\theta b/6$.

**Comparadores en el destino base.** Para $e=\pm1$ todo ganador de $W_u^y(r+eh;Q)$ tiene desplazamiento $m_e$ tal que
$$
 e(m_e-cu)\ge\kappa uh/4=2buh.
 \tag{9}
$$
En efecto $ehm_e\ge W_u^y(r+eh;Q)-W_u^y(r;Q)$. Restando $ehcu$, el incremento de centros es $\ge\kappa M/2$. Los errores son menores que $\kappa M/8$ por término con la probabilidad requerida, pues $u^{1/3}/M=\delta^{5/6}$. Además, por (6) y el minorante puntual en $y$,
$$
 \max_{|z-y|\le2\delta R}\big(W_u^z(r+eh;Q)-W_u^y(r+eh;Q)\big)
 \le C\delta^{1/4}B .
 \tag{10}
$$
La razón de escalas para esta última unión es $\delta^{1/12}$.

**Módulo unilateral.** El sitio $y$ es accesible y $U_w(i,y)\ge-\epsilon M$ con el mismo control del error por §2. Para acotar por arriba $U_w(i,z)-U_w(i,y)$ basta considerar los $z$ que mejoran $y$. Por (7) su ganador corta en $k=z-m$. Si $z>y$, el comparador de signo negativo hasta $y$ corta en $p=y-m_-\ge k$ por (9) y $2\delta R<buh$. Intercambiar según (4) da
$$
 U_w(i,z)-U_w(i,y)
 \le W_u^z(r-h;Q)-W_u^y(r-h;Q)+h(z-y).
$$
Si $z<y$, se usa el signo positivo con el orden invertido y costo $h(y-z)$. Por (10) y $h\delta R=\delta^{1/4}B$ se obtiene
$$
 \sup_{|z-y|\le2\delta R}\{U_w(i,z)-U_w(i,y)\}
 \le C\delta^{1/4} B. \tag{11}
$$
No se supuso un minorante para todos los vecinos. Para dos destinos deterministas, se aplican los dos sentidos de (11). El factor 2 admite la unidad del piso.

**Extender el tiempo.** Para el nuevo destino $y'=y+cu+O(1)$ a duración $w+u$, prolongar desde $y$ cuesta a lo sumo $C\delta^{1/4} B$ por (1), (3) y acceso. En el otro sentido el ganador largo hasta $y'$ supera $-\epsilon M$ por §2. Por (7) su corte a tiempo $w$ dista de $y$ a lo sumo $b\delta^{1/4}R+O(1)$. Aplicar (11) al tiempo anterior con paso $\delta'=C'\delta^{1/4}$, $C'\ge1$ suficientemente grande, y acotar la porción restante por $W_u^{y'}(r;Q)-uv(r)$ da un error $\le C\delta^{1/16}B$. Basta reducir el umbral de los pasos temporales para que $\delta'$ entre en el rango espacial y cuadruplicar el orden del error probabilístico. Para pasos mayores basta el momento puntual. El mismo argumento con $Q$ invertido cubre las dos coordenadas iniciales. Las filas reflejadas cambian en el desplazamiento prescrito con error acotado.

Así, para el campo $L_T$ en las coordenadas de G, 2666–2672, con $H^+$, y para vértices vecinos de paso $\delta$ en caja interior,
$$
 \|L_T(z)-L_T(z')\|_q\le C_q\delta^{1/16}.
 \tag{12}
$$
En las excepciones se aplica Hölder con el momento $2q$ puntual de §2 y probabilidad $O_p(\delta^p)$ con $p$ suficientemente grande. La comparación con valores aleatorios en el corte utilizó (11) para el supremo, nunca una cota puntual condicionada en un ganador.

### 4. Interpolación, acceso y tiempos reales

Trabajemos en una caja $|x|,|a|,|y|,|d|\le D$, $d-a\ge 1/D$, con dos engrosamientos interiores. Definir $i=\lfloor cTa+Rx\rfloor$, $j=\lfloor cTd+Ry\rfloor$ y
$$
 L_T(x,a;y,d)=B^{-1}\big[H^+_{Ta,Td}(i,j)+r(j-i)-T(d-a)v(r)\big].
$$
Tomar la interpolación multilineal $\widetilde L_T$ en la malla diádica más fina de paso $\delta_*=2^{-J}\in[T^{-1/10},2T^{-1/10})$. Fuera de $a<d$ se puede dar cero a los vértices para definir una extensión. Desde un nivel fijo suficientemente fino sólo se usan vértices interiores. Por (12), para el máximo $M_l$ de aristas del nivel $l\le J$ en la caja ampliada,
$$
 \|M_l\|_q\le C_{D,q} 2^{-l(1/16-4/q)}.
$$
Hay $O_D(2^{4l})$ aristas. Un vértice tiene un ancestro del nivel previo a distancia de a lo sumo cuatro aristas. Para puntos a distancia $\le 2^{-k}$ se unen los vértices de sus celdas a ancestros del nivel $k$, entre sí a un número acotado de aristas. Por convexidad de la interpolación el módulo cuesta $\le C\sum_{l=k}^J M_l$ si $k\le J$. Dentro de la escala final la cota Lipschitz es $C2^JM_J$, por tramos. De aquí, para $\alpha<1/16-4/q$ positiva, el supremo y la seminorma Hölder de exponente $\alpha$ tienen momentos de orden $q$ uniformes, sumando $2^{\alpha l}M_l$ y usando §2 en el primer nivel. Se obtiene ajuste en $C_{\rm loc}$ y momentos de todo orden de la norma local.

El acceso simultáneo en la caja falla con probabilidad $\le C_D e^{-d_DT}$. Acortar por dentro cada intervalo temporal a tiempos físicos enteros y conservar ambas filas. El desplazamiento dividido por la duración acortada sigue en un compacto interior de $(0,1)$ y la duración excede $T/(2D)$. Hay a lo sumo $O_D(T^4)$ cuádruplas enteras, la suma de errores exponenciales conserva una cota exponencial, y esperar en los extremos preserva el acceso.

Para aproximar los valores fuera de la malla se necesita además controlar el premio. Encajar cada intervalo entre otro interior y otro exterior de la malla, moviendo cada extremo temporal entre $\delta_*$ y $2\delta_*$ en coordenadas macroscópicas. Redondear los dos extremos espaciales a vecinos de malla. Los cuatro conectores entre los pares correspondientes tienen duración $w\asymp\delta_*T$ y desplazamiento $m=cw+O(1+\delta_*R)$. Se acortan también por dentro a tiempos físicos enteros con las mismas filas. Esperar al comienzo y al final sólo añade premios no negativos. La variación del centro es $O(1)$ y el defecto de tangencia cuesta a lo sumo
$$
 C(1+\delta_* R)^2/(\delta_* T)=O(1+\delta_* B).
$$
Por (3), la razón entre la escala de error y la tolerancia $\delta_*^{1/4}B$ es $O(\delta_*^{1/12})=O(T^{-1/120})$. La unión de conectores cuesta
$$
 C_{D,Q}T^{4-Q/120}+C_D T^4 e^{-d_D T^{9/10}}.
$$
Basta $Q>480$, o se vuelve menor que cualquier potencia negativa aumentando $Q$. La concatenación sitúa el campo crudo entre los valores de malla interior y exterior con error $C_D\delta_*^{1/4}$ tras dividir por $B$. Los términos afines se suman porque se identificaron las filas físicas. Por el módulo del interpolante,
$$
 \sup_{\rm caja}|L_T-\widetilde L_T|\longrightarrow0
 \quad\text{en probabilidad, incluso en cada }L^p,\ p<\infty .
 \tag{13}
$$
Para el refuerzo en momentos, en la excepción se domina $H^+$ por el número total de marcas en la caja física ampliada de $O_D(T)$ filas y longitud temporal $O_D(T)$, con normas $O_{D,p}(T^2)$. Aplicar Hölder con $Q$ grande. Los supremos en cajas son medibles, pues, fijada la lista finita de marcas, los pisos y cortes en épocas de marcas dan una partición finita por desigualdades lineales, con las caras incluidas según la convención de borde. Se usa un agotamiento numerable por cajas.

Para $H$ genuino se concluye acceso simultáneo y distancia uniforme tendiente a cero **en probabilidad** en cada compacto, contando la distancia como infinita si falta acceso. No se atribuyen momentos finitos a esa distancia. La convergencia débil en $C_{\rm loc}$ es la de las interpolaciones. Un campo crudo puede saltar, y esta formulación evita darle sin justificación una ley boreliana en el espacio no separable de todas las funciones acotadas con norma uniforme.

### 5. Composición y coercividad simultáneas sin (LocBl)

Sea $L$ cualquier límite de $\widetilde L_T$. Fijar primero $a<u<d$ y $x,y$ en una caja interior de cinco variables. Para la parte final de duración $w=(d-u)T$ y desplazamiento $m=j-k$ desde el corte $k$, inclinar por $r+e R/T$, $e=\operatorname{sgn}(m-cw)$. Igual que en (8), el premio total centrado de un candidato es a lo sumo
$$
 [W_{(u-a)T}^{k}(r)-(u-a)Tv(r)]
 +[W_{w}^{j}(r+eR/T)-w v(r+eR/T)]
 +C_D B-(R/T)|m-cw|.
$$
Si $|k-cTu|>NR$ con $N$ grande respecto de la caja, entonces $|m-cw|\ge(N-C_D)R$. En la corona $lR\le |m-cw|<(l+1)R$ la penalización es $\ge l B$. El primer término se estima en un número acotado de ventanas por (6). Para el segundo bastan los dos signos y para el premio total el minorante de §2. Usar umbrales $l B/4$ para las tres fluctuaciones y sumar $C_{D,q}\sum_{l\ge N-C_D-1} l^{-q}$. Queda, salvo fallo de acceso exponencial, probabilidad $\le C_{D,p} N^{-p}$ de un óptimo exterior, para cada $p$. No se necesita controlar la trayectoria a todos los tiempos físicos.

Cada fila interior se representa por $k=\lfloor cTu+Rz\rfloor$ con $|z|\le N$. A $N$ fijo, con acceso simultáneo en los dos compactos de los tramos, el supremo restringido coincide con la composición cruda siempre que exista un óptimo interior. Para el límite, por (13) y Portmanteau aplicado al abierto donde la discrepancia absoluta excede $\eta>0$,
$$
 \mathbb P\!\left(\left|L(x,a;y,d)-
 \max_{|z|\le N}\{L(x,a;z,u)+L(z,u;y,d)\}\right|>\eta\right)
 \le C_{D,p}N^{-p}.
$$
La aplicación a campos continuos es continua para $N$ fijo. Los máximos restringidos crecen y convergen en probabilidad al primer término, luego su supremo coincide casi seguramente con él. Intersectar en quíntuplas racionales.

Para pasar a todas las quíntuplas hace falta un control local uniforme en los tiempos. En $|a|,|d|\le D$, $d-a\ge1/D$, $|x|\le D$, $m\le y-x\le m+1$, dividir los tiempos en celdas de lado $(1+|m|)^{-1}$. En cada celda elegir un representante admisible $(a_*,d_*)$, y poner
$$
 q_*=\frac m{d_*-a_*},\quad v'(r_*)=c+ q_* R/T,\quad
 l=\lfloor Rq_*a_*\rfloor.
$$
Para cada $m$ fijo esto es posible eventualmente. Las coordenadas $x'=x-q_*a+l/R$, $y'=y-q_*d+l/R$ quedan en una caja que depende sólo de $D$. Los pisos en las nuevas coordenadas son exactamente $i+l,j+l$. Si en cambio se acota $|y|\le D$ se usa $d_*$ en $l$. Por traslación entera se aplica la cota de supremos de §4 al campo con pendiente $r_*$. Al recuperar el centro original se suma
$$
 B^{-1}\{T(d-a)(v(r_*)-v(r))-(r_*-r)(j-i)\}
 \le -b_D m^2+C_D|m|.
$$
En efecto $j-i=T(d-a)v'(r_*)+O_D(R)$ y $|r_*-r|\asymp_D |m|R/T$ para $m\ne0$. El defecto cuadrático se toma en la tangente de $v$ en $r_*$. Primero se pasa al límite en $T$ para cada celda fija, con las constantes de la misma caja en la pendiente nueva. Por (13), Markov y Portmanteau para la superación estricta del umbral $-b_Dm^2/2$, el costo por celda es $\le C_{D,p}|m|^{-2p}$ para $|m|$ grande. Hay $O_D((1+|m|)^2)$ celdas. Borel–Cantelli y la intersección en enteros $D$ dan casi seguramente
$$
 L(x,a;y,d)\le-b'_D(y-x)^2
 \quad\text{si }\min(|x|,|y|)\le D,\quad |y-x|\ge N_D
 \tag{14}
$$
en los rangos temporales indicados, con $N_D$ aleatorio finito. En cada compacto de quíntuplas los sumandos tienden así uniformemente a $-\infty$ cuando $|z|\to\infty$. El competidor $z=0$ tiene un piso finito común por continuidad. Hay un compacto común de maximización y el máximo es continuo en las quíntuplas. Esto extiende la igualdad racional a toda quíntupla simultáneamente y prueba que se alcanza el máximo.

### 6. Independencia, traslaciones y escalas

Para una familia finita de intervalos deterministas de interiores disjuntos y listas finitas de evaluaciones dentro de cada losa, los crudos usan incrementos de Poisson independientes, incluso con extremos comunes. La independencia pasa por (13) a las leyes de esas listas en el límite. La continuidad permite recuperar por un conjunto denso numerable el campo completo en cada losa, incluidos los tiempos de borde. No se afirma independencia exacta de interpolantes en losas adyacentes.

Una traslación conjunta $(x,a)\mapsto(x+\xi,a+\lambda)$ y análoga en el otro extremo corresponde a desplazar el tiempo físico $T\lambda$ y las filas por $\lfloor cT\lambda+R\xi\rfloor$, más un residuo espacial común $\{cT\lambda+R\xi\}/R$ en las coordenadas originales. Con ese residuo los pisos son exactos. La ley de los relojes es invariante y (13) y el módulo eliminan el residuo. Así se obtienen las dos estacionariedades en ley.

La transformación de [osbd, 3–9 y 13–33](../../objetivo_2/paisaje/osbd.md) es $A_T=\sigma^{-1} L_T(\tau x,a;\tau y,d)$ en valores originales. Para todo lo anterior sólo se necesitan factores positivos acotados junto a sus inversas, extrayendo sus límites. Interpolar antes del cambio o en la malla de las coordenadas cambiadas da la misma aproximación por el módulo. Para una subsucesión que converge a $A$ y cada $t>0$ fijo, **el campo completo**
$$
 P(x,a;y,d)=t^{-1/3}A(t^{2/3}x,ta;t^{2/3}y,td)
 \tag{15}
$$
es el límite de la misma subsucesión con horizonte $S=Tt$ y los mismos $r_T,\sigma_T,\tau_T$. La igualdad de crudos es exacta y la aproximación es local en ambas escalas. Su sección $(0,1)$ es $D_t$ de [identificación, 7–20](../../objetivo_2/paisaje/identificacion.md). Toda cota común para los límites de horizonte $S$ tiene constantes independientes del $t$ fijado. No se usa autosimilitud del límite ni convergencia conjunta mientras $t=t_T$ tiende a cero. Si luego se identifica una única ley en todas las subsucesiones, el argumento por una sucesión testigo en $K$ da la convergencia uniforme en distancia de leyes.

### 7. (Par) y cambio de dirección

Se suponen aquí [curvatura, 3–11](../../objetivo_2/curvatura.md) sólo en su conclusión $v''$ continua positiva, y [browniano, 18–38](../../objetivo_2/browniano.md) para continuidad y positividad de $\chi$. Con $\sigma^3=v''\chi^2/2$, $\tau=2\sigma^2/\chi$ se tiene $\tau^2=2\sigma v''$. En (15) tomar la sección a tiempos 0 y 1. Si $x=a+x_0,\ y=b+y_0$ con $x_0,y_0\in[0,1]$, $m=b-a$ fijo, definir $v'(r_*)=c+\tau m S^{-1/3}$. Por inversión,
$$
 r_*-r=\frac{\tau m}{v''(r)}S^{-1/3}+o_K(S^{-1/3}).
$$
Los restos son para $m$ fijo. Tras trasladar las filas por $-\lfloor \tau S^{2/3}a\rfloor$, ambos extremos caben en una caja fija de las coordenadas sin calibrar en $r_*$. Al volver al centro original se suma en unidades $\sigma S^{1/3}$
$$
 \frac{S(v(r_*)-v(r))-(r_*-r)(j-i)}{\sigma S^{1/3}}
 =-m^2-2m(y_0-x_0)+o(1).
$$
El término lineal en $S$ se cancela y el resto del piso es $O(|r_*-r|/S^{1/3})$. Sumando $(x-y)^2$ queda $(y_0-x_0)^2$ además del nuevo campo dividido por $\sigma$ y un error uniforme en ese cuadrado. Por §4 y truncación de momentos se obtiene (Par) con constantes independientes de $a,b,t$. El orden de límites es primero $S\to\infty$ en cada cuadrado. Esto verifica [osbd, 35–52](../../objetivo_2/paisaje/osbd.md). En la dirección exacta $c=(k-1)/T$ y $r$ dual la evaluación en $(0,0;0,1)$ tiene numerador $H(T,k-1)-Tg(c)$ en el evento de acceso. La conversión de una ley identificada a la semilla no necesita aproximar $c$ por su límite.

### 8. Recorte suficiente para (Est) y comprobación de (Transporte)

Bastan la ley ordinaria $\mu_z$ de gradientes de media $z$ estacionaria en espacio y tiempo, corriente media $v(z)$ e independencia del futuro (A, 196–200), el principio de invariancia para pendientes móviles de [browniano, 55–59 y 95–103](../../objetivo_2/browniano.md), y para **algún** $q>2$
$$
 \|h_n(0)-h_0(0)+zn\|_q\le C_q\sqrt{|n|}.
 \tag{16}
$$
F, 667–693, (EspP) con potencia tres suministra todos los $q$. Por estacionariedad y descomposición binaria, el máximo de las sumas centradas hasta radio $n$ tiene norma $\le C_q\sqrt n$. Para $n=2^l$ se suman sobre $j=0,\ldots,l$ las normas de los máximos de $2^{l-j}$ bloques de largo $2^j$, acotadas por $C_q 2^{(l-j)/q+j/2}$, y se incluyen ambos lados del origen.

Con $\rho'=r-2u\sigma/(\tau S^{1/3})$, $|u|\le1$, ancla $h_0(0)=0$ y $x_i=i/(\tau S^{2/3})$, la entrada $F_S(x_i)=(h_i(0)+ri)/(\sigma S^{1/3})$ converge a $\beta+2u\,\mathrm{id}$ en compactos, $\beta$ browniano bilateral de varianza 2 por unidad, por $\chi\tau/\sigma^2=2$. Las escalas no enteras se absorben con $\lfloor\tau S^{2/3}\rfloor$ y cambio de argumento tendiente a la identidad. Hay convergencia conjunta con el núcleo independiente. Para $j=\lfloor cS+\tau S^{2/3}y\rfloor$ la salida $V_S(y)$ es el máximo escrito en [osbd, 67–73](../../objetivo_2/paisaje/osbd.md), usando $H$ genuino.

Para $y$ acotado, el candidato desde $i=0$ controla la parte negativa en toda norma por (1), (3). Si falta acceso, el competidor vertical $i=j$ da un piso cuya parte negativa se acota por $O(S^{2/3})$ más la suma inicial centrada dividida por $\sigma S^{1/3}$, de norma $O_q(S^{1/6})$. El fallo de acceso desde cero es exponencial e independiente de la entrada. Para la parte positiva inclinar el premio por $\lambda=-\operatorname{sgn}(i)C S^{-1/3}$, con $C$ fijo grande, usando los dos signos. En unidades $\sigma S^{1/3}$,
$$
 \frac{S[v(r+\lambda)-v(r)]-\lambda(j-i)}{\sigma S^{1/3}}
 \le C_{K,y,C}-6|x_i|.
$$
Los dos máximos libres centrados tienen partes positivas con cola exponencial por (2), aplicando el umbral con el factor $\sigma$ separado de cero. La deriva de la entrada cuesta a lo sumo $2|x_i|$. En la corona $M\le |x_i|\le2M$, $M$ diádico $\ge1$, el máximo $Z_M$ del módulo de la entrada sin deriva tiene norma $q$ a lo sumo $C_q\sqrt M$. Por ello para $1<p<q/2$,
$$
 \mathbb E (Z_M-M)_+^p\le C M^{p-q/2}.
$$
Se suma geométricamente. El centro $|x_i|\le1$ tiene la misma cota maximal sin penalización. Esto da integrabilidad uniforme de $V_S(y)$ y hace despreciable la posibilidad de un ganador exterior cuando el radio crece, por el piso anterior y la penalización lineal restante. Para una lista finita de destinos basta unir sus excepciones. En el recorte se aplica la convergencia conjunta sobre compactos y la densidad de la malla. El límite del recorte crece al supremo de la recta, finito y localmente continuo por (14) y el crecimiento subcuadrático browniano.

Por estacionariedad de gradientes y (IB), los incrementos de la salida tienen la ley conjunta límite de los de la misma entrada. La media en cero, por integrabilidad uniforme, queda
$$
 \lim\frac{S[v(\rho')-v(r)]-(\rho'-r)\lfloor cS\rfloor}{\sigma S^{1/3}}
 =\frac{2\sigma v''(r)}{\tau^2}u^2=u^2
$$
donde la razón vale uno para cada pendiente de la sucesión. Esto prueba condicionalmente (Est), [interfaces, 7–15](../../objetivo_2/paisaje/interfaces.md). El cálculo asimismo justifica la tercera cota de [varianza, 118–121 y 205–216](../../objetivo_2/varianza.md), para tiempos grandes, por traslación al origen $i-\lfloor ct\rfloor$, tomando $u=0$ y (16) a todo orden. Para tiempos acotados, $J_i(t)$ se domina por el incremento en una duración fija mayor, ya controlado, por monotonía. Las correcciones de fila implican sólo un número acotado de gradientes. La primera cota de (Transporte), concerniente a $X_l$, no interviene aquí.

### 9. Cotejo de la vía original de G y casos de fallo intentados

La ruta de §§2–5 reemplaza varias dependencias. También comprobé las estimaciones invocadas por la ruta original en la especialización pedida.

- **Escalas (G, 2654–2662 y 2684–2694).** Con $B^3/T=1$ se admite $M=C_1\epsilon^{-2}$ y $b_*=\epsilon/B$, de modo que $M b_*^3\tau_1T=C_1\epsilon\tau_1\le1$. La ampliación fija permite prescindir del margen decreciente. Incluso usando el margen escrito, $T^{-1/4000}$ supera a $T^{-9/20000}$, umbral para puentes de duración $\gtrsim T^{9/20}$. Las variaciones $O(T^{-31/120})$ de los comparadores y $O(w^{-1/3})$ en los árboles son menores que ese margen.
- **Puentes simultáneos (G, 182–253, 278–287).** Al transferir los argumentos de la escala de récords hay que tomar $B_w=w^{1/3}, R_w=w^{2/3}$, $w\gtrsim T^{9/10}$. En los dos árboles de conexión, $2^{m_*}\le C R_w$ y $u_j=\gamma w2^{-j/2}\gtrsim\sqrt w$. El error de velocidad por arista es $O((R_w/w)2^{-j/2})$. El costo de tangencia del nivel es $\le C B_w2^{-3j/2}$ y la norma del máximo de déficits es $\le C_Q B_w 2^{j/Q-j/6}$, sumable para $Q>6$. El costo de cada nivel se calcula sobre el peor puente. No se usan independencias entre aristas. El fallo de algún acceso de los árboles es exponencial en $\sqrt w$, y en tal caso el déficit con $H^+$ se domina por $Cw$. El mayorante simultáneo se obtiene con (6) tras inclinar a la velocidad entre centros. El costo de retorno al centrado de forma es $O(B_w)$ en bloques de diámetro $O(R_w)$. Ante falta de acceso, $H^+=0$ no supera la forma. Para el proceso de nacimiento obligatorio, reservar $\sqrt B$ al principio de la losa larga da fallo $\le C R e^{-\sqrt B}$ y costo centrado $O(B)$ en el minorante. El nacimiento queda en el tramo anterior al corte usado en el cruce.
- **Incrementos (G, 289–345 y 2696–2711).** En los argumentos a potencia tres deben cambiarse los exponentes de §2.4 como indica §14.1. Para un módulo simultáneo global hay $O_D(\delta^{-2/3})$ ventanas finales de longitud $u^{2/3}$. En el paso más ajustado, la tolerancia $\delta^{1/4}B$ supera la escala $\delta^{1/3}B$ por $\delta^{-1/12}$, con costo total $\le C_{D,Q}\delta^{Q/12-2/3}$, suficiente a cualquier potencia aumentando $Q$. En las coronas del primer tramo se suma la serie de §3. Los signos del intercambio de G, 329–337 son los de (11) y su opuesto. Para pasar a los extremos iniciales por el máximo de los dos términos de C, (Rev), la corrección de pendiente del segundo es una constante al comparar incrementos y la diferencia de filas redondeadas queda acotada. Basta el control de los extremos finales de ambos premios. La referencia a la inversión no equivale a afirmar simetría en ley de $H$.
- **Mallas y composición (G, 2713–2750).** Las potencias y uniones de consecuencias, 41, concuerdan con §4. El corte por (LocBl) de G, 347–366, sirve si se admite F, 429–436, (TubPu) para **todos** los óptimos de los perfiles lineales. Las velocidades exteriores difieren de la central en módulo entre $\kappa A R/w$ y $\Gamma A R/w$ al usar pendientes desplazadas por $\pm A R/w$ para $w\asymp T$. A radio $\kappa A R/4$ los orígenes quedan fuera de los bloques si $A$ es grande. Un óptimo puntual que saliese por ese lado tendría dos encuentros con el comparador correspondiente. Intercambiar ese tramo entre óptimos conserva los premios por maximalidad y fuerza una violación del tubo para algún óptimo del comparador, aun con empates. La aplicación a un corte fijo ya quedó demostrada en §5 sin suponer (TubPu). El control del infinito requiere celdas de tiempo cuyo diámetro decrezca como $1/(1+|m|)$ para mantener los dos extremos en una caja fija después del cambio de pendiente.

Tres objeciones potenciales quedan descartadas con precisiones. Redondear sólo el tiempo mueve $O(\delta_*T)$ filas características, más que el ancho $R$ de la caja. El encaje con conectores evita ese error. Un estimado puntual aplicado en un sitio de corte elegido por la optimización podría perder uniformidad. La cota unilateral en (11) o el módulo simultáneo de G resuelven esa selección. Finalmente, una cota por cada tiempo fijo del campo límite no permitiría extender por sí sola la composición al continuo. La partición temporal de (14) sí controla simultáneamente el infinito. No encuentro una brecha sustantiva en G, 2684–2750 para esta especialización. No he evaluado aquí su generalidad a otras escalas ni las conclusiones de consecuencias posteriores a la línea 53.

## Parte II. Alternativa de los cinco premios

### 10. Estimación uniforme en la excursión

La comprobación concierne a [lecturas/referencia, 167–234](referencia.md). Se necesita un campo **completo** $P$ continuo, estacionario en tiempo, con composición simultánea o sólo la desigualdad triangular inversa simultánea, y (Par) para las duraciones individuales con constantes comunes. Para OSBD usar (15), pues la sección unitaria aislada no da los otros tiempos. En efecto $D_s(P)=D_{ts}(A)$ y vale §7. En la referencia dirigida, la [definición 10.1 y el lema 10.2 de DOV](https://arxiv.org/pdf/1812.00309v7#page=53), la [proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) y el [teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=60) dan estas propiedades. La cizalla y la traslación común trasladan un cuadrado cualquiera al del origen a tiempo uno para el campo corregido. La proposición da allí momentos de todo orden y el cambio de escala da (Par). Las citas corresponden a la versión v7 de 12 de octubre de 2022, contrastada en el original.

Para $D\ge4$ y destino $y$, sea $I_y=[y-D/4,y+D/4]$ y $E_y=\{z:D\le |z-y|\le D+1\}$. Definamos
$$
 \Phi(P)=\max_{\substack{x\in I_y,\ z\in E_y\\0\le r\le1}}
 \big[P(x,-1;z,r)+P(z,r;y,2)
 -P(x,-1;x,0)-P(x,0;y,1)-P(y,1;y,2)\big].
 \tag{17}
$$
Los tiempos relevantes están separados al menos por uno en cada evaluación. El funcional es 5-Lipschitz en la norma uniforme de la unión de esos compactos.

Para $\delta=2^{-m}$, sea $U_m$ el supremo de $|P(z,k\delta;z,(k+1)\delta)|$ sobre $z\in E_y$ y $0\le k<2^m$. Se cubren las dos diagonales con $O(2^{2m/3})$ cuadrados. La corrección parabólica en sus puntos diagonales se anula. Por (Par) y suma de momentos de los máximos,
$$
 \mathbb E U_m^p\le C_p 2^m 2^{2m/3}2^{-mp/3}
 =C_p2^{-m(p-5)/3}.
$$
Por Minkowski $S_*=\sum_{m\ge0}U_m$ tiene todas las normas finitas, usando primero $p>5$. Para $r$ diádico tanto $[0,r]$ como $[r,1]$ se particionan en intervalos diádicos con a lo sumo uno por escala en cada partición. Por composición en la misma $z$ sus premios diagonales son $\ge-S_*$ para duración positiva. Se extiende por continuidad, simultáneamente en $z$. Así
$$
 P(x,-1;z,r)\le P(x,-1;z,1)+S_*,
 \qquad
 P(z,r;y,2)\le P(z,0;y,2)+S_*.
$$
Para los extremos de duración auxiliar nula se conserva directamente el término de duración dos. Si $V$ domina en módulo los cinco campos corregidos de las duraciones fijas resultantes, basta tomar el máximo en $O(1+D)$ cuadrados de lado uno o $2^{2/3}$. En el par $(x,x)$ basta la diagonal. Luego $\mathbb E V^p\le C_p(1+D)$. El costo determinista satisface
$$
 \frac{(z-x)^2+(z-y)^2}{2}-(x-y)^2
 \ge \left(\frac{9/16+1}{2}-\frac1{16}\right)D^2
 =\frac{23}{32}D^2.
$$
Se deduce
$$
 \Phi(P)\le 5V+2S_*-\tfrac{23}{32}D^2,\qquad
 \mathbb P\{\Phi(P)\ge0\}\le C_p(1+D)D^{-2p}\quad(p>5).
 \tag{18}
$$
Las constantes son independientes de $y,D$ y de la losa normalizada. La desigualdad sobrevive para excursiones cercanas a ambos bordes de tiempo. No se requirió un módulo uniforme de (Par) en duraciones.

### 11. Paso a los crudos de los dos modelos

Si una óptima de $(x,0)$ a $(y,1)$ visita la corona en $(z,r)$, prolongarla desde $(x,-1)$ y hasta $(y,2)$ con óptimas de los intervalos exteriores. Cortar allí muestra que la suma de los dos primeros premios de (17) domina la de los tres últimos. El argumento requiere aditividad de los centrados y acceso a los dos puentes exteriores. Éstos están garantizados simultáneamente en los compactos pertinentes, fuera de error que se anula. En el campo discontinuo se interpreta (17) como supremo. Con discrepancia crudo-interpolante $\le\eta$, la salida obliga a $\Phi(\widetilde P_n)\ge-5\eta$. Basta el evento medible de acceso y aproximación junto con $\Phi(\widetilde P_n)<-5\eta$ para garantizar la ausencia de cualquier salida. Portmanteau en el cerrado complementario y luego $\eta\downarrow0$ dan el límite superior de (18) para el costo de excluir las salidas. No hay unión sobre los orígenes. Tampoco se necesita elegir una óptima medible en función de $x$.

**OSBD.** En horizonte $S$ y fila $k$ a tiempo físico $w$, las coordenadas $r=w/S$, $z=(k-cw)/(\tau S^{2/3})$ recuperan exactamente la misma fila al tomar el piso. La trayectoria empieza a distancia $\le D/4+1/(\tau S^{2/3})$ de $y$ y cada salto tiene tamaño transversal $1/(\tau S^{2/3})$. Entre marcas hay movimiento continuo en la coordenada transversal. Para $S$ grande toda salida del tubo cerrado de radio $D$ obliga a una visita con distancia en $[D,D+1]$, incluso si el primer salto hacia fuera ocurre en una marca. Al cortar justo después de esa marca se cuenta en el primer segmento. Los términos $r_T(j-i)-S(d-a)v(r_T)$ se suman con la misma fila intermedia, incluso para un corte aleatorio. Aquí $r_T$ denota la pendiente. Se prolonga con relojes independientes fuera de la losa. La aproximación de §4 también cubre esos tiempos reales aleatorios porque las cinco duraciones son $\ge1$ en escala macroscópica.

**LPP browniano.** El [modelo (1) de DOV](https://arxiv.org/pdf/1812.00309v7#page=2) suma incrementos horizontales a lo largo de filas no crecientes. El [teorema 1.5](https://arxiv.org/pdf/1812.00309v7#page=7) y su [formulación (112)–(113), teorema 11.1](https://arxiv.org/pdf/1812.00309v7#page=60), dan en un acoplamiento la proximidad uniforme en probabilidad entre el campo crudo centrado y el límite en cada compacto interior. Aquí se puede aplicar la desigualdad de los cinco errores directamente en ese acoplamiento marginal. El mapa es $(z,r)_n=(r+2zn^{-1/3},-\lfloor nr\rfloor)$. En la fila $i$ y abscisa $a$ tomar $r=-i/n$, $z=(i+na)/(2n^{2/3})$, lo que devuelve $(a,i)$ exactamente. Los saltos se completan por filas consecutivas con tramos horizontales nulos. El cambio transversal por cada fila es $1/(2n^{2/3})$. La continuidad sobre los tramos horizontales y esa cota en los verticales garantizan la visita a la corona, aun al inicio o final de una fila. Cortar una fila divide un incremento en dos que suman el original. El centro $2(t-s)\sqrt n+2(v-u)n^{1/6}$ para $(u,s;v,t)$ también es aditivo. Los cinco pares son accesibles para $n$ suficientemente grande según $D,y$, pues las duraciones son al menos uno, la corrección horizontal es $O_{D,y}(n^{-1/3})$ y los índices de fila están ordenados. Se permiten todas las filas enteras en DOV. Para extender una realización dada del intervalo unitario se conservan **íntegras** las filas $0,-n$ del ambiente correspondiente y se agregan las filas de índices $>0$ o $<-n$ de manera independiente. En estas dos filas de borde se suman incrementos contiguos. Sería incorrecto reemplazarlas por filas nuevas al prolongar.

### 12. Copias y ley de muestreo

Para cada lista finita determinista y $D$ fijo usar el remuestreo de [osbd, 99–104 y 110](../../objetivo_2/paisaje/osbd.md) o [referencia original, 44–61 y 67–69](../../objetivo_2/paisaje/referencia.md). Conservar dentro de cada tubo el Poisson original, o los incrementos brownianos originales por fila, y emplear una fuente privada para su complemento. En la referencia se reconstruye cada movimiento anclado en cero a partir de la medida de incrementos. No se conservan alturas absolutas que pudieran incluir incrementos exteriores. Por disjunción de tubos cuando las distancias exceden $2D$, las subfamilias requeridas son conjuntamente independientes. La ley de cada copia completa es la original. La prueba de (18) se aplica marginalmente al original y a la copia correspondiente. No se requiere un acoplamiento DOV común a la familia remuestreada.

Fuera del costo de ambas excepciones por destino, todas las óptimas de la sección en $I_y$ están dentro del tubo en ambos ambientes. El máximo restringido es idéntico, pues en OSBD sólo se usan marcas en filas ocupadas después de la marca y en LPP sólo incrementos en tramos horizontales contenidos en el tubo de cada fila. El evento de buena aproximación garantiza además acceso simultáneo. El argumento cubre todas las entradas del intervalo, aunque haya empates.

Extraer un límite conjunto por ajuste marginal y finitud de la lista. Basta la sección unitaria. En LPP se puede extender el campo a todos los pares espaciales a tiempos $0,1$ proyectando la abscisa horizontal final sobre $[a_{\rm inicial},\infty)$ antes de evaluar, sin cambiar ningún compacto para $n$ grande. Las secciones resultan continuas por maximización en el símplex compacto de tiempos de salto, incluidos intervalos de largo cero. En OSBD usar interpolantes del horizonte $S$ calculados en el ambiente completo de cada copia, prolongado con fuentes privadas, para conservar la independencia de las subfamilias. La independencia pasa al límite por productos finitos. La probabilidad de que dos secciones difieran más que $\eta>0$ en supremo sobre $I_y$ queda acotada por Portmanteau para el abierto correspondiente, por (13) y por el doble de (18). Hacer $\eta\downarrow0$ prueba (Copias) con error $\le C_jD^{-j}$ para todo $j$, uniforme por destino y en la lista, sin simultaneidad sobre todas las listas ni tasa a tamaño finito.

Finalmente agregar $\beta$ independiente de **toda** la familia. La variable auxiliar es la sección o núcleo de la copia. La corriente local usa sólo $\beta(x)-\beta(y)$ para $|x-y|\le D/4$, y se trunca a $[-D,D]$. Por (Par), a destino trasladado a cero, el máximo en entradas del bloque $[l,l+1]$ está dominado por $-(|l|-1)_+^2$ más un error con norma $p$ a lo sumo $C_p(1+|l|)^{1/2}$, por el máximo browniano y (Par). Comparar con el competidor cero y sumar en $|l|\ge D/4-1$ da costo menor que cualquier potencia inversa de $D$. La misma suma para la parte positiva por encima del costo cuadrático da momentos de todo orden de la corriente, usando órdenes mayores antes de sumar. El truncamiento falla con el mismo control. Así se verifica (Tubos) de [interfaces, 15–20](../../objetivo_2/paisaje/interfaces.md), incluyendo $1\le D<4$ mediante aumento de constantes. No se usa (Est) en esta deducción.

**Conclusión de la segunda parte.** La alternativa es válida con los insumos declarados. Reemplaza la necesidad de trayectorias límite brownianas, del cambio de característica en la estimación de trayectorias OSBD y de la ordenación de tres óptimas. Para la referencia sólo se necesita la convergencia de **premios** de DOV. Para OSBD basta probar primero la compacidad con composición y el cambio de centrado de (Par). Ninguna de estas dos demostraciones de (Tubos) entra como hipótesis en §§2–7.

## Versiones consultadas

Las fechas son las de modificación local en Santiago, UTC−03. En la carpeta de auditoría la fuente matemática para la Parte II se limita a la alternativa del §5 de la lectura de referencia. DOV se cita por versión de arXiv y página en §§10–11.

| Fuente | Modificación | SHA-256 |
|---|---|---|
| [notas/A/OSBD_integrabilidad_bulk.md](../../../notas/A/OSBD_integrabilidad_bulk.md) | 2026-12-12 18:36:08 | 0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197 |
| [notas/B/OSBD_presion_cubica.md](../../../notas/B/OSBD_presion_cubica.md) | 2026-12-12 18:36:08 | 8501c429bd373fb15e8be83ab1eff72e40ed65a7c8da1a88e08dc73d6e581c9b |
| [notas/C/OSBD_covarianzas_KPZ.md](../../../notas/C/OSBD_covarianzas_KPZ.md) | 2026-12-12 18:36:08 | 980be04acc11db79b873b09a0f80d79cddef8b4aab91db2c67f026eabeec851a |
| [notas/F/OSBD_Bernstein_apertura.md](../../../notas/F/OSBD_Bernstein_apertura.md) | 2026-12-12 18:36:08 | f9f0033dcfd40ca4e2480600b81e59afe80a9ef5c6e2cd7884f4a2cb77160ecb |
| [notas/G/OSBD_RepQ_mejora_polinomica.md](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) | 2026-12-12 18:36:08 | 4c3522746b7ad563c730bf0e3bb303b169d20a1a81d6444fb2e99cd5bd708079 |
| [avances/prueba_objetivo.md](../../prueba_objetivo.md) | 2026-12-13 16:11:21 | 7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991 |
| [avances/objetivo_2/consecuencias.md](../../objetivo_2/consecuencias.md) | 2026-12-13 16:45:56 | e446e9b6bb401f6b9555982e3757732d98c35f52c349a19e4e38155991ef64da |
| [avances/objetivo_2/varianza.md](../../objetivo_2/varianza.md) | 2026-12-13 16:41:47 | 58c822c68ea19fe469ca784dbf17554ddb04b48bc911ccc5740b5b271f16bead |
| [avances/objetivo_2/browniano.md](../../objetivo_2/browniano.md) | 2026-12-13 21:10:03 | 3cb7f390c5d9f2dedd17420553a305a978d9fe22592f8773484789ccb7497aa0 |
| [avances/objetivo_2/curvatura.md](../../objetivo_2/curvatura.md) | 2026-12-13 21:08:04 | a3ad1e510175ad815cac2f95692ded1a0c87db4b33b9cf3826af0232aee40e6a |
| [avances/objetivo_2/paisaje/osbd.md](../../objetivo_2/paisaje/osbd.md) | 2026-12-13 19:39:59 | 92861a41734da09948beb118d640d1a336ac294f84bd6d05f0b85a6458c01789 |
| [avances/objetivo_2/paisaje/identificacion.md](../../objetivo_2/paisaje/identificacion.md) | 2026-12-13 21:14:46 | f3d9238ae5c7adb11bbbb6c574fbed48878ef47993f5ae6e11e91717e2b3e129 |
| [avances/objetivo_2/paisaje/interfaces.md](../../objetivo_2/paisaje/interfaces.md) | 2026-12-13 21:08:04 | a061de3661ad33578c871cb2520bf16d143ff3d8ce042e70414cd0dba9313df0 |
| [avances/objetivo_2/paisaje/referencia.md](../../objetivo_2/paisaje/referencia.md) | 2026-12-13 19:39:59 | 7ac03f4db94275374229991c7f0622f8cef9f1f98caa95d51de2a929352a324e |
| [avances/auditoria_kpz/lecturas/referencia.md](referencia.md) | 2026-12-14 18:13:19 | 39511ecb3f973a3b8c142bd1a67bcc6b82611708908b12f1bdef43876a946619 |
