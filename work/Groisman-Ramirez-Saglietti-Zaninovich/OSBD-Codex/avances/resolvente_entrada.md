# Una sola ecuación para la densidad del origen temporal

**Resultado parcial bajo (CU).** Trabajamos en la ley ordinaria de los incrementos de una corriente de equilibrio a pendiente $r$. Usamos [objetivo.md](objetivo.md) §§25–27. Obtenemos un criterio equivalente en el que se **promedian las densidades antes del cuadrado**. La reducción utiliza la persistencia del exceso de varianza en filas distintas y a tiempos distintos en un fallo de la potencia propuesta. No da todavía la cota de la resolvente.

## 1. El operador y la estimación

La entrada $A$ de la fila $-1$ tiene ley $\pi_r$, anclada en cero. Con $N$ de Poisson de tasa uno independiente, $B=U_N A$, $B^+=U_{N+\delta_0} A$ se definen por [A] (Cola). Sea $\chi=\mathbf1_{\{A(0)\ge B(0-)\}}$ y sea $\tau^+$ el primer tiempo de $N$ estrictamente positivo con $A(s)\ge B^+(s-)$. Para $\theta_s B(t)=B(t+s)-B(s)$, ponemos
$$
 \mathsf T f(A)=\mathbb E_N\left[\chi\int_0^{\tau^+} f(\theta_s B^+)\,ds\right],
 \qquad q_m=\mathsf T^m1 .
$$
Por (OrigenEntrada) y su prueba, $\mathsf T$ es positivo y contractivo en $L^1(\pi_r)$, preserva la integral y $q_m\,d\pi_r$ es la ley de la entrada vista desde el tiempo elegido al remontar $m$ filas desde una observación ordinaria. El proceso tras la inserción en cero se usa sólo dentro de la fórmula. En particular $\int q_m\,d\pi_r=1$.

**Proposición.** Fijemos $2<p\le3$, $\beta=(5-p)/(2p)$. Las siguientes estimaciones son equivalentes con uniformidad en cada compacto interior $K$ de pendientes.

1. La presión tiene exceso $\Delta_b(r)\le C_K b^p$ para $b>0$ pequeño.
2. Para $N\ge1$,
$$
 \left\|\frac1N\sum_{m=0}^{N-1}q_m\right\|_2^2\le C_K N^\beta .
 \tag{MediaEntrada}
$$
3. Para $0<\lambda\le1/2$, la solución integrable de
$$
 G_\lambda=\lambda+(1-\lambda)\mathsf T G_\lambda
$$
satisface
$$
 \boxed{\displaystyle\int G_\lambda^2\,d\pi_r\le C_K\lambda^{-\beta}.}
 \tag{ResolventeEntrada}
$$
4. Existe una función no negativa $U_\lambda\in L^2(\pi_r)$, que puede depender de $r$, tal que
$$
 \lambda+(1-\lambda)\mathsf T U_\lambda\le U_\lambda,\qquad
 \int U_\lambda^2\,d\pi_r\le C_K\lambda^{-\beta} .
 \tag{MayoranteEntrada}
$$
En 2 bastan los $N$ diádicos. En 3 y 4 bastan $\lambda=1/N$ para esos $N\ge2$. La potencia tres corresponde a $\beta=1/3$ y a (Objetivo) de [I] por [objetivo.md](objetivo.md) §18.6.

La implicación $1\Rightarrow2$ es Jensen y (IterarEntrada). Por contracción en primera norma la solución de 3 existe y es única, positiva de integral uno,
$$
 G_\lambda=\lambda\sum_{m\ge0}(1-\lambda)^m q_m.
$$
En efecto es la densidad del origen cuando el número de filas es geométrico en $\{0,1,\dots\}$, independiente del ambiente. Por positividad y $(1-1/N)^{N-1}\ge e^{-1}$, 3 implica 2 para esos $N$ y por ampliación al diádico siguiente para todos. Recíprocamente dicha serie es el promedio de $N^{-1}\sum_{m<N}q_m$ con pesos $\lambda^2 N(1-\lambda)^{N-1}$ para $N\ge1$. El momento $\beta$ de los pesos es $\le C_p\lambda^{-\beta}$ por la cola geométrica. Así 2 implica 3. La iteración desde cero en la ecuación de 3 da la menor solución no negativa de la desigualdad de 4, lo que prueba la última equivalencia. Queda lo principal, $2\Rightarrow1$.

## 2. Suma de las áreas antes del cuadrado

Tomamos $L_m,g_m,P_m,\mathcal B$ de [objetivo.md](objetivo.md) §§25.4–26. En particular $L_m=\int_0^\infty g_m(s)\,ds$, donde $g_m(s)$ es la ganancia de altura en $(m,s)$ por la marca insertada en $(0,0)$, promediada sobre las filas positivas **completas** y el futuro de cero. Se fija toda la entrada $A$ y el pasado estricto del reloj de cero. $P_m$ es la duración de los descendientes de ese sitio tras la marca, promediada en el mismo registro. Todas las $L_m$ se calculan con el mismo registro. Escribimos
$$
 \|X\|_{\Sigma,N}=\left\|\sum_{m=0}^{N-1}|X_m|\right\|_2,\qquad
 \mathcal D_N=\|L\|_{\Sigma,N}.
$$

**Lema.** Bajo (CU), localmente en $r$, con constantes independientes de $N$,
$$
 \mathcal D_N\asymp \|P\|_{\Sigma,N}
       \asymp \left\|\sum_{m=0}^{N-1} q_m\right\|_{L^2(\pi_r)} .
 \tag{SumaEntrada}
$$
La finitud para $N$ fijo proviene de la potencia inicial de [G] (Pol) y de (AreaTandem) y (DuracionFila). El sentido que se usará es la cota superior de $\mathcal D_N$.

**Verificación de la norma en las comparaciones de §§26–27.** Justificamos los cambios de norma porque una estimación sobre la suma de los cuadrados sola no daría el resultado. Los desplazamientos a la derecha en el índice $m$ con extensión por cero siguen siendo contracciones en $\|\cdot\|_{\Sigma,N}$. Para $j$ fijo y variables $V_m\ge0$,
$$
 \left\|\left(\mathbb E[|U|V_m\mid\mathcal B]\right)_m\right\|_{\Sigma,N}
 \le a\|V\|_{\Sigma,N}
 \quad\text{si}\quad \mathbb E[U^2\mid\mathcal B]\le a^2 ,
$$
por sumar primero y aplicar Cauchy–Schwarz condicional. Vale lo mismo con una integración en parámetros incluida en el producto y en las dos segundas normas.

* En §26.1 se trunca al horizonte $S$ y se corta en $T$ como allí. El costo inicial en la nueva norma es a lo sumo $T\sum_{m\ge0}\mathbb P(\operatorname{Pois}(T)\ge m)$, usando la independencia del acceso respecto de $\mathcal B$. En (DenFila), por la isometría polarizada en el orden de filas y luego de tiempo, la suma de los módulos de las covarianzas en $j\le m<N$ se acota por
$$
 D\theta\sum_{k=0}^j\int_0^T
 \mathbb E\left[\sum_{m=j}^{N-1} L_{m-k}\circ\Theta_{k,w}\ \middle|\ \mathcal B\right]\,dw .
$$
Aquí $\Theta_{k,w}$ traslada el origen al sitio de prueba. Los integrandos de la segunda predicción se dominan por los de las áreas porque en ese rectángulo no cambia el numerador del peso posterior al corte. Por Jensen y traslación el costo es $\le D\theta(j+1)T\mathcal D_N$. El factor $X_j$, su truncación $V$ y la indicadora de acceso en (CorteFila) son comunes a todos los $m\ge j$. Por la estimación condicional anterior, tanto el coeficiente de acceso para $j$ grande como $\mathbb E V/\|V\|_2+\sqrt{\mathbb P(X_j>D)}$ para $j$ acotado se conservan sin cambio. En particular al usar $V^2 B_{jm}\le V(W^S_{m-j}\circ\Theta_{j,T})$ se suma en $m$ antes de usar el factor $\|V\|_2$. La elección de $T,J,D$ y la absorción de §26.1 con [afinidad.md](afinidad.md) §§1–3 dan
$$
 \|W\|_{\Sigma,N}\le C_\theta\mathcal D_N .
$$
Usamos $\mathcal D_N\ge1$ y retiramos $S$ por convergencia monótona.
* En (RaroFila) el producto de medias usa la misma desigualdad condicional con el evento común $E$ y el acceso. Para $j>M$ se conserva el coeficiente $\sqrt{e_*\mathbb P(\operatorname{Pois}(T)\ge j-M)}$ por la independencia de las filas finales del acceso. En la covarianza para $j<M$ se suman primero los valores absolutos de los integrandos que corresponden a los $C_{jm}$. Para cada marca en $(k,w)$ con $j<k\le M$, $0<w\le T$, esa suma está acotada por $\theta\sum_{m=k}^{N-1}L_{m-k}\circ\Theta_{k,w}$. El otro integrando es común, el de la predicción de $\mathbf1_E$ con energía condicional total $\le e_*$. Cauchy–Schwarz sobre el registro oculto, las filas y el tiempo, y luego traslación, dan $\theta\sqrt{e_* MT}\mathcal D_N$. En el caso de entrada posterior a $T$ del mismo §26.2, la cola de Poisson de parámetro uno también es sumable en primera norma y el evento de esperar $l-1$ unidades extra conserva el factor exponencial. Esto prueba (RaroFila), (EsperaFila) y la versión con $Z$ en la norma nueva, con $\mathcal D_N$ en el lado derecho.
* En §§26.3 y 27.2 se conservan los testigos comunes de los rectángulos de relojes futuros y sus probabilidades. Como el costo de (RaroFila) se acaba de verificar, las sumas exponenciales sobre las escalas y los niveles de defecto siguen convergiendo. En los costos absolutos de §§26.3–26.4 y §27.2, por Minkowski y contracción condicional, en lugar de la raíz de la cantidad de filas $m\le3s$ se puede pagar $1+3s$ veces el máximo de las segundas normas. Todas las excepciones allí cuestan una exponencial estirada o cualquier potencia inversa de $s$, incluso al multiplicar por $1+f(\eta_0)$ usando el cuarto momento. Para $m>3s$ se suma la raíz cuarta de la cola de Poisson por acceso, integrable en $s$. El costo adicional en $s<D$ del evento $N_0(0,D]>3D$ en §27.2 se acota por $C(1+D)^2 e^{-aD}$ con $a>0$. Por lo tanto se mantienen (GradFila) y (SalirFila), en particular
$$
 \|P^{>D}\|_{\Sigma,N}+\|P^{\rm exc}\|_{\Sigma,N}
 \le C_K+C_K e^{-a'D}\mathcal D_N .
$$
En §26.4 el costo con ganancia $\le b$ es a lo sumo $b\|P\|_{\Sigma,N}$. Sobre ese nivel el coeficiente de $\mathcal D_N$ en la parte conservada es a lo sumo $C_\theta\sum_{l\ge b}(1+l)e^{\theta(1+l)-c_5 l}$, pues los niveles se suman por la desigualdad triangular. Elegir $\theta<c_5/2$ y después $b$ grande da $\mathcal D_N\le C_K\|P\|_{\Sigma,N}$, usando $P_0\ge1$. La otra desigualdad se sigue con las mismas estimaciones de pesos de §26.4.
* Finalmente (PocasPrevias) se aplica a la suma, usando como función de la corriente el cuadrado de $\sum_{m=1}^{N-1}q_m$. En el transporte de Mecke cada tiempo ordinario recibe a lo sumo $3D+1$ aportes del mismo valor de esa función. Así
$$
 \left\|\sum_{m=1}^{N-1}P_m^{\rm corto}\right\|_2
 \le \sqrt{D(3D+1)}\left\|\sum_{m=1}^{N-1}q_m\right\|_2 .
$$
Se absorbe el término exponencial eligiendo $D$ grande fijo. El costo de $P_0$ es acotado uniformemente y $q_0=1$. A la inversa, por (EntradaPosterior), $q_{m+1}=\mathbb E[\chi P_m\mid A]$, y se usa Jensen sobre la suma. Queda probado (SumaEntrada).

## 3. Correlación entre orígenes de filas distintas

Suponemos que falla la potencia $p$ en un compacto interior. Tomamos el récord de [auditoria_vacio.md](auditoria_vacio.md) §§1–4 usado en [objetivo.md](objetivo.md) §25.3. Tenemos $r=\rho$, $c=v'(r)$ separado de cero y uno, $v=v(r)$, $R=\sqrt{tH}=o(t)$, $H/t^{1/p}\to\infty$. Usamos exactamente $T=\tau t$, $n=n_*+1=cT+O(R)$ y $z>0$ de (InicioFilas). Sean
$$
 Y_i(u)=h_{n+i}(T+i/c+u)-h_0(0)+(n+i)r-v(T+i/c+u),
 \qquad F_i(u)=\min(3zH/4,\max(zH/2,Y_i(u))).
$$
Aquí $i\ge0$ es entero. En $\mathcal F_0$ se conocen los relojes completos de las filas hasta cero. Por (InicioFilas),
$$
 \mathbb E\operatorname{Var}(F_0(0)\mid\mathcal F_0)\ge c_1 H^2 .
$$
El uso de un puente desde la fila uno independiente de $\mathcal F_0$ es el que da ese minorante.

**Desfase en la dirección característica.** Hay $\alpha,\epsilon>0$ fijos tales que
$$
 \inf_{0\le i\le\alpha t,\ 0\le u\le\epsilon R}
 \mathbb E\operatorname{Cov}(F_0(0),F_i(u)\mid\mathcal F_0)\ge c_1H^2/2 .
 \tag{CruceEntrada}
$$
En efecto elijamos $0<\vartheta<1$ pequeño y $\alpha\le\vartheta\inf_K c/4$ donde $K$ contiene las pendientes del récord. Comparamos cada observación con $(n+\lfloor c\vartheta t\rfloor,T+\vartheta t)$. Desde la segunda observación la duración es $\vartheta t-i/c-u\in[\vartheta t/2,\vartheta t]$ y el error del desplazamiento frente a la característica es a lo sumo $1+u$. Desde la primera el error es a lo sumo uno. Como en (TiempoFilas), por el puente a velocidad ajustada en el récord, la parte negativa del incremento centrado tiene primera norma a lo sumo
$$
 C H\vartheta^{1/p}+C(1+u)^2/(\vartheta t)+o(H).
$$
En detalle, la perturbación de pendiente es $O((1+u)/(\vartheta t))$ y cabe en el margen al avanzar el índice con parámetros fijos. La cota de [F] (Pu) y (ParPu) da el primer término, el resto cuadrático de (CU) da el segundo y el fallo de acceso se paga con el camino vertical y los gradientes iniciales, independientes de la falta de acceso. Por estacionariedad la media del incremento centrado es cero. La desigualdad triangular da
$$
 \mathbb E|Y_i(u)-Y_0(0)|
 \le C(\vartheta^{1/p}+\epsilon^2/\vartheta)H+o(H)
$$
uniformemente en el rango, sin tomar máximo aleatorio. En la diferencia de covarianzas se multiplica esa primera norma por la oscilación $zH/4$ del recorte. Elegimos $\vartheta$ pequeño, después $\epsilon$ pequeño y avanzamos el índice. Esto demuestra (CruceEntrada).

**Quitar los recortes e integrar.** Como en §25.3, por asociación condicional el lado izquierdo para cada $i,u$ sólo aumenta al sustituir $F$ por $Y$. En las filas $1,\ldots,n$ los predictores de cada recorte y de su residuo son crecientes en el reloj revelado y el ancla está fijada. Las filas posteriores a $n$ no contribuyen por medibilidad de la primera observación. Con los $g_m$ de §2 extendidos por cero en tiempos negativos, se obtiene
$$
 c_1 H^2/2\le
 \mathbb E\operatorname{Cov}(Y_0(0),Y_i(u)\mid\mathcal F_0)
 =\sum_{m=0}^{n-1}\int_0^\infty
     \mathbb E[g_m(s)g_{m+i}(s+i/c+u)]\,ds .
 \tag{DosDistancias}
$$
Para la igualdad, al revelar la fila $k$ cambiamos el ancla en cada observación por la altura de $k-1$ al tiempo respectivo, operación que no cambia la diferencia de proyecciones. Usamos la isometría polarizada de (AreaFila) en el reloj de $k$, con toda la historia de las filas anteriores ya fijada. Las distancias a los destinos son $m=n-k$ y $m+i$. Al trasladar la marca revelada al origen, los dos predictores se calculan ahora en **el mismo registro** y los tiempos difieren en $i/c+u$. Por causalidad basta integrar para marcas anteriores a la primera observación. Estas operaciones son de segunda norma por los momentos locales a distancia y tiempo fijos.

Por Tonelli y positividad se puede integrar (DosDistancias) en $0\le u\le\epsilon R$ y ampliar la segunda integral hasta todo el semieje positivo. Resulta
$$
 \boxed{\displaystyle
 \inf_{0\le i\le\alpha t}\ \sum_{m=0}^{n-1}\mathbb E[L_m L_{m+i}]
 \ \ge\ c_2 R H^2 .}
 \tag{AreasCruzadas}
$$
Si $N=n+\lfloor\alpha t\rfloor$, cada par $(m,m+i)$ contado pertenece al cuadrado $[0,N)^2$ y no se repite al variar ambos índices. De ahí $\mathcal D_N^2\ge c_3 tRH^2$. Aplicando (SumaEntrada) obtenemos a lo largo del fallo
$$
 \left\|\frac1N\sum_{m<N}q_m\right\|_2^2
 \ge c_4 \frac{R H^2}{t}
 = c_4 t^\beta\left(\frac H{t^{1/p}}\right)^{5/2}.
$$
Como $N\asymp t$, contradice (MediaEntrada). Esto completa la equivalencia.


## 4. Una primitiva monótona sobre el espacio de corrientes

Fijemos $0<\lambda\le1/2$, $a=1-\lambda$. Sea $X_m(u)$ el tiempo de llegada del corte $u$ a la salida tras $m$ filas nuevas como en [reinicio_ancestral.md](reinicio_ancestral.md) §6.3. Se usa el primer reinicio **estrictamente posterior** al corte, una convención equivalente en cortes deterministas por independencia de los relojes. $X_0(u)=u$. El tándem en esta sección no tiene inserciones. Definimos
$$
 D_\lambda(A)=\lambda\sum_{m\ge0} a^m\,\mathbb E[X_m(0)\mid A],
 \qquad \overline D_\lambda=\int D_\lambda\,d\pi_r .
$$
La función es no creciente en la entrada para el orden de todos sus incrementos. En efecto si $A'-A$ es no decreciente, (Cola) da $U_N A'(t)-U_N A(t)\le A'(t)-A(t)$. En cada marca el incremento es $1+(A(t)-U_NA(t-))^+$, por lo que los incrementos de salida también quedan ordenados y cada reinicio de la entrada menor lo es para la mayor. Los cortes llegan antes o a la vez en las mismas marcas.

**Momentos.** Para cada $l<\infty$, $l\ge1$, bajo una potencia disponible $p_0$ y $c=v'(r)$ se tiene
$$
 \|X_m(0)-m/c\|_l\le C_l(1+m)^{(p_0+1)/(2p_0)} .
 \tag{Viaje}
$$
El suceso $X_m(0)>s$ para $m\ge1$, $s>0$, equivale a que el antepasado a tiempo cero de la última salida en $s$ esté en una de las $m$ filas nuevas. Es la inversión de los mapas de último reinicio. Por tanto el desplazamiento del óptimo seleccionado es $<m$. En el complemento es $\ge m$. Para $s=m/c\pm y$ con $s\ge1$ se usa [G] (OriM) a radio $cy/2$ pues a tiempo cero hay equilibrio ordinario. El error en cada cola para $y\ge1$ es a lo sumo
$$
 C_j\min\left(1,\left(\frac{(m+y)^{(p_0+1)/(2p_0)}}y\right)^j\right)
$$
para cualquier $j$ fijo. Basta separar $y\le m$ y $y>m$ e integrar con $j$ suficientemente grande. Para $0<s<1$ en la cola inferior usamos la prueba de $X_m(0)\le1$ y el cono. Esto da (Viaje) y todos los momentos de $D_\lambda$ a $\lambda$ fijo. En (OriM) el máximo espacial centrado en radio $2^k s^{(p_0+1)/(2p_0)}$ tiene norma $j$ a lo sumo $C_j 2^{2k/(p_0+1)}s^{1/p_0}$ por [F] (EspP). La comparación de dos rectas con inclinación cambiada en $\pm s^{(1-p_0)/(2p_0)}$, con [A] (Sand) y el déficit de [F] (Pu), penaliza al menos $2^k s^{1/p_0}$ en cada corona a ese radio salvo errores de norma $j$ del orden de $s^{1/p_0}$. Se suma por Markov como en [objetivo.md](objetivo.md) §22.2.

**Identidad de derivada.** En la realización por las esperanzas de los cortes,
$$
 M_A(u):=u+D_\lambda(\theta_u A),\qquad
 M_A(v)-M_A(u)=\int_u^v G_\lambda(\theta_s A)\,ds\quad(u<v).
 \tag{Primitiva}
$$
En efecto la longitud $X_m(v)-X_m(u)$ es la de los tiempos con origen en la entrada en $(u,v]$. Se aplica (OrigenEntrada) y se promedia en $m$ por Tonelli. Para cada entrada buena la esperanza de la llegada media es finita en todos los racionales por (Viaje), es no decreciente y coincide en los racionales con una primitiva continua. Así se extiende con la misma fórmula a todos los reales. Las versiones se toman integrando los relojes frescos con su ley independiente. Esto permite evaluar la identidad en los tiempos aleatorios de una entrada con ley ordinaria.

**Ecuación de una fila.** Sea $X$ el primer reinicio posterior a cero de $B=U_N A$, y sea $\sigma$ el último reinicio anterior o igual a cero en esa fila. Escribimos $Z=-\sigma$ para la edad de ese reinicio. Entonces
$$
 \boxed{\displaystyle D_\lambda(A)=a\,\mathbb E_N[X+D_\lambda(\theta_X B)].}
 \tag{EsperaGeometrica}
$$
Basta separar el caso de cero filas de los demás, en los que se descuenta una fila y queda el mismo número geométrico en ley. El ambiente posterior es independiente de $(A,N)$ y (Primitiva) permite evaluar en el corte $X$. Por estacionariedad $Z$ y $X$ tienen la misma ley marginal pues la probabilidad de ausencia de reinicios en un intervalo depende sólo de su longitud. No se pide independencia de $Z$ y $B$. Ambos tiempos tienen momentos de todo orden localmente uniformes por (Viaje) con $m=1$.

### 4.1. La derivada promediada en un intervalo fijo

Para $\overline G(A)=\int_0^1 G_\lambda(\theta_s A)\,ds$ se tiene
$$
 \|G_\lambda\|_2\le C_K\|\overline G\|_2,\qquad
 \overline G=1+D_\lambda\circ\theta_1-D_\lambda .
 \tag{UnidadEntrada}
$$
La segunda es (Primitiva). Para la primera usamos [reinicio_ancestral.md](reinicio_ancestral.md) §6 con el cambio de norma de §2 de esta nota. Damos los detalles. En la norma $\|X\|_{\Sigma,N}$ de §2 se permite también el peso $\lambda a^m$ en cada sumando. Las traslaciones del índice hacia la derecha siguen siendo contracciones. El costo del término inicial en (CorteFila) es $O_T(\lambda)$ y la norma de $L$ con ese peso es al menos $\lambda$. Las excepciones estimadas por sumas de normas y el costo de $P_0$ también llevan el factor $\lambda$. Así se mantienen las dos direcciones de (SumaEntrada) y
$$
 \left\|\lambda\sum_{m\ge0}a^m P_m^{>D}\right\|_2
 \le C_K\lambda+C_K e^{-b D}\|G_\lambda\|_2
$$
con $b>0$, pasando al límite por convergencia monótona. La finitud en segunda norma para $\lambda$ fijo está garantizada por la potencia de [G] (Pol) y (IterarEntrada).

En la comparación de la marca insertada en cero con una en $0<h<1$ se conservan los descendientes que pasan a la fila siguiente en $x>h$ si no hubo marcas propias en $(0,h]$. Para la primera fila sola $x$ es el tiempo de la observación. En efecto el candidato seleccionado recibe todo el aumento $A(h)-A(0)$ y ninguno recibe más, como en §6.1 de la nota citada. Al sumar con pesos la fórmula (CorteReinicio), el integrando que aparece para las filas restantes es $aG_\lambda$. El costo en segunda norma de perder $x\le h$ es a lo sumo $\sqrt h\|G_\lambda\|_2$ por Cauchy–Schwarz en el intervalo e invariancia de la integral por $\mathsf T$. El de $h<x\le D$ cuando hubo una marca propia en $(0,h]$ es a lo sumo $\sqrt{hD}\|G_\lambda\|_2$, aplicando antes Cauchy–Schwarz en los relojes dada $A$. Para $x>D$ usamos la última estimación de $P^{>D}$ y para la primera fila sola el costo $\le\lambda\|q_1\|_2$. Se obtiene
$$
 \|(G_\lambda-G_\lambda\circ\theta_h)^+\|_2
 \le C_K\lambda+(C_K e^{-bD}+\sqrt h+\sqrt{hD})\|G_\lambda\|_2 .
$$
Elegimos $D$ grande fijo, luego $h_*>0$ pequeño para absorber el coeficiente de la segunda norma para $0<h\le h_*$. Promediamos en $h$ sobre ese intervalo y usamos $h_*^{-1}\overline G$ como mayorante del promedio de $G_\lambda\circ\theta_h$. El costo aditivo se paga con $\|\overline G\|_2\ge1$. Esto prueba (UnidadEntrada).


## 5. Identidad de edad y costo de una sola transición

En la pareja ordinaria $(A,N)$ de §4 usamos ahora la probabilidad
$$
 d\mathbb P_\lambda=G_\lambda(B)\,d\mathbb P,\qquad B=U_N A
$$
con el anclaje implícito de $B$. Denotamos por $\mathbb E_\lambda$ la correspondiente esperanza. Es una inclinación por la **salida** de la primera fila. No hay inserciones ni un condicionamiento en una marca. Escribimos $D=D_\lambda$, $\overline D=\overline D_\lambda$, $G=G_\lambda$, $Y=X+D(\theta_X B)$.

### 5.1. Dos igualdades de leyes

Se tiene
$$
 \boxed{\displaystyle
 \mathcal L_\lambda(D(B))=\mathcal L(D(A)),\qquad
 \mathcal L_\lambda(D(B)+Z)=\mathcal L(Y) .}
 \tag{LeyesEdad}
$$
Para la primera sea $\varphi$ continua acotada y $\Phi$ una primitiva. Por (Primitiva), para cada $u>0$,
$$
 \Phi(D(\theta_u B))-\Phi(D(B))
 =\int_0^u \varphi(D(\theta_s B))(G(\theta_s B)-1)\,ds.
$$
Por estacionariedad la media del lado izquierdo es cero, de donde $\mathbb E[G(B)\mid D(B)]=1$. También por (Primitiva),
$$
 \varphi(Y)-\varphi(D(B))
 =\int_0^X \varphi'(s+D(\theta_s B))G(\theta_s B)\,ds
$$
para $\varphi$ de clase $C^1$ acotada con derivada acotada. Trasladar el origen a $s$ convierte $\{X>s\}$ en $\{Z\ge s\}$ salvo extremos nulos. Se obtiene
$$
 \mathbb E[\varphi(Y)-\varphi(D(B))]
 =\mathbb E_\lambda[\varphi(D(B)+Z)-\varphi(D(B))].
$$
La integral absoluta es finita pues $\mathbb E_\lambda Z\le\|G\|_2\|Z\|_2$. La primera igualdad de leyes permite concluir.


### 5.2. El balance de varianza

Sean $V_\lambda=\operatorname{Var}(D(A))$ y $J_\lambda=\mathbb E\operatorname{Var}(Y\mid A)$ con la ley ordinaria. Entonces
$$
 \mathbb E_\lambda Z=\frac{\lambda}{a}\overline D,\qquad
 \boxed{\displaystyle
 J_\lambda+(a^{-2}-1)V_\lambda
 =\operatorname{Var}_\lambda Z+2\operatorname{Cov}_\lambda(Z,D(B)) .}
 \tag{BalanceEdad}
$$
En efecto (EsperaGeometrica) da $\mathbb E[Y\mid A]=D(A)/a$. Se calculan la media y la varianza de $Y$ por (LeyesEdad) y por la descomposición condicional. Las segundas normas son finitas porque $\mathbb E_\lambda Z^2\le\|G\|_2\|Z\|_4^2$ y $D(B)$ conserva su ley marginal bajo la nueva probabilidad.

**Cota de la densidad por el ruido de una fila.** A tiempos $s=0,1$ sea $Y_s=X_1(s)+D(\theta_{X_1(s)} B)$ desde el corte $s$. Entonces $Y_0=Y$ y
$$
 \mathbb E[Y_1-Y_0\mid A]=1+a^{-1}(D(\theta_1 A)-D(A))
 = a^{-1}(\overline G(A)-\lambda).
$$
Con probabilidad $e^{-1}$ dada la entrada no hay marcas propias en $(0,1]$ y las dos variables son iguales. Por Cauchy–Schwarz en el complemento,
$$
 \operatorname{Var}(Y_1-Y_0\mid A)
 \ \ge\ \frac{(\overline G(A)-\lambda)^2}{(e-1)a^2}.
$$
La esperanza de esa varianza es a lo sumo $4J_\lambda$ por estacionariedad y la desigualdad triangular. Así (UnidadEntrada) da
$$
 \|G_\lambda\|_2^2\le C_K(\lambda^2+J_\lambda).
$$
Absorbiendo el término $\operatorname{Var}_\lambda Z\le C_K\|G_\lambda\|_2$ de (BalanceEdad), concluimos que
$$
 \boxed{\displaystyle
 \|G_\lambda\|_2^2+\lambda V_\lambda
 \le C_K\left(1+ \big(\operatorname{Cov}_\lambda(Z,D_\lambda(B))\big)^+\right).}
 \tag{CostoEdad}
$$
Aquí el signo positivo retiene sólo el costo de una correlación superior. En particular basta demostrar que esa covarianza es $\le C_K\lambda^{-1/3}$ para obtener (Objetivo) por (ResolventeEntrada). El estimador de la derecha contiene la densidad sólo a la primera potencia.


## 6. Escalas necesarias para la covarianza

En un fallo de la potencia $p$ usamos en §3 el récord de dos ramas de [I] §7.1, con $2<p_-<p_0<p$ y $p_0$ una potencia previa disponible en el compacto ampliado. Si la potencia postulada falla, se puede reducir $p_0$ para satisfacer esa condición. La selección (RecBi) cumple los supuestos de los puentes y la excursión de [auditoria_vacio.md](auditoria_vacio.md) §§1–4, porque conserva las cotas para $b'\ge b=1/H$ en el intervalo de radio $d_0/10^9$ y para $b'<b$ basta convexidad. El cambio del factor constante del radio no afecta el argumento, pues $R/t$ y $t^{-1/1000}$ son $o(d_0)$ también en (RecBi). Para $N$ de §3, $\lambda=1/N$, se tiene
$$
 V_\lambda^{1/2}\le C_K R,\qquad
 \operatorname{Cov}_\lambda(Z,D_\lambda(B))
 \ge c_K H^2 R/t .
 \tag{FalloEdad}
$$
La segunda afirmación es (CostoEdad) y la cota inferior de §3 transferida a $G_\lambda$ por positividad.

Para la primera usamos la estimación de origen de [I] §7.3 en la prueba de (Viaje), a tiempo $s\ge R$. En ese régimen se cumple el margen $s\ge b^{-1/1000}$. Recordemos que para $a_s=B_s/R_s$ de (EscBi) se comparan las dos rectas en $r\pm a_s$. Por (PuBi) y $s a_s^2=B_s$, la penalización a distancia $2^j R_s$ es $2^j B_s$ salvo costos de norma de cualquier orden de tamaño $C B_s$. El máximo de la entrada centrada a radio $2^{j+1}R_s$ cuesta $C_l 2^{2j/3} B_s$ por (EspBi) a esa escala. Markov y suma geométrica dan probabilidad $\le C_l k^{-l}$ a distancia $k R_s$ para cualquier $l$ fijo, igual que en [descendientes.md](descendientes.md) §6. Así, con $U_m=R(1+m/t)^{3/4}$, a distancia $y=zU_m$ de $m/c$ para $z\ge1$ se usa
$$
 R_s\le C R(1+s/t)^{3/4}\le C U_m(1+z)^{3/4},\quad s=m/c\pm y\ge R
$$
por (EscBi) y $R\le t$. El costo de cada cola es $\le C_l z^{-l/4}$. Si $0<s<R$ sólo hace falta tratar la cola inferior y $z$ grande. Entonces $X_m(0)\le s$ requiere $m$ avances en tiempo $R$ y $m\ge c z R$, por lo que basta la cola de Poisson. Integrando en $z$ resulta $\|X_m(0)-m/c\|_2\le C U_m$. El promedio geométrico de estos mayorantes es $O(R)$ porque $N\asymp t$. Jensen y el centrado prueban la afirmación.

**Criterio suficiente de una fila.** Para el exponente cúbico basta, en cada compacto interior,
$$
 \operatorname{Cov}_\lambda(Z,D_\lambda(B))
 \le C_K\left(1+\lambda V_\lambda+\lambda^{-1/3}\right).
 \tag{EdadPendiente}
$$
En el fallo $\lambda V_\lambda\le C_K R^2/t=C_K H$ y $\lambda^{-1/3}=o(H)$, mientras que $H^2R/t=H(H^3/t)^{1/2}\gg H$. La constante frente a $\lambda V_\lambda$ puede ser arbitrariamente grande y fija. No se ha probado (EdadPendiente). Por (LeyesEdad) la distribución de $D_\lambda(B)$ es exactamente la misma en ambas probabilidades, pero esto no se extiende al par con $Z$. La igualdad condicional $\mathbb E[G_\lambda(B)\mid D_\lambda(B)]=1$ no permite quitar el peso en la covarianza.

**Versión a horizonte fijo.** La misma demostración de (LeyesEdad) se aplica a $D=Y_m$ y $G=q_m$ de [objetivo.md](objetivo.md) §28, pues sólo requiere (TransporteTiempo) y los momentos. Sea $\mathbb P_m$ la ley de densidad $q_m(B)$ respecto de la ordinaria y $M_m=X+Y_m(\theta_X B)$. Entonces
$$
 \mathbb E\operatorname{Var}(M_m\mid A)+
 \operatorname{Var}Y_{m+1}-\operatorname{Var}Y_m
 =\operatorname{Var}_m Z+2\operatorname{Cov}_m(Z,Y_m(B)).
$$
Con $M_m(1)$ la llegada prevista desde el corte uno tras revelar la primera fila, $M_m(1)-M_m$ tiene media condicional $\bar q_{m+1}(A)$ y se anula si no hubo marcas en $(0,1]$. El mismo cálculo de §5.2 da directamente
$$
 \|\bar q_{m+1}\|_2^2\le 4(e-1)\mathbb E\operatorname{Var}(M_m\mid A).
$$
Por (SuavizarEntrada) o por (PromedioReinicio), esto prueba (VarPrimera) sin mover una marca. Sumando, el término de varianzas telescopa y el costo de $\sum_{m<n}\operatorname{Var}_m Z$ se acota por $C_K\sqrt n S_n$, con $S_n^2=\sum_{m\le n}\|q_m\|_2^2$. Se absorbe y queda
$$
 S_n^2+\operatorname{Var}Y_n\le
 C_K\left(n+\left(\sum_{m<n}\operatorname{Cov}_m(Z,Y_m(B))\right)^+\right).
$$


## 7. Variación de la varianza al mover el corte a un reinicio

Además de la varianza del predictor de §5 se puede considerar la varianza condicional del viaje realizado. Tomemos $M$ geométrica con $\mathbb P(M=m)=\lambda a^m$, independiente de todos los relojes, y
$$
 U=X_M(0)-M/c,\quad
 F(A)=\mathbb E[U\mid A]=D_\lambda(A)-a/(\lambda c),\qquad
 C(A)=\operatorname{Var}(U\mid A).
$$
El centrado según el número de filas es importante para tener $\mathbb E U^2=O(R^2)$ en el récord de §6. También $\mathbb E U^{2k}=O_k(R^{2k})$ allí para cada entero $k\ge1$ por las mismas colas de §6. Con la notación de §5,
$$
 \boxed{\displaystyle
 C(A)=a\,\mathbb E_N C(\theta_X B)+
       a\,\operatorname{Var}_N(Y\mid A)+\frac{\lambda}{a}F(A)^2 .}
 \tag{VarViaje}
$$
En efecto con probabilidad $\lambda$ se recorre cero filas y el resultado es cero. Condicionado en recorrer al menos una fila, la media es $F(A)/a$. La media tras observar además el primer reloj es $X-1/c+F(\theta_X B)$, cuya varianza condicional es la de $Y$. La varianza no explicada en esa rama es $C(\theta_X B)$ por la independencia de los relojes restantes y la propiedad geométrica. Las identidades se entienden con las versiones dadas por el núcleo explícito de las siguientes filas. La finitud simultánea de los momentos de los cortes para todas las traslaciones del origen se obtiene acotando en cada intervalo compacto por los cortes en los enteros vecinos y usando (Viaje). La regla de varianza total da (VarViaje).

En particular en el fallo de la potencia tres y con $\lambda$ de §6 se debe cumplir
$$
 \mathbb E C(A)-\mathbb E C(\theta_X B)
 =J_\lambda+\frac{\lambda}{a^2}\mathbb E F^2
              -\frac{\lambda}{a}\mathbb E C
 \ \ge\ c_* H^2 R/t .
 \tag{PerdidaViaje}
$$
En efecto $J_\lambda\gtrsim H^2R/t$ por §3 y §5.2, y $\lambda\mathbb E C=O(H)$ por §6. Bastaría una pérdida $\le C_K(\lambda\mathbb E U^2+\lambda^{-1/3})$ en cada compacto. La distribución de $\theta_X B$ es singular respecto de $\pi_r$ pues tiene una marca en cero.

### 7.1. El peso de la densidad en la varianza condicional

En el peso de §5, que sí es absolutamente continuo, hay en cambio una comparación de momentos sin pérdida de escala,
$$
 \boxed{\displaystyle
 \mathbb E[G_\lambda(A) C(A)^k]\le 2^{2k}\mathbb E |U|^{2k},
 \qquad k=1,2,\ldots .}
 \tag{PesoVarianza}
$$
Damos la identidad detrás de la cota. Usamos la realización ordinaria del tándem de $M$ filas. Para cada $u$ ponemos
$$
 L(u)=X_M(u)-M/c,\qquad B_*(u)=u+F(\theta_u A).
$$
Ambas funciones son no decrecientes, la primera con la convención continua a derecha, la segunda absolutamente continua con derivada $G_\lambda(\theta_u A)$ por (Primitiva). La diferencia $L-B_*$ es estacionaria. Para $M>0$, $L$ es escalonada con cantidad localmente finita de saltos, pues sólo cambia en reinicios de la primera fila. Para $M=0$ es la identidad. Sea $\nu_L(du,dy)$ la medida sobre su gráfica completada que en cada salto en $u$ recorre con $dy$ el tramo desde $L(u-)$ hasta $L(u)$ y en el caso identidad es $du$ en $y=u$.

Para cualquier $k\ge1$ entero tenemos
$$
 \mathbb E\big[G_\lambda(A)|U-F(A)|^{2k}\big]
 = \mathbb E\int_{(0,1]\times\mathbb R}
          |y-B_*(u)|^{2k}\,\nu_L(du,dy) .
 \tag{GraficaCorte}
$$
Basta calcular la variación de $(L-B_*)^{2k+1}/(2k+1)$ de cero a uno por tramos, integrando cada salto. El término de $dB_*$ lleva signo negativo y se traslada al otro lado. La diferencia de los extremos tiene esperanza cero por estacionariedad. Los momentos utilizados son finitos por (Viaje) y $G_\lambda\in L^2$ a parámetro fijo.

En la derecha, para el término $|B_*(u)-u|^{2k}$ el resultado es $\mathbb E[G_\lambda(A)|F(A)|^{2k}]=\mathbb E |F(A)|^{2k}$. En efecto $\mathbb E[dL\mid A]=dB_*$ por (Primitiva) y se usa (LeyesEdad). Para el término $|y-u|^{2k}$ el resultado es $\mathbb E|U|^{2k}$. Para verificarlo se intercambian por traslación los intervalos unidad de la primera y la segunda coordenada de la gráfica. En un nivel $y$ de la segunda coordenada, la abscisa es el origen temporal $\Lambda_M(y+M/c)$ de (OrigenEntrada) para casi todo $y$. Dado $M=m$, el retraso hacia atrás $s-\Lambda_m(s)$ en un tiempo ordinario $s$ tiene la ley de $X_m(0)$. En efecto que el paso a la primera fila haya ocurrido más de $x$ unidades antes de $s$ equivale a que el corte desde $s-x$ todavía no haya llegado a tiempo $s$, salvo extremos nulos. Esta igualdad de leyes prueba el cálculo, incluido el centrado $m/c$. Así la desigualdad para la potencia de una suma y Jensen en $F$ dan (PesoVarianza) por (GraficaCorte).

Este transporte controla los momentos de $C$ en un tiempo ordinario inclinado por la densidad. No asegura la comparación fina de las dos medias de (PerdidaViaje), cuya segunda observación se hace en un reinicio.


## 8. Segundo momento de la edad de varias filas en la ley inclinada

Se sigue una sola trayectoria elegida en el equilibrio ordinario desde la fila cero al tiempo cero hacia el pasado, eligiendo el último reinicio en cada paso. Sea $S_i$ el tiempo transcurrido al retroceder hasta la entrada a través de $i$ filas, de modo que $S_0=0$, $S_1=Z$ y $S_i=-\Lambda_i(0)$ con los índices desplazados. El paso en que se llega a la fila $-i$ en sentido inverso usa una marca de la fila $1-i$ en tiempo $-S_i$ si $i>0$. Sea $Z_k=S_k$. Como antes $\mathbb P_\lambda$ usa el peso $G_\lambda$ de la corriente observada en cero.

**Proposición.** Bajo una potencia disponible $2<p_0\le3$ en una ampliación del compacto, con $\xi_0=(p_0+1)/(2p_0)$, para $n,k\ge1$ enteros y $0<\lambda\le1/2$ se tiene
$$
 \frac1n\sum_{i=0}^{n-1}\mathbb E
          |S_{i+k}-S_i-k/c|^2 \le C_K k^{2\xi_0},\qquad
 \boxed{\mathbb E_\lambda|Z_k-k/c|^2\le C_K k^{2\xi_0}.}
 \tag{EdadBloque}
$$
En el récord bilateral de §6, para $\lambda\asymp1/t$ y $k\ge t^{1/100}$ vale
$$
 \boxed{\displaystyle\mathbb E_\lambda|Z_k-k/c|^2\le C_K R_k^2}
 \tag{EdadRecord}
$$
con $R_k$ de [I] (EscBi). Para $1\le k<t^{1/100}$ se conserva (EdadBloque). También demostraremos una cola exponencial bajo la inclinación para $Z_k\ge C_K k$.

Por (OrigenEntrada) e independencia de las filas posteriores al corte retrospectivo,
$$
 \mathbb E_\lambda f(Z_k)=\lambda\sum_{i\ge0}a^i\,
                 \mathbb E f(S_{i+k}-S_i)
 \tag{MezclaEdades}
$$
para $f\ge0$. En efecto, una observación ordinaria tras $i$ filas selecciona como entrada una trayectoria trasladada con densidad $q_i$, como en §1. El mismo transporte conserva cualquier dato de las filas anteriores al punto de entrada, trasladado al origen seleccionado. Condicionando en todas ellas, el núcleo de las filas nuevas que transporta la medida depende sólo de la corriente de esa entrada. Aplicamos esto al tiempo de atravesar $k$ filas hacia atrás.

### 8.1. Tiempos excesivamente largos

Para constantes positivas $C_0,C,b$ localmente uniformes se cumple
$$
 \sum_{i=0}^{n-1}\mathbb P(S_{i+k}-S_i>u)\le C n e^{-b u}
 \quad (u\ge C_0 k).
 \tag{LargoEdad}
$$
Si $S_{i+k}-S_i>u$, a tiempo $w=-\lceil S_i\rceil-1$ la trayectoria está en alguna de las filas $-i-k,\ldots,-i$. En la losa desde $w-u/2$ hasta $w$ su desplazamiento fue a lo sumo $k$ para $u>4$. Es un óptimo desde el perfil de equilibrio al comienzo de esa losa. Para cada par fijo $i,w$, la existencia de un óptimo así implica el fallo de alguna de las siguientes pruebas. Se pueden tomar en rectángulos de filas a distancia a lo sumo $C L^{j+1}u$ de $-i$ y tiempos entre $w-C L^{j+1}u$ y $w$, con probabilidades $\le C e^{-b_1 2^j u}$ para $j\ge0$ y $L$ grande fijo.

* Para $s=u/2$ y una fila final fija de la lista, el máximo corregido desde la recta de pendiente $r$ vale al menos $sv(r)-\epsilon s$. Con desplazamiento $\le k$ toda contribución desde esa recta vale a lo sumo $sv(r)-4\epsilon s$, comparando con $r-d$ a $d>0$ pequeño fijo y usando $k\le 2s/C_0$. Se elige $d$, después $C_0$ grande y $\epsilon$ pequeño, pues $c$ está separado de cero. Por [C] (Gauss) se verifica salvo costo exponencial en $s$. Se exige también que el cono no supere $3s$, con el mismo tipo de costo y prueba local.
* Al comienzo de la losa, para todas las distancias enteras $l\le3s$ hasta la fila final, se pide que la diferencia de alturas corregida en $r$ tenga módulo a lo sumo $\epsilon s$. Los testigos del fallo se obtienen como en la prueba de (Local) de [palm_unidades.md](palm_unidades.md) §2, iniciando la comparación de rectas a duración $C_1s$ con perturbaciones fijas pequeñas. En efecto se eligen de módulo $<\epsilon/12$ y luego $C_1$ grande para admitir todo $l\le3s$ en (Orden). Por (Gauss) los gradientes acumulados iniciales tienen error $\le\epsilon s/2$ salvo probabilidad exponencial en $s$. Se encadenan las duraciones $C_1s L^j$ con perturbaciones reducidas por $\vartheta^j$ y $L\vartheta^4\ge2$. Los fallos tienen costo a lo sumo $C(1+L^j s)^2e^{-b_2 2^j s}$. La inclusión casi segura en la unión de testigos usa el paso al equilibrio de (Local), con los relojes dados. Cada prueba se hace local declarando fallo si el cono de los extremos excede cuatro veces la duración larga, con costo exponencial en esa duración.

Se juntan las dos pruebas iniciales con el primer enlace y se unen los fallos sobre los $O((1+u)^2)$ pares de extremos y distancias. Los polinomios se absorben en las exponenciales al reducir $b_1$. Con éxito de todas las pruebas la comparación de la primera se conserva al sustituir por el perfil ordinario y excluye el óptimo de desplazamiento pequeño. Para $u$ dado se usan tiempos deterministas y sólo una unión numerable para $i,w$.

Con $i=0$ y $k$ variable ya se deduce $\mathbb P(S_k>u)\le C e^{-b_3 u}$ para $u\ge C_0 k$. Aumentamos $C_0$ por un factor dos. Si algún intervalo contado en (LargoEdad) tiene duración $>u$ y $S_n>C_0 n$, entonces $S_{n+k}>\max(C_0 n,u)$, que cuesta $C e^{-b_3 u}$ por el primer resultado. En el resto los $-w$ se eligen en orden no decreciente entre $0$ y $C_0n+2$.

Para cada $j$ buscamos el máximo número $M_j$ de pares $(i,-w)$ con fallo de su testigo, con ambos índices en orden y primeras coordenadas separadas por más de $2C L^{j+1}u$. La cantidad de índices con fallo sobre nuestra trayectoria es a lo sumo $(1+2C L^{j+1}u)M_j$ redondeando hacia arriba, por selección desde el menor índice. Para cualquier elección determinista de $h$ pares así separados los testigos son independientes por disjunción de filas. Hay a lo sumo $(C'n/h)^{2h}$ elecciones, contando subconjuntos de índices y listas ordenadas con repeticiones de $h$ tiempos enteros. Por tanto
$$
 \mathbb P(M_j\ge h)\le
 \min\big\{1,((C'n/h)^2 C e^{-b_1 2^j u})^h\big\},\qquad
 \mathbb E M_j\le C'' n e^{-b_4 2^j u}.
$$
Para la última se suma hasta $h=2C'\sqrt C n e^{-b_1 2^j u/2}$ y luego una cola geométrica. Si el corte es menor que uno se usa desde el comienzo la serie geométrica de razón $(C'n)^2 C e^{-b_1 2^j u}$. Esto basta tras multiplicar por el costo de la separación y sumar sobre $j$, y prueba (LargoEdad). Por (MezclaEdades) y los pesos de promedios parciales de §1 queda en particular
$$
 \mathbb P_\lambda(Z_k>u)\le C e^{-b u}\qquad(u\ge C_0 k)
 \tag{LargoInclinado}
$$
uniformemente en $\lambda$. Así en (BalanceEdad) $\operatorname{Var}_\lambda Z$ está acotada por una constante independiente de $\lambda$.


### 8.2. Costo total centrado de un prefijo

Escribimos $B_s=s^{1/p_0},R_s=s^{\xi_0}$ para la prueba de (EdadBloque), y empleamos [I] (EscBi) para (EdadRecord). Ponemos $s_0=1$ en el primer caso y $s_0=t^{1/1000}$ en el segundo. En ambos se cumplen para $s\ge u\ge1$ las comparaciones
$$
 (s/u)^{1/3}\le B_s/B_u\le(s/u)^{1/2},\qquad
 (s/u)^{2/3}\le R_s/R_u\le(s/u)^{3/4},\qquad R_s^2=sB_s .
$$
En lo sucesivo tomamos $k$ grande y, en el récord, $k\ge t^{1/100}$. Definimos
$$
 Q_i=h_0(0)-h_{-i}(-S_i)+ri-v S_i .
$$
En particular $Q_0=0$. Se tiene
$$
 \mathbb E|Q_i|\le C B_{\max(i,k)}\qquad(i\ge0).
 \tag{PrefijoEdad}
$$

Para $i\le C_*s_0$ con $C_*$ grande fijo basta el costo $C(1+i)$, pues $s_0\le B_k$. En efecto los gradientes de $i$ sitios cuestan $C i$, y la corriente en un tiempo aleatorio $S_i$ cuesta $C(1+i)$ por (LargoEdad) con inicio cero y Cauchy–Schwarz en los intervalos enteros posteriores a $C_0 i$. Los momentos de la corriente en tiempo uno son localmente uniformes porque las ganancias están dominadas por la suma sobre marcas de $f(\eta)$ y se puede usar compensación, Hölder y los momentos locales. Para $i>C_*s_0$ se tiene, en todo orden fijo $l$,
$$
 \|S_i-i/c\|_l\le C_l R_i .
$$
En el primer caso es (Viaje) e inversión. En el récord se repite §6 a tiempos $s=i/c\pm zR_i$, $z\ge1$, usando $R_s\le C R_i(1+z)^{3/4}$ cuando $s\ge s_0$. En la cola inferior para $0<s<s_0$ se necesita que un camino alcance $i$ filas en tiempo $s_0$ hacia atrás desde la observación fija. Para $C_*$ grande el cono da probabilidad exponencial en $i$.

A $S_i$ reemplazado por $i/c$ en $Q_i$ el costo es $C B_i$ por el argumento característico de [objetivo.md](objetivo.md) §25.3 o por [I] (CarBi). Para explicar el uso del tiempo aleatorio, sea $J(w)$ la corriente de una fila ordinaria desde un tiempo determinista, con signo para $w<0$. Para $l$ suficientemente grande y $z\ge1$,
$$
 \left\|\sup_{|w|\le zR_i}|J(w)-vw|\right\|_l
       \le C_l z^{2/3}B_i+C_l s_0 .
 \tag{OscTiempoEdad}
$$
Para $|w|\ge s_0$ se separan un tramo característico y la oscilación espacial a distancia $\lfloor c|w|\rfloor$ por (CarBi) y (EspBi), o sus versiones de potencia fija. Esta última se estima a escala $R_y=|w|$ con $y\ge |w|$. El costo de ambos es $\le C_l B_y$. Al comparar $B_y$ con $B_i$ se puede usar $(|w|/R_i)^{1/2}$ si $|w|\le R_i$ y $(|w|/R_i)^{2/3}$ en otro caso, por las comparaciones de escalas. Así en la malla de $2^j$ tramos de $[0,zR_i]$ el máximo de los incrementos centrados cuesta a lo sumo $C_l 2^{j/l-j/2} z^{2/3}B_i$ mientras el paso sea $\ge s_0$. En la última malla el paso es menor que $2s_0$ y la monotonía temporal permite pagar por interpolación sólo $2v s_0$ además de los extremos. Si el intervalo inicial es menor que $s_0$ se usa el momento de la corriente en $s_0$ por subdivisión en tiempos unidad. Se suman los niveles y se incluye el sentido negativo. Esto demuestra (OscTiempoEdad). Aplicamos la cota a la fila $-i$ desde $-i/c$, por coronas diádicas de $|S_i-i/c|/R_i$. La cola de cualquier orden y Cauchy–Schwarz dan (PrefijoEdad) porque $s_0\le B_k$.

### 8.3. Una estimación en un bloque de $k$ filas

Consideremos exactamente $k$ filas consecutivas, numeradas de $1$ a $k$. Para $s\le w$ sea $H(s,w)$ el mejor premio en ellas que entra a la fila uno **en una marca en $s$**, avanza por todas las filas y concluye en $k$ a tiempo $w$, con $-\infty$ si no hay tal camino. Se cuenta la marca en $s$. Fijemos dos intervalos de longitud $R_k$ para $s$ y $w$ respectivamente, con la diferencia entre sus centros igual a $k/c+\ell R_k$, $\ell\in\mathbb Z$. Definimos
$$
 L_k=k/R_k\quad\text{en potencia fija},\qquad
 L_k=k^{1/10}\quad\text{en el récord},\qquad
 \varphi_k(\ell)=|\ell|\min(|\ell|,L_k).
$$
En particular $1\le L_k\le k/R_k$. Con constantes $b_5>0$ y $C$ uniformes, para
$$
 U=\sup_{s,w}\frac{H(s,w)+rk-v(w-s)}{B_k}
$$
sobre los intervalos indicados, se cumple
$$
 \boxed{\displaystyle\mathbb P(U>C-b_5\varphi_k(\ell)+z)\le C e^{-z},\quad z\ge0.}
 \tag{CajaEdad}
$$
Se toma $-\infty$ si no hay candidatos. En particular el exceso positivo sobre el umbral sin $z$ sólo depende de estas $k$ filas, aun si los intervalos son muy lejanos.

**Prueba.** Ponemos $\rho'=r+d$, donde
$$
 d=-\epsilon\operatorname{sign}(\ell)\min(|\ell|,L_k) R_k/k
$$
para $\epsilon>0$ pequeño fijo. En potencia fija dejamos margen dentro del compacto ampliado. En el récord $|d|\le\epsilon k^{-3/20}$, contenido en el margen de (RecBi) y (PuBi) porque $k\ge t^{1/100}$, $t\gtrsim H^2$ y $d_0\gtrsim H^{-1/10^8}$ en la selección de [I] §7. En ambos casos
$$
 k\Delta_{1/B_k}(\rho')\le C.
$$
Para el récord es (RecBi) y [B] en la rama cuadrática. Para $u=w-s$,
$$
 (v(\rho')-v)u-dk
 \le d(cu-k)+C d^2u
 \le B_k\big(C_2-b_6\varphi_k(\ell)\big).
$$
En la última desigualdad se usa $|u-k/c-\ell R_k|\le R_k$. El término cuadrático se acota por $C\epsilon^2 B_k\varphi_k(\ell)$ porque $L_k R_k/k\le1$. Se fija $\epsilon$ suficientemente pequeño.

Para dominar la parte aleatoria fijamos un candidato de los intervalos, elegido según los relojes de las $k$ filas. En particular se puede elegir uno que exceda cualquier umbral alcanzable para $H(s,w)+\rho' k-v(\rho')u$. Hay finitas listas de marcas en el rectángulo, y a lista fija la mejor terminación es el primer tiempo admisible, usando intervalos cerrados. Añadimos un tramo previo desde un sitio determinista de fila negativa a la fila cero en $s$ y un tramo posterior desde $k$ en $w$ a una fila determinista mayor. Los extremos temporales exteriores son los centros de los intervalos menos y más $2k$, respectivamente. Los desplazamientos exteriores se toman iguales a $\lfloor 2k v'(\rho')\rfloor$. En el tramo inicial sólo se consultan filas $\le0$. En el final se entra en la fila $k+1$ en su primera marca posterior a $w$, pidiéndola en una unidad de tiempo, y se continúa con el puente desde allí. Hasta esa entrada se puede permanecer en la fila $k$ sin usar sus cobros en el minorante.

Condicionalmente al candidato, con probabilidad al menos una constante positiva ambos tramos exteriores están disponibles y suman premio inclinado a $\rho'$ de por lo menos $v(\rho')$ por su duración total menos $C_3 B_k$. Se usan [F] (Pu) o [I] (PuBi), con duraciones comparables a $k$, error de desplazamiento $O(R_k)$, y las colas de acceso. Tras la primera marca adicional de $k+1$ se usa el reloj fresco de esa fila. Las filas exteriores son disjuntas y no intervienen en la elección. El tiempo total determinista de los tramos concatenados es $T\le Ck+(1+|\ell|)R_k$ y el destino final es fijo. En caso de candidato existe $s\le w$ y $T>0$. Por [A] (Sand) para la recta corregida en ese destino se obtiene
$$
 \mathbb P\left(\sup_{s,w}
 \frac{H(s,w)+\rho' k-v(\rho')(w-s)}{B_k}
 > C_4+C_4|\ell| R_k/k+z\right)\le C e^{-z},
$$
pues $T\Delta_{1/B_k}(\rho')\le C(1+|\ell| R_k/k)$. Para $k$ grande se absorbe $C_4|\ell|R_k/k$ en la mitad del descuento $b_6\varphi_k(\ell)$ por $R_k/k\le k^{-1/4}$. La comparación determinista anterior da (CajaEdad).

### 8.4. Suma de los descuentos

Fijado $0\le l<k$, consideramos los índices $i=l+jk<n$ y escribimos $m$ para su cantidad. Sólo nos interesan listas no vacías. Para los $m+1$ cortes, incluido el extremo $l+mk$, registramos los enteros
$$
 z_j=\left\lfloor (S_{l+jk}-(l+jk)/c)/R_k\right\rfloor,\qquad
 \ell_j=z_{j+1}-z_j.
$$
Para cada lista **determinista**, cada tramo del camino en sentido directo entre los cortes $i+k$ e $i$ está contenido en una caja de §8.3 con parámetro $\ell_j$ si la lista es la registrada. Sus filas son $-i-k+1,\dots,-i$. El paso en la marca en $-S_{i+k}$ desde la fila $-i-k$ se cuenta y la entrada a la fila $1-i$ no se cuenta. No hay simultaneidad de marcas. El premio centrado de ese tramo es $Q_{i+k}-Q_i$ porque usa el antepasado elegido. Es por tanto a lo sumo $B_k U_j$ para la variable $U_j$ de la caja.

Para cada lista los excesos $E_j=(U_j-C+b_5\varphi_k(\ell_j))^+$ son independientes por disjunción de filas, con $\mathbb E e^{E_j/2}\le C_5$. Sumando sobre todas las listas el costo de exceder el umbral, se obtiene
$$
 \mathbb P\left\{\exists\text{ lista}:\ 
 \sum_{j<m} E_j>C_6m+|z_0|+\tfrac12 b_5\sum_{j<m}\varphi_k(\ell_j)+x\right\}
 \le C_7 e^{-x/2},\qquad x\ge0 .
$$
En efecto se elige $C_6$ grande para pagar $C_5$ y la suma de $e^{-b_5\varphi_k(u)/4}$ en $u\in\mathbb Z$, acotada independientemente de $k$ porque $\varphi_k(u)\ge |u|$ en enteros. El índice inicial cuesta la suma de $e^{-|z_0|/2}$.


Aplicamos el resultado a la lista registrada e integramos. Por (Viaje) o su variante de §8.2 se tiene $\mathbb E|z_0|\le C$, usando además el costo crudo $C(1+l)$ si $l<C_*s_0$. Telescopando los premios resulta
$$
 \mathbb E\sum_{j<m}\varphi_k(\ell_j)
 \le C\left(m+1+\frac{\mathbb E|Q_l|+\mathbb E|Q_{l+mk}|}{B_k}\right)\le C' m.
$$
La última cota usa (PrefijoEdad) y $B_{(m+1)k}/B_k\le(m+1)^{1/2}$. Así no se pierde nada en la elección de tiempos aleatorios en las cajas. Sumamos sobre todos los residuos no vacíos y ponemos $d_i=|S_{i+k}-S_i-k/c|/R_k$. Como $|d_i-|\ell_j||\le1$, queda
$$
 \sum_{i<n}\mathbb E\min(d_i^2,L_k d_i)\le C n .
 \tag{DescuentoEdad}
$$

En potencia fija, si $S_{i+k}-S_i\le C_0k$ entonces $d_i\le(C_0+1/c)L_k$. En lo demás (LargoEdad) integrado ya paga la suma de los cuadrados a costo $O(n)$ tras dividir por $R_k^2$. Se obtiene la primera parte de (EdadBloque). Para $k$ acotado basta (LargoEdad) y el costo constante en su complemento. Aplicando (MezclaEdades) y la representación de los pesos geométricos como mezcla de promedios parciales de §1 se completa (EdadBloque).

En el récord aplicamos lo mismo a (DescuentoEdad) hasta $d_i\le L_k=k^{1/10}$. Para la parte faltante miramos la ley inclinada directamente. Si $d=|Z_k-k/c|/R_k$, entonces
$$
 \mathbb E_\lambda[d^2\mathbf1_{\{d>L_k\}}]\le
 \|G_\lambda\|_2\ (\mathbb E d^{4+l})^{1/2} L_k^{-l/2}
 \le C_l t^{1/2} k^{-l/20}
$$
para todo $l$ fijo grande. Aquí $\|G_\lambda\|_2\le C t^{1/2}$ por (ResolventeEntrada) aplicado sólo a la potencia previa y $\lambda\asymp 1/t$. El momento ordinario de $Z_k$ se controla por la inversión de §8.2. Se elige $l>1000$ y se usa $k\ge t^{1/100}$. Resulta (EdadRecord). En particular para $k\ge t^{1/100}$,
$$
 |\operatorname{Cov}_\lambda(Z_k,D_\lambda(B))|
 \le C_K R_k R
 \tag{EdadLarga}
$$
por (LeyesEdad) y §6. A $k\asymp t$ el cociente de esta cota por $k$ ya es $O(H)$.


## 9. Telescopar la covarianza y el término que falta

Consideremos el fallo de la potencia tres, con el récord de §6, $N\asymp t$ y $\lambda=1/N$. Tomemos $F=D_\lambda-\overline D_\lambda$, $G=G_\lambda$, y para $i\ge0$ pongamos
$$
 F_i=F(\theta_{-S_i} B_{-i}),\qquad
 U_i=S_i-i/c,\qquad U'_k=U_{2k}-U_k,\qquad
 C_k=k^{-1}\mathbb E_\lambda[F_0 U_k]\quad (k\ge1).
$$
Aquí $B_j$ es la corriente de la fila $j$ anclada en cero. En esta sección la letra $F$ usa el centrado en la media. Se tiene $C_1=\operatorname{Cov}_\lambda(Z,D_\lambda(B))$ por (LeyesEdad). Fijemos $L$ con $2^L\le t<2^{L+1}$. Escribimos $k$ diádico para recorrer $1,2,\ldots,2^{L-1}$ en potencias de dos. Definimos
$$
 P_k=\begin{cases}
 k^{\xi_0},&k<t^{1/100},\\
 R_k,&k\ge t^{1/100}.
 \end{cases}
$$
En particular, por §8,
$$
 \mathbb E_\lambda U_k^2\le C P_k^2,\qquad
 \sum_{k\ \mathrm{diádico}}\!\left(
     P_k^2/k+\sqrt{\lambda k}\,R P_k/k\right)\le C H .
 \tag{SumaEscalasEdad}
$$
En la segunda cota usamos $R_k/R\le(k/t)^{2/3}$ para $k\le t$, $\lambda\asymp t^{-1}$ y $R^2/t=H$. La suma de las escalas menores que $t^{1/100}$ cuesta a lo sumo $C(t^{1/200}+\sqrt H\,t^{1/400})=O(H)$ por $\xi_0\le3/4$ y $H\ge t^{1/3}$.

### 9.1. El costo de interrumpir la mezcla geométrica

La distribución del ambiente desplazado al ancestro tras $k$ filas bajo $\mathbb P_\lambda$ tiene densidad
$$
 \mathsf T^k G=a^{-k}(G-B_k^*),\qquad B_k^*=\lambda\sum_{i<k}a^i q_i .
$$
Se trata de una densidad en la corriente y todos sus datos anteriores en la dirección de filas. Se prueba como (MezclaEdades) usando $q_{i+k}$ en vez de $q_i$. En particular $\mathsf T^k G\le C G$ para $k\le t$. En la media incompleta también se cumple
$$
 \mathbb E[B_k^*(B_0) U_k^2]\le C\lambda k P_k^2.
 \tag{MezclaCorta}
$$
Para $k<t^{1/100}$ basta la primera cota de (EdadBloque) en $n=k$. Para el resto se usa (DescuentoEdad) en $n=k$, con pesos $\le\lambda$, y la cola hasta el final de §8.4 con $l$ grande, por ejemplo $l=4000$, pues $B_k^*\le G$ y $k^{-200}t^{1/2}\le C\lambda k$ cuando $k\ge t^{1/100}$ y $t$ grande.

Por consiguiente
$$
 \mathbb E_\lambda[F_k U'_k]
 =a^{-k}\left(k C_k-\mathbb E[B_k^*(B_0) F_0 U_k]\right)
 =k C_k+O(\sqrt{\lambda k}\,R P_k).
$$
Se usa Cauchy–Schwarz con (MezclaCorta), $\mathbb E_\lambda F_0^2\le C R^2$ y $a^{-k}-1=O(\lambda k)$. En $2kC_{2k}$ separamos ahora las dos mitades del viaje,
$$
 C_k-C_{2k}=\frac{\mathbb E_\lambda[(F_k-F_0)U'_k]}{2k}
             +O\left(\sqrt{\lambda k}\,R P_k/k\right).
$$
Definamos $\Delta_k=U_k+F_0-F_k$. Por $\mathbb E_\lambda(U'_k)^2\le C P_k^2$, que sigue de $\mathsf T^kG\le CG$, la corrección $U_k$ cuesta $O(P_k^2)$ en el numerador. Por (EdadLarga), $|C_{2^L}|\le C H$. Sumando queda
$$
 \boxed{\displaystyle
 C_1=-\sum_{k\ \mathrm{diádico}}\frac{1}{2k}
                   \mathbb E_\lambda[\Delta_k U'_k]+O(H).}
 \tag{TelescopioEdad}
$$
La mejora en escalas largas de §8 por sí sola no descarta la acumulación de los términos de signo negativo en la derecha.

### 9.2. Una derivada en el tiempo de partida

Para $k$ filas ordinarias desde una entrada $A=B_{-k}$ hasta una salida $B=B_0$, sea $X_k(s)$ la llegada desde $s$ y definamos
$$
 L_k(s)=X_k(s)-k/c+F(\theta_{X_k(s)}B),\qquad
 m_k(A)=\mathbb E[L_k(0)\mid A],\qquad
 j_k(A)=\operatorname{Var}(L_k(0)\mid A).
$$
La esperanza y la varianza condicional promedian los $k$ relojes frescos con la versión explícita. Para cualquier $l\ge1$ entero, sea $\mu_l$ la ley de la corriente en la llegada de un corte ordinario tras $l$ filas según [objetivo.md](objetivo.md) §29.4. Abreviamos $\pi=\pi_r$. En las $l$ filas anteriores a $A$ denotemos por $W_l(s)$ la edad de su origen, observada en $s$, menos $l/c$. Entonces
$$
 \boxed{\begin{aligned}
 \mathbb E_\lambda[\Delta_k(U_{k+l}-U_k)]
  ={}&\mathbb E[(\mathsf T^kG)(A)\,(m_k(A)-F(A))\, W_l(0)]\\
     &+\tfrac12(\mu_l j_k-\pi j_k) .
 \end{aligned}}
 \tag{DefectoEdad}
$$

**Justificación.** En una realización fija, $L_k(s)$ es una función escalonada no decreciente, con saltos sólo en marcas de la primera fila nueva. El incremento en un salto se obtiene aplicando (Primitiva) a la llegada. Por inversión, las medidas $dL_k$ y $d(L_k^2/2)$ son los transportes desde el tiempo $v$ de salida al tiempo $s=\Lambda_k(v)$ de las medidas
$$
 G(\theta_v B)\,dv,\qquad
 (v-k/c+F(\theta_v B)) G(\theta_v B)\,dv
$$
respectivamente. Para la segunda se usa la regla de la cadena en la primitiva continua a tiempo de salida antes del transporte. Al proyectar en toda la historia de las filas hasta $-k$, la primera medida tiene densidad $(\mathsf T^kG)(\theta_s A)$ por (OrigenEntrada) con peso terminal, como en [fase_cola.md](fase_cola.md) §6. La segunda medida proyectada es también absolutamente continua. En efecto en cada ambiente fijo y en cada compacto de tiempos de partida su variación está dominada por $dL_k$ por el máximo local del módulo de $L_k$ incluidos los extremos laterales. Aplicamos esto en el núcleo condicional explícito, truncando primero ese máximo. El núcleo sólo utiliza $A$ y los relojes posteriores nuevos. Así las esperanzas de $L_k(s)$ y $L_k(s)^2$ dadas las filas hasta $-k$ son absolutamente continuas en $s$. Esta afirmación se obtiene integrando las medidas proyectadas en intervalos y usando la versión continua a derecha, con convergencia dominada en compactos.

Para los momentos necesarios basta fijar $k,l,\lambda$. Las normas de todo orden de $X_k(s)$ están controladas a tiempos fijos por (Viaje). Para evaluar $F$ en ese instante aleatorio se usa que $s+F(\theta_s B)$ es no decreciente y por tanto el máximo de $|F|$ sobre $[-j,j]$ está dominado por los valores absolutos de los extremos más $2j$. Se suma sobre los valores de $\lceil |X_k(s)|\rceil$ por Cauchy–Schwarz y los momentos de todo orden. La monotonía de $L_k$ da también el control en compactos necesario. Análogamente $W_l$ tiene todos los momentos en el supremo local pues $s-W_l(s)$ es no decreciente y se tiene la igualdad en ley por inversión. Los momentos de $j_k$ en $\mu_l$ son finitos por torre y el mismo argumento para $X_{k+l}$ observando primero $l$ filas.

En la segunda medida proyectada, restamos $s+F(\theta_s A)$ veces la primera. Dado que la media condicional de $L_k(s)$ es $s+m_k(\theta_s A)$ y su varianza es $j_k(\theta_s A)$, la medida resultante es
$$
 (m_k-F)(\theta_s A)(\mathsf T^kG)(\theta_s A)\,ds
       +\tfrac12\,d(j_k(\theta_s A)).
$$
Multiplicamos por $W_l(s)$ e integramos en $0<s\le1$. La esperanza del transporte inicial equivale a la de los mismos pesos con $0<v\le1$ porque al restar la primera medida con su factor el integrando ya es covariante ante traslaciones de tiempo. Esa esperanza es exactamente el lado izquierdo de (DefectoEdad). En el último término integramos por partes usando continuidad de la varianza condicional,
$$
 d W_l(s)=ds-d\Lambda_l^{\rm ant}(s)
$$
donde $\Lambda_l^{\rm ant}$ es el origen temporal en las $l$ filas previas. La esperanza del término de borde se anula por estacionariedad y (PesoInverso) de §29.4 de la nota principal da $(\mu_l j_k-\pi j_k)/2$. Esto prueba la identidad.


### 9.3. La parte acumulada que se cancela

En (DefectoEdad) tomamos $l=k$. Se cumple
$$
 \left(\mathbb E[G(A)|m_k(A)-F(A)|^2]\right)^{1/2}
 \le C\sqrt{\lambda k}\,R\qquad(1\le k\le t).
 \tag{CentroEdad}
$$
Para ver la cancelación escribimos $F_*(A)=D_\lambda(A)-a/(\lambda c)$, que es el centrado de §7. Por prolongación independiente con una cantidad geométrica de filas,
$$
 m_k(A)-F(A)=(a^{-k}-1)F_*(A)-
     a^{-k}\lambda\sum_{i<k} a^i (Y_i(A)-i/c).
$$
En efecto $a^{-k}\lambda\sum_{i\ge k}a^i(i/c)=k/c+a/(\lambda c)$ y los términos lineales quedan cancelados. El primer sumando cuesta $C\lambda k R$ en la norma ponderada por (LeyesEdad) y §6. Para el segundo usamos Cauchy–Schwarz en los pesos, con costo $\sqrt{\lambda k}$, y después Jensen. La suma completa de los cuadrados tiene media ponderada acotada por
$$
 \mathbb E\big[G(A)\mathbb E[(X_M(0)-M/c)^2\mid A]\big]
  =\mathbb E[G(A) C(A)]+\mathbb E[G(A)F_*(A)^2]\le C_K R^2
$$
por (PesoVarianza) y (LeyesEdad). Aquí $M$ geométrica y $C(A)$ son los de §7. Esto demuestra (CentroEdad).

Usando $\mathsf T^kG\le C G$ para $k\le t$ y la segunda norma de $W_k(0)$ en ese peso, de (SumaEscalasEdad) y (TelescopioEdad) concluimos
$$
 \boxed{\displaystyle
 \operatorname{Cov}_\lambda(Z,D_\lambda(B_0))
 =\tfrac14\sum_{k\ \mathrm{diádico}}\frac{\pi j_k-\mu_k j_k}{k}
       +O_K(H) .}
 \tag{SumaSesgoEdad}
$$
La parte debida al cambio de centro y a las demoras previas del número geométrico ya tiene la cota deseada. El remanente es una diferencia entre dos medias de la misma varianza de $k$ filas, determinada en la entrada ordinaria y en la llegada de otro viaje de $k$ filas. En particular $j_1$ tiene media $J_\lambda$. Por (BalanceEdad), (LargoInclinado) y $\lambda V_\lambda=O(H)$,
$$
 \pi j_1=2\operatorname{Cov}_\lambda(Z,D_\lambda(B_0))+O_K(H).
$$
Al pasar el primer nivel al otro lado se deduce que en el fallo cúbico necesariamente
$$
 \sum_{\substack{k\ \mathrm{diádico}\\ k\ge2}}
       \frac{\pi j_k-\mu_k j_k}{k}
       \ge 2\operatorname{Cov}_\lambda(Z,D_\lambda(B_0))-O_K(H)
       \gg H .
$$
La última desigualdad usa (FalloEdad). No alcanza con reemplazar la covarianza de una fila por $C_{2^L}$ de tamaño $O(H)$ y omitir el término de cambio de ley en la integración por partes.

### 9.4. Una obstrucción al uso de la suma sin controlar el sesgo

La diferencia de (SumaSesgoEdad) también se puede reconstruir por la regla de varianza total. Sea $\mathcal R_k L(A)=\mathbb E[L(\theta_{X_k(0)} B)\mid A]$ en el tándem de $k$ filas desde $A$ a $B$. Entonces exactamente
$$
 j_{2k}(A)=\mathcal R_k j_k(A)
     +\operatorname{Var}\!\left(
        X_k(0)-k/c+m_k(\theta_{X_k(0)}B)\ \middle|\ A\right).
$$
Se revela la primera mitad del tándem de $2k$ filas y se usa la independencia de la segunda mitad. La media de $\mathcal R_k j_k$ es $\mu_k j_k$. Así, incluso si en el segundo sumando se pudiera reemplazar $m_k$ por $F$ con errores sumables a escala $H$, resultaría para el remanente
$$
 \sum_{k\ \mathrm{diádico}}
 \frac{2\pi j_k-\pi j_{2k}}{k}
       =2\pi j_1-\frac{2\pi j_{2^L}}{2^L}.
$$
El primer término es ya el costo buscado, y no se obtiene un nuevo mayorante. La sustitución de funciones bajo $\mu_k$ tampoco se deduce de (CentroEdad), que controla el cambio de centros bajo una densidad en tiempo ordinario. Sigue faltando una comparación entre las observaciones de las varianzas en esos dos regímenes.


## 10. Mejora a momentos superiores en la ley de los orígenes

Las cotas (EdadBloque) en potencia disponible y (EdadRecord) en sus rangos respectivos se extienden a cualquier orden fijo $q\ge1$,
$$
 \|Z_k-k/c\|_{L^q(\mathbb P_\lambda)}\le C_{K,q} R_k .
 \tag{MomentosEdad}
$$
Nuevamente $R_k=k^{\xi_0}$ en potencia fija. Damos el argumento porque Cauchy–Schwarz directo con la densidad perdería una potencia de $\lambda$ a escalas intermedias. Se combina el control del número de celdas que recorre el óptimo con una prueba de desvío en el punto medio entre dos extensiones de ese óptimo.

### 10.1. Desviación a distancia proporcional al tiempo

Previamente en ambos regímenes, para cualquier $\delta>0$ pequeño fijo,
$$
 \mathbb P_\lambda(|Z_k-k/c|>\delta k)\le C_\delta e^{-b_\delta k}.
 \tag{LinealEdad}
$$
Es una modificación de §8.1. Para un tramo $S_{i+k}-S_i>(1/c+\delta)k$ se considera la losa de duración $s=(1/c+\delta/2)k$ hacia atrás desde el tiempo entero $w=-\lceil S_i\rceil-1$. Basta $k$ grande. La fila final está en $[-i-k,-i]$ y el desplazamiento es a lo sumo $k$, que queda por debajo de $cs$ por una cantidad lineal en $s$. Si el tramo es $<(1/c-\delta)k$, se toma $w=-\lfloor S_i\rfloor$ y $s=(1/c-\delta/2)k$. El desplazamiento hacia atrás en la losa es al menos $k$ y supera a $cs$ por una cantidad lineal. Para acotar la lista de filas finales en este caso exigimos que el cono de avances desde la fila $-i$ en la unidad de tiempo que termina en $w$ no supere $k$. El fallo tiene probabilidad exponencial para cada par fijo $i,w$ y es testigo del mismo tipo que los de §8.1. En el éxito la fila final está entre $-i$ y $-i+k$.

En ambos casos se aplican las pruebas de §8.1 con sesgo de pendiente hacia abajo para desplazamientos cortos y hacia arriba para largos. En efecto se cambia $r$ por $r\pm d$ con $d$ pequeño según la desviación proporcional y se usan las dos cotas de (CU). A tiempo y filas deterministas, cada prueba tiene los mismos tipos de rectángulo y probabilidad que allí con $k$ en lugar de $u$. El conteo de listas ordenadas de pares en cada escala y el uso de $\mathbb P(S_n>C_0 n)$ dan
$$
 \sum_{i<n}\mathbb P(|S_{i+k}-S_i-k/c|>\delta k)\le C n e^{-b k}
 \qquad(n\ge k).
$$
Si $n<k$ se usa la cota para $n=k$ y se absorbe el factor $k$ en la exponencial. Se concluye con (MezclaEdades).

### 10.2. Prueba en cajas de dos bloques

Fijamos $1<\gamma<2^{1/10}$, por lo que $\gamma 2^{3/4}<2$. Consideramos
$$
 z_0\le z\le\delta k/R_k
 \quad\text{y en el récord además}\quad z\le k^{1/10}
$$
con $z_0$ grande fijo y $\delta$ pequeño fijo. Si
$$
 \begin{split}
 |S_{i+k}-S_i-k/c|&>z R_k,\\
 |S_{i+2k}-S_i-2k/c|&\le\gamma z R_{2k},
 \end{split}
 \tag{ParejaEdad}
$$
el paso intermedio en $-S_{i+k}$ difiere del promedio de los tiempos extremos en al menos $b zR_k$, para $b=1-\gamma 2^{3/4}/2>0$. Registramos los dos tiempos extremos en intervalos de longitud $R_k$ como en §8.4. Para cada par de celdas determinista compatible con la segunda condición existe un suceso de los relojes en las $2k$ filas $-i-2k+1,\ldots,-i$ de probabilidad $\le C_l z^{-l}$ para cada $l$ fijo, necesario para (ParejaEdad) con esos registros.

**Demostración.** Consideremos el camino desde la primera fila de la lista inmediatamente después de la marca de tiempo $-S_{i+2k}$ hasta la última en $-S_i$. Tras excluir la marca inicial es óptimo con esos extremos. Comparamos con dos puentes, uno que comienza y termina en los extremos temporales inferiores de las celdas y otro en los superiores, con las mismas filas. Si un óptimo del interior atraviesa la fila intermedia demasiado temprano, existe un óptimo del puente de tiempos inferiores que la atraviesa a más tardar en ese instante, siempre que el puente sea accesible. En efecto, si el camino testigo es el más temprano en entrar en esa fila, su orden espacial respecto del competidor se invierte entre el comienzo común de la superposición de tiempos y el instante de su paso, y de nuevo entre el paso y el fin de la superposición. Entre los dos encuentros se intercambian los tramos. Los dos tramos tenían el mismo premio por optimalidad, y se conserva el paso temprano en el puente inferior. Para formalizar el argumento basta examinar las posiciones **inmediatamente después** del paso del testigo. Si el competidor ya está en la fila alcanzada o más a la derecha, su paso ya fue temprano. En caso contrario hay un encuentro anterior y otro posterior por avances unitarios. El paso en cuestión es la entrada en la fila $-i-k+1$. El instante está en la superposición, por la desviación temprana y la elección de $\delta$. Para un paso tardío se usa el puente de tiempos superiores y las posiciones inmediatamente antes del paso. La igualdad de las filas al principio y al final de cada puente da los órdenes necesarios en los extremos de la superposición.

Esos puentes fijos tienen duración $w=2k/c+O(zR_k)$ y desplazamiento $2k-1$. Por (CU) existe una pendiente $r'$ con $v'(r')=(2k-1)/w$, a distancia $O(zR_k/k)$ de $r$, en el margen de §8.3. Las celdas sólo desplazan los puntos medios hasta $R_k$, de modo que basta excluir en cada puente fijo pasos desviados del punto medio en al menos $b zR_k/2$. Por ejemplo si el paso fue temprano, a tiempo $w/2-b zR_k/4$ desde el comienzo el desplazamiento es al menos $k$, superando el característico a pendiente $r'$ por al menos $b' zR_k$ con $b'>0$ fijo. Para el tardío se usa $w/2+b zR_k/4$ y el signo contrario. Ambos cortes quedan a duraciones comparables a $k$ de los extremos.

El déficit del premio del puente inclinado a $r'$ respecto de $wv(r')$ tiene momentos a escala $B_k$ en acceso por [F] (Pu) o [I] (PuBi), con probabilidad exponencial de falta de acceso. Un camino de desplazamiento inicial $j$ hasta el corte $u$ tiene premio inclinado total a lo sumo
$$
 W^{\rightarrow}_{u}(r'+d)-dj+W_{w-u}^{\leftarrow}(r'),
$$
donde el primero es el premio máximo con suplemento lineal desde la fila inicial y el segundo desde la recta al destino fijo, con las correcciones de pendiente por desplazamiento. Elegimos $|d|=\epsilon z R_k/k$ con el signo del desvío y $\epsilon$ pequeño. El costo determinista frente a $wv(r')$ es a lo sumo $Ckd^2-|d|b'zR_k\le-b''z^2B_k$. Por [A] (Sand) y la presión a parámetro $1/B_k$ como en §8.3, cada exceso sobre la media lineal correspondiente tiene cola $Ce^{-x}$ a umbral $xB_k$. Para el máximo con suplemento desde una entrada fija se usa la representación como máximo de dos vecinos de una recta reflejada de [objetivo.md](objetivo.md) §27.2, con ajustes constantes. Se puede completar por relojes exteriores independientes para estas cotas. El suceso de que alguno de los dos puentes fijos carezca de acceso o tenga un óptimo desviado sólo depende de las $2k$ filas. La suma de las excepciones da la probabilidad anunciada.


### 10.3. Contar pocos testigos y subir de escala

Para $n\ge k$ fijemos $0\le l<k$ y miremos los índices $i=l+jk<n$, con $0\le j<m_l$. Los registros $z_j$ de §8.4 se prolongan hasta $m_l+1$. Por la cota de entropía de §8.4 aplicada a $m_l+1$ tramos, y $\varphi_k(x)\ge|x|$ para $x$ entero, se cumple
$$
 \mathbb E\left(|z_0|+\sum_{j=0}^{m_l}|z_{j+1}-z_j|\right)\le C m_l.
$$
La prueba fue para cada lista de un solo residuo y no se necesita haber retirado la truncación del récord.

Fijado $p'>0$ pagamos un evento de probabilidad $\le C z^{-p'}$ para que la cantidad entre paréntesis no supere $z^{p'}m_l$. Si hay $2h-1$ o más índices en (ParejaEdad) se pueden elegir $h$ de la misma paridad. Sus cajas de $2k$ filas son disjuntas. Las listas de $h$ índices y sus pares de registros admisibles son a lo sumo
$$
 (C z^{p'}m_l/h)^{3h}.
$$
En efecto los índices cuestan $\binom{m_l}{h}$. Los $2h$ registros, leídos en orden, son enteros con variación total desde cero a lo sumo $z^{p'}m_l$, incluidos los que se repiten en las uniones. Se cuentan las diferencias por composiciones débiles de sus módulos y los signos. Para toda lista determinada los fallos de las pruebas de §10.2 son independientes, con costo conjunto $\le(C_d z^{-d})^h$ para $d$ tan grande como sea necesario. Al sumar en $h$ como en §8.1 y elegir $d$ grande en función de $p'$, la cantidad esperada de índices en (ParejaEdad) es a lo sumo $C_{p'}m_l z^{-p'}$. Se incluye el costo de retirar la cota de variación, multiplicado por el número de índices. Sumando en los residuos se obtiene $C_{p'} n z^{-p'}$.


Cuando $n<k$, para cada $i<n$ el registro inicial $z_0$ con residuo $i$ tiene todos los momentos uniformes por §8.2, pues $s_0\le R_k$ y el costo crudo de la duración es $C_q(1+i)$ en cada norma por (LargoEdad). Salvo costo $C_{p'} z^{-p'}$ tiene módulo $\le z$. La segunda condición de (ParejaEdad) fuerza al último registro a estar a distancia $\le C z$ del primero, por lo que una unión sobre $C(1+z)^2$ pares de celdas da la misma cota final.

Por (MezclaEdades), poniendo $P_k(z)=\mathbb P_\lambda(|Z_k-k/c|>zR_k)$ se obtiene
$$
 P_k(z)\le C_{p'}z^{-p'}+P_{2k}(\gamma z).
$$
Se puede iterar sin salir del rango de §10.2, pues $2k/R_{2k}\ge 2^{1/4} k/R_k$ y $\gamma<2^{1/10}$. El último término tiende a cero por (EdadBloque) o (EdadRecord), así que $P_k(z)\le C'_{p'} z^{-p'}$. El umbral inferior de §10.2 es una constante determinista, distinta del registro inicial $z_0$.

Para $z\ge\delta k/R_k$ hasta $z=C'k/R_k$ con $C'$ grande fijo basta (LinealEdad), y a partir de allí se usa (LargoInclinado). En el récord, si $z\ge k^{1/10}$ y $k\ge t^{1/100}$ también se puede usar directamente Cauchy–Schwarz con $\|G_\lambda\|_2\le C\sqrt t\le C z^{500}$ y la cola ordinaria de todo orden de §8.2. Para $k$ pequeño fijo se usa (LargoInclinado). Integrando con $p'>q$ resulta (MomentosEdad).



## 11. Separar el centro de cada salto de su tamaño

Seguimos en la sucesión hipotética de fallo cúbico de §9, con la notación de esa sección. Se obtiene una condición suficiente que sólo mira la asimetría de los saltos de una predicción. La magnitud de sus fluctuaciones sin centrar ya contiene la dificultad original, incluso con una sola fila.

### 11.1. Una identidad de energía en la gráfica de las llegadas

Fijemos $k\ge1$, y escribamos
$$
 \widehat G_k=\mathsf T^k G,\qquad
 M_k(s)=s+m_k(\theta_s A)=\mathbb E[L_k(s)\mid A].
$$
En particular $M_k$ es absolutamente continua y $dM_k(s)=\widehat G_k(\theta_s A)\,ds$ por §9.2. En cada marca $s$ de la primera fila nueva ponemos
$$
 d_s=L_k(s)-L_k(s-),\qquad e_s=(L_k(s)+L_k(s-))/2-M_k(s).
$$
En esta sección las sumas en $s$ se refieren a las marcas de esa fila en $(0,1]$, de intensidad uno independiente de la entrada. En una marca que no cambia la llegada se tiene $d_s=0$.

Definimos $h_k$ en la ley $\widehat G_k\,d\pi$ de la entrada por
$$
 \int u(A)h_k(A)\widehat G_k(A)\,d\pi(A)
   =\mathbb E\sum_s u(\theta_s A)d_s e_s
 \quad (u\text{ acotada y medible}).
 \tag{CentroSalto}
$$
Es la media condicional de $e_s$ ponderando cada marca por su salto y viendo la entrada completa trasladada a esa marca. El peso empujado a la entrada es $\widehat G_k\,d\pi$ por la fórmula para $dM_k$. En particular tiene masa uno. Se cumple
$$
 \begin{aligned}
 d j_k(\theta_s A)&=2 h_k(\theta_s A)\widehat G_k(\theta_s A)\,ds,\\
 \mathbb E_{\widehat G_k}[h_k\mid j_k]&=0 ,\\
 \int \widehat G_k j_k\,d\pi
 &=\int \widehat G_k h_k^2\,d\pi
   +\mathbb E\sum_s d_s\big(e_s-h_k(\theta_s A)\big)^2
   +\tfrac1{12}\mathbb E\sum_s d_s^3 .
 \end{aligned}
 \tag{EnergiaSalto}
$$
Además
$$
 \mathbb E\sum_s d_s^3\ \ge\ \int \widehat G_k^3\,d\pi .
 \tag{CuboSalto}
$$
El miembro de la izquierda no cobra nada en las marcas donde no se produce salto, pero el de la derecha usa la densidad puntual sin promediar en tiempo.

**Demostración.** A $\lambda,k$ fijos, los momentos locales de todo orden de los supremos de $L_k,M_k$ son finitos por §9.2. Para la primera igualdad calculamos la variación de $(L_k-M_k)^2$ entre dos tiempos. La parte continua es $-2(L_k-M_k)dM_k$, cuya media condicionada en $A$ se anula. Por los saltos queda $2\sum_s d_s e_s$. Para precisar la proyección en toda la recta se usa la siguiente observación. La medida de los pares $(s,\theta_s A)$ con peso $d_s e_s$, en esperanza y sin limitar $s$ a la unidad, es $ds$ por la medida de (CentroSalto), por estacionariedad en la primera coordenada. La afirmación vale primero para las dos partes de signo fijo. Al aplicar la transformación inversa $(s,C)\mapsto (s,\theta_{-s}C)$ queda la primera igualdad de (EnergiaSalto), en todos los intervalos a la vez por continuidad. Integrando la diferencial de una primitiva de una función continua acotada de $j_k$ se obtiene la segunda por estacionariedad.

Para la tercera miramos la variación de $(L_k-M_k)^3/3$. En una marca se suma $d_s e_s^2+d_s^3/12$ y la parte continua es $-(L_k-M_k)^2 dM_k$. La esperanza de la variación total es cero por estacionariedad de la diferencia. El término continuo se promedia condicionando en $A$, y en el de $d_s e_s^2$ usamos la proyección de (CentroSalto). Esto prueba (EnergiaSalto). Para (CuboSalto) consideramos la probabilidad que cuenta cada marca una vez en la unidad y promedia sobre el ambiente, antes de aplicar el peso $d_s$. Bajo ella $\theta_s A$ tiene ley ordinaria y $\mathbb E[d_s\mid\theta_s A]=\widehat G_k(\theta_s A)$, por la independencia del reloj de la primera fila y la media de $dL_k$. Basta Jensen en esa probabilidad.

En particular para $k=1$, puesto que $\widehat G_1=(G-\lambda)/a$, se tiene
$$
 \int G j_1\,d\pi
 \ \ge\ \frac1{12 a^2}\int(G-\lambda)^3\,d\pi
 \ \ge\ \frac{(\|G\|_2^2-2\lambda+\lambda^2)^2}{12a^3}.
 \tag{ObstaculoSalto}
$$
Para la última desigualdad, bajo la probabilidad de peso $\widehat G_1$ se tiene por Jensen $\pi\widehat G_1^3\ge(\pi\widehat G_1^2)^2$. Por tanto pedir que la raíz de $\pi(G j_1)$ sea $O(H)$ ya obliga a la cota deseada de $\|G\|_2^2$ en el récord. Lo mismo sucede si se pide ese control para la fluctuación completa $\|\Delta_1\|_{L^2(\mathbb P_\lambda)}$, pues
$$
 \mathbb E_\lambda|\Delta_k|^q
   = \mathbb E[G(A)|L_k(0)-F(A)|^q]\qquad(q\ge1)
 \tag{FluctuacionSalto}
$$
por (DosSesgosFase) de [fase_cola.md](fase_cola.md) §5 tras centrar por $k/c$, y la segunda potencia en la derecha domina $\pi(G j_k)$ en esperanza. La identidad sigue integrando una primitiva del test de la diferencia sobre la gráfica, de forma que al pasar de salida a entrada la derivada de $s+F$ aporta precisamente $G$. Estas cotas inferiores proceden del **último** término en (EnergiaSalto). No exigen nada al primer término.

De hecho la obstrucción para la fluctuación completa ya vale en **primera norma y para todo bloque**, con pérdida constante. En (FluctuacionSalto) a $q=1$ usamos la traslación temporal para reemplazar el valor en cero por la integral de
$$
 G(\theta_s A)|L_k(s)-s-F(\theta_s A)|
$$
en $0<s\le1$. Si la primera fila nueva no tiene marcas en ese intervalo, $L_k(s)$ es constante durante él para cualquier $k\ge1$. Por cambio de variable $u=s+F(\theta_s A)$, de diferencial $G(\theta_s A)\,ds$, la integral es en ese caso al menos $\bar G(A)^2/4$, con $\bar G$ de §4.1. Es el mínimo de la integral de la distancia a un punto en un intervalo de longitud $\bar G(A)$. El silencio tiene probabilidad $1/e$ independiente de $A$. Por (UnidadEntrada),
$$
 \inf_{k\ge1}\mathbb E_\lambda|\Delta_k|
     \ge \|\bar G\|_2^2/(4e)\ge c_K\|G\|_2^2 .
 \tag{ModuloSalto}
$$
Por eso importa qué parte de la fluctuación se proyecta en la correlación.

### 11.2. La parte que interesa en la covarianza

En la ley ordinaria de $k$ filas anteriores a la entrada $A$ ponemos
$$
 w_k(A)=\mathbb E[W_k(0)\mid A].
$$
Aquí $W_k$ es la edad centrada de §9.2. Se tiene
$$
 \boxed{\displaystyle
 \operatorname{Cov}_\lambda(Z,D(B_0))
 =-\sum_{k\ \mathrm{diádico}} \frac1{2k}\int
         \widehat G_k h_k w_k\,d\pi + O_K(H).}
 \tag{AsimetriaSalto}
$$
En efecto en (SumaSesgoEdad) se usa la primera igualdad de (EnergiaSalto), pues $\mathbb E\int_{(0,1]}W_k(s)\,d j_k(\theta_s A)=\mu_k j_k-\pi j_k$ por la integración por partes de §9.2. Se puede restar de $w_k$ una función arbitraria de $j_k$ con tal de mantener la integrabilidad, por la segunda igualdad de (EnergiaSalto).

En particular basta demostrar para algún $1<q\le2$ fijo y para los diádicos del récord
$$
 \boxed{\displaystyle
 \|h_k\|_{L^q(\widehat G_k\,d\pi)}
       \le C_{K,q}\big(H+\sqrt{kH}\big).}
 \tag{HipCentroSalto}
$$
La condición es adicional. Para verificar la suficiencia, con $q'=q/(q-1)$ tenemos
$$
 \|w_k\|_{L^{q'}(\widehat G_k\,d\pi)}\le C_{K,q'} P_k
$$
por Jensen condicional, $\widehat G_k\le a^{-k}G\le C G$ y (MomentosEdad). Aquí $P_k$ es la escala de §9, en particular $P_k\le k^{3/4}$. El producto se suma por Hölder y (SumaEscalasEdad), usando además $\sum_{k\ \mathrm{diádico}}P_k/k\le C$. Resulta un costo $O_K(H)$ en contradicción con (FalloEdad). Gracias al signo, bastaría también controlar sólo la parte negativa del producto después de la sustracción de una función de $j_k$.

Para apreciar la pérdida de una estimación directa, de (EnergiaSalto) y (FluctuacionSalto) sólo usamos
$$
 \|h_k\|_{L^2(\widehat G_k\,d\pi)}^2
 \le a^{-k}\pi(G j_k)\le C\mathbb E_\lambda|\Delta_k|^2\le C_K R^2
 \qquad(k\le t).
$$
La última cota usa (LeyesEdad), (EdadBloque) y (EdadRecord) y el traslado de $F_k$ de §9.1. Paga la escala macroscópica, aunque queda lejos de (HipCentroSalto) cuando $k/t$ es pequeño. En particular el centrado de $h_k$ dado $j_k$ no se puede usar para retirar $w_k$ entero sin información adicional sobre el registro de los reinicios pasados.



## 12. Decaimiento dentro de cada intervalo sin saltos de entrada

**Resultado bajo (CU).** En la prueba de una fila de §11 la posición del intervalo de etiquetas importa tanto como su longitud. Obtenemos un orden entre las medidas de esos intervalos cuando se mueve la marca dentro de una misma meseta de la entrada. El orden usa también la independencia de los relojes respecto de la entrada completa. Trabajamos en $\pi=\pi_r$ sin hipótesis de fallo; $F=D_\lambda-\overline D_\lambda$ como en §9.

Para $k\ge1$ y una marca de prueba añadida en la primera de las $k$ filas a tiempo $s$, sea $L_k^{s}$ la función $L_k$ de §9.2 calculada en esa realización. Definimos
$$
 I_s^k=[L_k^{s}(s-),L_k^{s}(s)),\qquad
 \mathcal J_s^k(E)=\mathbb E\big[|I_s^k\cap E|\mid A\big].
$$
Aquí $E$ es un boreliano de $\mathbb R$, $|\cdot|$ mide longitud y se usan coordenadas de tiempo absolutas con el mismo centrado. El núcleo integra los $k$ relojes. Su masa total es $\widehat G_k(\theta_s A)$ para casi todo tiempo por Mecke y $dM_k$ de §11. Su primer momento respecto de $M_k(s)$ es $h_k(\theta_s A)\widehat G_k(\theta_s A)$. Como allí se pueden evaluar los núcleos en la inserción para casi todo tiempo y casi toda entrada por Mecke.

Para casi toda $A$ y casi todo par $s<v$ tal que $A(s)=A(v)$ se cumple como desigualdad de medidas
$$
 \boxed{\displaystyle \mathcal J_v^k\le e^{-(v-s)}\mathcal J_s^k.}
 \tag{MesetaSalto}
$$
En particular $e^s\widehat G_k(\theta_s A)$ admite una versión no creciente en cada intervalo abierto sin saltos de $A$. Lo mismo vale para $e^s(G(\theta_s A)-\lambda)$, tomando $k=1$.


### 12.1. Comparar los dos extremos de la predicción

En el experimento con inserción en $v$, si $I_v^k$ no es vacío es necesario que la marca en $v$ reinicie su fila, porque en otro caso no cambia el primer corte. Eso exige que el reloj ordinario de esa fila no tenga marcas en $(s,v)$. En efecto en cualquiera de esas marcas ya se habría superado la altura constante de la entrada. La probabilidad del silencio es $e^{-(v-s)}$.

Acoplamos el experimento en $v$ condicionado a ese silencio y el experimento en $s$ sin condicionamiento. Se toman comunes las otras filas y el primer reloj fuera de $(s,v)$, además de las respectivas marcas añadidas. Así el experimento en $s$ puede tener marcas propias ordinarias también entre ambas inserciones. Mostraremos bajo ese acoplamiento la inclusión
$$
                         I_v^k\subset I_s^k .
 \tag{AnidarSalto}
$$
Basta el caso de reinicio en $v$. Entonces hay reinicio en $s$ en la otra realización. Denotamos por $B^s,B^v$ las dos salidas de la primera fila, con el anclaje común de la entrada, y por $r_s,r_v$ sus siguientes reinicios estrictos después de las marcas respectivas. Se tiene
$$
 r_s\ge r_v>v,\qquad
 B^s\ge B^v,\qquad
 B^s=B^v\quad\text{fuera de }[s,r_s).
$$
En efecto la salida en $s$ reinicia a $1+A(s)$, sigue sobre la entrada hasta $v$ y en $v$ la otra llega a $1+A(v)=1+A(s)$. Luego el orden se mantiene por monotonía del máximo. Cuando reinicia la primera, la segunda también lo hace y desde entonces coinciden. No hay marcas ordinarias en los tiempos exactos $s,v$ para casi todo par.

Prolonguemos ambas realizaciones por cualquier número $m\ge0$ de filas adicionales comunes, y notemos con superíndices $s,v$ la versión de cada viaje. Aseguramos que
$$
 X_{k+m}^{s}(s-)\le X_{k+m}^{v}(v-),\qquad
 X_{k+m}^{s}(s)\ge X_{k+m}^{v}(v).
 \tag{ExtremosMeseta}
$$
Para una fila son los órdenes de $s,v$ y de $r_s,r_v$. Para más, a un tiempo de llegada fijo el paso desde la primera fila a la segunda maximiza la recompensa de las filas posteriores más la altura de la primera en ese paso, escogiendo el último de los maximizadores. Es la propiedad de [reinicio_ancestral.md](reinicio_ancestral.md) §6.1 por composición de últimos reinicios. Las opciones de paso y los suplementos de las filas posteriores son los mismos en ambos experimentos.

* Si el paso en la realización $v$ era $\ge v$, el de la realización $s$ es $\ge s$. No perdió el candidato original y ninguno anterior a $s$ mejoró.
* Si el paso en la realización $s$ es $\ge r_s$, el de la realización $v$ es $\ge r_v$. El candidato elegido en la primera no pierde al cambiar a la segunda, ninguno de los otros mejora y $r_s\ge r_v$.

Son precisamente las dos inclusiones de semirrectas de llegadas que implican (ExtremosMeseta), por inversión de los viajes tras la primera fila. Basta usarlas a tiempos de llegada racionales para todas las cantidades enteras de filas. En particular se han comparado los extremos por separado aun cuando para una de las cantidades de filas la separación se anule.

Finalmente condicionamos en las primeras $k$ filas y promediamos las adicionales con pesos $\lambda a^m$. La media de $X_{k+m}(u)$ a $u$ fijo es entonces $X_k(u)+D(\theta_{X_k(u)}B_k)$, siendo $B_k$ la última salida revelada, por la independencia de los relojes adicionales. El mismo cálculo vale en los límites laterales usando el valor constante inmediatamente anterior o posterior de $X_k$, y las versiones simultáneas de (Primitiva). Al sustraer $k/c+\overline D_\lambda$ resultan justamente los extremos de $I_s^k$ y $I_v^k$. El control de las versiones y la finitud tras insertar una marca se conservan para casi todos $s,v$ por Mecke y por el carácter absolutamente continuo del condicionamiento al silencio en $(s,v)$. Concluimos (AnidarSalto). Al quitar el condicionamiento para la segunda marca, su intervalo es vacío en el complemento del silencio. Esto prueba (MesetaSalto).

### 12.2. Dos consecuencias en la ley de la corriente

Para cada $y$ fijo la función
$$
                  t\mapsto \mathbb P(L_k(t)>y\mid A)
$$
es no decreciente y absolutamente continua. Su derivada es $\mathbb P(y\in I_t^k\mid A)$ casi en todas partes, por los saltos de la indicadora del nivel y Mecke. Por el mismo acoplamiento de (AnidarSalto) la derivada multiplicada por $e^t$ tiene versión no creciente en cada meseta. Así la función es cóncava en la variable $-e^{-t}$ en esa meseta. Esta propiedad vale también para $M_k(t)$ por la masa de (MesetaSalto). Es una afirmación sobre las distribuciones condicionales de las predicciones.

En la ley ordinaria de $A$, para $x\ge0$, $b\ge1$ y $g=\widehat G_k$ o $G-\lambda$,
$$
 \boxed{\displaystyle
 \mathbb E[g(A)^b\mathbf1_{\{A(0)=A(-x)\}}]
             \le e^{-b x}\,\mathbb E[g(A)^b].}
 \tag{SilencioMeseta}
$$
Basta que el momento de la derecha sea finito. Lo es para $b\le3$ por (CuboSalto). En efecto se aplica el decaimiento en una meseta y se suprime el indicador tras cambiar al tiempo $-x$. Para justificar un $x$ fijo se puede usar la versión con monotonía en cada meseta integrando primero en el extremo derecho sobre una unidad temporal, y promediar por estacionariedad. Para cada realización coinciden las versiones simultáneamente en ambos extremos para casi todo tiempo de esa unidad.

El costo de una edad grande desde la última **marca** de la entrada es entonces exponencial incluso al inclinar por $g^2$. El último **reinicio** de esa entrada puede preceder a varias marcas. La comparación en una sola meseta no pasa a todo ese intervalo. Tampoco determina el signo del primer momento de $\mathcal J_s^k$ respecto del centro móvil $M_k(s)$, que interviene en (AsimetriaSalto).

