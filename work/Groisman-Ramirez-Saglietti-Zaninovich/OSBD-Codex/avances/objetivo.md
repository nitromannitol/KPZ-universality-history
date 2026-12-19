# Primera discrepancia a densidad fija

**(Objetivo) demostrado bajo (CU) con uniformidad local.** La prueba del exponente $\gamma=2$ está en §§79–82. El §83 verifica una variante que parte directamente de la presión cuadrática. El §84 deduce la cola exponencial espacial y vuelve a las corrientes. La [versión de lectura](prueba_objetivo.md) reúne las demostraciones principales con los lemas auxiliares. El [registro de revisión](revision.md) §§79–84 documenta los intentos fallidos y la revisión adversarial independiente.

El archivo conserva el desarrollo cronológico desde el 12 de diciembre de 2026. Las menciones a problemas abiertos en apartados anteriores describen el estado de cada método al escribirlo. El cierre del 13 de diciembre de 2026 utiliza §1, (Eventos) de §2 y los cálculos de §§22 y 25.3. No requiere suponer las estimaciones condicionales de las rutas anteriores.

## 1. Enunciado y convenciones

En un intervalo abierto de pendientes se supone (CU) de [I]. La función $v$ es diferenciable, $0<v'<1$ y para cada compacto interior las secantes de $v'$ están entre dos constantes estrictamente positivas. Se amplía el compacto $K$ a un intervalo compacto interior con margen para todas las perturbaciones de pendiente. Las constantes de comparación pueden depender de ese intervalo. El desplazamiento de la semilla es $k-1\sim ct$ con $c=v'(\rho)$, no la pendiente $\rho$. Al calcular momentos se usa $H^+$ con valor cero en falta de acceso. Los máximos de caminos usan $H=-\infty$ sin acceso.

En los mismos relojes bilaterales de Poisson de tasa uno tomamos los equilibrios ordinarios de pendientes $\rho$ y $\rho+\delta$, $\delta>0$, de [A] §3. Se observa un sitio fijo en tiempo estacionario, con $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$ y
$$
L_i=\eta_i^{\rho+\delta}-\eta_i^\rho,\qquad
d_i=f(\eta_i^{\rho+\delta})-f(\eta_i^\rho),\qquad
J_\delta(\rho)=\inf\{j\ge1:L_j>0\}.
$$
Buscamos para todo compacto interior $K$
$$
\boxed{\displaystyle
\lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{\rho\in K}
\mathbb P\{J_\delta(\rho)>\lfloor A/\delta^2\rfloor\}=0.}
\tag{Objetivo}
$$
Esta cota superior de distancia se distingue de la prueba de (CU) para el modelo y de la identificación de las leyes límite de altura.

## 2. Primer desacuerdo entre corrientes

El orden se preserva porque tanto $f(x)$ como $x-f(x)$ son no decrecientes. La construcción bilateral y la ley de los grandes números de las corrientes se usan en el alcance de [A] §3, (Can) y §5. Si $A$ es una corriente de entrada anclada y $N$ el reloj de la fila siguiente, la alternativa vertical desde $-T$ deja de competir al crecer $T$ por $v(\rho)>1$. Esta última desigualdad sigue de $v\ge1$ y $v'>0$ en el abierto. Las dos salidas se calculan por [A] (Cola) con el mismo $N$, independiente de las dos entradas completas por unilateralidad. En la marca $j$, con $X_j^a$ la entrada desde la marca anterior y $W_{j-1}^a$ la altura de salida menos la de entrada en aquella marca, el aumento de salida es $1+(X_j^a-W_{j-1}^a)^+$ y $W_j^a=1+(W_{j-1}^a-X_j^a)^+$ por la actualización. El valor de $W_{j-1}^a$ depende del pasado.

Sea $\mathcal D$ el proceso de marcas en cero con $d_0(s-)>0$, $\mathcal T_\delta$ su primer punto positivo y $G$ el intervalo hasta el punto siguiente bajo Palm por **eventos** de $\mathcal D$. Por el orden y la ley de grandes números hay eventos en ambos sentidos temporales. En la filtración de las alturas y relojes hasta el presente, la intensidad por eventos es $a_\delta=\mathbb P(d_0>0)$ por compensación. La intensidad por masa es $\nu=\mathbb E d_0=v(\rho+\delta)-v(\rho)\asymp\delta$. Cada intervalo de longitud $G$ deja longitud $(G-t)^+$ para un origen cuya espera exceda $t$. Por transporte en tiempo,
$$
\mathbb P(\mathcal T_\delta>t)
=a_\delta\mathbb E^*_{\mathcal D}(G-t)^+
=\frac{\mathbb E^*_{\mathcal D}(G-t)^+}{\mathbb E^*_{\mathcal D}G}.
\tag{Eventos}
$$
No se usó renovación. En la ley de Palm por unidad de la misma corriente, al ordenar empates, sólo la última unidad de cada lote deja un intervalo positivo. De ahí que (Eventos) coincida con (Ord) de [colas_palm.md](colas_palm.md).

Si no hay discrepancias en $[-n+1,0]$ a tiempo cero, una transmisión en cero exige una cadena futura ordenada de marcas en esas $n$ filas. La cadena más rápida tarda una suma de $n$ exponenciales independientes de tasa uno por independencia de los relojes. Traslación y Chernoff dan directamente
$$
\mathbb P(J_\delta>n)\le
\mathbb P(\mathcal T_\delta>n/2)+\exp[-n(\log 2-1/2)].
\tag{Cono}
$$
Así basta controlar (Eventos) a $t=A/\delta^2$ con el orden de límites pedido. El redondeo se absorbe tomando por ejemplo $t=A/(3\delta^2)$ en el lado derecho para $\delta$ suficientemente pequeño. Esta dirección de [I] §10.1 evita (PrimV) y la recíproca de (Vacio).

### 2.1. Insumos ya obtenidos y alcance

- [Palm por unidad y por longitud](palm_unidades.md) (Mult), (Int), (PesoT), (MemG) da $a_\delta\asymp\delta$ y control exponencial de la memoria de **una fila** incluso en ambos extremos de la brecha ordinaria. Ese control no es una cota sobre la brecha.
- [Balance de las dos esperas](colas_palm.md) (Flujo), (PesoB), (Obs) usa los dos extremos bajo Palm por unidad. Si falla la estimación buscada, hay intervalos ordinarios de longitud mucho mayor que $\delta^{-2}$ con probabilidad separada de cero en los que la diferencia proyectada de esperas es $o(\delta^2)$ en primera media condicional.
- [Predicción](prediccion_fila.md) §§1–7 y [cruce de óptimos](auditoria_vacio.md) §§1–5 dan un segundo camino. La cota $a_m(r)=\|\mathbb E[f(\eta_m^r)\mid\mathcal A_0^r]-v(r)\|_1\le C m^{-1/3}$ para el historial de la corriente de entrada equivale al objetivo. También basta (Pos) de esa nota. Son blancos pendientes. La cota previa de [G] (Pol) mediante [G] (DisM) sólo da $m^{-(p_0-1)/(2p_0)}$.
- [Característica](caracteristica.md) y [tres clases](segunda.md) separan la martingala de la corriente relativa y los flujos de pares. Las tasas netas acotadas todavía permiten gran actividad en ambos sentidos.

### 2.2. El término que queda tras un desacuerdo

En la notación de [eventos.md](eventos.md) §§1–2, $T$ es la espera ordinaria hasta el siguiente desacuerdo de **entrada**. Sea $\lambda_e$ la probabilidad condicional dadas las dos entradas de que una marca insertada ahora en la fila de salida transmita una discrepancia y vacíe el inventario. Sólo depende del pasado de entrada. Con las pendientes del §1 se obtiene
$$
0\le a_\delta\mathbb E^*_{\mathcal D}(G-t)^+
-\mathbb E[\lambda_e(T-t)^+]
\le C\min\{\delta,(1+t)^{-1}\}.
\tag{Vaciado}
$$
La prueba completa y la identificación del reloj independiente figuran en (Ins), (Rest) y (Vac) del archivo citado. El paso esencial es conservar la última unidad de cada lote de salida bajo Palm por unidad y usar la permanencia de la unidad siguiente como cota del resto. El peso por longitud de (PesoT) permite ganar $1/t$ sin usar segundos momentos del hueco. En $t=A/\delta^2$ el error es $O(\delta^2/A)$.

Los §§3–8 de [eventos.md](eventos.md) explican por qué no basta sustituir el punto fijo exacto por cercanía en ventanas de varias escalas. El par auxiliar de esas secciones tiene el flujo correcto pero pierde calibración a orden $\delta^2$ en el inventario. No satisface las hipótesis de (Objetivo).

## 3. Cambio de método. Dos períodos y un máximo ordinario

**Lema de reducción bajo (CU).** Sean $v_N(r)$ la velocidad de [multilineas.md](multilineas.md) §1, con relojes de período $N$ y torsión $h_{i+N}=h_i-Nr$, y $D_s(r)=s v(r)-\mathbb E W_s(r)$ el sesgo de la recta infinita. Bajo (CU), localmente uniformemente, para $2<p\le3$ y $\gamma=(p+1)/(p-1)$ se tiene
$$
\Delta_b=O(b^p)
\iff D_s=O(s^{1/p})
\iff v-v_N=O(N^{-2/\gamma}).
\tag{Periodo}
$$
La prueba se encuentra en [multilineas.md](multilineas.md) §§1–4. En particular no se pasa de un límite a ancho fijo a un control uniforme sin una estimación adicional. El paso esencial es (SesN). En el récord bilateral de [I] (RecBi), si falla la potencia $p$, la excursión desde un origen fijo de [auditoria_vacio.md](auditoria_vacio.md) §3 y la cota de presión en $a=\epsilon b$ dan
$$
1-\epsilon D_{\tau t}/H+c\epsilon^2\le e^{2\tau\epsilon^{p_-}},\qquad 2<p_-<p .
$$
Se fija $\epsilon$ pequeño una vez y resulta $D_{\tau t}\ge c' H$. La selección usa [G] (Pol) a una potencia previa estrictamente mayor que dos. Las cotas de puente [F] (Pu) en las ventanas del récord y la construcción por bandas de (Ban) dan, para $N=\lfloor z\sqrt{tH}\rfloor$, $z$ pequeño fijo, el error $C H z^{2/(p+1)}$ del equilibrio periódico frente a la recta periódica. Se escoge $z$ antes del índice y se concluye (Periodo). La implicación hacia la cota de $J_\delta$ utiliza (EspP) de [F] en ambas marginales. No se afirma todavía una tasa mejor de $v-v_N$.

### 3.1. Identidad de dos contactos

Las identidades de esta subsección no requieren (CU). Se fija $N\ge2$, $L=mN$, $m\ge 2$ entero, y una pendiente real $r$. Se usan dos perfiles **independientes** en equilibrio por traslación cíclica, elegidos con los momentos de [multilineas.md](multilineas.md) §1.

* $h$ es directo de período $L$ y torsión $-Lr$.
* $a$ es el reflejo espacial de otro perfil directo de período $N$. Tiene $a_{j+N}=a_j+Nr$ y en una marca en $j$ evoluciona por $a_j\gets 1+\max(a_j,a_{j+1})$, en todos los representantes de la clase.

Sólo los gradientes son estacionarios. Se pueden anclar ambas alturas inicialmente en cero. Sea
$$
b_i=\max(a_i,a_{i+1}),\qquad
M=\max_{1\le i\le L}(h_i+b_i),\qquad
p_i=\big[1+\max(h_i,h_{i-1})+b_i-M\big]^+.
$$
Tanto $p$ como el campo $h+b$ tienen período $L$. Las variables $p_i$ son aumentos del máximo, sin integrar en ninguno de los perfiles. No son las respuestas promediadas de [G] (ConR).

**Proposición.** Se tienen las fórmulas
$$
\mathbb E\sum_{i=1}^L p_i=v_L(r),\qquad
\mathbb E\sum_{j=1}^N\max_{i\equiv j\bmod N}p_i=v_N(r).
\tag{Contactos}
$$
En los máximos se toman los índices $1\le i\le L$. En particular
$$
\boxed{v_{2N}(r)-v_N(r)
=N\,\mathbb E\min(p_0,p_N).}
\tag{Doble}
$$

**Prueba.** Dejando $a$ fijo, la evolución de $h$ incrementa $M$ exactamente en $p_i$ al sonar el residuo $i$ del período $L$. El valor $M-h_0-a_0$ es función integrable de ambos perfiles de gradientes. Su ley es constante al evolucionar sólo $h$ por independencia y estacionariedad. Por tanto el incremento medio de $M$ en una unidad es el de $h_0$, igual a $v_L$. Se compensa con los valores izquierdos, con ambos perfiles iniciales conocidos y los relojes nuevos independientes. Esto da la primera igualdad.

Ahora se deja $h$ fijo. La marca de $a$ en $j$ cambia $b_j$ a $1+b_j$ y $b_{j-1}$ a $\max(b_{j-1},1+b_j)$ y sólo en esos residuos. El máximo nuevo es por tanto el mayor de $M$ y de los valores $1+b_i+\max(h_i,h_{i-1})$ para $i\equiv j$ módulo $N$. El incremento es el máximo de los $p_i$ respectivos. Esta vez el incremento medio de $M$ es el de $a_0$, igual a $v_N$. La compensación da la segunda fórmula. Para $m=2$ restamos y usamos $\alpha+\beta-\max(\alpha,\beta)=\min(\alpha,\beta)$. Todos los términos tienen la misma media por invarianza bajo traslación simultánea de los dos perfiles. La prueba no identifica sus distribuciones con leyes en la recta infinita.

### 3.2. Basta torsión entera y períodos diádicos

Para cualquier $r\le s$ la regla en coordenadas corregidas da
$$
0\le v_N(s)-v_N(r)\le s-r.
$$
En efecto el crecimiento óptimo corregido al pasar de $r$ a $s$ sólo aumenta en $(s-r)$ por cada avance del camino elegido para $s$. El máximo número de avances a partir de la punta hacia atrás se obtiene avanzando a la primera ocasión. En el anillo, aunque reaparezcan residuos, los tramos se exploran hacia el pasado a partir de tiempos de parada del sistema de relojes invertidos. La propiedad fuerte de Markov da épocas sucesivas de tasa uno. El número máximo de avances en duración $u$ tiene ley $\mathrm{Pois}(u)$. Se promedia y se deja $u\to\infty$ por (Fin) de [multilineas.md](multilineas.md). La misma cota vale para $v$.

Más precisamente $v_N$ es afín entre $k/N$ y $(k+1)/N$. Se toman dos configuraciones enteras con las masas respectivas $k,k+1$, ordenadas y con la única unidad extra en una fila. Bajo los mismos relojes las transferencias y retenciones conservan el orden y la diferencia total uno. Al ser enteras, la diferencia sigue en una única fila. Interpolar ambas alturas con peso fijo $\theta\in[0,1]$ conmuta en cada marca con la actualización, porque $f$ es afín entre dos enteros consecutivos. Cada perfil inicial a torsión fija difiere de su recta en una cantidad acotada en el levantamiento, y el máximo no amplifica esta distancia en norma uniforme. Así las velocidades de los tres procesos, tomadas en media, dan la interpolación indicada por (Fin). Para torsión entera podemos además tomar los dos perfiles de (Doble) enteros, iniciando los promedios de §1 de la nota citada con alturas enteras y rotación uniforme de los gradientes.

**Corolario bajo (CU).** Es suficiente y necesario para (Objetivo) que para todo compacto interior $K$
$$
\boxed{\displaystyle
\sup_{\substack{N=2^l,\ l\ge1\\ k\in\mathbb Z,\ k/N\in K}}
N^2\,\mathbb E_{k/N}\min(p_0,p_N)<\infty.}
\tag{DosSitios}
$$
En efecto (Periodo) y (Doble) dan la necesidad. Para la suficiencia, a cada pendiente de un compacto interior le elegimos una aproximación $k/N$ a distancia a lo sumo $1/N$ en el compacto ampliado. Por Lipschitz y (Doble) resulta $0\le v_{2N}(r)-v_N(r)\le (C+2)/N$ en todos los diádicos grandes. Sumando la serie y usando (Clon) se obtiene $v-v_N\le 2(C+2)/N$ para los diádicos. En la contradicción de (Periodo) basta un diádico entre $z\sqrt{tH}/2$ y $z\sqrt{tH}$, ajustando el cociente $z$ dentro de un factor dos. Para evitar cualquier cuestión de uniformidad en ese cociente, se fija el tiempo de puente $u=t(z/(4K_1))^{1/\xi}$ de (OscN), donde $K_1$ es la constante de (Ban). Entonces $2K_1R_u\le N\le4K_1R_u$ eventualmente y se concatenan a lo sumo $4K_1+3$ ventanas. El resto de la contradicción es idéntico. Así se llega a la potencia tres y se aplica [F] (EspP) como en §4 de la nota citada.

**Pérdida visible.** En el muestreo de (Doble) se tiene exactamente $\mathbb E p_0=v_{2N}(r)/(2N)$. Por tanto (DosSitios) pide que condicionalmente en un primer contacto, sesgando además por su tamaño, la fracción de ese contacto cubierta por el opuesto sea $O(1/N)$. Es decir, para la ley de densidad $p_0/\mathbb E p_0$ se requiere $\mathbb E_{\rm sesgo}\min(1,p_N/p_0)=O(1/N)$. La ley de los dos perfiles antes de sesgar es producto. Los dos contactos comparten el perfil de período $N$ y el máximo global, de modo que esa independencia no se aplica a $p_0,p_N$. (Periodo) a la potencia previa sólo da $O(N^{-2/\gamma_0})$ para la fracción.

## 4. Cortes espaciales y comparación de períodos consecutivos

Aquí $h$ y $a$ son independientes con leyes ordinarias como en §3.1, pero ahora de períodos $P\ge Q\ge2$ cualesquiera y pendientes respectivas $r,s$, posiblemente distintas. Mantenemos $b_i=\max(a_i,a_{i+1})$. Definimos
$$
X_i=h_i+b_i,\qquad Y_i=1+h_{i-1}+b_i,\qquad M_{u:w}=\max_{u\le i\le w}X_i.
$$
El campo $X$ no tiene por qué ser periódico. Todos los contrastes invariantes por adición de una constante común a $X,Y$ son estacionarios en el índice espacial.

### 4.1. Dos balances de borde

Para $1\le l<Q$, vale
$$
\begin{split}
v_P(r)-v_Q(s)
&=\mathbb E\big(Y_1-\max\{M_{1:l},1+X_1\}\big)^+\\
&\quad-\mathbb E\big(Y_1-M_{1-l:0}\big)^+.
\end{split}
\tag{Bordes}
$$
En el largo terminal $l=Q$, ponemos
$$
C=\max\{h_1,M_{1:Q}-1-b_1\}.
$$
Entonces
$$
\boxed{v_P(r)-v_Q(s)
=\mathbb E\left[(h_0-C)^+-(h_Q+Qs-C)^+\right].}
\tag{Costura}
$$

**Prueba.** Se usa $M_{1:l}$ como en (Contactos). Su diferencia con $h_0+a_0$ es integrable y de media constante al mover cualquiera de las dos líneas. Para cada $2\le i\le l$ las dos evoluciones producen el mismo máximo al insertar la marca $i$. En efecto en la directa el nuevo candidato vale $1+\max(h_i,h_{i-1})+b_i$, y en la reflejada éste es el máximo de los candidatos en $i,i-1$ aparte de los anteriores. Para $l<Q$, en la marca 1 la directa compite con $1+X_1$ e $Y_1$, y la reflejada sólo con $1+X_1$. A la reflejada le queda además la marca $l+1$ que compite con $Y_{l+1}$. Su aumento medio se traslada $l$ sitios. Esto da (Bordes), incluido $l=1$.

Al llegar a $Q$ las dos marcas de borde reflejadas son una sola. Para la marca 1 los dos máximos nuevos tienen como parte común $\max(M_{1:Q},1+X_1)$. Los otros candidatos son $Y_1$ e $Y_{Q+1}=1+h_Q+b_1+Qs$, respectivamente. Se resta $1+b_1$ en los dos máximos. La compensación da (Costura). Utilizar (Bordes) directamente para $l=Q$ contaría dos veces una misma marca.

### 4.2. Un gradiente centrado y un suceso de competencia

Con $P=Q+1=N+1$ y $s=r$ se tiene $h_0-h_N-Nr=r-\eta_0$ por torsión. Escribamos
$$
A=h_N+Nr,\qquad Z=r-\eta_0,\qquad
W=\int_0^1\mathbf1_{\{A+uZ>C\}}\,du .
$$
Es un peso calculado con los dos perfiles del instante ordinario. Por (Costura), la fórmula integral de la parte positiva y $\mathbb E Z=0$,
$$
\boxed{v_{N+1}(r)-v_N(r)=\mathbb E[ZW]=-\operatorname{Cov}(\eta_0,W).}
\tag{UnCorte}
$$
La identidad no requiere (CU), momentos superiores al primero ni unicidad para los anillos. En particular tampoco presupone que $v_N$ sea monótona para períodos consecutivos.

Hay una familia de centrados gratuitos. Poniendo $C'=M_{1:N-1}-b_0$,
$$
W'=\int_0^1\mathbf1_{\{A+uZ>C'\}}\,du,\qquad
\mathbb E[ZW']=0.
\tag{Traslado}
$$
En efecto $X_N=A+b_0$ y $X_0=A+Z+b_0$. Por ello $ZW'=M_{0:N-1}-M_{1:N}$, de media cero por traslación y por la igualdad de pendientes. Más generalmente se puede sustituir en este argumento $b_i$ por otro perfil de torsión $Nr$ en el período $N$ si se mantiene la estacionariedad conjunta de los gradientes y su integrabilidad. Por ejemplo se admite $b_i=\max_{0\le j\le l}(a_{i+j}+t_j)$ para constantes $t_j$ y cualquier $l$ fijo. En ese caso sólo se cambia el peso $W'$.

**Criterio suficiente abierto.** Para cada compacto interior bastaría la cota unilateral
$$
\sum_{N=D}^{2D-1}\mathbb E[Z(W-W')]\le C/D
\qquad (D\text{ diádico},\ r\text{ en el compacto}).
\tag{Cortes}
$$
En efecto la suma es $v_{2D}-v_D$. Se aplica (DosSitios) bajo (CU). Incluso una cota $C/N^2$ para cada sumando bastaría. Nada autoriza a quitar la selección por $W$, que depende en particular de $h_1-h_0$, o a concluir la cota a partir del centrado de $Z$. En [multilineas.md](multilineas.md) se estudia también el borrado de un gradiente, que permite cambiar la torsión, y en [etiquetas_anillo.md](etiquetas_anillo.md) se da una condición suficiente que admite promediar en pendientes y cargar parte del error a la curvatura de $v_N$. Siguen siendo reducciones.

### 4.3. El costo de tomar valores absolutos en el corte

**Proposición.** Supongamos (CU). Fijemos un compacto interior $K$ y un número $\varepsilon>0$. Si
$$
r=k/(N+1)\in K,\qquad k\in\mathbb Z,\qquad
\operatorname{dist}(r,\mathbb Z)\ge\varepsilon ,
$$
tomamos $h$ entero y realizamos $a$ por interpolación ordenada como se especifica abajo. Para todo $N$ grande,
$$
\boxed{
\mathbb E |ZW|\ \ge\ c_K\varepsilon/N,\qquad
\mathbb E |Z(W-W')|\ \ge\ c_K\varepsilon/N .}
\tag{CostoAbs}
$$
Aquí $W'$ es el centrado de (Traslado) con el mismo $b$. En particular, en cualquier intervalo compacto de longitud positiva interior al dominio de (CU) existen pendientes admisibles para todos los $N$ grandes con $\varepsilon$ fija suficientemente pequeña. La proposición refuta una estimación uniforme de orden $N^{-2}$ obtenida tomando módulos dentro de ambas esperanzas. No refuta el control de la suma con signo.

**Prueba.** Ponemos $l=\lfloor Nr\rfloor$, $\theta=Nr-l\in[\varepsilon,1-\varepsilon]$ y variamos la pendiente reflejada $s=(l+t)/N$ con $0\le t\le1$, sin variar $h$. Partimos de dos equilibrios enteros reflejados acoplados con masas $l,l+1$ como en [etiquetas_anillo.md](etiquetas_anillo.md) §2, independientes de $h$. Se interpola la altura con peso $t$. La actualización conmuta con la interpolación por §3.2. También $b_i(t)=\max(a_i(t),a_{i+1}(t))$ interpola los dos valores, ya que la diferencia de los argumentos en los extremos es entera y varía a lo sumo en uno. Los incrementos $b_i(1)-b_i(0)$ forman una escalera no decreciente de salto total uno por período. En efecto, los incrementos correspondientes de $a$ forman esa escalera y cada incremento de $b_i$ está entre los de $a_i$ y $a_{i+1}$.

Escribimos
$$
C(t)=\max\{h_1,\max_{1\le i\le N}(h_i+b_i(t)-b_1(t)-1)\},
\qquad
C'(t)=\max_{1\le i<N}(h_i+b_i(t)-b_0(t)).
$$
Ambos son máximos de rectas de ordenadas enteras y pendientes cero o uno. Para $C$ se usa que $i$ va de 1 a $N$ y para $C'$ de 1 a $N-1$. Cada máximo es por tanto afín en $[0,1]$, pues un cruce no trivial sólo puede ocurrir en un entero. Para $B=C,C'$ definimos
$$
F_B(t)=(h_0-B(t))^+-(h_N+l+t-B(t))^+ .
$$
Las partes positivas siguen siendo afines por la misma razón. Si $B$ tiene pendiente uno sólo la primera parte puede variar, y si tiene pendiente cero sólo puede variar la segunda. Existen así enteros aleatorios $m_B$ e indicadores $I_B$ tales que
$$
F_B(t)=m_B-t I_B .
$$
Por (Costura), $\mathbb E I_C=v_N((l+1)/N)-v_N(l/N)=u_l/N$, con $u_l=v_N'(l/N+)$. Por el mismo cálculo de (Traslado) ahora con pendientes distintas, $\mathbb E F_{C'}(t)=r-s$, de donde $\mathbb E I_{C'}=1/N$. No se afirma independencia entre indicadores.

Para $N$ grande $c_K\le u_l\le1-c_K$. Basta la convergencia puntual $v_N\to v$ por (Clon), uniforme en compactos por Lipschitz, y la convexidad de $v_N$ como límite de los máximos afines en pendiente promediados y divididos por tiempo. En un compacto ampliado $v'$ está separado de cero y uno. Las dos secantes a una distancia pequeña fija acotan los subgradientes de $v_N$ con margen al pasar al límite. Este argumento no necesita una tasa de convergencia.

Finalmente $F_C(\theta)=ZW$ y $F_{C'}(\theta)=ZW'$. En $\{I_C=1\}$ el primer valor dista al menos $\varepsilon$ de cero, y en $\{I_C\ne I_{C'}\}$ vale lo mismo para la diferencia. Sus probabilidades son $u_l/N$ y al menos $(1-u_l)/N$, respectivamente. Esto prueba (CostoAbs). La cuenta a torsión no entera utiliza una ley estacionaria concreta de ambos anillos y la desigualdad es para esa ley. La igualdad con signo de §4.2 no depende de esa elección.

**Alcance del mismo argumento.** Se admite en $C'$ cualquier centrado de §4.2 que al interpolar tenga altura inicial entera y diferencias relativas con el sitio cero de pendientes cero o uno. En particular esto vale al sustituir $b_i$ por $a_i$. Para una combinación real arbitraria de varios centrados no se concluye (CostoAbs) con esta prueba.

## 5. Un corte por altura y un observable binario

**Resultado parcial.** Damos un criterio suficiente para (Objetivo) con una única pendiente en cada ley marginal, sin exigir segundos momentos, y sin usar equivalencias de presión. La operación sobre la que se pide ajuste es contar las subidas estrictas de una sucesión de tiempos de entrada leída de derecha a izquierda. El criterio no está probado. Se usan sólo los equilibrios bilaterales enteros de [A] §3, la unilateralidad de §5, la dinámica original y que $v'$ es estrictamente positiva y continua en el abierto de (CU).

### 5.1. Ley de un nivel

Para las afirmaciones de esta sección sin (CU) se presupone el equilibrio entero integrable y de corriente determinista de [A]. Entonces $v>1$ aun sin usar la derivada. De hecho, en un evento de probabilidad positiva $\eta_i$ empieza por encima de $-m$ para algún entero $m$ fijo. En una unidad futura se puede congelar $i$ y hacer sonar $i-1$ por lo menos $m+1$ veces, con probabilidad positiva independiente. Por estacionariedad se obtiene $\mathbb P(\eta_i>0)>0$ y $v=\mathbb E f(\eta_i)>1$. Esto permite usar (Cola) también en (DosAct).

En el equilibrio ordinario de pendiente $r$, con alturas ancladas en un entero común de referencia, definimos
$$
T_i(k)=\inf\{t:h_i(t)\ge k\},\qquad k\in\mathbb Z.
$$
Son tiempos finitos en ambos sentidos porque las alturas crecen al menos una unidad en cada marca. Las filas vecinas casi seguramente no tienen una marca en común, simultáneamente para todos los niveles. En particular definimos
$$
H_i(k)=T_{i-1}(k)-T_i(k),\qquad S_i(k)=\mathbf1_{\{H_i(k)>0\}} .
$$
En esta sección $H_i(k)$ es una diferencia de tiempos, distinta del premio de semilla $H(t,n)$, y $S_i(k)$ es binaria.

Tomamos Palm **por unidad de altura** en la fila cero. Si $\tau$ es una marca de cero y $h_0(\tau-)<k\le h_0(\tau)$, se traslada el instante $\tau$ al origen y se restan $k$ unidades a todas las alturas. Para un funcional no negativo $F$ del ambiente así visto,
$$
\widehat{\mathbb E}_r F=
\frac1{v(r)}
\mathbb E_r\sum_{\tau\in N_0\cap(0,1]}
\sum_{h_0(\tau-)<k\le h_0(\tau)} F(\theta_{\tau,k}\omega).
\tag{Nivel}
$$
La normalización se obtiene por compensación de $f(\eta_0)$. Es posible que $h_0(0)>0$ bajo esta ley, pero $T_0(0)=0$. Esta Palm no es por discrepancias ni por marcas.

La ley de los tiempos relativos es estacionaria en los índices de fila y nivel. En efecto se puede mover la unidad de anclaje $(0,k)$ a $(j,k+d)$ y recentrar en la nueva fila, instante y nivel. La correspondencia entre unidades es biyectiva, incluso cuando hay empates de tiempo. Para verificar la igualdad de medias, se envía desde el tiempo de origen de cada unidad al tiempo de destino el valor de $F$ visto en ese destino recentrado. La masa media enviada desde $(0,1]$ iguala la recibida en $(0,1]$. Basta sumar sobre los intervalos destino $(a,a+1]$, $a\in\mathbb Z$, y en cada término trasladar el tiempo por $-a$. El cambio del entero de anclaje al trasladar no afecta la correspondencia. La ley ordinaria es invariante en los incrementos de espacio y tiempo. Esto prueba la afirmación por Tonelli.

Entre dos marcas propias consecutivas la altura no cambia. Si $T_{i-1}(k)<T_i(k)$, en $T_i(k)$ se alcanza por lo menos $k+1$. Si $T_{i-1}(k)>T_i(k)$, ambos argumentos del máximo justo antes de la marca son a lo sumo $k-1$, y se llega exactamente a $k$. Por ello
$$
S_i(k)=\mathbf1_{\{T_i(k+1)>T_i(k)\}},\qquad
\widehat{\mathbb E}_r S_i(k)=p(r):=1/v(r).
\tag{Punta}
$$
Para la media se cuenta exactamente una última unidad por marca en (Nivel), y se aplica el transporte anterior. Es esencial distinguir las unidades de un lote.

### 5.2. De un nivel de Palm a alturas elegidas en un instante ordinario

Sea $\mathcal E$ un suceso de las comparaciones de tiempos en un nivel, invariante por traslación común del tiempo, y usemos la notación $\mathcal E(k)$ si se ensaya en $k$ con referencia espacial en la fila cero. Para todo entero determinista $d$, positivo o negativo, se tiene
$$
\boxed{\mathbb P_r\{\mathcal E(h_0(0)+d)\}
\ \le\ \sqrt{2 v(r)\,\widehat{\mathbb P}_r\{\mathcal E(0)\}}.}
\tag{Edad}
$$
En efecto, durante el intervalo desde una marca $\tau$ hasta la siguiente marca de cero, el nivel ensayado es $h_0(\tau)+d$. Por transporte de longitud hacia los puntos de ese intervalo, la probabilidad ordinaria es
$$
\mathbb E^{\rm marca}_r\left[B\mathbf1_{\mathcal E(h_0(0)+d)}\right],
$$
donde $B$ es el tiempo hasta la siguiente marca bajo Palm por marcas de cero y la intensidad es uno. Aquí $h_0(0)$ es el valor posterior a la marca. Se tiene $\mathbb E^{\rm marca}B^2=2$ por Poisson. No se independiza $B$ del suceso. La probabilidad por marcas es a lo sumo $v(r)\widehat{\mathbb P}_r(\mathcal E(d))$ por conservar solamente la última unidad en (Nivel). Por la invariancia en nivel y Cauchy–Schwarz resulta (Edad). La misma cota vale al trasladar la fila de referencia.

### 5.3. Test de actividad

**Proposición condicional.** Basta que para todo compacto interior $K$ valga
$$
\boxed{\displaystyle
\lim_{B\to\infty}\limsup_{m\to\infty}\sup_{r\in K}
\widehat{\mathbb P}_r
\left(\left|\sum_{i=1}^m(S_i(0)-p(r))\right|>B\sqrt m\right)=0 .}
\tag{Act}
$$
En particular basta la cota de primera media $C_K\sqrt m$. No hace falta suponer una ley de renovación ni el ajuste difusivo de los gradientes.

**Prueba.** Ampliamos $K$ para los dos parámetros $r=\rho,\rho+\delta$. En la ampliación
$$
p(\rho)-p(\rho+\delta)\ge a_K\delta,\qquad a_K>0
$$
por $-p'=v'/v^2$. Fijamos $A$ suficientemente grande y luego tomamos $\delta$ pequeño. Ponemos
$$
n=\lfloor A/\delta^2\rfloor,\quad j=\lfloor n/2\rfloor,\quad
m=\lfloor n/\sqrt A\rfloor,\quad d=\lfloor n/32\rfloor,\quad t=n/8.
$$
En cada equilibrio ordinario ensayamos el nivel $k=h_j(0)+d$ en las filas $j,\ldots,j+m$. El nivel se elige por separado en cada marginal. El alejamiento inicial respecto de $h_j(0)$ en todas esas filas está acotado por $\sum_{i=j+1}^{j+m}|\eta_i|$. Su media es a lo sumo $C_K m$ porque $\mathbb E|\eta_i|=2(v(r)-1)-r$. Salvo una probabilidad $C_K m/n$, el alejamiento es menor que $d/2$. En ese caso todos los tiempos del test son positivos y son a lo sumo $t$ si en cada fila hay por lo menos $2d$ marcas en $(0,t]$. Esto último falla con probabilidad $O(n e^{-c n})$ por Poisson.

Sobre $\{J_\delta>n\}$, después de restar en cada perfil su propio $h_j(0)$, las alturas iniciales coinciden en $[0,n]$. Para que antes de $t$ se pierda esa igualdad en $[j,j+m]$ tiene que existir una cadena futura de marcas ordenadas en las filas $0,\ldots,j$. Su probabilidad es $O(e^{-c'n})$ porque $j+1>2t$ y los relojes son independientes. Todos los errores se acotan sin condicionar en el vacío. Por tanto, salvo esos errores, en el vacío las dos cuentas son iguales. Una de ellas difiere de $mp(r)$ al menos en $ma_K\delta/2$. Por (Edad) y unión,
$$
\mathbb P_\rho(J_\delta>n)
\le C_K A^{-1/2}+C_K n e^{-c_K n}
+C_K\sup_{r\in K_{\rm amp}}\widehat{\mathbb P}_r
\left(\left|\sum_{i=1}^m(S_i(0)-p(r))\right|>
\tfrac13 a_K\delta m\right)^{1/2}.
\tag{PruebaAct}
$$
Cuando $\delta\downarrow0$ con $A$ fijo, $\delta\sqrt m\to A^{1/4}$. Ahora se deja $A\to\infty$. Por (Act) queda demostrado el paso condicional a (Objetivo). El argumento usa el mismo ruido futuro para ambas marginales y la transferencia de Palm sólo para las probabilidades de error. No requiere una Palm conjunta de los dos niveles.

### 5.4. Innovación exponencial en una fila

En (Nivel), para $i\ge1$, la trayectoria de la fila $i-1$ con el anclaje indicado es independiente del reloj completo de $i$. En efecto, el anclaje y el sesgo usan filas no posteriores a cero por la construcción de [A] §3 y unilateralidad. Condicionando en las anteriores, trasladar un reloj de Poisson estacionario por el tiempo de una marca seleccionada aguas arriba no cambia su ley. El argumento se aplica en un intervalo acotado de anclajes mediante (Nivel). Por la representación causal [A] (Cola), $T_i(k)$ es un tiempo de parada para el reloj de $i$ revelado hasta el presente junto con las filas anteriores completas. Para tiempos en la recta bilateral se aplica Markov fuerte desde $-m$ al máximo del tiempo de parada y $-m$, y después $m\to\infty$.

Por (Punta), cuando $S_i(k)=1$ la siguiente unidad se alcanza en la primera marca posterior a $T_i(k)$. Cuando $S_i(k)=0$, la unidad $k$ se alcanza en la primera marca posterior a $T_{i-1}(k)$. En consecuencia, si $D_i(k)$ es la espera desde $\min(T_i(k),T_{i-1}(k))$ hasta la primera marca de $i$ estrictamente posterior,
$$
\begin{aligned}
T_i(k+1)-T_i(k)&=S_i(k)D_i(k),\\
H_i(k)^-&=(1-S_i(k))D_i(k),\\
H_i(k+1)&=H_i(k)^++S_{i-1}(k)D_{i-1}(k)-D_i(k).
\end{aligned}
\tag{Inversa}
$$
La tercera fórmula se obtiene restando las dos actualizaciones. En el mínimo ya se sabe qué instante ocurrió primero y se conoce $H_i(k)^+$ dado el historial de la fila anterior. Por ello $D_i(k)$ es exponencial de tasa uno independiente de ese historial, de $S_i(k)$ y de $H_i(k)^+$ conjuntamente. Para $k$ fijo son independientes en $i$ por revelación de filas de izquierda a derecha. Para cualquier bloque finito se puede elegir el anclaje a su izquierda mediante §5.1. No se ha probado ni se necesita independencia respecto de toda la configuración de signos. Tampoco se reutiliza la independencia de $D_i(k)$ al variar $k$.

Por ejemplo, $\sum_{i=1}^m [H_i(0)^--(1-S_i(0))]$ tiene segundo momento $m(1-p(r))$ por ortogonalidad de las innovaciones en el orden espacial. Así (Act) equivale al ajuste a la misma escala de la suma centrada de las partes negativas. En (Inversa) la parte positiva de la diferencia de tiempos sigue dependiendo de las filas de entrada. Sigue abierto el control de los signos.

### 5.5. Agrupamiento en el equilibrio verdadero

**Proposición sin (CU).** Para cualquier equilibrio bilateral entero de [A] con corriente determinista $v$, en la ley (Nivel) con $p=1/v$ se cumple
$$
\boxed{\widehat{\mathbb P}\{S_0(0)=S_j(0)=1\}
\ \ge\ \frac{p}{6\,4^{j-1}},\qquad j\ge1.}
\tag{DosAct}
$$
En particular a distancia fija $j$ la covarianza es estrictamente positiva si $v>6\,4^{j-1}$. Por $v\ge1+r$ alcanza que $r>6\,4^{j-1}-1$ en una pendiente con tal equilibrio. Esto no exige (CU) para esas pendientes ni afirma que (CU) esté demostrada allí. La obstrucción es al signo universal de las covarianzas de los indicadores, no a (Act) en un compacto.

**Cola inferior de un excedente positivo.** Omitamos $k$ y escribamos $X_i=H_i^+$. Para $s>0$ se tiene
$$
\widehat{\mathbb E}\,[S_{i-1} e^{-s X_i}]
=(1+s)\widehat{\mathbb E}\,[S_i e^{-s X_i}].
\tag{LapAct}
$$
En efecto, en (Inversa) $Y=X_i+S_{i-1}D_{i-1}$ es independiente de $D_i$. Además en $\{S_{i-1}=1\}$ la espera $D_{i-1}$ posterior a $T_{i-1}(k)$ es independiente de $X_i$ y del suceso de actividad en el sentido de que para toda función acotada $g$,
$$
\widehat{\mathbb E}[g(X_i)S_{i-1} e^{-sD_{i-1}}]
=(1+s)^{-1}\widehat{\mathbb E}[g(X_i)S_{i-1}].
$$
Para verlo, elegimos el anclaje de (Nivel) a la izquierda de ambas filas. La trayectoria de $i-1$ truncada al primer alcance de $k$ y el reloj de $i$ determinan $X_i$, pues sólo se pregunta por el primer alcance en $i$ si precede al de $i-1$. La construcción causal y Markov fuerte dejan fresca la espera posterior en $i-1$. Así
$$
\widehat{\mathbb E} e^{-sY}
=\widehat{\mathbb E} e^{-sX_i}
-\frac{s}{1+s}\widehat{\mathbb E}[S_{i-1} e^{-sX_i}].
$$
Por otra parte $X_i(k+1)=(Y-D_i)^+$. Integrando la exponencial,
$$
(1-s)\widehat{\mathbb E}e^{-s X_i}
=\widehat{\mathbb E}e^{-sY}-s\widehat{\mathbb E}e^{-Y},
\qquad \widehat{\mathbb E}e^{-Y}=1-p
$$
por estacionariedad en nivel. Sustituyendo se obtiene (LapAct), con continuidad en $s=1$. Reordenar y usar Tonelli da
$$
\widehat{\mathbb E}[S_i e^{-s X_i}]
=\frac1s\widehat{\mathbb E}[(1-S_{i-1})(1-e^{-sX_i})]
=\int_0^\infty e^{-sx}\widehat{\mathbb P}(X_i>x,S_{i-1}=0)\,dx .
$$
Al bajar $s$ a cero la medida de la derecha tiene masa $p$. Por unicidad de la transformada de Laplace la ley de $X_i$ en $(0,\infty)$ tiene densidad $\widehat{\mathbb P}(X_i>x,S_{i-1}=0)$. En particular su cola $L$ satisface $-L'(x)\le L(x)$ casi en todo punto y $L(0)=p$. Luego
$$
\widehat{\mathbb P}(X_i>x)\ge p e^{-x}\qquad(x\ge0).
\tag{Reserva}
$$

**Propagación a la derecha.** Volvemos a anclar estrictamente a la izquierda de cero, lo que no cambia las diferencias estudiadas. Sean $E_0,\ldots,E_{j-1}$ las primeras $j$ esperas consecutivas de la fila cero posteriores a $T_0(0)$. Son exponenciales independientes de tasa uno, independientes de $X_0(0)$ por la misma revelación y Markov fuerte. En el suceso
$$
\mathcal A=\{X_0(0)>E_0+\cdots+E_{j-1}\}
$$
la fila cero alcanza sucesivamente los niveles 1 a $j$ antes de $T_{-1}(0)$. En particular $S_0(j)=1$ y $D_0(0)=E_0$. Si además $D_1(0)<E_0$, entonces $S_1(1)=1$ por (Inversa). La probabilidad de ambas condiciones es al menos
$$
p\,\mathbb E\left[e^{-\sum_{a<j}E_a}(1-e^{-E_0})\right]
=\frac{p}{6}\,2^{-(j-1)}
$$
por (Reserva) y la independencia de $D_1(0)$ de las filas anteriores completas.

Para $1\le a<j$, una vez obtenido $S_a(a)=1$, pedimos $D_{a+1}(a)<D_a(a)$, que fuerza $S_{a+1}(a+1)=1$. El costo condicional medio de cada paso es un factor $1/2$. Para justificarlo, el suceso acumulado hasta la entrada en $a$ está determinado por las filas anteriores y el reloj de $a$ hasta $T_a(a)$. La única condición impuesta en esa fila es sobre $D_a(a-1)$ y la primera marca que termina esa espera ocurre en $T_a(a)$. En efecto, si $S_a(a-1)=1$ se trata de la espera de la unidad nueva, y si es cero esa marca alcanza ambos niveles. En el suceso acumulado $D_a(a)$ es la espera posterior fresca. Condicionando primero en toda la fila $a$ y las anteriores, $D_{a+1}(a)$ es exponencial independiente. Luego se integra en $D_a(a)$ y se obtiene $1/2$. Así la probabilidad final es al menos $p/(6\,4^{j-1})$. Por estacionariedad en nivel se pasa de $S_0(j),S_j(j)$ a (DosAct).

## 6. Predicción sobre una diagonal de tiempos de llegada

Mantenemos la Palm (Nivel). Fijamos un entero $d$ y consideramos
$$
t_i(d)=T_i(d+i),\qquad W_i(d)=t_{i-1}(d)-t_i(d),\qquad
s_i(d)=S_i(d+i),\qquad Y_i(d)=\mathbf1_{\{W_i(d)>0\}} .
$$
El origen de $t_i$ es irrelevante. Omitimos $d$ en una diagonal fija. Los signos $Y_i$ no son las actividades $s_i$. Definimos
$$
a_i=(1-Y_i)e^{W_i},\qquad
q_i=\sum_{j\le i}Y_j\prod_{j<l\le i}a_l.
$$
A lo sumo un sumando es no nulo. Por tanto $q_i\in[0,1]$. Se pondrá $\mathcal G_d=\sigma(W_i(b):i\in\mathbb Z,\ b\le d)$.

**Proposición.** Sin (CU), en el alcance de §5,
$$
\boxed{\displaystyle
\widehat{\mathbb E}(s_i\mid\mathcal G_d)=q_i,\qquad
\widehat{\mathbb E}\big[(s_i-q_i)(s_j-q_j)\mid\mathcal G_d\big]
=q_i(1-q_i)\prod_{i<l\le j}a_l\quad(i<j).}
\tag{Diag}
$$
Se tiene $\widehat{\mathbb E}\prod_{i<l\le j}a_l\le2^{-(j-i)}$. Para pesos reales deterministas de soporte finito,
$$
\widehat{\mathbb E}\left|\sum_{i,d}u_{i,d}(s_i(d)-q_i(d))\right|^2
\le \tfrac34\sum_{i,d}u_{i,d}^2 .
\tag{RuidoDiag}
$$
El núcleo de covarianza acotado aquí es el del error de predicción.

**Prueba.** Sea $F_i$ la función primera marca de $i$ estrictamente posterior al tiempo dado. La regla de alturas implica
$$
T_i(k+1)=F_i\big(\min(T_i(k),T_{i-1}(k))\big).
$$
Si en la marca previa a ese mínimo ya se hubiera alcanzado $k+1$, también se habría alcanzado $k$, imposible. Si el mínimo es $T_i(k)$, el nivel $k$ se alcanzó exactamente porque la otra fila aún no había llegado. En los dos casos la marca indicada alcanza $k+1$. Para calcular la historia de $i$ hasta alcanzar $d+i$ basta la de $i-1$ truncada al nivel $d+i-1$, dado que en una marca el máximo gana uno. Esto vale también desde el pasado bilateral por [A] (Cola).

Revelamos cada fila hasta $t_i(d)$ de izquierda a derecha después de anclar a la izquierda de un bloque finito. La observación anterior y Markov fuerte como en [signos.md](signos.md) §1 dan que las primeras esperas $E_i$ **después** de $t_i(d)$ son exponenciales independientes entre sí y de las historias truncadas. Así son independientes de $\mathcal G_d$. Para la afirmación sobre campos infinitos se ensaya primero contra eventos cilíndricos, eligiendo el anclaje a la izquierda de todos los índices consultados, y se usa la invariancia de §5.1. No se condiciona en los tiempos absolutos del anclaje original si éste queda dentro del bloque.

Ahora $t_i(d+1)=t_i(d)+s_i E_i$. La comparación con $t_{i-1}(d+1)$ da
$$
s_i=Y_i+(1-Y_i)s_{i-1}\mathbf1_{\{E_{i-1}>-W_i\}}.
\tag{Cadena}
$$
Para ver el olvido de la condición a izquierda, fijamos las filas completas hasta $l-1$ con el anclaje a la izquierda. El instante $t_{l-1}(d)$ es conocido. Si $t_l(d)$ es posterior, ha de ser la primera marca de $l$ después de ese instante, pues la altura anterior en $l-1$ ya alcanza $d+l-1$. La condición de ser posterior se decide al revelar la fila $l$ hasta $t_{l-1}(d)$. En tal caso $-W_l$ es exponencial fresca. Por tanto la esperanza condicional de $a_l$ dadas las filas anteriores es a lo sumo $1/2$. Iterando se obtiene la cota para el producto. Esto no atribuye independencia a los $a_l$.

En (Cadena) la probabilidad de que la decisión en $i$ pueda depender del valor impuesto $b$ pasos a la izquierda es a lo sumo $2^{-b}$, pues dados los $W$ las pruebas de los $E$ son independientes. Así se puede pasar casi seguramente desde una condición inicial cero al campo en toda la recta. Condicionalmente en $\mathcal G_d$, (Cadena) da una cadena binaria de transición de media $Y_i+a_i s_{i-1}$. Se itera la media y luego la diferencia de las dos medias según el valor de $s_i$. Esto prueba (Diag).

Para la ortogonalidad en diagonales distintas se necesita saber que $s_i(d)$ es medible en $\mathcal G_{d+1}$. En efecto
$$
W_i(d+1)-W_i(d)=s_{i-1}E_{i-1}-s_iE_i .
$$
La sucesión de las diferencias de la derecha determina todos los $s_iE_i$ salvo una constante común. Su ínfimo sobre $\mathbb Z$ es casi seguramente cero por $0\le s_iE_i\le E_i$ y la independencia de las exponenciales. Con esa normalización medible se recuperan los signos. Se obtiene la ortogonalidad por (Diag). Dentro de cada diagonal se suman las cotas $\tfrac14 2^{-|i-j|}$ por $2|u_i u_j|\le u_i^2+u_j^2$, lo que da (RuidoDiag).

**Otra eliminación de ruido.** En una sola diagonal sea
$$
R_i=Y_i(2-q_{i-1}).
$$
Entonces $\widehat{\mathbb E}R_i=p(r)$ y
$$
\left\|\sum_{i=1}^m (s_i-R_i)\right\|_2\le C\sqrt m .
\tag{Reinicio}
$$
En efecto $2q_i-q_{i-1}=R_i+(1-Y_i)q_{i-1}(2e^{W_i}-1)$. El último sumando tiene media cero dadas las filas anteriores en la construcción con anclaje aguas arriba, por la exponencial fresca del caso $Y_i=0$. Precisamente, para las medias y ortogonalidades se recortan primero los $q$ iniciando la recursión en $-L$ con valor cero y se ancla antes de $-L$. Si se renumeran las filas desde $j$, la diagonal se renombra con parámetro $d+j$ antes de restar el nivel de anclaje. Sólo importan las diferencias. Se pasa a los $q$ de la recta por convergencia dominada en cada par de índices. Tiene módulo a lo sumo uno. Sus sumas cuestan a lo sumo $\sqrt m$ en segunda norma por ortogonalidad en espacio. Al sumar la izquierda queda $\sum q_i+q_m-q_0$. Aplicamos (RuidoDiag) y estacionariedad. No estamos sumando esta segunda familia de errores entre diagonales.

**Consecuencia bajo (CU).** Cualquiera de $s_i,q_i,R_i$ en lugar de $S_i(0)$ en (Act) da la misma condición suficiente, en el sentido de que las tres condiciones diagonales son equivalentes entre sí y cada una implica (Objetivo). Para $s_i$ se repite §5.3 con niveles $h_j(0)+d+i$ en $j+i$ para $0\le i\le m$. Se usa además la fila $j+i-1$ en el mismo nivel para determinar $s_i$, $1\le i\le m$. Se toma $A$ suficientemente grande para que $m\le d/2$. En el suceso de buen alejamiento inicial, $2d$ marcas siguen bastando en cada fila. (Edad) se aplica a ese suceso de comparaciones porque el patrón de desplazamientos de nivel es determinista y el anclaje se traslada en bloque. Las equivalencias se siguen de (RuidoDiag) y (Reinicio).

**Punto abierto.** Los pesos $R_i$ viven sólo en los sitios $t_i(d)<t_{i-1}(d)$ y allí están entre uno y dos. La media de esos pesos separa pendientes con derivada no nula. No se ha acotado la suma centrada de los pesos. La cota $2^{-(j-i)}$ se refiere a transmitir una decisión con la diagonal anterior ya dada, y no estima la dependencia espacial de las propias posiciones donde $Y_i=1$.

## 7. Una sola actividad después de dos filas

[Actividad inversa](actividad_inversa.md) §5 demuestra que aumentar una brecha temporal de entrada puede hacer **menos** probable un suceso creciente de varias brechas de salida. Aquí se prueba una monotonía que sobrevive al paso por dos filas, para una sola brecha en esperanza. Vale para entradas fijadas, sin (CU).

Fijamos un nivel entero $k$. La fila cero es una entrada determinista de alturas enteras no decrecientes, con cantidad finita de saltos en intervalos acotados y que eventualmente alcanza $k$. Las filas 1 y 2 usan relojes de Poisson independientes de tasa uno. La carrera termina cuando cualquiera de las dos alcanza $k$. Se admiten alturas iniciales cualesquiera estrictamente menores que $k$. El suceso de que la segunda llegue primero es $S_2(k)=1$. Se puede también partir de una entrada bilateral para la cual se construyan las salidas causales finitas de [A] (Cola).

**Proposición.** Si se inserta en la entrada una meseta de cualquier duración al valor justo anterior a un salto, retrasando toda la entrada posterior, la probabilidad de $S_2(k)=1$ no disminuye. El mismo orden vale para $\mathbb E[T_2(k+1)-T_2(k)]$ y para la probabilidad de que esa brecha supere cualquier umbral no negativo.

**Prueba.** Trabajamos desde el instante de inserción, condicionando en las alturas anteriores. Si ya se decidió la carrera, el indicador queda fijo. En otro caso los déficits son $u=k-h_1$, $w=k-h_2$, positivos. Los truncamos en cero al alcanzar el nivel y tomamos un espacio finito de déficits desde cero hasta un entero mayor que los dos iniciales y todos los de la entrada futura. Los déficits sólo pueden bajar. Sea $x=(k-h_0)^+$ el déficit en la meseta insertada y $y$ el de una meseta futura, $x\ge y$.

Para $u,w>0$ definimos
$$
a_z(u)=(\min(u,z)-1)^+,\qquad c(u,w)=\min(u,w)-1.
$$
El generador durante la entrada de déficit $z$ es
$$
L_z P(u,w)=P(a_z(u),w)+P(u,c(u,w))-2P(u,w)
$$
y es cero en estados ya decididos. La función de probabilidad de éxito con entrada futura dada tiene bordes $P(0,w)=0$ para $w>0$ y $P(u,0)=1$ para $u>0$. No se visita $(0,0)$. Para $u$ positivo, $P(u,w)$ es no creciente en $w$ porque elevar la altura de la fila 2 preserva el orden con los mismos relojes y no influye en la fila 1. En la fila $u=0$ se conserva esta monotonía poniendo $P(0,0)=1$ sólo como convención.

Probaremos $L_x P\ge0$ para cualquier futuro con déficit inicial a lo sumo $x$. Cuando el futuro ya tiene déficit cero, la función $P_\infty$ satisface $L_0P_\infty=0$ por el primer salto y $L_xP_\infty(u,w)=P_\infty(a_x(u),w)\ge0$ en el interior. Adjuntamos ahora al comienzo de un futuro ya tratado una meseta de déficit $y\le x$ y longitud $t$. Escribimos $P_t=e^{tL_y}P$, $D_t=L_xP_t$. Las derivadas se justifican en el espacio finito. Abreviamos $a=a_x(u)$, $b=a_y(u)$, $c=c(u,w)$ y omitimos el subíndice de $P_t$ en los cálculos.

Si $a=b$, $L_x$ y $L_y$ coinciden en ese estado y en los que se alcanzan desde él, pues el primer déficit sólo puede disminuir. Por tanto $\partial_tD_t=L_yD_t$ allí. Si $a>b$, se tiene $a>0$, $a_y(a)=b$, y para $c>0$ la expansión de $L_xL_yP_t$ da
$$
\begin{aligned}
\partial_tD_t(u,w)={}&D_t(u,c)-2D_t(u,w)\\
 &+P(b,c)-P(b,w)+P(a,c(a,w))-P(a,c).
\end{aligned}
\tag{DosFilas}
$$
En efecto se suman $L_yP(a,w)+L_yP(u,c)-2L_yP(u,w)$ y se agrupan los dos términos con $D_t$. Los dos incrementos restantes son no negativos por $c\le w$ y $c(a,w)\le c$. Si $c=0$ se obtiene directamente $\partial_tD_t(u,w)=-2D_t(u,w)+1-P(b,w)$. Aquí $L_yP(u,0)=0$. Así todas las ecuaciones para $D_t$ tienen términos fuera de la diagonal no negativos y fuente no negativa. La variación de constantes o la serie exponencial de la matriz tras añadir $2I$ conserva $D_t\ge0$ desde $D_0\ge0$.

La entrada alcanza el nivel en tiempo finito y sólo tiene un número finito de mesetas hasta entonces. La inducción hacia atrás prueba la desigualdad. La meseta adicional de duración $s$ al principio da probabilidad $e^{sL_x}P$, de derivada $e^{sL_x}L_x P\ge0$. La misma conclusión vale para el pasado bilateral, dado que las dos entradas coinciden hasta el instante considerado y los relojes futuros son independientes. Finalmente, al condicionar en la fila 1 completa y en la 2 hasta $T_2(k)$, el indicador de actividad ya se conoce. La brecha es cero o una exponencial fresca según ese indicador. Esto prueba las otras dos afirmaciones.

**Límite del argumento.** El segundo incremento en (DosFilas) tiene signo por tratarse de la propia fila terminal. Con tres filas ese incremento modifica a la competidora de la terminal. Por ejemplo, si su déficit pasa de uno a cero cuando el de la última fila vale uno, la probabilidad de que llegue primero la última baja de un valor positivo a cero. No se puede suprimir el otro término ni iterar este signo. La proposición sólo afirma el orden de cada marginal, sin acoplamiento simultáneo de todas las brechas.

## 8. Masa total de las coincidencias bajo desplazamientos verticales

**Resultado parcial bajo (CU).** Usamos la ley de (Doble). Añadimos una constante $t$ a los candidatos de la segunda mitad, como en [etiquetas_anillo.md](etiquetas_anillo.md) §6. La suma de las contribuciones esperadas sobre **todos** los $t$ enteros está acotada uniformemente en el período. Incluso se puede fijar el perfil reflejado. Se obtiene el orden $1/N$ en promedio sobre $N$ desplazamientos. El parámetro cero de (Doble) está fijado, y la prueba no permite elegirlo a partir del promedio.

### 8.1. Momentos con un conjunto restringido de índices

Sea $h$ directo estacionario de período $L$ con pendiente $r$, y $w$ cualquier función determinista de torsión $Lr$. Tomemos un conjunto no vacío $I$ de residuos y definamos
$$
M_I=\max_{i\in I}(h_i+w_i),\qquad
p_i^I=[1+\max(h_i,h_{i-1})+w_i-M_I]^+\quad(i\in I).
$$
El predecesor puede estar fuera de $I$. Para $2\le p\le3$, bajo (CU) y una cota de presión de orden $p$ en un compacto ampliado, se tiene
$$
\boxed{\displaystyle
\mathbb E_h\sum_{i\in I}(p_i^I)^q\le C_{K,q}\quad(1\le q<p).}
\tag{Mascara}
$$
La constante es independiente de $w,I,L$. En particular admite $q>2$ por [G] (Pol). Esta última elección es local en el compacto.

**Prueba.** Es la versión directa de [multilineas.md](multilineas.md) §15 (SaltoN). Detallamos los cambios y el uso de la uniformidad. Ponemos
$$
M_d(s)=\max_{i\in I}\{w_i+h_{i+d}(s)+rd\},\qquad c=v'(r).
$$
Por estacionariedad y traslación, $\mathbb E M_d(s)=\mathbb E M_0(0)+sv_L$. Los saltos al dejar $d$ fijo son los $p_i^I$ calculados con el perfil desplazado. Los sitios exteriores a la máscara desplazada no producen saltos. Así $\mathbb E\sum_{i\in I}p_i^I=v_L$. La parte positiva de $M_{-1}(s)-M_0(s)$ se acota por $1+|r|+\sum_{i\in I}p_i^I(s)$, pues el candidato usa $h_{i-1}$. El centrado, la traslación y el telescopado dan
$$
\mathbb E|M_d(s)-M_l(s)|\le C|d-l|.
$$
En particular el giro de la máscara no obliga a acotar las diferencias de $w$.

Para $u=t-s$ y $|l-d-cu|\le3$, se escoge antes de ver las marcas posteriores a $s$ un ganador $i$ de $M_d(s)$. Se lo conecta en el directo desde $i+d$ hasta $i+l$. En el acierto de (Ban) de [multilineas.md](multilineas.md) §3 el error respecto de $u v(r)-r(l-d)$ cuesta $C_Q u^{1/p}$ en norma $Q$ para cualquier $Q$ fijo, con $L\ge K_1 u^{(p+1)/(2p)}$. Se usa la escala sin récord y la extensión de momentos por Minkowski y Hölder indicada en §7. En el fallo de probabilidad condicional $O_B(u^{-B})$ se usa $h(t)\ge h(s)$ y la cota anterior de giro. Como $v_L\le v$, para $z\ge1$ se obtiene exactamente la variante de (BajaN)
$$
\mathbb E\left[M_d(s)+uv_L-M_l(t)-z/4\right]^+
\le C_Q u^{Q/p}z^{1-Q}+C_B u^{-B}.
$$
No hay restricción del camino a $I$, sólo de los candidatos del máximo.

Para recordar la cuenta de §15, fijamos $0<\lambda<1/4$, $T=\lfloor z^{p-\lambda}\rfloor$, $l_0=\lceil z^\lambda\rceil$. Tomamos $d_j=\lfloor cj\rfloor$, $X_j=M_{d_j}(j)-jv_L$, $Y_j=M_{d_j}(j+1)-(j+1)v_L$ y $A_j=Y_j-X_j+v_L$. Exigimos $L\ge K_1 T^{(p+1)/(2p)}$. Se suman los excesos de caída sobre $z/4$ entre $X_0$, los inicios y finales de celdas y $X_T$, en las conexiones de §15.2 de duración al menos $l_0-1$. El error común $R$ tiene media $O(1)$ tomando $Q,B$ suficientemente grandes, por la cota anterior y a lo sumo $C T^2$ pares. Dentro de una clase módulo $l_0$ se conservan las celdas interiores con $A_j>z$. Al concatenar $b$ celdas hay $b+1$ caídas. Por tanto, para $z$ grande,
$$
X_T-X_0\ge \tfrac12\sum_{\text{conservadas}}A_j-z/4-R.
$$
La diferencia tiene media cero. Promediando y usando que hay una clase con al menos $c_1 T/l_0$ celdas interiores antes de seleccionar, se obtiene
$$
\mathbb E_h\sum_{i\in I}p_i^I\mathbf1_{\{p_i^I>z\}}
\le\mathbb E[A_0\mathbf1_{\{A_0>z\}}]\le C_\lambda z^{1-p+2\lambda}.
$$
La primera desigualdad es compensación y no negatividad de todos los saltos de la celda. Para $L<K_1 T^{(p+1)/(2p)}\le C z^{(p+1)/2}$ usamos $p_i^I\le f(\eta_i)$ y [multilineas.md](multilineas.md) §7 (MomN). El mismo miembro izquierdo se acota por $C_a L z^{1-a}$ con $a$ arbitrariamente grande. Integrar eligiendo $2\lambda<p-q$ da (Mascara). El caso $q=1$ ya estaba cubierto. Las constantes pueden depender de la potencia y las constantes de presión escogidas en la ampliación de $K$.

### 8.2. Dos mitades a distancia fija

Volvemos a $L=2N$, $w_i=b_i$, $A=[1,N]$, $B=[N+1,2N]$. Condicionamos en $b$, independiente de $h$. Escribimos $q_i=1+\max(h_i,h_{i-1})+b_i$ sólo en esta subsección. Para $j\in A$ sean
$$
Z_j(t)=[\min(q_j,q_{j+N}+t)-\max(M_A,M_B+t)]^+,\qquad Q(t)=\sum_{j=1}^N Z_j(t).
$$
Se tiene $Q(0)=\sum_{j=1}^N\min(p_j,p_{j+N})$. Existe $\epsilon>0$ local en el compacto tal que, para $0\le e\le\epsilon$,
$$
\boxed{\displaystyle
\mathbb E_h \int_{\mathbb R}\sum_{j=1}^N Z_j(t)^{1+e}\,dt\le C_K .}
\tag{MasaVertical}
$$
Para perfiles enteros vale también la misma cota sustituyendo la integral por la suma en $t\in\mathbb Z$.

En efecto $Z_j(t)$ es la longitud de intersección de los intervalos $(M_A,q_j]$ y $(M_B+t,q_{j+N}+t]$, permitiendo intervalos vacíos. Para $e=0$ la integral es $p_j^A p_{j+N}^B$ por Fubini, y en el caso entero lo mismo se obtiene sumando las intersecciones de los niveles enteros. Es (Producto) de [etiquetas_anillo.md](etiquetas_anillo.md). Para $e>0$ se usa además $Z_j(t)\le\min(p_j^A,p_{j+N}^B)$. Ambos cálculos quedan acotados por $\tfrac12((p_j^A)^{2+e}+(p_{j+N}^B)^{2+e})$. Por [G] (Pol) elegimos $2+\epsilon<p_0$ y aplicamos (Mascara) a los dos conjuntos. No se usó independencia entre mitades.

En particular $\mathbb E Q(t)$ promediada sobre cualquier conjunto de $N$ enteros distintos en el caso entero, o sobre un intervalo de longitud $N$, es $O(1/N)$. Para cada $\lambda>0$ hay a lo sumo $C_K/\lambda$ enteros con $\mathbb E Q(t)\ge\lambda$. Para (Objetivo) falta controlar el posible exceso en el entero distinguido $t=0$. Una traslación simultánea de los perfiles no cambia el desfase relativo. La fórmula (DosMitades) de la nota citada muestra el término de borde que se introduce al cambiarlo.

### 8.3. Por qué el promedio no elige el origen

Tomemos un equilibrio entero de período $N$ y repitámoslo dos veces con la torsión correcta en lugar del directo de período $2N$. Los gradientes tienen simetría cíclica y el reflejado es independiente como antes. Esta construcción cumple incluso (Mascara) para máscaras arbitrarias de los $2N$ índices con una constante duplicada. En efecto se pliega cada par de pesos deterministas en un único peso, el máximo después de corregir la torsión, omitiendo las posiciones excluidas. El máximo no cambia y cada ganancia sin plegar es menor o igual que la correspondiente ganancia plegada. Cada residuo se usa a lo sumo dos veces.

Sin embargo, con $b$ de período $N$,
$$
Q(t)=\sum_{i=1}^N(p_i^A-|t|)^+,\qquad
\mathbb E Q(0)=v_N(r)\ge1.
$$
Este caso cumple (MasaVertical) al mismo orden. Lo que falla es la independencia de las marcas opuestas del anillo largo. Por tanto hace falta usar información dinámica del período largo para mejorar la cota en cero.

## 9. Comparar dos máximos cuando se separan los relojes

La siguiente desigualdad usa precisamente la independencia de esas marcas. La formulación en términos de dos valores terminales evita imponer un signo a las covarianzas del equilibrio. La covarianza que aparece está condicionada en ambos perfiles iniciales y usa sólo relojes nuevos.

Sea $N$ diádico grande, $T=N/200$. Elegimos $o\in\mathbb Z$, $I=[o-N/4,o+N/4]\cap\mathbb Z$, $J=[o-N/16,o+N/16]\cap\mathbb Z$. Partimos de los dos perfiles de (Doble). En el anillo de período $N$ ponemos
$$
x_i=h_i,\qquad y_i=h_{i+N}+Nr \quad (i\in I).
$$
Fuera de los residuos de $I$ ambas entradas valen $-\infty$. Dentro de los residuos elegidos se extienden con torsión $-Nr$. Usamos $F(x,w)=\max_{1\le i\le N}(x_i+w_i)$ para perfiles de torsiones opuestas.

A partir de $b=\max(a_i,a_{i+1})_{i\in\mathbb Z}$, entendido coordenada a coordenada, hacemos dos evoluciones reflejadas condicionalmente independientes $b^1,b^2$ con relojes nuevos y el mismo perfil inicial. Ponemos $U=F(x,b^1(T))$, $V=F(y,b^1(T))$, $V'=F(y,b^2(T))$. Para $t\in\mathbb R$ definimos
$$
D_{I,T}(t)=\mathbb E[\max(U,V'+t)-\max(U,V+t)] .
$$
La esperanza exterior incluye las entradas de (Doble).

### 9.1. Fórmula de covarianza y representación por saltos

Para todo $T>0$ se tiene
$$
\begin{split}
D_{I,T}(t)
&=\int_{\mathbb R}\mathbb E\operatorname{Cov}
  (\mathbf1_{\{U>z\}},\mathbf1_{\{V>z-t\}}\mid h,a)\,dz\ge0,\\
\int_{\mathbb R}D_{I,T}(t)\,dt
&=\mathbb E\operatorname{Cov}(U,V\mid h,a).
\end{split}
\tag{DosMax}
$$
En efecto, dado $h,a$, el par $U,V$ depende monótonamente del mismo Poisson de marcas porque cada inserción aumenta las alturas y las actualizaciones preservan el orden. Los indicadores tienen covarianza condicional no negativa. Para verlo sin regularidad en los tiempos, se aproxima por celdas temporales de malla decreciente usando el indicador de presencia de marca de cada sitio y un orden prefijado dentro de la celda. En el conjunto finito de variables independientes la desigualdad se prueba por condicionamiento sucesivo y monotonía unidimensional. En una realización con un número finito de marcas a tiempos distintos se recupera el orden exacto al refinar. La diferencia de las probabilidades de las uniones que definen los máximos es precisamente la covarianza escrita. Se integra en $z$, primero truncando y luego por integrabilidad. En la segunda igualdad se integra además en $t$ por Tonelli, se cambia a los dos umbrales independientes y se usa la fórmula de covarianza por capas. Para esta última basta recortar ambos valores en $[-L,L]$ y pasar en segunda norma, disponible a período fijo.

Para representar la misma cantidad de otra manera, evolucionamos $x(s),y(s)$ en el sentido directo, con relojes de período $N$ independientes entre sí y de las entradas. Dejamos $b$ sin evolucionar. Definimos
$$
\begin{aligned}
M_s(t)&=\max(F(x(s),b),F(y(s),b)+t),\\
u_i&=1+\max(x_i(s),x_{i-1}(s))+b_i,\\
v_i^*&=1+\max(y_i(s),y_{i-1}(s))+b_i,\\
Z_i(s,t)&=[\min(u_i,v_i^*+t)-M_s(t)]^+ .
\end{aligned}
$$
Una ganancia desde dos valores $-\infty$ se toma nula. Entonces
$$
\boxed{ D_{I,T}(t)=\int_0^T\mathbb E\sum_{i=1}^N Z_i(s,t)\,ds .}
\tag{Separacion}
$$
Para la prueba, una marca directa en $x$ aumenta $M_s$ en $(u_i-M_s)^+$ y en $y$ lo aumenta en $(v_i^*+t-M_s)^+$. Si se actualizasen simultáneamente ambas ramas, el aumento sería el máximo de los dos. Éste coincide exactamente con la ganancia de actualizar $b$ en $i$, dejando las dos ramas fijas. Condicionando en $x(s),y(s)$, la suma de los máximos tiene media $v_N$ por estacionariedad de $b$ como en (Contactos). La compensación integra por tanto $v_N+\mathbb E\sum Z_i(s,t)$. A datos de entrada fijos se puede intercambiar una marca directa y la correspondiente marca reflejada dentro de $F$, por la misma fórmula de máximo. Trasponer las marcas en orden inverso conserva la ley de los relojes. Al tiempo $T$ las dos evoluciones directas independientes dan así $\max(U,V'+t)$ en ley. La evolución reflejada común desde el tiempo cero da incremento medio $T v_N$, pues el perfil de prueba es el máximo de $x,y+t$, independiente de $b$. Restando se obtiene (Separacion). Las posiciones inicialmente inaccesibles no alteran esta identidad. El máximo inicial es finito y las alturas accesibles están acotadas a horizonte fijo por el rango inicial finito en el soporte más una cantidad lineal en las marcas.

### 9.2. El contacto en cero

Con $T=N/200$, hay constantes locales tales que
$$
\boxed{0\le v_{2N}(r)-v_N(r)\le
\frac{N}{|J|}\frac{D_{I,T}(0)}{T}+C e^{-c_1 N}.}
\tag{Cero}
$$
Aquí usamos los momentos de [multilineas.md](multilineas.md) §7 bajo (CU). En particular para (Objetivo) bastaría demostrar $D_{I,N/200}(0)\le C_K$ para las pendientes de (DosSitios).

**Prueba.** Para cada $s\le T$, acoplamos las dos evoluciones directas de (Separacion) con una directa de período $2N$ desde $h$. En los residuos de $[o-N/2,o+N/2)$ se usan los relojes de $x$, y en los de su trasladado por $N$ los de $y$. Así las dos familias son independientes y el período largo tiene los relojes requeridos. No se requiere independencia de las dos entradas. Con error de probabilidad $C e^{-c_2N}$ ningún camino desde el soporte inicial de las dos ramas avanza $N/16$ sitios hasta $s$, y al retroceder desde los índices de $J,J+N$ y sus predecesores tampoco se avanza esa distancia. Esta afirmación se pide en los tres ambientes. Para caminos invertidos el máximo de avances tiene la cota de Poisson de §3.2. Hacia adelante desde un sitio ocupado basta seguir la primera marca de cada fila siguiente para alcanzar lo más lejos posible. Se aplica Chernoff y unión sobre $O(N)$ sitios.

En el acierto, toda trayectoria desde $I$ en la primera rama se levanta dentro del primer sector del anillo largo. Lo mismo vale para la segunda en el sector opuesto, con las correcciones de altura que se cancelan contra la torsión de $b$. Por ello $M_s(0)$ no excede al máximo completo de $h(s)+b$. Para $i\in J$ los dos candidatos $u_i,v_i^*$ son exactamente los del perfil completo en $i,i+N$, por el control de los conos invertidos. Así $Z_i(s,0)$ mayora el contacto común completo. En el fallo, la pérdida en la comparación se acota en media por $C N e^{-c_2N/2}$ usando $p_i\le f(\eta_i)$, (MomN) y Cauchy–Schwarz. Por estacionariedad del largo, independencia del reflejado y (Doble), el valor medio de la suma de los contactos completos en $J$ es $|J|(v_{2N}-v_N)/N$. Integrando en $s$ y aplicando (Separacion) resulta (Cero).

**Estado.** La comparación utiliza una ventana con interior, lo que evita emparejar indebidamente dos cadenas al cruzar el borde. En (DosMax) el integral doble no es el integral de los dos indicadores con el mismo umbral. Controlar el primero a escala sublineal en $T$ no justifica una cota constante para el segundo.

### 9.3. Cuánto da el control de dos umbrales

Para $T=N/200$ y $2<p\le3$ con la cota de presión de orden $p$ en la ampliación de $K$ se obtiene
$$
\begin{aligned}
\sup_t D_{I,T}(t)&\le C T^{1/p},\\
\int_{\mathbb R} D_{I,T}(t)\,dt&\le C T^{2/p}.
\end{aligned}
\tag{DosUmbrales}
$$
En particular se puede usar la potencia previa $p_0>2$ de [G]. Para verlo, la variable $U$ se puede escribir como máximo de $a_j^1(T)+\widetilde x_j$, con $\widetilde x_j=\max(x_{j-1},x_j)$ en el levantamiento. Al reflejar los índices, $a^1$ es un perfil directo estacionario y $\widetilde x$ una máscara independiente. Para $l=\lfloor v'(r)T\rfloor$, un predictor medible dados $h,a$ es
$$
\max_j\{a_{j+l}(0)-rl+\widetilde x_j\}+T v_N(r).
$$
Por traslación y reflexión el error tiene segunda norma a lo sumo $C T^{1/p}$ por [multilineas.md](multilineas.md) §18.1 (TiempoMascara). Allí se usa $P=N$ en la notación de período y la mitad de ese período en la notación de semiperíodo. El tiempo elegido está en el intervalo indicado para $N$ grande. Lo mismo vale para $V$. Así la esperanza de cada varianza condicional es $O(T^{2/p})$. Cauchy–Schwarz en la segunda fórmula de (DosMax) prueba la cota integral. Para la puntual basta acotar el cambio por $|V'-V|$ y aplicar la misma cota de varianza.

**Pérdida.** En (Cero) hace falta $O(1)$ para $D_{I,T}(0)$. La segunda estimación de (DosUmbrales) ya da $O(1)$ al promediar sobre un intervalo de longitud $T^{2/p}$. Usar la primera estimación directamente sólo daría $O(N^{-(p-1)/p})$ en velocidad, incluso peor que la cota $O(N^{-2(p-1)/(p+1)})$ ya conocida por (Periodo). No se cuenta como mejora de exponente.

### 9.4. Otra consecuencia de los conos disjuntos

Hay un refinamiento de (MasaVertical) si computamos sólo en el interior de dos ventanas. Usemos $I,J$ de §9, con $I'=I+N$. Sea
$$
Q_J(t)=\sum_{i\in J}
\big[\min(q_i,q_{i+N}+t)-\max(M_I,M_{I'}+t)\big]^+ ,
\qquad q_i=1+\max(h_i,h_{i-1})+b_i.
$$
A diferencia de $D_{I,T}$ aquí no se integra la evolución en el tiempo. Por la misma intersección que en §8.2 y por [multilineas.md](multilineas.md) §19 (InteriorExacto),
$$
\mathbb E\int_{\mathbb R} Q_J(t)\,dt
=\mathbb E\sum_{i\in J}p_i^I p_{i+N}^{I'}
\le C N^{-2(p-2)/(p+1)}.
\tag{Interior}
$$
También se tiene la versión discreta para perfiles enteros. El paso de conos cortos en §18.3 ya da $C N^{-(p-2)/p}$. La versión de §§18.4–18.5 usa bandas móviles hasta $N^{2p/(p+1)-\theta}$ con $\theta>0$ y tiene una pérdida de potencia arbitrariamente pequeña. El §19 elimina esa pérdida tomando tiempos diádicos desde un múltiplo fijo de $N^{2p/(p+1)}$, reteniendo el fallo previo en cada ensayo y aplicando Hölder al corchete condicionado en el pasado. La esperanza en (Interior) usa **ambas** leyes estacionarias. El control de un producto de las ganancias proviene de la variación cuadrática de la esperanza condicional del máximo enmascarado, después de separar los relojes directos de los dos sectores. No se atribuye esta independencia a los dos perfiles de entrada.

En cero, como $M_I,M_{I'}\le M$ para el máximo del período entero de (Doble), resulta
$$
\frac{|J|}N\,(v_{2N}-v_N)\le \mathbb E Q_J(0).
$$
De nuevo falta pasar del área al valor en cero. Para fijar las escalas, si se pudiera controlar ese valor por una constante por el área dividida por $N^\sigma$, se llegaría a la potencia $2(p-2)/(p+1)+\sigma$ en la velocidad. Para mejorar la ya conocida por (Periodo) se necesitaría $\sigma>2/(p+1)$. La fórmula no prueba tal dispersión en $t$.

### 9.5. Una mejora condicional que sólo exige una ganancia en área

Para el mayorante $R_N(t)$ de [multilineas.md](multilineas.md) §20 (SobreN) se puede evitar postular una anchura. El mayorante suma, a distintas escalas, productos de probabilidades condicionadas de que una marca cambie la respuesta a un test de umbral. Con $T=(N/K_2)^{2p/(p+1)}$ e $I_N=\int R_N$, allí se prueba
$$
\begin{aligned}
\mathbb E Q_J(t)&\le R_N(t)+O_B(N^{-B}),\\
|2R_N(t)-R_N(t+l)-R_N(t-l)|&\le C |l|/T.
\end{aligned}
$$
La segunda línea se obtiene tomando la diferencia de los dos indicadores desplazados por $l$ en la isometría de la martingala de Doob. Para dos realizaciones de la variable terminal, la diferencia de sus indicadores es, salvo signo, el indicador de un intervalo en el umbral. La diferencia simétrica con su trasladado tiene longitud a lo sumo $2|l|$. Esto controla cada cuadrado después de tomar diferencias en las **dos** ramas. Al promediar simétricamente en $[t-L,t+L]$ se obtiene $R_N(t)\le I_N/(2L)+CL/T$. En particular,
$$
v_{2N}-v_N\le C\sqrt{I_N/T}+O_B(N^{-B}).
$$
Alcanza que $I_N\le C N^{-s}$ con $s>2(p-2)/(p+1)$ localmente uniforme para mejorar la potencia $p<3$. En efecto se obtiene la potencia $\beta'=\min(1,p/(p+1)+s/2)$ en velocidad y $\gamma'=2/\beta'$ por el §3. Para esta deducción bastan los períodos diádicos y las pendientes $k/N$ de (DosSitios) si se usa la interpolación de §3. La estimación disponible del área es $s=2(p-2)/(p+1)$. El área que se necesita mejorar es la de (SobreN), que al retirar fallos y ampliar el conjunto de sitios puede exceder la del observable en (Interior).

## 10. Una brecha después de un número arbitrario de filas

**Resultado sin (CU) con restricción sobre el salto.** Con los datos de §7 y $m\ge2$ filas, la comparación de la probabilidad de actividad, de la media y de la cola de una sola brecha sigue valiendo si el salto tras la meseta lleva la entrada a una altura al menos $k-m$. La altura previa puede ser arbitrariamente baja.

La demostración completa está en [tres_filas.md](tres_filas.md) §4. Se reduce al signo de $L_x^{[m]}P$ como en §7. En $m=n+1$ filas el nivel hasta el que se necesita la primera fila es $k-n+1$, porque entre las $n$ restantes hay que conocer también la llegada de la penúltima. Si la entrada ya alcanza $k-n$, una primera marca basta para llegar a ese umbral. En el caso de borde puede hacer falta una espera adicional.

El argumento que permite integrar esa espera compara, en las $n$ filas restantes, la entrada constante de déficit $n-1$ y la de déficit $n$ durante un tiempo dado seguida de $n-1$. Sólo puede retrasarse la penúltima fila. Sean $U_j$ los tiempos de la cadena más rápida desde el comienzo hasta la fila $j$. Si el retraso convierte una derrota en triunfo, los alcances de la penúltima en la versión rápida y de la última en ambas versiones tienen que ser $U_{n-1}$ y $U_n$, respectivamente. El primer cambio no puede ocurrir antes de la cadena y el siguiente alcance usa una marca propia. Al aumentar los déficits iniciales los dos tiempos permanecen en sus techos y el alcance demorado sólo puede aumentar. La probabilidad de conversión es por tanto creciente en esos déficits. Esta propiedad da la comparación entre los dos semigrupos en (Borde3) de la nota citada. El resto de la expresión es no negativo por inducción a partir del §7. La afirmación es marginal y no cuantifica el efecto de mesetas anteriores a las indicadas.

### 10.1. Una unidad adicional

En [tres_filas.md](tres_filas.md) §§5–7 se alcanza también $k-m-1$ como altura mínima inmediatamente posterior al salto. La base de tres filas usa (Vecina) junto con las estimaciones (Margen4) y (Pequena4). En la inducción aparece ahora
$$
K_n=\left[(I-L_{n+1}^{[n]})^{-1}-(I-L_n^{[n]})^{-1}\right]P_0^{[n]},
$$
donde $P_0^{[n]}$ usa déficit $n-1$. Es la diferencia entre dos mesetas exponenciales de igual duración en ley pero de distintas alturas antes de la misma entrada final. No es no negativa en dos filas. En tres, (BaseK) compensa los términos negativos y da monotonía. Para $n>3$ la identidad de resolventes (RecK) propaga las dos propiedades y (Variacion3) cierra la inducción. El §8 del mismo archivo localiza un término estrictamente negativo en el siguiente intento de extensión. El signo es de uno de los sumandos, no de la derivada completa.

## 11. Inversión de una entrada bilateral mediante una única semilla

### 11.1. Un mínimo aleatorio para cada nivel

Fijamos $m\ge1$. En $m$ relojes auxiliares de tasa uno, independientes de la entrada, sea $G_m(t)$ el máximo número de marcas en una lista temporalmente creciente en $(0,t]$ con filas no decrecientes que visita todas las filas $1,\ldots,m$. Se da valor $-\infty$ cuando no hay lista. Es la convención de [C] §13.1 (Rev) con nacimiento obligatorio. Definimos
$$
\tau_m(q)=\inf\{t:G_m(t)\ge q\},\qquad q\in\mathbb Z .
$$
Para $q\le m$ todos estos tiempos son el de la primera llegada por la cadena de $m$ filas. Es una suma de $m$ exponenciales de tasa uno. A $m$ fijo, $G_m(t)/t\to1$ casi seguramente. Para la cota inferior se sigue esa cadena y luego todas las marcas de la última fila. Para la superior cada trayectoria usa intervalos consecutivos de duración total $t$ y cada conteo de fila en un intervalo difiere de su duración en a lo sumo dos veces el máximo del proceso centrado hasta $t$, más dos por los extremos. Dicho máximo es $o(t)$ por la ley fuerte. Así $\tau_m(q)/q\to1$ al tender $q$ a infinito.

Sea $A(l)$ el tiempo en que una entrada de altura entera alcanza $l$. Admitimos empates dentro de un lote. Se supone $A(l)/l\to p\in(0,1)$ en el pasado y que se alcanzan todos los niveles. Se aplica la construcción bilateral de [A] (Cola) a las $m$ filas independientes siguientes. Para **cada** $k$, condicionalmente en la entrada,
$$
\boxed{\displaystyle
T_m(k)\ \stackrel{\rm ley}{=}\ F_m(k;A)
:=\min_{q\ge m}\{A(k-q)+\tau_m(q)\}.}
\tag{MinNivel}
$$
En particular el lado derecho usa un solo proceso $G_m$ para todos los candidatos de ese mínimo.

**Prueba.** A tiempo terminal fijo $t$, (Cola) iterada da el máximo de la altura de entrada en la primera marca de la lista más la longitud de la lista, sobre listas que visitan las $m$ filas y terminan a más tardar en $t$. Se obtiene por inducción sobre las filas, incluyendo todas las marcas posibles durante cada estancia. Al recorrer hacia atrás los relojes desde $t$ e invertir el orden de las filas, las listas admisibles en $[A(l),t]$ corresponden a las listas de la definición de $G_m(t-A(l))$. Las convenciones en extremos deterministas dados los $A$ no importan casi seguramente. La misma reflexión vale para todos los $l$ a la vez. Por tanto la probabilidad de haber alcanzado $k$ a tiempo $t$ es la de que $A(l)+\tau_m(k-l)\le t$ para algún $l$. Para $k-l\le m$ basta el menor $l$ de ese rango. En el otro extremo el costo tiende a infinito por las dos leyes fuertes. Esto prueba (MinNivel) al variar $t$. La reflexión depende de $t$, de modo que esta prueba sólo identifica una marginal.

Ambos lados tienen primeros momentos finitos para cada entrada como arriba. Para la parte positiva basta $q=m$. Para la negativa se eligen $p<p'<p''<1$ con $A(k-q)\ge-C-p'q$. La probabilidad de $\tau_m(q)\le p''q$ es exponencialmente pequeña en $q$ a $m$ fijo, por la cota con los máximos de los conteos centrados y la desigualdad exponencial de Poisson. Así se puede sumar el costo $(C+p'q)$ en los índices grandes que dan un valor negativo. No se pretende uniformidad en $m$ de este argumento de integrabilidad.

En la ley (Nivel), $A(l)=T_0(l)$ cumple estas hipótesis con $p=1/v$ por la ley de grandes números de [A] y el cambio de origen. Los relojes a la derecha siguen siendo independientes de la entrada como en §5.4.

### 11.2. Respuesta a una meseta

Para $b\in\mathbb Z$ y $s\ge0$ pongamos $A_s(l)=A(l)+s\mathbf1_{\{l>b\}}$. Si hay empate inicial se permite partir un lote. Sea $L_s(k)$ el **menor** nivel de entrada $k-q$ que minimiza en (MinNivel) para $A_s$. Definimos $D_s(k)=\mathbb P\{L_s(k)>b\}$, probabilidad sólo en la semilla. Por derivación derecha de un mínimo de dos funciones afines,
$$
\partial_s^+\mathbb E F_m(k;A_s)=D_s(k).
$$
En un empate entre los dos grupos la derivada derecha es cero, lo que explica la elección del menor nivel. Los cocientes incrementales están entre cero y uno. Usando (Punta) y la espera exponencial posterior al alcance en la fila $m$,
$$
\boxed{\displaystyle
\mathbb P_{A_t}\{S_m(k)=1\}-\mathbb P_{A_s}\{S_m(k)=1\}
=\int_s^t [D_u(k+1)-D_u(k)]\,du,\quad 0\le s\le t.}
\tag{Respuesta}
$$
Aquí $\mathbb P_{A_s}$ usa las $m$ filas con entrada dada. La identidad requiere sólo la diferencia de dos esperanzas de tiempos. No requiere la distribución conjunta de (MinNivel) en $k,k+1$. El orden de la actividad para todos los largos de esa meseta equivale a $D_s(k+1)\ge D_s(k)$ para todo $s\ge0$, por las derivadas derechas. Para $k-b<m$ ambos términos son cero. Para $m\ge2$ las proposiciones del §10 dan el signo también cuando la altura después de la meseta es al menos $k-m-1$. Para $m=1$ vale sin restricción por [actividad_inversa.md](actividad_inversa.md) §5 (Entera). Se acoplan los conteos adicionales sólo en la brecha modificada.

No cabe imponer el orden de los ganadores trayectoria por trayectoria. Por ejemplo, $m=1$, $b=0$, $k=2$, $A(0)=0$, $A(1)=a>0$, $A(2)>2a+2$. Consideremos primero sólo los niveles no negativos. Escribamos $\tau_1(q)=E_1+\cdots+E_q$ con exponenciales independientes. En $E_2>a$ gana el nivel uno para $k=2$. En $0<E_3<a$ y $E_2+E_3<2a+2$ gana el cero para $k=3$. El suceso conjunto tiene probabilidad positiva. Se puede completar el ejemplo con $A(-j)=-p j$ para $j\ge1$, $0<p<1$, y una continuación creciente no acotada después del segundo nivel. Para que ningún candidato negativo gane basta, en el suceso anterior, exigir además $E_2-a+E_3>p$ y $\sum_{i=4}^{3+n}E_i>pn$ para todo $n\ge1$. En efecto para $k=2$ y $j\ge1$ la diferencia contra el ganador es $E_2-a+E_3-p+\sum_{i=4}^{2+j}(E_i-p)$, y para $k=3$ es $\sum_{i=4}^{3+j}(E_i-p)$. Las condiciones sobre las primeras tres esperas son compatibles, y la caminata posterior de deriva positiva tiene probabilidad positiva de permanecer estrictamente positiva. Basta imponer un primer incremento grande e independiente del ínfimo casi seguramente finito de la caminata restante. La inversión de ganadores no refuta el orden de las probabilidades.

### 11.3. Dos interpretaciones del mismo sesgo

En adelante $w=v(r)>1$, $p=1/w$ y $c=v'(r)\in(0,1)$. Definimos
$$
Z_m(w)=\sup_{t\ge0}\{G_m(t)-wt\}
=\max_{q\ge m}\{q-w\tau_m(q)\},\qquad
B_m(w)=-mr-\mathbb E Z_m(w).
$$
Para el equilibrio de pendiente $r$ tomemos por separado

* la corriente en tiempo ordinario $C(t)=h_0(0)-h_0(-t)$, $t\ge0$,
* los tiempos de la Palm por unidad $A(l)=T_0(l)$ con $A(0)=0$.

En cada caso la semilla es independiente. Se tiene
$$
\boxed{\begin{aligned}
B_m(w)
&=\mathbb E\sup_{t\ge0}[G_m(t)-C(t)]-\mathbb E Z_m(w)\\
&=w\left(\mathbb E\min_{q\ge m}[\tau_m(q)-pq]
-\widehat{\mathbb E}\min_{q\ge m}[\tau_m(q)+A(-q)]\right)\ge0 .
\end{aligned}}
\tag{DosSesgos}
$$
En efecto, para la primera línea se invierten las marcas desde cero como en (MinNivel). El supremo tiene la ley de $h_m(0)-h_0(0)$, de media $-mr$. Se puede tomar el tiempo de la primera marca original de cada lista como su inicio. Para la segunda línea, por [signos.md](signos.md) §1 (Areas),
$\widehat{\mathbb E}(T_i(0)-T_{i-1}(0))=r/w$. Sumamos en $i$ y usamos (MinNivel) con $k=0$. El mínimo lineal es $-Z_m(w)/w$. La no negatividad se sigue de Jensen dado el proceso $G_m$, pues $\mathbb E C(t)=wt$ y $\widehat{\mathbb E} A(-q)=-pq$. Los momentos de $Z_m$ se verifican también en §12. Se usó el mismo valor de la pendiente en las dos leyes, sin identificar sus orígenes.

Hay una forma directamente computable desde una entrada lineal. Para la red de colas con entrada real $h_0(t)=wt$ y las $m$ salidas bilaterales sucesivas de (Cola), sean $\eta_i^{\rm lin}=h_{i-1}(0)-h_i(0)$. La fórmula de listas es válida para alturas reales y da $h_i(0)\stackrel{\rm ley}= Z_i(w)$. Trasladar el tiempo y restar la altura de entrada preserva la ley. Luego cada salida tiene corriente media $w$ y por compensación $\mathbb E(\eta_i^{\rm lin})^+=w-1$. Por telescopado,
$$
B_m(w)=\sum_{i=1}^m\left[\mathbb E_r\eta_0^--\mathbb E(\eta_i^{\rm lin})^-\right].
\tag{Inventarios}
$$
No se ha impuesto signo a cada sumando.

## 12. Presión con número fijo de filas y tiempo final libre

**Proposición bajo (CU).** En cada compacto interior $K$, para $b>0$ suficientemente pequeño existe una única raíz local $r_b(w)$ con
$$
P(b,r_b(w))=bw,\qquad w=v(r),\quad r\in K.
$$
La presión con tiempo libre satisface
$$
\boxed{\begin{aligned}
\Lambda_b(w)&=\lim_{m\to\infty}\frac1m\log\mathbb E e^{b Z_m(w)}
=\sup_{m\ge1}\frac1m\log\mathbb E e^{b Z_m(w)}=-b r_b(w),\\
0\le \Lambda_b(w)+br&\asymp_K\Delta_b(r).
\end{aligned}}
\tag{PresTiempo}
$$
En particular la primera línea acota el momento a **cada** $m$ sin un prefactor que crezca con el número de filas.

**Prueba.** Por [A] (Sand) y [B] §2, $P(b,x)/b$ es convexa en $x$ y está entre $v(x)$ y $v(x)+C b$ en un compacto ampliado. La convexidad también se ve directamente en el momento de $W_t$ por máximo de afines y Hölder. Al acotar las secantes mediante las de dos intervalos exteriores fijos, las secantes en un entorno de $K$ quedan entre constantes estrictamente positivas $c_1,c_2$ para $b$ pequeño. Se usa aquí que $v'$ es positiva en todo el compacto ampliado. Esto da la raíz, $0\le r-r_b(w)\le C b$ y
$$
c_1 b(r-r_b(w))\le\Delta_b(r)\le c_2 b(r-r_b(w)).
$$

Para $x$ fijo en ese entorno consideramos la serie positiva
$$
\mathcal S(x)=\sum_{m\ge1} e^{b x m}\mathbb E e^{b Z_m(w)}.
$$
Si $P(b,x)<bw$ elegimos $\epsilon>0$ con $P(b,x+\epsilon)<bw$. Al redondear el tiempo hacia arriba, por monotonía de $G_m$,
$$
\mathcal S(x)\le e^{bw}\sum_{j\ge1}e^{-bwj}
\sum_{m\ge1}e^{bxm}\mathbb E e^{b G_m(j)}.
$$
A tiempo fijo $G_m(j)\le H(j,m-1)$ en el acoplamiento que permite empezar sin marca en la primera fila. Una semilla de ese desplazamiento, trasladada al destino cero, es un candidato de $W_j(x+\epsilon)$ con premio adicional $(x+\epsilon)(m-1)$. Entonces la suma interior es a lo sumo
$$
e^{bx}\sum_{m\ge1}e^{-b\epsilon(m-1)}
\exp\{jP(b,x+\epsilon)\}
$$
por [A] (Sand). Se obtiene convergencia y de paso integrabilidad exponencial superior para $Z_m$. Por abajo se usa $Z_m\ge m-w\tau_m(m)$. La elección de $x$ se puede hacer para cada $w$ con el mismo margen de $b$.

Si $P(b,x)>bw$, para $u>0$ exigimos en la primera fila una marca en $(0,1]$ y usamos luego la semilla libre de duración $u$ a desplazamiento $m-1$, en los relojes posteriores independientes. Así
$$
\mathcal S(x)\ge (1-e^{-1})e^{b(1+x-w)}e^{-bwu}
\sum_{n\ge0} e^{bxn}\mathbb E e^{b H(u,n)}
\ge (1-e^{-1})e^{b(1+x-w)} e^{-bwu}\mathbb E e^{b W_u(x)} .
$$
El último miembro no está acotado al crecer $u$, por la definición de $P$. En los dos argumentos basta la ley de una semilla para cada desplazamiento. No se ha cambiado la dependencia de las semillas de un máximo conjunto.

Por último, elegimos la hora del primer máximo de $G_m(t)-wt$ en las primeras $m$ filas. Es finita por $w>1$ y la ley fuerte de §11.1. No necesita ser tiempo de parada. Trasladamos a esa hora los relojes de las $n$ filas nuevas, independientes de las primeras $m$. Concatenando las listas ganadoras obtenemos en este acoplamiento $Z_{m+n}\ge Z_m+Z'_n$ con $Z'_n$ independiente y de la ley de $Z_n$. Así los logaritmos de los momentos son superaditivos y el límite es el supremo por el lema de Fekete. El criterio de la raíz de la serie da $\Lambda_b=-b r_b$ por los dos lados de $r_b$. No hace falta resolver la convergencia en el borde. Esto prueba (PresTiempo).

### 12.1. Un criterio en medias de la cola con entrada lineal

Para $2<\nu\le3$, localmente uniformemente bajo (CU),
$$
\boxed{\Delta_b(r)=O(b^\nu)\quad\Longleftrightarrow\quad
0\le B_m(v(r))=O(m^{1/\nu}).}
\tag{MediaTiempo}
$$
Por tanto basta controlar (Inventarios) en $C_K m^{1/3}$ para (Objetivo). La condición se refiere a una entrada lineal determinista en tiempo, con relojes de las filas sucesivas independientes.

**De presión a media.** En el caso $m\ge2$ ponemos $u=(m-1)/c$. Esperamos la primera marca de la primera fila y después ensayamos un puente de duración $u$ con desplazamiento $m-1$. A diferencia de una hora elegida por maximización, aquí se puede usar Markov fuerte en la primera fila. En el acceso, si la espera es $E$, obtenemos
$$
Z_m(w)+mr\ge 1+r-wE+H(u,m-1)+(m-1)r-uw .
$$
El déficit del puente en primera norma es $O_K(u^{1/\nu})$ por [F] (Pu), (ParPu) como en [multilineas.md](multilineas.md) §3 (P), sin récord. En falta de acceso usamos $Z_m\ge m-w\tau_m(m)$ y Cauchy–Schwarz con la probabilidad exponencial de fallo, pues $c$ está separado de uno. Para $m=1$ basta la misma cota inferior con la primera llegada. El signo ya está en (DosSesgos).

**De media a presión.** Si la potencia falla en un compacto, usamos la selección (R) de [multilineas.md](multilineas.md) §2 en un intervalo interior ampliado. Para evitar confusión con el número de filas, escribimos $M=\Delta_b(r)/b^\nu\to\infty$, $H_*=1/b$, $t=H_*^\nu/M$, $R=\sqrt{tH_*}$. La potencia previa de [G] (Pol) permite tomar $2<\nu_-<\nu$ tal que
$$
\Delta_{\epsilon b}(r)\le2\epsilon^{\nu_-}/t,\qquad 0<\epsilon\le1 .
$$
Cuando $\nu$ ya está cubierta por (Pol) no hay fallo. Por la excursión con extremos deterministas de [auditoria_vacio.md](auditoria_vacio.md) §3 (3), aplicable con ese récord como se justifica antes de (SesN), hay constantes $\tau,z,\pi>0$ y $n=c\tau t+O(R)$ determinista con
$$
\mathbb P\{H(\tau t,n)+rn-\tau t w\ge zH_*\}\ge\pi .
$$
Importa usar el puente de (3) antes de tomar el máximo en (ExcN). Con $m=n+1$ insertamos una primera marca de nacimiento en la unidad anterior como en (PresTiempo). Para $Y=Z_m(w)+mr$ se sigue
$$
\mathbb P(Y\ge z H_*/2)\ge (1-e^{-1})\pi
$$
avanzando en el récord, pues $1+r-w$ es localmente acotado. Ahora $m\asymp t$ y con $a=\epsilon b$,
$$
1-aB_m(w)+c_3\epsilon^2
\le\mathbb E e^{a Y}
\le e^{C m\Delta_a(r)}
\le e^{C'\epsilon^{\nu_-}}.
$$
La primera cota es $e^x\ge1+x+(x^+)^2/2$ y la segunda (PresTiempo) a parámetro $a$. Elegimos $\epsilon>0$ fijo suficientemente pequeño por $\nu_->2$. Resulta $B_m(w)\ge c_4 H_*$, que contradice la cota postulada al ser $H_*/m^{1/\nu}\asymp M^{1/\nu}\to\infty$. El uso de las constantes de (PresTiempo) sólo requiere que la sucesión de pendientes esté en un compacto interior fijo. El intervalo ampliado del récord satisface esta condición.

**Regreso al objetivo y estado.** Para $\nu=3$ la presión así obtenida daría por [F] (EspP) la cota $C e^{-c n\delta^2}$ por cada desviación de $n\delta/2$ de una suma ordinaria de $n$ gradientes, con las pendientes en un mismo compacto ampliado. En el vacío una de esas dos desviaciones ocurre. Basta tomar $n=\lfloor A/\delta^2\rfloor$, hacer $\delta\downarrow0$ y luego $A\to\infty$. La recíproca a presión cúbica es [I] (Vacio) o [auditoria_vacio.md](auditoria_vacio.md). El criterio (MediaTiempo) no aporta aún una cota independiente de orden $m^{1/3}$.

## 13. Dos copias de la respuesta a una sola marca

**Criterio suficiente bajo (CU).** Volvemos a la recta infinita, a una sola pendiente $r$ y a un instante ordinario de equilibrio. Insertamos una marca en la fila cero en tiempo cero y, desde ese instante, usamos las mismas marcas en las evoluciones con y sin inserción. Denotamos por
$$
U_x(s)=h^{\rm ins}_x(s)-h_x(s),\qquad
L(s)=\max_{x\in\mathbb Z} U_x(s),\qquad
M(s,\eta)=\mathbb E[L(s)\mid\eta(0)=\eta].
$$
Para cada $s$ el soporte es finito por el cono de Poisson y $L(s)$ es no creciente en el tiempo por contracción en norma uniforme. Son enteros entre cero y $f(\eta_0)$ los aumentos y su máximo, antes de la esperanza condicional. Para dos lotes independientes de relojes posteriores a cero y una misma entrada ordinaria,
$$
A_r(s):=\mathbb E_r M(s,\eta)^2=\mathbb E_r[L^{(1)}(s)L^{(2)}(s)].
$$
El mismo perfil se usa en las cuatro evoluciones. No se sesga por el tamaño de la marca insertada y no se añade una unidad fija en vez de una marca.

Sea $2<p\le3$, $q=3(p-1)/(2p)$. Probaremos que localmente en la pendiente
$$
\boxed{\displaystyle
A_r(s)\le C_K s^{-q}\quad(s\ge1)
\quad\Longrightarrow\quad \Delta_b(r)=O_K(b^p).}
\tag{Supervivencia}
$$
En particular **$q=1$ bastaría para (Objetivo)**, y en general el exponente de distancia correspondiente es $\gamma=3/q-1$. La prueba utiliza la representación cronológica de [A] §12, con una localización en espacio y en tiempo del corchete. El criterio sólo pregunta por los dos máximos de las respuestas. No se exige coincidencia de los sitios donde ocurren, ni acotar la suma de las respuestas en cada realización. La cota de la izquierda queda abierta.

### 13.1. Una variable acotada con varianza condicional grande

Supongamos que falla la potencia $p$ en un compacto interior. Elegimos la sucesión de [auditoria_vacio.md](auditoria_vacio.md) §§2–3. Usamos aquí $H_*$ para la escala vertical, reservando $H$ al premio de semilla. En cada miembro de la sucesión,
$$
m_*=\Delta_b(r)/b^p\longrightarrow\infty,\qquad H_*=1/b,\quad
t=H_*^p/m_*,\quad R=\sqrt{tH_*},\quad d=H_*/R,\quad c=v'(r).
$$
Las pendientes $r$ permanecen en un intervalo compacto interior ampliado una vez. Las constantes que siguen son uniformes en esta sucesión. Para $T=\tau t$, $n=cT+O(R)$ determinista, hay $z,\pi,d_*>0$ fijos tales que
$$
Y=h_0(T)-h_{-n}(0)+rn-Tv(r),\qquad
\mathbb P(Y\ge zH_*\mid\eta(0))\ge\pi,\qquad
\mathbb P(Y<zH_*/2)\ge d_* .
$$
En efecto, la primera probabilidad es la del candidato de (3) en esa nota, como minorante. Para la segunda se usa que $\mathbb E Y=0$ y que su parte negativa en el acceso se controla en segunda norma por $C H_*$ por el puente (2). En falta de acceso la primera media cuesta $O(T e^{-c_1 T})$ por el camino vertical y la independencia del perfil inicial. El argumento de (4) de la misma nota sólo exige estos momentos.

Sea $\varphi(y)=\min((y-zH_*/2)^+,zH_*/2)$ y $F=\varphi(Y)$. Comparando dos copias condicionales o usando la fórmula de la varianza como semidiferencia cuadrática,
$$
\mathbb E\operatorname{Var}(F\mid\eta(0))\ge c_2 H_*^2,\qquad
c_2=\pi d_* z^2/4.
\tag{VarRecorte}
$$
El recorte es creciente y $1$-Lipschitz, propiedades que se conservan incluso en los extremos de su intervalo lineal.

### 13.2. Banda de los óptimos hasta un destino

Para $0\le s\le T$ ponemos $y(s)=-\lfloor c(T-s)\rfloor$. Para cada $D$ fijo grande, con excepción de probabilidad a lo sumo $C/D+o(1)$, todo camino óptimo desde el perfil de tiempo cero a $(0,T)$ está contenido en
$$
|i-y(s)|\le \lceil DR\rceil+2.
\tag{BandaMarca}
$$
El término $o(1)$ es al avanzar en la sucesión a $D$ fijo. Se dan los detalles porque una unión sobre un número creciente de tiempos podría perder la potencia del criterio.

Sea $a=\lceil DR\rceil$ y tomemos cada uno de los signos $\sigma=\pm1$. En cualquier instante consideramos las filas $i=y(s)+\sigma a+j$, $|j|\le1$. La contribución de un camino por $(i,s)$, centrada como $Y$, es a lo sumo la suma de
$$
\begin{aligned}
U(i,s)&=h_i(s)-h_{-n}(0)+r(i+n)-sv(r),\\
V(i,s)&=H_{s,T}(i,0)-ri-(T-s)v(r).
\end{aligned}
$$
Se usan las marcas de $(0,s]$ y $(s,T]$ respectivamente. Para excluir un paso por el borde alcanza examinar instantes racionales en $(0,T)$. En efecto un camino fuera de la banda tiene que volver hacia el destino. La distancia al centro cambia en saltos unitarios, salvo coincidencias con los cambios del centro de probabilidad cero para los relojes, y el camino permanece en la franja indicada durante un intervalo de tiempo positivo. El estado a tiempo cero o el lado de una marca se trata del mismo modo. Se puede por tanto probar los mayorantes sobre cualquier lista finita de racionales, con constantes independientes de la lista, y pasar por unión creciente.

**Tramo final.** Elegimos $\lambda=-\sigma\theta Dd$ con $\theta>0$ pequeña fija. En la misma realización, para $u=T-s$,
$$
V(i,s)\le W_{s,T}^0(r+\lambda)-uv(r+\lambda)
+\lambda(i+cu)+C u\lambda^2
\le W_{s,T}^0(r+\lambda)-uv(r+\lambda)-4e D^2 H_*
$$
para cierto $e>0$. Aquí $W_{s,T}^0$ es el máximo con recta inicial desde el tiempo $s$, y usamos $td^2=H_*$, $Rd=H_*$, $i+cu=\sigma a+O(1)$ y (CU). Para $D$ fijo la pendiente perturbada está dentro del margen de (2) de [auditoria_vacio.md](auditoria_vacio.md) al avanzar en el récord.

El máximo centrado en la última expresión excede $2eD^2 H_*$ en alguno de los tiempos de la lista con probabilidad a lo sumo $C\exp(-c_3 D^2)$. Para probarlo, se revelan las marcas hacia atrás desde $T$ y se para en el primer $u$ de la lista con esa excedencia. Se guarda el origen del ganador y se prolonga hacia atrás hasta tiempo $-T$ con un puente de duración $2T-u$ y desplazamiento $\lfloor v'(r+\lambda)(2T-u)\rfloor$ hacia ese origen. Las marcas son nuevas por independencia en cada uno de los posibles tiempos de parada de la lista. La duración está entre $T$ y $2T$. Por [F] (Pu), (ParPu) en la aplicación (2), el puente inclinado pierde a lo sumo $C H_*$ con probabilidad al menos $1/2$, incluida la condición de acceso. Las constantes son uniformes para la pendiente perturbada porque su margen en el intervalo del récord es al menos la mitad del de $r$ y la cota sobre la presión vale en ese intervalo. Para $D$ grande esto da en $W_{-T,T}^0(r+\lambda)$ un exceso de al menos $e D^2 H_*$. Por [A] (Sand) y $2T\Delta_b(r+\lambda)\le4\tau$ el último suceso tiene probabilidad a lo sumo $\exp(4\tau-eD^2)$. Esto prueba la afirmación. Fuera de la excepción queda $V(i,s)\le-2eD^2 H_*$ en todo el borde examinado.

**Tramo inicial.** Ahora paramos hacia adelante en el primer $s$ de la lista con $U(i,s)> eD^2 H_*$ en una de las filas elegidas. Desde esa fila prolongamos hasta $x=\lfloor cT\rfloor+\sigma a$ a tiempo $2T$. Se tiene $x-i=c(2T-s)+O(1)$ y la duración está entre $T$ y $2T$. De nuevo hay probabilidad condicional al menos $1/2$ de perder a lo sumo $C H_*$. Por tanto basta acotar la probabilidad de que
$$
h_x(2T)-h_{-n}(0)+r(x+n)-2Tv(r)>e D^2H_*/2.
$$
Si se sustituye $-n$ por $x-\lfloor 2cT\rfloor$ y se corrige en consecuencia el término lineal, la primera norma del lado izquierdo es $O(H_*)$ por la media cero y la cota del déficit del puente en (2), con la misma estimación de falta de acceso que en §13.1. El cambio de ancla cuesta a lo sumo $C(1+D)H_*$ en primera norma por (5)–(6) de [auditoria_vacio.md](auditoria_vacio.md), sumando intervalos de longitud $\lfloor R\rfloor$ y usando media cero. Markov da $C/D$. Ninguna de estas cotas condiciona el perfil en la selección del borde.

En el éxito de los dos controles, un camino por el borde vale a lo sumo $-eD^2 H_*$ tras centrar. La probabilidad de $Y\le-eD^2 H_*$ es $O(1/D^2)+o(1)$ por el déficit de §13.1. Esto termina la prueba de (BandaMarca).

### 13.3. Energía de las marcas y supervivencia simultánea

Sea $\mathcal F_s$ la información del perfil inicial y las marcas hasta $s$. Para $0<s<T$ y fila $i$, denotemos por $g_i(s)$ el aumento de $F$ por insertar una marca en $(i,s)$, promediado sobre los relojes posteriores dados $\mathcal F_{s-}$. La isometría cronológica de [A] §12 (Est), aplicada al recorte, da
$$
\int_0^T\mathbb E\sum_i g_i(s)^2\,ds
=\mathbb E\operatorname{Var}(F\mid\eta(0)).
\tag{EnerMarca}
$$
La misma igualdad en un intervalo final $[s_0,T]$ tiene a derecha $\mathbb E\operatorname{Var}(F\mid\mathcal F_{s_0})$. Vale también para diferencias entre dos variables acotadas. Para recordar su justificación, en una caja finita la martingala de esperanza condicional tiene salto en una marca igual a esa diferencia promediada. Entre marcas la evolución del predictor tiene variación finita por integración sobre los relojes restantes, y la compensación de los cuadrados de los saltos da la isometría. Para el destino fijo a tiempo finito basta truncar las filas iniciales del cono hacia atrás. Los funcionales acotados convergen en segunda norma por el cono de Poisson. La isometría hace converger en segunda norma las respuestas en el producto de tiempo, conteo de filas y probabilidad. Para cada sitio y tiempo deterministas se identifica el límite por el mismo cono con una marca añadida, por lo que vale la fórmula en la recta.

Podemos retirar de la izquierda de (EnerMarca) dos regiones.

1. **Fuera de la banda.** Sea $F_D$ el mismo recorte calculado sólo con caminos dentro de (BandaMarca), dando al recorte valor cero si no hay camino. Se puede restringir a las listas de decisiones de la dinámica original, donde quedarse en una marca también cobra una unidad. El funcional sólo usa las marcas de la banda, incluidos los sitios donde un camino podría saltar, ampliándola una fila si es preciso. Fuera de esa banda ampliada la respuesta de $F_D$ es cero. Por la isometría aplicada a $F-F_D$, la energía exterior es a lo sumo
$$
\mathbb E|F-F_D|^2\le (z H_*/2)^2(C/D+o(1)).
$$
2. **En las últimas $\epsilon t$ unidades de tiempo.** Tomamos $0<\epsilon<\min(1,\tau)$ fijo. En $Y$ sustituimos $h_0(T)$ por $h_{-l}(T-\epsilon t)-rl+\epsilon tv(r)$ con $l=\lfloor c\epsilon t\rfloor$. La diferencia tiene media cero y su parte negativa, para el valor verdadero menos el predictor, cuesta $C\epsilon^{1/3}H_*+o(H_*)$ en primera media por (2) y el control de acceso. El error absoluto tiene el doble de esa media. El recorte del predictor es $\mathcal F_{T-\epsilon t}$-medible, y el cuadrado de su error es a lo sumo $(zH_*/2)$ por el error absoluto antes del recorte. Así la energía de esta región es a lo sumo $C\epsilon^{1/3}H_*^2+o(H_*^2)$.

Fijamos primero $D$ grande, luego $\epsilon$ pequeña, de modo que quede al menos $(c_2/2)H_*^2$ al avanzar en el récord. La monotonía y la contracción del recorte dan en la ley ordinaria, con $\theta_i$ la traslación al sitio de inserción,
$$
0\le g_i(s)\le M(T-s,\theta_i\eta(s-)).
$$
La cota usa en el lado derecho la evolución sin restricción espacial. Los sitios que se suman son deterministas y no exceden $C D R$ en cada corte. Por estacionariedad de los gradientes y monotonía de $M$ en la duración,
$$
c_4 H_*^2\le C D T R\, A_r(\epsilon t).
$$
En consecuencia en todo fallo de la potencia $p$ hay una sucesión con
$$
\boxed{\displaystyle
A_r(\epsilon t)\ge c_5\frac{H_*^2}{t R}
=c_5 (H_*/t)^{3/2},\qquad
(\epsilon t)^q A_r(\epsilon t)\ge c_6 m_*^{3/(2p)}\longrightarrow\infty .}
\tag{DosSupervivientes}
$$
Esto prueba (Supervivencia), incluso si su hipótesis sólo se verifica en tiempos diádicos por monotonía de $A_r$. Para $q=1$ se concluye como al final de §12.1. No se usó ajuste difusivo ni una cota crítica de presión.

**Alcance.** $A_r(s)$ es una esperanza de producto de amplitudes. El evento de que ambas marcas todavía influyan en algún sitio tiene probabilidad a lo sumo $A_r(s)$ por integralidad. Esa probabilidad sola a orden $1/s$ no implica la hipótesis sin controlar la amplitud bajo esa selección.

## 14. Covarianza de dos velocidades de crecimiento en un anillo

### 14.1. La respuesta como vector en un espacio de Hilbert

Para un período $P\ge2$ y un intervalo finito de enteros $k$ consideramos en el instante ordinario perfiles directos $h^k$ de torsión $-k$ con gradientes enteros ordenados y estacionarios conjuntamente bajo los mismos relojes. La construcción por promedios temporales es la de [etiquetas_anillo.md](etiquetas_anillo.md) §1. Se inicia con todas las masas en el mismo sitio uniforme y se usa el ajuste de [multilineas.md](multilineas.md) §1 en cada marginal. Se hacen evolucionar las alturas sin reanclarlas. En otro ambiente independiente se construyen los perfiles reflejados $b^k_i=\max(a^k_i,a^k_{i+1})$ de torsión $k$, con $a^k$ reflejados y ordenados en gradientes. Se anclan los $b^k$ en cero al calcular esperanzas. Entre las masas $k$ y $k+l$, $l>0$, la diferencia $h^{k+l}-h^k$ es no creciente y baja $l$ por período. La diferencia $b^{k+l}-b^k$ es no decreciente y sube $l$ por período. En efecto en el máximo de dos vecinos su valor queda entre las diferencias de los dos $a$ en dichos vecinos.

Escribimos $\Phi_i h$ para actualizar el directo en el sitio $i$ y sus trasladados por el período. Ponemos
$$
\mathcal H_k(h)=\mathbb E_b\max_{1\le i\le P}(h_i+b_i^k),\qquad
u_i^k=\mathcal H_k(\Phi_i h^k)-\mathcal H_k(h^k),\qquad
V_k=v_P(k/P).
$$
Para toda entrada de la respectiva torsión, $u_i^k\ge0$ y $\sum_i u_i^k=V_k$. Es la identidad (MasaTres) de [multilineas.md](multilineas.md) §24, que también se obtiene pasando cada marca al perfil reflejado como en §3.1. Usamos el producto escalar
$$
C_{kj}=\langle u^k,u^j\rangle
=\mathbb E\sum_{i=1}^P u_i^k u_i^j,\qquad
D_k=C_{kk}.
$$
El promedio de $u_i^k$ sobre el reflejado ya se tomó antes del producto. Los vectores viven en el espacio de segunda norma de la ley conjunta directa con valores en $\mathbb R^P$. En particular $C_{kj}\ge0$ para todo par. Se tiene
$$
C_{kj}=\lim_{s\to\infty}s^{-1}
\operatorname{Cov}\big(h_0^k(s)-h_0^k(0),h_0^j(s)-h_0^j(0)\big).
\tag{CovPeriodo}
$$
En efecto los procesos $\mathcal H_k(h^k(s))-\mathcal H_k(h^k(0))-sV_k$ son martingalas con saltos $u_i^k$, acotados por $V_k$. Su covarianza es exactamente $s C_{kj}$ por compensación y estacionariedad. El reemplazo por incrementos de las alturas cuesta una segunda norma acotada a período fijo por los momentos del rango de cada perfil, pues $\mathcal H_k(h)-h_0$ sólo depende de los gradientes. Cauchy–Schwarz permite dividir por $s$ y tomar el límite. Esta covarianza límite no depende de la elección de la ley estacionaria conjunta de momentos finitos. En efecto se pueden comparar dos arranques independientes de esas leyes usando los mismos relojes posteriores. Para cada pendiente la diferencia inicial con ancla común tiene norma uniforme de segundo momento finito a período fijo. No aumenta durante la evolución por la regla del máximo. Esto justifica también usar diferentes acoplamientos para calcular un mismo producto.

Para una torsión real entre $k$ y $k+1$ se interpola el par de perfiles con una única discrepancia, como en §3.2. La interpolación conmuta con la evolución y da incrementos de altura exactamente interpolados. La varianza por unidad de tiempo en esa torsión es por tanto
$$
\|(1-\alpha)u^k+\alpha u^{k+1}\|^2
\le\max(D_k,D_{k+1}),\qquad 0\le\alpha\le1 .
\tag{InterVar}
$$
La identificación de la varianza para una ley estacionaria distinta usa la misma comparación de arranques. En particular el criterio (Difusion) de [multilineas.md](multilineas.md) §24 se puede ensayar sólo en torsiones enteras. Ese criterio usa $D_k=\mathscr D_P(k/P)$, la tasa de varianza de tiempo largo, y requiere $D_k=O(P^{-1/2})$ para el extremo.

### 14.2. Control de una segunda diferencia sin (CU)

**Proposición.** Para todo entero $l\ge1$ y toda masa $k$ se cumple
$$
\boxed{\displaystyle
\|u^{k+l}+u^{k-l}-2u^k\|^2
\le 7 l\, (V_{k+l}+V_{k-l}-2V_k).}
\tag{SegundaPendiente}
$$

**Prueba.** En este párrafo usamos los perfiles de las tres masas y abreviamos
$$
X_i=h_i^{k+l}+h_i^{k-l}-2h_i^k,\quad X=\min_{1\le i\le P}X_i,\quad
Y=\mathcal H_{k+l}(h^{k+l})+\mathcal H_{k-l}(h^{k-l})-2\mathcal H_k(h^k).
$$
El campo $X_i$ es periódico y su oscilación es a lo sumo $l$. Las dos diferencias respecto del perfil central varían en sentidos opuestos, cada una en a lo sumo $l$ a lo largo de un período. Más importante aún, **$X$ no decrece** en cada actualización común. Para el residuo actualizado se toma el predecesor o el sitio que eligió el perfil central. Ambos perfiles exteriores pueden usar esa misma opción, de modo que $X_i$ nuevo es al menos el valor anterior de $X$ en esa opción. Fuera del residuo no hay cambio. Como queda por lo menos un residuo intacto, la subida de $X$ está entre cero y $l$.

La variable $Z=Y-X$ sólo depende de los gradientes conjuntos. Se cumple
$$
-l\le Z\le2l.
$$
En efecto elegimos, dados los directos, una fila $y$ donde se alcanza $X$. Al evaluar los tres máximos sobre $[y,y+P)$ podemos reanclar cada reflejado en $y$. Esto no cambia $Y$ porque las tres constantes retiradas tienen esperanzas $(k+l)y/P,(k-l)y/P,ky/P$, respectivamente, por simetría cíclica e independencia de los directos. Para la rama $k+l$ restamos también la diferencia directa en $y$ frente a la central. Entonces la diferencia de los términos de cada fila es una suma de una cantidad en $[-l,0]$ por los directos y otra en $[0,l]$ por los reflejados. Para la rama $k-l$ se intercambian los intervalos. Cada diferencia de máximos cuesta a lo sumo $l$ por arriba. Para el minorante usamos en ambas ramas el mismo sitio ganador del máximo central. En esa fila el aporte directo después de restar $X$ es no negativo y la suma de los aportes reflejados es al menos $-l$. Esto prueba el rango.

Escribimos $\nabla_i$ para la diferencia al actualizar simultáneamente los tres directos en $i$, y $\mathcal L=\sum_i\nabla_i$. Se tiene $\mathcal L Y=\kappa:=V_{k+l}+V_{k-l}-2V_k$ por (MasaTres). Entonces $\mathcal L Z=\kappa-\mathcal L X$ y $\mathbb E\mathcal L X=\kappa\ge0$ por estacionariedad de $Z$. Aplicamos la identidad del cuadrado a $Z$ y agrupamos los términos con $\nabla_i X$ antes de acotar. Con $Z'_i=Z+\nabla_i Z$ obtenemos
$$
\begin{aligned}
\mathbb E\sum_i(\nabla_i Y)^2
&=-2\mathbb E[Z(\kappa-\mathcal L X)]
+\mathbb E\sum_i\big(2\nabla_i Z\,\nabla_i X+(\nabla_i X)^2\big)\\
&=-2\kappa\mathbb E Z+
\mathbb E\sum_i \nabla_i X\,(2Z'_i+\nabla_i X)
\le 2l\kappa+5l\kappa.
\end{aligned}
$$
Se usó que $0\le\nabla_i X\le l$. Esto prueba (SegundaPendiente).

### 14.3. En un fallo, las corrientes de toda una ventana tienen covarianza grande

**Proposición bajo (CU).** Si falla la potencia $2<p\le3$ en un compacto, existen períodos $P\to\infty$, masas enteras $k$ con $k/P$ en un compacto interior ampliado y escalas $H_*,t$ del récord (R) de [multilineas.md](multilineas.md) §2, con
$$
P\asymp\sqrt{tH_*},\qquad t/H_*^p\to0,\qquad H_*=o(\sqrt t),
$$
y constantes $a,c_0>0$ tales que
$$
\boxed{\displaystyle
\inf_{\substack{|j-k|\le a H_*\\|j'-k|\le a H_*}}
C_{jj'}\ge c_0 H_*^2/t .}
\tag{VentanaCov}
$$
En particular el ancho en masas excede por un factor divergente a $P^{2/(p+1)}$ y el lado derecho excede por un factor divergente a $P^{-2(p-2)/(p+1)}$.

**Prueba.** En la construcción de [multilineas.md](multilineas.md) §§24.3–24.4 tomamos $P=\lceil A\sqrt{tH_*}\rceil$ con $A$ fijo grande. Se elige la pendiente $r$ del récord y se usa el puente alto con extremos deterministas de [auditoria_vacio.md](auditoria_vacio.md) §3. Al repetirlo un número fijo de veces desde el sitio de mayor altura corregida y prolongar hacia todos los destinos con (SimN), esa construcción da $\mathscr D_P(r)\ge c_1 H_*^2/t$. Por (InterVar) elegimos $k$ a distancia a lo sumo uno de $Pr$ con $D_k\ge c_1 H_*^2/t$.

Ponemos $d=H_*/P$, de modo que $d^2\asymp H_*/t$. En ese mismo período,
$$
0\le v(r)-v_P(r)\le C H_*/t .
$$
En efecto desde la recta en tiempo $t$ usamos (Ban) en el récord a desplazamiento $\lfloor v'(r)t\rfloor$ y un solo destino, con pérdida en media $O(H_*)$. En el fallo de acceso se usa el camino vertical. Por (Fin) la velocidad periódica domina el crecimiento medio de esa recta dividido por $t$. El otro sentido es (Clon).

Por convexidad de $v_P$, la cota superior global $v_P\le v$ y (CU), todas las pendientes de soporte de $v_P$ en $[r-4d,r+4d]$ difieren de $v'(r)$ a lo sumo en $C d$. En detalle, primero se encierra cualquier pendiente de soporte en $r$ con las dos secantes hasta $r\pm d$, usando la cota de déficit en $r$. Esa recta de soporte da un minorante de $v_P$ hasta distancia $5d$ con error $O(d^2)$ respecto de $v$. Se usan ahora secantes de longitud $d$ alrededor de cada punto del intervalo menor. En particular cuando $|j-k|\le H_*$ y $1\le l\le H_*$,
$$
V_{j+l}+V_{j-l}-2V_j\le C d\,l/P,\qquad
\|u^{j+l}+u^{j-l}-2u^j\|\le C\,(l/H_*)\,B,\qquad B=H_*/\sqrt t .
\tag{ModuloCov}
$$
La segunda estimación es (SegundaPendiente) y $d/P=H_*/P^2\asymp1/t$.

Fijemos un centro $j$ con $|j-k|\le H_*/2$ y $D_j\ge c_2 B^2$. Para $g(l)=C_{j,j+l}/D_j$ tenemos $g(0)=1$, $g(l)\ge0$ y
$$
|g(2l)-2g(l)+1|\le C_{c_2}|l|/H_*
\qquad (1\le|l|\le H_*/2).
$$
Esto usa (ModuloCov) centrada en $j+l$. Por la misma cota centrada en $j$, $g(l)+g(-l)\le 2+C_{c_2}|l|/H_*$, de modo que $g$ queda acotada en ambas direcciones hasta distancia $H_*$. Iterando al doble hasta que la distancia esté entre $H_*/2$ y $H_*$,
$$
|g(l)-1|\le C'_{c_2}\frac{|l|}{H_*}
\left(1+\log\frac{H_*}{|l|}\right)\qquad (1\le|l|\le H_*/2).
$$
En particular $C_{j,j+l}\ge D_j/2$ si $|l|\le a(c_2)H_*$ con $a(c_2)>0$ suficientemente pequeño. Empezamos en $j=k$ y obtenemos $D_{k+l}\ge D_k/4$ por Cauchy–Schwarz. Aplicamos la misma estimación en cada uno de esos centros con $c_2=c_1/4$ y reducimos $a$ para cubrir toda distancia $2aH_*$. Queda (VentanaCov). Por último $H_*/P^{2/(p+1)}\asymp(H_*^p/t)^{1/(p+1)}$ y $P^{2(p-2)/(p+1)}B^2\asymp(H_*^p/t)^{3/(p+1)}$.

### 14.4. Condiciones suficientes con pendientes separadas

Por (VentanaCov) para el extremo cúbico basta que en cada intervalo de $\lceil\sqrt P\rceil+1$ masas enteras consecutivas de un compacto interior exista **un par** de masas cuya covarianza de (CovPeriodo) sea a lo sumo $C_K/\sqrt P$. Se puede exigir que estén separadas entre sí por al menos $\sqrt P/2$. También basta esa cota para el promedio de las covarianzas de todos los pares de ese intervalo. En especial, una estimación que bastaría es
$$
C_{kj}\le C_K/|j-k|
\quad\text{para}\quad \sqrt P\le |j-k|\le 2\sqrt P .
\tag{Separadas}
$$
En efecto, la ventana de (VentanaCov) contiene separaciones de todo ese rango para $P$ grande. Recíprocamente la potencia cúbica daría $D_j\le C_K/\sqrt P$ por (Difusion) y por Cauchy–Schwarz daría (Separadas) en ese rango. Ninguna de estas cotas se presupone.

Otra posibilidad es probar sólo $C_{kj}=o(|j-k|^3/P^2)$ para toda sucesión de pares con $\sqrt P\ll |j-k|\ll P^{2/3}$, localmente en la pendiente. Si falla la potencia tres, se toman en (VentanaCov) dos masas separadas por $\lfloor a H_*\rfloor$. Se tiene $H_*\gg\sqrt P$ y $H_*\ll P^{2/3}$ por $H_*^2=o(t)$. El mayorante postulado sería $o(H_*^2/t)$, contradicción.

**Punto abierto.** La no negatividad de los saltos de las dos martingalas asegura correlación de signo conocido, insuficiente para (Separadas). El mínimo creciente usado en §14.2 depende de tres pendientes ordenadas en el mismo anillo. No se afirmó que la segunda diferencia de las alturas en una fila dada sea no decreciente.

## 15. Los candidatos cercanos al máximo en dos máscaras independientes

**Proposición sin (CU).** Sea $h$ el perfil directo estacionario de período $P\ge2$ y torsión $-Pr$. Sea $b$ una máscara independiente de torsión $Pr$ con la ley estacionaria traspuesta de §14.1. Se permiten pendientes reales. Escribimos $M(h,b)=\max_i(h_i+b_i)$, $D=\mathbb E\sum_i u_i^2$ como en §14.1 y
$$
w_i(h)=\mathbb E_b\exp\{\theta(h_i+b_i-M(h,b))\},\qquad
S=\mathbb E_h\sum_i w_i(h)^2 .
$$
Para todo $\theta>0$ hay una constante finita que sólo depende de $\theta$ tal que
$$
\boxed{\displaystyle
S\le C_\theta D,\qquad
\mathbb E_h\sum_i\left[\mathbb P_b\{h_i+b_i\ge M(h,b)-z\}\right]^2
\le C_\theta e^{2\theta z}D\quad(z\ge0).}
\tag{CercaDos}
$$
La segunda cota sigue de la primera punto a punto antes de tomar el cuadrado. En particular el costo por admitir una profundidad $z$ tiene tasa exponencial superior nula al crecer $z$, uniformemente en el período. La posibilidad de tomar $\theta$ pequeño se paga con $C_\theta$ sin control al bajar $\theta$. El promedio interior es en una máscara y el cuadrado corresponde a dos máscaras independientes dado el directo.

### 15.1. Una losa y su traspuesta

Sean $T>0$ y $\omega$ los relojes nuevos del anillo en $(0,T]$. Sea $H_{i,n}$ el premio desde $i$ hasta $i+n$ en el levantamiento de la losa, con $-\infty$ si no hay camino. No se permite cambiar el desplazamiento en un múltiplo del período. Ponemos $X_{i,n}=e^{\theta H_{i,n}}$, con valor cero sin acceso. La altura $h(T)$ parte de $h$ y el máximo terminal es $M_T=M(h(T),b)$ con $b$ independiente de $h,\omega$. Introducimos
$$
B_{i,n}(h,\omega)=
\mathbb E_b\min\{1,e^{\theta(h_i+b_{i+n}-M_T)}\}.
$$
Todas las expresiones que se suman en $i$ son periódicas. Se tienen
$$
\begin{aligned}
w_{i+n}(h(T))&\ge X_{i,n} B_{i,n}(h,\omega),\\
w_i(h)&\le \sum_{n\ge0}\mathbb E_\omega X_{i,n} B_{i,n}(h,\omega).
\end{aligned}
\tag{LosaDos}
$$
En efecto, cuando hay acceso $h_{i+n}(T)\ge h_i+H_{i,n}$, de modo que el recorte por uno es inactivo. Esto da la primera desigualdad. Al trasponer las marcas de la losa en orden temporal inverso, la entrada obtenida en $i$ es $\max_{n\ge0}(H_{i,n}+b_{i+n})$. El máximo de su suma con $h$ es $M_T$. Módulo constante la máscara transformada tiene la ley inicial al promediar en $\omega,b$, por estacionariedad bajo las marcas traspuestas. Condicionalmente en $h$ se evalúa $w_i$ con ella y se mayora el máximo por la suma de exponenciales. Hay acceso sólo hasta una distancia finita casi seguramente y se aplica Tonelli. La trasposición exacta es la de [multilineas.md](multilineas.md) §12.2. No requiere quitar los caminos que dan una vuelta completa.

Para vectores de funciones de $h$ usaremos $\|q\|^2=\mathbb E_h\sum_i q_i(h)^2$. Por la primera línea y estacionariedad, para todo $n$,
$$
\left\|\left(\mathbb E_\omega X_{i,n} B_{i,n}\right)_i\right\|
\le\mathbb P\{\operatorname{Pois}(T)\ge n\}^{1/2}\sqrt S.
\tag{LejanaDos}
$$
Se aplica Cauchy–Schwarz al indicador de acceso antes de sumar sobre los sitios. La cadena más rápida usa la primera marca de cada fila siguiente. La ley del número de avances es Poisson incluso si se repiten residuos por la propiedad de Markov fuerte. Esta desigualdad basta para la cola en $n$.

### 15.2. Retirar la dependencia local del denominador

Fijemos $n,T$ y $P>n+1$. Para cualquier variable $Z_i=Z_i(\omega)$ con $0\le Z_i\le L$ que sólo consulte los relojes de $i,\ldots,i+n$, vale
$$
\boxed{\displaystyle
\big\|\big(\operatorname{Cov}_\omega(Z_i,B_{i,n}\mid h)\big)_i\big\|
\le \theta L T(n+1)\sqrt D.}
\tag{DenDos}
$$
Aquí la esperanza sobre $b$ en $B$ ya fue tomada. El recorte en su definición permite la estimación incluso si no hay acceso en la losa sin la marca de prueba.

**Prueba.** Se fija $h$ y se usa la fórmula de covarianza por las dos martingalas de revelación cronológica de §13.3, por polarización. Las dos variables son acotadas. El salto del predictor de $Z_i$ está acotado por $L$ y se anula fuera de esos residuos. En la otra variable el salto en $(j,s)$ es no positivo, de magnitud a lo sumo
$$
\theta\,\mathbb E_{\rm futuro,b}(M_T^{+j,s}-M_T\mid h,\omega_{<s})
=\theta u_j(h(s-)).
$$
En efecto la función del máximo en $B$ es decreciente y $\theta$-Lipschitz. La marca insertada aumenta las alturas. La igualdad se obtiene trasponiendo al reflejado **sólo** las marcas posteriores a $s$, con los mismos relojes para la comparación. El reflejado promediado recupera su ley de gradientes, por lo que la diferencia equivale a actualizar $j$ en el directo actual dentro de $\mathcal H$ de §14.1. Por consiguiente la covarianza en módulo es a lo sumo
$$
\theta L\int_0^T\sum_{j=i}^{i+n}\mathbb E_{\omega_{<s}}[u_j(h(s-))\mid h]\,ds .
$$
Por Jensen y estacionariedad, para cada $s$ y cada desplazamiento fijo $j-i$ la norma del vector de esas medias es a lo sumo $\sqrt D$. La desigualdad triangular prueba (DenDos). No se estimó por $D$ el segundo momento de la ganancia con un futuro ya revelado.

### 15.3. Contracción

Denotemos $S_n^T=\mathbb E e^{\theta H(T,n)}$, $R_n^T=(\mathbb E e^{2\theta H(T,n)})^{1/2}$ en la recta. Para $P>n+1$ son exactamente la primera media y segunda norma de $X_{i,n}$. Ambas son finitas y estrictamente positivas. Usamos el lema de [afinidad.md](afinidad.md) obtenido por el cambio de intensidad de [B] §3.1. Para cada $\theta>0$ existe un tiempo $T$ fijo tal que
$$
\sum_{n\ge0} S_n^T/R_n^T <1/4 .
\tag{AfinDos}
$$
La prueba allí no pasa por un límite de forma puntual en las direcciones cercanas a cero o a uno.

Elegimos ese $T$ y después un entero $N$ tal que la suma de los coeficientes de (LejanaDos) para $n>N$ sea menor que $1/8$. Tomamos $P>N+1$. Para cada $0\le n\le N$ escribimos $X=X_{i,n}$, $Z_i=X\wedge L$, $R_L=(\mathbb E Z_i^2)^{1/2}$ y $\overline B_i=\mathbb E_\omega B_{i,n}$. Aplicando (DenDos) a $Z_i^2$ y usando (LosaDos),
$$
R_L^2\|\overline B\|
\le\|(\mathbb E_\omega Z_i^2 B_{i,n})_i\|+\theta L^2 T(n+1)\sqrt D
\le R_L\sqrt S+\theta L^2 T(n+1)\sqrt D.
$$
Para el último paso se usa $Z_i^2B_{i,n}\le Z_i w_{i+n}(h(T))$, luego Cauchy–Schwarz en los relojes y estacionariedad. Aplicamos ahora (DenDos) a $Z_i$. Para $X>L$ usamos otra vez la primera línea de (LosaDos), como en (LejanaDos). Así
$$
\left\|\left(\mathbb E_\omega X_{i,n} B_{i,n}\right)_i\right\|
\le\left(\frac{\mathbb E Z_i}{R_L}+\mathbb P(X>L)^{1/2}\right)\sqrt S
+C_{T,n,L,\theta}\sqrt D .
$$
El paréntesis converge a $S_n^T/R_n^T$. Se elige $L$ finito suficientemente grande para que la suma de los paréntesis hasta $N$ sea menor que $1/2$. En particular $L$ y los demás parámetros se eligen antes que el período. Sumando por (LosaDos) y (LejanaDos),
$$
\sqrt S\le (1/2+1/8)\sqrt S+C_\theta'\sqrt D .
$$
Se absorbe el primer sumando. Para $P\le N+1$ basta $S\le P$ y $D\ge v_P(r)^2/P\ge1/P$ por (MasaTres) y el camino vertical. Esto demuestra (CercaDos).

**Alcance.** El candidato en (CercaDos) usa $h_i+b_i$. La marca que produce el aumento $p_i$ de §14 puede usar $h_{i-1}+1+b_i$. No se puede eliminar ese cambio de índice de una fila en una estimación relativa sin más trabajo.

## 16. Amplitud y coincidencia sin pesos en un anillo

**Teorema bajo (CU).** Para una pendiente en un compacto interior, con los perfiles estacionarios de §15, recordemos
$$
p_i=[1+\max(h_i,h_{i-1})+b_i-M(h,b)]^+,\qquad u_i(h)=\mathbb E_b p_i .
$$
Para la respuesta de ganancia alta vale
$$
\boxed{\displaystyle
\left\|\left(\mathbb E_b[p_i\mathbf1_{\{p_i>A\}}]\right)_i\right\|
\le C e^{-c A}\sqrt D\qquad(A\ge0).}
\tag{AmplitudDos}
$$
Las constantes se pueden elegir uniformes en el período y la pendiente en el compacto. La norma incluye el promedio sobre el perfil directo de la suma de los cuadrados. Se obtiene por tanto un error **relativo** al sustituir $p_i$ por $p_i\wedge A$ en una o ambas máscaras. En el mismo perfil y pendiente el error en el producto sumado y promediado es $\le 2Ce^{-c A}D$. Para dos pendientes y directos acoplados, el mismo argumento de Cauchy–Schwarz da la cota con $\sqrt{D_kD_j}$ en lugar de $D$.

### 16.1. Relojes de la máscara condicionados por un candidato

En la notación de (CercaDos) escribimos $Z_x=\exp(\theta(h_x+b_x-M))$. Construimos $b$ desde una máscara estacionaria con relojes traspuestos durante una losa de longitud $T\ge1$, en sentido inverso al directo. Fijemos un desplazamiento entero $d$. Sea $E_i$ un evento que utiliza sólo esos relojes y aleatoriedad auxiliar independiente, con probabilidad a lo sumo $\epsilon$ para cada $i$. Se tiene
$$
\left\|\left(\mathbb E_b[Z_{i+d}\mathbf1_{E_i}]\right)_i\right\|
\le C_\theta\left[(1+T)\sqrt\epsilon+e^{-c_0 T}\right]\sqrt D .
\tag{RaroDos}
$$
En esta fórmula $\mathbb E_b$ integra también la construcción y los auxiliares. Para probarla se repite la segunda línea de (LosaDos) con origen $x=i+d$ y con $\mathbf1_{E_i}$ dentro de la esperanza sobre la losa y los auxiliares. La probabilidad en (LejanaDos) se puede reemplazar por el mínimo de $\epsilon$ y la probabilidad de acceso. En efecto el producto de $X_{x,n}$ por $B_{x,n}$ es nulo sin acceso y está acotado por $w_{x+n}(h(T))$. Se aplica Cauchy–Schwarz en la losa para $h$ dado y luego estacionariedad sin el indicador. Sumando hasta $4T$ y después con la cola de Poisson se obtiene (RaroDos) por (CercaDos). Esta vez es esencial que el evento pertenezca a la construcción de la máscara, integrada **antes** del cuadrado. Un evento de la historia de $h$ no se puede insertar de esta manera.

Sea $G_i=|b_i-b_{i-1}|$. Afirmamos que para $z\ge0$,
$$
\left\|\left(\mathbb E_b[Z_{i+d}\mathbf1_{\{G_i>z\}}]\right)_i\right\|
\le C_\theta e^{-c_1z}\sqrt D
\tag{GradDos}
$$
con $c_1>0$ independiente de $\theta$ y constantes uniformes incluso en $d$. Por $b_i=\max(a_i,a_{i+1})$, $G_i$ no supera el máximo de los módulos de los dos gradientes correspondientes de $a$. Usamos [multilineas.md](multilineas.md) §§10.1–10.2, reflejando los índices, en el alcance preciso siguiente.

* Para $z\ge b_*P$ con $b_*$ pequeño fijo, basta (ExpN). La probabilidad ordinaria del suceso es $\le C e^{-c z}$, y $Z_x\le1$. El costo en norma dividido por $\sqrt D$ es a lo sumo $C P e^{-c z}$, porque $D\ge1/P$. Se absorbe $P$ en la exponencial. Para $z$ acotado se usa directamente (CercaDos).
* Para $z$ grande y menor que $b_*P$, el fallo del encaje inicial del anillo con las rectas de horizonte $P/10$ cuesta $\le C e^{-c\max(\sqrt P,z)}$ en probabilidad ordinaria. Se puede pagar el mismo factor $P$ aunque el fallo dependa del perfil al comienzo de la construcción. El resto se cubre por un evento de relojes de duración $z$ de probabilidad $\le C e^{-c z}$ y los eventos de los enlaces de §10.2. En ellos $s_j=L_*^j z$, $a_j=d_*\lambda^j$ con $0<\lambda<1$, $L_*\lambda^4\ge2$, la duración satisface $s_j\le T_j\le L_*s_j$ y la probabilidad es $\le C(1+s_j)^2 e^{-c s_j a_j^4}$. Las rectas se completan con relojes auxiliares independientes. Cada evento utiliza sólo las duraciones indicadas. Se toma su probabilidad sin requerir el éxito de otros enlaces. La representación de la máscara en cada una de esas duraciones se obtiene por estacionariedad de los gradientes e independencia de los relojes posteriores en su sentido de evolución.
* Aplicamos (RaroDos) por separado. En las cotas resultantes $s_j a_j^4\ge d_*^4 2^j z$, y los factores polinómicos en $s_j$ se absorben al sumar sobre $j$. Se obtiene (GradDos). La disminución de la tasa al absorber esos factores no usa $C_\theta$.

### 16.2. Pagar la ganancia

Si $p_i>A\ge2$, necesariamente $p_i=1+h_{i-1}+b_i-M$ y
$$
G_i>A-1,\qquad p_i\le1+G_i,\qquad M-h_{i-1}-b_{i-1}\le1+G_i .
$$
Por ello en $m<G_i\le m+1$ se verifica
$$
p_i\mathbf1_{\{p_i>A\}}\le (m+2)e^{\theta(m+2)}Z_{i-1}.
$$
Elegimos $\theta<c_1/2$ en (GradDos) con $d=-1$. Sumando las normas para enteros $m\ge\lfloor A-1\rfloor$ y reduciendo la tasa resulta (AmplitudDos). Para $A<2$ se aumenta la constante por la propia definición de $D$. La misma prueba permite sustituir $p_i$ en (AmplitudDos) por cualquier potencia positiva fija, tratando las ganancias $\le2$ por separado si la potencia es menor que uno. En este último caso, para $p_i\le2$ se separan $h_i\ge h_{i-1}$, que exige $M-h_i-b_i<1$ cuando $p_i>0$, y $h_i<h_{i-1}$, donde se aplica la misma suma desde $m=0$ o se usa (CercaDos) si $G_i=0$.

### 16.3. Basta que dos máximos tengan el mismo sitio ganador

Supongamos ahora que los perfiles son enteros, de masa $k=Pr\in\mathbb Z$. Dados los directos escribimos
$$
\begin{aligned}
q_i(h)&=\mathbb P_b(p_i>0),\\
g_i(h)&=\mathbb P_b(i\text{ es el único ganador de } M(h,b)),\\
m_i(h)&=\mathbb P_b(i\text{ es ganador de } M(h,b)).
\end{aligned}
$$
Por (AmplitudDos), eligiendo $A$ grande fijo en el compacto se tiene
$$
\sqrt D\le A\|q\|+\tfrac12\sqrt D,\qquad
g_i\le m_i\le q_i\le u_i .
\tag{SinPeso}
$$
Las últimas comparaciones usan que una marca en un ganador aumenta el máximo en al menos uno y que $p_i$ es entero. A continuación probamos $\|q\|\le C\|g\|$ con una constante absoluta.

Una marca en $i$ sólo aumenta la coordenada directa $i$. En consecuencia
$$
g_i(\Phi_i h)=q_i(h).
$$
Si ya era el único máximo sigue siéndolo y el aumento es positivo. Si no, se necesita superar estrictamente el máximo previo. Sea $\Psi_j$ la actualización traspuesta de la máscara. Para cada $h$, por estacionariedad de la máscara, en $\mathcal L g_i$ se puede restar a cada indicador evaluado tras la marca directa en $j$ el mismo indicador tras la marca traspuesta en $j$, y luego promediar en $b$ y sumar en $j$. Los dos máximos tras la marca coinciden. Para $j\ne i,i+1$ el valor del sitio $i$ no cambia en ningún lado y la condición de ser único coincide, pues si sube el máximo deja de ganar y si queda fijo las dos listas modificadas tienen el mismo máximo en el par $j-1,j$. En $j=i$ la diferencia es no negativa. En efecto, si la marca traspuesta deja a $i$ como único ganador, la marca directa deja en $i$ un valor al menos tan alto y no eleva ningún competidor. Para $j=i+1$ se debe incluir la pérdida por un posible empate si el máximo no sube. Usamos
$$
\mathcal L g_i\ge -q_{i+1}-g_i.
\tag{PerdidaUnico}
$$
En efecto, toda pérdida exige que $i$ sea ganador único después de la traspuesta. Si el máximo sube, se paga $q_{i+1}$. Si no, el máximo anterior debía ser único en $i$ por monotonía de todas las coordenadas.

Por estacionariedad del directo y la fórmula del cuadrado,
$$
\|q-g\|^2
\le\mathbb E\sum_{i,j}(g_i(\Phi_j h)-g_i(h))^2
=-2\mathbb E\sum_i g_i\mathcal L g_i
\le 2\|g\|(\|q\|+\|g\|).
$$
Se sigue $\|q\|\le(2+\sqrt5)\|g\|$. Por tanto, si para cada máscara se elige un sitio ganador $X$ por **cualquier** regla, incluso con azar independiente, y se repite la elección $X'$ con máscara y azar nuevos dado el mismo $h$, se obtiene
$$
\boxed{\displaystyle
c_K D\le\mathbb E\sum_i g_i^2\le
\mathbb P(X=X')\le\mathbb E\sum_i m_i^2\le D .}
\tag{Coincidencia}
$$
La cota inferior ya vale exigiendo que ambos máximos sean únicos. La superior sigue valiendo si para cada máscara se aceptan todos los ganadores y se cuenta el tamaño de la intersección. Por (InterVar) y (Difusion), bajo (CU) basta controlar la probabilidad sin pesos en (Coincidencia) por $C_K/\sqrt P$ en masas enteras para obtener la presión cúbica y (Objetivo). La cota queda abierta. Esta eliminación de la amplitud concierne al máximo estacionario periódico, no a la supervivencia en horizonte finito de §13.

## 17. El pasado directo visto desde un sitio elegido por dos contactos

### 17.1. Eventos de relojes

**Teorema bajo (CU).** En el equilibrio ordinario del anillo con una pendiente de un compacto interior, sea $\mathbb Q$ la ley del pasado directo con un sitio $I$ escogido con la ponderación conjunta
$$
\mathbb Q(F)=D^{-1}\mathbb E\sum_i u_i(h)^2\mathbf1_{F(i)} .
$$
El denominador es determinista. En particular la marginal del perfil también queda sesgada. Construimos el proceso estacionario en un tramo de longitud $L\ge1$ con entrada $h^0$ independiente de los relojes del tramo. Se admite además aleatoriedad auxiliar independiente. Si $E_i$ es un evento de esos relojes y de los auxiliares, sin consultar $h^0$, con probabilidad ordinaria a lo sumo $\epsilon$ para cada $i$, entonces para $0<\epsilon\le1$
$$
\boxed{\displaystyle
\mathbb Q(E_I)\le C(1+L+\log(1/\epsilon))^{30}\epsilon .}
\tag{PasadoDos}
$$
No se necesita independencia espacial entre los $E_i$. El exponente $30$ se elige por comodidad. El resultado sirve en particular si el evento de relojes se refiere a una posición desplazada de $i$ por cualquier distancia determinista.

**Insumo de profundidad.** Usamos (Profundidad) de [afinidad.md](afinidad.md) §§4–6 sólo a la potencia $p=2$, con $\gamma=3$ y margen uno, por la cota cuadrática de [B]. Da
$$
\left\|\left(\mathbb P_b(h_i+b_i\ge M-z)\right)_i\right\|
\le C(1+z)^{13/2}\sqrt D .
\tag{PolDos}
$$
La cota se obtiene allí sin el parámetro pequeño indeterminado de (CercaDos). Se siguen los óptimos hasta una máscara futura en bandas de ancho $T^\alpha$, $\alpha>3/4$, a partir de los puentes de [multilineas.md](multilineas.md) (Ban). En la ampliación diádica se conserva sólo el evento de fallo de la última losa fallida antes de promediar la máscara posterior. Se aumenta la intensidad en la banda del óptimo desde el sitio fijo y se estima el costo en el máximo por la deriva de $\mathcal H$ con la intensidad adicional. Son cambios de ley por separado en cada sitio de partida. En particular (PolDos) no presupone una potencia mejorada de presión ni (PasadoDos).

**Prueba de (PasadoDos).** Primero, para cada entero $d$ y $m\ge2$,
$$
\left\|\left(\mathbb E_b[p_i\mathbf1_{\{G_{i+d}>m\}}]\right)_i\right\|
\le C e^{-cm}\sqrt D.
\tag{VecinoDos}
$$
Para $h_i\ge h_{i-1}$, si la marca contribuye, entonces $p_i\le1$ y $h_i+b_i\ge M-1$, de modo que se usa (GradDos) en el sitio desplazado con $Z_i$. Para $h_i<h_{i-1}$ se descompone $G_i$ en $l\le G_i<l+1$, $l\ge0$. Si hay contribución, $p_i\le l+2$ y $M-h_{i-1}-b_{i-1}\le l+2$. En (GradDos) con $Z_{i-1}$ se conserva sólo la condición $G_{i+d}>m$ o sólo $G_i>l-1$, tomando la más restrictiva en el umbral. La cota del término en norma es $C_\theta(l+2)e^{\theta(l+2)-c_1\max(m,l-1)}\sqrt D$. Al elegir $\theta<c_1/2$ y sumar se obtiene (VecinoDos).

Escribamos $h=h(L)$. Fijemos un entero $m\ge C_0(1+L)$ y pidamos que todo camino del tramo que termina en $i$ o $i-1$ cobre a lo sumo $m$ marcas. Denotamos el evento por $B_i(m)$. Depende exclusivamente de los relojes. Se tiene
$$
\mathbb P(B_i(m)^c)\le C e^{-c m}.
$$
En efecto hacia atrás desde cada destino sólo hay que especificar en cada una de las primeras $m$ marcas si se viene de esa fila o de la anterior. Para una palabra dada, la cadena más rápida encuentra esas marcas con esperas exponenciales independientes por Markov fuerte, aun repasando residuos. Una unión sobre $2^m$ palabras y dos destinos, con la cota de Poisson y $C_0$ suficientemente grande, da el resultado. Los avances están acotados por el número de marcas cobradas.

Sea $A_i\subset B_i(m)$ cualquier evento de los relojes y auxiliares de probabilidad $\le a$. Dentro de $u_i(h)$ restringimos a $0<p_i\le m$ y a $G_{i+d}\le m$ para $-m-1\le d\le0$. El costo del resto en norma es $\le C e^{-c' m}\sqrt D$ por (AmplitudDos), (VecinoDos) y la desigualdad triangular, incluso al poner el indicador de $A_i$ fuera de la esperanza de máscara. En el resto de la prueba $b$ sigue siendo una máscara independiente con su ley ordinaria. Si el candidato restringido contribuye, hay algún $x\in[i-m-1,i]$ tal que
$$
M(h^0,b)\le M(h,b)<1+h_x^0+m+b_i
\le h_x^0+b_x+1+m+(m+1)m .
$$
Se usó monotonía temporal y se tomó el comienzo de un camino óptimo hasta la rama que usa la marca en $i$. La cota sobre los gradientes de la máscara paga la diferencia entre $b_i$ y $b_x$. Por tanto
$$
\begin{aligned}
\left(\mathbb E\sum_i u_i(h)^2\mathbf1_{A_i}\right)^{1/2}
&\le C e^{-c' m}\sqrt D\\
&\quad +m\sum_{d=-m-1}^0
\left(\mathbb E\sum_i\mathbf1_{A_i}
\mathbb P_b\{h^0_{i+d}+b_{i+d}\ge M(h^0,b)-(m+1)^2\}^2\right)^{1/2}\\
&\le C(e^{-c'm}+m^{15}\sqrt a)\sqrt D .
\end{aligned}
$$
Antes de aplicar (PolDos) se separó $A_i$ por independencia de $h^0$. La suma sobre $d$ se hace en el levantamiento, incluso si varios desplazamientos dan el mismo residuo.

Tomamos $m_0=\lceil C_2(1+L+\log(1/\epsilon))\rceil$ y $m_j=2^j m_0$. Aplicamos la última estimación a $A_i=E_i\cap B_i(m_0)$ con $a=\epsilon$, y a $A_i=E_i\cap B_i(m_j)\setminus B_i(m_{j-1})$ con $a=C e^{-c m_{j-1}}$ para $j\ge1$. Es una partición salvo un nulo. La suma de los costos exponenciales, incluidos los factores polinómicos de los niveles positivos, es $\le C\sqrt\epsilon\sqrt D$ eligiendo $C_2$ grande. Esto prueba (PasadoDos).

### 17.2. Gradientes bajo el sesgo por el cuadrado de la ganancia

**Corolario.** En las mismas condiciones y para todo desplazamiento determinista $d$,
$$
\boxed{\displaystyle
\mathbb Q\{|\eta_{I+d}|>z\}\le C e^{-c z}.}
\tag{DirectoDos}
$$
Para $z\ge b_* P$ y los fallos de encaje de horizonte $P/10$ de §16.1 se paga directamente $C P^2$ sobre la probabilidad ordinaria, pues $u_i\le v_P(r)\le C$ y $D\ge1/P$. Para los demás casos usamos la misma descomposición de [multilineas.md](multilineas.md) §10.2, ahora en el directo. Aplicamos (PasadoDos) a cada excepción de relojes con la duración y el mayorante de probabilidad allí indicados. Basta tomar como $\epsilon$ el mínimo entre uno y ese mayorante, de modo que también el logaritmo se acota por un polinomio en la duración. La suma conserva una tasa exponencial porque $s_j a_j^4\ge c\,2^j z$. Así se obtiene (DirectoDos).

En masas enteras (PasadoDos) y (DirectoDos) se conservan con otra constante al observar el sitio común condicionado a que las dos máscaras elijan el mismo ganador, o a que elijan el mismo ganador único. Esto sigue por dominación del peso puntual por $u_i^2$ y (Coincidencia). No se deduce que el perfil visto desde ese sitio sea el ordinario, ni una cota de la probabilidad de coincidencia.

## 18. Dos pendientes que se separan y difusión de una etiqueta

### 18.1. Varianza de la posición levantada

En un anillo de $P$ sitios con masas enteras consecutivas $k,k+1$ y directos estacionarios ordenados, hay una única unidad de diferencia. Sea $N_k(s)$ la cantidad de avances de esa unidad en $(0,s]$, sin tomar residuos al dar una vuelta. Salta un sitio cuando suena su reloj y el gradiente inferior allí es no negativo. Se parte de la ley conjunta ordinaria y se sigue su posición. Definimos
$$
\mathcal T_k=\lim_{s\to\infty}s^{-1}\operatorname{Var}N_k(s)
=P^2\|u^{k+1}-u^k\|^2 .
\tag{VarEtiqueta}
$$
La igualdad prueba en particular la existencia del límite. En efecto, la diferencia de los incrementos de altura de las dos masas en cero es el número de transmisiones de la unidad desde cero. Multiplicada por $P$ difiere de $N_k$ en menos de $P$. Se aplica (CovPeriodo) a la combinación de las dos alturas a período fijo. En esta sección $\mathcal T_k$ denota un coeficiente de varianza, distinto de la espera $\mathcal T_\delta$ de §2.

**Teorema bajo (CU).** Sea $2<p\le3$, $\alpha=2/(p+1)$ y $L=\lceil P^\alpha\rceil$. Son equivalentes, localmente uniformes en la pendiente,
$$
\boxed{\displaystyle
\Delta_b(r)=O(b^p)
\quad\Longleftrightarrow\quad
\sum_{j=k}^{k+L-1}\mathcal T_j\le C_K L^2
\quad(k/P\in K).}
\tag{EtiquetasMedias}
$$
En particular para el objetivo basta una cota de orden $\sqrt P$ para el **promedio** de la varianza por unidad de tiempo de una etiqueta sobre las ventanas de $\lceil\sqrt P\rceil$ masas. La implicación difícil se basa en que un fallo de presión exige separar eficazmente dos pendientes en un anillo, además de la similitud a distancias pequeñas de §14. No se supone un comportamiento difusivo de la etiqueta en un límite conjunto de $P,s$.

### 18.2. De la presión al promedio de varianzas

Se supone la potencia $p$ en una ampliación compacta del intervalo de interés. Por (Anillo) y (Difusion) de [multilineas.md](multilineas.md), en esa ampliación,
$$
0\le v-v_P\le C(L/P)^2,\qquad D_j\le C L^3/P^2 .
$$
Las pendientes de soporte de $v_P$ en un intervalo de largo $4L/P$ varían a lo sumo en $C L/P$ por secantes de largo $L/P$ y (CU). Basta tratar períodos grandes, pues $\mathcal T_j\le C P^2$ por (VarEtiqueta) y (MasaTres).

Tomemos $L'\in[L,2L)$ diádico y consideremos la interpolación afín de $u^j$ como función de la masa sobre $[k,k+L']$. Empezamos con el segmento que une los dos extremos y refinamos cada intervalo por su punto medio hasta tener paso uno. La integral de la norma al cuadrado de la derivada aumenta en un intervalo $[j-l,j+l]$ en
$$
\frac{\|u^{j+l}+u^{j-l}-2u^j\|^2}{2l}
\le \tfrac72(V_{j+l}+V_{j-l}-2V_j)
$$
por el paralelogramo y (SegundaPendiente). En un nivel, la suma de las segundas diferencias de las velocidades es a lo sumo $(l/P)C L/P$. En efecto cada una es $l/P$ por la diferencia de las dos secantes laterales, y estas secantes están ordenadas por convexidad al recorrer los intervalos disjuntos. Sumando los niveles se paga $C L^2/P^2$. La energía inicial es a lo sumo $2(D_{k+L'}+D_k)/L'\le C L^2/P^2$. La final es la suma de (VarEtiqueta) dividida por $P^2$ en toda la ventana de largo $L'$. Esto demuestra la dirección directa.

### 18.3. Una separación forzada en caso de fallo

**Lema bajo (CU).** En el fallo de la potencia $p$ de §14, con sus escalas $H_*,t,R=\sqrt{tH_*}$, existen períodos y dos masas enteras en un compacto interior ampliado tales que
$$
\boxed{\displaystyle
P\asymp R,\qquad l-k\asymp H_*,\qquad
\|u^l-u^k\|^2\ge c\,H_*^2/t .}
\tag{Separar}
$$
El orden de $l-k$ tiene una constante que se puede elegir grande. En (VentanaCov) la constante del ancho era pequeña. Las dos afirmaciones son compatibles.

**Preparación.** Escribimos $H=H_*$ como escala vertical sólo en esta prueba y $\rho$ para la pendiente del récord. Tomamos la selección bilateral (R) de [multilineas.md](multilineas.md) §2 con $2<p_-<p_0<p$ y la ampliación de escalas de [cruces.md](cruces.md) §2. Usamos
$$
B_w=\min\{\sqrt w,H\max((w/t)^{1/p},(w/t)^{1/p_-})\},\qquad R_w=\sqrt{wB_w}.
$$
Las constantes de (P), (VenN), (Ban) se conservan para duraciones entre $t^{1/4}$ y cualquier múltiplo fijo de $t$ al avanzar lo suficiente en el récord. Se admiten todas las perturbaciones de pendiente $O(R/t)$ con cualquier constante fija. Esto se verifica en [cruces.md](cruces.md) §2 porque el margen espacial del récord es $\gtrsim H^{-1/10^8}$ y las comparaciones internas de los puentes requieren márgenes menores. Usaremos también esas cotas para el premio inclinado máximo de **todos** los caminos de una losa, sin fijar origen ni destino en el anillo. Si $U_w(a)$ denota ese máximo del premio más $a$ por el desplazamiento, entonces
$$
\mathbb P\{U_w(a)-wv(a)>x B_w\}\le C(1+P/R_w)e^{-x}\qquad(x\ge0).
\tag{TodoAnillo}
$$
En efecto en cada ventana de destinos el máximo es el de la recta inicial corregida. Se aplica (Clon) para la indicadora creciente de excedencia de ese máximo, y (VenN) en las ventanas necesarias para cubrir un período. La comparación por interpolación de Poisson para la indicadora usa que el máximo tras insertar el grupo es el máximo de los resultados de las inserciones individuales. Se puede restringir primero a una caja como en la demostración de (Clon).

Fijaremos un entero $J$ grande y pondremos
$$
A=J^{6/5},\qquad P=\lceil AR\rceil,\qquad u=\tau t,\qquad T=Ju .
$$
Todos los límites en la sucesión de fallo son a $J$ fijo. Las cotas que se hacen pequeñas al elegir $J$ tienen constantes independientes de $J$. En concreto, si $a$ es alguna de las pendientes consideradas abajo, en el equilibrio de esa pendiente
$$
\begin{aligned}
\mathbb E\operatorname{osc}_i(h_i+ai)+\mathbb E\operatorname{osc}_i(b_i-ai)&\le C A^{2/(p_-+1)}H,\\
0\le v(a)-v_P(a)&\le C A^{-2(p_--1)/(p_-+1)}H/t .
\end{aligned}
\tag{EscalaAnillo}
$$
Para verlo tomamos $w=t(A/K_1)^{2p_-/(p_-+1)}$, con $K_1$ fijo grande y luego $J$ grande. En (Ban) se ajusta la pendiente a la velocidad solicitada por (CU), con lo cual la constante de anchura de la banda no depende de la tolerancia fija en el desplazamiento. Se tiene eventualmente $R_w=AR/K_1$ y $B_w=H(A/K_1)^{2/(p_-+1)}$. El déficit de velocidad se obtiene de (Fin) y un puente (Ban) a desplazamiento $\lfloor wv'(a)\rfloor$ desde la recta. Para el rango, se parte del máximo corregido previo y se conectan simultáneamente todos los destinos con costo de primera media $O_{K_1}(B_w)$ salvo fallo de acceso de probabilidad menor que cualquier potencia inversa de $w$. Es el árbol de (SimN) detallado en [cruces.md](cruces.md) §3. Se toma ancho $P\le 2K_1R_w$, se usa (Ban) en duraciones diádicas hasta $w^{1/4}$ y se suman los máximos de costos por nivel con norma de orden $q>p$, porque $B_{w2^{-j}}\le 2^{-j/p}B_w$. En el último paso se usa la cadena de acceso. Para el máximo superior se aplica (TodoAnillo). En el fallo se absorbe la oscilación inicial por estacionariedad, ya que la probabilidad es pequeña incluso dada la entrada, y se paga el conteo de marcas por Cauchy–Schwarz, como en (Rango) de esa nota. La máscara se trata por reflexión y máximo de dos vecinos. En particular los rangos medios son $o_J(JH)$ porque $(6/5)2/(p_-+1)<1$, y el déficit de velocidad por tiempo $T$ es $o_J(JH)$. Usamos $o_J$ para un cociente que se hace pequeño al elegir $J$ y luego avanzar en el récord.

### 18.4. Condicionar por puentes altos en una banda determinista

Por [multilineas.md](multilineas.md) §24.3 (PuenteAlto) existen constantes fijas $\tau,z,\pi,D_*>0$ y un entero $n=\tau tv'(\rho)+O(R)$ con la propiedad siguiente. En cualquier losa de duración $u$ hay probabilidad al menos $\pi$ de conectar el origen dado con el destino a desplazamiento $n$, permaneciendo en una banda de radio $D_*R$ alrededor del segmento entre ambos, con premio inclinado a $\rho$ por encima de $uv(\rho)+2zH$. Se disminuyen las constantes $z,\pi$ para admitir el confinamiento del puente y su transferencia al anillo, posible porque $A$ es grande. Se pone $k$ entero más próximo a $P\rho$ y $r=k/P$. La misma afirmación vale a $r$ con exceso $zH$, pues cambiar $r$ cuesta $O(t/P)=o(H)$ por $t/H^3\to0$.

Tomamos los $J$ puentes consecutivos desde $0,n,\ldots,(J-1)n$ en las $J$ losas. Sea $E_j$ el evento de puente alto confinado en la losa $j$ y $E=\bigcap_j E_j$. Cada evento usa sólo los relojes de su banda proyectada al período. Son independientes y $\mathbb P(E)\ge\pi^J$. Las bandas se pueden agrandar dos filas para incluir todos los sitios consultados. Toda marca utilizada pertenece a su banda en el levantamiento o a una copia periódica.

Elegimos $s_*$ mediante
$$
v'(s_*)=n/u+P/(3T)
$$
y $l$ entero más próximo a $P s_*$, $s=l/P$. Por (CU) y $P/T\asymp (A/J)R/t$, con $A/J=J^{1/5}$, para $J$ grande la pendiente existe, $s_*-\rho\asymp P/T$ y $l-k\asymp_J H$. Además
$$
v'(s)-n/u=P/(3T)+O(1/P)
$$
y $T/P=o(P)$ al avanzar en el récord. El radio en pendientes requerido sigue siendo $O_J(R/t)$.

Para $a=r,s$ escribimos $Z_a=\mathcal H_{Pa}(h^a(T))-\mathcal H_{Pa}(h^a(0))-T v_P(a)$. Usamos el acoplamiento estacionario conjunto y las mismas losas, independientes del estado inicial. En el evento $E$ se obtiene
$$
Z_r\ge z JH-\operatorname{osc}_i(h_i^r(0)+ri)-\mathbb E_b\operatorname{osc}_i(b_i^k-ri).
\tag{AltaR}
$$
En efecto se evalúa el máximo final en el destino del último puente, se acota el máximo inicial por separado en las dos líneas y se usa $v_P(r)\le v(r)$. Para la otra rama siempre se tiene
$$
Z_s\le U_T(s)-Tv(s)+T(v(s)-v_P(s))
+\operatorname{osc}_i(h_i^s(0)+si)+\mathbb E_b\operatorname{osc}_i(b_i^l-si).
\tag{AltaS}
$$
Los rangos iniciales y el déficit se pagan por (EscalaAnillo) y Markov incluso condicionalmente en $E$. Falta controlar la cola de $U_T(s)$ bajo ese condicionamiento.

### 18.5. Cuántas bandas puede utilizar la otra pendiente

Afirmamos que para todo $J$ suficientemente grande y luego todo índice suficientemente avanzado,
$$
\mathbb P\{U_T(s)>Tv(s)+(z/4)JH\mid E\}<1/4.
\tag{PocasBandas}
$$
Separamos dos argumentos porque dividir una probabilidad ordinaria por $\pi^J$ para todos los caminos no daría la cota.

**Pocas visitas.** Decimos que un camino visita la banda de una losa si en algún tiempo de esa losa su posición está en la banda proyectada, incluidos los lados de un salto. Fijemos $0<\delta<1/4$ que se elegirá pequeño. Para un conjunto determinista $\mathcal I$ de a lo sumo $\delta J$ losas, consideremos el evento de que exista un camino con el exceso indicado que no visite ninguna banda de las losas ajenas a $\mathcal I$. El evento sólo consulta relojes exteriores a las bandas evitadas y relojes de las losas en $\mathcal I$. Para comprobarlo se permite enumerar listas de marcas que se cobran, con fila constante entre cobros y avances unitarios en marca de llegada. Si se omitió una marca de permanencia se la puede cobrar sin cambiar la trayectoria. Un camino que evita una banda no necesita ninguna de sus marcas. Se fijan los extremos en los cortes deterministas, que casi seguramente no contienen marcas. Por independencia su probabilidad condicional dado $E$ está acotada por $\pi^{-|\mathcal I|}$ veces su probabilidad ordinaria.

Para esta última basta el evento de exceso de $U_T(s)$ sin restricciones. Por (R) a parámetro $\lambda/H$ con $0<\lambda<1$ fijo, la tasa adicional de la recta por tiempo $T$ es a lo sumo $2\tau J\lambda^{p_-}$. Para pasar al máximo global prolongamos al ganador de cada ventana de ancho $R$ por un puente independiente de duración $t$ hacia un destino fijo, con pérdida $\le C H$ y probabilidad condicional al menos $1/2$ por (Ban). El máximo de cada ventana usa una elección previa a esos nuevos relojes. Por (Clon), [A] (Sand), Chernoff y la unión sobre a lo sumo $C(1+A)$ ventanas,
$$
\mathbb P\{U_T(s)>Tv(s)+(z/4)JH\}
\le C(1+A)\exp\{2(\tau J+1)\lambda^{p_-}+C\lambda-(z/4)\lambda J\}
\le C'(1+A)e^{-c_2 J},
$$
donde primero elegimos $\lambda$ pequeño fijo. La unión condicional sobre $\mathcal I$ multiplica esta última cota por a lo sumo
$$
\exp\{J[-\delta\log\delta-(1-\delta)\log(1-\delta)+\delta\log(1/\pi)]\}.
$$
Se elige $\delta$ fijo para que el exponente sea menor que $c_2J/2$. La contribución de las pocas visitas tiende a cero al elegir $J$ grande.

**Muchas visitas.** Si se visitan más de $\delta J$ bandas, hay dos instantes $v_1<v_2$ de visita con $w=v_2-v_1\ge\delta T/2$ para $J$ grande. Si $d$ es el desplazamiento del camino entre esos instantes en el levantamiento,
$$
|d-v'(s)w|\ge c_3\delta P .
\tag{DesvioBanda}
$$
En efecto $d-(n/u)w$ difiere de algún múltiplo de $P$ en a lo sumo $2D_*R+O(1)$. En cambio $(v'(s)-n/u)w$ está entre $\delta P/6-o(P)$ y $P/3+o(P)$. Esto da la desigualdad para $J$ suficientemente grande. Se admite cualquiera de los dos valores del camino en el instante de un salto.

Tomamos $a=\lambda_0\delta P/T$ con $\lambda_0$ fija pequeña. Con probabilidad condicional dado $E$ que tiende a uno al elegir $J$ grande, en cada losa y en cada subintervalo de longitud $v_0$ de ella todo camino de desplazamiento $d'$ y premio $Q$ cumple simultáneamente
$$
Q+y d'\le v_0 v(y)+C J^{1/5}H,\qquad y=s,s+a,s-a .
\tag{SubBanda}
$$
Detallamos la uniformidad por ser aleatorios los dos instantes. En cada losa usamos celdas diádicas completas de duración $w_j=u2^{-j}\ge t^{1/4}$. En el nivel $j$ pedimos como tolerancia $J^{1/5}H2^{-j/(2p)}$. Se tiene $B_{w_j}\le C H2^{-j/p}$ y $P/R_{w_j}\le C A2^{3j/4}$ por (Escala) de [cruces.md](cruces.md). Por (TodoAnillo) la probabilidad ordinaria de fallo en una losa es a lo sumo
$$
C(1+A)\sum_{j\ge0}2^{7j/4}e^{-c J^{1/5}2^{j/(2p)}} .
$$
El fallo sólo usa los relojes de esa losa. Al condicionar en $E$ se paga a lo sumo $1/\pi$ por losa, antes de unir sobre las $J$ posibilidades. En el acierto descomponemos cada intervalo en a lo sumo dos celdas completas por nivel y dos restos de longitud $O(t^{1/4})$. Para cada resto se prolonga verticalmente el camino hasta abarcar la celda final, sin disminuir el premio ni alterar el desplazamiento. La pérdida en el centrado es $O(t^{1/4})=o(H)$ por $t\le H^p$, $p\le3$. Esto prueba (SubBanda), también para cortes en marcas asignadas a sólo uno de los tramos.

Se usa la pendiente $s$ antes y después de las visitas, y la pendiente $s+a\operatorname{sign}(d-v'(s)w)$ entre ellas. Por (CU), (DesvioBanda) y (SubBanda), el premio total inclinado a $s$ de ese camino no supera
$$
Tv(s)+C J^{6/5}H+C T a^2-a c_3\delta P
\le Tv(s)+C J^{6/5}H-c_4\delta^2 P^2/T.
$$
Aquí se elige $\lambda_0$ pequeño usando sólo las constantes de curvatura y $c_3$. Como $P^2/T\asymp J^{7/5}H$, para $J$ grande el resultado es menor que $Tv(s)$. Quedan descartadas las muchas visitas. Los dos casos prueban (PocasBandas).

### 18.6. Conclusión y retorno a la distancia

Fijamos definitivamente $J$ grande para (PocasBandas) y para que, con probabilidad condicional al menos $3/4$ dado $E$, la suma de todos los costos en (AltaR) y (AltaS) fuera del exceso de $U_T$ sea $\le zJH/4$. Esto último usa (EscalaAnillo) y la independencia de las entradas. Resulta
$$
T\|u^k-u^l\|^2
=\mathbb E(Z_r-Z_s)^2\ge\tfrac12 \pi^J (z JH/2)^2 ,
$$
por las martingalas de §14.1. Se deduce (Separar). No se ha tomado un límite que requiera una cota inferior uniforme en $J$ de la probabilidad de los puentes.

Por Cauchy–Schwarz y (VarEtiqueta), para $G=l-k$ en esa sucesión,
$$
\frac1G\sum_{j=k}^{l-1}\mathcal T_j
\ge\frac{P^2}{G^2}\|u^l-u^k\|^2\ge c H .
\tag{Movilidad}
$$
Pero $G\asymp H$ y $H/P^\alpha\asymp(H^p/t)^{1/(p+1)}\to\infty$. De valer la cota de las ventanas de (EtiquetasMedias), cubriendo el intervalo por $\lceil G/L\rceil$ ventanas se obtendría una media $\le C L$, contradicción. Las ventanas adicionales caben en una ampliación compacta fija porque $H/P\to0$. Esto completa (EtiquetasMedias).

En particular una estimación independiente de su lado derecho a $\alpha=1/2$ daría la potencia cúbica en todo compacto. Por [I] (Vacio), en la dirección de presión a vacío que utiliza [F] (EspP), daría $\mathbb P(J_\delta>n)\le C\exp(-c n\delta^2)$. Con $n=\lfloor A/\delta^2\rfloor$ se toma primero el límite superior en $\delta$ y después $A\to\infty$, como en (Objetivo). La cota de las varianzas de las etiquetas sigue abierta. El sentido que faltaría para esta aplicación es un **mayorante** del promedio, mientras que (Movilidad) es un minorante necesario en el fallo.

## 19. Competencia entre dos marcas con todos los relojes intermedios promediados

**13 de diciembre de 2026. Resultado parcial bajo (CU).** Hay un criterio de dos extremos que sólo usa la parte negativa de una respuesta bilineal fuera de la dirección característica. Las pruebas en los dos extremos son independientes. La cota que se necesita sigue abierta.

### 19.1. La respuesta y su energía

Tomamos $P=2N$ y $r=k/P$, con $k$ entero. En la notación de §14, $h,b$ son el directo y la máscara estacionarios ordinarios independientes, con índices levantados y anclados en cero. Sea $\Psi_j$ la marca traspuesta, que suma uno en $j$ y reemplaza $b_{j-1}$ por $\max(b_{j-1},1+b_j)$ con valores anteriores. Sean $M(h,b)=\max_i(h_i+b_i)$ y
$$
F_s(h,b)=\mathbb E_\omega M(h(s),b),\qquad
L_{ij}(s;h,b)=\nabla_i^h\nabla_j^b F_s(h,b).
$$
Aquí $\nabla^h_i,\nabla^b_j$ aplican $\Phi_i,\Psi_j$ en los argumentos de entrada y restan el valor anterior, sin reanclaje. En $F_s$ se promedian **todos** los relojes de duración $s$. Así las marcas están en los tiempos $0,s$ por fuera de esos relojes. El núcleo no depende de las constantes aditivas.

Sin (CU), definamos
$$
A(s)=\mathbb E_{h,b}\sum_i|\nabla_i^h F_s|^2,\qquad
B(s)=\mathbb E_{h,b}\sum_{i,j}L_{ij}(s;h,b)^2.
$$
Se tiene, a período fijo,
$$
\boxed{\displaystyle
A'(s)=-B(s),\quad
\int_0^T A(s)\,ds=\mathbb E_{h,b}\operatorname{Var}_\omega M(h(T),b),
\quad
\int_0^\infty B(s)\,ds=A(0)-D_k.}
\tag{EnergiaExtremos}
$$
En efecto por trasposición $F_s$ se obtiene también haciendo evolucionar $b$ con la dinámica traspuesta durante $s$. Por ello $g_i(s)=\nabla_i^h F_s$ resuelve $\partial_s g_i=\mathcal L_b g_i$ con $\mathcal L_b=\sum_j\nabla_j^b$. Además $0\le g_i\le1+(\eta_i^h)^+$ por contracción. Al aplicar estacionariedad de la máscara al cuadrado, resulta la primera igualdad. La justificación de la derivada para $h$ fijo usa el semigrupo de tasa total $P$ en funciones acotadas de los gradientes de $b$, y después se integra por la cota de $g_i$ y los momentos a período fijo. Revelar las marcas en sentido directo, con $h,b$ conocidos, da la segunda igualdad por isometría. El salto del predictor en $i$ a tiempo $u$ es $g_i(T-u;h(u-),b)$, y se usa la estacionariedad del directo.

Para la última igualdad basta que $A(s)$ baje a $D_k$. Por estacionariedad de $b$, $\mathbb E_b g_i(s;h,b)=u_i^k(h)$. El perfil traspuesto pierde la memoria del arranque bajo los mismos relojes. Desde una máscara producida como máximo de dos vecinos del reflejado $a$, la evolución se realiza manteniendo esa relación. En efecto la marca en $j$ cambia $a_j$ a $1+\max(a_j,a_{j+1})$. En el reflejado ordinario dos barridos en su orientación acotan el rango corregido por una constante determinista de $P,r$, como en [multilineas.md](multilineas.md) §1. A continuación se repite la marca de cero hasta que su valor domina estrictamente los de los otros representantes en el intervalo de longitud $P$ que empieza en cero en esa orientación. El número necesario es acotado determinísticamente a partir del rango corregido. Se marcan luego esos otros representantes en orden. El resultado salvo una constante es independiente de la entrada. Esta palabra tiene probabilidad positiva en cada bloque independiente de longitud fija, a período fijo. Acoplando dos entradas independientes con los mismos relojes, la probabilidad de no haberlas juntado tiende a cero. Por la cota de $g_i(0)$ y Jensen, esto da convergencia en segunda norma de $g_i(s;h,b)$ a $u_i^k(h)$. No se emplea una tasa uniforme de este argumento.

### 19.2. Un criterio que sólo pide pruebas separadas

Sea $c=v'(r)$ y $d_P(x,0)=\min_{n\in\mathbb Z}|x-nP|$. Para $s>0$ ponemos
$$
\Lambda(s)=\sup_{a,d}
\left[-\mathbb E_{h,b}\sum_{i,j} a_i(h)d_j(b)L_{ij}(s;h,b)\right]^+ .
$$
Los vectores son no negativos y medibles en los gradientes respectivos, con $\mathbb E_h\sum_i a_i^2,\mathbb E_b\sum_j d_j^2\le1$. Se exige que estén soportados en dos conjuntos deterministas $I,J'$ de residuos tales que
$$
d_P(j-i-cs,0)\ge P/4\qquad (i\in I,\ j\in J').
$$
Se admite tomar vectores cero. Por independencia y Cauchy–Schwarz, $\Lambda(s)^2\le B(s)$. El supremo es medible, pues para cada par de soportes se puede usar una familia numerable densa de pruebas y hay sólo un número finito de soportes. Para cada realización y cada pareja de marcas, la ganancia al insertar ambas domina el máximo de las ganancias individuales. En consecuencia
$$
-L_{ij}(s;h,b)\le
\mathbb E_\omega\min\{p_i^{\rm ini},p_j^{\rm fin}\},
\tag{MinExtremos}
$$
donde los $p$ son las ganancias por separado en el mismo máximo **antes** de promediar los relojes. La parte negativa mide competencia. El signo opuesto es posible cuando hay un camino que aprovecha las dos marcas.

**Proposición.** Bajo (CU), para $2<p\le3$, la cota de presión a potencia $p$ en todo compacto interior equivale a
$$
\boxed{\displaystyle
\int_T^{3T}\Lambda(s)^2\,ds\le C_K T^{2/p-1},
\quad N/200\le T\le N^{2p/(p+1)},\quad k/(2N)\in K.}
\tag{DosExtremos}
$$
Para la suficiencia se puede incluso pedir solamente
$$
\frac{T^3}{P^4}\int_T^{3T}\Lambda(s)^2\,ds\longrightarrow0
\quad\text{si}\quad
P^{4/3}=o(T),\quad T=o(P^{2p/(p+1)}),
\tag{VentanaExtremos}
$$
uniformemente sobre $k/P\in K$. Para $p=3$ bastaría por ejemplo $\Lambda(s)\le C_K/P$ en las ventanas de (VentanaExtremos). No se supone esa estimación en la prueba.

**Necesidad.** Por (EnergiaExtremos),
$$
\int_T^{3T}\Lambda^2\le A(T)\le T^{-1}\mathbb E_{h,b}\operatorname{Var}_\omega M(h(T),b)
\le C T^{2/p-1}.
$$
En el último paso se usa [multilineas.md](multilineas.md) §18 (TiempoMascara), (CorMascara). La entrada $b$ puede fijarse al aplicar ese estimado. El predictor se obtiene corriendo la altura inicial por $\lfloor cT\rfloor$ y sumando el crecimiento medio, con la corrección de pendiente del desplazamiento. En la prueba de (TiempoMascara) el margen $p>2$ permite elegir $\lambda>0$ con $p-2\lambda>2$ para integrar la cola positiva. El fallo de acceso se paga mediante $P\le400T$ y el rango inicial. Así se obtiene la cota de segunda norma en todo el intervalo de tiempos indicado sin una hipótesis adicional sobre los extremos. El producto por $T^3/P^4$ tiende a cero en la ventana más corta.

### 19.3. Dos acontecimientos crecientes incompatibles para un solo camino alto

Ante el fallo de la potencia $p$ usamos el récord de §18.3, las constantes de §§18.3–18.4 y las escalas
$$
u=\tau t,\qquad T=Ju,\qquad A_*=J^{6/5},\qquad P=2\lceil A_*R/2\rceil,
\qquad k=\operatorname{redondeo}(P\rho).
$$
Cambiar una unidad en $P$ no afecta las comparaciones. Fijamos $J$ grande antes de avanzar en el récord. Dividimos $[0,3T]$ en tercios. Sean $E_1,E_2$ los eventos de $J$ puentes altos de §18.4 en el primer y último tercio, respectivamente, con bandas centradas en
$$
x(w)=(n/u)w\quad(0\le w\le T),\qquad
x(w)=P/2+(n/u)w\quad(2T\le w\le3T).
$$
Los extremos de los puentes son enteros. Los eventos crecen al agregar marcas, sólo usan sus respectivas bandas, son independientes y tienen probabilidades $q_a\ge\pi^J$. Si $W_a$ es el exceso del máximo global del premio inclinado a $r=k/P$ en el tercio correspondiente por encima de $Tv(r)$, se cumple $W_a\ge zJH$ en $E_a$. Llamamos $W_0$ al exceso del tercio central. Ponemos
$$
Y=M(h(3T),b)-3Tv(r),\qquad \mu=\mathbb E Y,\qquad
\mu_a=\mathbb E[Y\mid E_a],\qquad \mu_{12}=\mathbb E[Y\mid E_1\cap E_2].
$$
Por (EscalaAnillo) las oscilaciones corregidas de las fronteras tienen media $o_J(JH)$ y $T(v-v_P)=o_J(JH)$ en $r$. Así $|\mu|=o_J(JH)$ al anclar en cero y usar estacionariedad en gradientes, y
$$
\mu_a\ge\mathbb E[W_a\mid E_a]-o_J(JH).
\tag{UnaAlta}
$$
En efecto se usa el mejor camino de ese tercio. Para $a=1$ la continuación se evalúa mediante la máscara llegada desde el final, con crecimiento medio $2Tv_P$ en cero y oscilación media de la máscara ordinaria. Para $a=2$ la entrada es el directo después de $2T$ con las mismas propiedades. En ambos casos esas entradas son independientes de $E_a$ y la otra frontera sólo cuesta su oscilación.

Afirmamos
$$
\mu_{12}\le\mathbb E[\max(W_1,W_2)\mid E_1\cap E_2]+o_J(JH).
\tag{DosAltas}
$$
Si un camino toca las dos bandas, su desplazamiento $d$ entre dos instantes de visita $w_1,w_2$, uno en cada tercio extremo, cumple
$$
|d-c(w_2-w_1)|\ge P/3.
$$
En efecto $|(n/u)-c|\,3T=O(JR)+O(Jt/P)=o_J(P)$, los radios son $O(R)$ y la diferencia adicional es $P/2$ módulo $P$. Se admite el margen de dos filas entre banda y relojes. Aplicamos (SubBanda) de §18.5 en las $3J$ losas con las pendientes $r,r\pm a$, $a=\lambda_0 P/T$ para $\lambda_0>0$ fija pequeña. Cada losa se condiciona a lo sumo por un puente. En el éxito, usando la pendiente elegida según el signo del desvío entre visitas, el premio inclinado a $r$ del camino completo es a lo sumo
$$
3Tv(r)+C J^{6/5}H+3C T a^2-aP/3<3Tv(r)
$$
para $J$ grande por $P^2/T\asymp J^{7/5}H$.

La probabilidad condicional de fallo es $O_D(J^{-D})$ para todo $D$ por la serie de §18.5, para récords suficientemente avanzados según $J$. La segunda norma de la parte positiva del exceso global sin fronteras es $O(J(1+\log(2+A_*))H)$ bajo ambos condicionamientos, sumando los excesos positivos por losa en (TodoAnillo) y dividiendo por $\pi$ para una sola losa. Por Cauchy–Schwarz la contribución del fallo es $o_J(JH)$.

Para los caminos que omiten una banda, el exceso en ese tercio se acota por el máximo entre caminos que no la tocan. Su parte positiva, tomada como cero si no hay tales caminos, es independiente de ambos eventos por el argumento de las listas de §18.5. Su esperanza se acota por la de $W_a^+$ sin condicionar. Tanto esta media ordinaria como la de $W_0^+$ son $O(H J^{1/p_-}(1+\log(2+A_*)))=o_J(JH)$ por (TodoAnillo) a duración $T$ y la extensión de escalas de [cruces.md](cruces.md) §2. El otro tercio extremo aporta a lo sumo $\max(W_1,W_2)$, positivo en $E_1\cap E_2$. Se suman las dos posibilidades de banda omitida sólo para los errores positivos. Agregando las oscilaciones de las fronteras se prueba (DosAltas).

Por independencia entre los tercios extremos, (UnaAlta) y (DosAltas) dan
$$
\mu_{12}-\mu_1-\mu_2+\mu
\le -\mathbb E[\min(W_1,W_2)\mid E_1\cap E_2]+o_J(JH)
\le -zJH/2 .
\tag{Competencia}
$$
No se exige que el umbral inferior del puente aproxime su premio efectivo.

### 19.4. Proyectar en sentidos opuestos

Representamos $\mathbf1_{E_a}-q_a$ como integral compensada en su tercio. Para $E_1$ revelamos los relojes desde el tiempo cero hacia la derecha y llamamos $a_i(x)$ al salto del predictor al insertar una marca en $i$ a tiempo $x\in[0,T]$. Para $E_2$ revelamos desde $3T$ hacia atrás y llamamos $d_j(y)$ al salto correspondiente en $j$ a tiempo $y\in[2T,3T]$. Cada integrando depende sólo de los relojes revelados estrictamente antes en su orden. Son no negativos, nulos fuera de las bandas, y
$$
\int_0^T \mathbb E\sum_i a_i(x)^2\,dx=q_1(1-q_1),\qquad
\int_{2T}^{3T}\mathbb E\sum_j d_j(y)^2\,dy=q_2(1-q_2).
$$
En efecto la diferencia de los predictores se obtiene insertando la marca y promediando el tramo aún no revelado. El predictor tiene variación finita entre marcas por la probabilidad de una marca en un intervalo corto, a período fijo. Restar la integral compensada deja una martingala continua de variación finita y por ello constante.

Aplicamos dos veces la fórmula de inserción de Poisson, en los tercios disjuntos, para calcular
$$
\begin{aligned}
q_1q_2(\mu_{12}-\mu_1-\mu_2+\mu)
&=\mathbb E[Y(\mathbf1_{E_1}-q_1)(\mathbf1_{E_2}-q_2)]\\
&=\int_0^T\!\int_{2T}^{3T}
 \mathbb E\sum_{i,j}a_i(x)d_j(y)L_{ij}(y-x;h(x-),b(y+))\,dy\,dx .
\end{aligned}
\tag{DosInserciones}
$$
Las inserciones no afectan los integrandos, por previsibilidad en su propio orden e independencia del otro tercio. Queda la diferencia mixta de $Y$. Condicionando en los relojes y las fronteras exteriores a $(x,y)$, la máscara $b(y+)$ es la traspuesta desde $3T$ hasta antes de la marca de ensayo en $y$. Así la expectativa sobre el tramo interior es exactamente $L$ por trasposición. Se trabaja con las leyes ordinarias, sin imponer $E_1,E_2$ en el miembro derecho. La integrabilidad se sigue de los rangos a período fijo, del conteo de marcas y de que los saltos de los predictores son acotados.

Las parejas $(a(x),h(x-))$ y $(d(y),b(y+))$ son independientes. Proyectando cada vector en los gradientes respectivos se conservan el producto medio contra $L$ y los soportes, y no crecen las normas. Los perfiles en esos cortes tienen las leyes ordinarias. Además $d_P(j-i-c(y-x),0)\ge P/4$ en los soportes por la estimación de §19.3. Por (Competencia), (DosInserciones) y Cauchy–Schwarz en $(x,y)$,
$$
\begin{aligned}
q_1q_2 zJH/2
&\le\int_0^T\!\int_{2T}^{3T}
\Lambda(y-x)
\left(\mathbb E\sum_i a_i(x)^2\right)^{1/2}
\left(\mathbb E\sum_j d_j(y)^2\right)^{1/2}\,dy\,dx\\
&\le \left(T\int_T^{3T}\Lambda(s)^2ds\right)^{1/2}.
\end{aligned}
$$
Fijado $J$, esto prueba
$$
\int_T^{3T}\Lambda(s)^2ds\ge c_J H^2/T\asymp_J P^4/T^3.
\tag{ExtremosGrandes}
$$
En este récord $T/P^{4/3}\asymp_J(t/H^2)^{1/3}\to\infty$ y $T/P^{2p/(p+1)}\asymp_J(t/H^p)^{1/(p+1)}\to0$. Se contradice (VentanaExtremos) y termina la equivalencia. Para el retorno a (Objetivo) con $p=3$ se aplica [I] (Vacio) como al final de §18.6.

En particular (EnergiaExtremos) obliga a $A(T)-A(3T)\ge c_JH^2/T$. Esto también es un minorante de $A(T)-D_k$, la energía media de la dependencia en la máscara del extremo distante, condicional en el perfil inicial. No basta para la estimación buscada que la dinámica olvide las entradas cuando $s\to\infty$ a período fijo.

## 20. Dos árboles de antepasados sin peso y sin marca de prueba

**Resultado parcial bajo (CU).** Se retiran las amplitudes en el criterio suficiente de §13, se elimina la inserción en el observable final y se puede fijar el desempate. Esta sección usa la recta infinita. En cada marca en $i$ el antepasado inmediato de la fila actualizada es $i-1$ si $\eta_i\ge0$ e $i$ si $\eta_i<0$. Las demás filas se conservan. Por inducción se obtiene un óptimo seleccionado hacia cada destino. La regla es compatible entre destinos y tiempos. Para pasar de cajas finitas a todos los destinos se usa el cono de Poisson en intervalos acotados y unión numerable.

Para una entrada $h$ escribimos
$$
q_i(h,s)=\mathbb P_{\omega}
 \{\text{algún destino a tiempo }s\text{ tiene antepasado elegido }i
 \text{ a tiempo cero}\},\qquad Q_r(s)=\mathbb E_r q_0(h,s)^2.
$$
La entrada es el equilibrio ordinario de pendiente $r$ en un instante fijo, independiente de $\omega$. Así $Q_r(s)$ es una probabilidad de dos sucesos con **futuros independientes y la misma entrada**, sin Palm. También se puede iniciar un corte en cada entero $j$. Un corte situado en $x$ avanza a $x+1$ en una marca de $x$ si $\eta_x\ge0$. No afecta las alturas. Al juntarse dos cortes siguen juntos. Por monotonía, como en [etiqueta_marcador.md](etiqueta_marcador.md) §4, los descendientes de $i$ forman el intervalo entero semiabierto entre los cortes iniciados en $i,i+1$. En la recta los cortes están bien definidos pues el cono de avance está dominado por la cadena de primeras marcas. A tiempo fijo, los antepasados de destinos que tienden a cada infinito tienden al mismo infinito por ese cono y Borel–Cantelli.

**Teorema.** Sea $2<p\le3$, $q=3(p-1)/(2p)$. Localmente en la pendiente,
$$
\boxed{\displaystyle
 Q_r(s)\le C_K s^{-q}\quad(s\ge1)
 \quad\Longrightarrow\quad \Delta_b(r)=O_K(b^p).}
\tag{DosArboles}
$$
En particular basta $\sup_{r\in K,s\ge1}sQ_r(s)<\infty$ en cada compacto interior para (Objetivo). Se admiten sólo tiempos diádicos por monotonía. La cota de $Q_r$ sigue por demostrar. No usamos como lema una equivalencia entre el evento de supervivencia y su versión ponderada.

### 20.1. Retirar la marca del instante inicial

Sea $\widehat q_i(h,s)=q_i(\Phi_i h,s)$ y $\widehat Q_r(s)=\mathbb E_r\widehat q_0(h,s)^2$. Se prueba la fila de **después** de la marca. Sin (CU) tenemos
$$
\widehat Q_r(s)\le C Q_r(s/2)\qquad(s\ge1).
\tag{SinMarca}
$$
Denotemos por $q_{i,j}$ la probabilidad de que ambos orígenes sobrevivan en **un solo** futuro. Escribamos $\chi_i=\mathbf1_{\{\eta_i\ge0\}}$ y $\mathcal L$ para el generador directo. La descomposición por la primera marca da
$$
\partial_s q_i
=\mathcal L q_i-\chi_i\widehat q_i+
\chi_{i+1}\left[\widehat q_{i+1}-q_{i,i+1}(\Phi_{i+1}h,s)\right].
\tag{Hijos}
$$
En una marca inicial de $i$ con $\chi_i=1$ el origen $i$ se queda sin hijos. En una de $i+1$ con $\chi_{i+1}=1$ tiene los dos hijos $i,i+1$, de modo que se usa la unión. En todas las demás marcas tiene sólo el hijo $i$.

Para el generador infinito, en tiempos $0\le s\le S$ la consulta para $q_i$ se limita a $[i-m,i+m]$ con error uniforme $\epsilon_m$ sumable incluso multiplicado por cualquier potencia de $m$. Basta descartar más de $m/2$ avances desde $i$ y un cono hacia atrás de longitud $>m/2$ desde alguno de los destinos restantes. Se usan las colas de $\operatorname{Pois}(S)$ y unión sobre $O(m)$ sitios. Se puede suprimir el exterior congelando la fila izquierda y contando sólo descendientes en la caja. Lo mismo vale para dos orígenes vecinos ajustando un sitio. Por ello $\sum_j|\nabla_j q_i|$ converge uniformemente, también para el cuadrado. Al pasar al límite en las ecuaciones de cajas, los términos interiores difieren en suma en $O(m\epsilon_m)$ y las colas se anulan por la misma localización a cada distancia. Se pasa primero en la ecuación integrada en $s$, lo que basta para las derivadas casi en todas partes. Por el mismo argumento $\mathbb E_r\mathcal L q_i=\mathbb E_r\mathcal L q_i^2=0$, usando estacionariedad en gradientes para las funciones locales.

Por la identidad del cuadrado, (Hijos), traslación y Cauchy–Schwarz,
$$
\mathbb E_r\sum_j(\nabla_j q_i)^2
\le -Q_r'(s)+2\sqrt{Q_r(s)\widehat Q_r(s)}.
$$
En particular $\widehat Q_r\le 2Q_r-2Q_r'+4\sqrt{Q_r\widehat Q_r}$ por el término $j=i$. Absorbiendo la mitad de $\widehat Q_r$ se llega a $\widehat Q_r\le20 Q_r-4Q_r'$. Ambas funciones son no crecientes por compatibilidad de los antepasados. Se integra sobre $[s/2,s]$ y se obtiene (SinMarca).

### 20.2. Afinidad en una losa con destino fijo

Usamos el experimento, la notación y el récord de §§13.1–13.3. En un corte $0<s<T$ sea $b_i(s)=H_{s,T}(i,0)$ sin reemplazar la falta de acceso por cero. Sea $C_*=h_{-n}(0)-rn+Tv(r)$, así que
$$
Y=h_0(T)-C_*=\max_i(h_i(s)+b_i(s))-C_* .
$$
Para $\theta,\lambda>0$ fijos ponemos
$$
I_*=[zH_*/2,zH_*],\quad W(y)=e^{-\lambda\operatorname{dist}(y,I_*)},\quad
\psi(y)=\int_{-\infty}^y W(a)\,da.
$$
El tamaño de $\psi$ está acotado por $zH_*/2+2/\lambda$. Denotamos por $\mathcal F_s$ la información del directo hasta $s$, incluida la entrada. Para vectores de funciones del tiempo usamos
$$
\|g\|_*^2=\int_0^T\mathbb E\sum_{i\in\mathbb Z} |g_i(s)|^2ds .
$$
Definimos en tiempos deterministas
$$
Z_i(s)=W(Y)e^{\theta(h_i(s)+b_i(s)-C_*-Y)},\qquad
w_i(s)=\mathbb E[Z_i(s)\mid\mathcal F_s],\qquad
v_i(s)=\mathbb E[\Delta_{i,s}\psi(Y)\mid\mathcal F_{s-}],
$$
donde $\Delta_{i,s}$ inserta la marca. Tomamos exponencial cero en $-\infty$. Vale
$$
\boxed{\displaystyle
\|v\|_*\le zH_*/2+2/\lambda,\qquad
\|w\|_*\le C_{\theta,\lambda}(1+H_*).}
\tag{AfinFinita}
$$

La primera cota es la isometría de §13.3. Para la segunda, $\|w\|_*<\infty$ de entrada, pues $Z_i(s)\le1$ y el número de sitios con acceso tiene media $\le1+T-s$. Repetimos §§15.1–15.3 en esta norma. Detallamos los cambios para la falta de estacionariedad de la máscara y del recorte.

Tomamos la duración fija $l$ de (AfinDos) con parámetro $\theta$. En $0\le s\le T-l$ sea $X_{i,m}$ la exponencial con parámetro $\theta$ del premio de $i$ a $i+m$ entre $s$ y $s+l$. Ponemos
$$
B_{i,m}=\mathbb E\left[
W(Y)\min\left(1,
e^{\theta(h_i(s)+b_{i+m}(s+l)-C_*-Y)}\right)
\ \middle|\ \mathcal F_{s+l}\right].
$$
La desigualdad de acceso y el corte de $b_i(s)$ dan
$$
X_{i,m}B_{i,m}\le w_{i+m}(s+l),\qquad
w_i(s)\le\sum_{m\ge0}\mathbb E[X_{i,m}B_{i,m}\mid\mathcal F_s].
$$
Así cada costo de (LejanaDos) en la norma integrada restringida a $s\le T-l$ es a lo sumo $\mathbb P(\operatorname{Pois}(l)\ge m)^{1/2}\|w\|_*$. Sólo se ha trasladado el índice espacial y la integración temporal.

Para (DenDos), a $a$ fijo, la derivada casi en todas partes de $W(y)\min(1,e^{\theta(a-y)})$ está acotada en módulo por $(\theta+\lambda)W(y)$. Así el cambio en módulo entre $y,y'$ está acotado por $(\theta+\lambda)|\psi(y')-\psi(y)|$. El valor $a=h_i(s)+b_{i+m}(s+l)-C_*$ no cambia al insertar una marca en la losa intermedia, para cada realización fija de los relojes posteriores a $s+l$. Por tanto el salto del predictor de $B_{i,m}$ en esa losa tiene módulo a lo sumo $(\theta+\lambda)v_j(u)$ para una marca en $(j,u)$. Esto sirve también si $a=-\infty$. La covarianza condicional de $B_{i,m}$ con una variable de la losa en $[0,L]$ que sólo consulte $i,\ldots,i+m$ tiene entonces norma integrada hasta $T-l$ acotada por
$$
(\theta+\lambda)L(m+1)l\|v\|_*.
$$
En efecto se integra sobre $u=s+d$, $0<d<l$, y se usa Jensen condicional y traslación del dominio de integración, como en (DenDos). La fórmula de covarianza se justifica por cajas como en §13.3, ya que la máscara se calcula hacia un único destino y las variables son acotadas.

Aplicando las dos cotas anteriores al recorte de $X$ y a su cuadrado como en §15.3, con los mismos coeficientes de afinidad, resulta
$$
\|\mathbf1_{\{s\le T-l\}}w\|_*
\le(1/2+1/8)\|w\|_*+C_{\theta,\lambda}\|v\|_*.
$$
En los últimos $l$ instantes la norma al cuadrado es a lo sumo $l+l^2/2$ por el cono del destino, también si $T<l$. Se absorbe y queda (AfinFinita).

En particular, para eventos $E_{i,s}$ medibles en los relojes de $(s,s+L]$ de probabilidad a lo sumo $\epsilon$ y $L\ge1$ fijo, en cualquier conjunto determinista de pares $(i,s)$ con $s+L\le T$ se obtiene
$$
\left\|\left(\mathbb E[Z_{i-1}(s)\mathbf1_{E_{i,s}}\mid\mathcal F_s]\right)_{i,s}\right\|_*
\le C_{\theta,\lambda}(1+H_*)\big[(1+L)\sqrt\epsilon+e^{-c_0L}\big],
\tag{RaroFinito}
$$
tomando cero fuera del conjunto. En efecto se aplica la comparación de $X B$ con $w$ ahora a longitud $L$ y origen $i-1$, con el indicador. Se usa el mínimo del costo por acceso y $\sqrt\epsilon$ y se suma como en §16.1. No se aplica (DenDos) a duración creciente. Esta cota es uniforme en $L$.

### 20.3. El gradiente de una máscara que termina en un punto

Trabajamos en la banda determinista $\mathcal B$ de §13.3 que quedó después de retirar los dos errores, con $0\le s\le T-\epsilon_0 t$ y $|i+c(T-s)|\le DR+5$. Se usan $D$ grande y $\epsilon_0>0$ pequeña fijos. Sea $u=T-s$. En $\mathcal B$, $u\asymp t$ y $R=o(t)$. Mostraremos un control superior de $b_i(s)-b_{i-1}(s)$ donde $b_i(s)$ es finita. Incluimos como error el caso de acceso desde $i$ y falta de acceso desde $i-1$.

Elegimos $r'=r+d_0$ con $d_0>0$ fijo pequeño que deje margen en el compacto ampliado. En los mismos relojes traspuestos usamos la máscara $b^+$ con entrada terminal $b^+_j(T)=r'j+\max(0,r')$, o sea el máximo en dos vecinos de la recta reflejada. Salvo error de probabilidad $C e^{-c_1 u}$ en cada par $(i,s)$, todo óptimo desde $i-1$ hacia esa máscara termina en $y\ge0$. En efecto el valor corregido al quitar la constante y el término $r'(i-1)$ es el máximo del premio más $r'$ por el desplazamiento. Su diferencia con $uv(r')$ tiene cola exponencial a tolerancia fija por unidad de tiempo. Esto se deduce de [C] (Gauss) para el máximo de dos vecinos del perfil reflejado desde la recta, por la identidad de actualización de §19.1. Vale también con pendiente $r$. Si el óptimo recorre $m$ filas, al evaluarlo con $r$ se obtiene, salvo esa excepción,
$$
d_0m\ge u(v(r')-v(r))-2a u\ge u(d_0 c+\kappa d_0^2/2-2a),
$$
con $\kappa$ la cota inferior para las secantes de $v'$. Se toma $a>0$ suficientemente pequeño y se usa $i-1=-cu+o(u)$ uniformemente. Intercambiando las colas de ese camino y el de $i$ a cero, si existe, se obtiene acceso desde $i-1$ a cero y
$$
b_i(s)-b_{i-1}(s)\le b_i^+(s)-b_{i-1}^+(s).
\tag{CompararPunto}
$$
Los caminos con orden invertido se encuentran por los saltos unitarios y la ausencia de marcas simultáneas.

Sea $B_0=\lfloor t^{1/4}\rfloor$. Para todo entero $1\le l\le B_0$, sea $D_{i,s}(l)$ el evento de que $b_i(s)$ sea finita y $b_{i-1}(s)=-\infty$ o $b_i(s)$ sea finita y $b_i(s)-b_{i-1}(s)\ge l$ con ambas finitas. Se tiene, con $\alpha>0$ independiente de $\theta,\lambda$,
$$
\begin{aligned}
\mathbb P(D_{i,s}(l))&\le Ce^{-\alpha l}\qquad ((i,s)\in\mathcal B),\\
\left\|\mathbf1_{\mathcal B}
 \left(\mathbb E[Z_{i-1}(s)\mathbf1_{D_{i,s}(l)}\mid\mathcal F_s]\right)_{i,s}\right\|_*
&\le C_{\theta,\lambda}(1+H_*)e^{-\alpha l}.
\end{aligned}
\tag{GradFinito}
$$
Para verificarlo, el lado derecho de (CompararPunto) está acotado por el máximo de los dos gradientes vecinos del reflejado desde la recta, medidos en su orientación. Aplicamos [palm_unidades.md](palm_unidades.md) §2 (Orden) **entre rectas**, en la orientación reflejada, con longitud espacial uno. Detallamos los horizontes, pues el enlace final cambia con $s$.

Para $l$ grande tomamos $s_j=L_*^j l$, $a_j=d_1\vartheta^j$, con $d_1>0$ pequeño fijo, $0<\vartheta<1/2$ suficientemente pequeño y $L_*\vartheta^4\ge2$ con $\log(1/\vartheta)/\log L_*<1/100$. Sea $m$ el último índice con $s_m\le u$. Para cada enlace hasta $s_m$ comparamos la pendiente $r'+a_j$ a duración $s_j$ con $r'+a_{j+1}$ a duración $s_{j+1}$. En el último se compara $r'+a_m$ a duración $s_m$ con $r'$ a duración $u$. La condición espacial de (Orden) se cumple pues $s_j a_j$ crece desde $ld_1$. El gradiente de la recta más corta domina al de la más larga, salvo un evento de los relojes de la mayor duración con probabilidad
$$
\le C(1+s_j)^2 e^{-c_2s_j a_j^4}.
$$
El primer gradiente, a duración $l$, es estrictamente menor que $l$ salvo error $C e^{-c_3 l}$ por (Gauss) en los dos sitios, usando por ejemplo tolerancia $l/4$ en cada uno. Estas excepciones se pueden tomar por separado sin condicionar en ningún enlace. Esto usa sólo la comparación de óptimos de las rectas de (Orden), sin límite estacionario.

Para el primer nivel y cada enlace de duración fija $s_{j+1}$ aplicamos (RaroFinito) en el dominio determinista donde corresponde. Se suman los costos usando $s_j a_j^4\ge d_1^4 l 2^j$. Para el último enlace, $s_m\ge u/L_*$ y $s_m a_m^4\ge c u^{24/25}$. Su fallo y el de (CompararPunto) se pagan por la probabilidad absoluta, pues son eventos de relojes futuros, $Z_{i-1}\le1$ y $\mathcal B$ tiene medida $O(tR)$. La exponencial en $u^{24/25}$ absorbe ese factor y deja la exponencial en $l\le B_0$. Esto da las dos cotas, reduciendo $\alpha$ si hace falta. Para $l$ acotado basta (AfinFinita) y la cota uno de probabilidad.

### 20.4. Una pérdida arbitrariamente pequeña y el retorno a los cortes

Escribamos $p_{i,s}=\Delta_{i,s}Y\ge0$ antes de promediar, y $F=\varphi(Y)$ como en §13.1. Probamos que, con constantes fijas,
$$
\left\|\mathbf1_{\mathcal B}
\left(\mathbb E[(\Delta_{i,s} F)\mathbf1_{\{p_{i,s}>A\}}
              \mid\mathcal F_{s-}]\right)_{i,s}\right\|_*
\le C e^{-c_4 A}(1+H_*)+o(H_*)
\qquad(A\ge 3).
\tag{AmplitudFinita}
$$
Si $p_{i,s}>1$, el nuevo candidato sólo puede ser $h_{i-1}(s)+1+b_i(s)$ en el experimento previo a la inserción. Así $b_i(s)$ es finita y, si también lo es $b_{i-1}(s)$,
$$
p_{i,s}\le1+b_i(s)-b_{i-1}(s),\qquad
C_*+Y-h_{i-1}(s)-b_{i-1}(s)\le1+b_i(s)-b_{i-1}(s).
$$
Pagamos $D_{i,s}(B_0)$ por la primera cota de (GradFinito) y $0\le\Delta F\le zH_*/2$ a costo $O(H_*\sqrt{tR}\,e^{-\alpha B_0})=o(H_*)$, porque la excepción sólo usa el futuro. En el resto separamos por $l\le b_i(s)-b_{i-1}(s)<l+1$. Para que el recorte cambie se requiere $\operatorname{dist}(Y,I_*)\le p_{i,s}$. Por tanto
$$
0\le(\Delta_{i,s}F)\mathbf1_{\{p_{i,s}>A\}}
\le (l+2)e^{(\theta+\lambda)(l+2)}
      Z_{i-1}(s)\mathbf1_{D_{i,s}(l)}
$$
en esa porción, y sólo intervienen $l>A-2$. Elegimos $\theta,\lambda>0$ con $\theta+\lambda<\alpha/2$. La segunda cota de (GradFinito) y la suma en $l$ dan (AmplitudFinita). En la norma integrada no hay diferencia entre $\mathcal F_s$ y $\mathcal F_{s-}$ a tiempos deterministas.

Por §13.3 el vector de saltos del predictor de $F$ tiene en $\mathcal B$ norma al menos $\sqrt{c_2/2}\,H_*$. Fijamos $A$ suficientemente grande en (AmplitudFinita) y avanzamos en la sucesión. El vector restringido a $0<p_{i,s}\le A$ **dentro de la esperanza** conserva norma al menos $c_5 H_*$. Pero si el premio sube, todo óptimo posterior a la inserción tiene que pasar por $i$ inmediatamente después de ella. Un óptimo que no lo hiciera conservaría su premio sin la marca. En particular, con el desempate fijado, ese origen tiene un descendiente. Los relojes futuros son independientes del perfil previo. La respuesta recortada y proyectada está por tanto acotada por $A\widehat q_i(h(s-),T-s)$. Por estacionariedad, el tamaño de la banda y (SinMarca),
$$
c_5^2 H_*^2\le C A^2 tR\,\widehat Q_r(\epsilon_0t)
\le C' A^2 tR\, Q_r(\epsilon_0t/2).
$$
Así en todo fallo, con $\epsilon_1=\epsilon_0/2$ fija,
$$
\boxed{\displaystyle
Q_r(\epsilon_1 t)\ge c_6(H_*/t)^{3/2},\qquad
(\epsilon_1t)^q Q_r(\epsilon_1 t)\ge c_7 m_*^{3/(2p)}\longrightarrow\infty .}
\tag{SupervivenciaSinPeso}
$$
Esto prueba (DosArboles). Se puede usar también el desempate opuesto en todos los óptimos. Sólo cambia $\chi_i$ por $\mathbf1_{\{\eta_i>0\}}$ en §20.1. El argumento de aumento estricto sirve en los dos casos. Con $q=1$ resulta la presión cúbica y luego (Objetivo) por [I] (Vacio), con los límites de §18.6. No se obtuvo una estimación de las amplitudes condicionada a la supervivencia de la marca en un sitio fijo. Se retiró su costo en la energía integrada necesaria para esta implicación.

## 21. Tamaño de las familias en una ventana de destinos

**Resultado bajo (CU).** Hay una versión equivalente a la potencia $p$ que permite observar un solo destino, o bien promediar muchos destinos antes del cuadrado. También hay una estimación incondicional en un solo futuro. No se ha probado el paso entre futuros.

### 21.1. Enunciado

En la recta, mantenemos los antepasados elegidos de §20 y escribimos $\mathcal A_x(s)$ para el origen del destino $x$ a tiempo $s$. Para una ventana $W=\{1,\ldots,L\}$ y $i\in\mathbb Z$ definimos
$$
D_i(s)=\sum_{x\in W}\mathbf1_{\{\mathcal A_x(s)=i\}},\qquad
d_i(h,s)=\mathbb E_\omega[D_i(s)\mid h],\qquad
\widehat d_i(h,s)=d_i(\Phi_i h,s).
$$
En particular $\sum_i D_i=L$ exactamente. En esta sección las letras $D_i$ designan conteos, sin relación con las tasas de varianza del anillo. Usamos la entrada ordinaria estacionaria $h$ de pendiente $r$, la misma para dos futuros independientes $\omega,\omega'$. Sean
$$
\begin{aligned}
M_L(s)&=\frac1L\mathbb E_r\sum_i d_i(h,s)^2
=\frac1L\sum_{x,y\in W}\mathbb P_r\{\mathcal A_x(s;\omega)=\mathcal A_y(s;\omega')\},\\
B_L(s)&=\frac1L\mathbb E_r\sum_i D_i(s)^2
=\frac1L\sum_{x,y\in W}\mathbb P_r\{\mathcal A_x(s;\omega)=\mathcal A_y(s;\omega)\}.
\end{aligned}
$$
Así $M_L/L$ y $B_L/L$ son probabilidades de coincidencia de orígenes para dos destinos uniformes independientes en $W$, con los relojes indicados. En particular $M_1$ ya mide una coincidencia sin pedir que alguno de los dos árboles se extinga.

**Proposición.** Sea $2<p\le3$, $\xi=(p+1)/(2p)$. Bajo (CU) la potencia $p$ de presión en todo compacto interior equivale a
$$
\boxed{\displaystyle
\int_0^T M_L(s)\,ds\le C_K L T^{2/p}\qquad (T\ge1,\ r\in K).}
\tag{Familias}
$$
Para la suficiencia basta una sola elección $1\le L=L(T,r)\le C'_K T^\xi$. La necesidad vale para todo $L\ge1$ con la misma constante. Por ejemplo, para $p=3$ se puede pedir con $L=\lceil T^{2/3}\rceil$ que la integral sea $O_K(L^2)$.

### 21.2. El sentido desde la presión

Si el origen seleccionado hacia $x$ es $i$, una marca añadida en la entrada $i$ sube la altura final al menos en uno, conservando ese camino. El predictor de $L^{-1}\sum_{x\in W}h_x(T)$ al revelar los relojes tiene entonces salto en $(i,u)$ por lo menos $d_i(h(u-),T-u)/L$. Por isometría y estacionariedad,
$$
\frac1L\int_0^T M_L(s)\,ds
\le\mathbb E_r\operatorname{Var}_\omega
\left(\frac1L\sum_{x\in W} h_x(T)\ \middle|\ h(0)\right)
\le\mathbb E_r\operatorname{Var}_\omega(h_0(T)\mid h(0)).
\tag{SaltoFamilia}
$$
La última cota es Jensen centrando cada sumando por su media condicional y aplicando traslación. En la primera se puede recortar el funcional a alturas entre $-n,n$ y usar Fatou al pasar a los saltos no negativos, que convergen por monotonía de la longitud de la intersección del intervalo de incremento con $[-n,n]$. Se ancla $h_0(0)=0$. A período temporal fijo hay segunda norma por (EspP) y el cono, o por la cota siguiente.

Bajo la potencia $p$ en un compacto ampliado, la última esperanza es a lo sumo $C T^{2/p}$. Damos el control con el predictor
$h_{-m}(0)-rm+Tv(r)$, $m=\lfloor Tv'(r)\rfloor$. El déficit se acota en segunda norma por $C T^{1/p}$ con el puente de [F] (Pu) a desplazamiento $m$, usando $H^+$ para el momento y, sin acceso, el camino vertical. El fallo de acceso tiene probabilidad exponencialmente pequeña por el margen $v'(r)<1$ y es independiente del perfil de entrada. Sus costos tienen segunda norma $O(1+T)$ antes de multiplicar por ese indicador.

Para el exceso, ponemos $U=T^{1/p}$, $R_T=T^\xi$, $d=U/R_T$. En las pendientes $r\pm d$ para $T$ grande, [A] (Sand) y la presión a $1/U$ acotan por $C e^{-z}$ la probabilidad de exceder $Tv(r\pm d)+zU$ desde la recta corregida. Como $T d^2=U$, al tomar la mejor de las dos cotas para cada desplazamiento $n$ disponible,
$$
H_{0,T}(-n,0)+rn-Tv(r)\le C U+Z U-d|n-m|,
\qquad \mathbb P(Z>z)\le C e^{-z}\quad(z\ge0).
$$
Por [F] (EspP), con $\alpha=2/(p+1)<1$,
$$
\left\|\max_{|n-m|\le 2^j R_T}
|h_{-n}(0)-h_{-m}(0)-r(n-m)|\right\|_a
\le C_a 2^{j\alpha}U
$$
para $a$ grande, dividiendo el intervalo en mitades y sumando los máximos de los incrementos en cada nivel. El costo relativo por nivel $k$ es $O(2^{-k(\alpha-1/a)})$. En la corona $j\ge1$ se resta al menos $2^{j-1}U$, y la segunda norma de la parte positiva restante es $\le C_a U 2^{j(1-a(1-\alpha)/2)}$ por momentos. Se elige $a>2/(1-\alpha)$ y se suma, usando el máximo simple en la primera bola. Esto da el control del exceso. Para $T$ acotado se usa el cono, las cotas de momentos de los gradientes y la cota de conteo de [A] (Cam). Queda demostrada la necesidad.

### 21.3. De los dos futuros al control del premio

Denotemos por $\widehat M_L$ la expresión de $M_L$ con $\widehat d_i$. La ecuación por el primer paso es aún más simple que (Hijos), pues ahora se suman los hijos sin intersección en el conteo,
$$
\partial_s d_i=\mathcal L d_i-\chi_i\widehat d_i+
                              \chi_{i+1}\widehat d_{i+1}.
\tag{HijosLineal}
$$
Se justifica para $L$ fijo por el mismo cono que en §20.1, multiplicando los errores por $L$. Para sumar en $i$ se puede usar primero un intervalo finito. Los sitios $i>L$ no aportan y para $i\le0$ los conteos medios, incluso tras una marca en la entrada, están acotados por $L\mathbb P(\operatorname{Pois}(S)\ge1-i)$ a horizontes $\le S$. Esto permite pasar en los términos con signo de la ecuación integrada. Para las energías no negativas se usa convergencia monótona. Al multiplicar por $2d_i$, tomar esperanza y sumar, la misma estimación de §20.1 da
$$
\int_0^T\widehat M_L(s)\,ds
\le20\int_0^T M_L(s)\,ds+4M_L(0)
=20\int_0^T M_L(s)\,ds+4 .
\tag{RetirarFamilia}
$$

En el fallo de la potencia $p$ usamos §§13 y 20, con $T=\tau t$. Permitimos cualquier $L\le aR$ con $a>0$ suficientemente pequeño pero fijo. Para cada $x\in W$ trasladamos el experimento de §13.1, ahora con
$$
F_x=\varphi\big(h_x(T)-h_{x-n}(0)+rn-Tv(r)\big).
$$
Por (5) de [auditoria_vacio.md](auditoria_vacio.md) §4, en tiempo cero y en tiempo $T$,
$$
\sup_{1\le x\le L}\mathbb E|F_x-F_0|\le C\sqrt a\,H_* .
$$
En efecto el argumento de (5) controla todos los desplazamientos deterministas menores que $aR$ con el mismo puente de duración $a^{3/2}t$. Se usa el máximo positivo del perfil corregido y que cada incremento centrado tiene media cero. Por acotación del recorte, $\|\frac1L\sum_x F_x-F_0\|_2\le C a^{1/4}H_*$.

Para cada $x$ usamos el vector de saltos proyectados de $F_x$, restringido al traslado de la banda de §20.3 y a ganancias anteriores al recorte en $(0,A]$ dentro del promedio, con los mismos parámetros $D,\epsilon_0,A$ para todos los destinos. Por §13.3 y (AmplitudFinita), su distancia en norma $\|\cdot\|_*$ al vector completo puede hacerse $\le\sqrt{c_2}H_*/4$ eligiendo sucesivamente $D$ grande, $\epsilon_0$ pequeña, $A$ grande y avanzando en el récord. Esto usa sólo traslación, sin unión sobre los destinos. Por (VarRecorte), isometría, elección de $a$ pequeña y desigualdad triangular, el promedio de los vectores restringidos tiene norma $\ge\sqrt{c_2}H_*/2$. En cada coordenada $(i,u)$, ese promedio está acotado por
$$
(A/L)\widehat d_i(h(u-),T-u)
$$
porque todo incremento estricto necesita que $i$ sea el antepasado elegido tras la marca, como en §20.4. Por (RetirarFamilia) obtenemos
$$
\boxed{\displaystyle
\inf_{1\le L\le aR}\frac1L\int_0^T M_L(s)\,ds\ge c_8 H_*^2 .}
\tag{MuchasFamilias}
$$
Aquí se absorbe el costo $4/L$ al avanzar en el récord. Como $T^\xi/R\asymp (t/H_*^p)^{1/(2p)}\to0$ y $T^{2/p}=o(H_*^2)$, esto contradice (Familias) para cualquiera de las elecciones indicadas. Así termina la prueba. Con $p=3$ se regresa a la escala $\delta^{-2}$ como en §18.6.

### 21.4. Dos identidades de fusión para un único futuro

No hace falta (CU). Sean $\lambda_r(s)=\mathbb E_r q_0(h,s)$ y $\widehat D_i,\widehat D_{i-1}$ los dos conteos en una misma realización desde $\Phi_i h$, con la marca en $i$ en ambos. Entonces
$$
\begin{aligned}
\lambda_r(0)-\lambda_r(T)
&=\int_0^T\mathbb E_r[\chi_0 q_{-1,0}(\Phi_0 h,s)]\,ds,\\
B_L(T)-1
&=\frac2L\int_0^T\sum_i
\mathbb E_r[\chi_i\,\widehat D_{i-1}(s)\widehat D_i(s)]\,ds
\le L-1 .
\end{aligned}
\tag{Fusion}
$$
La primera igualdad resulta al promediar (Hijos). Por monotonía da
$\mathbb E_r[\chi_0 q_{-1,0}(\Phi_0 h,s)]\le 1/s$. En palabras, tras la marca inicial se exige que los tres cortes iniciados en $-1,0,1$ sigan separados en un mismo ambiente, y se conserva el peso de la decisión previa $\chi_0$.

En la segunda se aplica el primer paso a la media del **cuadrado del conteo** desde cada origen. Cuando $\chi_i=1$, la marca inicial de $i$ transfiere todos los destinos de su hijo al origen $i-1$. El cambio en la suma de cuadrados frente a conservar los dos orígenes después de actualizar las alturas es
$$
(\widehat D_{i-1}+\widehat D_i)^2-\widehat D_{i-1}^2-\widehat D_i^2
=2\widehat D_{i-1}\widehat D_i .
$$
La parte del generador que sólo actualiza alturas tiene media cero. Se justifica como en (HijosLineal) con la cota de cono multiplicada por $L^2$. Finalmente $B_L(0)=1$ y $B_L(T)\le L$.

**Obstáculo.** Para $L=\lceil T^{2/3}\rceil$ bastaría por ejemplo una comparación uniforme
$$
\int_0^T M_L(s)\,ds\le C_K L\big(1+B_L(T)-B_L(0)\big).
\tag{CompararFusion}
$$
Aquí el lado derecho se puede calcular enteramente mediante los encuentros de familias vecinas de (Fusion). Esta comparación es una hipótesis pendiente. Jensen solamente da $M_L(s)\le B_L(s)$, que tras integrar cuesta $T B_L(T)$. Por otra parte, el evento de tres cortes de la primera línea de (Fusion) no está distribuido como el de dos pares de cortes en dos futuros de (DosArboles).

## 22. Una cota de potencia para el número de orígenes distintos

**Resultado parcial bajo (CU).** Suponemos una potencia de presión disponible $2\le p\le3$ localmente en el intervalo. Ponemos $U=s^{1/p}$, $R_s=\sqrt{sU}$, $a_s=R_s/s$, $c=v'(r)$. Para $s\ge1$ y $1\le L\le R_s+1$ sea $K_L(s)$ el número de orígenes **distintos** de los óptimos elegidos en §20 hacia $1,\ldots,L$ desde el equilibrio ordinario. Para todo $b\ge1$ fijo y uniformemente en compactos interiores,
$$
\boxed{\displaystyle
\|K_L(s)\|_b\le C_{K,b} U,\qquad
Q_r(s)\le\lambda_r(s)\le C_K s^{-(p-1)/(2p)} .}
\tag{DensidadMonge}
$$
En particular el primer tiempo de encuentro de los cortes vecinos en un solo futuro tiene momentos de todos los órdenes estrictamente menores que $(p-1)/(2p)$. Con la presión cuadrática de [B] ya se puede tomar $1/4$ como exponente de la cola. La cota sobre $Q_r$ pierde la independencia de los dos futuros.

### 22.1. Un rectángulo de premios

Escribimos $G(i,y)=H_{0,s}(i,y)$, con valor $-\infty$ en falta de acceso. Si hay acceso en todo $[a,b']\times[1,L]$, la función de cuatro extremos
$$
\mathcal R(a,b';x,y)=G(a,x)+G(b',y)-G(a,y)-G(b',x)
$$
es no negativa para $a\le b'$, $1\le x\le y\le L$, por intercambio entre los caminos con los extremos invertidos. Es aditiva al cortar cualquiera de los dos intervalos. Si todos los orígenes seleccionados están en $[a,b']$, entonces
$$
K_L(s)-1\le\mathcal R(a,b';1,L).
\tag{CobroMonge}
$$
En efecto, en cada cambio entre $x$ y $x+1$ los orígenes $i,j$ cumplen $i<j$. En $x+1$ la opción desde $i$ es estrictamente peor que la de $j$. La regla de §20 elige el menor origen posible, pues ante un empate en una marca el menor antepasado posible de la fila izquierda es a lo sumo el de la fila derecha. Esto se prueba inductivamente, manteniendo la monotonía de la lista de menores orígenes. En $x$ basta la desigualdad débil. Sumando se cancelan las alturas de entrada y por integralidad de los premios se obtiene $\mathcal R(i,j;x,x+1)\ge1$. Se amplía el intervalo de orígenes y se suman los intervalos de destino disjuntos. Con el otro desempate la desigualdad estricta se usa en $x$ y vale lo mismo.

### 22.2. Costo del rectángulo y del origen aleatorio

Tomamos $s$ grande, $m=\lfloor cs\rfloor$ y para $k\ge1$ diádico los intervalos
$$
I_k=[1-m-\lceil k R_s\rceil,\ L-m+\lceil k R_s\rceil]=[a_k,b_k].
$$
Paramos en el último $k$ con $k a_s\le\delta$, para $\delta>0$ suficientemente pequeño según el compacto ampliado. Todos los desplazamientos en estos rectángulos están entre $\epsilon s$ y $(1-\epsilon)s$ para una $\epsilon>0$ fija y sus velocidades pertenecen a la imagen por $v'$ del compacto ampliado. La probabilidad de que falte un acceso en el mayor rectángulo es $O(e^{-c_1s})$ por el cono y unión sobre $O(s^2)$ pares.

Para cada una de las cuatro esquinas del rectángulo con intervalo $I_k$, si $n$ es el desplazamiento, se tiene para todo $q\ge1$ fijo
$$
\|H^+(s,n)+rn-sv(r)\|_q\le C_q(1+k^2)U .
$$
En efecto se elige $r'$ con $v'(r')=n/s$. Por (CU), $|r-r'|\le Ck a_s$ y el cambio de centrado cuesta $Cs k^2 a_s^2=Ck^2 U$. El déficit en $r'$ se controla por [F] (Pu) como en §21.2. Para el exceso se usa la recta y [A] (Sand) en $r'$ a parámetro $1/U$, con la falta de acceso absorbida por su probabilidad exponencial. El término lineal se cancela al formar la diferencia rectangular. Por tanto, multiplicando por la indicadora de todos los accesos, la norma $q$ de la diferencia es $\le C_q(1+k^2)U$.

Para los extremos $1,L$ la probabilidad de que alguno de los orígenes elegidos quede fuera de $I_k$ es $\le C_q k^{-q}$ para todo $q$ fijo. Es [G] (OriM) en el régimen de potencia. También se ve directamente en la prueba de §21.2. Para un destino, en las coronas exteriores a $kR_s$ la penalización $d|n-m|$ es al menos $2^j k U$ en la corona que empieza a $2^j kR_s$. El exceso común desde las dos rectas tiene cola exponencial a escala $U$, y el déficit del candidato desde $m$ tiene todos los momentos a esa escala. La oscilación de la entrada en cada bola de radio $2^{j+1}kR_s$ tiene norma de orden $l$ a lo sumo $C_l (2^j k)^{2/(p+1)} U$ por (EspP). Se elige $l$ grande y se aplica Markov y suma geométrica. Esta prueba vale asimismo con $p=2$. Por monotonía de los orígenes el control incluye los destinos intermedios.

Separamos por el primer $k$ que encierra todos los orígenes. En $k=1$ usamos el costo de las cuatro esquinas. Para $k>1$ se intersecta con el fallo de $k/2$ y por Hölder la contribución en norma $b$ de (CobroMonge) es a lo sumo $C_{b,q}(1+k^2)U k^{-q/(2b)}$. La suma es $O_b(U)$. En falta de acceso o si no hubo tal $k$, se usa $K_L\le L$, con error menor que cualquier potencia inversa de $s$ al elegir $q$ grande, ya que el último $k$ es del orden de $1/a_s$. Esto prueba el primer control de (DensidadMonge).

En la recta, el número de orígenes distintos de una ventana es uno más el número de cambios entre vecinos. Cada familia no vacía tiene un primer descendiente, y cada cambio designa exactamente ese primer descendiente para el nuevo origen. Por transporte de masas la probabilidad de cambio en un par fijo es $\lambda_r(s)$. En detalle cada origen superviviente manda una unidad a su primer descendiente y por traslación las medias por sitio coinciden. Se tiene por tanto $\mathbb E K_L=1+(L-1)\lambda_r(s)$. Tomando $L=\lfloor R_s\rfloor+1$ se obtiene el segundo control, puesto que $U/R_s=s^{-(p-1)/(2p)}$. El caso de tiempos acotados se absorbe en las constantes.

## 23. Un solo futuro y dos destinos opuestos

**Equivalencia bajo (CU).** Fijamos $2<p\le3$, $\xi=(p+1)/(2p)$. En el anillo par $P$ con $r=k/P$, $k$ entero, arrancamos de la recta determinista $h_i=-ri$. Elegimos los antepasados por las ramas óptimas compatibles con el período como en §20. La potencia $p$ de presión equivale a que
$$
 \mathbb P(\mathcal A_0(s)=\mathcal A_{P/2}(s)\bmod P)\to0
 \quad\text{si}\quad s=o(P^{1/\xi}),\quad P\to\infty ,
\tag{Opuestos}
$$
localmente uniformemente en la pendiente. Para la suficiencia basta un límite superior menor que uno en toda sucesión con $P^{4/3}\ll s\ll P^{1/\xi}$, donde $\ll$ indica cociente tendiendo a cero. Con $p=3$ se vuelve a (Objetivo) por §18.6.

**Prueba.** Damos el argumento con sus dependencias. El detalle de la construcción simultánea se encuentra en [sincronizacion.md](sincronizacion.md) §§1–6. Sea $K_s^r(i,x)$ el mejor premio más $r$ por el desplazamiento levantado entre dos residuos, tomando $-\infty$ si no hay acceso. Bajo la potencia $p$, para $s\to\infty$ y $s^\xi=o(P)$, (Ban) de [multilineas.md](multilineas.md) §3 da en cada destino fijo desde la recta un valor corregido $\ge sv(r)-O_{\mathbb P}(s^{1/p})$ usando el desplazamiento $\lfloor sv'(r)\rfloor$. Por (Clon) y [A] (Sand) a parámetro $s^{-1/p}$ los excesos para las rectas a pendientes $r\pm s^{1/p-\xi}$ son $O_{\mathbb P}(s^{1/p})$. La comparación por (CU) encierra todos los desplazamientos óptimos en $sv'(r)+O_{\mathbb P}(s^\xi)$. Los orígenes posibles para los dos destinos son disjuntos con probabilidad tendiendo a uno. Para $s$ acotado basta el cono.

En el fallo de la potencia tomamos las escalas $H,t,R=\sqrt{tH}$ de §18 y $P\sim A R$ par con $A$ fijo grande. En las dos losas de borde de duración $2t$ cada una, todos los premios corregidos entre residuos están a distancia $\le BH$ de $2tv(\rho)$ con probabilidad al menos $7/8$ por losa. Aquí $\rho$ es la pendiente del récord. Se unen todos los orígenes a un punto y luego éste a todos los destinos por los árboles de [cruces.md](cruces.md) §3. La cota superior usa (TodoAnillo). Se fija $B$ antes de elegir la duración central $T=J\tau t$. En esa losa intermedia sea
$$
 q(b)=\mathbb P(\max_{i,x}K_T^\rho(i,x)\ge Tv(\rho)+bH).
$$
Por (PuenteAlto) concatenado, $q(zJ)\ge\pi^J$. Por (TodoAnillo), $q(b_0)\le1/4$ con $b_0=O_A(J^{1/p_-})$. Para $J$ grande fijo hay un $b\le zJ$ con $q(b-4B-1)^2\le q(b)/2$. En efecto de fallar a lo largo de la malla $b_0+(4B+1)\mathbb N$ hasta $zJ$, $2q$ se acotaría en cada paso por el cuadrado de la cota anterior, contradiciendo $\pi^J$. El nivel se elige por la ley antes de mirar los relojes.

Por [D] (BK), con probabilidad al menos $\pi^J/2$ se logra el nivel alto sin dos caminos de listas disjuntas de cobros en el nivel bajo. Se intersecta con los bordes independientes. El camino central alto se prolonga a cualesquiera extremos. Toda trayectoria óptima entre sus propios extremos certifica en el centro al menos el nivel $b-4B$. Para redondear $\rho$ a $r$, e incluso para $|r-\rho|\le\delta_A H/P$, se acotan los desplazamientos de los competidores relevantes a distancia $\le C_A P$ de la característica comparando con $\rho\pm H/P$ por (TodoAnillo), con error de probabilidad arbitrariamente pequeño según $A,J$. Véase [sincronizacion.md](sincronizacion.md) §4 para la elección de constantes. El cambio relativo de premio es menor que $H$ tomando $\delta_A$ pequeño. Sigue siendo necesario certificar el nivel bajo. Dos óptimos cualesquiera comparten entonces una marca. Si se eligieron las ramas con una entrada común, en esa marca coinciden las historias hacia atrás módulo $P$. Por intercambio también se deduce que $K_{T+4t}^r$ tiene la forma $a_i+b_x$, simultáneamente en esa ventana.

En bloques disjuntos independientes el primer éxito tiene cola geométrica uniforme y la coincidencia de los orígenes persiste. Puesto que $t/P^{4/3}\to\infty$ y $t/P^{1/\xi}\to0$, caben un número divergente de pruebas en tiempo $s=o(P^{1/\xi})$. Tomando $k$ el entero más próximo a $P\rho$ se contradice la condición débil. Esto prueba la equivalencia. El problema es excluir esta sincronización temprana.

## 24. Energía de los cambios de umbral desde una entrada fija

**Alcance.** En [nucleo_intervalos.md](nucleo_intervalos.md) §§5–6 (MascaraLibre) se obtiene una condición suficiente para la potencia cúbica. Se puede tomar como salida una altura corregida en un sitio uniforme oculto. Analizamos si bastaría propagar el control inicial para toda entrada regular. Damos una derivada de signo favorable en cero y una obstrucción a propagarla. El contraejemplo se refiere a entradas deterministas, sin refutar (Objetivo).

### 24.1. Derivada inicial

Usamos un anillo de período $P\ge2$, torsión $-Pr$, semigrupo directo $\mathcal P_s$ sobre alturas sin reanclar y generador $\mathcal L=\sum_i\nabla_i$, con $\nabla_i F(h)=F(\Phi_i h)-F(h)$. La actualización $\Phi_i$ aumenta $h_i$ en $f_i=1+(h_{i-1}-h_i)^+$, extendida por torsión. Definimos
$$
 X_i=h_i+ri,\quad F_z(h)=P^{-1}\sum_x\mathbf1_{\{X_x\ge z\}},\qquad
 g_i=\nabla_i\mathcal P_s F_z,\qquad C_h(s)=\int_{\mathbb R}\sum_i g_i(s,h,z)^2\,dz.
$$
Tomando $h$ del equilibrio ordinario periódico y $C(s)=\mathbb E C_h(s)$, bastaría
$$
 \int_{2T}^{3T} C(s)\,ds\le C_K T/P
 \qquad(P^{4/3}\ll T\ll P^{3/2})
\tag{UmbralMedio}
$$
pues $T^2/P^3\to0$. El criterio (MascaraLibre) permitiría incluso $o(P^2/T)$ en vez de $O(T/P)$.

Sea $I_i=(X_i,X_i+f_i]$. Al actualizar $i$, $I_i$ se reemplaza por un intervalo disjunto más alto, mientras $I_{i+1}$ se prolonga por arriba con un intervalo $J_i$ de longitud
$$
 d_i=(h_i+f_i-\max(h_i,h_{i+1}))^+\le f_i .
$$
Los demás intervalos no cambian. Así
$$
 C_h(0)=P^{-2}\sum_i f_i,\qquad
 C_h'(0)=-2P^{-2}\sum_i(f_i-|I_i\cap J_i|)\le0 .
\tag{InicioUmbral}
$$
En efecto $g_i(0,h,z)=\mathbf1_{I_i}(z)/P$ y $\partial_s g_i=\nabla_i\sum_j g_j$. Se puede derivar bajo la integral a período fijo. En la expansión por número de marcas, todos los cambios de indicadores quedan en el intervalo desde el mínimo inicial corregido hasta el máximo más $(1+r^+)$ por marca, incluidas las de prueba. La serie de Poisson y sus derivadas convergen en norma integrada en cualquier intervalo temporal acotado. Para el cuadrado se puede tomar una segunda copia independiente. Los momentos del rango estacionario de [multilineas.md](multilineas.md) §1 justifican también la media en $h$. Por estacionariedad de $f_{i+1}$, que aumenta en $d_i$ con la marca de $i$ y pasa a uno con la propia, $\mathbb E d_i=v_P(r)-1$. Resulta
$$
 C(0)=v_P(r)/P,\qquad C'(0)\le-2/P .
$$

### 24.2. Crecimiento posterior con gradientes acotados

**Proposición bajo (CU).** Tomemos un compacto interior y ampliémoslo dentro del intervalo donde rige (CU). Sea $2<p<3$ una potencia disponible allí por [G] (Pol), $\xi=(p+1)/(2p)$ y
$$
 4/3<a<1/\xi,\qquad T=P^a,\qquad B=P^2/T .
$$
Para todo $r=k/P$ del compacto hay entradas enteras deterministas de gradientes uniformemente acotados, con oscilación corregida $O(B)=o(P)$, tales que para $P$ suficientemente grande
$$
 \inf_{2T\le s\le3T} C_h(s)\ge c_K/B,\qquad C_h(0)\le C_K/P .
\tag{PicoUmbral}
$$
Las constantes admiten dependencia en $p,a$. En particular $C_h(s)/C_h(0)$ puede divergir en toda la ventana.

**Control de la matriz.** Fijamos $s$ en esa ventana y $\ell=P/10$. Para la losa completa y para la obtenida al quitarle el tramo inicial de longitud $\ell$, de duración respectiva $w=s,s-\ell$, con probabilidad $1-o(1)$ se tiene simultáneamente
$$
 \max_{i,x}|K_w^r(i,x)-wv(r)|\le C_0 B.
\tag{FondoPico}
$$
En cada caso $K$ usa los relojes de la losa correspondiente. El máximo superior usa (Clon) y [A] (Sand) en cada destino a parámetro $w^{-1/p}$. Para el inferior elegimos por par un levantamiento de desplazamiento $n=wv'(r)+O(P)$ y $v'(r')=n/w$. Existe $r'$ en el compacto ampliado por (CU) ya que $P=o(w)$. El cambio de centrado cuesta $O(P^2/w)$ por (CU). En $r'$ se aplica (Ban) con $P\gg w^\xi$. El déficit salvo el error de acceso tiene norma de orden $q$ a lo sumo $C_q w^{1/p}$ para todo $q$ fijo, por la misma suma de [multilineas.md](multilineas.md) §3 usando la norma $2q$ en lugar de la segunda antes de Hölder. Como $w^{1/p}/B=O(P^{a(1+1/p)-2})$ decrece como una potencia, se puede unir sobre los $P^2$ pares. Las probabilidades son uniformes en $s$ sin tomar intersección sobre tiempos.

**Control local de todas las columnas.** Escribimos $b_i^x=K_s^r(i,x)+ri$ para la máscara sin corregir al inicio, de torsión $+Pr$. Mostramos que con probabilidad al menos $3/4$ para $P$ grande, para cierto $d$ fijo y todos los destinos $x$,
$$
 |K_s^r(i,x)-K_s^r(0,x)|\le 2|i|
 \qquad (d\le |i|\le P/10).
\tag{LadosPico}
$$
En el primer tramo comparamos simultáneamente con dos máscaras estacionarias de la recta a pendientes $r_\pm=r\pm\epsilon$, $0<\epsilon<1/2$ fijo dentro de la ampliación. Las máscaras al final del tramo son $\max(a_i,a_{i+1})$, donde $a$ es una altura de equilibrio ordinario reflejada con pendiente media ascendente $r_\pm$, independiente de los relojes. Se las propaga hacia atrás por las marcas del tramo. Sus incrementos al inicio conservan la misma ley por la identidad de trasposición. En efecto, al actualizar $a_j$ por $1+\max(a_j,a_{j+1})$ se actualizan en la máscara $b_j$ a $1+b_j$ y $b_{j-1}$ a $\max(b_{j-1},1+b_j)$, que es la acción traspuesta. Usamos los relojes del anillo levantados en $[-P/5,3P/5]$ y auxiliares independientes fuera. Por la cadena más rápida, salvo error exponencial, todos los trayectos desde $|i|\le P/10+2$ durante $\ell$ se quedan allí.

En esa región las máscaras estacionarias al final del tramo difieren de sus respectivas rectas, salvo una constante por máscara, en $o_{\mathbb P}(P)$ uniformemente por [F] (EspP) y los momentos de un gradiente. Para cada $x$, la máscara real en el mismo corte difiere de la recta de pendiente ascendente $r$ en $O(B)=o(P)$ salvo constante por (FondoPico). Para un número finito fijo de pendientes $y$ el máximo del premio más $y$ por el desplazamiento desde cada fila del intervalo inicial es $\ell v(y)+o_{\mathbb P}(\ell)$ simultáneamente. Se usa [C] (Gauss) y unión sobre filas, pues por la misma trasposición desde una recta el máximo se obtiene con dos vecinos del proceso reflejado, salvo correcciones acotadas. Comparando en $y$ y $y\pm\delta$ se encierran los desplazamientos por unidad de tiempo de todos los óptimos con máscara a distancia $o_{\mathbb P}(\ell)$ de la recta entre las dos pendientes secantes de $v$ con error $o_{\mathbb P}(1)/\delta$. Se elige $\delta$ pequeño fijo para que los tres intervalos en $r_-,r,r_+$ queden estrictamente separados por (CU).

Por tanto desde $i-1$ el óptimo de la máscara superior termina más a la derecha que el real desde $i$. El óptimo inferior desde $i$ termina más a la izquierda que el real desde $i-1$. Intercambiando al encuentro como en (CompararAnillo) de [nucleo_intervalos.md](nucleo_intervalos.md) §7.4, las máscaras estacionarias al inicio satisfacen
$$
 b_i^--b_{i-1}^-\le b_i^x-b_{i-1}^x\le b_i^+-b_{i-1}^+
$$
simultáneamente para los índices interiores y todos los $x$, con probabilidad $1-o(1)$. La suma telescópica se lee en orden inverso hacia la izquierda. A cada distancia $m\ge d$, las diferencias de las dos máscaras estacionarias respecto del origen se apartan de sus medias en más de $m$ con probabilidad $\le C_q m^{-q(1-2/(p+1))}$ por (EspP) y los dos términos de un sitio. Se suman ambas direcciones y se toma $q$ grande y luego $d$ grande fijo. Esto prueba (LadosPico) sin pagar una unión sobre destinos en esta última estimación.

**Elección de la entrada y costo.** En representantes centrados en cero redondeamos a enteros
$$
 h_i=\left\lfloor-ri-\min(4|i|,(2C_0+2)B)\right\rfloor
$$
y extendemos por torsión. Esto conserva gradientes acotados también a través del corte. Por (FondoPico) ningún máximo puede provenir de la zona truncada. Fuera de ella se tiene $|i|=O(B)<P/10$ y por (LadosPico) pierde todo $|i|\ge d$ frente a cero. Con probabilidad al menos $1/2$, todos los destinos eligen un origen en $S=\{|i|<d\}$ y todos los valores corregidos quedan en $[sv(r)-C_0 B,sv(r)+C_0 B]$. Insertar una marca en el origen elegido eleva el valor de ese destino en al menos uno usando el mismo camino. Integrando en $z$ sobre el intervalo anterior ampliado en uno por arriba y sumando sobre $i\in S$ obtenemos
$$
 \int_{sv(r)-C_0 B}^{sv(r)+C_0 B+1}\sum_{i\in S}g_i(s,h,z)\,dz\ge1/2 .
$$
Cauchy–Schwarz da (PicoUmbral). Falta una estimación que use la frecuencia o la forma de los máximos bajo la ley ordinaria estacionaria. El signo inicial, la acotación de los gradientes y el rango sublineal por sí solos no propagan el orden $1/P$.

## 25. Covarianza a dos tiempos de la innovación de una sola fila

**Resultado parcial bajo (CU).** Se puede trabajar con una corriente de entrada, un reloj de fila y dos predicciones con ese reloj común. En el criterio que sigue el desfase de los tiempos se elige de antemano y puede divergir. En particular para el extremo basta una cota de orden $n^{-1/3}$ sobre una covarianza media por fila, a desfase $n^{2/3}$. Las dos observaciones son de alturas, no de las tasas instantáneas de salida.

### 25.1. La innovación y su signo

Usamos el equilibrio ordinario bilateral en la recta. Fijamos la pendiente $r$ en un compacto interior. Denotamos por $\mathcal F_j$ la información de todos los relojes completos en las filas $\le j$. Para $m\ge0$ definimos
$$
 Z_m(s)=(\mathbb E[\cdot\mid\mathcal F_0]-\mathbb E[\cdot\mid\mathcal F_{-1}])
              (h_m(s)-h_{-1}(s)),\qquad
 R_m(u)=\mathbb E[Z_m(0)Z_m(u)] .
$$
No se elige una constante aleatoria de altura absoluta para hacer estas proyecciones. $Z_m$ es estacionario en tiempo, centrado y de segunda norma finita. Si $A$ es la corriente bilateral de entrada en $-1$ anclada en cero y $N$ el reloj en cero, ponemos
$$
 U_N A(s)=\sup_{w\in N,\ w\le s}\big\{A(w)+1+N(w,s]\big\},\quad
 B_m(s;A,N)=\mathbb E_{1,\ldots,m}
    [(U_{N_m}\cdots U_{N_1}U_N A)(s)-A(s)] .
$$
Para $m=0$ sólo se aplica $U_N$. Por [A] (Cola) y [prediccion_fila.md](prediccion_fila.md) §2, $Z_m(s)= B_m(s;A,N)-\mathbb E_N B_m(s;A,N)$. En particular
$$
 \boxed{\displaystyle
 R_m(u)=\mathbb E_A\operatorname{Cov}_N(B_m(0;A,N),B_m(u;A,N))\ge0 .}
\tag{UnaFila}
$$
El promedio en las filas ocultas precede al producto. En la covarianza se fija $A$ y se varía el reloj $N$ independiente, incluyendo su pasado. La desigualdad se sigue de que ambas funciones son crecientes por adición de marcas a $N$. Cada trayectoria disponible sigue disponible sin pérdida y cada operador posterior preserva el orden de las alturas sin reanclar.

Explicitamos la asociación que se usará también con varias filas. En celdas disjuntas de tiempo y fila se condiciona en los conteos. Al aumentar un conteo se pueden conservar las posiciones anteriores y agregar una posición uniforme. Las esperanzas condicionales de funciones crecientes son por tanto crecientes en los conteos. La covarianza de estas proyecciones es no negativa por independencia, aplicando en cada coordenada la identidad con dos copias y después inducción. Se agotan los tiempos y se refinan las celdas en una sucesión creciente de sigma-álgebras. Las proyecciones convergen en segunda norma. Este argumento sirve dadas las filas anteriores por independencia. Para alturas bilaterales los supremos definen funciones monótonas en sentido extendido y finitas casi seguramente. Los momentos de los gradientes justifican las segundas normas para cada distancia fija.

### 25.2. Dos identidades de proyección

Fijemos $n\ge1$, $s\in\mathbb R$ y usemos $Y(u)=h_n(s+u)-h_0(0)$, admitiendo cualquier centrado determinista en cada instante. Para $0\le j\le n$ sea $Y_j(u)=\mathbb E[Y(u)\mid\mathcal F_j]$. Entonces
$$
 \boxed{\displaystyle
 \mathbb E\operatorname{Cov}(Y(0),Y(u)\mid\mathcal F_j)
   =\sum_{m=0}^{n-j-1}R_m(u).}
\tag{Filas}
$$
En efecto se descompone por las diferencias de proyección en las filas $i=j+1,\ldots,n$. Se puede sustituir el ancla en cada diferencia por $h_{i-1}(s+u)$ porque el cambio de ancla es $\mathcal F_{i-1}$-medible. Las diferencias tienen así la ley conjunta en los dos tiempos de $Z_{n-i}$ por traslación. Los productos cruzados de filas distintas se anulan por ortogonalidad. $Y$ es de segunda norma finita por suma espacial, compensación y los momentos locales de [A], [G].

También se tiene para la corriente $J_0(0,u]=h_0(u)-h_0(0)$, $u\ge0$,
$$
 \boxed{\displaystyle
 \operatorname{Var}J_0(0,u]=2\sum_{m\ge0}\big(R_m(0)-R_m(u)\big).}
\tag{RestaFilas}
$$
Ahora se revelan las filas hasta cero desde $-\infty$. En la diferencia de proyecciones de la fila $-m$ se resta la corriente de $-m-1$, medible en la información anterior. El sumando de varianza es entonces $\mathbb E|Z_m(u)-Z_m(0)|^2$. La sigma-álgebra de cola es trivial por independencia de los relojes de filas y la corriente es función de ellos por la construcción de [A]. Esto prueba la igualdad por convergencia de martingalas inversas. Cada sumando es no negativo y no se separan las dos series.

Para $m\ge1$, (Comp) de [prediccion_fila.md](prediccion_fila.md) da en segunda norma
$$
 Z_m(u)-Z_m(0)=\int_0^u
  (\mathbb E[\cdot\mid\mathcal F_0]-\mathbb E[\cdot\mid\mathcal F_{-1}])
  f(\eta_m(z-))\,dz .
$$
La fila $m$ está aún oculta en las dos proyecciones. Por tanto, para $M\ge1$,
$$
 2\sum_{m\ge M}(R_m(0)-R_m(u))
 \le u^2\operatorname{Var}\mathbb E[f(\eta_0(0))\mid\mathcal F_{-M}].
\tag{ColaFilas}
$$
Se usa Cauchy–Schwarz temporal y después la misma ortogonalidad por filas. La fila $m=0$ observada incluye un ruido de conteo y no está comprendida en esta derivación.

### 25.3. Un desfase elegido, sin la diagonal temporal

**Teorema.** Bajo (CU), para $2<p\le3$, $\xi=(p+1)/(2p)$, son equivalentes localmente en la pendiente la potencia $p$ de presión y la estimación
$$
 \boxed{\displaystyle
 \frac1N\sum_{N\le m<2N}R_m(N^\xi)\le C_K N^{2/p-1}
 \quad (N\ge1\text{ diádico}).}
\tag{Desfase}
$$
Incluso se puede elegir, para cada $N,r$, cualquier $u\in[0,C_*N^\xi]$ en vez de $N^\xi$, con $C_*$ fijo. La suficiencia vale para el ínfimo de la media en esos desfases. En el caso cúbico también basta
$$
 \frac1N\sum_{N\le m<2N}R_m(u)\le C_K u^{-1/2}
\tag{LejosFila}
$$
para algún $u\in[N^{2/3},2N^{2/3}]$. La equivalencia con (Objetivo) se completa como en §18.6.

**Necesidad.** Por Cauchy–Schwarz $R_m(u)\le R_m(0)$. Aplicamos (Filas) con $n=2N$, $j=0$, $s=n/v'(r)$ y desfase cero. Tras condicionar en $\mathcal F_0$ la varianza se acota en media por
$$
 \mathbb E|h_n(s)-h_0(0)+rn-sv(r)|^2\le C_K s^{2/p}.
$$
Para esta cota, el déficit usa el puente característico de [F] (Pu) a la potencia disponible y el cono, exactamente como en §21.2. Para el exceso, escribimos $U=s^{1/p}$, $R=s^\xi$ y comparamos las rectas a $r\pm U/R$ por [A] (Sand). El precio de un origen $i$ se acota por el exceso común de esas rectas más $CU+h_i(0)-h_0(0)+ri-(U/R)|i|$. En la corona $2^k R<|i|\le2^{k+1}R$ la oscilación de la entrada tiene norma $q$ a lo sumo $C_q 2^{2k/(p+1)}U$ por [F] (EspP) y subdivisión diádica. Tras descontar $2^k U$ las segundas normas de las partes positivas se suman por Markov y Hölder con $q$ suficientemente grande. El interior se controla directamente por (EspP). Esto demuestra la necesidad.

**Suficiencia.** Trabajamos en el fallo de la potencia con los parámetros de §23 en la recta, $r=\rho$, $v=v(r)$ y $c=v'(r)$. Sea $T=\tau t$ y sea $n_*$ el desplazamiento de la excursión (3) de [auditoria_vacio.md](auditoria_vacio.md) §3. Usamos $n=n_*+1$ para que el puente alto parta de la fila **uno** al tiempo cero y sea independiente de $\mathcal F_0$. Ponemos
$$
 Y(u)=h_n(T+u)-h_0(0)+rn-(T+u)v,\qquad
 F(u)=\min(3zH/4,\max(zH/2,Y(u))),
$$
con $z,\pi>0$ de la excursión. Por estacionariedad $\mathbb E Y(u)=0$. Sobre el puente alto,
$$
 Y(0)\ge zH+h_1(0)-h_0(0)+r .
$$
Por los momentos de un solo gradiente, el último término con su corrección es menor que $-zH/4$ con probabilidad $o(1)$. No se requiere independencia entre el puente y ese término. Por otro lado $\mathbb P(Y(0)\le zH/2)\ge d_*>0$. Para verlo, el déficit en acceso desde cero a desplazamiento $n=cT+O(R)$ tiene segunda norma $O(H)$ por (2) de la misma nota o por (PuBi). La falta de acceso cuesta $o(H)$ en primera media usando el camino vertical desde $n$ y la independencia del perfil inicial, como en §13.1. Se usa ahora la media cero y Cauchy–Schwarz en el evento bajo.

Sean $p_+,p_-$ las probabilidades condicionales en $\mathcal F_0$ de alcanzar los extremos alto y bajo de $F(0)$. Se tiene $\mathbb E(\pi-p_+)^+=o(1)$ y $\mathbb E p_-\ge d_*$. Por dos copias condicionales,
$$
 \mathbb E\operatorname{Var}(F(0)\mid\mathcal F_0)
 \ge(zH/4)^2\mathbb E p_+p_-\ge c_1 H^2 .
\tag{InicioFilas}
$$

**Estabilidad en el desfase.** Bastan primeras normas. Para $0<\theta<1$ fijo y $0\le u\le\epsilon R$ comparamos las dos alturas con la misma altura posterior en $(n+\lfloor c\theta t\rfloor,T+\theta t)$. Restamos en cada comparación el valor medio del incremento. Los dos incrementos centrados tienen media cero y primera norma igual al doble de la media del déficit. Las duraciones son $\theta t$ y $\theta t-u$, ambas entre $\theta t/2$ y $\theta t$ eventualmente. Los errores de desplazamiento son a lo sumo $1+u$. Por [F] (Pu), (ParPu) con los parámetros de [multilineas.md](multilineas.md) §3 en el récord, o ajustando la pendiente para igualar la velocidad de cada puente por (CU), se obtiene
$$
 \sup_{0\le u\le\epsilon R}\mathbb E|Y(u)-Y(0)|
 \le C(\theta^{1/p}+\epsilon^2/\theta)H+o(H).
\tag{TiempoFilas}
$$
En detalle, para $w$ en ese rango temporal el costo en la pendiente ajustada es $C H(w/t)^{1/p}$ y el recentrado cuesta $C(1+u)^2/w$. La perturbación $O_\theta(R/t)$ cabe en el margen del récord al avanzar su índice, y el error por falta de acceso se paga como antes. Las constantes que multiplican los dos términos son independientes de $\theta,\epsilon$. Fijamos primero $\theta$ pequeño, después $\epsilon$ pequeño y finalmente avanzamos el récord. Como $F$ es una función de Lipschitz uno con oscilación $zH/4$, (InicioFilas) da uniformemente para esos $u$
$$
 \mathbb E\operatorname{Cov}(F(0),F(u)\mid\mathcal F_0)\ge c_1H^2/2 .
\tag{CruzFilas}
$$
Se resta la varianza de (InicioFilas) y se usa el producto de la oscilación y la primera norma de la diferencia.

**Retirar las últimas filas y los recortes.** Tomamos $L=\lfloor\alpha t\rfloor$ con $\alpha>0$ pequeño fijo, $L<n$. Condicionando en $\mathcal F_{n-L}$ ya se conoce la altura de la fila $n-L$ al tiempo $T+u-L/c$ relativa al ancla $h_0(0)$. La diferencia centrada entre esa altura y la del destino tiene primera norma $\le C\alpha^{1/p}H+o(H)$ por el mismo argumento de puente a velocidad $c$. Recortando el predictor obtenido con esa altura y usando el rango de $F$, resulta
$$
 \mathbb E\operatorname{Var}(F(u)\mid\mathcal F_{n-L})\le C\alpha^{1/p}H^2+o(H^2).
$$
Por Cauchy–Schwarz podemos quitar la covarianza de esas últimas $L$ filas de (CruzFilas) reteniendo al menos $c_1H^2/4$.

En cada diferencia de proyección restante el producto cruzado medio para $F$ es a lo sumo el de $Y$. En efecto, dadas las filas anteriores, se promedian primero las posteriores. Las dos predicciones de $F$ y las dos de $Y-F$ son funciones crecientes de las marcas de la fila que se revela. Esto usa que tanto el recorte como el residuo son no decrecientes, y que el ancla común pertenece a las filas ya reveladas. Se aplica la asociación de §25.1 a los tres términos adicionales, antes de promediar en las filas anteriores. Por (Filas) queda
$$
 \inf_{0\le u\le\epsilon R}
 \sum_{L\le m<n} R_m(u)\ge c_2 H^2 .
\tag{MuchoDesfase}
$$
La argumentación da algo más fuerte que este ínfimo. En cada fila podemos tomar su propio desfase $u_i$ con $0\le u_i\le\epsilon R$ si se usan a lo sumo $D$ valores distintos, para cualquier $D$ fijo, achicando $\epsilon$ según $D$. En efecto, para las diferencias de proyección de $F(u_i)-F(0)$ en ese grupo de filas, la suma de cuadrados en media es a lo sumo $\mathbb E|F(u_i)-F(0)|^2$, por ortogonalidad. Se suma en los grupos y se usa (TiempoFilas) y la oscilación del recorte para hacer ese costo tan pequeño frente a $H^2$ como se desee. La suma de cuadrados para $F(0)$ es $O(H^2)$. Esto controla por Cauchy–Schwarz el cambio en la suma de productos. Se fija $\alpha$ primero a desfase cero.

Cubrimos $[L,n)$ por los bloques diádicos $[N,2N)$ que lo tocan. Son un número acotado y $N\asymp t$. Al ser $t^\xi/R=(t/H^p)^{1/(2p)}\to0$, cada desfase hasta $C_*N^\xi$ cabe en el margen. Podemos tomar en cada bloque su propio desfase y ampliar la suma a esos bloques completos por (UnaFila). La cota postulada daría $O(t^{2/p})=o(H^2)$, contradicción. Esto prueba el teorema.

### 25.4. El área de una sola marca a través del tándem

Insertamos una marca en la fila cero al tiempo cero. La entrada $A$ en $-1$ y las demás marcas quedan intactas. Escribimos
$$
 D_m(s)=h_m^{\rm ins}(s)-h_m(s),\qquad
 \mathcal B=\mathcal F_{-1}\vee\sigma(N_0|_{(-\infty,0)}),\qquad
 g_m(s)=\mathbb E[D_m(s)\mid\mathcal B],\qquad
 L_m=\int_0^\infty g_m(s)\,ds .
$$
Se usa cero para $s<0$. Las filas posteriores están ocultas **incluso antes de cero**. $L_m$ es la media condicional del área vertical producida en la fila $m$. La ley de partida es ordinaria. Se agrega la marca de prueba sin condicionar en su transmisión.

**Identidad sin (CU) si se dispone de los segundos momentos locales y de la construcción de §25.1.** Para $u\ge0$,
$$
 \boxed{\displaystyle
 R_m(u)=\int_0^\infty\mathbb E[g_m(s)g_m(s+u)]\,ds,\qquad
 2\int_0^\infty R_m(u)\,du=\mathbb E L_m^2 .}
\tag{AreaFila}
$$
La segunda igualdad se entiende inicialmente en $[0,\infty]$. Para la primera se proyectan las dos alturas de §25.1 sobre la historia progresiva de $N_0$ con la entrada completa conocida. El integrando del conteo compensado en tiempo $w$ es la diferencia de la predicción al insertar una marca en $w$, promediando sobre el reloj posterior de esa fila y sobre las otras filas ocultas. Para justificarlo basta la identidad de inserción de Poisson con una prueba predecible simple. En el producto de la prueba con la altura, el término de conteo agrega la marca sin cambiar la prueba y la compensación resta la altura sin inserción. Las integrales compensadas generan todas las variables centradas dado el exterior conocido. En efecto en ventanas finitas los productos de exponenciales de conteos de intervalos disjuntos con exponentes negativos son totales por unicidad de series de potencias, y sus martingalas condicionales se obtienen multiplicando por la transformada de los conteos futuros. Tienen esa representación por la regla de salto y la deriva entre marcas. Se pasa al cierre en segunda norma, agotando el pasado e incluyendo multiplicadores acotados de la entrada. La identificación por inserción se mantiene en ventanas acotadas pues la variación de una altura está entre cero y la ganancia en el sitio insertado. Esto último se sigue por la contracción del máximo.

Por causalidad sólo aportan a la covarianza los $w$ anteriores a la primera observación, tomada en cero. Por traslación los dos integrandos tienen la ley conjunta de $g_m(-w),g_m(u-w)$. La isometría prueba la fórmula. La segunda se deduce por Tonelli y simetría de las dos variables de integración.

**Teorema bajo (CU).** Con los parámetros de (Desfase) la potencia $p$ de presión equivale a
$$
 \boxed{\displaystyle
 \frac1n\sum_{m=0}^{n-1}\mathbb E L_m^2\le C_K n^{(5-p)/(2p)}\qquad(n\ge1).}
\tag{AreaTandem}
$$
En particular se busca $n^{1/3}$ para el segundo momento medio. En el fallo resulta para constantes $0<a<b$ y $c_3>0$
$$
 \frac1t\sum_{at\le m<bt}\mathbb E L_m^2
 \ \ge\ c_3 H^2 R/t .
\tag{AreaGrande}
$$
La suficiencia y este minorante son inmediatos integrando (MuchoDesfase) hasta $\epsilon R$ y usando (AreaFila), pues $H^2 R/t=H^{5/2}/\sqrt t$ y $H/t^{1/p}\to\infty$.

**Necesidad.** Bajo la potencia disponible ponemos $R_n=n^\xi$, $B_n=n^{1/p}$. Afirmamos que para todo $q$ fijo, $u\ge0$,
$$
 0\le\sum_{m<n,\ m\ge0}R_m(u)\le C_{q,K} B_n^2(1+u/R_n)^{-q}.
\tag{DosTubos}
$$
En (Filas) usamos $j=0$ y destinos a tiempos $w=0,u$ en la fila $n$. En cada altura restamos la altura en cero a tiempo $w-n/c$ y centramos por la media del incremento. Esta operación sólo cambia una variable conocida en $\mathcal F_0$. Denotamos el resultado por $Y_w$. La prueba de necesidad de §25.3 da $\|Y_w\|_l\le C_l B_n$ para todo orden fijo $l$, de modo que basta tratar $u\ge D_0 R_n$.

Para cada destino conservamos solamente los relojes de las filas $1,\ldots,n$ en el conjunto determinista
$$
 \{(i,z):z\le w,\ |n-i-c(w-z)|\le cu/4\}.
$$
Los dos conjuntos son disjuntos. Completamos el resto de los relojes de esas filas con dos ambientes nuevos independientes entre sí y de los relojes originales, uno por destino. Dejamos intacta $\mathcal F_0$. Resultan variables $Y'_w$ de las mismas leyes marginales y condicionalmente independientes dada $\mathcal F_0$.

Para verificar la probabilidad de cambio miramos hacia atrás una duración $S=2n/c+u/2$. Por [G] (TubM) en el régimen de potencia, salvo un costo $C_l(u/S^\xi)^{-l}$, los óptimos de cada uno de los dos ambientes comparados para el mismo destino se mantienen a distancia a lo sumo $cu/8$ de la característica. Para $u\ge D_0 R_n$ con $D_0$ grande esta es una aplicación con radio al menos una unidad de la escala de (TubM). Recordemos el paso desde (OriM). A nivel diádico $j$ del intervalo de duración $S$ se admiten desviaciones $\delta_j=\gamma u\,2^{-j/4}$ con suma menor que $cu/16$. En cada celda se cubre la ventana de llegada de ancho $O(u)$ con $O(2^{j/4})$ puntos separados a lo sumo $\delta_j/4$, incluyendo dos extremos exteriores. La monotonía de los orígenes y (OriM), cuya justificación por coronas se dio en §22.2, dan un error por nivel a lo sumo $C_l 2^{5j/4}((u/S^\xi)2^{j(\xi-1/4)})^{-l}$. Se suma hasta duraciones entre uno y dos, se encadenan los nodos con una celda por nivel y se usa monotonía del camino entre los últimos nodos. La ley de entrada en cada celda es la ordinaria por estacionariedad, también en la copia completada.

En el éxito el origen en el corte anterior a distancia $S$ está estrictamente a la izquierda de cero. Por tanto el camino pasa de la fila cero a la uno. Desde ese paso todas sus marcas están conservadas y el valor de la altura en cero que alimenta ese paso es común. Usando el camino óptimo de cada ambiente en el otro se tiene igualdad de las dos alturas de salida. Además $u/S^\xi\ge c_4(u/R_n)^{1-\xi}$ en el rango considerado, separando $u\le n$ y $u>n$. Se puede elegir $l$ arbitrariamente grande. Por Hölder y los cuartos momentos de $Y_w,Y'_w$, se obtiene
$$
 \|Y_w-Y'_w\|_2\le C_q B_n (u/R_n)^{-q}.
$$
Al restar la covarianza condicional media de las copias, que es cero, y aplicar Cauchy–Schwarz se prueba (DosTubos). Integrando en $u$ con $q>1$ y dividiendo por $n$ se obtiene (AreaTandem), pues $2/p+\xi-1=(5-p)/(2p)$.

## 26. Una duración sin amplitudes con entrada temporal conocida

Se mantiene la notación de §25. Siempre se fija la entrada completa en $-1$ y el pasado estricto de la fila cero. Es otra proyección que la de [descendientes.md](descendientes.md) §1, donde se conoce la configuración de todas las filas en un solo instante. Para un vector de variables aleatorias indexado por $m\ge0$ se escribe
$$
 \|X\|_{[n]}^2=\sum_{m=0}^{n-1}\mathbb E X_m^2,\qquad
 \mathcal E_n=\|L\|_{[n]} .
$$
La altura del directo cambia al insertar la marca en $(0,0)$. En ese proceso **posterior** se consideran los descendientes del sitio cero en $0+$ con el desempate a favor del predecesor, exactamente como en §20. Sea $P_m$ la esperanza condicional en $\mathcal B$ de la duración total que tienen esos descendientes en la fila $m$, hasta tiempo infinito.

**Proposición bajo (CU).** Localmente en la pendiente, con constantes independientes de $n$,
$$
 \boxed{\displaystyle
 C_K^{-1}\mathcal E_n\le \|P\|_{[n]}\le C_K\mathcal E_n .}
\tag{DuracionFila}
$$
Por tanto para el extremo cúbico basta y es necesario que $\sum_{m<n}\mathbb E P_m^2\le C_K n^{4/3}$. La duración puede obtenerse sin calcular premios óptimos lejanos. En las filas del proceso con la inserción se define $\tau_j(a)$ como la primera marca estrictamente posterior a $a$ en que la altura de la fila anterior es al menos la propia antes de actualizar. Con $A_0=0$, $B_0=\tau_0(0)$ y $A_j=\tau_j(A_{j-1})$, $B_j=\tau_j(B_{j-1})$, vale
$$
 P_m=\mathbb E[B_m-A_m\mid\mathcal B] .
\tag{DosEsperas}
$$
En efecto la marca insertada sólo fija la configuración de partida. A partir de ella se sigue el mismo argumento de los cortes de [descendientes.md](descendientes.md) §1. Las marcas de $\tau_j$ son las de reinicio en uno de [A] (Lind), incluidos los empates. La perturbación de la altura está entre cero y la ganancia inicial $f(\eta_0)$, de modo que las velocidades de las corrientes en cada fila no cambian. Son mayores que uno, lo que garantiza todas las esperas finitas. En el lado derecho la esperanza abarca desde el principio las historias de las filas $1,\ldots,m$.

### 26.1. Afinidad en la filtración por filas

Denotemos por $\mathcal B_j(a)$ la información de las filas anteriores a $j$ y la historia de $j$ estrictamente antes de $a$. Así $\mathcal B=\mathcal B_0(0)$. Para $m\ge0$, $s>0$, sea $b_j(a;s,m)=H_{a,s}(j,m)$ con $-\infty$ sin acceso. Para $\theta>0$ fijo definimos
$$
 Z_m(s)=\exp\{\theta(h_0(0)+b_0(0;s,m)-h_m(s))\},\qquad
 W_m=\mathbb E\left[\int_0^\infty Z_m(s)\,ds\ \middle|\ \mathcal B\right].
$$
Aquí $Z_m(s)$ designa un peso distinto de la innovación de §25. Siempre usamos cero para la exponencial de $-\infty$. Por optimalidad $Z_m\le1$. Entonces
$$
 \boxed{\displaystyle \|W\|_{[n]}\le C_\theta\mathcal E_n .}
\tag{AfinFila}
$$
El supuesto (CU) da finitud de las áreas por §25.4 con cualquier potencia disponible. Además $\mathcal E_n\ge1$ porque hasta la siguiente marca propia en la fila cero se conserva al menos una unidad y esa espera tiene media uno dada $\mathcal B$.

**Prueba.** Primero truncamos todas las integrales a un horizonte $S<\infty$, denotando por $W^S$ el vector resultante. Para $T>0$ fijo y $0\le j\le m$ ponemos
$$
 X_j=e^{\theta H_{0,T}(0,j)},\qquad
 B_{jm}=\mathbb E\left[\int_T^S
 \min(1,e^{\theta(h_0(0)+b_j(T;s,m)-h_m(s))})\,ds
 \ \middle|\ \mathcal B_j(T)\right],
$$
con integral nula si $S\le T$. Son $\mathcal B_j(T)$-medibles y $X_j$ es independiente de $\mathcal B$. Se tiene
$$
 X_j B_{jm}\le W_{m-j}^{S}\circ\Theta_{j,T},\qquad
 W_m^{S}\le a_m+\sum_{j=0}^m\mathbb E[X_j B_{jm}\mid\mathcal B],
\tag{CorteFila}
$$
donde $\Theta_{j,T}$ traslada el origen a $(j,T)$ y $a_m=\mathbb E[\int_0^{S\wedge T}Z_m(s)\,ds\mid\mathcal B]$. En la primera usamos $h_j(T)\ge h_0(0)+H_{0,T}(0,j)$ en acceso, que deja inactivo el recorte. En la segunda se corta cada camino en tiempo $T$. Por el cono de Poisson $\|a\|_{[n]}^2\le T^2\sum_{m\ge0}\mathbb P(\operatorname{Pois}(T)\ge m)<\infty$.

Para $0\le V\le D$ función de los relojes de $0,\ldots,j$ en $(0,T]$ se tiene
$$
 \left\|\left(\operatorname{Cov}(V,B_{jm}\mid\mathcal B)\right)_{m\ge j}\right\|_{[n]}
 \le D\theta (j+1)T\mathcal E_n ,
\tag{DenFila}
$$
extendiendo por cero a $m<j$. Revelamos en orden de filas y en cada fila en orden temporal, desde $\mathcal B$ hasta $\mathcal B_j(T)$. Para cada fila intermedia completa se usan las martingalas en toda la recta temporal, agotándola como en (AreaFila). El integrando del predictor de $V$ se anula fuera del rectángulo indicado y allí tiene módulo a lo sumo $D$. Para el otro predictor se puede usar directamente la integral que define $B_{jm}$ antes de condicionar, por torre. La inserción en $(k,w)$ del rectángulo no cambia $h_0(0)$ ni la semilla posterior a $T$ si se anclan las alturas en la fila $-1$. Sólo aumenta $h_m(s)$. La variación en módulo de la integral es a lo sumo $\theta$ por el área creada por esa marca. Al predecirla dada $\mathcal B_k(w)$ queda a lo sumo $\theta L_{m-k}\circ\Theta_{k,w}$. Se obtiene (DenFila) por isometría polarizada condicional, Jensen, Minkowski y traslación en cada $(k,w)$. El orden de revelación es esencial para que aparezca precisamente $L$.

Para concluir usamos [afinidad.md](afinidad.md) §§1–3 y la cuenta de §15.3. Elegimos $T$ de modo que $\sum_{j\ge0}\mathbb E X_j/\|X_j\|_2<1/4$. Para $j$ grande la segunda norma vectorial del sumando de (CorteFila) es a lo sumo $\mathbb P(\operatorname{Pois}(T)\ge j)^{1/2}\|W^S\|_{[n]}$, por Cauchy–Schwarz condicional en el acceso. Fijamos $J$ de modo que la suma de esos coeficientes para $j>J$ sea menor que $1/8$. Para $j\le J$, $V=X_j\wedge D$, usamos (DenFila) con $V^2$ y $V$ en sucesión. En detalle,
$$
 \|V\|_2^2\|(\mathbb E[B_{jm}\mid\mathcal B])_{m\ge j}\|_{[n]}
 \le \|V\|_2\|W^S\|_{[n]}+C_{D,T,j,\theta}\mathcal E_n ,
$$
pues $V^2 B_{jm}\le V(W_{m-j}^S\circ\Theta_{j,T})$. Así el coeficiente de $\|W^S\|_{[n]}$ en la estimación del sumando $j$ es a lo sumo $\mathbb E V/\|V\|_2+\sqrt{\mathbb P(X_j>D)}$, con resto $C_{D,T,j,\theta}\mathcal E_n$. Se toma $D$ grande fijo para que estos coeficientes sumen menos de $1/2$. Queda una contracción uniforme en $S,n$ y por convergencia monótona se obtiene (AfinFila).

### 26.2. El camino que espera la primera marca y los eventos raros

Sea $\sigma$ la primera marca estrictamente positiva de la fila cero en el ambiente **sin** inserción. Escribamos
$$
 b_0=b_0(0;s,m),\qquad
 a_0=\begin{cases}1+b_0(\sigma;s,m)&\sigma\le s,\\-\infty&\sigma>s,\end{cases}
 \qquad \bar Z_m(s)=e^{\theta(h_{-1}(0)+a_0-h_m(s))}.
$$
El valor $a_0$ es el mejor premio al exigir entrar en cero desde la izquierda en una marca posterior al inicio, sin cobrar durante la espera. Se puede tomar la primera, pues una entrada anterior permite seguir en cero hasta cualquier otra propuesta. Es un camino admisible usando la altura al tiempo cero en $-1$, de modo que $\bar Z_m\le1$.

Si $E$ es un evento de probabilidad $\le e_*$ de los relojes en las filas $0,\ldots,M$ entre cero y $T$, donde $T\ge1$, entonces
$$
 \left\|\left(\mathbb E\left[\int_T^\infty
   \bar Z_m(s)\mathbf1_E\,ds\ \middle|\ \mathcal B\right]\right)_m\right\|_{[n]}
 \le C_\theta(1+T+M)^3\sqrt {e_*}\,\mathcal E_n .
\tag{RaroFila}
$$
El evento es común a los destinos. Se admite el caso $E$ seguro y $M=0$. Sumando también el costo de $s<1$ por el cono se obtiene
$$
 \left\|\left(\mathbb E\left[\int_0^\infty\bar Z_m(s)\,ds\mid\mathcal B\right]\right)_m\right\|_{[n]}
 \le C_\theta\mathcal E_n .
\tag{EsperaFila}
$$

**Prueba del corte en $T$.** Consideremos primero $\sigma\le T$. Sea $X_j^*$ el premio exponenciado de la primera entrada y el tramo hasta $(j,T)$, con valor cero si falta acceso o si $\sigma>T$. Es medible en $\mathcal B_j(T)$. Para un horizonte finito $S>T$, la integral de $\bar Z_m$ en esta parte está dominada por la suma en $0\le j\le m$ de
$$
 C_{jm}=\int_T^S \min(1,X_j^* e^{\theta(h_{-1}(0)+b_j(T;s,m)-h_m(s))})\,ds .
$$
Cada término es una contribución de caminos admisibles, por lo que el recorte es inactivo. Por el mismo motivo
$$
 \mathbb E[C_{jm}\mid\mathcal B_j(T)]\le
 \mathbf1_{\{X_j^*>0\}}\big(W_{m-j}\circ\Theta_{j,T}\big).
$$
Al predecir $\mathbf1_E C_{jm}$ desde $\mathcal B$, primero se separa en $\mathcal B_j(T)$ el producto de medias. La parte de ese producto, por Cauchy–Schwarz dada $\mathcal B$, tiene norma vectorial a lo sumo
$$
 \min(\sqrt {e_*},\sqrt{\mathbb P(\operatorname{Pois}(T)\ge j)})\,\|W\|_{[n]} .
$$
En efecto $\mathbb E[\mathbf1_E\mid\mathcal B_j(T)]$ está en $[0,1]$, su media dada $\mathcal B$ es $\mathbb P(E)$, y el acceso exige la cadena de $j$ avances.

Si $j<M$ queda la covarianza condicional en $\mathcal B_j(T)$, que no se podría omitir por independencia. Revelamos hasta $\mathcal B_M(T)$ por filas. El predictor de $\mathbf1_E$ sólo salta por las filas $j<k\le M$ en $(0,T]$. La suma integrada de los cuadrados de sus integrandos, en esperanza dada $\mathcal B$, es a lo sumo $e_*$ por la isometría. En la misma zona, la inserción deja fijos $X_j^*$ y $b_j(T;s,m)$, de modo que el predictor de $C_{jm}$ tiene integrando de módulo a lo sumo $\theta L_{m-k}\circ\Theta_{k,w}$ para $k\le m$, y cero para $k>m$. Aplicando Cauchy–Schwarz en la covarianza integrada, incluyendo la esperanza dada $\mathcal B$, se obtiene en norma vectorial a lo sumo
$$
 \sqrt {e_*}\,\theta\sqrt{MT}\,\mathcal E_n .
$$
Para $j\ge M$ no hay tal covarianza. Para sumar el primer costo sobre $j$ sin una pérdida logarítmica en $e_*$, obsérvese que para $j>M$ la cadena de acceso incluye los avances por las filas $M+1,\ldots,j$, independientes de $E$. Se puede usar entonces el factor $\sqrt{e_*\,\mathbb P(\operatorname{Pois}(T)\ge j-M)}$ en el producto de medias. Su suma es $O((1+T)\sqrt {e_*})$ por la cola de Poisson. Esto demuestra (RaroFila) en la parte considerada.

**Entrada posterior a $T$.** Separamos ahora $T+l-1<\sigma\le T+l$ para $l=1,2,\ldots$. Para $s\ge T+l$ repetimos la prueba anterior con duración $T+l$ y evento $E\cap\{\sigma>T+l-1\}$ de probabilidad a lo sumo $e_*e^{-(l-1)}$ por incrementos independientes posteriores a $T$. Para $\sigma\le s<T+l$, $\bar Z_m(s)$ está acotado por uno y requiere acceso desde cero a $m$ en tiempo a lo sumo uno después de entrar. La cadena en las filas $1,\ldots,m$ después de $T+l-1$ es independiente de $E$, de la espera inicial hasta $T+l-1$ y de $\mathcal B$. El costo en norma de esta parte de longitud a lo sumo uno es $O(e_*e^{-(l-1)})$ por suma de las colas de $\operatorname{Pois}(1)$. Se suma en $l$ y se pasa a $S$ infinito. Esto demuestra las dos estimaciones.

### 26.3. Costo de exigir la entrada en la fila cero

Sea $c=v'(r)$. Elegimos $y=r+d_0$ en el compacto ampliado con $d_0>0$ fijo y $\delta>0$ pequeño fijo. En $m\le(c+\delta)s$ y para $s$ grande, si $b_0$ es finito, salvo error exponencial en $s$ se tiene
$$
 a_0>-\infty,\qquad b_0-a_0\le (a_1^+-a_0^+)^+ ,
\tag{CompararFila}
$$
donde $a^+$ es el perfil reflejado obtenido desde la recta $yj$ por los relojes de las filas no negativas durante $s$, en orden temporal inverso.

En efecto con suplemento terminal $b_j^+(s)=\max(yj,y(j+1))$, el valor desde cero con inicio libre en cero es $\max(a_0^+,a_1^+)$. El valor exigiendo la primera entrada por una marca en cero es $a_0^+$ si hubo alguna marca en cero. Esto último resulta al leer la última actualización reflejada de $a_0$ en el orden inverso, es decir la primera marca original. El caso sin marcas tiene probabilidad $e^{-s}$. Por [C] (Gauss) en $y$ y $r$ para el perfil reflejado en cero, el camino que exige la entrada para la pendiente $y$ acaba en una fila $k>m$ salvo error exponencial. En detalle, la comparación con $r$ da $d_0 k\ge s(v(y)-v(r)-2\epsilon)-O(1)$, usando que la diferencia entre los suplementos es $d_0 k+O(1)$. Se eligen $\delta,\epsilon$ en ese orden por la cota inferior de (CU). El camino empieza esperando en $-1$ sin cobrar, luego entra en cero y debe encontrar al óptimo libre hacia $m$. El intercambio al encuentro conserva la exigencia de entrada y prueba (CompararFila).

Para cada entero $l\ge1$ consideremos el defecto
$$
 D_l(s,m)=\{b_0>-\infty,\ a_0=-\infty\text{ o } b_0-a_0\ge l\},
$$
entendiendo en todo caso que se exige $b_0$ finito. Se tiene para constantes $c_5>0$ independientes de $\theta$
$$
 \left\|\left(
 \mathbb E\left[\int_{\{s:\ m\le(c+\delta)s,\ s\ge l^4\}}
       \bar Z_m(s)\mathbf1_{D_l(s,m)}\,ds\ \middle|\ \mathcal B\right]
 \right)_m\right\|_{[n]}
 \le C_\theta e^{-c_5 l}\mathcal E_n .
\tag{GradFila}
$$

Se usa el encaje de §20.3 con [palm_unidades.md](palm_unidades.md) §2 (Orden) en las dos filas reflejadas $0,1$. Se comienza con la recta $y+d_1$ a duración $l$, con $d_1>0$ fijo pequeño. Se pasa por $s_j=L_*^j l$ a pendientes $y+d_1\vartheta^j$, $0<\vartheta<1/2$ pequeña, $L_*$ grande con $L_*\vartheta^4\ge2$ y $\log(1/\vartheta)/\log L_*<1/100$. Se termina con la recta $y$ a duración $s$ desde el mayor $s_j\le s$. Todos los horizontes reflejados acaban en el tiempo original cero. Para $l$ grande el primer gradiente es menor que $l$ excepto en un evento de costo $Ce^{-c_6 l}$ por (Gauss). Los fallos de los enlaces completos tienen costo a lo sumo $C(1+s_j)^2 e^{-c_6 2^j l}$ por (Orden), ya que $s_j(d_1\vartheta^j)^4\ge d_1^4 l\,2^j$ y el producto de duración y perturbación crece desde $ld_1$. El enlace al horizonte final tiene costo $\le C e^{-c_7 s^{24/25}}$ pues $s_j\ge s/L_*$. Si no hay fallo el gradiente final está dominado por el primero.

Cada prueba de horizonte fijo $T=l$ o $T=s_{j+1}$ consulta sólo las filas no negativas que alcanzan los conos desde cero y uno entre los tiempos originales cero y $T$. La prueba consiste en la comparación de los dos gradientes, por lo que basta conocer los máximos desde esas dos filas. Se puede exigir que la cadena de primeros avances desde uno no alcance $M=\lceil 4T\rceil+3$, declarando fallo en caso contrario, con costo adicional $Ce^{-c_8T}$. Se obtiene así un evento del rectángulo de (RaroFila), común a los $s,m$ que emplean el enlace. Se aplica esa cota sobre $s\ge T$ y se suma. Los factores polinómicos en $L_*^j l$ se absorben en las exponenciales en $2^j l$. Los fallos del enlace final y de (CompararFila) se pagan en norma absoluta por $\bar Z_m\le1$ y Minkowski, integrando $C(1+s)^{1/2}e^{-c_9s^{24/25}}$ desde $l^4$. Se usa $\mathcal E_n\ge1$. Para $l$ acotado basta (EsperaFila). Esto prueba (GradFila).

### 26.4. Comparación de las duraciones y las áreas

Denotemos por $I_m(s)$ la indicadora de que el antepasado elegido después de insertar es cero en $0+$. Escribimos $f_0=f(\eta_0(0-))$. Por la fórmula del máximo
$$
 D_m(s)=(1+\max(h_0(0),h_{-1}(0))+b_0-h_m(s))^+,
 \qquad D_m(s)\le f_0 I_m(s).
$$
En efecto si la altura crece, todos los óptimos después de la inserción usan el sitio cero. Si sólo se sabe $I_m(s)=1$, el candidato de la fórmula alcanza o supera $h_m(s)$, incluido el empate.

Apartamos ciertas partes con costo uniformemente acotado, medido en la norma $[n]$ de la integral condicional de $(1+f_0) I_m(s)$ en ellas.

1. La región $m>(c+\delta)s$ tiene costo $O_K(1)$. Para $m>3s$ usamos el acceso desde cero y el cono de Poisson. En $(c+\delta)s<m\le3s$, con $s$ grande, (Sand) en $r+d$ con $d>0$ fijo pequeño da
$$
 b_0+rm\le sv(r)-c_{10}s
$$
salvo error exponencial. En efecto $v(r+d)-v(r)-d(c+\delta)\le-\delta d/2$ y se puede usar un parámetro de Chernoff fijo pequeño por la presión cuadrática. Para que alcance el candidato se necesita entonces un error lineal de $f_0$ o de $h_m(s)-h_0(0)+rm-sv(r)$. Este último tiene norma $q$ a lo sumo $C_q(s^{1/p_0}+s^{2/(p_0+1)})$ para cualquier potencia disponible $2<p_0<3$, separando la característica y el tramo espacial por §25.3 y (EspP). El error es menor que cualquier potencia inversa por Markov. Cauchy–Schwarz con el cuarto momento de $1+f_0$ permite sumar en $m\le3s$ e integrar en $s$ por Minkowski. En tiempos acotados se usa sólo el cono.
2. En la región restante pagamos del mismo modo los tiempos $s<16$ y los casos $D_{\lfloor s^{1/4}\rfloor}(s,m)$ de §26.3 a tiempos mayores. En efecto la prueba de (GradFila) da también una probabilidad ordinaria $\le Ce^{-c_{11}l}$ cuando $s\ge l^4$, sumando las probabilidades de los mismos testigos. No se exige aquí que $\bar Z_m$ sea positivo.

En la parte conservada, si $h_0(0)\ge h_{-1}(0)$ se tiene $D_m(s)\le1$ e $I_m(s)\le e^\theta Z_m(s)$. Si $h_0(0)<h_{-1}(0)$ y hay acceso, entonces $a_0$ es finito y $l=b_0-a_0$ es un entero entre cero y $\lfloor s^{1/4}\rfloor-1$. La no negatividad resulta porque empezar en cero permite cobrar la primera marca sin avanzar. Tenemos
$$
 D_m(s)\le 1+l,\qquad I_m(s)\le e^{\theta(1+l)}\bar Z_m(s).
$$
La primera cota usa $h_m(s)\ge h_{-1}(0)+a_0$ y la segunda usa que el candidato alcanza la altura anterior cuando $I_m(s)=1$. Para $l=0$ aplicamos (EsperaFila). En cada nivel $l\ge1$ aplicamos (GradFila) pues el suceso está contenido en $D_l(s,m)$. Elegimos $0<\theta<c_5/2$ y sumamos. Por (AfinFila) resulta $\|P\|_{[n]}\le C_K\mathcal E_n$ incluyendo el costo acotado de las excepciones.

Para el otro sentido, tomando $b\ge2$ entero, la parte con $D_m(s)\le b$ cuesta a lo sumo $b\|P\|_{[n]}$. En la parte conservada con $D_m(s)>b$ se necesita $l\ge b$. El costo en norma de la suma de esos niveles es a lo sumo
$$
 C_\theta\mathcal E_n\sum_{l\ge b}(1+l)e^{\theta(1+l)-c_5 l}.
$$
Fijamos $b$ para que el coeficiente sea menor que $1/2$ y absorbemos. Queda un costo aditivo acotado que se paga con $P_0\ge1$, puesto que el sitio cero conserva su origen al menos hasta su primera marca posterior. Esto demuestra (DuracionFila).

## 27. Una densidad respecto de la ley de una corriente ordinaria

**Resultado parcial bajo (CU).** Sea $\pi_r$ la ley de la corriente de una sola fila con todos sus incrementos, anclada en cero, y denotemos por $\theta_s B$ la corriente $t\mapsto B(t+s)-B(s)$. Para una entrada $A$ de ley $\pi_r$ en $-1$ y un reloj $N$ de tasa uno independiente en cero, fijamos
$$
 B=U_N A,\qquad B^+=U_{N+\delta_0} A,\qquad
 \chi=\mathbf1_{\{A(0)\ge B(0-)\}} .
$$
Aquí $\delta_0$ indica una marca adicional, sin cambio de pendiente. Sea $\tau^+$ la primera marca estrictamente positiva en que $A$ alcanza o supera a $B^+$ **antes** de la actualización. Se define para $f\ge0$
$$
 (\mathsf T f)(A)=\mathbb E_N\left[\chi\int_0^{\tau^+} f(\theta_s B^+)\,ds\right],
 \qquad q_m=\mathsf T^m\mathbf1 .
\tag{OperadorEntrada}
$$
La esperanza incluye todo el reloj de la fila, incluso el pasado. Con $\mathcal E_n$ de §26 se cumple
$$
 \boxed{\displaystyle
 c_K\mathcal E_n^2\le \sum_{m=0}^{n}\int q_m^2\,d\pi_r
 \le C_K\mathcal E_n^2,\qquad \int q_m\,d\pi_r=1 .}
\tag{DensidadEntrada}
$$
En particular por (AreaTandem) la potencia $p$ de presión equivale bajo (CU) al siguiente control puramente de la cola, con uniformidad en cada compacto interior,
$$
 \frac1n\sum_{m=0}^n\|\mathsf T^m\mathbf1\|_{L^2(\pi_r)}^2
       \le C_K n^{(5-p)/(2p)} .
\tag{IterarEntrada}
$$
Para $p=3$ el lado derecho pedido es $C_K n^{1/3}$. El operador difiere de $K$ en (Fila) de [prediccion_fila.md](prediccion_fila.md), que mira la salida desde un tiempo fijo. Aquí se recorre un intervalo de tiempos posterior a una marca de reinicio en uno y se promedia sin dividir por su longitud.

### 27.1. Transporte de la longitud de tiempo en un tándem

A cada tiempo de la fila de salida le asignamos el tiempo de su paso desde la entrada inmediata. Es la última marca anterior o igual al tiempo observado en que la decisión fue a favor de la fila anterior, incluidos los empates. Hay tales marcas arbitrariamente lejos en ambos sentidos, por la ley fuerte con velocidad $v(r)>1$ y la ley fuerte de Poisson. La aplicación es no decreciente. Para $m$ filas desde una entrada $B$ escribimos $\Lambda_m(t)$ para el resultado de componer esos mapas desde el tiempo de observación $t$ hacia la entrada. Para cero filas es la identidad. En la ley ordinaria, condicionalmente en $B$,
$$
 \mathbb E\left[\int_{\mathbb R} g(\Lambda_m(t))\,dt\ \middle|\ B\right]
 =\int_{\mathbb R}g(s)q_m(\theta_s B)\,ds
\tag{OrigenEntrada}
$$
para toda prueba no negativa medible. Es una identidad de medidas, de modo que la prueba puede depender también de la entrada.

En efecto es cierta para cero filas. Para pasar de $m$ a $m+1$ filas desde $A$, fijamos la salida $B$ de la primera. Por independencia de las filas posteriores la medida transportada a $B$ tiene media condicional $q_m(\theta_s B)\,ds$. Cada intervalo desde una marca de reinicio en uno de $B$ hasta la siguiente se asigna a su extremo izquierdo. Por Mecke condicional en $A$ el aporte de esos extremos tiene densidad $(\mathsf T q_m)(\theta_s A)$ en $s$. La marca se prueba mirando el estado anterior y el intervalo se mide en la trayectoria posterior. Esto demuestra (OrigenEntrada) por Tonelli, inicialmente sin exigir finitud.

Para toda $f\ge0$ se cumple $\int\mathsf T f\,d\pi_r=\int f\,d\pi_r$. En efecto se asigna ahora el peso $f(\theta_s B)\,ds$ al último reinicio. Por traslación temporal la masa media recibida en una unidad de tiempo es la enviada desde una unidad de tiempo, como se ve sumando las transferencias entre intervalos trasladados por enteros. La primera se calcula por Mecke y la segunda por estacionariedad de la salida. Así $\mathsf T$ está bien definido sobre clases de equivalencia, conserva la primera media de funciones positivas y es una contracción en primera norma al extenderlo por linealidad. En particular todas las densidades tienen media uno. Otra lectura de $q_m\,d\pi_r$ es la ley de la entrada centrada en el tiempo al que se remonta la observación ordinaria tras $m$ filas, usando el mismo transporte con una prueba de la entrada trasladada.

Con la marca de prueba en cero, la trayectoria de la primera fila $B^+$ ya no tiene la ley ordinaria. Para emplear (OrigenEntrada) basta que la igualdad de medidas valga al desplazar la observación a una marca ordinaria del reloj. Esto se verifica a continuación. El conjunto de corrientes para las que vale la igualdad para todas las pruebas simultáneamente puede elegirse invariante por toda traslación. En efecto se define con el núcleo explícito que integra los relojes posteriores en su ley independiente. Este núcleo es covariante por traslación y se exige la igualdad en intervalos racionales junto con finitud local, lo que da igualdad de medidas. Por tanto para una trayectoria buena la igualdad vale en todo origen. Al sumar los fallos sobre las marcas del reloj en una unidad de tiempo se obtiene cero, y por Mecke el fallo también es nulo al insertar en cero. Las filas posteriores se conservan independientes. El mismo argumento garantiza la finitud local de las integrales casi seguramente en la inserción.

En consecuencia
$$
 P_m=\mathbb E\left[\int_0^{\tau^+}q_m(\theta_s B^+)\,ds\ \middle|\ \mathcal B\right],
 \qquad
 q_{m+1}(A)=\mathbb E[\chi P_m\mid A] .
\tag{EntradaPosterior}
$$
Para la primera identidad, el descendiente del sitio posterior a la marca se reconoce porque el tiempo de paso por la fila cero está en $[0,\tau^+)$. Para la segunda, $\chi$ decide si allí se tomó la entrada de $-1$. Jensen, $q_0=1$, $\mathcal E_n\ge1$ y (DuracionFila) dan la desigualdad superior de (DensidadEntrada).

### 27.2. Cuándo se abandona la fila cero

Para $m\ge1$ y un descendiente en la fila $m$ al tiempo $s$, sea $x$ el tiempo de su paso desde la fila cero a la uno. Nos interesa el costo de los $x$ grandes dentro de $P_m$. Sea $P_m^{>D}$ la misma duración condicional restringida a $x>D$, anulada en $m=0$. Sea también $P_m^{\rm exc}$ la restringida a $N_0(0,D]>3D$ en la fila de la marca de prueba. Para $D$ entero suficientemente grande se cumple
$$
 \boxed{\displaystyle
 \|P^{>D}\|_{[n]}+\|P^{\rm exc}\|_{[n]}\le C_K+C_K e^{-a D}\mathcal E_n}
\tag{SalirFila}
$$
para algún $a>0$. El costo aditivo es uniforme en $D,n$. Lo esencial es que el suceso sobre la salida se estima con los relojes aún ocultos.

**Región de aplicación.** Podemos restringirnos a $s\ge16$ y $|m-cs|\le\delta s$ por un costo aditivo uniforme. Para $m>(c+\delta)s$ se usó §26.4. Para $m<(c-\delta)s$ se repite la misma comparación con $r-d$, pues $v(r-d)-v(r)+d(c-\delta)\le-\delta d/2$. Tomamos $\delta$ suficientemente pequeño para esta prueba y la que sigue. Sobre esta región podemos descartar un evento de probabilidad $Ce^{-a_1 s^{b_1}}$ por par determinista, con cualesquiera $a_1,b_1>0$ fijos, a costo uniforme por Minkowski e integración de la raíz de la probabilidad por el número de filas. Usaremos también (RaroFila) con $Z_m(s)$ en vez de $\bar Z_m(s)$. La demostración se limita al primer corte de §26.2, con $X_j^*$ reemplazado por $X_j$ de §26.1 y $h_{-1}(0)$ por $h_0(0)$. No hay espera para ese corte.

**Testigos de salida tardía.** Si el descendiente está presente, el camino elegido desde cero hacia $(m,s)$ maximiza el premio libre con esos extremos, en los relojes positivos. Mostramos que para $s\ge D$ la existencia de un tal óptimo que no avanza durante $D$ está contenida en la unión de

* un suceso individual de probabilidad $Ce^{-a_1 s^{24/25}}$,
* sucesos comunes a los destinos, del rectángulo de (RaroFila) con $M\le C(1+T)$, $D\le T\le s$, de probabilidades $e_T$ que satisfacen $\sum_T(1+T)^3\sqrt{e_T}\le C e^{-a_2D}$.

Elegimos $y=r-d_0$ en el compacto ampliado. Por (Gauss) para las rectas traspuestas desde la fila cero, el óptimo con suplemento lineal $yj$ a duración $s$ termina estrictamente antes de $m$ salvo error exponencial. Basta comparar en $r$ y $y$, usando $m\ge(c-\delta)s$ y la separación de las secantes por (CU). Si el camino libre al destino $m$ sigue en cero hasta $D$, se puede elegir también un óptimo con suplemento a pendiente $y$ que permanezca en cero hasta $D$. En efecto, si el otro ya avanzó entonces está por delante en $D$, y el orden se invierte antes del final. Al encuentro las dos partes iniciales desde cero son óptimas hasta ese punto y tienen igual premio. Se intercambian. Este argumento sólo usa caminos desde cero, sin la espera de §26.2.

Para regresar a duración $D$ tomamos $s_j=L_*^jD$, $y_j=y-d_1\vartheta^j$ con las mismas restricciones de §26.3. En cada par sucesivo y en el cierre hasta $(s,y)$ el desplazamiento a tiempo $s_j$ de **todo** óptimo largo es mayor que el desplazamiento terminal de **todo** óptimo corto, salvo error $C(1+s_j)^2 e^{-a_3s_j(d_1\vartheta^j)^4}$. Verificamos aquí la variante de (Orden) para estos valores libres. Con $w=s_j$, $w\le S\le L_* w$, $b=d_1\vartheta^j$ y $0\le b'\le\vartheta b$ se comparan los máximos desde cero con suplementos de pendientes $y-b$ e $y$ a duración $w$. Por (Gauss) y la cota inferior de curvatura el óptimo corto recorre a lo sumo $wv'(y)-3\kappa bw/4$, donde $v(y-b)-v(y)+bv'(y)\ge\kappa b^2$. Para el óptimo largo a $y-b'$, el premio de su primera parte de desplazamiento $k$ más $(y-b')k$ es a lo sumo
$$
 wv(y-b')+(4K\vartheta^2+\epsilon)w b^2-\vartheta b|k-wv'(y)|
$$
por las pendientes $y-b'\pm\vartheta b$ y la cota superior $K$ del resto cuadrático. El óptimo completo está por encima de $Sv(y-b')-\epsilon w b^2$. El resto del camino aporta como máximo $(S-w)v(y-b')+\epsilon w b^2$, usando (Gauss) desde cada $k\le3w$ y el cono para excluir los demás. Los máximos con suplemento lineal se calculan con dos vecinos de la recta reflejada, restando la constante del suplemento máximo. Para duraciones menores que uno basta el conteo factorial de [A] (Cam). Las tolerancias absorben las constantes acotadas pues $wb^2$ crece desde $D d_1^2$. Se eligen $\vartheta$ y luego $\epsilon$ para que $4K\vartheta^2+3\epsilon<\kappa\vartheta/4$ y $2\epsilon<\kappa/4$. Se obtiene $|k-wv'(y)|\le\kappa bw/4$ y el error anunciado, como en [palm_unidades.md](palm_unidades.md) §2.

Si el largo permanece en cero hasta $D$, el intercambio usado arriba da un óptimo corto con la misma propiedad. Al final, a duración $D$ ese camino vertical cobra sólo $N_0(0,D]$, mientras el máximo libre a $y-d_1$ tiene velocidad $v(y-d_1)>1$ separada de uno. La probabilidad es exponencial por (Gauss) y Poisson. Para los enlaces completos se toma como testigo el fallo de la desigualdad de desplazamientos. Basta mirar desde cero hasta la fila $\lceil4s_{j+1}\rceil+3$, declarando fallo si el cono llega allí. Lo mismo se hace en la prueba inicial a duración $D$. Las cotas y su sumabilidad son las de §26.3. En el enlace de cierre $s_j\ge s/L_*$, lo que da el error individual indicado. Esto prueba la afirmación sobre testigos.

**Suma con el peso de la duración.** Para $P^{\rm exc}$ en $s\ge D$ basta añadir el testigo de duración $D$ del exceso de Poisson, de probabilidad exponencial. En $s<D$ su costo directo es acotado en la región retenida, por $O((1+D)^{3/2})$ veces la raíz de esa probabilidad. Descartamos las excepciones individuales y los defectos grandes de §26.4. Con $h_0(0)\ge h_{-1}(0)$ usamos $I_m(s)\le e^\theta Z_m(s)$ y sumamos (RaroFila) para los testigos comunes. Con la desigualdad contraria hacemos lo mismo para $\bar Z_m$ en cada nivel $l$ de §26.4 hasta $\lfloor bD\rfloor$, pagando además $e^{\theta(1+l)}$. Para los niveles mayores se usa sólo (GradFila). Tomando $\theta<c_5/2$ y después $b>0$ pequeño para que $\theta b<a_2/2$, las dos sumas cuestan $C e^{-aD}\mathcal E_n$. Esto prueba (SalirFila).

### 27.3. Quitar el peso del número de marcas previas

Sea $P_m^{\rm corto}$ la duración de §26 restringida a $x\le D$ y $N_0(0,D]\le3D$, para $m\ge1$. Por (OrigenEntrada), dado el reloj completo de cero y las filas previas, su valor antes de proyectar en $\mathcal B$ es
$$
 \mathbf1_{\{N_0(0,D]\le3D\}}\int_0^{D\wedge\tau^+}q_m(\theta_x B^+)\,dx.
$$
Aplicando Jensen y luego Cauchy–Schwarz,
$$
 \mathbb E[(P_m^{\rm corto})^2]\le D\,
 \mathbb E\left[\mathbf1_{\{N_0(0,D]\le3D\}}\int_0^D q_m(\theta_x B^+)^2\,dx\right]
 \le D(3D+1)\int q_m^2\,d\pi_r .
\tag{PocasPrevias}
$$
Para la segunda desigualdad se vuelve de la marca insertada a una marca ordinaria por Mecke. Desde cada marca $w$ del reloj se envía a los tiempos $z\in[w,w+D]$ el peso $q_m(\theta_z B)^2 dz$ si hay a lo sumo $3D$ marcas en $(w,w+D]$. En cada $z$ sólo pueden contribuir las últimas $3D+1$ marcas hasta $z$. Las medias enviadas y recibidas por unidad de tiempo coinciden por traslación. El corte sobre el número de marcas **posteriores a la insertada**, hecho antes de aplicar Jensen, evita pedir momentos bajo la medida de densidad proporcional a $q_m^2$.

Por §26, $\mathcal E_n\le C_K\|P\|_{[n]}$. La contribución de $m=0$ a esta última norma es acotada uniformemente por el mismo §26 y §25 con $n=1$ usando la potencia previa. Aplicamos (SalirFila) y (PocasPrevias), fijando $D$ para absorber el término exponencial. Se obtiene
$$
 \mathcal E_n\le C_K\left(1+\sqrt{\sum_{m=1}^{n-1}\int q_m^2\,d\pi_r}\right).
$$
Con $q_0=1$ queda demostrada (DensidadEntrada). En (OperadorEntrada) todas las iteraciones usan la misma transición a la pendiente fijada. No se está comparando la ley de una fila tomada en tiempo ordinario con la ley no ponderada inmediatamente después de una transmisión.

## 28. Una espera ordinaria y la asimetría entre dos corrientes vecinas

**Resultado parcial bajo (CU).** Se puede reemplazar la inserción de §25 e incluso la marca sesgada de §27 por una espera hasta el siguiente reinicio **sin ninguna marca adicional**, observando sólo la corriente ordinaria de entrada. Se obtiene también una identidad para la parte antisimétrica del operador de una fila. Los criterios de esta sección siguen sin acotarse a la potencia crítica.

Tomemos $A$ en la fila $-1$, $B=U_N A$ en la cero con el reloj ordinario, $Kf(A)=\mathbb E_N f(\theta_0 B)$ y $\tau(a)$ el primer reinicio de $B$ estrictamente después de $a$. Escribimos
$$
 Jf(A)=\mathbb E_N\int_0^{\tau(0)} f(\theta_s B)\,ds .
$$
Esta $J$ es un operador y se distingue de la distancia $J_\delta$ de §1. En un tándem con entrada $A$, $X_m(a)$ es el tiempo de llegada tras $m$ operadores de primer reinicio desde $a$ como en [reinicio_ancestral.md](reinicio_ancestral.md) §6.3. Sea
$$
 Y_m(\theta_a A)=\mathbb E[X_m(a)-a\mid A],\qquad Y_0=0 .
$$
En particular $Y_m$ mide el **retraso esperado**, sin centrar en su media. Para cada $m$ es de segunda norma finita, con $\mathbb E Y_m\le C_K m$. En efecto desde cero el mismo corte, que avanza en las marcas de reinicio del sitio que ocupa, llega al sitio $m$ en tiempo $X_m(0)$ al numerar el sitio inicial como cero. Por [descendientes.md](descendientes.md) §1, prueba de (FilaArbol), $\mathbb P(X_m(0)>u)\le Ce^{-c_0u}$ para $u\ge C_0 m$, $m\ge1$. Sólo se requiere la cota de origen a distancia lineal de la característica para la altura de equilibrio. Las velocidades $v'(r)$ se mantienen en un compacto de $(0,1)$.

### 28.1. Dos identidades para los tiempos de paso

En el sentido de una versión absolutamente continua a lo largo de las traslaciones de tiempo,
$$
 \frac{d}{da}Y_m(\theta_a A)=q_m(\theta_a A)-1,\qquad
 Y_{m+1}=K Y_m+J q_m .
\tag{TransporteTiempo}
$$
Para la primera igualdad, el conjunto de tiempos finales cuyos ancestros en la entrada se encuentran entre $a$ y $b$ tiene longitud $X_m(b)-X_m(a)$ salvo las convenciones de extremos. Para tiempos iniciales fijos casi seguramente no hay marca en esos tiempos, y los pasos de una fila a otra no son simultáneos. El resultado se sigue también componiendo las preimágenes de intervalos para el mapa de último reinicio de cada fila. Por (OrigenEntrada),
$$
 \mathbb E[X_m(b)-X_m(a)\mid A]=\int_a^b q_m(\theta_s A)\,ds .
$$
Se puede elegir simultáneamente en $a,b$ por monotonía a partir de racionales y continuidad de la integral. Para la segunda igualdad observamos la primera fila. La diferencia entre mandar el corte a las $m$ filas siguientes desde $\tau(0)$ o desde cero tiene media condicional $\int_0^{\tau(0)}q_m(\theta_s B)\,ds$ dadas $A,N$. Las filas restantes son independientes y la identidad anterior es simultánea en los dos extremos. El tiempo medio desde cero en esas $m$ filas se promedia en $N$ como $KY_m$.

Más generalmente, para $f\ge0$ acotada,
$$
 \frac{d}{da}(Jf)(\theta_a A)=((\mathsf T-K) f)(\theta_a A)
\tag{DerivadaCola}
$$
con el mismo convenio. Al mover el extremo izquierdo de la integral se resta $f(\theta_a B)\,da$ y en cada reinicio $w$ se agrega $\int_w^{\tau(w)} f(\theta_s B)\,ds$. Más precisamente se integra entre extremos fijos y se suman los intervalos de reinicios de ese tramo. Mecke dada $A$ produce $\mathsf T f$ en el segundo término, y al retirar el primero se usa $Kf$. La fórmula se extiende a $q_m$ por truncamiento monótono en los términos integrados y finitud por (TransporteTiempo).

### 28.2. Costo de la espera ordinaria

Definamos el promedio simétrico $\widehat q_m(A)=\frac14\int_{-2}^2 q_m(\theta_s A)\,ds$ y
$$
 S_n^2=\sum_{m=0}^n\|q_m\|_2^2,\qquad
 C_n=\sum_{m=0}^{n-1}\mathbb E[\widehat q_{m+1}(A) Jq_m(A)] .
$$
Todas las normas de esta sección son de $\pi_r$ salvo indicación contraria. Hay constantes positivas uniformes tales que
$$
 \boxed{\displaystyle
 c_K S_n^2-C_K\le C_n\le C_K S_n^2,\qquad
 c_K S_n^2\le 1+\sum_{m=0}^{n-1}\|J q_m\|_2^2\le C_K S_n^2.}
\tag{EsperaOrdinaria}
$$

**Mayorantes.** La integral de $q_m$ hasta $\tau(0)$ mide en media condicional la duración en la fila $m$ de los descendientes ordinarios del sitio cero desde tiempo cero. En efecto la asignación de los tiempos de observación desde $m$ hasta cero cae en $[0,\tau(0))$ exactamente para esos descendientes. Para $m=0$ esto es inmediato. Una marca insertada al comienzo aumenta en al menos uno la altura de cada uno de estos destinos por el camino elegido **antes** de la inserción. Por (OrigenEntrada) y torre,
$$
 0\le J q_m(A)\le\mathbb E[L_m\mid A].
$$
El último mayorante de (EsperaOrdinaria) se sigue de (DensidadEntrada). El de $C_n$ resulta luego por Cauchy–Schwarz y $\|\widehat q_m\|_2\le\|q_m\|_2$.

**Una cota de promedios cortos.** Sea $\bar q_m(A)=\int_0^1 q_m(\theta_s A)\,ds$. Tenemos
$$
 \sum_{m=0}^n\|\bar q_m\|_2^2\ge c_1 S_n^2 .
\tag{SuavizarEntrada}
$$
Damos una prueba corta alternativa a (PromedioReinicio) de [reinicio_ancestral.md](reinicio_ancestral.md) §6. En §27.3 conservamos el cuadrado de la integral al aplicar Jensen. Por Mecke en la marca del origen, desplazándola a $w\in[0,1]$ y usando estacionariedad, tenemos
$$
 \mathbb E[(P_m^{\rm corto})^2]\le
 \mathbb E\sum_{w\in N\cap[0,1]}
 \mathbf1_{\{N(w,w+D]\le3D\}}
 \left(\int_w^{w+D} q_m(\theta_s B)\,ds\right)^2
 \le(3D+1)(D+1)^2\|\bar q_m\|_2^2 .
$$
En efecto $D\ge1$ entero y sólo las últimas $3D+1$ marcas de $[0,1]$ pueden aparecer. Se domina cada integral por la de $[0,D+1]$ usando positividad y luego se divide en intervalos unitarios. Al repetir la absorción con (SalirFila), se obtiene (SuavizarEntrada).

**Minorante de $C_n$.** Fijemos $0<\epsilon<1$. Sea
$$
 q_{m+1}^{\epsilon}(A)=
 \mathbb E_N\left[\chi\int_\epsilon^\infty
       \mathbf1_{\{s<\tau^+\}}q_m(\theta_s B^+)\,ds\right] .
$$
Por Cauchy–Schwarz en la parte retirada y conservación de la primera media de $\mathsf T$,
$$
 \|q_{m+1}-q_{m+1}^{\epsilon}\|_2^2
 \le\epsilon \int \mathsf T(q_m^2)\,d\pi_r=\epsilon\|q_m\|_2^2 .
$$
Ahora
$$
 \int_0^2 Jq_m(\theta_t A)\,dt
 \ge \epsilon\int_0^1 q_{m+1}^{\epsilon}(\theta_w A)\,dw .
\tag{DespuesReinicio}
$$
Para cada reinicio $w\in[0,1]$ del reloj ordinario conservamos en la izquierda los tiempos $w<t<w+\epsilon$ y $t<\tau(w)$. Para cada $s\in(w+\epsilon,\tau(w))$ el peso $q_m(\theta_s B)$ se integra durante $\epsilon$ unidades de $t$, pues para esos $t$ el reinicio siguiente es $\tau(w)$. Los tramos de $t$ utilizados por distintos reinicios son disjuntos. Promediar esos términos por Mecke dada $A$ produce el lado derecho.

Por traslación se integra cada producto de $C_n$ sobre $t\in[0,2]$ dividiendo por dos. En todo ese intervalo $\widehat q_{m+1}(\theta_t A)\ge\bar q_{m+1}(A)/4$. Por (DespuesReinicio) y Cauchy–Schwarz,
$$
 C_n\ge\frac{\epsilon}{8}
 \left(\sum_{m=0}^{n-1}\|\bar q_{m+1}\|_2^2-\sqrt\epsilon\, S_n^2\right)
 \ge\frac{\epsilon}{8}\big((c_1-\sqrt\epsilon)S_n^2-1\big).
$$
Elegimos $\sqrt\epsilon<c_1/2$. Esto demuestra el primer minorante. Para el segundo usamos $C_n\le S_n(\sum_{m<n}\|Jq_m\|_2^2)^{1/2}$, absorbiendo las constantes en el uno. Queda demostrado (EsperaOrdinaria).

### 28.3. Sólo dos tiempos deterministas en dos corrientes vecinas

Definimos la diferencia simétrica $\mathcal D f(A)=(f(\theta_2 A)-f(\theta_{-2}A))/4$. En segunda norma tiene adjunto $-\mathcal D$ y conmuta con $K$ por estacionariedad temporal del reloj independiente. Por (TransporteTiempo), $\widehat q_m=1+\mathcal D Y_m$. Al insertar $Jq_m=Y_{m+1}-KY_m$ en $C_n$ se obtiene la identidad
$$
 \boxed{\displaystyle
 C_n=\mathbb E Y_n+
 \frac14\sum_{m=0}^{n-1}
 \mathbb E\big[Y_{m+1}(A)
   (Y_m(\theta_2 B)-Y_m(\theta_{-2} B))\big] .}
\tag{DosTiemposCola}
$$
En efecto los términos sin diferencia suman $\mathbb E Y_n$ porque $\pi_r K=\pi_r$. En los otros se anula $\langle\mathcal D Y_{m+1},Y_{m+1}\rangle$ y se usa el adjunto en el término restante. $A,B$ son dos corrientes ordinarias **consecutivas** en el tándem, ancladas en el mismo tiempo antes de las traslaciones. Se puede centrar cada $Y_j$ por su media sin cambiar la suma.

Por $\mathbb E Y_n=O_K(n)$ y (EsperaOrdinaria), bajo (CU) la potencia cúbica equivale a
$$
 \sum_{m=0}^{n-1}
 \mathbb E\big[Y_{m+1}(A)
    (Y_m(\theta_2 B)-Y_m(\theta_{-2}B))\big]\le C_K n^{4/3}.
\tag{FaseCola}
$$
La dirección del signo importa. Hay un minorante $-C_K n$ gratuito, que no sirve en lugar del mayorante. El desequilibrio entre adelantar y atrasar la segunda observación mide aquí el costo de la concentración de los orígenes temporales. Con cualquier potencia $p$ en $(2,3]$ el exponente correspondiente del lado derecho es $(p+5)/(2p)$ por §27. La deducción del extremo desde esta cota pasaría por (DensidadEntrada), (AreaTandem) y §18.6. Sigue abierta la desigualdad.

## 29. Fluctuación al revelar una fila en el viaje de un corte

**Resultado parcial bajo (CU).** Se mantiene el tándem de §§27–28. Para la corriente de entrada $A$ en $-1$ y $B=U_N A$, sea
$$
 M_m(A,N)=\tau(0)+Y_m(\theta_{\tau(0)} B),\qquad
 V_m(A)=\operatorname{Var}_N M_m(A,N),\qquad
 \mathcal V_n=\sum_{m=0}^{n-1}\mathbb E V_m(A).
$$
$M_m$ es la predicción del tiempo de llegada del corte iniciado a tiempo cero después de $m+1$ filas, dados $A$ y la primera fila nueva completa. Se tiene
$$
 \boxed{\displaystyle
 S_n^2\le C_K(1+\mathcal V_n),\qquad
 S_n^2=\sum_{m=0}^n\|q_m\|_2^2 .}
\tag{VarPrimera}
$$
El resultado transforma la estimación de origen en un **minorante** de varianzas por desplazamiento de una sola marca. A diferencia de las equivalencias anteriores, basta el mayorante de estas varianzas. No lo suponemos.

### 29.1. Desplazar una marca a través del tiempo inicial

Fijamos $a\in(0,1/4)$ y comparamos dos realizaciones del reloj de la primera fila nueva. Fuera de $(-a,a)$ lo mantenemos común. Dentro hay una sola marca, en $w$ uniforme de $(-a,0)$ o en $y$ uniforme de $(0,a)$, respectivamente. Tomamos $w,y$ independientes y también independientes del resto. Para el reloj ordinario los dos sucesos tienen probabilidad $p_a=a e^{-2a}$ cada uno. Condicionando en el exterior y usando la fórmula con dos copias en el interior,
$$
 V_m(A)\ge p_a^2\,\mathbb E\big[(M_m^- - M_m^+)^2\mid A\big].
\tag{MoverMarca}
$$
En la derecha se usa el experimento descrito. La cota se obtiene conservando los dos órdenes de estos sucesos y descartando la varianza de la proyección en el exterior.

Supongamos que la marca en $w$ reinicia la fila cero. Este suceso depende de $A$, del pasado exterior y de $w$. También la marca en $y$ reinicia, porque $A$ es no decreciente y no hay otras marcas intermedias. En el primer experimento el corte desde cero sale de la primera fila en el siguiente reinicio $\tau^-(0)>a$. En el segundo sale en $y$. Las salidas $B^-,B^+$ con el ancla de entrada común satisfacen
$$
 B^+(x)\le B^-(x)\quad(x<y),\qquad
 B^+(x)\ge B^-(x)\quad(x\ge y).
$$
En efecto entre $w$ e $y$ la marca sólo elevó $B^-$. En $y$ las dos alturas son $A(y)+1$ para la nueva y $A(w)+1$ para la antigua. El orden posterior se preserva por el máximo.

Conservamos las mismas $m$ filas siguientes. Si la trayectoria hacia un tiempo final usaba la fila cero en un tiempo $x\ge y$ al pasar a la uno en el primer experimento, en el segundo su paso seleccionado sigue siendo $\ge y$. En efecto el máximo se puede tomar sobre esos tiempos de paso con suplemento dado sólo por las filas posteriores. Se elige el último tiempo entre los que maximizan, como en [reinicio_ancestral.md](reinicio_ancestral.md) §6.1. Para comprobar el desempate, en la última fila se elige el último reinicio por (Cola), que es la última opción maximizadora. El tiempo de paso a las filas anteriores es no decreciente en ese argumento por composición de mapas de último reinicio. Por inducción se alcanza el mayor tiempo compatible con optimalidad en cada fila. Las opciones anteriores a $y$ no mejoran al cambiar la marca y las posteriores no empeoran. Para $m=0$ se usa el tiempo de observación como propio tiempo de paso.

Por composición de los cortes, todos los tiempos finales que ya superaban el umbral $\tau^-(0)$ lo siguen haciendo respecto del nuevo umbral $y$. Además se ganan por lo menos los tiempos con paso original en $[a,\tau^-(0))$. Por (OrigenEntrada) aplicado a $B^-$,
$$
 M_m^- - M_m^+\ \ge\ \int_a^{\tau^-(0)}q_m(\theta_s B^-)\,ds
 \qquad\text{cuando la marca de }w\text{ reinicia}.
\tag{MoverCorte}
$$
La duración es la diferencia de los comienzos de dos semirrectas de tiempos finales. Las dos leyes de reloj son condicionamientos de probabilidad positiva de la ley ordinaria. La igualdad de medidas de §27.1 se puede aplicar por tanto después de fijar la primera fila. No se afirmó una desigualdad de tiempos sin la condición de reinicio en $w$.

### 29.2. Suma sobre las distancias

Definimos una versión restringida de la densidad con el reloj ordinario $N$ y la marca de prueba de §27,
$$
 q_{m+1}^{[a]}(A)=
 \mathbb E_N\left[\chi\mathbf1_{\{N(0,2a]=0\}}
       \int_{2a}^\infty\mathbf1_{\{s<\tau^+\}}q_m(\theta_s B^+)\,ds\right] .
$$
Por (MoverMarca), (MoverCorte) y Cauchy–Schwarz, $\sqrt{V_m(A)}$ domina $p_a$ por la media de la derecha de (MoverCorte) restringida al reinicio. Al integrar el reloj sin marca forzada en $w$, el factor $e^{-2a}$ de $p_a$ corresponde a que no hay otras marcas en $(-a,a)$. En la definición de $q_{m+1}^{[a]}$ sólo se prohíben las de $(w,w+2a]$. Para comparar hay que conservar también la ausencia de marcas entre $-a$ y $w$. Si se permiten esas marcas anteriores a $w$, sólo aumenta la altura de salida anterior, lo que puede impedir el reinicio en $w$. Si éste aún ocurre, la altura a partir de $w$ queda intacta y la altura anterior no disminuye. El conjunto de tiempos finales con paso en $[w+2a,\tau^-(0))$ podría entonces disminuir pero no aumentar, pues las alternativas anteriores a $w$ sólo se refuerzan. Así borrar esas marcas anteriores a $w$ da un mayorante del integrando ya promediado en las $m$ filas ocultas. La condición de vacío posterior al tiempo $a$ hasta $w+2a$ se puede descartar conservando el intervalo de integración desde $a$ y usando no negatividad. El costo de imponer el vacío en $(-a,w)$ en la ley sin condicionar es $e^{-(w+a)}$. En consecuencia, con los factores de probabilidad explícitos, la cota que utilizaremos es
$$
 \boxed{\displaystyle
 \sqrt{V_m(A)}
 \ge e^{-a}\int_{-a}^0 q_{m+1}^{[a]}(\theta_w A)\,dw .}
\tag{VarCortaPonderada}
$$

Equivalentemente, a cada $w$ fijo se tiene
$$
 \mathbb E_N\!\left[
 \mathbf1_{\{N(-a,a)=0\}}\chi_w
 \int_a^{\tau_w} q_m(\theta_s B^w)\,ds\ \middle|\ A\right]
 \ge e^{-(w+a)} q_{m+1}^{[a]}(\theta_w A),
$$
donde $B^w,\chi_w,\tau_w$ designan la salida con marca añadida en $w$, el indicador de reinicio allí y el siguiente reinicio. La integral se toma como cero si el intervalo es vacío. Primero se restringe a $N(w,w+2a]=0$ y $s\ge w+2a$. Entonces se compara con el reloj sin la prohibición en $(-a,w)$ mediante el argumento anterior. Los relojes con una marca fija en $w$ se usan para casi todo $w$ por Mecke, y todas estas comparaciones pueden hacerse antes de proyectar sobre la fila insertada. Integrando en $w$ se obtiene (VarCortaPonderada).

El costo de las restricciones admite, para $D\ge1$ grande fijo, la cota
$$
 \left(\sum_{m=0}^{n-1}\|q_{m+1}-q_{m+1}^{[a]}\|_2^2\right)^{1/2}
 \le C_K+(\sqrt{2a}+\sqrt{2aD}+C_K e^{-bD}) S_n .
\tag{QuitarCorta}
$$
La parte de la integral hasta $2a$ cuesta $\sqrt{2a}\,S_n$ como en §28.2. Entre $2a$ y $D$, para cada entrada $A$ la probabilidad de alguna marca ordinaria en $(0,2a]$ es a lo sumo $2a$. Se aplica Cauchy–Schwarz en $N$ y luego en $s$ en el intervalo de largo a lo sumo $D$. La integral del cuadrado sin restricciones usa otra vez la conservación de la primera media de $\mathsf T$, resultando el segundo término. Para $s>D$ se usa (SalirFila) con (EntradaPosterior) y (DensidadEntrada). Para $m=0$ en esa última parte basta el costo de $q_1$ acotado por §27 con $n=1$.

Tomemos $a$ recíproco de un entero. La norma vectorial del promedio de $q_{m+1}$ en $[-a,0]$ es al menos la del promedio en $[0,1]$, pues éste se escribe como promedio de trasladados de aquél. Por (SuavizarEntrada) resulta un minorante $\sqrt{c_1}S_n-1$. Elegimos $D$ suficientemente grande y después $a$ suficientemente pequeño, ambos fijos, para que el coeficiente de $S_n$ en (QuitarCorta) sea menor que $\sqrt{c_1}/2$. Por contracción de los promedios y (VarCortaPonderada) se obtiene
$$
 \mathcal V_n^{1/2}\ge a e^{-a}\left(\tfrac12\sqrt{c_1}S_n-1-C_K\right),
$$
que prueba (VarPrimera).

### 29.3. Prueba corta de (VarPrimera)

Se puede evitar el costo de mover una marca si sólo se desea la cota sumada. Esta variante procede del cálculo de [resolvente_entrada.md](resolvente_entrada.md) §6. Escribimos
$$
 M_m(t)=\tau(t)+Y_m(\theta_{\tau(t)} B),\qquad
 \Delta=M_m(1)-M_m(0).
$$
Estos son tiempos absolutos de llegada previstos dadas la entrada y la primera fila nueva. Por (TransporteTiempo) se tiene $\mathbb E_N\Delta=\bar q_{m+1}(A)$. En el suceso $N(0,1]=0$ las dos predicciones coinciden, con probabilidad al menos $e^{-1}$ dada la entrada. Cauchy–Schwarz en el complementario da
$$
 \operatorname{Var}_N\Delta\ge\frac{\bar q_{m+1}(A)^2}{e-1}.
$$
La media de esta varianza es a lo sumo $4\mathbb E V_m(A)$, restando las dos medias condicionales y utilizando traslación para el segundo sumando. Se suma en $m$ y se aplica (SuavizarEntrada). La variante larga conserva interés para (VarCortaPonderada), donde el control puntual sólo usa tiempos de entrada anteriores a cero para situar la marca.

### 29.4. Qué varianza paga la martingala del viaje

Numeramos ahora por $A_0=A,A_1=B,\ldots$ las corrientes ordinarias sucesivas. El índice $j$ cuenta las filas nuevas. Sean $x_j=X_j(0)$ y
$$
 \mu_j=\mathcal L(\theta_{x_j} A_j),\qquad
 \bar\mu_N=\frac1N\sum_{j=1}^N\mu_j .
$$
Así $\mu_0=\pi_r$. Para funciones $Y_m,V_m$ usamos el núcleo explícito que integra los relojes nuevos, incluso al consultar una trayectoria en un reinicio. A cada $j$ fijo los momentos condicionales necesarios existen simultáneamente para todos los cortes en un compacto de tiempos iniciales. Por monotonía se acotan los tiempos absolutos entre los correspondientes a dos extremos enteros, cuyos momentos son finitos por §28.1. Se toma la intersección numerable sobre los compactos, $j$ y los destinos.

Revelamos $A_0$ y sucesivamente los relojes completos de las filas $1,\ldots,j$. Para $0\le j\le n$, la predicción de $x_n$ es
$$
 x_j+Y_{n-j}(\theta_{x_j} A_j) .
$$
En efecto $x_j$ ya se conoce y las filas ocultas son independientes, con ley invariante por cualquier traslación fija. Por ortogonalidad de las diferencias de esta martingala se obtiene
$$
 \boxed{\displaystyle
 \sum_{j=0}^{n-1}\mu_j V_{n-1-j}
 =\mathbb E\operatorname{Var}(x_n\mid A_0)
 \le \mathbb E(x_n-n/c)^2 .}
\tag{ViajeSesgado}
$$
Aquí $\mu V$ denota la integral de $V$ contra $\mu$. La diferencia del paso $j$ al $j+1$ tiene varianza condicional $V_{n-1-j}(\theta_{x_j} A_j)$, pues lo que se descubre es exactamente un reloj en la definición de $M_{n-1-j}$. No se usó que $x_j$ fuera tiempo de parada para un reloj oculto.

Por ejemplo, supongamos un fallo de la potencia tres y tomemos desde el comienzo el récord bilateral (RecBi) de [I] §7.1, compatible con la prueba de (MuchoDesfase) por [resolvente_entrada.md](resolvente_entrada.md) §6, y $N\asymp t$ de (MuchoDesfase) de §25, aumentando $N$ por un factor fijo si hace falta. Entonces
$$
 \sum_{m<N}\bar\mu_N V_m\le C_K R^2,\qquad
 \sum_{m<N}\pi_r V_m\ge c_K H^2 R,\qquad H^2/R\longrightarrow\infty .
\tag{CostoMuestreo}
$$
En efecto $\mathbb E(x_n-n/c)^2\le C_K R^2$ para $n\le 2N$ por el argumento de inversión de [resolvente_entrada.md](resolvente_entrada.md) §6, que usa (EscBi), (PuBi), (EspBi) y la localización de orígenes de [I] §7.3. Se suma (ViajeSesgado) hasta $2N$ y se conserva el rectángulo $1\le j\le N$, $0\le m<N$. Para la segunda desigualdad se aplican (MuchoDesfase), (DuracionFila), (DensidadEntrada) y (VarPrimera). Por $R^2=tH$ el cociente $H^2/R$ es $\sqrt{H^3/t}$. En particular bastaría una comparación con constante fija de estas dos sumas en el sentido de mayorar la segunda por la primera, incluso con error $O_K(R^2)$. No se ha establecido.

Para precisar el sesgo, sea $\Lambda_j(u)$ el tiempo de entrada de la trayectoria elegida que llega a la fila $j$ a tiempo $u$, por composición de los últimos reinicios. Para toda función medible no negativa $F$,
$$
 \mu_j F=\mathbb E\int_{(0,1]} F(\theta_u A_j)\,d\Lambda_j(u).
\tag{PesoInverso}
$$
En efecto el empuje de la medida $da$ por $a\mapsto X_j(a)$ es $d\Lambda_j$. La longitud de las preimágenes de $(u,v]$ es $\Lambda_j(v)-\Lambda_j(u)$, por la regla de primer reinicio estrictamente posterior en sentido directo y último reinicio inclusivo en sentido inverso. Los extremos de las preimágenes no afectan la longitud. El transporte desde $a$ hasta $X_j(a)$ con peso $F(\theta_{X_j(a)} A_j)$ es estacionario. Intercambiando el intervalo unidad de partida y llegada por suma sobre trasladados enteros se obtiene la fórmula. Para $j\ge1$ la ley de la izquierda está soportada en corrientes con una marca en cero. Su singularidad respecto de $\pi_r$ impide una comparación de medidas sobre todas las funciones. Sigue siendo pertinente una comparación específica para las varianzas $V_m$.

## 30. La contribución del reloj a la covarianza con un bloque

**Resultados parciales bajo (CU).** Trabajamos en la recta con una sola pendiente $r$ y en tiempo ordinario. En esta sección $K$ como operador denota la transición ordinaria de una fila de §27, restringida al pasado hasta cero de la corriente anclada. Basta ese pasado por causalidad de [A] (Cola). El compacto de pendientes se amplía como en §1. Usamos el producto escalar en la marginal de $\pi_r$ en este pasado. Por estacionariedad $K$ es una contracción en esa segunda norma.

Para la entrada $A$ en $-1$ y un reloj nuevo $N$ en cero definimos
$$
 b(A)=\mathbb E_N[A(0)-(U_N A)(0)]-r,\qquad
 H_n(A)=\sum_{i=0}^{n-1}K^i b(A).
$$
La letra $b$ es aquí una función centrada, distinta del parámetro de presión, y $H_n$ una predicción de bloque, distinta del premio de semilla $H_{s,t}(x,y)$. Sean
$$
 S_n=h_{-1}(0)-h_{n-1}(0),\qquad V(n)=\operatorname{Var} S_n,\qquad S_0=0 .
$$
Por iteración de las filas independientes, $H_n(A)=\mathbb E[S_n-nr\mid A]$. Para $n\ge1$ ponemos
$$
 e_n=\mathbb E\operatorname{Cov}(\eta_0(0),S_n\mid A).
$$
Se tienen, con constantes uniformes,
$$
 \boxed{\begin{aligned}
 &0\le e_n\le C e^{-c_1n},\qquad e_1=\mathbb E\operatorname{Var}(\eta_0(0)\mid A),\\
 &V(n)-V(n-1)=2\langle b,H_n\rangle+2e_n-V(1).
 \end{aligned}}
\tag{BordeFila}
$$
En particular la contribución condicional media del reloj al bloque que empieza en el **siguiente** sitio, de largo $n-1$, es $-e_1+O(e^{-c_1 n})$. El término de entrada puede tener una escala diferente.

### 30.1. Prueba y signo

Anclamos $A(0)=0$. Denotemos por $B=(U_N A)(0)$ la altura a tiempo cero sin reanclar la salida y por $C_n$ la altura a tiempo cero después de las $n$ filas nuevas en el mismo anclaje. Entonces $\eta_0=-B$ y $S_n=-C_n$. Para $n=1$ son idénticas. Dada la entrada, $B$ y la esperanza de $C_n$ dados además los relojes de la primera fila son crecientes por adición de marcas al primer reloj. Por asociación como en §25.1 se sigue $e_n\ge0$.

Para estimar el otro lado tomemos $u=n/8$. Sea $B^{[u]}$ el valor calculado reiniciando la fila cero en $A(-u)$ al tiempo $-u$. Entonces
$$
 \mathbb P(B\ne B^{[u]})\le C e^{-c_2 n}.
$$
En efecto basta (Olv) de [palm_unidades.md](palm_unidades.md) §4.4 en ley ordinaria. Por §4.1 de esa nota la corriente de altura de la fila cero en el intervalo supera $(1+3d)u$ salvo probabilidad exponencial, con $d>0$ localmente fijo. Allí se usa una pendiente mínima en una ampliación interior, un puente característico con [A] (Inf), y la desviación lineal de la suma de gradientes, que aquí también sigue de [F] (EspP) con la potencia previa. Como $v>1$ en el compacto, hay margen. Además $|\eta_0(-u)|\le du$ y $N(-u,0]\le(1+d)u$ salvo probabilidad exponencial. Por tanto ninguna de las dos ramas verticales alcanza el máximo verdadero y el resto de los candidatos es común.

En cambio $C_n^{[u]}$, obtenido suprimiendo de la primera fila todas las marcas en $(-u,0]$ sin modificar la altura a tiempo $-u$, coincide con $C_n$ salvo probabilidad $\le Ce^{-c_3 n}$. Para que difieran debe haber una cadena cronológica de marcas en $1,\ldots,n-1$ en ese intervalo. Las primeras esperas de la cadena son exponenciales de tasa uno independientes. Se usa la cola de $\operatorname{Pois}(u)$ y se amplía la constante para $n$ pequeño.

Las normas de orden cuatro de $B,C_n$ son $O(n)$ por los momentos locales y Minkowski. La diferencia $B-B^{[u]}$ está dominada en módulo por $|\eta_0(-u)|$ por la contracción de la actualización en la altura previa. Para $C_n-C_n^{[u]}$ basta el incremento de altura de la fila $n-1$ en el intervalo, porque la supresión sólo reduce las alturas y el candidato vertical conserva al menos el valor a $-u$. Su cuarta norma es $O(1+u)$ por compensación de los saltos y los momentos de $f(\eta)$, o sumando los incrementos de intervalos unitarios. En consecuencia los dos errores en segunda norma son exponencialmente pequeños por Hölder. Ahora $B^{[u]}$ y $C_n^{[u]}$ son independientes **dado $A$**, pues usan restricciones disjuntas del primer reloj y sólo el segundo usa filas posteriores. Cauchy–Schwarz y la contracción de la proyección condicional demuestran la primera línea de (BordeFila).

Finalmente, $S_n-\eta_0$ tiene la ley de $S_{n-1}$ por traslación. Se desarrolla su varianza y se descompone la covarianza por condicionamiento en $A$. Esto prueba la segunda línea. En particular
$$
 \operatorname{Cov}(\eta_0,\eta_j)=\langle b,K^j b\rangle+e_{j+1}-e_j
 \qquad(j\ge1).
\tag{DosBordes}
$$
Sólo el último término se ha acotado exponencialmente.

### 30.2. Un producto escalar en el pasado y una identidad de energía

Fijemos $0<\lambda\le1/2$, $a=1-\lambda$, y
$$
 F_\lambda=(I-aK)^{-1}b
    =\lambda\sum_{n\ge1}a^{n-1}H_n .
$$
Esta resolvente ordinaria del gradiente se distingue de la resolvente positiva de $\mathsf T$ en [resolvente_entrada.md](resolvente_entrada.md). Las series convergen en segunda norma. Por (BordeFila),
$$
 \boxed{\displaystyle
 \lambda^2\sum_{n\ge1}a^{n-1}V(n)
 =2\langle b,F_\lambda\rangle-V(1)+2\lambda\sum_{n\ge1}a^{n-1}e_n .}
\tag{SusceptibilidadFila}
$$
Para obtenerla se multiplica la diferencia de varianzas por $\lambda a^{n-1}$ y se suma. La diferencia discreta aporta el segundo factor $\lambda$ del miembro izquierdo. El último término es $O_K(\lambda)$. Bajo (CU), (Objetivo) equivale a
$$
             \sup_{r\in K}\langle b,F_\lambda\rangle\le C_K
\tag{ProductoPasado}
$$
para $\lambda=2^{-l}$, $l\ge1$. En efecto (Objetivo) da la potencia cúbica por [I] (Vacio), luego $V(n)\le C_K n$ por [F] (EspP). Recíprocamente (ProductoPasado) implica $\sum_{n\le2N}V(n)\le C_K N^2$ para $N$ diádico tomando $\lambda=1/N$, pues $a^{2N}$ está separado de cero. Para $1\le m\le N$ y $N<j\le2N$ se tiene $V(m)\le2V(j)+2V(j-m)$ por suma de bloques y traslación. Promediando en $j$ y escogiendo $m\le N<2m$ resulta $V(m)\le C_K m$, con ajuste para $m=1$. Si las dos configuraciones ordenadas coinciden en $m$ sitios, sus dos sumas, de medias separadas por $m\delta$, tienen el mismo valor. Chebyshev en cada marginal, ampliando el compacto para incluir $r+\delta$, da probabilidad a lo sumo $8C_K/(m\delta^2)$. Tomar $m=\lfloor A_*/\delta^2\rfloor$, después $\delta\downarrow0$ y al final $A_*\to\infty$ demuestra el regreso a (Objetivo).

Una parte de la energía de $F_\lambda$ sí se puede calcular sin la estimación pedida. Con $B_1$ la corriente de salida reanclada, si hay potencia previa $p_0>2$,
$$
 \left|\big(\mathbb E\operatorname{Var}_N(F_\lambda(B_1)\mid A)\big)^{1/2}
        -\sqrt{e_1}\right|
 \le C_K\lambda^{1/2-1/p_0}.
\tag{RuidoResolvente}
$$
En efecto, sea $T_m(A,N)$ la predicción de la altura de la fila $m$ en tiempo cero con ancla $A(0)=0$, dados $A,N$ de la primera fila cero. Para $m\ge1$,
$$
 H_m(B_1)=B-T_m(A,N)-mr,\qquad
 \mathbb E\operatorname{Var}_N(T_m\mid A)=R_m(0)
$$
por §25.1. Restamos a ambos lados su proyección sobre $A$ y sumamos con pesos $\lambda a^{m-1}$. El término de $B$ tiene norma $\sqrt{e_1}$. El cuadrado de la norma del resto es a lo sumo $\lambda\sum_{m\ge1}a^{m-1} R_m(0)\le C_K\lambda^{1-2/p_0}$ por Jensen y $\sum_{m<L}R_m(0)\le C_K L^{2/p_0}$ de §25.3, necesidad de (Desfase) con desfase cero. La última suma se acota agrupando en tramos de longitud $\lceil1/\lambda\rceil$ y sumando la serie exponencial por una potencia. Esto demuestra (RuidoResolvente).

Al tomar normas en $F_\lambda-b=a K F_\lambda$ se obtiene
$$
 2\langle b,F_\lambda\rangle
 =\|b\|_2^2+(1-a^2)\|F_\lambda\|_2^2
       +a^2\mathbb E\operatorname{Var}_N(F_\lambda(B_1)\mid A) .
$$
Como $V(1)=\|b\|_2^2+e_1$, queda
$$
 2\langle b,F_\lambda\rangle
 =V(1)+(1-a^2)\|F_\lambda\|_2^2
                  +O_K(\lambda^{1/2-1/p_0}).
\tag{EnergiaPasado}
$$
Así la varianza que aporta la fila nueva a la resolvente está acotada aun en un hipotético fallo de la potencia tres. El término que falta es $\lambda\|F_\lambda\|_2^2$. Esta separación impide justificar (ProductoPasado) usando sólo la cota de varianza condicional de una transición.

## 31. Una prueba con la cadena reversible de dos salidas

**Resultado condicional bajo (CU).** Seguimos trabajando con el pasado temporal hasta cero de una sola corriente de entrada $A$ en el equilibrio ordinario, con el operador $K$ de §30. Sea $B_1$ la salida reanclada de la fila de reloj $N$ independiente. Introducimos
$$
 \phi(A)=\mathbb E_N f(A(0)-(U_N A)(0))-v,\qquad
 P=K^*K,\qquad
 \mathcal D(g)=\mathbb E\operatorname{Var}_N(g(B_1)\mid A)
              =\langle g,(I-P)g\rangle .
$$
Aquí $v=v(r)$ y $K^*$ es el adjunto en la ley del **pasado**. El operador $P$ es de Markov, autoadjunto, positivo semidefinido y de norma uno. Su pareja de transición estacionaria se realiza tomando dos salidas independientes dada la misma entrada. En efecto el producto medio de dos funciones evaluadas en ellas es $\langle Kf,Kg\rangle$. No hace falta describir explícitamente la ley de la entrada dada una salida.

Basta la siguiente estimación localmente uniforme para demostrar (Objetivo),
$$
 \boxed{\displaystyle
      \sum_{j\ge0} 2^{j/4}\|P^{2^j}\phi\|_2 <\infty .}
\tag{DosSalidas}
$$
Por uniformidad entendemos aquí una cota sobre el supremo en la pendiente de la suma. En particular basta $\|P^m\phi\|_2\le C_K m^{-\alpha}$ con **cualquier $\alpha>1/4$**. El hecho de que la tasa con el operador ordinario $K^m$ se pueda obtener por otro argumento (§31.4) no se traslada automáticamente a $(K^*K)^m$.

### 31.1. Una diferencia con ruido pequeño

Para $0<\lambda\le1$ definimos
$$
 L_\lambda(A)=\int_{-\infty}^0 e^{\lambda s}(dA(s)-v\,ds),
 \qquad T_\lambda=\lambda\|L_\lambda\|_2^2 .
$$
Los momentos de los incrementos en intervalos unitarios son localmente uniformes por compensación, estacionariedad y los momentos de $f(\eta)$. Por ejemplo para el cuarto momento se usa $(\sum_{i=1}^l x_i)^4\le l^3\sum_i x_i^4$ y Mecke en el reloj local, con Cauchy–Schwarz para el conteo de marcas y $f^4$ antes de la inserción. Esto justifica las integrales y sus truncamientos en segunda norma para cada $\lambda$.

Primero se tiene
$$
               |T_\lambda-\langle\phi,L_\lambda\rangle|\le C_K .
\tag{FlujoPasado}
$$
En efecto el promedio exponencial en la salida tiene deriva continua $-\lambda L_\lambda-v$ entre marcas y saltos de amplitud $f(\eta)$, con $\eta=A-U_N A$ antes de la marca. Estacionariedad, regla de cuadrados y compensación en tiempo ordinario dan
$$
 T_\lambda=\mathbb E[(f(\eta(0))-v)L_\lambda(B_1)]
                      +\tfrac12\mathbb E f(\eta(0))^2 .
$$
Se puede usar la filtración que incluye toda la corriente de entrada y el pasado del reloj. La igualdad de los marginales de $B_1$ y $A$ se usa después de compensar. Por integración por partes,
$$
 L_\lambda(B_1)-L_\lambda(A)
     =-\eta(0)+\lambda\int_{-\infty}^0 e^{\lambda s}\eta(s)\,ds .
\tag{PartesPasado}
$$
El extremo inferior desaparece en segunda norma por estacionariedad. La diferencia tiene segunda norma a lo sumo $2\|\eta(0)\|_2$, lo que permite sustituir la salida por la entrada a costo acotado. Esto da (FlujoPasado).

Lo que mejora al restar dos escalas es la energía de una transición. Para $0<\lambda\le1/2$ se cumple
$$
       \boxed{\mathcal D(L_\lambda-L_{2\lambda})\le C_K\lambda .}
\tag{RuidoEscala}
$$
En efecto, al restar (PartesPasado) desaparece la evaluación en cero y queda la integral de $\eta$ contra $w(s)=\lambda e^{\lambda s}-2\lambda e^{2\lambda s}$ para $s\le0$. Para $s<t\le0$,
$$
 \mathbb E|\operatorname{Cov}_N(\eta(s),\eta(t)\mid A)|
                          \le C_K e^{-c_2(t-s)} .
$$
Se reemplaza $\eta(t)$ por su versión iniciada en gradiente cero a tiempo $s$, de error en segunda norma exponencial por §30.1. Esta versión es independiente de $\eta(s)$ dada la entrada. Se aplica Cauchy–Schwarz a la covarianza restante. Así la varianza condicional media de la integral es a lo sumo
$$
 C_K\int_{-\infty}^0\!\!\int_{-\infty}^0
             |w(s)w(t)|e^{-c_2|t-s|}\,ds\,dt
          \le C'_K\|w\|_2^2\le C''_K\lambda .
$$
No se ha usado una hipótesis de descorrelación de la corriente en tiempos separados.

### 31.2. Prueba espectral del criterio

Sea $E_j$ el proyector espectral de $I-P$ sobre $(2^{-j-1},2^{-j}]$, $j\ge0$. El teorema espectral da
$$
 \sum_{j\ge0} 2^{j/4}\|E_j\phi\|_2\le C_K
$$
bajo (DosSalidas). En efecto para $j\ge1$ en esa banda $P^{2^j}$ tiene multiplicador al menos $(1-2^{-j})^{2^j}\ge1/4$, y para $j=0$ basta $\|\phi\|_2$. La proyección de $\phi$ sobre el núcleo de $I-P$ es nula por (DosSalidas).

Pongamos $\lambda_k=2^{-k}$, $M_l=\max_{0\le k\le l}T_{\lambda_k}$. Para $1\le k\le l$, por norma ordinaria y por (RuidoEscala), respectivamente,
$$
 \|E_j(L_{\lambda_k}-L_{\lambda_{k-1}})\|_2
       \le C_K\min\{2^{k/2}\sqrt{M_l},\,2^{(j-k)/2}\}.
$$
Para cada $j$ la suma en $k$ de estos mayorantes es a lo sumo $C_K 2^{j/4}(1+M_l)^{1/4}$. Basta extender la suma a todos los enteros usando $1+M_l$ en el primer término, y dividir en $k=(j-\log_2(1+M_l))/2$. Por tanto al telescopar desde $L_1$ y usar (FlujoPasado) obtenemos
$$
 M_l\le C_K+C_K (1+M_l)^{1/4}
                 \sum_{j\ge0}2^{j/4}\|E_j\phi\|_2 .
$$
El lado derecho se controla con una potencia estrictamente menor que uno de $1+M_l$. Esto prueba $\sup_l M_l\le C_K$.

Para volver a (Objetivo), el proceso estacionario $L_\lambda(\theta_u A)$ satisface
$$
 A(t)-A(0)-vt=L_\lambda(\theta_t A)-L_\lambda(A)
                  +\lambda\int_0^t L_\lambda(\theta_s A)\,ds .
$$
Con $\lambda$ diádico entre $1/(2t)$ y $1/t$ resulta una segunda norma $O_K(\sqrt t)$ para $t\ge1$. A tiempo $t=n/c$, $c=v'(r)$, [G] (TrQ) da el mismo orden para la suma centrada de $n$ gradientes. Para esta aplicación basta la cota de error $O_K(\sqrt t)$, que también se deduce de la estimación de déficit y exceso en la característica de §25.3 con la potencia previa $p_0>2$. La dirección $c$ permanece en un compacto interior de $(0,1)$. El argumento de Chebyshev de §30.2 termina la prueba condicional.

### 31.3. Control cuantitativo por debajo del umbral

Supongamos $\|P^m\phi\|_2\le C_K m^{-\alpha}$ con $0<\alpha\le1/4$. Entonces
$$
 \left\|\sum_{i=1}^n(\eta_i-r)\right\|_2\le C_K
 \begin{cases}
    n^{(1-\alpha)/(1+2\alpha)}, &\alpha<1/4,\\
    \sqrt n\,(\log(2+n))^{2/3}, &\alpha=1/4.
 \end{cases}
\tag{UmbralReversible}
$$
En efecto $\|E_j\phi\|_2\le C_K2^{-j\alpha}$ y tampoco hay componente en el núcleo. Esta vez para cada $k$ se suma primero en $j$ el mínimo de §31.2, cortando en $j=2k+\log_2(1+M_l)$, con el factor $2^{-j\alpha}$. Se obtiene
$$
 |\langle\phi,L_{\lambda_k}-L_{\lambda_{k-1}}\rangle|
       \le C_{K,\alpha}\,2^{k(1/2-2\alpha)}
                           (1+M_l)^{1/2-\alpha}.
$$
Al sumar en $k$ y resolver la desigualdad para $M_l$ resulta $M_l\le C_{K,\alpha}2^{l(1-4\alpha)/(1+2\alpha)}$ si $\alpha<1/4$, y $M_l\le C_K(1+l)^{4/3}$ en el extremo. Se concluye como al final de §31.2. Para $\alpha<1/4$ la potencia de distancia que esto daría por Chebyshev es $(1+2\alpha)/(3\alpha)$. La mejora respecto de una potencia previa $p_0$ requiere $\alpha>(p_0-1)/(p_0+5)$. No se ha probado esa hipótesis para $P$.

### 31.4. La tasa con la cadena ordinaria y el costo de cambiar de cadena

**Lema bajo (CU).** Sea $2<p_0\le3$ una potencia disponible de presión en una ampliación compacta, $\zeta=(p_0-1)/(2p_0)$. Para $1\le q<\infty$ y $0<\epsilon<\zeta$,
$$
 \boxed{\displaystyle
 \|K^m\phi\|_q+\|K^m b\|_q\le C_{K,q,\epsilon}(1+m)^{-\zeta+\epsilon}.}
\tag{PrediccionFuerte}
$$
La estimación de primera norma sin $\epsilon$ para la tasa aparece en [prediccion_fila.md](prediccion_fila.md) §3. Para las normas superiores es importante encajar la **predicción** entre medias deterministas.

En efecto, la fila cuyo gradiente se consulta es $m$, con entrada en $-1$. Tomamos $s=m/4$ y $d=m^{-\zeta+\epsilon}$, para $m$ suficientemente grande. En $-s$ iniciamos dos equilibrios independientes del proceso original a pendientes $r\pm d$. Desde entonces usan los relojes originales de las filas no negativas, y relojes auxiliares independientes de todo el original en las filas negativas. Cada uno de sus dos gradientes finales en $m$ es independiente de la corriente $A$ de la fila $-1$ por unilateralidad. Sus medias y las de sus tasas son respectivamente $r\pm d$ y $v(r\pm d)$.

Salvo un evento de probabilidad $O_l(m^{-l})$ para cualquier $l$ fijo estos gradientes encierran al original. Para comprobarlo usemos primero los relojes originales también en las filas negativas de la losa. El cambio afecta a las alturas finales necesarias en las comparaciones sólo si hubo una cadena desde las filas negativas hasta $m-1$ en tiempo $s$, de probabilidad exponencial por el cono de Poisson. En la losa común aplicamos [G] (OriM) en el régimen de presión $p_0$ a cada uno de los tres perfiles y a los destinos $m-1,m$. Los orígenes distan a lo sumo $\kappa sd/4$ de sus centros salvo el error indicado, pues $sd/s^{1-\zeta}\asymp m^\epsilon$. Aquí $\kappa$ es la constante inferior de (CU). Los centros del comparador superior quedan al menos $\kappa sd-1$ a la izquierda de los correspondientes al perfil original, aun usando extremos opuestos. Los del inferior quedan a la derecha. Por cruce e intercambio de colas en los caminos que llegan a destinos vecinos se obtiene el orden. En detalle, para el superior se toma su camino hacia $m$ y el del original hacia $m-1$. Al intercambiar desde el encuentro se obtienen dos candidatos cuya suma de alturas conserva el valor anterior, de donde el incremento de izquierda a derecha del superior es a lo sumo el del original. El mismo argumento ordena al inferior. Las hojas de la losa que se usan en cada proceso son independientes de su perfil de arranque.

Proyectamos ahora en el pasado de $A$ usando los comparadores con relojes auxiliares. El ancho entre sus predicciones deterministas es $O(d)$ por Lipschitz de $v$. El costo en norma $q$ de las excepciones es $O_l(m^{-l/(2q)})$ por contracción, Hölder y los momentos uniformes de orden $2q$ de los gradientes. Esto demuestra (PrediccionFuerte) para los dos observables, pues $f$ es creciente. En particular se dispone de un exponente **estrictamente mayor que $1/4$** para la cadena ordinaria eligiendo $p_0>2$ por [G] (Pol) y luego $\epsilon$ pequeño.

**Una condición suficiente de propagación.** Sea $g_\lambda=L_\lambda-L_{2\lambda}$. Si para algún $\beta<4\zeta-1$ no negativo se tuviera, uniformemente en $\lambda$ diádico e índices $m$ diádicos,
$$
 \sum_{j=m}^{2m-1}\mathcal D(K^j g_\lambda)
                       \le C_K\lambda m^{1+\beta},
\tag{PropagarRuido}
$$
se deduciría (Objetivo) sin (DosSalidas). En efecto para $M$ diádico se telescopa
$$
 \langle\phi,g_\lambda\rangle-\langle K^M\phi,K^M g_\lambda\rangle
 =\sum_{j<M}\langle K^j\phi,(I-P)K^j g_\lambda\rangle .
$$
En cada bloque de $m$ a $2m-1$ la suma de las energías de $K^j\phi$ es a lo sumo $\|K^m\phi\|_2^2$ por telescopado. Se aplica Cauchy–Schwarz y se suma en los bloques, usando (RuidoEscala) en $j=0$. Con $\theta=\zeta-\epsilon>(1+\beta)/4$ y la notación de §31.2 resulta
$$
 |\langle\phi,g_\lambda\rangle|\le C_K\big(
       M^{-\theta}\lambda^{-1/2}\sqrt{M_l}
          +\sqrt\lambda\, M^{(1+\beta)/2-\theta}\big),
 \qquad\lambda=\lambda_k,\quad 1\le k\le l .
$$
En esta fórmula $M$ es una cantidad de iteraciones y $M_l$ el máximo de las varianzas normalizadas. Tomando $M$ diádico comparable a $\lambda^{-2/(1+\beta)}$, el lado derecho queda acotado por $C_K(1+\sqrt{M_l})\lambda^{2\theta/(1+\beta)-1/2}$. Para que el exponente sea positivo basta $\theta>(1+\beta)/4$. Así se dispone de todo el rango
$$
                 0\le\beta<4\zeta-1
\tag{RangoPropagar}
$$
eligiendo $\epsilon$ con $\theta>(1+\beta)/4$. Al sumar en las escalas $k$ se acota $M_l$ como en §31.2.

La desigualdad $\mathcal D(Kg)\le\mathcal D(g)$ no se sigue de la contracción de $K$. Por ejemplo para el desplazamiento hacia la izquierda en $\ell^2(\mathbb N_0)$ con $K e_0=0$, $K e_{j+1}=e_j$, se tiene $\mathcal D(e_1)=0$ y $\mathcal D(K e_1)=1$. Esto sólo descarta una deducción formal. Más abajo se examina el costo real en la cola.

### 31.5. El costo exacto de propagar la energía ordinaria

Se usa $\mathscr L_j$ para el área condicional denotada por $L_j$ en §25.4, a fin de distinguirla del promedio exponencial $L_\lambda$. Para cada $j\ge0$ fijo,
$$
 \boxed{\displaystyle
 \sup_{0<\lambda\le1/2}
       \frac{\mathcal D(K^j g_\lambda)}{\lambda}
 =\lim_{\lambda\downarrow0}
       \frac{\mathcal D(K^j g_\lambda)}{\lambda}
 =\frac16\,\mathbb E\mathscr L_j^2 .}
\tag{CostoPropagar}
$$
Para verlo recordemos $Z_j(s)$ de §25.1, la diferencia al revelar el reloj completo de la primera fila nueva en la altura a distancia $j$ de esa fila. Se puede efectuar la proyección en la corriente de salida en vez de toda la historia revelada al predecir **incrementos** posteriores. Al condicionar en $A,N$ la predicción de $g_\lambda$ de la fila $j$ es $K^j g_\lambda(B_1)$. Al condicionar en $A$ se obtiene el mismo predictor promediado en $N$. Por lo tanto su diferencia es
$$
       -\int_{-\infty}^0 w(s) Z_j(s)\,ds ,
 \quad w(s)=\lambda e^{\lambda s}-2\lambda e^{2\lambda s}.
$$
En efecto se integra por partes la predicción de los incrementos de altura. El peso original $e^{\lambda s}-e^{2\lambda s}$ es cero en cero. En el extremo inferior el peso desaparece, usando la segunda norma estacionaria de $Z_j$ o las cotas lineales de las alturas ancladas. La proyección se justifica primero en tiempos finitos y luego en segunda norma. El dato futuro de $A$ o $N$ no cambia la predicción ya que los relojes ocultos son independientes y sólo se piden incrementos hasta cero.

Sea $w_1(s)=(e^s-2e^{2s})\mathbf1_{\{s\le0\}}$. Por estacionariedad y el cambio de escala,
$$
 \frac{\mathcal D(K^j g_\lambda)}{\lambda}
   =\int_{\mathbb R} R_j(|u|)
          \left(\int_{\mathbb R}w_1(s)w_1(s+\lambda u)\,ds\right)du .
$$
La integral interior tiene módulo a lo sumo $\|w_1\|_2^2=1/6$ y converge a ese valor por continuidad de las traslaciones en segunda norma. El resto del integrando es no negativo e integrable con integral $\mathbb E\mathscr L_j^2$ por (UnaFila), (AreaFila) y (AreaTandem) con la potencia inicial de [G]. Se concluye por convergencia dominada. El supremo también se alcanza en el límite si sólo se usan escalas diádicas.

En particular, con uniformidad en todas las escalas temporales, (PropagarRuido) para $\beta=(5-p)/(2p)$ **equivale** a la potencia $p$, $2<p\le3$. Para la necesidad se aplica el mayorante de (CostoPropagar) y (AreaTandem). Para la suficiencia se pasa primero al límite a $m$ fijo y se suman los bloques diádicos de filas, incluyendo la fila cero por (RuidoEscala), para recuperar (AreaTandem). El rango de (RangoPropagar) queda estrictamente por debajo de $1/3$, incluso tomando $p_0=3$ y manteniendo la desigualdad estricta. En particular la hipótesis de propagación suficiente del §31.4 ya implicaría la cota cúbica por (CostoPropagar). La demostración por telescopado no la obtiene de la potencia previa. Esto explica el interés de la cadena $P$ de dos salidas, para la que (RuidoEscala) se usa una sola vez.

### 31.6. Decaimiento demostrado para la cadena de dos salidas

Con $p_0,\zeta,\epsilon$ de §31.4 sí se tiene localmente
$$
 \boxed{\displaystyle
 \|P^m\phi\|_2+\|P^m b\|_2
        \le C_{K,\epsilon}(\log(2+m))^{-\zeta+\epsilon}.}
\tag{DosSalidasLog}
$$
En el pasado de la corriente ordinaria $B_1$ sea $\Pi_u$ la proyección sobre los incrementos hasta $-u$, sin incluir el valor de la corriente anclada en cero en $-u$. Para toda $g\in L^2(\pi_r)$ del pasado vale
$$
 \|(I-\Pi_u)g\|_2^2\le 2e^u\mathcal D(g).
\tag{SilencioSalida}
$$
Formamos dos salidas con la misma entrada y el mismo reloj hasta $-u$, y con relojes independientes en $(-u,0]$. La media del cuadrado de la diferencia de $g$ es dos veces la media de su varianza condicional dados la entrada y el reloj temprano. Esta media de la varianza es a lo sumo $\mathcal D(g)$. Si el segundo reloj no tiene marcas en el último intervalo, la segunda salida es simplemente la extensión constante del pasado de la primera, reanclada. Este suceso es independiente de la primera salida y tiene probabilidad $e^{-u}$. La versión así extendida tiene ley absolutamente continua respecto de la ordinaria, pues se obtiene por condicionamiento en un suceso de probabilidad positiva. Se conserva esa parte del cuadrado y se usa el carácter óptimo de la proyección sobre los incrementos tempranos.

Para $h=\phi$ o $h=b$ se tiene
$$
       \|\Pi_u h\|_2\le C_{K,\epsilon}(1+u)^{-\zeta+\epsilon}.
\tag{AntiguoSalida}
$$
Al aplicar $h$ a la corriente de una fila se predice el observable centrado correspondiente en la fila siguiente. Por torre basta proyectar ese observable en la historia del sistema hasta $-u$. Usamos los dos comparadores de §31.4 con $s=u$ y $d=u^{-\zeta+\epsilon}$ para $u$ grande. Se empiezan con perfiles independientes de la historia y se aplican los mismos relojes de la losa en **todas** las filas. Los comparadores son ahora independientes de la historia hasta $-u$ sin sustituir relojes de ninguna fila. La prueba por cruce y el costo de las excepciones siguen siendo los mismos, lo que demuestra (AntiguoSalida).

Para $m\ge1$ tomemos $g=P^{2m}h$. Por el teorema espectral
$$
 \sqrt{\mathcal D(g)}\le C m^{-1/2}\|P^m h\|_2,\qquad
 \|g\|_2\le\|P^m h\|_2 ,
$$
pues $\sup_{0\le z\le1}(1-z)z^{2m}\le C/m$. Al calcular $\|P^m h\|_2^2=\langle h,g\rangle$ y separar por $\Pi_u$ las dos estimaciones anteriores dan, tras dividir si la norma es positiva,
$$
 \|P^m h\|_2
    \le C_{K,\epsilon}(1+u)^{-\zeta+\epsilon}
                          +C_K e^{u/2}m^{-1/2}.
$$
Elegimos $u=(\log m)/2$. Esto prueba (DosSalidasLog). La pérdida exponencial en (SilencioSalida) procede de imponer el silencio del reloj durante todo el intervalo. No se ha demostrado que sea el costo óptimo. El resultado logarítmico no satisface (DosSalidas).

## 32. Una fluctuación que no se predice desde un semieje

**Resultado parcial bajo (CU).** Supongamos disponible una potencia de presión $2<p\le3$ en una ampliación del compacto interior de pendientes. Escribimos
$$
 \xi=\frac{p+1}{2p},\qquad \sigma=\frac{1/\xi-1}{2}
                                 =\frac{p-1}{2(p+1)}.
$$
En particular se puede elegir $\sigma>1/6$ por [G] (Pol). Se observa la ley ordinaria en la recta. Se probarán las siguientes afirmaciones con constantes $a,\pi>0$ y un umbral inferior uniformes en la pendiente.

1. Para cualquier predictor real $Z$ medible en los gradientes de $(-\infty,0]$ a tiempo cero y $n$ suficientemente grande,
$$
 \mathbb P\{|h_0(0)-h_n(0)-Z|>a n^\sigma\}\ge\pi .
\tag{ExteriorIzquierdo}
$$
Lo mismo vale con un predictor medible en los gradientes de $[n+1,\infty)$. Cada afirmación usa un solo semieje.

2. Sean $A$ la corriente ordinaria de una fila y $0<\epsilon\le1/8$. Para $T$ grande definamos
$$
 W_T(A)=\frac{1}{\epsilon T}
     \left(\int_{-\epsilon T}^0 A(s)\,ds-
              \int_{-T}^{-T+\epsilon T} A(s)\,ds\right).
$$
Para todo predictor $Z$ medible en los incrementos de $A$ anteriores a $-T$,
$$
 \mathbb P\{|W_T(A)-Z|>a T^\sigma\}\ge\pi .
\tag{ExteriorTiempo}
$$
La estimación de probabilidad es uniforme en $\epsilon$. Vale también para $A(0)-A(-T)$.

3. En particular, para $\epsilon$ fijo, el costo de una mejora de (SilencioSalida) satisface
$$
 \boxed{\displaystyle
 \|(I-\Pi_T)W_T\|_2^2\ge c_K T^{1/\xi-1},\qquad
 \mathcal D(W_T)\le C_{K,\epsilon} T^{-1}.}
\tag{ObstruccionSilencio}
$$
En una desigualdad que valga para **todas** las funciones, el factor de $\mathcal D$ tiene que ser al menos de orden $T^{1/\xi}$. Esto no descarta un costo polinómico mayor. Las cotas inferiores son a una escala menor que la difusiva. No se deduce de ellas (Objetivo).

La prueba retira una fracción pequeña de las marcas en una banda antigua. La pérdida de altura en la observación reciente tiene media y norma de un orden mayor que uno comparables a la escala enunciada. Para poder conservar los datos de un semieje se necesita controlar las pérdidas en la excepción de que el camino usado para proteger ese semieje visite la banda.

### 32.1. Sumas de pérdidas al borrar una marca

Trabajamos primero con una altura final en una fila y un tiempo deterministas, desde un perfil ordinario independiente de los relojes de una losa de duración a lo sumo $2L$ con $L\ge1$, con ancla fija al comienzo de la losa. Para una marca $e$ en ella llamamos $p_e$ al descenso de la altura final al borrarla. Sea $\mathcal B$ una región determinista de la losa. Para algún $q>2$,
$$
          \mathbb E\sum_{e\in\mathcal B}p_e^q\le C_K L .
\tag{BorrarRecta}
$$
Aquí y en las sumas de esta sección se sobreentiende la intersección con las marcas. Por Mecke basta (Mascara) de §8.1 en la recta con máscara de soporte finito arbitrario, pues al cortar en el tiempo de prueba las filas con acceso al destino son finitas casi seguramente por el cono. El perfil directo anterior es ordinario en gradientes e independiente de esa máscara de los relojes posteriores. El incremento de la altura al añadir la marca es exactamente $p_i^I$ de §8.1, o cero si la fila no tiene acceso.

Detallamos la extensión de (Mascara). Para una máscara fija de soporte finito no vacío se conservan $M_d(s),X_j,Y_j,A_j$ de §8.1, sin torsión, con $v$ en lugar de $v_L$. El aumento medio de $M_d$ por tiempo es $v$, pues tras restar una altura de referencia se obtiene una función integrable de los gradientes estacionarios. Por compensación $\mathbb E\sum_i p_i^I=v$. El argumento de giro sigue valiendo, ya que $M_{-1}(s)-M_0(s)$ tiene media cero y su parte positiva está acotada por $1+|r|+\sum_i p_i^I$. Así $\mathbb E|M_d(s)-M_l(s)|\le C|d-l|$. Para dos observaciones a distancia temporal $u$ grande cuyos giros satisfacen $|l-d-cu|\le3$, $c=v'(r)$, se conecta al ganador inicial con su sitio trasladado. En acceso, el déficit frente a la tangente tiene norma de orden $Q$ a lo sumo $C_Q u^{1/p}$ para todo $Q$ fijo por [F] (Pu), (ParPu), con $b_*\asymp u^{-1/p}$ y $M_*\asymp b_*^{p-3}$ como en §25.3. Se elige la constante de $b_*$ pequeña para la restricción de duración. El desplazamiento del ganador es determinista y los relojes posteriores son nuevos. En falta de acceso, de probabilidad condicional exponencial por el cono y $c<1$ con margen, se usa $M_l(s+u)\ge M_l(s)$ y la cota de giro. El exceso medio de la caída centrada por encima de $z/4$ es entonces a lo sumo
$$
             C_Q u^{Q/p}z^{1-Q}+C_B u^{-B}.
$$
Para fijar los márgenes del telescopado se toman $0<d_*<1/4$ con $p-2d_*>2$, $J=\lfloor z^{p-d_*}\rfloor$, $l_*=\lceil z^{d_*}\rceil$. Para todos los pares ordenados de extremos de celdas a distancia al menos $l_*-1$, la suma de los excesos anteriores tiene esperanza $O(1)$ al elegir $Q,B$ grandes, pues hay $O(J^2)$ pares y $u\le J$. Se conservan en una clase módulo $l_*$ las celdas con $A_j>z$ y $l_*\le j\le J-l_*-1$. Entre ellas y hacia los extremos hay una caída más que celdas conservadas. Dentro de cada celda el incremento centrado es $A_j-v$. Por telescopado el incremento centrado total es al menos la mitad de la suma de esos $A_j$, menos $z/4$ y la suma de excesos. Tiene media cero. Tomando la clase con más celdas interiores antes de seleccionar, la ley de $A_j$ es común por estacionariedad y resulta
$$
 \mathbb E[A_0\mathbf1_{\{A_0>z\}}]\le C z^{1-p+2d_*}.
$$
La suma de los saltos mayores que $z$ de la celda cero no excede al integrando. Por compensación e integración en $z$ se obtiene la cota de máscara con cualquier $2<q<p-2d_*$. Las estimaciones son independientes del soporte. Esto prueba (BorrarRecta).

Además la cantidad de términos positivos está acotada por las marcas cobradas por una sola trayectoria óptima. Hacia atrás desde el destino la próxima marca en su fila tiene espera exponencial de tasa uno. En ella se elige permanecer o ir a la fila precedente. Para cada palabra fija de $l$ decisiones las esperas sucesivas son independientes por incrementos nuevos hacia atrás. Por unión la probabilidad de que algún camino haga $l$ cobros es a lo sumo $2^l\mathbb P(\operatorname{Pois}(2L)\ge l)$. En particular el conteo máximo tiene norma $O_k(L)$ a cualquier orden fijo $k$. Por Hölder primero en la suma y luego en el ambiente, para $b=1,2$ y $1<d<q/2$,
$$
 \left\|\sum_{e\in\mathcal B}p_e^b\right\|_d\le C_{K,d} L .
\tag{BorradoTotal}
$$
En efecto basta elevar la cantidad de términos a $1-b/q$ y la suma de $p_e^q$ a $b/q$ y usar $bd/q<1$.

### 32.2. Adelgazamiento en una banda de relojes

En ambos problemas escribimos $T$ para la separación, que en (ExteriorIzquierdo) es el entero $n$. Fijamos $L=\alpha T^{1/\xi}$ con $\alpha>0$ pequeño constante. Para $T$ suficientemente grande tenemos $L\ge2T$. Se parte del equilibrio en $-2L$. Consideramos una fila objetivo $x$ y se interviene en la región
$$
 \mathcal B=\{(i,-u): L\le u\le 2L,\quad |i-(x-cu)|\le d_0 T\},
 \qquad d_0=c/4 ,
$$
con $c=v'(r)$ y $d_0=c/4$. Su volumen $V$ en conteo por Lebesgue es comparable a $LT$ con constantes uniformes porque las velocidades se mantienen en un compacto interior de $(0,1)$.

Sea $Y$ la altura en $(x,0)$, o el promedio de alturas en $x$ para $-\epsilon T\le s\le0$. Con el mismo anclaje al inicio de la losa escribimos $U$ para la altura en $(x+n,0)$ o $(x-n,0)$ en el problema espacial, y para el promedio en $x$ entre $-T$ y $-T+\epsilon T$ en el temporal. Para el incremento puntual temporal tomamos los extremos de los intervalos en $0,-T$. Sean $F_Y,F_U$ las sumas de las pérdidas al borrar una marca de $\mathcal B$ para las respectivas variables. Bajo la ley ordinaria, con $\delta_*>0$ arbitrario fijo y tomando $\alpha$ suficientemente pequeño,
$$
 \mathbb E F_Y\ge (v-\delta_*)L,\qquad
 \mathbb E F_U\le\delta_* L .
\tag{DosBandasBorrado}
$$
En efecto por Mecke para un destino $(y,s)$ la primera media de la suma se calcula integrando en $u$ la suma sobre la banda de las respuestas $a_{y-i}(u+s)$ de [flujo_insercion.md](flujo_insercion.md) §1, con respuesta cero para índices negativos. Por (FlujoInsercion) la suma sin restricción es $v$. A lo largo del intervalo de $Y$, el centro $y-c(u+s)$ de esas respuestas queda a distancia al menos $cT/8$ del exterior de la banda. A lo largo del de $U$ queda a distancia al menos $cT/2$ de la banda. La anchura natural $(u+s)^\xi$ es a lo sumo $(2\alpha)^\xi T$. Se aplica (TuboInsercion) de esa nota, donde el paso de localización de óptimos a suma de respuestas usa (ReferenciaInsercion). En particular para una máscara fija se aplica el generador al exceso positivo del máximo lejano sobre el candidato de referencia. Los aumentos en el conjunto lejano dominan las ganancias allí y la única disminución posible ocurre en la referencia. Así se evita una unión sobre el largo de la banda. Se integra en los destinos de cada promedio.

Damos tiempos de vida exponenciales de tasa uno independientes a las marcas presentes en $\mathcal B$, sin modificar las otras. El parámetro de vida $z$ es auxiliar y no es el tiempo físico de la deposición. Usamos la notación $\omega_z$ para los relojes que sobreviven, con la misma entrada al tiempo $-2L$. Fijamos $0<\kappa\le1$ y $z_*=\kappa/\sqrt V$. Para $0\le z\le z_*$ la ley de $\omega_z$ respecto de la original tiene densidad
$$
 R_z=\exp\{(1-e^{-z})V-z\,N(\mathcal B)\}.
$$
Para todo orden finito $l\ge1$ se tiene $\|R_z\|_l\le C_l$ y $\|R_z-1\|_l\le C_l\kappa$ para $V\ge1$. Para la primera estimación se usa la transformada de Poisson y la cancelación del término lineal del exponente. Para la segunda se integra la derivada $(e^{-z}V-N(\mathcal B))R_z$, cuya norma de orden $l$ es a lo sumo $C_l\sqrt V$ por Hölder y los momentos del conteo centrado.

Escribamos $D_Y=Y(\omega_0)-Y(\omega_{z_*})$ y análogamente $D_U$. Las dos pérdidas son no negativas. En la filtración de supervivencia, conocida la configuración original, el compensador de la pérdida acumulada de $Y$ es $\int_0^z F_Y(\omega_w)\,dw$ y el corchete predecible de la parte martingala integra la suma de los cuadrados de las pérdidas individuales en la configuración sobreviviente. Son las fórmulas de salto de una cadena que elimina a tasa uno cada marca viva. El espacio es finito dada la configuración inicial en la banda y los valores de los relojes exteriores. Por (BorradoTotal) y Jensen para los promedios, la primera suma tiene norma de algún orden $d>1$ a lo sumo $C L$ bajo la ley ordinaria, y lo mismo vale para la segunda suma. Estas estimaciones y las de $R_z$ muestran que
$$
 \mathbb E(D_Y-D_U)\ge z_* L(v-2\delta_*-C\kappa),\qquad
 \|D_Y\|_{d'}\le C_K\big(z_* L+\sqrt{z_* L}\big)
\tag{CostoAdelgazar}
$$
para algún $1<d'<\min(d,2)$. En la primera cota cada media del compensador cambia en a lo sumo $C\kappa L$ por Hölder. En la segunda se usa $\|F_Y(\omega_w)\|_{d'}\le C L$ por cambio de densidad, y la media del corchete queda acotada por $Cz_* L$. Como $z_* L\asymp_K \kappa\sqrt{L/T}$ tiende a infinito, la segunda cota queda en $C_K z_* L$ para $T$ grande, con constante independiente de $\alpha,\kappa$. Será suficiente $d'>1$.

### 32.3. Protección del semieje y conclusión

En el problema espacial para predictores a la derecha se usa $x=0$ y el destino protegido es $(n,0)$. Para predictores a la izquierda usamos $x=n$ y el destino protegido es $(0,0)$. En el problema temporal el destino protegido es $(x,-T)$. Hay un evento $E$ de la configuración original con $\mathbb P(E^c)$ arbitrariamente pequeña para $\alpha$ suficientemente pequeño, en el que **todos los datos del predictor** son idénticos en $\omega_0$ y $\omega_{z_*}$, cualquiera que sea el adelgazamiento.

Para verlo, elegimos en la losa un óptimo desde el perfil inicial hasta el destino protegido. Por [G] (TubM), con probabilidad de fallo tan pequeña como se desee, durante el intervalo de la banda está a distancia menor que $cT/4$ de su característica. La duración hasta el destino está entre $L$ y $2L$, y se aplica (TubM) con parámetro al menos $c_{\min}/(4(2\alpha)^\xi)$, donde $c_{\min}$ es el ínfimo positivo de las velocidades en el compacto. Esa estimación es para el óptimo entero. Se obtiene de (OriM) en celdas diádicas de la losa con tolerancias proporcionales a $2^{-j/4}$ y una malla de destinos de ese mismo paso relativo. La potencia de los errores de (OriM) se toma suficientemente grande, pues $\xi\ge2/3$. En cada celda el perfil inicial tiene gradientes de equilibrio y los relojes posteriores son nuevos. Como la característica del destino protegido dista $n=T$ o $cT$ de la recta central, ese camino queda estrictamente del lado requerido de la banda.

En el caso espacial con protección a derecha, para cada destino más a la derecha puede escogerse un óptimo que quede a la derecha del anterior, usando el máximo de las dos trayectorias por intercambio. Las primas iniciales se permutan conservando la suma. Para la protección a izquierda se usa el mínimo. En el caso temporal, al tiempo de cualquier destino anterior en la misma fila el camino largo está débilmente a la izquierda de esa fila. Su prefijo es óptimo hasta el punto que ocupa. Por el mismo intercambio se puede escoger un óptimo hacia ese destino anterior que esté débilmente a la derecha del prefijo. Así las alturas anteriores hasta $-T$ se conservan, porque esos caminos no utilizan las marcas retiradas y suprimir marcas no puede aumentar el máximo. Antes de $-2L$ no hay cambios. Para los incrementos de todo el pasado bastan tiempos racionales y extremos por continuidad a derecha. En cada caso se ha conservado el semieje simultáneamente. En el temporal el segundo promedio que define $U$ puede incluir tiempos posteriores a $-T$. Para él usamos el mayorante de (DosBandasBorrado), sin afirmar que esté intacto.

Sea $F=Y-U$ o su opuesto, con el signo necesario para el enunciado. Para los predictores elegimos una versión como función de los datos indicados, válida también bajo la ley adelgazada por continuidad absoluta. Si ambos errores son a lo sumo $b z_* L$ en el evento $E$, entonces $D_Y-D_U\le 2b z_* L$. En todo el espacio $D_Y-D_U\le D_Y$. Por (CostoAdelgazar) y Hölder, con $\gamma=1-1/d'>0$ y $P_*=\mathbb P(|F-Z|>b z_* L)$ en la ley ordinaria,
$$
 v-2\delta_*-C\kappa
 \le 2b+C_K\big(\mathbb P(E^c)+P_*+C P_*^{1/2}\big)^\gamma .
$$
Se usó $\mathbb E R_{z_*}^2\le C$ para el segundo error. Primero se fija $\delta_*$ pequeño y $\kappa$ pequeño, después $\alpha$ para ambas estimaciones de banda y la excepción de $E$. Se elige $b$ pequeño y se toma $T$ suficientemente grande. Como $v>1$ y las constantes de los momentos son uniformes, se deduce $P_*\ge\pi>0$. Esto prueba (ExteriorIzquierdo) y (ExteriorTiempo) porque $z_*L\asymp T^\sigma$ con esos parámetros.

Para la primera cota de (ObstruccionSilencio) tomamos $Z=\Pi_T W_T$. Para la segunda, en la transición ordinaria se tiene
$$
 W_T(B_1)-W_T(A)=\frac{1}{\epsilon T}
     \left(\int_{-T}^{-T+\epsilon T}\eta(s)\,ds
                      -\int_{-\epsilon T}^0\eta(s)\,ds\right).
$$
Las constantes de anclaje se cancelan. Como en (RuidoEscala), la media del módulo de la covarianza condicional dada $A$ de dos gradientes en la fila es exponencialmente pequeña en la separación. Basta integrar contra estos pesos para obtener $C_K/(\epsilon T)$. Concluye la prueba.

## 33. Anticoncentración para predicciones arbitrarias sin pérdida en la potencia

**Mejora de §32 bajo las mismas hipótesis.** Para cada una de las variables $F$ de (ExteriorIzquierdo) y (ExteriorTiempo), incluido el incremento temporal puntual, y cualquier predictor $Z$ allí permitido,
$$
 \boxed{\displaystyle
 \mathbb P\{|F-Z|\le h\}\le C_K(1+h)\,T^{-\sigma}
 \quad (h\ge0),\qquad
 \sigma=\frac{p-1}{2(p+1)}.}
\tag{IntervaloExterior}
$$
En el caso espacial $T=n$. La constante es uniforme para $0<\epsilon\le1/8$ en el caso de los promedios. Se usa la potencia **disponible** $p$. En particular se obtiene un exponente estrictamente mayor que $1/6$ bajo (CU) por [G] (Pol). En términos de la ley condicional dado el semieje, la estimación acota la esperanza de la mayor masa de un intervalo de radio $h$. Basta tomar el supremo sobre centros racionales con radio $h+1$, aproximándolo por un máximo finito medible, y pasar al límite. No se da una cota esencial uniforme para cada realización del semieje.

Esta prueba es independiente de las estimaciones de borrado de §32. Se utilizan [A] (Cam), la construcción ordinaria y [G] (TubM) a la potencia $p$ en el régimen de (CU). Se añaden marcas en una banda. Los testigos de que hizo falta una banda más corta se eligen **antes** de ésta.

### 33.1. Destinos y bandas deterministas

Podemos cambiar simultáneamente el signo de $F,Z$. Usamos por tanto $F=Y-U$ con $Y$ la altura o promedio que se quiere elevar en la fila $x$, y $U$ la observación a proteger. En el caso espacial con predictor a derecha se tienen $x=0$, $U=h_n(0)$, y con predictor a izquierda $x=n$, $U=h_0(0)$. Es suficiente proteger la altura que define $U$ y todas las posteriores en la dirección del semieje. En el caso temporal de promedios elegimos los dos destinos de $Y$ en $(x,-\epsilon T)$ y $(x,0)$ y como destino protegido el **último** del promedio $U$, en $(x,-T+\epsilon T)$. Al proteger todos los tiempos anteriores en la fila se preservan a la vez $U$ y los datos del predictor. Para el incremento puntual sólo se usan $(x,0)$ y $(x,-T)$. Llamemos $\mathcal V$ a esta lista de a lo sumo tres destinos.

Para cada destino $v=(y,s)\in\mathcal V$ a tiempo $-u\le s$ la característica se escribe $l_v(u)=y-c(u+s)$, $c=v'(r)$. Sean
$$
 L_j=2^{-j}T^{1/\xi},\qquad b_j=\frac{cT}{32}\,2^{-j/4},
 \qquad \xi=\frac{p+1}{2p}.
$$
Tomamos $j=0,\ldots,J$, donde $J$ es el último índice con $L_J\ge2T$. Suponemos $T$ grande. Desde la ley ordinaria a $-2L_0$ se expone el ambiente hasta el tiempo cero. Para cada destino seleccionamos de forma coherente un camino óptimo del equilibrio, usando el predecesor izquierdo en los empates. En un instante interior su prefijo también es óptimo hasta el sitio que ocupa. Denotamos por $E_j$ el suceso de que, para cada $v$ de la lista, durante $L_j\le u\le2L_j$ el sitio del camino elegido esté a distancia a lo sumo $b_j$ de $l_v(u)$. Se puede pedir la cota también para las posiciones laterales en los saltos.

Por (TubM), restringiendo los caminos a la losa que empieza a $-2L_J$,
$$
      \mathbb P(E_J^c)\le C_q\,2^{-qJ(\xi-1/4)} .
\tag{UltimaBanda}
$$
En efecto el radio dividido por $(2L_J)^\xi$ es al menos $c_*2^{J(\xi-1/4)}$ y la ley al tiempo inicial de esa losa es la ordinaria. Cada prefijo hasta ese instante ya está incorporado en el perfil de arranque. La cota vale para $q$ arbitrariamente grande. Como $2^J\asymp T^{1/\xi-1}$, es $O_K(T^{-\sigma})$.

Para $1\le j\le J$ hay un evento $D_j$ que sólo mira la información hasta $-2L_j$ y satisface
$$
 E_{j-1}^c\cap E_j\subset D_j,\qquad
             \mathbb P(D_j)\le C_q\, 2^{-qj(\xi-1/4)}.
\tag{TestigoAnterior}
$$
Para construirlo, en la losa anterior $2L_j\le u\le4L_j$ se consideran en $-2L_j$ los dos extremos enteros del intervalo que cubre $l_v(2L_j)\pm b_j$, redondeados hacia afuera, para cada $v$. Se pide que los óptimos hacia esos extremos queden dentro de la desviación $(b_{j-1}-b_j)/2$ de sus respectivas características. $D_j$ es el fallo de alguna prueba. El costo es el indicado por (TubM) en una losa de duración $2L_j$ y la razón $b_{j-1}/b_j=2^{1/4}$. El mínimo de los $b_j$ crece, así que se absorbe el redondeo para todo $j$. Los óptimos seleccionados hacia destinos intermedios quedan entre los de los extremos por monotonía. En $E_j$ el tramo anterior del camino de cada $v$ es precisamente uno de esos óptimos intermedios. Esto prueba la inclusión. Ponemos $D_0$ igual al espacio entero.

### 33.2. Variar la intensidad en una sola banda

Fijemos $j$ y usemos
$$
 \mathcal B_j=\{(i,-u):L_j<u<2L_j,\quad |i-(x-cu)|\le cT/4\},
 \qquad V_j=|\mathcal B_j|\asymp_K T L_j.
$$
En $E_j$ el camino al destino de $Y$ está dentro de la banda a lo largo de la losa y el del destino protegido está completamente fuera por el lado correcto. En la versión de promedios, los caminos a **todos** los tiempos de $Y$ están entre los dos elegidos. En efecto hacia atrás el primero de dos tiempos en la misma fila empieza en un sitio débilmente a la derecha del que ocupa en ese instante el camino del tiempo posterior. El mapa que lleva atrás los sitios preserva el orden en cada marca. Esto prueba la afirmación con el desempate fijado. Lo mismo permite proteger hacia la derecha todos los tiempos anteriores al último de $U$. Los márgenes son estrictos porque $b_j\le cT/32$ y $\epsilon\le1/8$.

Condicionamos en la historia hasta $-2L_j$ y en los relojes exteriores a $\mathcal B_j$ desde entonces. A esto llamaremos exterior. No se incluyen alturas posteriores que pudieran depender de las marcas de la banda. En esta banda, a partir de una sola medida de Poisson con parámetro auxiliar de intensidad, construimos ambientes crecientes $\omega_z$ de intensidad $1+z$ para $-\delta_j\le z\le\delta_j$, con $\delta_j=1/(2\sqrt{V_j})$. Se conservan los puntos de coordenada auxiliar a lo sumo $1+z$ sobre la banda. Se anclan las alturas antes de la losa. La densidad de cada ambiente en la banda respecto del de intensidad uno es
$$
             \exp(-z V_j)(1+z)^{N(\mathcal B_j)} .
$$
La **mezcla uniforme** en $z$ domina la ley ordinaria con constante absoluta. En efecto, cuando el conteo es al menos $V_j$ se conserva la mitad positiva de los $z$ y en el otro caso la negativa. En ambos casos el logaritmo de la densidad es al menos $V_j(\log(1+z)-z)\ge-C$ para $V_j\ge1$. Esta dominación vale también dados los datos exteriores.

Evaluamos en cada $\omega_z$ el evento
$$
                \mathcal A(z)=E_j(\omega_z)\cap
                     \{|F(\omega_z)-Z(\omega_z)|\le h\}.
$$
Si ocurre para dos parámetros $z_1\le z_2$, los valores protegidos y los datos de $Z$ coinciden. En efecto el camino en el ambiente **mayor** que protege la observación no utiliza ninguna marca de la banda, y se procede hacia todo el semieje como en §32.3. Al borrar las marcas añadidas se conservan los máximos de esos destinos. Para $Z$ se fija una versión como función de los datos. Por tanto
$$
                 Y(\omega_{z_2})-Y(\omega_{z_1})\le 2h .
\tag{DosIntensidades}
$$

Sea $\tau$ el primer parámetro en que ocurre $\mathcal A$, con valor infinito en ausencia de tal parámetro. A exteriores fijos el proceso de configuraciones restringidas tiene sólo un número finito de saltos y se toma continuo a derecha. Así el primer éxito es alcanzado y es tiempo de parada para las marcas auxiliares ya reveladas. Después de $\tau$ los puntos nuevos son de Poisson independientes dados los datos hasta el éxito, por la propiedad fuerte de Markov del proceso de puntos en la coordenada auxiliar. Esto también se obtiene aproximando la parada por arriba en mallas deterministas. Podemos prolongar la coordenada para estudiar todos los incrementos $z=\tau+w$, $w\ge0$.

En el primer éxito fijamos el camino óptimo a cada destino de $Y$ en ese ambiente. Cada uno pasa toda la losa dentro de $\mathcal B_j$. Los puntos añadidos en su propia fila mientras permanece en ella se pueden cobrar sin alterar los avances del camino. De este modo el aumento del premio es al menos el conteo de las marcas nuevas sobre ese camino. Para cada destino por separado ese conteo tiene ley condicional $\operatorname{Pois}(w L_j)$, pues se integra una sola fila durante $L_j$ unidades de tiempo. En la versión de promedios se puede elegir la familia de caminos de forma medible por la regla de desempate. Hay sólo una cantidad finita de tramos de observación distintos en la fila final para el intervalo compacto.

Para un nuevo éxito $\mathcal A(\tau+w)$, por (DosIntensidades), si $h>0$ al menos la mitad del intervalo de destinos de $Y$ debe tener conteo a lo sumo $4h$. Para $h=0$ los conteos deben ser cero casi en todo destino. Esto vale también para una sola observación interpretada como una masa puntual. Por Fubini condicional y Markov, la probabilidad de un nuevo éxito a ese desfase, con $\tau+w\le\delta_j$, es a lo sumo $2\mathbb P(\operatorname{Pois}(wL_j)\le4h)$, sin independencia entre destinos. Como
$$
 \int_0^\infty \mathbb P(\operatorname{Pois}(w L_j)\le4h)\,dw
                       =\frac{1+\lfloor4h\rfloor}{L_j},
$$
la longitud esperada del conjunto de éxitos, dados los datos exteriores, es a lo sumo $2(1+4h)/L_j$. La dominación por la mezcla prueba la cota en la ley ordinaria
$$
 \mathbb P\big(E_j,\ |F-Z|\le h\mid\text{exterior de }\mathcal B_j\big)
                  \le C_K(1+h)\sqrt{T/L_j}.
\tag{BandaCondicionada}
$$

### 33.3. Sumar sin cobrar un factor logarítmico

Si $E_J$ ocurre hay un primer $j$ con $E_j$ y entonces ocurre $D_j$. Este último es exterior a la banda en la que variamos la intensidad. Por (UltimaBanda), (TestigoAnterior) y (BandaCondicionada),
$$
 \mathbb P\{|F-Z|\le h\}
 \le C_K T^{-\sigma}
    +C_{K,q}(1+h)T^{-\sigma}
          \sum_{j=0}^J 2^{j/2-qj(\xi-1/4)} .
$$
Se elige $q$ fijo con $q(\xi-1/4)>1/2$. Esto da (IntervaloExterior). No se sumaron probabilidades condicionadas en la localización del óptimo dentro de la banda perturbada. Lo que se condiciona es el fallo de una prueba en la losa anterior.

La cota proporciona una restricción sobre la ley de los incrementos del equilibrio y demuestra de nuevo (ObstruccionSilencio). El radio de dispersión $T^\sigma$ es menor que $\sqrt T$ aun si $p=3$. No se ha probado una cota superior de fluctuaciones a partir de esta anticoncentración.

## 34. Remuestreo de todo el pasado y grados de Poisson de una suma espacial

**Resultados parciales bajo (CU).** Se conserva la ley ordinaria en la recta. En [H] (Ruido), (PertR) y (FracR) se perturban los relojes de un futuro desde un perfil común dado. Aquí perturbamos el **pasado bilateral completo** que determina los gradientes en tiempo cero. Las dos pendientes son iguales. La covarianza a estudiar es estática. Además se admite compartir únicamente puntos de una losa reciente. Los argumentos sobre el costo del remuestreo se dan a continuación para el observable utilizado.

Fijemos $2<p\le3$ y pongamos
$$
 \nu=\frac{2}{p+1},\qquad d=2-3\nu=\frac{2(p-2)}{p+1}>0.
$$
Para dos enteros $n,l\ge1$ sea
$$
 F_{n,l}=\frac1l\sum_{i=0}^{l-1}(h_i(0)-h_{i+n}(0)-rn).
$$
Usaremos $l=1$ o $l=\max(1,\lfloor\epsilon n\rfloor)$ para cualquier $\epsilon>0$ fijo. Tomamos todos los relojes hasta cero como una sola medida de Poisson en $\mathbb Z\times(-\infty,0]$ de intensidad $\mu$ igual a conteo por Lebesgue. Dados $0\le u\le1$ y $0<S\le\infty$, en la losa de duración $S$ que termina en cero los dos ambientes se componen de un proceso común de tasa $1-u$ y sendos procesos privados de tasa $u$, independientes entre sí y del común. Antes de la losa son independientes. Las dos copias de $F_{n,l}$ se obtienen del pasado correspondiente por [A] §3. Sean
$$
 C_{n,l}(u,S)=\mathbb E[F_{n,l}^{(1)}F_{n,l}^{(2)}],\qquad
 V_k(n,l;S)=\text{masa cuadrática de grado }k
           \text{ de }\mathbb E[F_{n,l}\mid N|_{(-S,0]}] .
$$
La notación de la restricción conserva todas las filas. El grado se refiere a la expansión ortogonal en integrales múltiples de Poisson compensadas, con la normalización de [H] (UltF). Se suman las varianzas de las componentes, sin otro factorial delante de $V_k$.

### 34.1. Enunciados

Para cualquiera de las elecciones de $l$ anteriores, con $0<\epsilon<\infty$ fijo en la segunda, son equivalentes localmente a la potencia $p$ de presión las dos cotas siguientes, cada una por separado,
$$
 \boxed{\begin{aligned}
 &C_{n,l}(\lambda n^{-d},S_n)\le C_K n^{2\nu},\\
 &\sum_{1\le k\le a n^d}V_k(n,l;S_n)\le C_K n^{2\nu}.
 \end{aligned}}
\tag{PasadoRuidoso}
$$
Basta que la respectiva cota valga para una constante fija $\lambda>0$ o $a>0$, por pequeña que sea en el segundo caso, para $n$ diádico suficientemente grande. Se admite $S_n=\infty$ o cualquier $S_n\ge c_* n^{2-\nu}$ con $c_*>0$ fijo. Las constantes pueden depender de estos parámetros. En el extremo se pide controlar por $C_K n$ la covarianza de dos equilibrios al remuestrear una fracción $\lambda/\sqrt n$ de las marcas, o la masa hasta el grado $a\sqrt n$. En el fallo de potencia la covarianza es excesiva incluso para cierta fracción $u_n\gg n^{-d}$ y la masa que lo fuerza tiene grado a lo sumo $o(n^d)$.

Hay una variante de interés al promediar en un bloque, $l=\max(1,\lfloor\epsilon n\rfloor)$. Para $1\le\beta<\infty$, sería suficiente demostrar
$$
 \boxed{\displaystyle
   \sum_{1\le k\le m}V_k(n,l;S)\le C_{K,\epsilon}\frac{S}{n}m^\beta
 \quad\text{para } n\le S\le n^{2-\nu},\quad 1\le m\le n^d}
\tag{AcumularGrados}
$$
para obtener la potencia
$$
                p=\frac{5+4\beta}{1+2\beta}.
\tag{PotenciaGrados}
$$
En los rangos de (AcumularGrados) se usan $\nu,d$ correspondientes a esta $p$. Por ejemplo $\beta=2$ daría $p=13/5$ y $\beta=1$ daría $p=3$. Sólo hemos comprobado la cota de (AcumularGrados) en el primer grado y una cota agregada con costo diferente. No se declara una mejora de [G] (Pol).

### 34.2. Identidades y dos cotas a cualquier duración

Se tiene
$$
 C_{n,l}(u,S)=\sum_{k\ge1}(1-u)^k V_k(n,l;S),\quad
 V_k(n,l;S)\le V_k(n,l;S')\quad(S\le S').
\tag{EspectroPasado}
$$
En efecto los gradientes son funciones de los relojes anteriores por [A] y tienen segunda norma finita. Sus anclajes absolutos no intervienen en $F_{n,l}$. Proyectar en una losa restringe el núcleo de cada grado a que todos sus puntos estén en ella. Puede verificarse como en [H] (UltF) y (Ruido) probando primero con las exponenciales de Poisson
$$
 \mathcal Z_f=\exp(-\textstyle\int f\,d\mu)\prod_{x\in N}(1+f(x))
$$
de pruebas simples con soporte de volumen finito y $-1<f\le0$. La proyección reemplaza $f$ por su restricción. En las dos muestras el producto medio de estas exponenciales es $\exp((1-u)\int_{(-S,0]}fg\,d\mu)$ por independencia de las tres partes. La expansión de la exponencial y polarización dan la regla de grados. Las pruebas son totales por unicidad de series en los conteos de celdas disjuntas y agotamiento. Se pasa por continuidad en segunda norma, incluido $S=\infty$.

Para $S<\infty$,
$$
 \boxed{\displaystyle
    \sum_{k\ge1} k V_k(n,l;S)\le C_K S,\qquad
    V_1(n,l;S)\le 4v(r)^2 S/l .}
\tag{CostosGrados}
$$
Para la primera cota la suma de la izquierda es la integral de la segunda potencia de la norma de la diferencia por inserción de la predicción en la losa. Se usa [H] (Ruido), o la prueba de identificación del núcleo de la diferencia que figura después de (PertR), restringida a esa losa. La predicción integra el perfil al inicio de la losa, independiente de ella. Por Jensen basta tratar $F_{n,l}$ antes de esa integración. Se usa nuevamente Jensen en el promedio de $l$ términos y el cuadrado de una diferencia de dos alturas se acota por dos veces la suma de cuadrados de sus respuestas. Para cada destino, en cada instante de inserción fijo, el costo del cuadrado sumado en filas es $O_K(1)$ por la versión de (Mascara) probada en §32.1. Esto confirma la integrabilidad requerida para identificar los núcleos y da el resultado.

Para el primer grado el núcleo es la **media** de la respuesta. En cada instante a tiempo $s$ del destino la sucesión de estas medias, para una sola altura, es no negativa de suma $v(r)$ por (FlujoInsercion) de [flujo_insercion.md](flujo_insercion.md). Para el promedio sobre $l$ destinos consecutivos es su convolución espacial con un uniforme de $l$ sitios, de primera norma $v(r)$ y supremo a lo sumo $v(r)/l$. La segunda norma al cuadrado de la diferencia entre dos trasladados es a lo sumo $4v(r)^2/l$. Se integra en el tiempo. El orden $S/l$ sólo se ha obtenido aquí para el grado uno.

### 34.3. El fallo obliga a una predicción grande desde una losa

Ante un fallo de la potencia $p$ usamos (RecBi) de [I] §7.1, con $2<p_-<p_0<p$, donde se puede disminuir la potencia de partida de [G] (Pol) para la ampliación compacta. Las escalas son $H\to\infty$, $c_1 H^{p_0}\le t=o(H^p)$, $R=\sqrt{tH}$. En particular $H/R^\nu\to\infty$. Para $s=\tau t$ con $\tau>0$ fijo de la excursión y cualquier $n$ diádico entre $A R$ y $2A R$ con $A$ grande fijo, se tiene
$$
       \boxed{\displaystyle
       \|\mathbb E[F_{n,l}\mid N|_{(-s,0]}]\|_2\ge c_2 H .}
\tag{LosaPasado}
$$
La prueba usa una suma de pruebas independientes separadas por $n$. Así se evita suponer independencia de las alturas calculadas con una misma condición inicial.

Por la excursión (3) de [auditoria_vacio.md](auditoria_vacio.md) §3 y el confinamiento de [multilineas.md](multilineas.md) §24.3 antes de proyectar al anillo, hay un entero $m=cs+O(R)$ y constantes $z,\pi,D>0$ fijas tales que, con probabilidad al menos $\pi$, un camino de $(-m,-s)$ a $(0,0)$ dentro de la banda de radio $D R$ alrededor del segmento tiene premio al menos $sv-rm+zH$. El confinamiento usa la pendiente corregida $v'(\rho')=m/s$ con $|\rho'-r|=O(R/t)$ y la extensión de los puentes en [cruces.md](cruces.md) §2. Es compatible con la selección bilateral como en [resolvente_entrada.md](resolvente_entrada.md) §6. Se escoge $A>2D+4$. Para $i\ge0$ trasladamos el evento y la banda por $in$ filas y denotamos el evento resultante por $B_i$. Todos los $B_i$ son independientes y medibles en la losa, porque a cada tiempo sus bandas de relojes son disjuntas. Sean
$$
 Y_i=h_{in}(0)-h_{in-m}(-s)+rm-sv,\qquad
 y_i=\mathbb E[Y_i\mid N|_{(-s,0]}].
$$
Tienen media cero y $y_i\ge zH$ en $B_i$. Además $\|Y_i\|_2\le C_3 H$ por (CarBi) de [I] en la característica y (EspBi) para el desplazamiento restante $O(R)$. Se puede usar una cantidad fija de bloques para esa última cota. Todas las constantes son independientes de $i$.

Por Bessel para las variables ortogonales $\mathbf1_{B_i}-\mathbb P(B_i)$,
$$
 \sum_{i=1}^J|\mathbb E[y_0\mathbf1_{B_i}]|^2
                 \le \|y_0\|_2^2\le C_3^2 H^2.
$$
Elegimos $J$ fijo grande para encontrar un $i\in[1,J]$ con $|\mathbb E[y_0\mathbf1_{B_i}]|\le z\pi H/2$. Resulta $\|y_0-y_i\|_2\ge z\pi H/2$. Como los gradientes de la entrada a $-s$ son independientes de la losa y tienen media $r$, cada $y_j-y_{j+1}$ es la predicción del traslado de $F_{n,1}$ en la misma losa. Por traslación y desigualdad triangular se obtiene (LosaPasado) con $l=1$ y constante $z\pi/(2J)$.

Para la versión promediada, denotemos por $y_{i,k}$ la predicción correspondiente al trasladar los dos extremos de $Y_i$ por $k$ sitios. Para $0\le k\le hR$ con $h>0$ fijo pequeño se tiene
$$
         \|y_{i,k}-y_i\|_2\le C_K(2h)^\nu H
$$
por (EspBi) a escala $R_w$ con $w=t(2h)^{1/\xi}$ y $\xi=(p+1)/(2p)$. En efecto se restan los incrementos de los dos extremos a sus tiempos respectivos. Se elige $2h<1$ fijo y se avanza en el récord de modo que $B_w=H(w/t)^{1/p}$, $R_w=2hR$ y se cumpla el margen inferior de duración. La constante de (EspBi) es uniforme en esas escalas. Tomamos $h$ tal que para estos $k$ se conserve $\mathbb E[y_{i,k}\mathbf1_{B_i}]\ge z\pi H/2$.

Para los demás $k$ se tiene al menos $\mathbb E[y_{i,k}\mathbf1_{B_i}]\ge0$ por asociación de Poisson como en §25.1. El puente alto confinado se definió por **existencia** de un camino, y el valor relativo a la altura inicial es creciente en la losa para cada entrada fija. Por tanto los promedios $\bar y_i=l^{-1}\sum_{k=0}^{l-1}y_{i,k}$ cumplen
$$
     \|\bar y_i\|_2\le C_3H,\qquad
     \mathbb E[\bar y_i\mathbf1_{B_i}]\ge c_{A,\epsilon} H
$$
con $c_{A,\epsilon}>0$, pues la fracción de $k$ hasta $hR$ es uniformemente positiva para cada $\epsilon$ fijo. Ahora Bessel y el telescopado con $\bar y_i$ en lugar de $y_i$ y $J$ ajustado a esa constante prueban (LosaPasado). Las diferencias consecutivas son las predicciones de los traslados de $F_{n,l}$.

### 34.4. Intervalo de grados forzado en la sucesión de fallo

Por (CostosGrados), para $M=\lceil C_*s/H^2\rceil$ con $C_*$ grande fijo,
$$
   \sum_{1\le k\le M} V_k(n,l;s)
     \ge c_2^2 H^2-C_K s/M\ge c_3 H^2.
\tag{GradosFallo}
$$
El umbral tiende a infinito y cumple
$$
   M\asymp R^2/H^3=o(n^{2-3\nu}),\qquad
   s\asymp R^2/H=o(n^{2-\nu}).
$$
Por monotonía en el horizonte esto contradice la segunda cota de (PasadoRuidoso). También contradice la primera, pues $(1-\lambda n^{-d})^M\to1$. Aun tomando $u_n=1/M$ se conserva una fracción positiva de la cota inferior, y $u_n n^d\to\infty$. En el otro sentido la potencia $p$ da $\|F_{n,l}\|_2^2\le C_K n^{2\nu}$ por (EspP) y Jensen, lo que implica las dos cotas. Para $p=3$ se vuelve a (Objetivo) como en §30.2.

Para (AcumularGrados) se usa precisamente $S=s$ y $m=M$, permitidos porque $n\ll s$ y por las dos relaciones anteriores. En el caso promediado (GradosFallo) exigiría
$$
 H^2\le C\frac{t}{R}\left(\frac{t}{H^2}\right)^\beta
       =C\left(\frac{t}{H}\right)^{1/2}
                     \left(\frac{t}{H^2}\right)^\beta .
$$
Esto da $t\ge c H^{(5+4\beta)/(1+2\beta)}$, contradicción. Además, aun si sólo se utiliza el cálculo de primer grado de (CostosGrados), para $l$ proporcional a $n$ se tiene
$$
 V_1(n,l;s)\le C_K s/l=O_K\big((t/H)^{1/2}\big)=o(H^2).
$$
Así el exceso forzado en esta losa debe estar entre el segundo grado y $o(n^d)$. La prueba no restringe el primer grado aportado por el pasado anterior a la losa en el mismo observable.

### 34.5. Una condición que no exige comparar el horizonte con la separación

Para $p=3$ bastaría la cota
$$
 \boxed{\displaystyle
 C_{n,l}(u,S)\le C_K S/(n u)
 \quad(1\le S\le n^{3/2},\quad n^{-1/2}\le u\le1/2)}
\tag{RelojComun}
$$
para los promedios con $\epsilon$ fijo. En efecto en (GradosFallo) se toma $u=1/M$ y $(1-u)^M$ está separado de cero. El mayorante sería $O(s M/n)$, que da exactamente la contradicción anterior con $\beta=1$. Para $S$ muy pequeño frente a $n$ ésta es una condición adicional que se puede omitir, pues sólo se usa $n\le S$.

Una manera de probarla sería controlar el predictor de la respuesta a una marca al observar parte del ruido. Para $y=(i,w)$ en la losa sea $\Delta_y F$ la diferencia de $F=F_{n,l}$ por inserción. Si $\mathcal N_z$ es la muestra de tasa $z$ obtenida por conservación independiente de las marcas de la losa, vale
$$
 C_{n,l}(u,S)
  =\int_0^{1-u}\!\!\int_{\mathbb Z\times(-S,0]}
       \|\mathbb E[\Delta_y F\mid\mathcal N_z]\|_2^2\,d\mu(y)\,dz .
\tag{MarcaComun}
$$
La muestra no incluye el perfil inicial. Condicionalmente en ella, el resto de los relojes de la losa es independiente de tasa $1-z$ y el pasado anterior mantiene su ley. El cuadrado del predictor equivale al producto medio de las dos respuestas en dos completaciones independientes. Al aplicar (EspectroPasado) a la diferencia integrada en el perfil inicial, incluido el grado cero de esa diferencia, la integral interior se vuelve $\sum_{k\ge1}k z^{k-1}V_k$ por la misma regla de inserción de §34.2. Tonelli demuestra (MarcaComun). En particular sería suficiente un mayorante $C_K S/(n(1-z)^2)$ de esa integral interior para $0\le z\le1-n^{-1/2}$. En $z=0$ está demostrado por el primer grado. A $z>0$ queda abierta la ganancia respecto de la cota $C_K S$ de (CostosGrados).

## 35. Masa de la respuesta promediada en la entrada

**Lemas y criterio bajo (CU).** Se puede eliminar el bloque espacial de (RelojComun). El orden de la proyección es importante. [H] (CovMs) integra los relojes posteriores a la inserción y deja fijo el perfil anterior. Aquí integraremos el perfil anterior y dejaremos fijos los relojes posteriores. En parte de esos relojes se introducirá un remuestreo. Las segundas normas no se identifican entre sí.

### 35.1. Respuesta total y frecuencia espacial cero

En la recta, con $h$ de gradientes ordinarios a pendiente $r$ e independiente de los relojes $N$ de $(0,s]$, ponemos
$$
 R_x(s,N)=\mathbb E_h\big[H_x(s;\Phi_0h)-H_x(s;h)\big],
 \qquad Y_s(N)=\sum_{x\in\mathbb Z}R_x(s,N).
$$
Aquí $H_x(s;h)$ es la altura desde $h$ con esos relojes y $\Phi_0$ la actualización en cero. La suma es no negativa, $R_x\le v$ y $Y_s\le v(1+P_s)$ donde $P_s$ es la longitud de la cadena más rápida de avances desde cero en ese lapso, de ley Poisson de media $s$. En particular $Y_s$ es cuadrado integrable y $\mathbb E Y_s=v$ por (FlujoInsercion). Se definen
$$
 \Lambda_z(s)=\mathbb E[Y_s(N^1)Y_s(N^2)]
             =\sum_{j\ge0}z^j\|\mathcal P_j Y_s\|_2^2 ,
 \qquad
 \mathscr A_z(S)=z\int_0^S\Lambda_z(s)\,ds .
$$
Los relojes comparten la tasa $z\in[0,1]$ y se completan independientemente. $\mathcal P_j$ proyecta al grado $j$ en los relojes de $(0,s]$, incluido el cero. La segunda igualdad usa §34.2.

Para $S$ finito, sea $J_x(S)=H_x(S;h)-h_x$ y $g_x=\mathbb E_h J_x(S)-Sv$. Se cumple
$$
 \boxed{\begin{aligned}
 B_z(a;S)&=\mathbb E[g_0(N^1)g_a(N^2)]
   =z\int_0^S\sum_x\mathbb E[R_x(s,N^1)R_{x+a}(s,N^2)]\,ds\ \ge0,\\
 \sum_{a\in\mathbb Z} B_z(a;S)&=\mathscr A_z(S),\\
 C_{n,l}(1-z,S)&\le 2\mathscr A_z(S)/l .
 \end{aligned}}
\tag{FrecuenciaInversa}
$$

**Demostración.** Revelamos la losa desde su final hacia atrás. Ante la inserción a distancia $s$ del final en la fila $i$, la diferencia del predictor de $g_x$ con los relojes posteriores revelados es $R_{x-i}$ trasladada espacialmente. En efecto las alturas en ese corte tienen gradientes ordinarios por estacionariedad y son independientes de los relojes ya revelados. La constante de altura se cancela y la inserción no altera la altura al inicio de la losa.

Para precisar la isometría usada aquí, en los núcleos de §34.2 distinguimos el punto más antiguo de cada conjunto no vacío. En la medida de conjuntos de $k$ puntos con factor $1/k!$, integrar ese punto aparte deja los $k-1$ posteriores con factor $1/(k-1)!$. El núcleo restante es el de la diferencia por inserción proyectada en esos relojes posteriores. La regla de inserción se justifica como en (CostosGrados), pues el precio para $J_x$ es el de una sola altura. En el producto de dos observaciones el peso $z^k$ deja un factor $z$ en el punto distinguido y $z^{k-1}$ para el producto correspondiente de las proyecciones posteriores. El intercambio de las series de productos es admisible por Cauchy–Schwarz en la isometría. Se obtiene la primera identidad y luego la segunda por Tonelli.

La predicción de $F_{n,l}$ en la losa es $l^{-1}\sum_{i<l,\ i\ge0}(g_i-g_{i+n})$ por independencia de la entrada. El producto cruzado de los dos bloques separados se resta y tiene esperanza no negativa. Cada bloque consigo mismo contribuye a lo sumo $\mathscr A_z(S)/l$ por la suma sobre las separaciones. Esto demuestra (FrecuenciaInversa).

### 35.2. Dos costos de los grados

Para una potencia de presión disponible $2<p\le3$,
$$
       \mathscr A_1(S)\le C_K S^{(p+5)/(2p)}
                       \qquad(S\ge1).
\tag{MasaInversa}
$$
En efecto por (FrecuenciaInversa), $l$ veces la varianza de la media de los $g_i$ en $l$ sitios consecutivos crece a $\mathscr A_1(S)$ por los pesos triangulares. Para cada $l$ dicha varianza es a lo sumo la esperanza de la varianza de la misma media de las $J_i$ al fijar la entrada y variar la losa. Se usa Jensen en $h$ tras restar a la media de las $J_i$ su esperanza en la losa a entrada fija. El límite de la segunda expresión multiplicada por $l$ es $A(S)$ de [H] (PromMs), y la cota de [H] (LocMs) es $C_K S^{(p+1)/(2p)+2/p}$. Se usan allí momentos de la desviación bajo (EspP) y (Pu), y copia independiente de los relojes fuera de dos tubos disjuntos, manteniendo la entrada fija. El costo de los fallos del tubo se estima en la ley ordinaria tras promediar en la entrada. No se requiere una cota uniforme en los perfiles individuales.

En la otra dirección, si falla la potencia $p$, con $S=s$ y $M$ de (GradosFallo),
$$
 \boxed{\displaystyle
 \frac1S\int_0^S\Lambda_{1-1/M}(w)\,dw
       \ \ge\ c_K \frac{H^2R}{t}
       \ \asymp\ \frac{H^{5/2}}{\sqrt t},
 \qquad M\asymp t/H^2 .}
\tag{MasaConRuido}
$$
Basta tomar $l=n$ en (GradosFallo), aplicar (EspectroPasado) y (FrecuenciaInversa). Por ello con $\beta\ge1$ y $p=(5+4\beta)/(1+2\beta)$ **bastaría** demostrar
$$
 \boxed{\displaystyle
 \frac1S\int_0^S\left\|\sum_{j=0}^{m-1}\mathcal P_j Y_w\right\|_2^2 dw
       \le C_K m^\beta,\qquad S\ge1,\quad m\ge1 .}
\tag{RespuestaGrados}
$$
La cota para $m=1$ vale con $v^2$. Para $\beta=1$ el lado derecho pedido es lineal en el número de grados y no depende del tiempo transcurrido. No hay otro parámetro espacial.

En detalle, (RespuestaGrados) equivale a una cota $C'_K u^{-\beta}$ de la media de $\Lambda_{1-u}$ en $[0,S]$ para $0<u\le1/2$. El sentido inverso se obtiene tomando $u=1/(2m)$ y el directo sumando las masas parciales con pesos $u(1-u)^{m-1}$ y comparando con la integral de $e^{-ux} (1+x)^\beta$. En (MasaConRuido) ello implicaría $H^{5/2}/\sqrt{t}\le C(t/H^2)^\beta$, imposible en el récord. Si la cota se demuestra sólo para $1\le m\le S^{1-2/p}$, se puede controlar la cola a $u=1/M$ por
$$
 e^{-\lfloor S^{1-2/p}\rfloor/M}
        C_K S^{(5-p)/(2p)}
$$
**si** se dispone de (MasaInversa) a esa potencia. En el fallo no se dispone de ella. En §35.3 se da la justificación sin ese supuesto.

### 35.3. Masa total y grados forzados en el récord

Sea $S=\tau t$ como en (MasaConRuido). Se tiene
$$
                 c_K H^2R\le\mathscr A_1(S)\le C_K H^2R .
\tag{MasaRecord}
$$
La cota inferior sigue de (MasaConRuido). Para la superior se usa directamente $g_x$ de §35.1. Con $\ell=\lfloor cS\rfloor$,
$$
       g_x=\mathbb E_h[H_x(S;h)-h_{x-\ell}+r\ell-Sv]
$$
y $\|g_x\|_4\le C_K H$ por [I] (CarBi) a escala $S$. Para $|a|\ge D_0 R$ copiamos los relojes fuera del tubo de radio $|a|/4$ de la característica de $x$, con copias distintas para $x=0,a$, y escribimos $g'_x$ para los nuevos predictores. Son independientes y centrados. Al comparar cada par $g_x,g'_x$ se integra en el mismo perfil de entrada. Si en los dos ambientes respectivos hay óptimos que permanecen en el tubo, los valores de altura coinciden porque cada uno de esos caminos es utilizable en el otro. La probabilidad de fallo es $O_q((R/|a|)^q)$ a todo orden fijo por [I] (TubBi).

Recordemos los márgenes de esta última aplicación. La pendiente es la del récord, $S$ es una fracción fija de $t$ y $R_S\asymp R$. Para controlar la posición de un origen en una celda de duración $w\ge\sqrt S$, se usa (EspBi) en las coronas de radios $2^jR_w$ y la comparación con las dos pendientes a distancia $B_w/R_w$. En la corona $j$ el descuento es $2^j B_w$ frente a un error de entrada de normas altas $O(2^{2j/3}B_w)$ y a los errores de puente y de máximos lineales de orden $B_w$ por [I] §7.3. Se suman las colas por Markov. La distancia de pendientes está dentro del margen del récord para esas duraciones. La malla de destinos por celda de nivel $i$, con paso proporcional a $(|a|/R)R_S 2^{-i/4}$, tiene $O(2^{i/4})$ puntos en la ventana de radio $O(|a|)$. El cociente del paso y $R_w$ crece al menos como una constante por $(|a|/R)2^{i/4}$ por (EscBi), así que se absorbe también la unión sobre $2^i$ celdas. El orden de orígenes en los destinos y la monotonía entre los últimos nodos separados por $O(\sqrt S)=o(R)$ dan el tubo. El error se evalúa en la ley ordinaria antes de proyectar en los relojes.

Por Hölder con los cuartos momentos y Jensen, $\|g_x-g'_x\|_2\le C_q H(R/|a|)^q$ elevando antes el orden de la cola. Restando el producto de las copias queda $B_1(a;S)\le C_q H^2(1+|a|/R)^{-q}$, usando Cauchy–Schwarz directamente para $|a|<D_0R$. Sumando se prueba (MasaRecord).

Por tanto para $L$ fijo suficientemente grande, en la sucesión de fallo,
$$
 \boxed{\displaystyle
 \frac1S\int_0^S \sum_{1\le j\le LM}
       \|\mathcal P_j Y_w\|_2^2\,dw
        \ \ge\ c'_K H^{5/2}/\sqrt t .}
\tag{GradosRespuesta}
$$
En efecto con $z=1-1/M$ los grados superiores contribuyen a lo sumo $e^{-L}\mathscr A_1(S)/S$ a la media de $\Lambda_z$, y el grado cero cuesta $v^2$. Se compara con (MasaConRuido) y se fija $L$ antes de avanzar en el récord. Como $M=o(S^{1-2/p})$, (RespuestaGrados) sería suficiente aun restringida a $m\le S^{1-2/p}$.

**Caso de borde.** Para cada $p$ fijo de este intervalo, la estimación agregada
$$
 \frac1S\int_0^S \sum_{j=1}^{\lfloor aS^{1-2/p}\rfloor}
       \|\mathcal P_j Y_w\|_2^2\,dw
        \le C_K S^{(5-p)/(2p)}
\tag{CorteRespuesta}
$$
para un solo $a>0$ fijo equivale a esa potencia de presión. La necesidad está en (MasaInversa). La suficiencia usa (GradosRespuesta) y $H/t^{1/p}\to\infty$. Se puede pedir únicamente en duraciones diádicas tomando la inmediatamente superior a $S$ gracias a la positividad. Para $p=3$ se llega así a (Objetivo) por §30.2. La cota (CorteRespuesta) sigue abierta. No se la usa como propiedad previa de la entrada de la cola.

## 36. Grados a los dos lados de un contacto en el anillo

**Identidades exactas.** Volvemos a §14.1, con $P\ge2$, $r=k/P$, torsiones enteras y $V=v_P(r)$. Sean $N^-,N^+$ todos los relojes anteriores y posteriores al tiempo cero en el anillo. Se usa la ley ordinaria. El perfil $h$ en cero se obtiene del pasado y la máscara $b$ del futuro por las actualizaciones traspuestas de §19.1. En ambos casos basta la ley de los gradientes. La palabra de sincronización a período fijo de §19.1, aplicada en la orientación respectiva, existe casi seguramente en cada semirrecta, y da la construcción medible y la unicidad a período fijo. Las dos variables son independientes. Con $M(h,b)=\max_i(h_i+b_i)$ ponemos
$$
    p_i=M(\Phi_i h,b)-M(h,b)=M(h,\Psi_i b)-M(h,b),
    \qquad u_i=\mathbb E[p_i\mid N^-].
$$
Los incrementos no dependen del ancla. En las aplicaciones uniformes suponemos (CU) en la ampliación compacta y usamos [G] (Pol) sólo a su potencia disponible. En particular
$$
  \mathbb E p_i=V/P,\qquad
  1\le V\le C_K,\qquad
  V\le\mathbb E\sum_i p_i^2\le C_K.
\tag{CostoContacto}
$$
La media es por (MasaTres) y simetría. La cota de $V$ se obtiene por [multilineas.md](multilineas.md) §§1–3 o por (MomN), y $V\ge1$ por la subida en cada marca de la propia fila. Se usan integralidad y (Mascara) de §8.1 a máscara fija, integrando después en $b$.

### 36.1. Cambiar el punto distinguido

Denotemos por $\mathcal P^-_m,\mathcal P^+_n$ las proyecciones de Poisson en cada uno de esos dos conjuntos de relojes, incluyendo la esperanza en el grado cero del lado correspondiente. Sea
$$
      c_m=\mathbb E\sum_i|\mathcal P^-_m u_i|^2.
$$
Entonces para todo $m,n\ge0$,
$$
      \boxed{\displaystyle
      \mathbb E\sum_i|\mathcal P^-_m\mathcal P^+_n p_i|^2
          = c_{m+n}.}
\tag{DosGrados}
$$

**Prueba.** Para una lista de $l\ge1$ puntos con tiempos distintos ordenados $s_1<\cdots<s_l$, filas $i_1,\ldots,i_l$, tomemos dos tiempos deterministas exteriores y la variable $M$ de §19.1 al propagar el directo a través de la losa, con el directo ordinario al principio y la máscara ordinaria al final de ella. En la losa añádase cada subconjunto de la lista a los mismos relojes. Formemos la suma alternada con signo $(-1)^{l-j}$ en los subconjuntos de tamaño $j$. Para cualquier punto distinguido $a$, al restar los términos con y sin él se obtiene su $p_{i_a}$ calculado con las otras inserciones. En efecto se pasan al reflejado todas las marcas posteriores en orden inverso usando la identidad de trasposición antes de tomar la diferencia. Las adiciones a ambos anclajes se cancelan. Los perfiles en los tiempos exteriores pueden elegirse desde el mismo ambiente bilateral fuera de la losa. Por tanto, para casi toda lista, incluso antes de tomar la esperanza, se obtiene al distinguir cualquier punto la misma diferencia mixta
$$
     \left(\prod_{j\ne a}\Delta_{(i_j,s_j)}\right)
                 p_{i_a}(s_a) .
\tag{CambiarMarca}
$$
En $p_{i_a}(s_a)$ se trasladó el instante de corte a $s_a$. Se puede tomar una losa racional contenedora entre una familia numerable. Los cortes deterministas no contienen marcas ordinarias casi seguramente y las versiones tras inserción coinciden para casi toda lista por Mecke.

Llamemos $K_l$ a la esperanza de esta diferencia. Sólo depende de las filas ordenadas y de las $l-1$ distancias temporales sucesivas, por estacionariedad. Es el núcleo de inserción a ambos lados de $s_a$ para $p_{i_a}(s_a)$, con $a-1$ puntos anteriores y $l-a$ posteriores. Para esa identificación se prueba primero contra productos de conteos compensados de conjuntos acotados disjuntos en ambos semiejes, por Mecke iterado. Los términos son integrables localmente por Cauchy–Schwarz con los momentos de dichos conteos y (CostoContacto). Los productos simetrizados generan por agotamiento los núcleos de cada par de grados, ya que el conjunto de coincidencias tiene medida nula.

En la isometría se fija $s_a=0$ y se suman todas las filas, incluida $i_a$. Ordenar los puntos de cada lado absorbe el factor $1/((a-1)!(l-a)!)$. El cambio a los $l-1$ intervalos temporales tiene jacobiano absoluto uno cualquiera sea $a$. Resulta
$$
  \sum_{i_1,\ldots,i_l}\int_{(0,\infty)^{l-1}}
           |K_l(i_1,\ldots,i_l;w_1,\ldots,w_{l-1})|^2\,dw
$$
para cualquier posición de la marca distinguida. Con $a=l$ es $c_{l-1}$ y con $a=m+1$, $l=m+n+1$, da (DosGrados).

### 36.2. Compartir tasas distintas en los dos semiejes

Tomemos dos ambientes que comparten tasa $z$ en el pasado y $w$ en el futuro, con partes restantes privadas independientes, los dos semiejes independientes entre sí y $0\le z,w\le1$. Pongamos
$$
 f_P(z)=\mathbb E\sum_i u_i^{(1)}u_i^{(2)},\qquad
 g_P(z,w)=\mathbb E\sum_i p_i^{(1)}p_i^{(2)}.
$$
Por §34.2 y (DosGrados),
$$
 \boxed{\begin{aligned}
 f_P(z)&=\sum_{j\ge0}c_j z^j,\qquad
 c_0=V^2/P,\qquad f_P(1)=D_k,\\
 g_P(z,w)&=\sum_{m,n\ge0}c_{m+n}z^mw^n
           =\frac{z f_P(z)-w f_P(w)}{z-w}\quad(z\ne w),\\
 g_P(z,z)&=(z f_P(z))',\qquad
 \sum_{j\ge0}(j+1)c_j=g_P(1,1)\le C_K .
 \end{aligned}}
\tag{ContactoRuido}
$$
En uno se toma la derivada a izquierda, finita por (CostoContacto). En particular,
$$
           0\le D_k-f_P(1-u)\le C_K u .
\tag{EstabilidadContacto}
$$
La estimación es uniforme también si el tiempo requerido por la palabra de sincronización crece rápidamente con $P$. Sólo se la usó para construir las variables.

### 36.3. Criterio por una desigualdad en las dos tasas

Sea $d=2(p-2)/(p+1)$ con $2<p\le3$. Por (EstabilidadContacto) y [multilineas.md](multilineas.md) §24 (Difusion), la presión a potencia $p$ equivale localmente a $f_P(1-P^{-d})\le C_K P^{-d}$. Para usar allí sólo masas enteras se interpola como en (InterVar) de §14.1 con la ampliación compacta.

A diferencia de preguntar directamente por $f_P$ en un punto, **bastaría** la siguiente comparación para una potencia $q>1$,
$$
   g_P(z,z)\ge c_K P^{q-1} f_P(z)^q
   \quad\left(1-2P^{-d}\le z\le1-P^{-d}\right),
 \qquad d=\frac{q-1}q .
\tag{CompararContactos}
$$
Usamos $1<q\le2$. Basta en un subconjunto de medida $\ge c'_K P^{-d}$ de ese intervalo para cada $P$ grande. Definamos $U(z)=z f_P(z)$. Es positiva y creciente para $z>0$ y $U'=g_P(z,z)$. En el subconjunto indicado, $- (U^{1-q})'\ge (q-1)c_K P^{q-1}$. Se integra en el intervalo completo, usando monotonía en el resto. Así
$$
 U(1-2P^{-d})\le C_K P^{-1+d/(q-1)}=C_K P^{-d}
$$
y se concluye por (EstabilidadContacto). Esto daría $p=(5q-1)/(q+1)$ y $\gamma=3q/(2q-1)$ por (Difusion) y [I] (Vacio) en el extremo. Para $q=2$ bastaría que, al compartir una tasa cercana a uno en ambos lados, el producto medio de respuestas domine $P$ veces el cuadrado del producto medio al compartir sólo el pasado. El paso a (Objetivo) sería el de §30.2.

El cálculo pide un **minorante** de la derivada, pues se integra hacia el pasado del parámetro $z$ desde una cota de costo total al final. Por ejemplo, si falla la potencia tres, hay una sucesión de anillos con $\sqrt P D_k\to\infty$ en la cual, para cada $A>0$ fijo,
$$
 \sup_{1-A/\sqrt P\le z\le1}
   \frac{g_P(z,z)}{P f_P(z)^2}\ \longrightarrow 0 .
$$
Esto se sigue de (CostoContacto) y (EstabilidadContacto). No se ha probado (CompararContactos). La identidad (CambiarMarca) contiene información que se pierde al conservar sólo las normas en (DosGrados).

## 37. Exclusión de grados hasta una constante por el logaritmo

**Resultado parcial bajo (CU).** Mejoramos la ventana de [grados_cortos.md](grados_cortos.md) §§5–6. En la recta se usa [premio_espacial.md](premio_espacial.md) (PremioEspacial) y en el anillo [afinidad.md](afinidad.md) (CuentaAfin). El punto probabilístico es que una sucesión determinista de marcas añadidas tiene costo medio pequeño incluso con separaciones temporales arbitrarias. El punto de análisis de Poisson es conservar el factorial en la norma de cada sección de un núcleo.

### 37.1. Un lema de momentos con normalización por grado

Sea $N$ una medida de Poisson de intensidad no atómica $\mu$ en uno de los espacios de relojes anteriores. Podemos integrar una variable independiente adicional. Para una variable $Z$ y una lista $Q$ de puntos exteriores al azar de $N$ escribimos $Z(Q)$ para la variable al añadir esos puntos. Las listas se consideran módulo conjuntos nulos para la medida producto de intensidades, y $Z(\varnothing)=Z$. Ponemos
$$
 f_j(Z)(x_1,\ldots,x_j)=
       \mathbb E[\Delta_{x_1}\cdots\Delta_{x_j} Z],\qquad
 f_0(Z)=\mathbb E Z .
$$
Es el núcleo de la componente $I_j(f_j)/j!$ en la convención de [grados_cortos.md](grados_cortos.md) §3. Su masa cuadrática es $\|f_j\|_2^2/j!$.

Sean $m\ge1$ entero, $q\ge2$ par, $q'=q/(q-1)$. Supongamos que $\|Z(Q)\|_2$ está esencialmente acotada para $|Q|\le m$ y sea $L=\sup_{|Q|\le m}\|Z(Q)\|_{q'}$ con supremos esenciales. Entonces
$$
 \boxed{\displaystyle
   \sup_{a+j\le m}\operatorname*{ess\,sup}_{|Q|=a}
     \frac{\|f_j(Z(Q))\|_2}{\sqrt{j!}}
                  \le (4e q)^m L .}
\tag{GradosNormalizados}
$$

**Prueba.** Denotemos el lado izquierdo por $B$. Es finito por la hipótesis de segunda norma y la isometría. Para $f=f_j(Z(Q))$, $j\ge1$, cada sección de $i$ variables libres tiene segunda norma en esas variables a lo sumo
$$
                        2^{j-i}\sqrt{i!}\, B .
$$
En efecto al fijar las demás variables se expande la diferencia en ellas en una suma alternada de núcleos de orden $i$ con nuevas listas. El caso $i=0$ significa una cota puntual. Las versiones simultáneas necesarias para valores genéricos de los argumentos se obtienen por Fubini.

Comprobemos que
$$
                 \|I_j(f)/j!\|_q\le (4e q)^j B .
\tag{MomentoNormalizado}
$$
Como en (SeccionesPoisson) de [grados_cortos.md](grados_cortos.md) §2, se expande el momento de orden $q$ en particiones de $q$ grupos de $j$ posiciones. Cada bloque tiene al menos dos posiciones, a lo sumo una por grupo. Cada bloque corresponde a una variable distinta y se integra el producto de las $q$ copias del núcleo según las incidencias. Para núcleos simples que se anulan en repeticiones de celda esto se sigue de los momentos de los conteos compensados, pues cada cumulante de orden al menos dos es el volumen de la celda. El paso al límite se detalla más abajo.

Si hay $b$ bloques, hay a lo sumo $2^{jq}(jq)^{jq-b}$ particiones. Se marcan los mínimos de los bloques y a cada otra posición se le asigna su mínimo. Para acotar una integral, integramos los bloques en orden no decreciente de tamaño y aplicamos Hölder en cada variable entre todos los factores donde aparece. En un grupo los tamaños encontrados son $2\le d_1\le\cdots\le d_j$. La norma mixta para ese factor es a lo sumo
$$
                    2^j B\,j^{\sum_{i=1}^j 1/d_i}.
$$
Para verificarlo se divide el núcleo por $2^j B$ si $B>0$. Sea $b_i$ su segunda norma en las primeras $i$ variables, $b_0$ su módulo, y $e_i=b_i/j^{i/2}\le1$ por la cota de secciones. Tras las primeras $i$ integraciones, el factor normalizado queda a lo sumo
$$
                j^{\sum_{a=1}^i 1/d_a} e_i^{2/d_i}.
$$
Para $i=1$ se usa $b_0\le1$. Para pasar a $i+1$ se baja el exponente de $e_i$ a $2/d_{i+1}$ y se usa $\int e_i^2\,d\mu(x_{i+1})=j e_{i+1}^2$. El resultado es trivial para $B=0$. Al multiplicar los grupos cada bloque aporta uno a la suma de los exponentes de $j$. Por consiguiente todas las integrales juntas cuestan a lo sumo
$$
     2^{jq}(jq)^{jq} (2^jB)^q
$$
porque se pueden contar todas las elecciones de mínimos a la vez y $j^b/(jq)^b\le1$. Dividiendo por $(j!)^q$ y usando $j!\ge(j/e)^j$ sale (MomentoNormalizado). Para núcleos generales se restringe a conjuntos crecientes de medida finita, se promedia en particiones producto refinantes y se anulan las coincidencias de celdas. Cada cota de sección se conserva por Jensen. Se aproxima en segunda norma por no atomicidad y se usa la isometría y Fatou para la cota de momentos.

Por último,
$$
   \frac{\|f_j(Z(Q))\|_2^2}{j!}
       =\mathbb E[Z(Q) I_j(f)/j!]\le L (4e q)^j B
$$
por Hölder. Para $j=0$ basta $|\mathbb E Z(Q)|^2\le L B$. Tomando el supremo y dividiendo por $B$ si es positivo se obtiene (GradosNormalizados).

### 37.2. Una lista determinista de inserciones en la recta

Trabajamos con el equilibrio ordinario de la recta y el horizonte $s\in[0,S]$, $S\ge2$. Sea $U_x$ el aumento en $(x,s)$ por insertar la marca $(0,0)$, con los demás relojes fijos. Tomamos $Z=\sum_x b_x U_x$ con $|b_x|\le1$ deterministas. Sea $Q$ una lista determinista de hasta $\log S$ inserciones en tiempos menores que $s$, a cualquier distancia, incluso anteriores a cero y con filas arbitrarias. Se consideran tiempos distintos y diferentes de cero. Afirmamos que
$$
 \boxed{\displaystyle
       \mathbb E|Z(Q)|\le C_K(1+\log S)^{C_K},\qquad
       \|Z(Q)\|_2\le C_K S(1+\log S)^{C_K}.}
\tag{ListaRecta}
$$
La afirmación incluye ambas orientaciones del núcleo de la respuesta. La suma de los efectos en tiempo $s$ de una marca muy antigua podría costar su antigüedad por el cono. Para evitarlo **no** sumaremos los efectos de las inserciones anteriores al instante cero.

En efecto, con el mismo perfil al comienzo anterior a la lista, en cualquier tiempo el perfil modificado por las inserciones precedentes se encuentra entre el original y el original más
$$
 W=\sum_{(i,w)\in Q\cup\{(0,0)\}} f(\eta_i(w-)),
$$
donde todos los gradientes se evalúan en el ambiente ordinario. Esto se deduce por inducción de la monotonía y la contracción para diferencias acotadas de altura. Justo antes de una nueva actualización adicional, si la diferencia máxima era $d$, justo después es a lo sumo $d$ más el salto en el perfil original. En la recta se usan anclajes comunes y el cono para cada comparación finita. Por la cola exponencial de los gradientes ordinarios de [F] (EspP) a longitud uno, para $L=C_0(1+\log S)^2$ con $C_0$ suficientemente grande,
$$
      \mathbb P(W>L)\le C S^{-12},\qquad
      \|W\|_a\le C_{K,a}(1+\log S)\quad(a<\infty).
$$
Aquí $f(\eta)=1+\eta^+$ como en §1. No se usa independencia de los precios.

Fijamos primero todas las adiciones anteriores a cero. La respuesta no negativa $U_x(Q)$ está acotada por la ganancia al incorporar **todas** las adiciones desde cero, incluida la de prueba, con respecto a ese mismo arranque modificado pero sin ninguna de las adiciones desde cero. Telescopamos esa ganancia en orden cronológico. Al calcular el sumando de $(i,w)$, $0\le w\le s$, los relojes **posteriores** son los originales. La prima de acceso a $(x,s)$ es $b_j^x=H_{w,s}(j,x)$, igual a $-\infty$ en falta de acceso, de soporte finito por el cono. Si el sumando es positivo, $i$ tiene acceso y
$$
          h_i(w-)+b_i^x\ge
          \max_j\{h_j(w-)+b_j^x\}-W .
$$
En efecto, el ganador que mejora usa la fila actualizada y su nueva altura en ese corte es a lo sumo la original más $W$. El máximo previo a esta adición no era inferior al del perfil original. La ganancia tiene magnitud a lo sumo $W$.

En $\{W\le L\}$ usamos el criterio anterior con la tolerancia determinista $L$ y descartamos el indicador de esa cota. Al sumar las probabilidades sobre $x$, por traslación espacial se obtiene el número medio de candidatos a distancia a lo sumo $L$ del óptimo hacia el destino cero. El perfil ordinario anterior a $w$ es independiente de la máscara de acceso. Por (PremioEspacial) el número medio es a lo sumo $C(1+L)^a$ para un exponente fijo finito $a$, uniformemente en la duración. En todo evento, el número de destinos accesibles desde la marca tiene ley $1+\operatorname{Pois}(s-w)$ porque los relojes posteriores son ordinarios. Por Hölder con $W$ y ese número, el costo de $\{W>L\}$ es $O(S^{-2})$ en primera media por sumando. El mismo cono y las cuartas normas dan la segunda cota de (ListaRecta). Basta sumar sobre a lo sumo $1+\log S$ marcas. Esta prueba evita suponer que un camino que usa varias marcas añadidas tenga acceso en el ambiente original desde la primera de ellas.

### 37.3. La versión periódica

Para $P\ge2$, $Z=P p_i$ de §36 y listas $Q$ de longitud a lo sumo $\log P$ en los dos semiejes, uniformemente en la fila $i$,
$$
 \mathbb E|Z(Q)|\le C_K(1+\log P)^{C_K},\qquad
 \|Z(Q)\|_2\le C_K P(1+\log P).
\tag{ListaAnillo}
$$
Como en (CambiarMarca), evaluamos todas las ganancias en una sola losa con entrada y máscara ordinarias independientes en los extremos, propagando las alturas hacia adelante. Acotamos $p_i(Q)$ por el aumento entre el máximo sin adiciones y el máximo con la lista entera incluida la marca de prueba. Ahora incluimos también los tiempos anteriores a cero en el telescopado cronológico. Para cada sumando la máscara ordinaria en el corte es la original traspuesta desde el extremo posterior y es independiente del perfil directo original. La cota sobre $W$ vale con $P$ en lugar de $S$ por (ExpN) de [multilineas.md](multilineas.md) §10. Si el sumando es positivo con $W\le L=C_0(1+\log P)^2$, el sitio añadido debe ser un candidato con déficit a lo sumo $L$ para los dos perfiles originales. La probabilidad de esto último es a lo sumo $C(1+L)^a/P$ por simetría cíclica y (CuentaAfin). La excepción cuesta $O(P^{-2})$ antes del factor $P$ por Hölder. La segunda norma resulta directamente de que la ganancia total es a lo sumo $W$. La longitud de la losa se eligió sólo para incluir la lista y las constantes no dependen de ella.


### 37.4. Consecuencias para los tres experimentos

Para todo $\epsilon>0$ existe $b=b_{K,\epsilon}>0$ tal que para $P,S$ suficientemente grandes se cumple
$$
 \boxed{\begin{aligned}
  \sum_{0\le j\le b\log P} c_j
       &\le C_{K,\epsilon}P^{-1+\epsilon},\\
  \sup_{0\le s\le S}\sum_{0\le j\le b\log S}
       \|\mathcal P_j Y_s\|_2^2
       &\le C_{K,\epsilon} S^\epsilon,\\
  \sum_{1\le j\le b\log S} V_j(n,l;S)
       &\le C_{K,\epsilon} S^{1+\epsilon}/l .
 \end{aligned}}
\tag{GradosLog}
$$
En la segunda línea se usa la variable de §35, proyectada en relojes posteriores a la marca, y en la tercera el pasado de §34. La última cota es simultánea para $n,l\ge1$.

En efecto sea $T=P$ o $S$ según el caso y $m=\lfloor b\log T\rfloor$ con $b\le1$. Interpolando las dos estimaciones respectivas de listas se obtiene para el $L$ de (GradosNormalizados)
$$
             L\le C_K(1+\log T)^{C_K} T^{2/q},
$$
porque $1/q'=1-1/q$. Primero se elige $q$ par fijo de modo que $4/q<\epsilon/3$. Luego tomamos $b>0$ suficientemente pequeño para que $2b\log(4eq)<\epsilon/3$. Los factores logarítmicos, incluido $m+1$, se absorben para $T$ grande. Así la suma de las masas hasta grado $m$ de cada $Z$ de §§37.2–37.3 es $O_{K,\epsilon}(T^\epsilon)$. Restringir los relojes proyectados a un subconjunto determinista sólo reduce la suma, pues restringe los argumentos del núcleo.

Para $P$ se restringe al pasado y se deshace el factor $P$ de $Z=Pp_i$ antes de sumar los $P$ sitios, lo cual da la primera cota. En la recta $b_x=1$ y la proyección sobre $(0,s]$ dan la segunda. Para la tercera, por la isometría distinguiendo el punto de tiempo **más reciente** de cada núcleo de $F_{n,l}$, la masa hasta $m$ es la integral sobre $0<s<S$ y suma sobre $i$ de las masas hasta $m-1$ de
$$
    \frac1l\left(\sum_{x=-i}^{-i+l-1}U_x-
                  \sum_{x=n-i}^{n-i+l-1}U_x\right)
$$
proyectadas en el pasado de la marca, restringido a la duración $S-s$. Aquí se trasladó la última marca $(i,-s)$ a $(0,0)$ y el destino al tiempo $s$. Se justificó la identificación de los núcleos en §36.1 y en (UltimoGrado) de [grados_cortos.md](grados_cortos.md). Basta tratar la primera de las sumas de intervalos y tomar un factor cuatro. En una clase de $i$ módulo $l$ son disjuntos. En cualquier subfamilia finita, dando signos independientes simétricos a esos intervalos, para cada elección resulta uno de los $Z$ de §37.2 antes de dividir por $l$. Al promediar en los signos desaparecen los términos cruzados y la suma de las masas de los intervalos queda acotada por $C S^\epsilon$. Agotamos la clase, sumamos las $l$ clases, dividimos por $l^2$ e integramos en $s$. Esto concluye la prueba.

Por ejemplo, bajo el fallo de cualquier potencia $p\in(2,3]$, se pueden eliminar los grados hasta $b_K\log t$ en (GradosFallo) con $l=n$ y en (GradosRespuesta), conservando sendos minorantes de los mismos órdenes. Para verlo se usa $\epsilon=1/6$ y se disminuye $b$ por el factor fijo entre los horizontes. En el segundo caso $t^{1/6}=o(H^{5/2}/\sqrt t)$ pues $t=o(H^3)$. En el primero es la misma comparación luego de multiplicar por $t/R$. En el anillo, si $\sqrt P D_k\to\infty$, la masa de los grados entre $b_K\log P$ y $C_K/D_k$ es al menos $D_k/2$ tomando la constante superior suficientemente grande por (ContactoRuido). No se obtiene una mejora de la potencia de presión.

Otra consecuencia es que a **tasa común suficientemente pequeña pero fija**, para cada $\epsilon>0$ hay $z_\epsilon>0$ tal que
$$
     f_P(z)\le C_{K,\epsilon} P^{-1+\epsilon},\qquad
     g_P(z,z)\le C_{K,\epsilon} P^{-1+\epsilon}
                 \qquad(0\le z\le z_\epsilon).
\tag{PocoComun}
$$
Se usa (GradosLog) con $\epsilon/2$, se absorbe el factor $1+b\log P$ para esos grados y se elige $z_\epsilon$ con $b|\log z_\epsilon|>1$ para pagar el resto por (ContactoRuido). En el intervalo de (CompararContactos) la tasa común tiende a uno, donde este último razonamiento ya no absorbe los grados grandes.

### 37.5. Una mejora de la cota de lista para la primera norma

En la recta, (TotalPremio) de [premio_espacial.md](premio_espacial.md) §5 permite incluso para cualquier lista finita previa o posterior a la marca, con los mismos convenios de §37.2,
$$
                         \mathbb E|Z(Q)|\le C_K(1+|Q|)^{a+2}
\tag{ListaUniforme}
$$
con $a>2(p_0+1)/(p_0-1)$, para la potencia disponible $p_0$. En el telescopado de §37.2, al tratar una adición con tiempo $w\ge0$ todas las precedentes están en su pasado y la duración restante es $s-w$. Se aplica (TotalPremio) con esa marca de prueba y el conjunto de adiciones anteriores, una vez trasladada la marca a cero. El sumando ya incluye todos los destinos y tiene primera norma a lo sumo $C_K(1+|Q|)^{a+1}$. Basta sumar. El control de segunda norma sigue dependiendo del horizonte. Esta extensión no se necesita para (GradosLog).

## 38. Separación temporal y primera frecuencia del desplazamiento relativo

**Resultado parcial bajo (CU).** En §36 la suma sobre las filas de cada núcleo pierde la fase relativa de las dos partes de la lista. Aquí la separamos por Fourier. El resultado combina (CambiarMarca) con una prueba nueva de dos elevaciones en extremos independientes. En un fallo el exceso de masa debe aparecer en listas que, además de tener grados intermedios, tienen un intervalo entre puntos consecutivos de longitud comparable con $t$. En ese intervalo basta la primera frecuencia del giro de la lista posterior. Los puntos de la lista son argumentos de núcleos de Poisson. El intervalo no se exige libre de marcas ordinarias.

### 38.1. Núcleos con un intervalo que atraviesa el corte

Mantenemos las convenciones de §36. Sea $\zeta=\exp(2\pi\mathrm i/P)$. Para $s\ge0$ y $d\in\mathbb Z/P$ ponemos
$$
   (\tau_d b)_j=b_{j+d}-rd,\qquad
   W(s;h,b)=\frac1P\sum_{d=0}^{P-1}\zeta^d F_s(h,\tau_d b),
   \qquad F_s(h,b)=\mathbb E_\omega M(h(s),b)
$$
como en §19.1. La operación $\tau_d$ es periódica por la torsión. El término $W$ no depende de los anclajes. Se anula en media al integrar en cualquiera de los perfiles por separado, por invariancia de los gradientes en rotaciones y equivariancia de la evolución. Para verlo con alturas ancladas se puede restar al directo la media de $h_i+ri$ y al reflejado la de $b_i-ri$ en el período. Esos centrados preservan las leyes ante los giros corregidos y su efecto sobre $W$ es nulo.

Tomemos $h$ desde el pasado hasta cero y $b$ desde el futuro posterior a $s$. Con $T>0$ sea $\mathcal H_{s,T}$ la información de los relojes de los dos intervalos $(-T,0)$ y $(s,s+T)$. Para $l\ge2$, $1\le a<l$, $w\in(0,\infty)^{l-1}$ y una lista de filas $\mathbf i$, definamos
$$
 \begin{split}
 K_{l,a}^{(1)}(\mathbf i;w)
    &=P^{-1}\sum_{d=0}^{P-1}\zeta^d
       K_l(i_1,\ldots,i_a,i_{a+1}+d,\ldots,i_l+d;w),\\
 L_{s,T}(a,w)
    &=\left|\left\{x\in[0,w_a-s]\ :\
      x+\sum_{j<a}w_j\le T,\quad
      w_a-s-x+\sum_{j>a}w_j\le T\right\}\right| .
 \end{split}
$$
Las barras son longitud, cero para $w_a\le s$. Para $T=\infty$ se usan las dos semirrectas y $L_{s,\infty}=(w_a-s)^+$. Se tiene la identidad
$$
 \boxed{\displaystyle
 \|\mathbb E[W(s;h,b)\mid\mathcal H_{s,T}]\|_2^2
   =\sum_{l\ge2}\sum_{a=1}^{l-1}
      \int L_{s,T}(a,w)
           \sum_{\mathbf i}|K_{l,a}^{(1)}(\mathbf i;w)|^2\,dw .}
\tag{GiroIntervalo}
$$

**Prueba.** Los puntos a izquierda de cero son inserciones en el directo, los posteriores a $s$ son inserciones en la máscara, y en el medio se promedia toda la losa. Las proyecciones que sólo tienen argumentos de un lado son cero por el centrado anterior. Para las que tienen puntos en los dos lados, fijamos un intervalo determinista que los contiene a todos y propagamos de un extremo al otro como en (CambiarMarca). Las diferencias mixtas anulan las dos constantes de anclaje, incluso si cada una dependía de todos los relojes de su lado. Girar la máscara equivale a trasladar los relojes futuros por $-d$, dejando los anteriores y la losa fija sin cambio. Al evaluar el núcleo sobre una lista dada se trasladan por tanto sus filas posteriores por $-d$. Esto da el conjugado de $K_{l,a}^{(1)}$ al cambiar $d$ por $-d$ en la suma, ya que $K_l$ es real. El módulo no cambia. La identificación vale por la prueba contra conteos compensados de §36.1, con segunda norma finita por los momentos del rango a período fijo. Al ordenar los tiempos se retiran los factoriales. Si el último punto anterior es $-x$, el primero posterior es $w_a-x$ y el cambio de variables a $x,w$ tiene jacobiano absoluto uno. Las restricciones de los intervalos dan exactamente la longitud indicada. Esto demuestra (GiroIntervalo), también por agotamiento para $T=\infty$.

En particular, para $s=T$ sólo pueden intervenir listas con $\sum_j w_j\le3T$ y $w_a>T$. Hay a lo sumo dos índices posibles en cada lista. Por Jensen en los giros y traslación de las filas sumadas, para cualquier conjunto $\mathcal I$ de grados la porción de la derecha con $l-1\in\mathcal I$ es a lo sumo
$$
                         2T\sum_{j\in\mathcal I}c_j .
\tag{CorteGiro}
$$
Se usa $L_{T,T}\le T$. Sin la restricción en ambos intervalos exteriores no se tendría este conteo de dos índices.

### 38.2. Potencia de presión y predicción de la primera frecuencia

Para $2<p\le3$ y $\nu=2/(p+1)$, la potencia $p$ equivale localmente a
$$
 \boxed{\displaystyle
 \|\mathbb E[W(T;h,b)\mid\mathcal H_{T,T}]\|_2^2
           \le C_K P^{2\nu},\qquad
 P^{4/3}\le T\le P^{2p/(p+1)},\quad r=k/P\in K.}
\tag{ArmonicaContacto}
$$
Se admite restringir a períodos pares. Para la necesidad se observa que $|W(s)|\le\operatorname{osc}_i(b_i-ri)$ por comparación de las máscaras, restando al sumar una máscara constante en coordenadas corregidas. La oscilación es a lo sumo la de $a_i-ri$ para $b_i=\max(a_i,a_{i+1})$, pues el segundo término sólo tiene el desplazamiento fijo $r$ en el máximo de los valores corregidos. Basta (GlobalN) de [multilineas.md](multilineas.md) §16.1 a la potencia disponible. Para la suficiencia demostraremos el siguiente enunciado en los récords de fallo,
$$
        \|\mathbb E[W(T;h,b)\mid\mathcal H_{T,T}]\|_2
                          \ge c_J H,\qquad
        P\asymp_J R,\quad T\asymp_J t.
\tag{DosElevaciones}
$$
Se cumple $T/P^{4/3}\to\infty$ por $t/H^2\to\infty$, y $T/P^{2p/(p+1)}\to0$ por $t/H^p\to0$. Como $H/P^\nu\to\infty$, esto contradice (ArmonicaContacto). En particular el caso $p=3$ vuelve al vacío de §1 por §30.2. La estimación de (ArmonicaContacto) a exponente tres permanece abierta.

### 38.3. Dos perfiles altos con elevaciones localizadas

Usamos exactamente los parámetros de [armonica_anillo.md](armonica_anillo.md) §§2–4. Fijamos $2<p_-<p_0<p$, con la potencia $p_0$ disponible en la ampliación, y el récord bilateral de §34.3. Para $J$ entero grande fijo, antes de avanzar en el récord,
$$
   A=J^{7/6},\quad P=2\lceil AR/2\rceil,\quad
   k=\lfloor P\rho+1/2\rfloor,\quad r=k/P,\quad c=v'(r),\quad
   u=\tau t,\quad T=Ju .
$$
En esta prueba $o_*(J^{5/6}H)$ indica que el límite superior en el récord del cociente en módulo por $J^{5/6}H$ tiende a cero al hacer crecer $J$. Las cotas de [armonica_anillo.md](armonica_anillo.md) §2 se usan con constantes independientes de $J$ para récords suficientemente avanzados según $J$. En particular
$$
 \mathbb E\operatorname{osc}(h_i+ri)\le C A^{\nu_-}H,\qquad
 T(v(r)-V)\le C H J A^{-2(1-\nu_-)},\qquad
 \nu_-=2/(p_-+1)<2/3 .
$$
Ambos miembros derechos son $o_*(J^{5/6}H)$. Escribimos $B_T=H(J\tau)^{1/p_-}$ para $J\tau>1$. La prima máxima inclinada $W_w^{\rm lib}(y)$ de todos los caminos del anillo en un intervalo de duración $w$ satisface (SuperiorArmonica) a las pendientes $y=r+O_J(R/t)$ usadas abajo. Es la estimación de (TodoAnillo), con $B_u\asymp H$ y $B_T$ como arriba. El rango $P/R_T$ tiende a infinito al elegir $J$ grande, por lo que se admiten también los puentes (Ban) en duración $T$.

En el intervalo $[-T,0]$ imponemos el evento $E_-$ de $J$ puentes altos consecutivos de (PuenteAlto) en el anillo, desde $0,n,\ldots,(J-1)n$, duración $u$ y avance $n=cu+O(R)$. Es la prueba de existencia en bandas de radio $D_* R$ de [armonica_anillo.md](armonica_anillo.md) §3. En $[T,2T]$ imponemos el mismo evento $E_+$ en el reflejado, con espacio y tiempo invertidos. Los sucesos son independientes, sólo usan $\mathcal H_{T,T}$ y cada uno tiene probabilidad al menos $\pi_*^J$ con $\pi_*>0$. Las alturas ordinarias se anclan en cero en la fila cero de cada extremo exterior. Se propaga el directo hasta cero y el reflejado $a$ hasta $T$. En los dos lados del intervalo central ponemos
$$
  U_i=h_i(0)+ri-Tv(r),\qquad
  B_j=b_j(T)-rj-Tv(r),\qquad b_j(T)=\max(a_j(T),a_{j+1}(T)).
$$
Sean $U_*=\max U_i$, $B_*=\max B_j$ y $x_*=Jn$, $y_*=-Jn$. En $E=E_-\cap E_+$ se tiene $U_*, B_*\ge zJH$ para un $z>0$ fijo. Para $\delta_*=1/100$ definimos
$$
 Z=\max\left\{0,-\min U,-\min B,\
       \max_{d_P(i,x_*)\ge\delta_*P}U_i,\
       \max_{d_P(j,y_*)\ge\delta_*P}B_j\right\}.
$$
Afirmamos que
$$
                       \mathbb E[Z\mid E]=o_*(J^{5/6}H).
\tag{ExteriorElevaciones}
$$

Para el mínimo del directo usamos asociación con $E_-$ de la altura mínima corregida, creciente en los relojes para cada perfil inicial. La parte negativa del mínimo cuesta a lo sumo su media sin condicionar en $E_-$, acotada por
$$
             T(v(r)-V)+\mathbb E\operatorname{osc}(h_i+ri)
                  +\mathbb E|h_0(0)-TV| .
$$
Para evitar pedir una cota temporal separada, también se puede proceder directamente como sigue. Para cada destino se toma el puente de avance $\lfloor cT\rfloor$ desde el sitio correspondiente, con déficit medio $C B_T$ excepto en falta de acceso de probabilidad menor que toda potencia inversa de $T$. En falta de acceso se toma la vertical desde ese destino, a costo a lo sumo $T v(r)$ más la oscilación inicial. La pendiente de comparación se elige con velocidad $\lfloor cT\rfloor/T$, con costo por (CU) de orden $1/T$. Así la media de la parte negativa de $U_0$ sin condicionar cuesta $C B_T+\mathbb E\operatorname{osc}(h_i+ri)+o_*(H)$, y para el mínimo se añade la oscilación final de la misma ley que la inicial. En el reflejado se usa lo mismo y $b_j\ge a_j$.

Para el exterior del arco, un camino que evita las bandas tiene su mejor premio inclinado, en parte positiva tras restar $Tv(r)$, independiente de $E_-$ por las listas de cobros de §18.5. Se toma el máximo en **todos** los destinos al hacer esta comparación. Su media está acotada por $C B_T\log(2+A)$ gracias a (SuperiorArmonica). A esto se suma la oscilación inicial, independiente. Si el camino toca una banda y termina en el exterior, su avance $m$ desde la visita en $w$ cumple
$$
       |m-c(T-w)|\ge \delta_*P/2
$$
para $J$ suficientemente grande, pues el centro de la banda está en $(n/u)w$ y el error respecto del avance característico es $O(JR)=o_{J\to\infty}(P)$. Se permite reducir el radio de exclusión a $\delta_*P/2$ en la prueba, con la correspondiente reducción constante en esta desigualdad para tratar el vecino de la máscara. En (SubBanda) de §18.5 se toman las pendientes $r,r\pm\lambda P/T$ con $\lambda>0$ pequeña fija. En cada subtramo de una de las $J$ losas se paga sobre la tangente a lo sumo $C J^{1/5}H$. La probabilidad de fallo condicional es menor que toda potencia inversa de $J$ en límite superior en el récord. En efecto cada prueba usa su losa y se condiciona sólo en el éxito del puente de esa losa, a costo $1/\pi_*$. La unión sobre celdas diádicas se hace hasta duración $t^{1/4}$ y los restos se prolongan verticalmente como en [armonica_anillo.md](armonica_anillo.md) §4. Se usa $r$ hasta la visita y la pendiente del signo del desvío después. El exceso inclinado a $r$ es entonces a lo sumo
$$
            C J^{6/5}H-c_1 P^2/T<0 ,
$$
puesto que $P^2/T\asymp J^{4/3}H$. Para el fallo, el exceso positivo sobre $Tv(r)$ del premio sin fronteras tiene segunda norma condicional $\le C JH\log(2+A)$ sumando por losas con (SuperiorArmonica) y $1/\pi_*$. Se paga por Cauchy–Schwarz. En el reflejado se invierte el sentido, y para pasar a $b$ se permite el vecino y el costo acotado $|r|$. Esto prueba (ExteriorElevaciones).

### 38.4. Cobro en la frecuencia uno a través de la losa no revelada

En la losa central consideramos las trayectorias de duración $T$. Para cada giro $d$ restamos una cantidad independiente del giro y ponemos
$$
   L(d)=F_T(h,\tau_d b)-3Tv(r)-\max(U_*,B_*).
$$
En efecto el premio para un camino que sale de $i$ y tiene desplazamiento $m$ es, además de $3Tv(r)$,
$$
            U_i+B_{i+m+d}+\text{premio del camino}+rm-Tv(r).
$$
Los valores $U,B$ se fijan antes de promediar en la losa. En $E$ se dispone de las tres estimaciones siguientes.

1. Para todo $d$,
$$
                        L(d)\ge -Z-C B_T-o_*(H).
\tag{BaseGiro}
$$
En esta estimación el error se puede tomar determinista con cociente por $H$ tendiendo a cero en el récord para cada $J$ fijo. En efecto, si $U_*\ge B_*$ se parte de un sitio que da $U_*$ y se toma el avance $\lfloor cT\rfloor$. En el otro caso se elige el destino que recoge $B_*$ y se parte a esa distancia. Se usa el puente de §38.3 y en el fallo de acceso se conserva el mismo extremo de altura mayor mediante la vertical. El otro extremo vale al menos $-Z$.

2. Sea $d_0=y_*-x_*-\lfloor cT\rfloor$ módulo $P$. Vale
$$
    \mathbb E\left[\max_{d_P(d,d_0)\ge P/4} L(d)^+\mid E\right]
                                    =o_*(J^{5/6}H).
\tag{LejosGiro}
$$
En efecto, si uno de los dos extremos está fuera de su arco de radio $\delta_*P$, entre ambos contribuyen a lo sumo $\max(U_*,B_*)+Z$. El premio adicional en parte positiva cuesta $C B_T\log(2+A)$ en media por (SuperiorArmonica). Si están ambos dentro, para cualquiera de esos giros se requiere $|m-cT|\ge P/6$ en el levantamiento. Aplicando (SuperiorArmonica) en $r\pm\lambda P/T$ se acota el premio inclinado centrado por
$$
   -c_2 P^2/T+
   \max_{\pm}\big(W_T^{\rm lib}(r\pm\lambda P/T)
                                  -T v(r\pm\lambda P/T)\big)^+ .
$$
Basta elegir $\lambda$ pequeña por (CU), y el término aleatorio de nuevo cuesta $C B_T\log(2+A)$. Falta acotar el exceso positivo de $\min(U_*,B_*)$ sobre $c_2P^2/T$. Para $U_*$ se usa la oscilación inicial de media $O(A^{\nu_-}H)$ y la suma de los excesos positivos de los $J$ intervalos de los puentes, de segunda norma condicional $O(JH\log(2+A))$. Para esa suma se usa $(x-a)^+\le x^2/a$ con $a=c_2P^2/T$. Da $O(J^{2/3}H\log^2(2+A))=o_*(J^{5/6}H)$. Todas las cotas fueron simultáneas en los giros lejanos. (ExteriorElevaciones) prueba (LejosGiro).

3. En $E\cap\{Z\le zJH/2\}$ tomemos ganadores $x,y$ de $U,B$. Ambos pertenecen a los arcos de radio $\delta_*P$ y por tanto $d_1=y-x-\lfloor cT\rfloor$ está a distancia a lo sumo $2\delta_*P$ de $d_0$. Para $\theta>0$ suficientemente pequeña fija, en todos los giros a distancia $\le\theta JR$ de $d_1$ se tiene
$$
                  L(d)\ge zJH/2
\tag{CercaGiro}
$$
para $J$ grande fijo y récord suficientemente avanzado. Para comprobarlo elegimos el desplazamiento $m$ tal que $x+m+d=y$ módulo $P$ y $|m-cT|\le1+\theta JR$. Con $v'(r')=m/T$ se cumple $|r'-r|=O_J(R/t)$ y
$$
              T v(r')+(r-r')m\ge T v(r)-C(1+\theta JR)^2/T.
$$
Se usa (Ban) a la pendiente $r'$ y por lo tanto con el mismo margen en $P/R_T$ para todo el arco. Se está estimando una media condicional para cada $d$, sin pedir accesos simultáneos. Si falla el acceso, se mantiene el mayor extremo mediante una vertical, con pérdida sobre la suma de los dos extremos a lo sumo $\min(U_*,B_*)+Z+Tv(r)$. Así, con $\delta_T\le C_q T^{-q}$ para cualquier $q$ fijo y los márgenes de §38.3,
$$
 L(d)\ge (1-\delta_T)\min(U_*,B_*)-\delta_T(Z+Tv(r))
                       -C B_T-C(1+\theta JR)^2/T .
$$
Se aplica el minorante de los máximos y $Z\le zJH/2$. Como $R^2=tH$, se escoge $\theta$ pequeña para absorber $C\theta^2 JH/\tau$, después $J$ grande para $B_T=o_{J\to\infty}(JH)$ y finalmente se avanza en el récord. Esto demuestra (CercaGiro).

Promediamos ahora $L(d)\cos(2\pi(d-d_0)/P)$ en $d$. El coseno es al menos $1/2$ en el arco de (CercaGiro), de fracción $\ge c\theta JR/P$, para $J$ grande. En el resto de la parte positiva del coseno basta (BaseGiro), y en la negativa se usa (LejosGiro). Por (ExteriorElevaciones), $\mathbb P(Z>zJH/2\mid E)$ tiende a cero en el límite sucesivo. Luego
$$
 \operatorname{Re}\mathbb E[\zeta^{-d_0}W(T;h,b)\mid E]
      \ge c_3\frac{J^2 R}P H-o_*(J^{5/6}H)\ge c_4 J^{5/6}H .
$$
El arco de cobro puede depender de los máximos efectivos, pero la fase $d_0$ es determinista. Como $E\in\mathcal H_{T,T}$ y $\mathbb P(E)\ge\pi_*^{2J}$, la contracción en segunda norma hacia el indicador de $E$ prueba (DosElevaciones).

### 38.5. Restricción simultánea de grados, posiciones y tiempos

En el mismo récord hay constantes $b_*,C_*,c_*>0$ fijas tales que
$$
 \boxed{\displaystyle
 \sum_{\substack{l\ge2:\\ b_*\log P<l-1\le C_*t/H^2}}
 \ \sum_{a=1}^{l-1}
 \int_{\substack{w_a>T\\ \sum_j w_j\le3T}}
       \sum_{\mathbf i}|K_{l,a}^{(1)}(\mathbf i;w)|^2\,dw
                       \ \ge\ c_* H^2/t .}
\tag{ListasSeparadas}
$$
En efecto en (GiroIntervalo) con $s=T$ la masa de los grados $l-1\le b_*\log P$ cuesta a lo sumo $C T P^{-1+1/4}$ por (GradosLog) y (CorteGiro). Es $o(H^2)$, pues $t\le H^3$ implica $t/H^2\le R^{1/2}$ y $P\asymp_J R$. Para $l-1>C_*t/H^2$ se usan (ContactoRuido) y (CorteGiro), con costo a lo sumo $C_K TH^2/(C_* t)$. Fijado $J$, tomamos $C_*$ suficientemente grande para preservar la mitad del cuadrado de (DosElevaciones). Dividiendo por $T$ y usando $L_{T,T}\le T$ queda (ListasSeparadas).

Para el fallo cúbico $t/H^2=o(\sqrt P)$, $H^2/t\gg P^{-1/2}$. Por ello sería suficiente demostrar una cota $O_K(P^{-1/2})$ de la suma en (ListasSeparadas), por ejemplo hasta grado $\sqrt P$ y en el rango de tiempos de (ArmonicaContacto). La frecuencia cero y las oscilaciones puramente locales de la lista no intervienen en esa condición. Todavía falta la cota uniforme de la primera frecuencia.

## 39. Información de una ventana ordinaria y energía en el borde

**Otra estrategia por (TestV).** Los experimentos de §§36–38 usan una pendiente en cada prueba. Volvemos ahora a dos pendientes en la recta y a la probabilidad de un vacío. La ley de prueba es la mezcla de dos leyes ordinarias, con etiqueta oculta. No es la ley de Palm de una discrepancia. Las identidades de esta sección sólo usan la estacionariedad, los momentos locales y la forma del generador. El criterio de borde que se deduce de ellas es condicional.

### 39.1. Proyección de la etiqueta y ganancia por sitio

Sean $r,r+\delta$ en la ampliación del compacto, $\delta>0$. Elegimos $\Theta=-1,1$ con probabilidades iguales. Condicionalmente en $\Theta$ se observa el equilibrio de pendiente $r_\Theta=r+\delta(1+\Theta)/2$. Se mantiene la etiqueta fija al evolucionar. Escribimos $\mathbb E$ en la mezcla, $\mathbb E_\pm$ en las dos leyes y
$$
 Q_n=\mathbb E[\Theta\mid\eta_1,\ldots,\eta_n],\qquad
 e_n=\mathbb E Q_n^2,\qquad d_n=e_{n+1}-e_n ,
 \qquad Q_0=e_0=0.
$$
Las versiones se eligen en $[-1,1]$. Si $Q_{n+1}^{\rm izq}$ es la misma regla en el bloque de cero a $n$, entonces
$$
        d_n=\mathbb E|Q_{n+1}^{\rm izq}-Q_n|^2,\qquad
        \sum_{n\ge0}d_n=1 .
$$
En efecto las proyecciones son anidadas y la media empírica en el semieje identifica la pendiente casi seguramente por la ley de grandes números de [A]. Con la convención de [I] (TestV),
$$
    \|\mu_{r+\delta}^{[n]}-\mu_r^{[n]}\|_{\rm TV}
         =\mathbb E|Q_n|,\qquad
    \mathbb P\{J_\delta(r)>n\}\le 1-\mathbb E|Q_n|\le 1-e_n .
\tag{EtiquetaVacio}
$$
La primera igualdad se obtiene escribiendo sobre cada palabra la diferencia de sus dos probabilidades dividida por la suma para representar $Q_n$. La probabilidad de igualdad en cualquier acoplamiento está acotada por la suma de los mínimos, en particular para los relojes comunes. No se pide que el acoplamiento ordinario sea maximal.

Para un observable $g$ de los $n$ gradientes escribimos $\nabla_i g=g(\Phi_i\eta)-g(\eta)$ con
$$
 (\Phi_i\eta)_i=\eta_i-f(\eta_i),\qquad
 (\Phi_i\eta)_{i+1}=\eta_{i+1}+f(\eta_i),\qquad
 f(a)=1+a^+ .
$$
La notación es la acción inducida por la marca en las alturas. Las demás coordenadas quedan iguales. El generador que actúa sobre $g$ es $\sum_{i=0}^n\nabla_i$. Para funciones acotadas su integral es cero por compensación de esos $n+1$ relojes y estacionariedad en cada ley. También se anula después de multiplicar por cualquier función de $\Theta$ antes de integrar. Una versión modificada en un conjunto nulo del bloque no altera las expresiones siguientes, pues la suma de las medidas imagen del bloque actualizado en esos $n+1$ sitios es $n+1$ veces la ley del bloque.

Se cumple
$$
 \boxed{\displaystyle
     \sum_{i=1}^n\mathbb E(\nabla_i Q_n)^2+
     \mathbb E\big(Q_n(\Phi_0\eta)-Q_{n+1}^{\rm izq}\big)^2
          =d_n .}
\tag{InformacionSitio}
$$
En particular,
$$
       \sum_{i=0}^n\mathbb E(\nabla_i Q_n)^2\le4 d_n .
\tag{EnergiaEtiqueta}
$$

**Prueba.** Aplicando el generador al cuadrado de $Q_n-\Theta$,
$$
 \sum_{i=0}^n\mathbb E(\nabla_i Q_n)^2
      =2\sum_{i=0}^n\mathbb E[(\Theta-Q_n)\nabla_i Q_n]
      =2\mathbb E[(Q_{n+1}^{\rm izq}-Q_n)\nabla_0 Q_n].
$$
En los términos $i\ge1$ la variación es medible en el bloque, incluso para la salida por la derecha. Sólo la marca en cero requiere una observación a izquierda. Completando el cuadrado se obtiene (InformacionSitio) y Cauchy–Schwarz da (EnergiaEtiqueta). Por lo tanto se puede sumar la última cota en todos los tamaños de bloque con costo total a lo sumo cuatro.

Para una función estrictamente convexa diferenciable $\Phi$ en un entorno de $[-1,1]$ hay además una versión con la divergencia
$$
 \mathcal B_\Phi(u,v)=\Phi(u)-\Phi(v)-\Phi'(v)(u-v) .
$$
Se tiene
$$
 \sum_{i=1}^n\mathbb E\mathcal B_\Phi(Q_n,Q_n(\Phi_i\eta))
 +\mathbb E\mathcal B_\Phi(Q_{n+1}^{\rm izq},Q_n(\Phi_0\eta))
 =\mathbb E\Phi(Q_{n+1})-\mathbb E\Phi(Q_n).
\tag{InformacionConvexa}
$$
En efecto la pérdida predictiva es $\mathcal B_\Phi(\Theta,v)$. Dada una observación con media posterior $a$, la diferencia de pérdidas condicionales medias entre el predictor $v$ medible en la observación y el óptimo $a$ es $\mathcal B_\Phi(a,v)$ por expansión. Aplicamos estacionariedad a la pérdida con $v=Q_n$ y usamos como óptimo $Q_n$ en las marcas $i\ge1$, y $Q_{n+1}^{\rm izq}$ en la marca cero, tanto antes como después de ensayar la actualización sobre la observación ampliada. El beneficio de la observación ampliada es el miembro derecho. La identidad usa la divergencia en el orden escrito.

### 39.2. Un criterio de borde en una sola pendiente

Para $g$ real acotada en el bloque, escribimos
$$
    \mathcal E_{s,n}(g)=
         \mathbb E_s\sum_{i=0}^n(\nabla_i g)^2
$$
en la ley ordinaria de pendiente $s$. Sea $\phi$ un observable real de una cantidad fija $a$ de sitios que se coloca en el borde izquierdo o derecho del bloque para $n\ge a$. Suponemos segundos momentos uniformes y
$$
           |\mathbb E_{r+\delta}\phi-\mathbb E_r\phi|
                        \ge c_K\delta .
$$
Sirven el gradiente y la actividad $f(\eta)$ del sitio del borde, pues sus medias son $s$ y $v(s)$ y $v'$ está separado de cero. Con la misma elección de extremo para todas las pendientes, sería suficiente la estimación
$$
 \boxed{\displaystyle
     |\operatorname{Cov}_s(\phi,g)|^2
        \le C_K n^\alpha\mathcal E_{s,n}(g)
         \quad(s\in K,\ n\ge a,\ g\text{ acotada}) .}
\tag{BordeNegativo}
$$
Para $0\le\alpha<1$ daría
$$
 \mathbb P\{J_\delta(r)>n\}
           \le \frac{C_K}{\delta\, n^{(1-\alpha)/2}}
                  \qquad(n\ge2a).
\tag{GananciaBorde}
$$
El caso $\alpha=0$ resuelve (Objetivo) directamente y un valor $\alpha<(3-p_0)/(p_0+1)$ daría una mejora sobre la potencia disponible $p_0$ por el paso de [I] (Vacio) para $\gamma'=2/(1-\alpha)$. Es una desigualdad de norma negativa para la forma cuadrática de la dinámica, con dos términos de borde. Se pide para una función local, sin constante de Poincaré uniforme del proceso completo.

**Prueba condicional.** Escribamos $m_\pm=\mathbb E_\pm\phi$. Puesto que $\mathbb E Q_n=0$ y $\mathbb E[\Theta Q_n]=e_n$, se tiene $\mathbb E_\pm Q_n=\pm e_n$. Por proyección de la etiqueta contra $\phi$,
$$
    \frac{\operatorname{Cov}_+(\phi,Q_n)+
          \operatorname{Cov}_-(\phi,Q_n)}{2}
               =\frac{m_+-m_-}{2}(1-e_n).
\tag{RespuestaEtiqueta}
$$
Con (BordeNegativo), Jensen y (EnergiaEtiqueta), resulta
$$
          c_K\delta^2(1-e_n)^2\le C_K n^\alpha d_n .
$$
Sumando para $a\le j<n$, usando que $1-e_j\ge1-e_n$ y $\sum_j d_j\le1$, se obtiene (GananciaBorde) por (EtiquetaVacio). El caso $\alpha=0$ da $O_K(A^{-1/2})$ en el límite superior con $n=\lfloor A/\delta^2\rfloor$. Todos los controles de borde se piden en la ampliación del compacto antes de disminuir $\delta$.

Basta la misma cota de covarianzas para los $Q_n$ en las dos leyes, o su media cuadrática. Para esa restricción se puede incluso poner en la derecha la energía del salto **de entrada** solamente. Más precisamente, por la igualdad antes de completar el cuadrado, si llamamos $E_n=\sum_{i=0}^n\mathbb E(\nabla_i Q_n)^2$, entonces $E_n^2\le4 d_n\mathbb E(\nabla_0 Q_n)^2$. Esto no controla las covarianzas por sí solo.

### 39.3. Lo que exigiría un fallo de (Objetivo)

En tal fallo existen un compacto, $A_j\to\infty$, $\delta_j\downarrow0$, $r_j$ en el compacto, $\epsilon_*>0$ y longitudes $N_j=\lfloor A_j/\delta_j^2\rfloor$ tales que en cada bloque de largo $n\le N_j$ se tiene $1-e_n\ge\epsilon_*$ por (EtiquetaVacio). En por lo menos la mitad de los enteros de $[N_j/2,N_j]$, para $j$ grande,
$$
      \sum_{i=0}^n\mathbb E(\nabla_i Q_n)^2\le C/N_j,
\qquad
      \left|\tfrac12\sum_{\pm}\operatorname{Cov}_\pm(\phi,Q_n)\right|
              \ge c_K\epsilon_* \delta_j .
\tag{EtiquetaLenta}
$$
La primera afirmación usa la suma de (EnergiaEtiqueta), la segunda (RespuestaEtiqueta). Son válidas a la vez para ambos extremos y para todo observable admitido, con su constante de sensibilidad. Así el fallo obligaría a un cociente de covarianza al cuadrado sobre energía de orden al menos $c A_j$ para una de las dos pendientes, incluso usando las pruebas acotadas y proyectivamente consistentes que proceden de la etiqueta. No se ha construido ese fallo ni excluido (EtiquetaLenta).

**Precaución.** En (BordeNegativo), por Cauchy–Schwarz la parte de un observable que se escribe como divergencia de un campo de segunda norma uniformemente acotada queda controlada. Si la representación de la propia función, sin centrar en cada pendiente, tuviese la misma divergencia con integral nula para todas ellas, su media sería cero y no cumpliría la sensibilidad requerida en §39.2. Tampoco se sigue una desigualdad de borde de la independencia del próximo reloj. El valor que éste transmite se evalúa en el perfil anterior al salto.


## 40. Qué exige el criterio de borde y cómo restringir sus pruebas

### 40.1. Costo exacto de las funciones lineales

**Resultado demostrado.** Fijemos una pendiente $s$ y una función $\phi$ de un número fijo de sitios del extremo izquierdo. Definamos
$$
 S_j=\sum_{i=1}^j(\eta_i-s),\qquad C_j=\mathbb E_s[\phi S_j],\qquad
 C_0=0,\qquad \overline C_n=\frac1{n+1}\sum_{j=0}^n C_j .
$$
Para el extremo derecho los sitios se cuentan desde ese extremo hacia la izquierda. Sea $M_s=\mathbb E_s f(\eta_0)^2$, entre uno y una constante del compacto. En la ley estacionaria ordinaria,
$$
 \boxed{\displaystyle
 \sup_{a\ne0}\frac{\operatorname{Cov}_s(\phi,\sum_{j=1}^n a_j\eta_j)^2}
                     {\mathcal E_{s,n}(\sum_{j=1}^n a_j\eta_j)}
       = M_s^{-1}\sum_{j=0}^n(C_j-\overline C_n)^2 .}
 \tag{BordeLineal}
$$

**Prueba.** Con $a_0=a_{n+1}=0$ la energía del observable es $M_s\sum_{j=0}^n(a_j-a_{j+1})^2$, pues la masa transmitida por la marca en $j$ es $f(\eta_j)$. Por partes la covarianza es $\sum_{j=0}^n C_j(a_j-a_{j+1})$. Las diferencias recorren todo el subespacio de suma cero y la norma al cuadrado de la proyección da el resultado. La misma cuenta vale en orden inverso pues se invierten y cambian de signo las diferencias en la energía. Una desigualdad para pruebas acotadas pasa a las lineales truncando el valor de la suma. Los truncamientos son contracciones, de modo que se puede usar convergencia dominada en la energía y convergencia cuadrática en la covarianza.

Supongamos ahora que el lado derecho es $\le C_K n^\alpha$ para algún $0\le\alpha<1$, uniformemente en las pendientes de un compacto interior. Hay una constante $C_\infty(s)$ uniformemente acotada con
$$
       \sum_{j=0}^n(C_j-C_\infty(s))^2\le C'_K n^\alpha .
\tag{LimiteBorde}
$$
En efecto para $n\le m\le2n$ la diferencia de los promedios entre $n$ y $m$ es $O(n^{(\alpha-1)/2})$ por Cauchy–Schwarz en $0,\ldots,n$ centrando en $\overline C_m$. La serie diádica converge y, empezando en cualquier $n$, da esa cota para el error al límite. Se absorben los tamaños iniciales por los segundos momentos. La implicación inversa para el supremo lineal es inmediata. En particular para $\alpha=0$ se pide un resto de cuadrado sumable, no sólo convergencia de los promedios.

Para $\phi=\eta_1$ se tiene exactamente
$$
     V_s(n):=\mathbb E_s S_n^2
              =2\sum_{j=1}^n C_j-n C_1
$$
por traslación y simetría de la covarianza de dos gradientes. Por tanto
$$
    V_s(n)=(2C_\infty(s)-C_1)n+O_K(n^{(1+\alpha)/2}) .
\tag{VarianzaBorde}
$$
El coeficiente es no negativo por el límite. Así, **cualquier** $\alpha<1$ en el test lineal del gradiente bastaría ya para (Objetivo). En efecto, la igualdad de las dos palabras implica que al menos una de sus sumas dista de su media en $\ge n\delta/2$. Chebyshev en las dos marginales da $C_K/(n\delta^2)$. No queda justificado (LimiteBorde) con las cotas previas de momentos de la suma.

### 40.2. Restricción a pruebas suaves bajo traslaciones y marcas

**Resultado demostrado bajo (CU), criterio condicional.** Para $g$ función de un bloque escribimos $\tau_i g$ para el mismo observable trasladado $i$ sitios a la derecha. Hay una constante numérica $C$ con la propiedad siguiente. En la mezcla de §39 y para cada entero $N$ grande existe una función $g$ a valores en $[-1,1]$ de los sitios $1,\ldots,3N$ tal que
$$
 \begin{aligned}
     \|(\tau_1-1)^a g\|_\infty&\le C_a N^{-a} &&(a\ge1),\\
     \|\nabla_i(\tau_1-1)^a g\|_{L^2(\mu_\pm)}
                &\le C_a N^{-1-a} &&(i\in\mathbb Z,\ a\ge0),\\
   \tfrac12\sum_{\pm}\operatorname{Cov}_\pm(\phi,g)
          &=\tfrac12(\mathbb E_+\phi-\mathbb E_-\phi)(1-e_n)
          &&\big(\phi\in L^2,\ \phi\text{ en }[N+1,\lfloor 3N/2\rfloor]\big)
 \end{aligned}
\tag{PruebaSuave}
$$
para un mismo $n\in[\lceil3N/2\rceil,2N]$. En cada pendiente se cumple además, para cualquier $1\le u\le N$,
$$
  \big\|g-\mathbb E_\pm[g\mid\eta_{1+u},\ldots,\eta_{3N-u}]\big\|_2
                       \le C_a (u/N)^a,\qquad a\ge1.
\tag{RecorteSuave}
$$

**Prueba.** Por (EnergiaEtiqueta) se elige $n$ en ese rango con energía de $Q_n$ en la mezcla $\le C/N$. Fijamos una función suave no negativa de integral positiva y soporte compacto en $(0,1)$. Sean $w_j$ sus valores en $j/N$ normalizados a suma uno. Se toma $g=\sum_j w_j\tau_j Q_n$, con $Q_n$ en $[1,n]$. Las diferencias de orden $a$ de los pesos valen $O_a(N^{-1-a})$ en $O_a(N)$ índices por el teorema del valor medio iterado. Esto da la primera cota. Para la segunda aplicamos Cauchy–Schwarz en $j$ a las diferencias de los pesos y a los saltos de las funciones trasladadas. Por estacionariedad, la suma en $j$ de las segundas medias de estos últimos está acotada por la energía de $Q_n$ en la pendiente individual, a lo sumo dos veces su energía en la mezcla. Para la tercera identidad, todo bloque de la mezcla contiene los sitios indicados. Vale (RespuestaEtiqueta) para cada término, pues esa igualdad sólo pide medibilidad en la palabra. Por último, salvo los pesos con $j<u$ o $j>N-u$, todas las palabras se leen en el intervalo recortado. La suma de los pesos excluidos es $O_a((u/N)^a)$ por suavidad y soporte. Usar la suma restante como predictor prueba (RecorteSuave).

Por consiguiente basta, en una pendiente por vez, controlar la covarianza con el gradiente en **un sitio central** por $C_K N^{-1/2}$ para las funciones que cumplen las dos cotas superiores de (PruebaSuave). Se puede incluir (RecorteSuave) o requerir un número finito de los órdenes $a$ con constantes suficientemente grandes. Se aplica la identidad en la mezcla y (EtiquetaVacio) a $2N$, y para longitudes impares se usa monotonía. Para $2N=\lfloor A/\delta^2\rfloor$ salvo una unidad se obtiene $O_K(A^{-1/2})$ en el límite superior. Aquí no se ensaya la cota con todas las funciones lineales del bloque.

La actividad del borde también permite una reducción lineal. En [borde de actividad](borde_actividad.md) §§1–4 se prueba que basta la versión de (BordeNegativo) con cualquier $\alpha<1$ para una sola familia de pesos suaves. (SumaActividad) de esa nota conserva incluso el signo al sumar en las escalas diádicas. En el extremo opuesto, [borde condicional](borde_condicional.md) da una divergencia para la innovación aportada por el reloj de salida. Queda la parte predecible desde las filas anteriores.

## 41. Perturbaciones acotadas transportadas por la característica

### 41.1. Una desigualdad con un operador discreto

**Equivalencia bajo (CU).** Tomemos una única pendiente $s$, la ley ordinaria $\mu_s$ y $c_s=v'(s)$. En gradientes de la recta, $P_u$ denota la transición durante $u$ unidades de tiempo con relojes futuros independientes y $\tau_j$ la traslación de observables de §40. Definimos
$$
       U_s=P_{1/c_s}\tau_1,\qquad X_s=\eta_0-s .
$$
Por traslación $U_s^j=P_{j/c_s}\tau_j$ para $j\ge0$. Se observa pues el sitio $j$ en tiempo $j/c_s$, sobre la característica de **esa** pendiente. El adjunto $U_s^*$ en la ley invariante es una contracción positiva que preserva uno, también en norma suprema esencial. Se puede definir como esperanza condicional del valor inicial dado el perfil completo final trasladado. Todas las potencias y adjuntos de esta sección se toman en una sola ley cada vez.

Sea $2<p\le3$, $\zeta=(p-1)/(2p)$ y $\gamma=(p+1)/(p-1)=1/\zeta-1$. Son equivalentes, localmente uniformemente en la pendiente,

1. $\Delta_b(s)=O(b^p)$.
2. Para todo $g$ real, $|g|\le1$, medible en los gradientes,
$$
   \boxed{\displaystyle
       |\mathbb E_s[X_s g]|\le
             C_K\|(1-U_s^*)g\|_\infty^\zeta .}
\tag{DerivaCaracteristica}
$$
3. Para cada $0<z\le1$ se pueden encontrar $F,Z$ en $L^1(\mu_s)$ con
$$
  X_s=(1-U_s)F+Z,\qquad
          \|F\|_1\le C_K z^{-\gamma},\qquad
          \|Z\|_1\le z .
\tag{PoissonCaracteristica}
$$

En la implicación de 2 hacia 1 basta pedir la cota para las funciones suavizadas de §41.3. En el caso crítico el miembro derecho de (DerivaCaracteristica) lleva potencia $1/3$. La incógnita de (PoissonCaracteristica) se permite no local y la ecuación admite un resto con signo arbitrario.

### 41.2. Implicaciones de la potencia y de la ecuación

Si vale 1, por [G] (DisM) en su régimen de potencia, para $j\ge1$,
$$
              \|U_s^j X_s\|_1\le C_K j^{-\zeta}.
\tag{TransicionCaracteristica}
$$
En efecto se toman dos perfiles iniciales independientes de ley $\mu_s$ y se usan los mismos relojes futuros. Condicionalmente en el primero, el gradiente final del segundo tiene media $s$. Jensen acota la norma por el desacuerdo absoluto medio de los dos gradientes. Por invariancia conjunta ante traslación se puede promediar en una ventana de $\lceil u^{(p+1)/(2p)}\rceil$ sitios, $u=j/c_s$. (DisM) acota la primera media de la suma absoluta por $C u^{1/p}$, lo que da la potencia indicada. El punto de esa estimación es intercalar los dos equilibrios entre comparadores comunes desde rectas de pendientes $s\pm K'k u^{-\zeta}$ según los orígenes extremos, sumar telescópicamente el ancho y pagar los fallos con las colas en $k$ antes de promediar. Es la comparación en [G] §12.1, también usada en [predicción](prediccion_fila.md) §3. Los tiempos y las ventanas de tamaño acotado se absorben por los momentos de un gradiente.

Tomamos $M=\lceil(C'_K/z)^{1/\zeta}\rceil$, con $C'_K$ suficientemente grande, $F=\sum_{j=0}^{M-1} U_s^j X_s$ y $Z=U_s^M X_s$. Por suma la primera norma de $F$ es $O_K(M^{1-\zeta})$. Esto prueba 3. De 3 resulta para $d_g=\|(1-U_s^*)g\|_\infty$ que
$$
             |\mathbb E_s X_s g|\le C_K d_g z^{-\gamma}+z .
$$
Si $0<d_g\le1$ elegimos $z=d_g^\zeta$, si $d_g=0$ pasamos al límite $z\downarrow0$, y si $d_g>1$ basta la primera norma de $X_s$. Así se obtiene 2.

### 41.3. Construcción de una perturbación lenta y sensible en caso de fallo

Supongamos que falla 1 en un compacto interior. Tomamos el récord bilateral de [I] (RecBi), en un compacto ampliado, con sus $t,H,R,\rho,m$ y $d=H/R=R/t$. En particular
$$
          H^p=mt,\qquad m\longrightarrow\infty,\qquad
          d\, t^\zeta=m^{1/(2p)} .
$$
Usamos [auditoría de (Vacio)](auditoria_vacio.md) §§1–5 en esta sucesión, con $r=\rho$, $\delta=\lambda d$, y sus constantes $h,\epsilon_*>0$. La selección bilateral mantiene la cota usada para $a\ge b$ y para $a<b$ sirve la convexidad desde cero. La reducción del margen de pendientes a una fracción fija menor de $d_0$ no afecta las perturbaciones $O(d)$. Así
$$
        \mathbb P(J_\delta(r)>\lfloor hR\rfloor)\ge\epsilon_* .
$$
Las dos pendientes se encuentran en el margen de (EspBi) y (CarBi), ya que $t\gtrsim H^{p_0}$ con $p_0>2$ y $d_0\gtrsim H^{-1/10^8}$.

Elegimos $N=\lfloor \min(1,h)R/4\rfloor$ y el $n$ de (PruebaSuave). En el presente argumento sirve también cualquier $n\in[\lceil 3N/2\rceil,2N]$. Tomemos $w_i$ como en la prueba de §40.2, y traslademos el observable de manera que el origen sea un sitio interior común a los bloques. Para fijar los signos escribimos
$$
           g_0=\sum_{i=1}^N w_i\,\tau_{-i} Q_n .
$$
Existe $s\in\{r,r+\delta\}$ con
$$
           \mathbb E_s[X_s g_0]\ge \tfrac12\lambda\epsilon_* d ,
\tag{SenalInicial}
$$
pues todos los sitios $i$ que tienen peso están en el bloque de $Q_n$ y la media entre pendientes de esas covarianzas es $\delta(1-e_n)/2$ por (RespuestaEtiqueta) y traslación. Usamos (EtiquetaVacio) en la dirección $1-e_n\ge\mathbb P(J_\delta>n)$.

Fijamos un $\varepsilon>0$ pequeño y $M=\lfloor\varepsilon t\rfloor$. Para $M\le j\le 2M$,
$$
       \left|\mathbb E_s[g_0(U_s^j X_s-X_s)]\right|
                    \le C_K\varepsilon^{1/p} H/N .
\tag{MoverSenal}
$$
Para probarlo, sea $u=j/c_s$. Por traslación el miembro izquierdo es el módulo de
$$
    \mathbb E_s\left[Q_n(\eta(0))
              \sum_{i=1}^N w_i(\eta_{i+j}(u)-\eta_i(0))\right].
$$
Los cambios de gradientes son $Z_{i-1}-Z_i$ con $Z_i=h_{i+j}(u)-h_i(0)+s j-u v(s)$. No se reanclan las alturas durante el paso. Por [I] (CarBi), trasladando los tiempos, $\|Z_i\|_1\le C B_u\le C_K\varepsilon^{1/p} H$, pues $j=c_s u$ y $u\le t$ para $\varepsilon$ pequeño. El corte inferior de (CarBi) se supera para cada $\varepsilon$ fijo. Sólo se necesita la primera norma, que también se obtiene directamente del déficit de un puente (PuBi) desde $i$ y el centrado, tratando la falta de acceso como en [auditoría de (Vacio)](auditoria_vacio.md) §4. Sumando por partes se paga $\sum_i|w_{i+1}-w_i|\le C/N$. Esto prueba (MoverSenal) sin condicionar los relojes en un suceso de localización.

Sea $\beta_j$ la normalización a suma uno de los valores en $j/M$ de una función suave, no negativa, no nula y de soporte compacto en $(1,2)$. Definimos
$$
       g=\sum_j\beta_j (U_s^*)^j g_0 .
$$
Se elige $\varepsilon$ fijo suficientemente pequeño, después de $h,\lambda,\epsilon_*$, y se avanza en la sucesión. Resulta
$$
 \boxed{\begin{aligned}
          \|g\|_\infty&\le1,\qquad
          \mathbb E_s[X_s g]\ge c_K d,\\
 \|(\tau_1-1)^a(1-U_s^*)^b g\|_\infty
                &\le C_{a,b,K} R^{-a} t^{-b}\qquad(a,b\ge0).
 \end{aligned}}
\tag{PerturbacionLenta}
$$
La primera línea usa (SenalInicial) y (MoverSenal). La segunda se obtiene pasando las diferencias a los dos vectores de pesos, ya que el adjunto conmuta con las traslaciones. En particular $d_g=O_K(1/t)$. Esto contradice 2 por $d\,t^\zeta\to\infty$. La construcción permite restringir la prueba de 2 a promedios como los indicados, sin presumir que su energía sea la de un observable cilíndrico.

El nombre de perturbación se justifica porque $1+(g-\mathbb E_s g)/4$ es una densidad entre $1/2$ y $3/2$. Al evolucionar un paso sobre la característica su cambio en norma suprema es $O_K(1/t)$ y su cambio inicial de pendiente media **en el origen** frente a la ley de referencia es $\ge c_K d/4$. La pendiente asintótica del perfil sigue siendo $s$ por absoluta continuidad. Por estacionariedad también
$$
  \mathbb E_s\big[(g(\tau_1\eta(1/c_s))-g(\eta(0)))^2\big]
       =2\langle g,(1-U_s^*)g\rangle\le 2d_g .
$$
Aquí $(\tau_1\eta)_i=\eta_{i+1}$. Se trata de un paso completo de tiempo, sin atribuir una densidad a la ley del perfil infinito justo después de una inserción.

### 41.4. Alcance para la primera discrepancia

En el extremo $p=3$, una prueba independiente de 2 o 3 daría 1 y [F] (EspP) implicaría $\mathbb E_s S_n^2\le C_K n$ en cada marginal. El argumento de dos sumas de §40.1 daría $\limsup_{\delta\downarrow0}\sup_r\mathbb P(J_\delta(r)>\lfloor A/\delta^2\rfloor)\le C_K/A$ y luego (Objetivo). Para $2<p<3$ la misma cuenta da $C_K n^{-2/\gamma}/\delta^2$. Hasta aquí el uso de la comparación directa (DisM) sólo certifica (PoissonCaracteristica) con la potencia previa. No hay todavía mejora del exponente.

## 42. Dos exponentes diferentes para las resolventes de un mismo gradiente

### 42.1. Operadores y enunciado

**Resultado bajo (CU).** Trabajamos en la ley ordinaria de §41. Añadimos al observador un reloj de Poisson independiente, hacia la derecha con tasa $c_s=v'(s)$. Para $0<a\le1$ sea
$$
 B_a=P_a\exp\{c_s a(\tau_1-1)\},\qquad
 D_a=\frac{1-B_a}{a},\qquad
 S_a=\frac{D_a+D_a^*}{2},\qquad A_a=\frac{D_a-D_a^*}{2}.
$$
La letra $a$ indica el paso de observación. En particular $D_a$ es acotado a cada paso fijo y no necesitamos que el generador en tiempo continuo y su adjunto tengan el mismo dominio. En $L^2(\mu_s)$ real ponemos
$$
 \mathcal R_a(\lambda)=\langle X_s,(\lambda+D_a)^{-1} X_s\rangle,\qquad
 \mathcal S_a(\lambda)=\langle X_s,(\lambda+S_a)^{-1} X_s\rangle ,
 \qquad X_s=\eta_0-s .
$$
Para $2<p\le3$, $\nu=2/(p+1)$, valen las equivalencias locales
$$
 \boxed{\begin{aligned}
    \Delta_b(s)=O(b^p)
    &\iff \sup_{0<a\le1}\mathcal R_a(\lambda)
                               \le C_K\lambda^{-1/p}\\
    &\iff \sup_{0<a\le1}\mathcal S_a(\lambda)
                               \le C_K\lambda^{-\nu},
             \qquad 0<\lambda\le1 .
 \end{aligned}}
\tag{DosResolventes}
$$
Para $\mathcal R_a$ basta incluso un paso fijo, por ejemplo $a=1$. Para la suficiencia del criterio con $\mathcal S_a$ se usará el límite inferior al llevar $a$ a cero.

En particular la potencia buscada en la primera resolvente es $1/3$ y en la segunda es $1/2$. Eliminar la parte antisimétrica sin ajustar el exponente exigiría información adicional sobre las fluctuaciones estáticas. Cuantificamos ese costo en §42.3.

### 42.2. La resolvente simétrica y el paseo del observador

La fórmula variacional, por Cauchy–Schwarz con el operador positivo $\lambda+S_a$, es
$$
  \mathcal S_a(\lambda)
        =\sup_{g\ne0}\frac{\langle X_s,g\rangle^2}
                 {\lambda\|g\|_2^2+\langle g,S_a g\rangle}.
$$
Como $P_a$ es contracción, $\langle g,B_a g\rangle$ es a lo sumo la semisuma de $\|g\|_2^2$ y $\|\exp\{c_s a(\tau_1-1)\}g\|_2^2$. La diferencia entre los dos cuadrados es la esperanza de la varianza en el desplazamiento, o la mitad de la segunda media de la diferencia entre dos traslaciones independientes del mismo $g$. Basta retener los pares de desplazamientos $(0,1),(1,0)$ para obtener
$$
     \langle g,S_a g\rangle
             \ge \tfrac12 c_s e^{-2c_s a}\|(\tau_1-1)g\|_2^2 .
\tag{RelojSimetrico}
$$

Supongamos $\|Y_n\|_2\le C_K n^\nu$, donde $Y_n=\sum_{i=1}^n\tau_i X_s$. Esto vale por [F] (EspP) bajo la potencia de presión. Para $0<z<1$ definimos $F_z=\sum_{j\ge0}z^j\tau_j X_s$. Por Abel y traslación
$$
       \|F_z\|_2\le C_K(1-z)\sum_{n\ge1}z^{n-1}n^\nu
                        \le C'_K(1-z)^{-\nu}.
$$
La última cota se obtiene comparando con una exponencial. Como $X_s=(1-z\tau_1)F_z$, tomando $1-z=\sqrt\lambda$ obtenemos
$$
     |\langle X_s,g\rangle|
             \le C_K\lambda^{-\nu/2}
                   (\sqrt\lambda\|g\|_2+\|(\tau_1-1)g\|_2) .
$$
El caso $\lambda=1$ admite $z=0$. (RelojSimetrico) da la cota de $\mathcal S_a$ uniformemente en $a$.

### 42.3. Un test triangular y la pérdida al omitir la parte antisimétrica

El recíproco tiene una prueba independiente del récord. Sea $V(n)=\|Y_n\|_2^2$ y probemos con
$$
            G_n=\sum_{i=1}^n\tau_{-i}Y_n .
$$
Por traslación $\langle X_s,G_n\rangle=V(n)$, $\|G_n\|_2\le n\sqrt{V(n)}$ y $\|(\tau_1-1)G_n\|_2\le2\sqrt{V(n)}$. El coeficiente de $\tau_j X_s$ en $G_n$ es $(n-|j|)^+$. Por compensación,
$$
 \lim_{a\downarrow0}\langle G_n,S_a G_n\rangle
        = n M_s+\frac{c_s}{2}\|(\tau_1-1)G_n\|_2^2 ,
         \qquad M_s=\mathbb E_s f(\eta_0)^2.
\tag{EnergiaTriangular}
$$
En efecto el lado izquierdo antes del límite es la segunda media del incremento del observable sobre un paso, dividida por $2a$. Los saltos físicos tienen coeficientes iguales a las diferencias de los pesos, con suma de cuadrados $2n$. La marca del observador cambia el valor por la diferencia de traslación. Los relojes no saltan juntos. Para $n$ fijo, por estacionariedad la parte de deriva integrada tiene segunda norma $O_n(a)$, la martingala tiene segundo momento dado por los corchetes de ambos tipos de salto y el cruzado con la deriva es $o_n(a)$. Los momentos necesarios son locales. Esto justifica el límite sin error exigido uniformemente en $n$.

Si para algún $0<\beta<1$ el límite inferior de $\mathcal S_a(\lambda)$ es a lo sumo $C_K\lambda^{-\beta}$, resulta
$$
      V(n)^2\le C_K\lambda^{-\beta}
                \big(\lambda n^2 V(n)+n+V(n)\big) .
\tag{PruebaTriangular}
$$
Para $\beta\ge1/2$, tomando $\lambda=n^{-2}$, si $V(n)\ge n$ se obtiene $V(n)\le C_K n^{2\beta}$ y la misma cota vale si $V(n)<n$. En particular con $\beta=\nu$ tenemos el control espacial. Para la presión se puede usar [F] (Aj) o aplicar Chebyshev en la igualdad de palabras de §40.1 con $\gamma=1/(1-\nu)$ y luego [I] (Vacio), en el sentido probado en [auditoría de (Vacio)](auditoria_vacio.md).

Si $\beta<1/2$, la misma elección excluye $V(n)\ge n$ para $n$ grande. Si $1\le V(n)<n$ tomamos $\lambda=1/(nV(n))$ y obtenemos
$$
       V(n)\le C_K n^{(1+\beta)/(2-\beta)} .
\tag{SobrecostoSimetrico}
$$
La cota incluye $V(n)<1$ aumentando la constante. Con $\beta=1/3$ se exigiría $V(n)=O_K(n^{4/5})$. En particular, en cualquier pendiente en que se verificase $\limsup_n V(n)/n>0$ la sustitución de $\mathcal R_a$ por $\mathcal S_a$ como mayorante a la misma potencia $1/3$ sería imposible. No se utiliza una hipótesis de no degeneración para las equivalencias.

### 42.4. La varianza de una suma temporal sobre la característica

Para la primera resolvente se toma el proceso estacionario de gradientes visto desde el observador. Denotamos por $X_j$ el gradiente centrado que ve en el instante $ja$, con $X_0=X_s$ al inicio. No son independientes. Definimos
$$
     W_n=\mathbb E_s\left[\left(a\sum_{j=0}^{n-1}X_j\right)^2\right],
       \qquad z=(1+\lambda a)^{-1}.
$$
La suma geométrica exacta es
$$
 \boxed{\displaystyle
      \mathcal R_a(\lambda)=
       \frac{(1-z)^2}{2a}\sum_{n\ge1}z^n W_n
                         +\frac{az}2\|X_s\|_2^2 .}
\tag{LaplaceObservador}
$$
En efecto el coeficiente del desfase $j\ge1$ en $W_n/a^2$ es $2(n-j)^+$, y el del desfase cero es $n$. Al sumar aparece $az\sum_{j\ge0}z^j\langle X_s,B_a^j X_s\rangle$ al incluir el último sumando. La convergencia es absoluta por la contracción y $z<1$.

Bajo la potencia de presión se tiene, con $\zeta=(p-1)/(2p)$,
$$
        \|B_a^j X_s\|_2\le C_K(1+ja)^{-\zeta} .
$$
Usamos [pasado simétrico](pasado_simetrico.md) §1 (CorteTemporal) con $q=2$, promediando la traslación de Poisson independiente. Para la segunda norma interesa que al pagar un fallo de la comparación de perfiles se inicie el siguiente par **después** del fallo. Su ancho medio condicionado en el pasado hasta ese corte es entonces el ancho de pendientes. La suma de $2d_j\mathbb P(E_{j-1})^{1/2}$ de aquella prueba converge con el factor global $u^{-\zeta}$ gracias a (OriM) de orden arbitrario. Aplicar directamente Jensen al cuadrado del desacuerdo entero en un sitio perdería exponente.

Afirmamos $W_n\le C_K (na)^{2-2\zeta}$. Para $na\le2$ basta Minkowski. Para $na>2$, al dividir una suma de longitud $2n$ en dos partes, la norma de la predicción de la segunda mitad dados los datos hasta el comienzo de esa mitad es
$$
       \left\|a\sum_{j=0}^{n-1}B_a^j X_s\right\|_2
                     \le C_K (na)^{1-\zeta}.
$$
Por la propiedad de Markov y Cauchy–Schwarz,
$$
        W_{2n}\le2 W_n+C_K\sqrt{W_n}(na)^{1-\zeta}.
$$
El mismo cálculo vale para $na\ge1$. Dividiendo por $(2na)^{2-2\zeta}$ el coeficiente del primer término es $2^{2\zeta-1}<1$. Se itera en diádicos desde el primero con $1\le na<2$, absorbiendo el término de raíz cuadrada. Para longitud arbitraria se suman por Minkowski bloques de longitudes diádicas distintas, una serie geométrica. Finalmente, en (LaplaceObservador) se usa $1-z\asymp\lambda a$ y $\sum z^n n^{2-2\zeta}\le C(1-z)^{-3+2\zeta}$. Queda $\mathcal R_a(\lambda)\le C_K\lambda^{2\zeta-1}=C_K\lambda^{-1/p}$.

### 42.5. Por qué un solo paso de observación basta

En el fallo y las pendientes de §41.3 sea $g_0$ la prueba que cumple (SenalInicial) en la pendiente $s$ seleccionada. Hay $\varepsilon>0$ fijo tal que uniformemente para $\varepsilon t\le ja\le4\varepsilon t$,
$$
          \mathbb E_s[g_0 X_j]\ge c_K d .
\tag{SenalPoisson}
$$
En efecto primero se sustituye el observador por $l=\lfloor c_s ja\rfloor$. La prueba de (MoverSenal) aplica (CarBi) con duración $ja$ y exactamente este entero. Para la diferencia de observadores, sea $Z$ el desplazamiento de Poisson de media $c_s ja$, independiente de las alturas. Por traslación la diferencia de covarianzas se estima contra $Q_n$ con la suma
$$
        \sum_i (w_{i-Z}-w_{i-l})(\eta_i(ja)-s).
$$
Para $Z$ fijo, cada paso unitario en el desplazamiento cambia la suma con pesos en primera norma a lo sumo $C H/N^2$. En efecto los pesos en esa diferencia tienen variación total $O(N^{-2})$ por las segundas diferencias de la función suave y soporte de longitud $N+2$. Sumamos por partes y aplicamos (EspBi) a escala $t$ en esa ventana a tiempo ordinario. Así, promediando los $|Z-l|$ pasos, el costo es $O(H\sqrt t/N^2)=o(d)$ por $\sqrt t/R=H^{-1/2}$. Primero se elige $\varepsilon$ como en §41, admitiendo el factor cuatro, y luego se avanza en el récord.

Por estacionariedad, para cada $n$ con $\varepsilon t\le na\le 2\varepsilon t$ la suma en $W_n$ se puede iniciar en $j_0=\lceil\varepsilon t/a\rceil$. Su covarianza con $g_0$ en el instante inicial es $\ge c_K na d$ por (SenalPoisson), por lo tanto $W_n\ge c'_K t^2 d^2$. En (LaplaceObservador) tomamos $\lambda=1/t$. Hay al menos $c_\varepsilon t/a$ términos de ese tamaño y $z^n$ está separado de cero en ellos. Se sigue que
$$
            \mathcal R_a(1/t)\ge c''_K t d^2=c''_K H
                           \gg t^{1/p}.
\tag{ResolventeGrande}
$$
Esto da la contradicción incluso a paso fijo y termina (DosResolventes).

### 42.6. El término que falta en la comparación

Para $\mathcal H=\lambda+S_a$ tenemos la identidad
$$
 \boxed{\displaystyle
 \mathcal R_a(\lambda)
   =\sup_{g\ne0}\frac{\langle X_s,g\rangle^2}
         {\langle g,\mathcal H g\rangle+
                      \|\mathcal H^{-1/2} A_a g\|_2^2}
   =\inf_h\left(\|\mathcal H^{-1/2}(X_s-A_a h)\|_2^2+
                    \|\mathcal H^{1/2}h\|_2^2\right).}
\tag{CostoAsimetrico}
$$
Para verlo, con $C=\mathcal H^{-1/2}A_a\mathcal H^{-1/2}$ se tiene $C^*=-C$. La parte simétrica de $(1+C)^{-1}$ es $(1-C^2)^{-1}$. Se obtiene la primera igualdad con el cambio de variable $\mathcal H^{1/2}g$. Para la segunda se minimiza $\|y-Cu\|_2^2+\|u\|_2^2$ con $y=\mathcal H^{-1/2}X_s$ y $u=\mathcal H^{1/2}h$. La ecuación normal da el valor $\langle y,(1+CC^*)^{-1}y\rangle$. Todas las operaciones son con operadores acotados para $a,\lambda>0$.

Así, a paso uno bastaría construir $h$ con ambos costos de la última expresión de orden a lo sumo $\lambda^{-1/3}$. El ensayo $h=0$ cuesta exactamente $\mathcal S_1(\lambda)$. El resultado de §42.3 sobre el costo adicional de una potencia $1/3$ exige control **hasta pasos pequeños** para la resolvente simétrica. No lo afirmamos sólo para el paso uno.

## 43. Las tasas de marcas vistas hacia atrás y sus sumas espaciales

**Resultado demostrado sin (CU).** Fijamos una ley estacionaria $\mu$ en la recta para el proceso de gradientes. En las afirmaciones con espectro espacial suponemos también invariancia por traslaciones. Para una marca en $i$ escribimos $T_i g=g\circ\Phi_i$ en observables, $S_i\mu$ para la ley imagen y
$$
     r_i=\frac{d S_i\mu}{d\mu},\qquad Z_i=r_i-1.
$$
Aquí $r_i$ designa una densidad, sin relación con la notación de pendiente. Se usan (PalabraTerminal) y (DuhamelPalabra) de [borde condicional](borde_condicional.md) §5, en particular $\sup_i\|r_i\|_q<\infty$ y la misma propiedad para dos marcas consecutivas en sitios dados, para cada $q<\infty$. No se aproxima por leyes producto.

Sea $w$ una familia real de soporte finito en $\mathbb Z$, $(\partial w)_i=w_{i+1}-w_i$. Definimos
$$
   R_w=\sum_i w_i Z_i,\qquad
   \mathcal D(g)=\sum_i\mathbb E_\mu|\nabla_i g|^2,
       \qquad \nabla_i=T_i-1 .
$$
Por absoluta continuidad la definición de esta energía sobre el perfil infinito es independiente de las versiones. Hay una constante numérica $C$ tal que
$$
 \boxed{\displaystyle
     \mathcal D(R_w)\le C\|\partial w\|_{\ell^2}^2,
     \qquad \mathbb E_\mu R_w^2
                   \le C\|w\|_{\ell^2}\|\partial w\|_{\ell^2}.}
\tag{MarcasInversas}
$$
En el caso invariante por traslaciones esto implica
$$
     \mathbb E_\mu\left(\sum_{i=1}^n Z_i\right)^2
                                  \le C\log(2+n).
\tag{BloqueInverso}
$$
Para pesos $w_i=\psi(i/n)$ con $\psi$ Lipschitz de soporte compacto fijo la varianza está acotada independientemente de $n$, con constante dependiente de $\psi$.

### 43.1. La ecuación de la tasa inversa

Escribimos $P_t^*$ para el adjunto de la dinámica física en $L^2(\mu)$. Para una marca de prueba en el intervalo $(-t,0]$ la fórmula de Mecke da
$$
  \mathbb E_\mu[N_i(-t,0]\mid\eta(0)]
                 =\int_0^t P_u^* r_i\,du.
\tag{MediaMarcaInversa}
$$
Se verifica ensayando un observable acotado del perfil terminal. En la integral se usa el perfil anterior a la inserción de ley $\mu$ y las marcas posteriores independientes. El cociente por $t$ converge a $r_i$ en segunda norma, justificando el sentido de tasa hacia atrás. En efecto $P_u$ es fuertemente continuo en segunda norma por densidad de los observables cilíndricos acotados y contracción. Lo mismo vale para $P_u^*$ por la desigualdad $\|P_u^*g-g\|_2^2\le2\langle g,g-P_u g\rangle$.

Si $\mathcal L^*$ es el generador de $P_u^*$ y
$$
      C_i=\frac{d (S_{i+1} S_i-S_i S_{i+1})\mu}{d\mu},
$$
se tiene
$$
     Z_i\in{\rm Dom}(\mathcal L^*),\qquad
     \mathcal L^* Z_i=C_i-C_{i-1},\qquad
     \mathcal L^* R_w=-\sum_i(\partial w)_i C_i .
\tag{EcuacionInversa}
$$
En efecto al conmutar la suma de actualizaciones con $S_i$ sólo quedan los dos vecinos. (DuhamelPalabra) da $P_t^*r_i-r_i=\int_0^t P_u^*(C_i-C_{i-1})\,du$ como identidad en segunda norma, por las densidades de dos marcas y continuidad fuerte. El signo de $C_i$ corresponde a insertar primero $i$ en su primer sumando.

La diferencia de órdenes de dos inserciones es una divergencia pequeña en la siguiente norma. Para $g$ con todos los momentos finitos,
$$
   \langle C_i,g\rangle
         = \mathbb E_\mu[Z_i\nabla_{i+1}g-Z_{i+1}\nabla_i g].
\tag{OrdenDosMarcas}
$$
En efecto sustituir $r$ por $Z$ cancela las contribuciones de una sola inserción al escribir el conmutador de $T_i,T_{i+1}$. Aplicando Cauchy–Schwarz y $\sup_i\|Z_i\|_2\le C$ obtenemos
$$
   |\langle\mathcal L^* R_w,g\rangle|
               \le C\|\partial w\|_{\ell^2}\mathcal D(g)^{1/2}.
\tag{CostoConmutador}
$$

### 43.2. Pasar la energía al observable no local

Se necesita justificar para $F=R_w$ la desigualdad
$$
       \mathcal D(F)\le -2\langle\mathcal L^* F,F\rangle .
\tag{EnergiaInversa}
$$
Probaremos el mismo hecho para $F$ en el dominio del adjunto y en $L^4(\mu)$. Para un conjunto finito $I$ y $u>0$, en el incremento cuadrático de $F$ de cero a $u$ retenemos los sucesos disjuntos de exactamente una marca en $I$, ocurrida en $i$ para cada $i\in I$. La ley de los extremos en este suceso, como subprobabilidad dividida por $u$, tiene primera marginal dominada por $\mu$. La segunda está dominada por una medida con densidad $u^{-1}\int_0^u P_v^*r_i\,dv$ por Mecke, de segunda norma acotada. Para $F$ cilíndrica acotada, la integral del cuadrado del incremento en esta medida de dos extremos tiende a $\mathbb E_\mu|\nabla_i F|^2$. Basta excluir otras marcas que afecten las coordenadas de la prueba o las que lee $\Phi_i$ y usar $u^{-1}\mathbb P(\text{única marca en }I\text{ en }i)=e^{-|I|u}$.

Para $F$ general aproximamos en cuarta norma por funciones cilíndricas acotadas. La segunda norma del error en el incremento en esas medidas es a lo sumo una constante por el error de cuarta norma, uniformemente en $u$, por las dos dominaciones. También vale en el límite por la densidad $r_i$. Así la suma en $I$ de los costos de salto de $F$ no excede el límite de $u^{-1}\mathbb E_\mu[(F(\eta(u))-F(\eta(0)))^2]$. Por estacionariedad y el dominio de $\mathcal L^*$ este límite es el miembro derecho de (EnergiaInversa). Haciendo crecer $I$ se prueba la cota. La prueba no presupone un núcleo común de los dominios de los dos generadores.

Ahora aplicamos (CostoConmutador) a $g=R_w$ y usamos (EnergiaInversa). Resulta $\mathcal D(R_w)^{1/2}\le C\|\partial w\|_{\ell^2}$. Además
$$
     \|R_w\|_2^2=\sum_i w_i \mathbb E_\mu\nabla_i R_w
              \le\|w\|_{\ell^2}\mathcal D(R_w)^{1/2},
$$
lo que da (MarcasInversas).

### 43.3. El paso de un peso suave al intervalo

Sea $\sigma$ la medida espectral del campo estacionario $Z$ en $[-\pi,\pi]$ con $\mathbb E R_w^2=\int|\sum_j w_j e^{ij\theta}|^2\,d\sigma(\theta)$. Se puede obtener directamente tomando un límite débil de las medidas de densidad $\mathbb E|\sum_{j=1}^N Z_j e^{ij\theta}|^2/(2\pi N)$, de masas acotadas y con los coeficientes de Fourier convergentes por traslación. Usamos los pesos $w_j=(1-|j|/n)^+$. Su norma por la de su diferencia es acotada y su transformada tiene módulo al menos $n\cos(1)$ si $|\theta|\le1/n$. Por (MarcasInversas),
$$
                   \sigma([-x,x])\le C x^2,\qquad 0<x\le\pi .
\tag{EspectroInverso}
$$
Para $x\le1/2$ se toma $n=\lfloor1/x\rfloor$, y para el resto basta la masa total. El módulo de la transformada del intervalo de $n$ sitios se acota por $\min(n,\pi/|\theta|)$. La contribución de $|\theta|\le1/n$ y la de cada corona diádica ulterior son acotadas. Al sumar sale (BloqueInverso).

**Distinción con la covarianza pendiente.** En el equilibrio de pendiente $s$ con momentos locales, para todo $j$,
$$
      \mathbb E_s[R_w(\eta_j-s)]=v(s)(w_{j-1}-w_j).
\tag{RespuestaInversa}
$$
Es la variación media del gradiente en una marca, con el signo de entrada positivo. La respuesta a las inserciones terminales es por lo tanto una diferencia espacial exacta. El espectro controlado en (EspectroInverso) es el de las tasas y no el de los gradientes. Usar Cauchy–Schwarz con (RespuestaInversa) sólo daría un minorante para la varianza de estos últimos.

## 44. Costo de una marca interior para la predicción del exterior

### 44.1. Enunciado

**Resultado demostrado.** Usamos una ley $\mu$ de gradientes enteros en la recta, estacionaria en espacio y tiempo, con entropía de un sitio finita. Las cotas dependen sólo de una cota superior de esta entropía y de las constantes numéricas de (PalabraTerminal) para una marca. En particular son locales y uniformes en los equilibrios ordinarios de [A] en los compactos de (CU), así como en sus mezclas. En efecto la entropía de una variable entera se acota por una constante más su primer momento absoluto comparando con la distribución proporcional a $e^{-|k|}$. Los primeros momentos absolutos son localmente acotados por la identidad de §2 de [auditoría de (Vacio)](auditoria_vacio.md).

Sea $I=[-l,1+r]$ en enteros, $l,r\ge0$, $W=\eta_I$, $W'=(\Phi_0\eta)_I$ y $\mu_I$ la ley de $W$. Es una marca interior porque sólo cambia sitios de $I$. Sea $K_I(w,\cdot)$ la ley de **todo** $\eta_{I^c}$ dado $W=w$. El argumento $W'$ se evalúa en el mismo núcleo de la ley ordinaria. Es válido porque la ley de $W'$ es absolutamente continua respecto de $\mu_I$. Denotamos por $\operatorname{KL}(P\Vert Q)$ la entropía relativa con logaritmos naturales y por $\operatorname{Ent}$ la entropía de Shannon.

Se cumple
$$
 \begin{aligned}
   b(l,r)&:=\mathbb E_\mu\operatorname{KL}
                    (K_I(W,\cdot)\Vert K_I(W',\cdot))\\
         &=\mathbb E_\mu\log\frac{\mu_I(W')}{\mu_I(W)}\\
         &=\operatorname{Ent}(W\mid W')
                -\mathbb E_\mu[r_{0,I}\log r_{0,I}]\ge0 ,
              \qquad r_{0,I}=\mathbb E_\mu[r_0\mid W] .
 \end{aligned}
\tag{ExteriorMarca}
$$
Aquí $r_0$ es la densidad de §43 y $0\log 0=0$. La función $b$ es no creciente por separado en $l,r$. La estimación central es
$$
 \boxed{\displaystyle
    \sup_{n\ge2}\sum_{i=1}^{n-1} b(i-1,n-i-1)\le C,
              \qquad \sum_{j\ge0}\big(b(j,\infty)+b(\infty,j)\big)\le C .}
\tag{CostoExterior}
$$
El argumento infinito significa que se observa el semieje correspondiente completo, como se precisa en §44.4. Las sumas se acotan por la misma constante para toda la familia. En particular $b(j,j)\le C/(j+1)$, mientras que, en una ley fija, $j b(j,\infty)$ y $j b(\infty,j)$ tienden a cero. No se infiere de la suma acotada que sus colas tiendan a cero uniformemente en la familia.

### 44.2. El balance en una palabra

Para cualquier intervalo finito $I$ y cualquier marca que lo afecte, con palabra original $W$, palabra posterior $Y$ y ley $\rho$ de $Y$,
$$
   \mathbb E\log\frac{\mu_I(Y)}{\mu_I(W)}
      =\operatorname{Ent}(W)-\operatorname{Ent}(Y)
                        -\operatorname{KL}(\rho\Vert\mu_I).
\tag{LogPalabra}
$$
La entropía relativa está uniformemente acotada. En efecto la densidad de $\rho$ se obtiene proyectando $r_i$ y tiene segunda norma uniformemente acotada. Las dos entropías son finitas. La diferencia en valor absoluto es a lo sumo la suma de las entropías de los datos que se necesitan agregar en los dos sentidos para reconstruir una palabra desde la otra. Para una marca sobre el par basta conocer $f(\eta_i)$ previo en el sentido inverso y en el directo ningún dato adicional. Para la entrada por la izquierda, el mismo dato externo basta en ambos sentidos. Para la salida por la derecha basta el dato en el inverso. En particular el costo absoluto de (LogPalabra) es uniformemente acotado. Estas justificaciones también dan integrabilidad de $\log\mu_I(Y)$.

Para el intervalo $[1,n]$, la suma de (LogPalabra) sobre $0\le i\le n$ es cero por estacionariedad. Se aplica el generador al logaritmo de la probabilidad de la palabra, truncado inferiormente, y se pasa al límite por integrabilidad. Fuera del soporte los valores son irrelevantes. Definamos por ahora $b_0(l,r)$ por la segunda línea de (ExteriorMarca). Por traslación obtenemos
$$
            \left|\sum_{i=1}^{n-1} b_0(i-1,n-i-1)\right|\le C .
\tag{SumaLog}
$$
Sólo se pagan las dos marcas de borde.

### 44.3. Identificación del signo por ampliación

Si $I\subset J$ contiene el par actualizado, las coordenadas de $J\setminus I$ quedan intactas al sonar la marca. Descomponiendo ambas probabilidades de palabras en la marginal y la probabilidad condicionada se ve que
$$
 b_0(l,r)-b_0(l',r')
    =\mathbb E_\mu\operatorname{KL}
        (K_{I,J}(W,\cdot)\Vert K_{I,J}(W',\cdot)),
\tag{AmpliarExterior}
$$
con $J=[-l',1+r']$ y $K_{I,J}$ la ley de las coordenadas agregadas dado el bloque interior. Se condiciona en $W$, que determina $W'$. La identidad no usa que el mapa $W\mapsto W'$ sea inyectivo. En particular $b_0$ es no creciente y acotada. Si $b_*=\inf_{l,r} b_0(l,r)$, la media de los $n-1$ términos de (SumaLog) tiende a $b_*$. Para verlo se fijan $l,r$ grandes y se omiten a lo sumo $l+r$ términos de borde, acotados. Los demás están entre $b_*$ y $b_0(l,r)$. Por (SumaLog) resulta $b_*=0$, de modo que todos los términos son no negativos.

Al agotar el exterior en (AmpliarExterior), las entropías relativas de las restricciones crecen a la entropía relativa de las leyes completas. Recordemos una justificación. La entropía relativa es el supremo de $\int f\,dP-\log\int e^f\,dQ$ para pruebas reales acotadas. La cota superior se obtiene por Jensen con el cambio de densidad y la igualdad por truncar el logaritmo de la densidad, o usando múltiplos de la indicadora de una parte singular. Cada prueba acotada se aproxima por pruebas acotadas por la misma constante medibles en las coordenadas finitas crecientes, usando esperanza condicional bajo $(P+Q)/2$. La convergencia en primera norma basta para ambos términos. Esto prueba el paso al límite y la monotonía se sigue por inclusión de las pruebas. Por convergencia monótona se obtiene la primera igualdad de (ExteriorMarca). La última se debe a que $W'$ es función de $W$ en (LogPalabra).

### 44.4. Semiejes y dos bordes finitos

Denotemos por $b(l,\infty)$ el límite no creciente al aumentar $r$. Es la primera línea de (ExteriorMarca) cuando se observa todo el semieje desde $-l$. Para justificarlo usamos el siguiente argumento que evita intercambiar sin control logaritmos de probabilidades condicionadas. Para cualquier bloque o semieje observado $I$ que contiene el par, sea $\mathcal G_I$ su información. Bajo la ley original escribimos $Y=\Phi_0\eta$. La ambigüedad del cambio se mide por
$$
       A_I=\operatorname{Ent}\big(f(\eta_0)\mid Y_I\big),\qquad
       D_I=\mathbb E_\mu[r_{0,I}\log r_{0,I}],
           \qquad r_{0,I}=\mathbb E_\mu[r_0\mid\mathcal G_I].
$$
Dado $Y_I$ el valor previo del par y $f(\eta_0)$ se determinan mutuamente. Por tanto $b(l,r)=A_I-D_I$ para $I$ finito. Al agotar cualquier $I$ por intervalos finitos, $D$ converge por convergencia de martingalas en segunda norma y uniformidad integrable de $x\log x$. También $A$ converge por el mismo teorema aplicado a las probabilidades de los valores de una partición finita de $f$. Al aumentar la partición distinguiendo los primeros $k$ valores, el error se acota por la entropía incondicional de $f$ dada esa partición, que tiende a cero por entropía finita. Así $A_{\mathbb Z}=D_{\mathbb Z}$ y, por límite, para todo intervalo $I$ en consideración,
$$
        b(l,r)= (A_I-A_{\mathbb Z})+(D_{\mathbb Z}-D_I).
\tag{DosPerdidas}
$$
Los dos términos son no negativos. El primero es la información mutua condicional entre el dato necesario para reconstruir el par y el exterior dado $Y_I$. El segundo es la media, bajo la ley de $Y_I$, de la entropía relativa de la predicción del exterior desde $Y_I$ en la ley actualizada respecto de la predicción ordinaria. Esto último se ve dividiendo la densidad $r_0$ por $r_{0,I}$ para obtener la densidad condicional sobre la fibra, para casi todo punto de la ley actualizada. Al sumarlos se obtiene la media bajo la ley original de
$$
       \operatorname{KL}\big(\mu(\eta_{I^c}\in\cdot\mid\eta_I)
                        \ \Vert\ K_I(Y_I,\cdot)\big) .
$$
En efecto dado $Y_I$ y el dato de reconstrucción se conoce $\eta_I$ y recíprocamente. Se introduce como ley intermedia la predicción desde $Y_I$ en la ley actualizada. La media de los logaritmos de los dos cocientes es precisamente la suma anterior. Se puede hacer primero sobre particiones finitas del exterior y pasar al supremo por el argumento de §44.3. Esto prueba la interpretación de las dos versiones con un semieje.

Para todo $m$, tomando $n=m+2$ los $m+1$ términos de (SumaLog) son al menos $b(m,m)$. Para obtener las dos series de (CostoExterior), retenemos los primeros y últimos $M$ términos de la misma suma con $n\ge2M+1$ y luego enviamos $n$ a infinito. Resultan las dos sumas hasta $M-1$, y hacemos $M\to\infty$. La monotonía y la sumabilidad dan el pequeño orden en cada ley fija, considerando los índices entre $\lfloor j/2\rfloor$ y $j$.

**Límite de la prueba.** De (SumaLog) y la monotonía no se deduce por sí sola la sumabilidad de $b(j,j)$. El arreglo auxiliar $1/(1+l+r)$ tiene sumas constantes en las antidiagonales y diverge al sumar en la diagonal. No se propone como el costo de un proceso.

### 44.5. Dos consecuencias cuantitativas

Primero, en cualquiera de las ventanas o semiejes, para todo observable real $|F|\le1$ del exterior, con $q_F(w)=K_I(w,F)$,
$$
    \mathbb E_\mu|q_F(W')-q_F(W)|^2\le 2 b(l,r).
\tag{PredecirExterior}
$$
Incluso se puede poner el supremo sobre las pruebas dentro de la esperanza. En efecto el supremo es dos veces la distancia en variación total. Para ver la desigualdad se reduce la entropía relativa al indicador de un conjunto. A segundo argumento fijo en $(0,1)$, la derivada segunda de la entropía de Bernoulli respecto del primero es $1/(x(1-x))\ge4$ y el mínimo vale cero en la igualdad. Los casos extremos se obtienen por límite. Así el cuadrado del supremo es a lo sumo dos veces la entropía relativa.

Para $I=[1,n]$ y $q$ la predicción de un $F$ del exterior completo, sumamos (PredecirExterior) en las actualizaciones interiores y pagamos a lo sumo ocho por las dos marcas extremas. Obtenemos $\mathcal D(q)\le C$ independientemente del bloque y de $F$. En un semieje, la energía interior de esa predicción más allá de la distancia $m$ queda acotada por dos veces la cola correspondiente de (CostoExterior), con uniformidad en $F$. Esto incluye pruebas del exterior que identifican la etiqueta de §39 en una mezcla de pendientes distintas.

Segundo, por (DosPerdidas) y (PalabraTerminal), para $1\le a<2$,
$$
       \|r_0-r_{0,I}\|_a^2\le C_a b(l,r).
\tag{TasaLocal}
$$
Para comprobarlo, con $x=r_0$, $y=r_{0,I}$, se tiene
$$
  \mathbb E_\mu\frac{(x-y)^2}{2(x+y)}
    \le\mathbb E_\mu[x\log(x/y)-x+y]
       =D_{\mathbb Z}-D_I .
$$
En la desigualdad se usa Taylor de $x\log x$ con segunda derivada al menos $1/(x+y)$ entre ambos puntos, y valor cero del cociente cuando ambos se anulan. Para la igualdad se condiciona en $\mathcal G_I$, observando que $x=0$ casi seguramente donde $y=0$. Por Hölder se multiplica el costo por $2\|x+y\|_{a/(2-a)}$, uniformemente acotado. En particular para $a<2$ los errores al observar cada vez más sitios de un lado, con el otro lado completo, tienen normas $a$ de cuadrado sumable. Este control de las tasas es diferente del espectro de §43.

La pérdida de información en (ExteriorMarca) corresponde a una marca que **conserva** el total del par. Una predicción que dependa sólo del total de la palabra no paga energía en ninguna marca interior. Por eso (CostoExterior) no demuestra aún una cota para la respuesta a variar la densidad.

### 44.6. El predictor de un solo sitio admite un peso lineal en la distancia

Escribamos $\mathcal H_i=\sigma(\eta_j:j\le i)$ y $\Pi_i$ para la proyección correspondiente. Sea $Q$ la distribución condicional de $\eta_1$ dada $\mathcal H_0$, como función del semieje. Para $k\ge1$ la actualización en $-k$ ocurre dentro del semieje. Se cumple
$$
 \begin{aligned}
  \mathbb E_\mu\operatorname{KL}(Q(\eta)\Vert Q(\Phi_{-k}\eta))
                        &=b(\infty,k-1)-b(\infty,k),\\
  \sum_{k\ge1} k\, \mathbb E_\mu\operatorname{KL}
                         (Q(\eta)\Vert Q(\Phi_{-k}\eta))
                        &=\sum_{j\ge0} b(\infty,j)\le C .
 \end{aligned}
\tag{PesoPrediccion}
$$
En efecto, en (ExteriorMarca) con semieje se revela el primer sitio exterior. La regla de la cadena de entropía relativa deja el costo del exterior restante, dado el semieje ampliado en las dos predicciones. El sitio revelado tiene el mismo valor en las dos palabras que sirven de argumentos para evaluar los núcleos. El costo restante promediado es exactamente $b(\infty,k)$. Esta cuenta se puede efectuar en ventanas exteriores finitas y pasar al límite como en §44.3. Como $b(\infty,j)\to0$, la segunda igualdad se sigue sumando por Tonelli las diferencias no negativas con todas las multiplicidades indicadas.

En particular para toda prueba $|\phi|\le1$ de un sitio,
$$
     \sum_{k\ge1} k\,\mathbb E_\mu
       |\nabla_{-k}\Pi_0\phi(\eta_1)|^2\le 2C .
\tag{UnSitioPrevisto}
$$
Se admite el supremo sobre las pruebas dentro de la esperanza. Para la predicción de $m$ sitios siguientes el costo es $\le 2m C$ por la misma cuenta con la diferencia de paso $m$, y la predicción en el sentido inverso tiene las cotas simétricas con $b(j,\infty)$. La simetría en esta última afirmación es de la cadena de entropías. No invierte la dinámica. Se trata de sensibilidad a la transferencia de una marca dentro del semieje, no a cambiar arbitrariamente una coordenada.

### 44.7. Versión para los incrementos de la predicción del reverso

Con la misma ley, $r_0$ de §43 y $1\le a<2$, se obtiene
$$
      \sum_{j\ge1} j\,\|\Pi_{j+1}r_0-\Pi_j r_0\|_a^2
                     \le C_a .
\tag{PesoTasa}
$$
En efecto la ganancia en $D_I$ de (DosPerdidas) al pasar de $\mathcal H_j$ a $\mathcal H_{j+1}$ es a lo sumo $b(\infty,j-1)-b(\infty,j)$, por decrecimiento del término de ambigüedad. Como en (TasaLocal) controla el cuadrado de la norma $a$ de la diferencia de las dos densidades. Sumamos con (PesoPrediccion). La misma estimación vale al invertir los lados de observación. La desigualdad de Hölder aquí no da el extremo $a=2$.

## 45. Innovación de una suma descontada y energía del pronóstico desde el semieje

### 45.1. Criterios en una sola ley ordinaria

**Equivalencias bajo (CU).** Usamos la ley de una pendiente $s$ en el compacto ampliado, $c=v'(s)$, $X_i=\eta_i-s$, $F_i=f(\eta_i)-v(s)$. Sea $\Pi_i$ la esperanza condicional dados sólo los gradientes hasta el sitio $i$ inclusive, al instante de la observación. Para $1/2\le z<1$ ponemos $N=(1-z)^{-1}$ y
$$
 \begin{aligned}
   G_z&=\sum_{j\ge1} z^{j-1}X_j,\qquad
   B_z=\sum_{j\ge1}z^{j-1}F_j,\qquad
   H_z=\Pi_0G_z,\qquad Y_z=G_z-H_z,\\
   m_z&=(\Pi_1-\Pi_0)G_z,\qquad
   b_z=(\Pi_1-\Pi_0)B_z .
 \end{aligned}
$$
Las series convergen en toda norma finita a $z$ fijo. El subíndice en $H_z$ indica un predictor espacial y no un premio de camino. Para cualquier prueba $g$ en segunda norma definimos
$$
        e(g)=\limsup_{u\downarrow0}
            \frac{\mathbb E_s[(g(\eta(u))-g(\eta(0)))^2]}{u}.
$$
El tiempo se refiere al perfil ordinario sin observador móvil. Para $2<p\le3$, $\nu=2/(p+1)$, son equivalentes, con uniformidad local en la pendiente,
$$
 \boxed{\begin{aligned}
    \Delta_b(s)=O(b^p)
        &\iff \|m_z\|_2^2\le C_K N^{2\nu-1}\\
        &\iff e(H_z)\le C_K N^{2\nu-1}.
 \end{aligned}}
\tag{InnovacionDescontada}
$$
En particular en el extremo basta controlar uniformemente el costo de la **última revelación de un sitio** para pronosticar esta suma, o bien la energía de su predicción desde los gradientes precedentes. El segundo exponente es cero en ese caso. El primer criterio se refiere a una diferencia entre dos proyecciones anidadas y no a la varianza total de la predicción. La prueba no condiciona en las historias completas de los relojes.

### 45.2. Dos identidades exactas

Por proyecciones anidadas y traslación,
$$
         Y_z=\sum_{j\ge1} z^{j-1}\tau_{j-1}m_z,\qquad
         (1-z^2)\|Y_z\|_2^2=\|m_z\|_2^2 .
\tag{OrtogonalDescuento}
$$
En efecto al revelar el sitio $j$ todos los sumandos anteriores ya están determinados y los siguientes forman la misma prueba trasladada con el factor indicado. Las diferencias son ortogonales y al revelar el semieje completo se conoce $G_z$. Lo mismo vale con los dos $F$ y $b_z$ en lugar de $X$ y $m_z$.

Por unilateralidad $P_u$ preserva las funciones del semieje hasta cero. Si $Q=1-\Pi_0$, la familia $V_u=QP_u$ restringida a $Q L^2$ es un semigrupo de contracciones fuertemente continuo, pues $QP_u\Pi_0=0$. Escribimos $L_Q$ para su generador. Por compensación de las marcas,
$$
       \mathcal L G_z=F_0-(1-z)B_z,\qquad
       L_Q Y_z=Q\mathcal L G_z=-(1-z)Q B_z.
$$
La primera identidad vale en el dominio de $\mathcal L$. Para las sumas finitas se integra en el tiempo la deriva dada por las variaciones de una marca, y se pasa al límite en segunda norma tanto para la suma como para su deriva, pues el último coeficiente tiende a cero a $z$ fijo. La segunda se obtiene tomando el cociente incremental de $QP_u G_z$. Para $Y_z$, por ortogonalidad el producto con $P_u Y_z$ es el producto con $V_uY_z$. Resulta, con límite verdadero,
$$
   \boxed{\displaystyle
     e(Y_z)=2(1-z)\langle Y_z,B_z\rangle
               =\frac{2}{1+z}\langle m_z,b_z\rangle .}
\tag{EnergiaInnovacion}
$$
Por otro lado $e(G_z)=M_s(1+(1-z)/(1+z))$ con $M_s=\mathbb E_s f(\eta_0)^2$. Esto se ve sumando los cuadrados de las diferencias de los coeficientes para las sumas finitas, usando estacionariedad como en (EnergiaTriangular), y pasando al límite en $-2\langle G_z,\mathcal L G_z\rangle$. La desigualdad triangular de los incrementos da
$$
          \big|\sqrt{e(H_z)}-\sqrt{e(Y_z)}\big|\le C_K .
\tag{RestarPrediccion}
$$
No se presume que $H_z$ esté en el dominio del generador del semieje.

### 45.3. Innovación grande en el récord

De la potencia $p$ se deduce $\|G_z\|_2\le C_K N^\nu$ por Abel como en §42.2, y así la primera cota de (InnovacionDescontada) por (OrtogonalDescuento). Para ver la suficiencia haremos que un suceso de los relojes que eleva un destino a derecha sea casi independiente del **semieje de gradientes** a la izquierda. La independencia sería injustificada si se diera en el condicionamiento el historial completo de las filas de ese semieje.

En caso de fallo usamos el récord de §34.3 con pendiente $s=\rho$, las escalas $H,t,R$ de [I] (RecBi), y la elevación confinada de ese apartado. Escribimos $u=\tau t$ y $m=cu+O(R)$ para los parámetros del puente, $x=\lceil D R\rceil$, con $D$ grande fijo. Sea $E$ el evento de existencia del puente desde $(x-m,-u)$ a $(x,0)$ confinado en su banda de radio $D_0 R$ y de premio al menos $uv(s)-sm+d_*H$, de probabilidad $\ge\pi>0$. Aquí $D_0,d_*,\pi$ son fijos antes de elegir $D$. Definimos, para $i\in\mathbb Z$,
$$
          U_i=h_i(0)-h_{i-m}(-u)+sm-uv(s),\qquad
          p_i=\mathbb E_s[U_i\mathbf1_E].
$$
Se tiene $\mathbb E_s U_i=0$, $\|U_i\|_2\le C H$ por (CarBi) y (EspBi) en $O(1)$ intervalos, $p_x\ge\pi d_* H$ y $p_i\ge0$ para todo $i$. La no negatividad es por asociación de los relojes de la losa a entrada fija, como en §34.3. El suceso $E$ es creciente por la posibilidad de conservar el camino al añadir marcas. Hay $h_*>0$ fijo tal que
$$
                 p_i\ge\pi d_* H/2 \quad(x\le i\le x+h_* R).
$$
En efecto en la diferencia de dos $U_i$ se usan dos incrementos espaciales de equilibrio en los extremos de la losa. Por (EspBi) a escala $w=t(2h_*)^{1/\xi}$, $\xi=(p+1)/(2p)$, el costo en primera norma es $O((2h_*)^\nu H)$ para $h_*$ pequeño fijo y el índice suficientemente avanzado.

Copiamos independientemente sólo los relojes de la banda de $E$ en esa losa. Tanto el $U_0$ copiado como el semieje copiado de gradientes hasta cero a tiempo final son independientes de $E$. Salvo un evento de probabilidad $\le C_q D^{-q}$, se conservan $U_0$ y **todos** los gradientes hasta cero. En efecto por (TubBi) en ambos ambientes hacia el destino cero, los caminos extremos quedan a la izquierda de la banda con margen mayor que dos, eligiendo $D$ grande según $D_0,\tau$ y la cota de $|m-cu|/R$. El óptimo más a la derecha hacia cualquier destino menor queda a la izquierda del más a la derecha hacia cero, por el orden de los predecesores al deshacer las marcas. Basta por tanto un óptimo que no use la banda para cada destino en ambos ambientes. Las alturas se anclan de igual modo al inicio de la losa y la falta de cambios en los valores óptimos da la afirmación simultánea. Para cada $q$ podemos aumentar el orden en (TubBi) antes de usar Cauchy–Schwarz. Resulta
$$
 |p_0|\le C_q D^{-q} H,\qquad
 |\mathbb E_s[H_z\mathbf1_E]|\le C_q D^{-q}\|G_z\|_2 .
\tag{BandaSemieje}
$$

Tomemos $N=DR$, $z=1-1/N$. Por (EspBi) a escala $t$ y partición en intervalos de longitud $\lfloor R\rfloor$, la segunda norma de la suma de $j$ gradientes centrados es $\le C(1+j/R)H$. Abel da $\|G_z\|_2\le C(1+D)H$. Además al restar $U_{j-1}-U_j$ queda $X_j$ menos el gradiente centrado de la entrada trasladado por $-m$, cuya media contra $\mathbf1_E$ es cero por independencia. Por telescopado,
$$
     \mathbb E_s[G_z\mathbf1_E]
             =p_0-(1-z)\sum_{j\ge1} z^{j-1}p_j .
$$
El tramo entre $x$ y $x+h_*R$ contribuye a la suma **con su factor** al menos $c_*H/D$, con $c_*>0$ independiente de $D$ para $D\ge2$, pues los pesos geométricos allí están acotados inferiormente antes de multiplicar por $1-z$. Los demás términos son no negativos. Por (BandaSemieje), fijando $q>3$ y después $D$ grande, obtenemos
$$
        \|Y_z\|_2\ge |\mathbb E_s[Y_z\mathbf1_E]|
                \ge c_* H/(2D),\qquad
        \|m_z\|_2^2\ge c_D H^2/R\gg N^{2\nu-1} .
\tag{InnovacionGrande}
$$
La última divergencia relativa es $H^2/R^{2\nu}\to\infty$. Esto prueba la suficiencia del primer criterio. En particular basta la familia geométrica sobre el eje real, sin pedir valores complejos del parámetro.

### 45.4. La actividad proyectada y la energía

Fijemos una potencia disponible $2<p_0<3$, con $\nu_0=2/(p_0+1)$. Para $N=(1-z)^{-1}$ se tiene
$$
 \boxed{\displaystyle
    (1-z)\|Y_z\|_2^2
             \le C_K\big(e(Y_z)+N^{\nu_0+1/p_0-1}\big),\qquad
    e(Y_z)\le C_K\big((1-z)\|Y_z\|_2^2+N^{\nu_0+1/p_0-1}\big).}
\tag{VelocidadInnovacion}
$$
Las constantes pueden depender de $p_0$. Usamos dos cotas
$$
   \|G_z\|_2+\|B_z\|_2\le C_K N^{\nu_0},\qquad
   \sup_{0\le w\le N}
       \left\|\int_0^w P_v(B_z-c G_z)\,dv\right\|_2
                          \le C_K N^{1+1/p_0} .
\tag{PrimitivaDescuento}
$$
Para la primera basta (DosPuntos) de [pasado simétrico](pasado_simetrico.md) §5. En la suma sobre pares, el desfase $j$ cuesta a lo sumo $C N z^{|j|}(1+|j|)^{-2(1-\nu_0)}$ y se usa $\nu_0>1/2$. Para la segunda damos los detalles de la adaptación de (PrimitivaActividad) de [borde de actividad](borde_actividad.md) §3. Trabajamos antes de tomar la esperanza condicional en el perfil inicial. Con $a_j=\mathbf1_{\{j\ge1\}} z^{j-1}$ se tiene $\sum_j a_j=N$, $\sum_j a_j^2\le N$, $\sum_j|a_{j+1}-a_j|=2$. Para $b(u)=\lfloor cu\rfloor$,
$$
        Z_j(u)=h_j(u)-h_{j-b(u)}(0)+s b(u)-u\,v(s)
$$
tiene segunda norma $\le C_K(1+u)^{1/p_0}$ por (ViajeActividad) de esa nota y §25.3. Compensar la suma con pesos de los aumentos de altura hasta tiempo $w$ cuesta en segunda norma a lo sumo $C_K\sqrt{wN}$ por ortogonalidad de los relojes y momentos de $f$. Por tanto la integral del campo de actividad centrado y ponderado difiere de
$$
        \sum_j a_j\sum_{d=0}^{b(w)-1} X_{j-d}(0)
$$
en segunda norma a lo sumo $C_K(\sqrt{wN}+N(1+w)^{1/p_0})$. Por otra parte la suma ponderada de los gradientes centrados en el instante $u$ difiere de $\sum_j a_j X_{j-b(u)}(0)$ en $\sum_j(a_{j+1}-a_j) Z_j(u)$. Se integra esta expresión hasta $w$ con factor $c$ y se usa la variación total de los pesos. La parte transportada da la misma suma doble salvo la última fracción, de costo $O_K(N)$ por Minkowski. Las sumas infinitas se justifican por las sumas de coeficientes y las segundas normas, o truncando y pasando al límite. Condicionar en la entrada es una contracción. Esto prueba (PrimitivaDescuento).

Ahora ponemos $D=Q(B_z-c G_z)$ y
$$
           W(w)=\int_0^w V_v D\,dv .
$$
Esta integral coincide con la proyección por $Q$ de la segunda integral de (PrimitivaDescuento). En el espacio del semigrupo comprimido, $W(w)$ pertenece al dominio de $L_Q$ con $L_Q W(w)=V_w D-D$, por diferencia de integrales. Para elementos del dominio escribimos $d_Q(g)=-2\langle g,L_Qg\rangle\ge0$. La polarización de esta forma positiva da
$$
   |\langle g,L_Q h\rangle+\langle L_Q g,h\rangle|
                         \le d_Q(g)^{1/2} d_Q(h)^{1/2}.
$$
Aquí $d_Q(Y_z)=e(Y_z)$. Además,
$$
  \|L_QY_z\|_2\le C_K N^{\nu_0-1},\qquad
  d_Q(W(w))\le4\|W(w)\|_2\|D\|_2
                          \le C_K N^{1+1/p_0+\nu_0}\quad(w\le N).
$$
Integrando $D=V_wD-L_QW(w)$ y probando contra $Y_z$ resulta
$$
 \begin{aligned}
 |\langle Y_z,D\rangle|
 &\le N^{-1}|\langle Y_z,W(N)\rangle|
            +\sup_{w\le N}|\langle Y_z,L_Q W(w)\rangle|\\
 &\le C_K N^{\nu_0+1/p_0}
          +C_K\sqrt{e(Y_z)}\, N^{(1+\nu_0+1/p_0)/2}.
 \end{aligned}
$$
Por (EnergiaInnovacion),
$$
     |e(Y_z)-2c N^{-1}\|Y_z\|_2^2|
                 \le \tfrac12 e(Y_z)+ C_K N^{\nu_0+1/p_0-1}
$$
usando la desigualdad de Young. Como $c$ está separado de cero, se obtiene (VelocidadInnovacion). La absorción del término de energía evita requerir un control crítico previo de la suma de las actividades.

### 45.5. Cierre de la equivalencia y alcance

Si está disponible la potencia que se ensaya y $p<3$, usamos $p_0=p$ en §45.4. Como $1/p<\nu$, por (OrtogonalDescuento), la primera cota y (RestarPrediccion) se obtiene la segunda cota de (InnovacionDescontada). Para $p=3$ se toma $p_0=17/7$, disponible por debilitamiento de la misma hipótesis, y $\nu_0+1/p_0=203/204<1$.

Supongamos a la inversa que $e(H_z)\le C_K N^{2\nu-1}$. Partimos de una potencia $p_0>2$ de [G] (Pol), que podemos tomar menor que tres. Por (RestarPrediccion), (VelocidadInnovacion) y (OrtogonalDescuento),
$$
     \|m_z\|_2^2\le C_K\big(N^{2\nu-1}+N^{\nu_0+1/p_0-1}\big)
                \le C'_K N^{2\max(\nu,7/12)-1}
$$
pues $\nu_0+1/p_0<7/6$. El primer criterio de §45.3 da la potencia $\min(p,17/7)$. Si $p>17/7$ repetimos con $p_0=17/7$ y se obtiene la potencia pedida. Sólo se hacen dos ampliaciones interiores adicionales de compactos. Esto completa la prueba de (InnovacionDescontada). Para $p=3$ el paso a la fórmula de (Objetivo) se dio en §41.4.

**Estimación todavía necesaria.** Bajo la sola potencia previa, no se ha probado que $e(H_z)$ sea acotada. (UnSitioPrevisto) separa las energías de pronósticos de observaciones acotadas, con un peso lineal para la distancia de la marca al borde. En $H_z$ se pronostica una suma no acotada de observaciones. Además el cuadrado se aplica después de la suma. Las covarianzas entre predicciones diferentes y el efecto de la marca que sale del semieje son pertinentes.

## 46. Qué revela la amplitud en un instante del reloj

### 46.1. Dos leyes y un descuento continuo

**Resultado bajo (CU).** Usamos la corriente temporal de [A] (Cola), con la orientación de [predicción de la fila](prediccion_fila.md) §2. Denotamos por $A,B$ la entrada y la salida de una sola fila, por $\eta=A-B$ su gradiente con el anclaje común, por $N$ el reloj de salida. Es independiente de toda $A$ en el sentido de los incrementos anclados. Usamos $s$ para la pendiente y $v=v(s)$. Todas las cotas son locales en el compacto interior. Escribimos $\mathcal B_u$ para la historia de incrementos de $B$ hasta $u$. Como las amplitudes son estrictamente positivas, esta historia permite leer el reloj hasta $u$.

Para $0<a\le1/4$ ponemos en tiempo ordinario
$$
 G_a(B)=\int_{(0,\infty)}e^{-a t}(dB(t)-v\,dt),\qquad
 H_a(B)=\mathbb E[G_a(B)\mid\mathcal B_0],\qquad
 Y_a=G_a-H_a .
$$
El subíndice $a$ de esta sección denota el descuento continuo. Estos observables tienen todos los momentos a $a$ fijo por los momentos de las corrientes unitarias. Con superíndice $+$ usamos Palm de **todas las épocas del reloj** de salida, de tasa uno, con una marca en cero. Por Mecke se inserta esa marca en el ambiente ordinario. Escribimos $C$ para la historia anterior de salida, que tiene la ley ordinaria del pasado, y $k=f(\eta(0-))$ para la amplitud de la nueva marca. Sea $B^+$ la trayectoria modificada. La predicción
$$
 H_a^+(C,k)=\mathbb E^+[G_a(B^+)\mid C,k]
$$
excluye la marca de cero del futuro. Usamos esta versión de Palm, pues una función definida casi seguramente a un tiempo ordinario no tiene por ello un valor especificado justo después de un salto. Definimos
$$
     M_a=k+H_a^+(C,k)-H_a(C),\qquad
     d_a(C)=\mathbb E^+[M_a\mid C].
$$
Entonces
$$
 \boxed{\quad
   \mathbb E^+ M_a^2=2a\,\|Y_a\|_2^2,\qquad
   d_a(C)\ge0,\qquad \|d_a\|_q\le C_{q,K}a\quad(1\le q<\infty).
       \quad}
 \tag{SaltoPronostico}
$$
Más precisamente, en la ley ordinaria sean
$$
 \begin{aligned}
     \mathcal C&=\sigma(C)=\mathcal B_0,\qquad
     \mathcal O=\mathcal C\vee\sigma(f(\eta(0))),\\
     W_a&=\mathbb E[H_a(A)\mid\mathcal O]
                        -\mathbb E[H_a(A)\mid\mathcal C],
 \end{aligned}
$$
donde en $H_a(A)$ se pronostica usando únicamente los incrementos de la entrada hasta cero. Con la realización por inserción,
$$
               \|M_a-d_a-W_a\|_q\le C_{q,K}.
 \tag{RevelarAmplitud}
$$
En particular, para $2<p\le3$, $\nu=2/(p+1)$, con uniformidad local,
$$
 \boxed{\quad
    \Delta_b(s)=O(b^p)
       \iff \mathbb E^+|M_a-d_a|^2\le C_K a^{1-2\nu}
       \iff \|W_a\|_2^2\le C_K a^{1-2\nu}.
       \quad}
 \tag{AmplitudOculta}
$$
En el último criterio basta una sola observación adicional, el valor de $1+\eta(0)^+$, sin revelar el valor negativo del gradiente. El reloj de salida y la entrada pasada completa tampoco se incluyen en $\mathcal O$ salvo por lo que ya determinan esos datos.

### 46.2. La contribución al revelar sólo el reloj

Fijamos la entrada y el reloj original en la construcción anterior. Para $t\ge0$ escribimos $D(t)=B^+(t)-B(t)$, sin reanclar en cero. Por la actualización en una fila,
$$
       0\le D(t)\le k,\qquad
       D(t)>0\ \Longrightarrow\ B(t)-B(0)<N(0,t]+k.
$$
En efecto la nueva opción es la rama vertical que empieza en $B(0)+k$, y todas las opciones que entran después de cero son comunes. Por $v>1$ uniformemente en el compacto, [G] (LinQ), la cota de Poisson y los momentos de $k$, para todo $q<\infty$ y $l$ fijo positivo,
$$
                \|D(t)\|_q\le C_{q,l,K}(1+t)^{-l}\qquad(q\ge1).
$$
Basta excluir que la corriente ordinaria caiga por debajo de $(1+2\epsilon)t$, que el conteo supere $(1+\epsilon)t$ o que $k\ge\epsilon t$, con $1+2\epsilon<\inf v$, y usar Hölder. Integrando por partes con el salto de cero incluido,
$$
      k+G_a(B^+)-G_a(B)=a\int_0^\infty e^{-at}D(t)\,dt.
$$
Condicionando en $C$ se obtiene la segunda parte de (SaltoPronostico). La diferencia de la derecha tiene norma $q$ de orden $a$ incluso antes de condicionar.

Para (RevelarAmplitud) condicionamos primero en $\mathcal O$ y restamos la proyección en $\mathcal C$. La diferencia de las proyecciones de $G_a(B)$ coincide con $M_a-d_a$ salvo el error de orden $a$ anterior. En tiempo ordinario
$$
       G_a(B)=G_a(A)+\eta(0)-a\int_0^\infty e^{-at}\eta(t)\,dt .
$$
Los dos términos de gradientes tienen norma $q$ acotada. Para proyectar el primer término se puede reemplazar $G_a(A)$ por $H_a(A)$, porque $\mathcal O$ está contenida en la información de la entrada pasada y el reloj pasado de salida, independiente este último de toda la entrada. Esto prueba (RevelarAmplitud).

### 46.3. Costo de un solo salto sin suponer una representación de martingalas

En tiempo ordinario definimos
$$
 L_h=\mathbb E[G_a(B)\mid\mathcal B_h]
   =\int_{(0,h]} e^{-at}(dB(t)-v\,dt)+e^{-ah}H_a(T_h B),
 \qquad h\ge0 ,
$$
donde $T_h$ traslada el ancla. La varianza residual es $e^{-2ah}\|Y_a\|_2^2$ por estacionariedad. Por proyecciones anidadas,
$$
            \|L_h-L_0\|_2^2=(1-e^{-2ah})\|Y_a\|_2^2 .
$$
Para identificar la derivada a derecha fijamos $a$ y separamos tres sucesos. Si $N(0,h]=0$, la nueva información se reduce a este silencio. Para una historia inicial y cualquier variable futura $Z$ de norma $q>2$, si el silencio de duración $u$ tiene probabilidad condicional $e^{-u}$, la diferencia entre las medias condicionales de $Z$ con y sin el silencio tiene segunda norma a lo sumo
$$
      e^u(1-e^{-u})^{1-1/q}\,2\|Z\|_q.
$$
Se resta la contribución del complemento y se aplica Hölder condicional. Con $Z=G_a(B)$ el aporte del silencio al cuadrado es $o(h)$. Si $N(0,h]\ge2$, su probabilidad es $O(h^2)$ y la cota uniforme en $h$ de las normas $q>4$ de $L_h,L_0$ da también $o(h)$.

En el caso de un solo salto integramos sobre su tiempo $w\in(0,h]$ por Mecke, insertándolo en $w$ e imponiendo que el resto del intervalo esté vacío. En esa realización, llamemos $C_w$ al pasado justo anterior visto desde $w$. Sobre el suceso indicado la diferencia $L_h-L_0$ es
$$
    e^{-aw}\big(k_w+H_a^+(C_w,k_w)-H_a(C_w)\big)+o_{L^2}(1)
$$
uniformemente en $0<w\le h$ cuando $h\downarrow0$, con el error restringido al suceso. En efecto, después del salto se pronostica con $C_w,k_w$ y el silencio hasta $h$, que se puede quitar por la cota precedente bajo Palm, ya que el reloj posterior a $w$ es fresco. Se conserva el término determinista $-v\int_0^w e^{-at}\,dt$ de la parte anterior. Para restar $L_0$ se usa que sobre el silencio anterior a $w$ la suma de ese término y $e^{-aw}H_a(C_w)$ es la predicción a partir de $\mathcal B_0$ con dicho silencio en la ley sin inserción. También aquí se aplica la cota anterior. Estas identificaciones de predictores valen para casi todo $w$ en la integral, por desintegración según el único punto y su amplitud. Los momentos de $G_a$ bajo Palm son finitos por §46.2.

El cuadrado del término principal en la integral puede promediarse sin los dos silencios con error $o(1)$ en el integrando por Hölder, pues el complemento tiene probabilidad $1-e^{-h}$ y el término tiene momentos de orden mayor que dos. Al dividir por $h$ y pasar al límite queda $\mathbb E^+M_a^2$. Se obtiene la primera igualdad de (SaltoPronostico).

### 46.4. Paso al criterio de potencia

Para $z=e^{-a}$ la suma geométrica sobre las unidades de tiempo de [entropía del tándem](entropia_tandem.md) §6 difiere de $G_a$ en norma dos a lo sumo $C_K$. En cada intervalo $(j-1,j]$ el error de peso es a lo sumo $(1-z)z^{j-1}$ y los incrementos de masa más el centrado tienen segundas normas uniformes. El mismo control vale al quitar la proyección en el pasado. Por (OrtogonalTiempo) y (SaltoPronostico), las raíces de los dos costos de innovación, divididas respectivamente por $\sqrt{1-z^2}$ y $\sqrt{2a}$, difieren a lo sumo en $C_K$. Como $1-z\asymp a$, resulta (AmplitudOculta) de (PronosticoTemporal), §46.2 y $1-2\nu\le0$. Los descuentos separados de cero en el criterio previo sólo requieren los momentos unitarios. En el fallo de potencia, para $z=1-1/(DR)$ de (InnovacionTiempo) y $a=-\log z$ se tiene en particular
$$
                 \|W_a\|_2\ge c_D H/\sqrt R \gg 1 .
$$
El reemplazo de $G_a(A)$ por el pronóstico de entrada fue posible porque se observa **una amplitud antes de que transcurra tiempo positivo**. Una observación a tiempo futuro sin trasladar el corte requeriría una proyección distinta.

**Pendiente.** El término $d_a$ pequeño controla la respuesta media dada la historia al insertar la época del reloj. El costo restante depende de cuánto revela la amplitud acerca de la predicción de la entrada. No se obtiene una cota uniforme de esta información de la sola uniformidad de los momentos de $k$.

## 47. El costo de una fila equivale a un tiempo $1/c$ de innovación

### 47.1. Un coeficiente y dos direcciones de observación

**Resultado necesario en un fallo de potencia bajo (CU).** Seguimos §46 en el récord de §45.3, a pendiente $s=\rho$, $c=v'(s)$ y $a=-\log(1-1/(DR))$ con el $D$ fijo suficientemente grande de (InnovacionTiempo). Ponemos
$$
      \sigma_a^2=\mathbb E^+ M_a^2=2a\|Y_a\|_2^2\asymp_D H^2/R\to\infty .
$$
Se usa (InnovacionTiempo), su mayorante de segunda norma para $G_z$ y §46.4. Sean $A_i$ las corrientes bilaterales ancladas de filas sucesivas, $C_i$ sus pasados hasta cero y $\xi_i(t)=\eta_i(t)-s$. En la ley ordinaria definimos
$$
    Z_i=H_a(A_{i-1})+\xi_i(0)-H_a(A_i),\qquad
    \mathcal T_i=\sigma(C_j:j\ge i).
$$
La altura a la izquierda menos la de la derecha interviene con signo positivo. Entonces
$$
 \boxed{\begin{aligned}
    \|\mathbb E[Z_i\mid\mathcal T_i]\|_2
            &\le C_D \sigma_a R^{-1/2+1/25},\\
    \Big\|\sum_{i=1}^m Z_i\Big\|_2^2
            &=(1+o(1))\,\frac{m}{c}\,\sigma_a^2,
                   \qquad 1\le m\le R^{9/10}.
 \end{aligned}}
 \tag{TiempoPorFila}
$$
El error relativo es uniforme en ese rango y a lo largo de los récords con el mismo compacto y $D$. La primera cota dice que, descontando un término pequeño, los $Z_i$ son diferencias de martingala al revelar los pasados **de derecha a izquierda**. La segunda identifica el coeficiente de su varianza mediante la velocidad característica. No se postula una propiedad de independencia de esas diferencias.

### 47.2. Dos cotas de segunda norma

Usaremos $B_w,R_w$ de [I] (EscBi), para distinguir $B_R$ de $B_t=H$. Ponemos
$$
   V_i=\int_0^\infty e^{-au}\xi_i(u)\,du,\qquad
   b_a(A_0)=\mathbb E[V_1\mid A_0].
$$
Se tiene
$$
      \|V_1\|_2\le C_D H R^{1/25},\qquad
      B_R\le H(R/t)^{1/3}\le H R^{-1/9}.
 \tag{PromedioGradiente}
$$
Para la segunda se usa $R/t=H/R$ y $H\le\sqrt t$, luego $H\le R^{2/3}$. Para la primera, por estacionariedad la varianza está acotada por
$$
    a^{-1}\int_0^\infty e^{-aw}|\mathbb E[\xi_1(0)\xi_1(w)]|\,dw.
$$
De [entropía del tándem](entropia_tandem.md) §7.2 (SepararBiTiempo), para $cw\ge H^{1/10}$ la covarianza tiene módulo $\le C(H/R)^2(1+R/(cw))$. Para tiempos menores usamos los momentos locales. El costo es a lo sumo $C_D(R H^{1/10}+H^2\log(2+R))$. Como $H^2/R\to\infty$ y $H^{1/10}\le R^{1/15}$ resulta la primera cota.

Sea $K$ el operador de transición en las corrientes bilaterales. Mostramos
$$
    \sup_{1\le m\le R}
       \left\|\sum_{j=0}^{m-1}K^j(b_a-G_a/c)\right\|_2
                              \le C_D R B_R .
 \tag{PrimitivaFilas}
$$
Antes de condicionar en $A_0$ comparamos $\sum_{i=1}^m V_i$ con $c^{-1}\sum_{i=0}^{m-1}G_a(A_i)$. Para los cálculos usamos alturas centradas $L_i(u)=h_i(u)+si-vu$ con una misma ancla. Por [I] (CarBi)
$$
       \|L_i(u)-L_0(u-i/c)\|_2\le C B_R\qquad (0\le i\le R).
$$
Para $i/c<H^{1/1000}$ se pueden sumar los costos locales de los $i$ gradientes y del incremento temporal, de orden $O(1+i/c)\le C B_R$. Para duraciones mayores se usa (CarBi) con desplazamiento $i$, y $B_{R/c}\le C B_R$. Entonces la suma de los $V_i$ difiere en segunda norma a lo sumo $C_D R B_R$ de
$$
    \int_0^\infty e^{-au}\big(L_0(u)-L_0(u-m/c)\big)\,du
                 =\int_0^{m/c} G_a(T_{-x} A_0)\,dx .
$$
La igualdad es Fubini sobre los incrementos de $L_0$ con $0\le x\le m/c$, permitido por los primeros momentos de la variación en intervalos unitarios. Por integración por partes
$$
      G_a(A_i)=a\int_0^\infty e^{-au}(L_i(u)-L_i(0))\,du ,
$$
de modo que el reemplazo por $G_a(T_{-i/c}A_0)$ cuesta a lo sumo $C B_R$ por fila. Para $x$ entre $i/c$ e $(i+1)/c$ la diferencia de esta última variable con $G_a(T_{-x}A_0)$ tiene norma acotada por los momentos de los incrementos en largo acotado, con la misma integración por partes. La suma de los costos es $O_D(RB_R)$. Al tomar la esperanza condicional se obtiene (PrimitivaFilas) por (Cola) e independencia de los relojes en filas sucesivas.

### 47.3. La comparación después de restar las predicciones

Sea $Q$ el complemento de la proyección en el pasado de una corriente, $U=QK$ en $Q L^2$, $L=I-U$ y $E(g)=2\langle g,Lg\rangle$ en ese espacio real. Por causalidad $QK(I-Q)=0$, de modo que $U^jQ=QK^j$. Tenemos
$$
     E(g)=\mathbb E|g(A_1)-g(A_0)|^2,\qquad
     L Y_a=a Q b_a .
$$
Para la segunda igualdad se resta la corriente descontada de ambas filas como en §46.2, pues la predicción de $\xi_1(0)$ dada $A_0$ depende sólo del pasado. Como $U$ es contracción, la forma $E$ es positiva y se puede polarizar como en §45.4.

Pongamos $F=Q(b_a-G_a/c)$ y $W_m=\sum_{j=0}^{m-1}U^j F$ en este apartado. Por (PromedioGradiente), (PrimitivaFilas) y $\|G_a\|_2\le C_D H$,
$$
 \begin{aligned}
   \|LY_a\|_2&\le C_D a H R^{1/25},\qquad
   \|F\|_2\le C_D H R^{1/25},\\
   \|W_m\|_2&\le C_D R B_R,\qquad
   E(W_m)\le 4\|W_m\|_2\|F\|_2\qquad (m\le R).
 \end{aligned}
$$
Usamos $F=U^m F+L W_m$ para $m=0,\ldots,\lfloor R\rfloor-1$, promediamos y probamos contra $Y_a$. Por polarización
$$
      |\langle Y_a,F\rangle|
         \le C_D H B_R R^{1/25}
              +C_D\sqrt{E(Y_a)\,R B_R H R^{1/25}} .
$$
En particular, con $\epsilon_R=(B_R/H)R^{1/25}=o(1)$,
$$
    \left|E(Y_a)-\frac{\sigma_a^2}{c}\right|
       = 2a|\langle Y_a,F\rangle|
       \le C_D\epsilon_R\sigma_a^2
                  +C_D\sqrt{\epsilon_R}\,\sigma_a\sqrt{E(Y_a)}.
$$
Dividiendo por $\sigma_a^2$ se obtiene primero que $E(Y_a)/\sigma_a^2$ está acotado y después que difiere de $1/c$ en $o(1)$.

### 47.4. Las proyecciones inversas

Por la ecuación exacta entre corrientes
$$
       Y_a(A_i)-Y_a(A_{i-1})=Z_i-aV_i .
$$
Ambos términos de la izquierda tienen media condicional cero dado $C_i$. Para el primero es la definición y para el segundo se usa que $C_i$ es función de $C_{i-1}$ y del reloj pasado de la fila $i$, independiente de toda la entrada. Lo mismo vale al agregar a $C_i$ los pasados más a la derecha, por la generación con relojes independientes. Así
$$
     \mathbb E[Z_i\mid\mathcal T_i]=a\,\mathbb E[V_i\mid\mathcal T_i].
$$
Se deduce la primera afirmación de (TiempoPorFila) por (PromedioGradiente), y por §47.3 $\|Z_i\|_2^2=(1/c+o(1))\sigma_a^2$. Además $Z_i$ es medible en $\mathcal T_{i-1}$. Por tanto los términos $Z_i-\mathbb E[Z_i\mid\mathcal T_i]$ son ortogonales y la norma del error de su suma respecto de la suma original es a lo sumo
$$
       C_D m\sigma_a R^{-1/2+1/25}=o(\sqrt m\,\sigma_a)
                     \qquad (1\le m\le R^{9/10}).
$$
Esto prueba (TiempoPorFila). La resta de las predicciones en $Z_i$ es importante. El término $\sum_i\xi_i(0)$ por sí solo no tiene aquí una cota de varianza lineal.

## 48. Comparar los pronósticos siguiendo la característica

### 48.1. Transporte

**Resultado en el mismo fallo de potencia.** En las leyes y escalas de §47 tomamos $m\ge1$, $H^{1/1000}\le u=m/c\le t$, y escribimos $T_u A_m$ para la salida vista desde el tiempo $u$. Entonces, uniformemente en esas filas,
$$
 \boxed{\begin{aligned}
    \|G_a(T_u A_m)-G_a(A_0)\|_2&\le C_D B_{u\vee1},\\
    \|H_a(T_u A_m)-H_a(A_0)\|_2^2+
    \|Y_a(T_u A_m)-Y_a(A_0)\|_2^2
                       &\le C_D H B_{u\vee1}.
 \end{aligned}}
 \tag{TransportePronostico}
$$
Aquí y en la prueba $u>1$ pues $c<1$. El resultado es útil para $u=o(t)$ incluso con $u\gg R$. En efecto la razón de la segunda cota a $\|Y_a\|_2^2$ es $O_D((u/t)^{1/3})$. También se obtiene que para $u=\epsilon t+O(1)$ la pérdida relativa es pequeña con $\epsilon$ pequeño fijo.

La primera línea se sigue de (CarBi) comparando las alturas a lo largo de la característica y usando integración por partes como en §47.2. Pasar directamente a las proyecciones sería incorrecto, ya que las dos historias son diferentes.

### 48.2. Hasta qué tiempo hay que observar la entrada

Abreviemos $G=G_a(A_0)$, $G'=G_a(T_u A_m)$, y de la misma manera $H_0,H'$ para las dos predicciones e $Y,Y'$ para los residuos, usando aquí $H_0$ sólo como abreviatura. Ponemos
$$
        w=\min\{u,\,D_1(t/u)^{1/8} R_u\}
$$
con $D_1$ una constante interior grande. Generamos una copia de la trayectoria de entrada desde su ley condicional dados los incrementos hasta $w$. Conservamos sin cambios todos los relojes de las filas $1,\ldots,m$, independientes de las dos entradas. Llamemos $\widetilde H'$ a la predicción a partir de la historia de salida copiada. La copia de la entrada y esos relojes en conjunto son condicionalmente independientes de la entrada real posterior a $w$ dados los incrementos anteriores a ese tiempo.

Con probabilidad al menos $1-C_q(u/t)^q$, para todo orden fijo $q$, los dos pasados de salida hasta $u$ coinciden en todos sus incrementos. Si $w=u$, esto es exacto. Si $w<u$, en las dos versiones las alturas en las filas positivas hasta $w$ coinciden al anclar la entrada de igual modo. En el tiempo $w$ un óptimo hacia $(m,u)$ se encuentra en fila estrictamente positiva salvo el error indicado. Para justificar el uso de (TubBi) de duración $u$ se puede realizar cada entrada con el resto de sus filas anteriores mediante su ley condicional, independientemente de los relojes de filas positivas. El centro en el corte $w$ es $cw$ y la tolerancia puede ser $cw/2$ por la elección de $D_1$. Se eleva el orden en (TubBi) antes de aplicar la estimación. Para cada destino $(m,z)$, $w\le z\le u$, también existe un óptimo en el tramo desde $w$ que permanece en las filas positivas. Si el suyo parte a la izquierda del anterior en $w$, se cruzan antes de llegar a $(m,z)$ y se puede tomar el prefijo del anterior. Usamos la propiedad de los prefijos óptimos desde el perfil de tiempo $w$. Basta hacerlo en tiempos racionales y los extremos. En ambos ambientes esos candidatos usan las mismas alturas en el corte y los mismos relojes. Así coinciden los valores y se preserva toda la historia.

Las cuartas normas de $G,G',H_0,H'$ y sus copias son $O_D(H)$. Para verlo se acotan los incrementos de duración $\le R$ comparando el viaje a lo largo de la característica y la suma espacial correspondiente. Para la suma basta (EspBi) a duración $t$, para el viaje (CarBi) y en duración menor que $H^{1/1000}$ basta el costo local $O(1+H^{1/1000})$. Se particionan los tiempos más largos en intervalos de longitud $R$ y se integra por partes. Por lo tanto
$$
                   \|H'-\widetilde H'\|_2
                              \le C_{q,D} H (u/t)^q
$$
para todo $q$ fijo, cambiando de nuevo el orden inicial.

### 48.3. El costo de la parte no pronosticada de la entrada

Escribimos $\mathcal A_w$ para los incrementos de $A_0$ hasta $w$. Por el cálculo de §46.3 a horizonte finito,
$$
       \|\mathbb E[Y\mid\mathcal A_w]\|_2^2
                =(1-e^{-2aw})\|Y\|_2^2\le w\sigma_a^2 .
$$
Por independencia condicional en la copia y $\mathbb E[Y H_0]=0$,
$$
 \begin{aligned}
     |\mathbb E[Y H']|
       &\le |\mathbb E[\mathbb E[Y\mid\mathcal A_w]
                                 (\widetilde H'-H_0)]|+C_D H^2 u/t\\
       &\le \sqrt w\,\sigma_a\|H'-H_0\|_2+C_D H^2 u/t .
 \end{aligned}
$$
Se ha usado que $(\widetilde H',H_0)$ tiene la ley de $(H',H_0)$. Por (EscBi)
$$
      w\sigma_a^2\le C_D H^2(t/u)^{1/8} R_u/R
                   \le C_D H B_u ,
$$
pues $(R_u/R)/(B_u/H)=\sqrt{(u/t)(H/B_u)}\le (u/t)^{1/4}$. También $H u/t\le B_u$. Finalmente por igualdad de normas
$$
 \begin{aligned}
   \|Y-Y'\|_2^2&=2\mathbb E[Y(G-G')]+2\mathbb E[YH'],\\
   \|H_0-H'\|_2&\le\|Y-Y'\|_2+C_D B_u .
 \end{aligned}
$$
La primera línea de (TransportePronostico), las dos últimas estimaciones y la desigualdad de Young dan la segunda línea.

### 48.4. Información en una amplitud a distancia de orden $t$

Sea $\mathfrak i_m=I(W_m;A_0\mid C_m)$ de [entropía del tándem](entropia_tandem.md) §9, donde $W_m$ son los incrementos de la fila $m$ durante una unidad futura. Existe $\epsilon_0>0$ fijo tal que en el récord
$$
          \mathfrak i_m\ge c_D/R\qquad
             (1\le m\le \epsilon_0 t).
 \tag{InformacionNecesaria}
$$
Por (TasaAmplitud) en §10 de la misma nota, esto vale también para la información condicional de $k_m=f(\eta_m(0))$ sobre la corriente de entrada bilateral dado el pasado de salida. Para este minorante basta de hecho el transporte de $G_a$ y el costo de $Y_a$.

En efecto consideremos primero $m=\lfloor\epsilon_0t\rfloor$ y traslademos los tiempos para que la observación final esté en cero. Sea $G_*=G_a(T_{-m/c}A_0)$ y $G'=G_a(A_m)$. Por (TransportePronostico) y (EscBi),
$$
        \|G'-G_*\|_2\le C_D\epsilon_0^{1/3}H,\qquad
        \|(I-\Pi)G'\|_2\ge c_D H,
$$
donde $\Pi$ proyecta en $C_m$. Fijamos $\epsilon_0$ suficientemente pequeño. Podemos sustituir $G'$ por la integral hasta $\lceil L R\rceil$ con $L$ fijo grande, pues la cola tiene segunda norma $O_D(e^{-aLR}H)$. Después de dividir por $H$ recortamos ambas variables a $[-J,J]$ con $J$ fijo grande. Los errores en norma dos son $O_D(1/J)$ por los cuartos momentos de §48.2, también para la integral truncada. Al llamar $F$ a la variable recortada de entrada y $F'$ a la de salida, estas elecciones dan
$$
             \mathbb E[(F'-\Pi F') F]\ge c'_D>0.
$$
En efecto antes de los cambios y con ambas variables iguales a $G'/H$ se obtiene el cuadrado de la segunda cota normalizada. Todos los errores en el producto se controlan por las segundas normas.

El lado izquierdo es la diferencia de las medias de $F'F$ bajo la ley conjunta y bajo el producto condicional dada $C_m$. Por Pinsker es a lo sumo $J^2\sqrt{2\lceil LR\rceil\,\mathfrak i_m}$, usando la regla de la cadena en unidades sucesivas y el dato bilateral $A_0$. Se concluye en la fila indicada y en todas las anteriores por monotonía de $\mathfrak i_m$.

**Alcance.** (InformacionNecesaria) y el mayorante de (FilaSiguiente) dejan un intervalo entre $c/R$ y $C d^{3/2}(\log t)^{13/4}$ para $m$ de orden $\epsilon_0 t$. La primera cantidad es menor que $d^2$ en el fallo pues $R d^2=H^2/R\to\infty$. Ni el transporte ni el minorante de información contradicen el fallo.

## 49. Cuánta innovación de la entrada se puede anticipar

### 49.1. Una cota con los relojes intermedios revelados

**Resultado en el fallo de potencia.** Usamos las variables de §§46–48. Sean $u=m/c$ con $H^{1/1000}\le u\le t$, $\mathcal N$ todos los relojes bilaterales de las filas $1,\ldots,m$, y
$$
     \mathcal E_v=\sigma(\mathcal N,\ A_m|_{(-\infty,u-v]}).
$$
La restricción de la corriente significa que sólo se observan sus incrementos. Para todo $1\le b<2$ y todo $j>0$ fijo,
$$
 \boxed{\displaystyle
     \left\|\mathbb E[Y_a(A_0)\mid\mathcal E_v]\right\|_b
        \le C_{b,j,D}\,\sigma_a\sqrt{R_u}
                   \left(1+\frac v{R_u}\right)^{-j},\qquad v\ge0.}
 \tag{AnticipoEntrada}
$$
La cota vale para cada corte y los coeficientes son uniformes en el rango indicado. El corte $v=0$ da la escala $\sigma_a\sqrt{R_u}$ sin pérdida logarítmica en esas normas. Si el corte se retrasa en $l\ge0$ unidades, es decir $v=-l$, se tiene la cota $C_{b,D}\sigma_a(\sqrt l+\sqrt{R_u})$. Cuando $u-v\le0$ la esperanza condicional es cero por causalidad.

### 49.2. Prueba por intervalos de revelación

Escribimos $Y=Y_a(A_0)$ y $\Pi_w^A$ para la proyección en la entrada hasta $w$. Para $0\le w<w'$,
$$
      X_{w,w'}=(\Pi_{w'}^A-\Pi_w^A)Y,\qquad
      \|X_{w,w'}\|_2^2
           =(e^{-2aw}-e^{-2aw'})\|Y\|_2^2
           \le (w'-w)\sigma_a^2
$$
por §46.3. Dado $v\ge0$ basta considerar $u-v>0$, y sólo intervalos hasta $u-v$. El resto de $Y$ tiene predicción nula por causalidad e independencia de $\mathcal N$.

Fijado $0\le w\le u-v$, copiamos la entrada después de $w$ como en §48.2, conservando $\mathcal N$. El dato que genera $\mathcal E_v$ coincide con el copiado salvo probabilidad
$$
        p_w\le C_q\left(1+\frac{v+w}{R_u}\right)^{-q}
              \quad\text{para todo orden fijo }q .
 \tag{CorteAnticipo}
$$
Para $w=0$ hay que proteger toda la salida anterior al corte incluso cuando el tiempo del destino es pequeño. Se usa (TubBi) hacia $(m,u-v)$ en la duración completa $u$, comenzando a tiempo $-v$. En la sección de tiempo $w$ el centro del tubo es $m-c(u-v-w)=c(v+w)$. Cuando este centro supera $2R_u$ se toma tolerancia igual a la mitad del centro, en los dos ambientes. En caso contrario basta la cota uno. Los prefijos comunes de §48.2 preservan simultáneamente todos los tiempos anteriores del dato de salida. Para $w=u-v$ hay igualdad por causalidad.

Sea $g$ una prueba del dato, de norma $b'$ a lo sumo uno, donde $1/b+1/b'=1$. Su versión copiada $\widetilde g$ tiene la misma norma y es ortogonal a $X_{w,w'}$, pues dados los incrementos de entrada hasta $w$ utiliza únicamente la copia y relojes independientes de la entrada. Por Hölder en el fallo,
$$
  |\mathbb E[X_{w,w'}g]|
   =|\mathbb E[X_{w,w'}(g-\widetilde g)]|
   \le 2\sigma_a\sqrt{w'-w}\,p_w^{\,1/b-1/2}.
$$
Se admite $b=1$. Se empieza con el intervalo de cero hasta $R_u$ y se duplica sucesivamente el extremo, truncando al llegar a $u-v$. El primer costo es a lo sumo la cota de (AnticipoEntrada) tomando $q(1/b-1/2)\ge j+2$. En los demás, con $w=2^hR_u$, se divide el factor de probabilidad entre $(1+v/R_u)^{-j}$ y $(1+2^h)^{-2}$, que compensa el crecimiento de $2^{h/2}$. Se suma y se toma el supremo en la prueba. Para el corte posterior a $u$ se deja primero el intervalo de entrada hasta $l$ con costo de segunda norma $\sigma_a\sqrt l$, y se aplica el resultado con $v=0$ después de trasladar el origen, pues $Y-\Pi_l^A Y=e^{-al}Y_a(T_l A_0)$. Esto prueba el resultado.

### 49.3. Consecuencia para el pronóstico inverso

En particular, si $\Pi'$ indica proyección en el pasado de $T_u A_m$, se cumple
$$
   \boxed{\displaystyle
    \|H_a(T_u A_m)-\Pi' H_a(A_0)\|_b
                         \le C_{b,D}\sigma_a\sqrt{R_u}
                        \qquad (1\le b<2).}
 \tag{DerivaInversa}
$$
En efecto se proyecta la primera línea de (TransportePronostico) y se aplica (AnticipoEntrada) a $v=0$ por la torre. Se usa $B_u\le C_D\sigma_a\sqrt{R_u}$ por (EscBi). El segundo término del miembro izquierdo es una predicción de la predicción de entrada con la información de la salida. La norma de la diferencia entre las dos predicciones sin reproyectar es otro problema.

En [entropía del tándem](entropia_tandem.md) §12 (TransporteDosEscalas) se mejora la segunda línea de (TransportePronostico) hasta $O_D(\sigma_a^2R_u\sqrt{\log(2t/u)})$. El argumento de (CorteAnticipo) no retira ese logaritmo en la norma dos. El exponente de la probabilidad en Hölder se anula exactamente en $b=2$.

## 50. La comparación entre salidas admite promedios reales sobre muchas distancias

### 50.1. Enunciado

**Condición necesaria en un fallo, bajo (CU).** En el régimen de §47 mantenemos el costo de [compresión de innovaciones](compresion_innovaciones.md) §8. Con $\tau_j$ el traslado hacia la fila $j$ y $\partial_i$ la diferencia de actualizar los gradientes en $i$ sin modificar las historias de filas alejadas, usamos sólo
$$
  \mathsf D_d(F)=
       \|F-\partial_0\tau_1 F\|_2^2+
          \sum_{\ell=1}^d
              \left\|\partial_\ell\sum_{j=1}^{\ell+1}\tau_j F\right\|_2^2 .
$$
Aquí $d$ es el número de términos interiores, no la separación de pendientes. Definimos
$$
   \mathcal T_l=\sigma(C_j:j\ge l),\qquad
   \mathcal Y_l=\sigma(\eta_j(0):j\ge1)\vee\mathcal T_l,\qquad
   \mathcal X_l=\mathcal Y_l\vee\sigma(\eta_0(0)).
$$
Las tres familias decrecen con $l$. Para cada entero $d\ge1$ que puede crecer con el récord de modo que
$$
            d=o\left(\frac R{R_R\sqrt{\log(2R)}}\right),
$$
hay en ese récord funciones reales de norma dos unitaria tales que
$$
 \boxed{\begin{aligned}
    F&\in L^2(\mathcal X_{\lfloor R\rfloor}),\qquad
        \mathbb E[F\mid\mathcal Y_{2\lceil R\rceil}]=0,\\
    \mathsf D_d(F)&\le 1-c+o(1).
 \end{aligned}}
 \tag{TrasladoReal}
$$
Se admite en particular $d=o(R^{1/4}/\sqrt{\log(2R)})$. Más específicamente se obtiene con un promedio de innovaciones de predicciones temporales en salidas sucesivas. La estimación vale en media ponderada por sus normas al cuadrado. Damos ese detalle pues el ínfimo del costo por sí solo tiene el obstáculo de [obstrucción al traslado](obstruccion_traslado.md).

### 50.2. Cambiar el ancho de la observación

Usamos las variables de [amplitud en el borde](amplitud_borde.md) §§1, 6–8. Sea $\mathcal F_m=\sigma(C_0,\eta_{1-m:0}(0))$ con el bloque vacío si $m=0$, $P_m=\mathbb E[G_a(A_0)\mid\mathcal F_m]$ y
$$
      F_m=\tau_m(P_{m+1}-P_m),\qquad N=\lceil R\rceil .
$$
Se tiene $F_m\in L^2(\mathcal X_m)$ y $\mathbb E[F_m\mid\mathcal Y_m]=0$. Dado $C_m$ todo lo adicional a la derecha se genera por relojes independientes de los datos y de la trayectoria hasta la fila $m$. Los gradientes a partir de $m+1$ se leen en las historias por (Cola). Así se puede agregar esa información al centrado que da la diferencia original de proyecciones.

Afinamos (DesplazarSalida). Para $1\le h\le R$,
$$
 \boxed{\displaystyle
   \sum_{m=0}^{2N+1-h}\|F_{m+h}-F_m\|_2^2
      \le C_D\left(B_R^2+h\,\sigma_a^2 R_R\sqrt{\log(2R)}
                                 +(h/R)^2 H^2\right).}
 \tag{OscilacionSalida}
$$
Escribimos $z=e^{-a/c}$, $S_0=\sum_{i\ge0}z^i \xi_{-i}(0)$ y $V_m=\mathbb E[S_0\mid\mathcal Y_m]$. En (CambiarSalida) las versiones espaciales son
$$
   \widetilde F_m=z^m(\xi_0(0)+z\tau_{-1}V_{m+1}-V_m),
        \qquad \sum_m\|F_m-\widetilde F_m\|_2^2\le C_D B_R^2 .
$$
La suma del error usa ortogonalidad antes de los traslados. Para extender el argumento basta probar
$$
            \|V_0-V_{2N+2}\|_2^2
                      \le C_D\sigma_a^2 R_R\sqrt{\log(2R)} .
\tag{RecuperacionFina}
$$
En efecto, por anidamiento la suma de las diferencias cuadráticas de paso $h$ de los $V_m$ se acota por $h$ veces este costo. El cambio del factor $z^m$ cuesta a lo sumo $C_D(h/R)^2 H^2$ en la suma de cuadrados, por $\sum\|\widetilde F_m\|_2^2\le\|S_0\|_2^2$.

Para (RecuperacionFina), $V_0$ difiere de $H_a(A_0)$ en norma a lo sumo $C_D B_R$ por (DescuentoEspacial) de [entropía del tándem](entropia_tandem.md) §11. Este costo al cuadrado es admisible por $B_R^2/H^2\le R_R/R$. Tomamos $m=2N+2$, $u=m/c$ y dos copias dadas las observaciones $C_m,\eta_{1:m}(0)$, con el mismo futuro de los relojes. Poner un ancla común en la fila $m$ a tiempo cero iguala las alturas en $[0,m]$. Usamos la prueba de (RecuperarEntrada) con
$$
               w=A_* R_u\sqrt{\log(2R)}=o(u).
$$
En cada versión, un óptimo hacia $(m,u-w)$ parte en $[0,m]$ salvo probabilidad $O(R^{-8})$ por (OrigenExponencial) de la misma nota §12.1. En efecto, para duración $u-w\asymp R$ el centro es $cw$, con $(cw/2)/R_{u-w}$ de orden $A_*\sqrt{\log(2R)}$, y se toma $A_*$ grande fijo. Por orden de los prefijos las dos historias hasta $u-w$ coinciden salvo ese costo en ambas versiones. Sus predicciones difieren por tanto en norma dos a lo sumo $O_D(HR^{-2})$ por cuartos momentos. Como $w=o(R)$, por (RetrocederEntrada) la norma de la variación de cada predicción entre $u-w$ y $u$ es $\le C_D \sigma_a\sqrt w$. A su vez, (TransporteDosEscalas) de §12 de la nota citada da costo cuadrático $O_D(\sigma_a^2 R_R\sqrt{\log(2R)})$ al sustituir la predicción en $u$ por $H_a(A_0)$, pues $R_u\asymp R_R$. En las dos copias los pronósticos originales de entrada son independientes condicionalmente en el dato. El costo de compararlos da así el doble del error cuadrático de proyección en ese dato, que está incluido en $\mathcal Y_m$. Se deduce (RecuperacionFina) y con ello (OscilacionSalida).

### 50.3. Promediar conservando las diferencias de las marcas

Sea $w$ ahora un entero tal que
$$
      d=o(w),\qquad w=o\left(R/(R_R\sqrt{\log(2R)})\right).
$$
Para $N\le k\le 2N-w$ ponemos $B_k^*=w^{-1}\sum_{r=0}^{w-1} F_{k+r}$. Se usa estrella para distinguir este promedio de las escalas bilaterales. De (OscilacionSalida), Jensen y $\sigma_a^2\asymp_D H^2/R$,
$$
         \sum_{k=N}^{2N-w}\|B_k^*-F_k\|_2^2=o(H^2).
$$
Definimos $J_m=\|P_m-P_0\|_2^2$. Por (RepartoEntrada) y $\|F_k\|_2^2=J_{k+1}-J_k$ se obtiene
$$
   \sum_{k=N}^{2N-w}\|B_k^*\|_2^2
             =J_{2N}-J_N+o(H^2)\asymp_D H^2.
$$
En efecto (RepartoEntrada) da $J_b=(1/c+o(1))\sigma_a^2\sum_{m<b}z^{2m}$ a cada una de las longitudes comparables con $R$ aquí usadas. La diferencia de las sumas geométricas para los dos extremos es de orden $R$ y quitar $O(w+d)$ términos cuesta $o(R)$.

Para comparar el costo conviene mantener juntas las derivadas. Para $\ell\ge0$, $m>\ell$, definimos
$$
       T_{m,\ell}=\partial_\ell\sum_{j=1}^{\ell+1}\tau_j F_{m-j}
                 =\tau_m(\partial_{\ell-m}P_m).
$$
La identidad se sigue por telescopado porque $P_{m-\ell-1}$ no ve los dos gradientes actualizados. Por (CostoBordeTraslado), (CostoInteriorTraslado) y (RepartoEntrada),
$$
  \sum_{m=N}^{2N}
      \left(\|F_m-T_{m,0}\|_2^2+\sum_{\ell=1}^d\|T_{m,\ell}\|_2^2\right)
       \le (1-c)(J_{2N}-J_N)+o(H^2).
 \tag{PresupuestoTraslado}
$$
En efecto se resta el costo total **con todos los términos interiores** acumulado hasta $N-1$ del acumulado hasta $2N$, y después se omiten términos no negativos. También se tiene $\sum_{m=N-d-2}^{2N}\sum_{\ell=0}^d\|T_{m,\ell}\|_2^2=O_D(H^2)$ usando la desigualdad triangular en $\ell=0$.

Escribimos $b_k(m)=w^{-1}\mathbf1_{\{k\le m<k+w\}}$. Para cada $\ell$ se cumple
$$
 \begin{aligned}
    \partial_\ell\sum_{j=1}^{\ell+1}\tau_j B_k^*
       =\sum_m b_k(m-1)\,T_{m,\ell}
        +\sum_{j=2}^{\ell+1}\sum_m
          \big(b_k(m-j)-b_k(m-j+1)\big)
                        \tau_{j-1}T_{m-j+1,\ell-j+1}.
 \end{aligned}
$$
Las sumas son sobre los índices donde hay coeficiente distinto de cero. Para verificarlo se reagrupa según $m$ antes de derivar. La cola de la suma desde $j$ hasta $\ell+1$ de los términos $\partial_\ell\tau_j F_{m-j}$ es $\tau_{j-1}T_{m-j+1,\ell-j+1}$. La expresión es suma por partes con los coeficientes $b_k(m-j)$. Por (HistoriaRemota) o la continuidad absoluta de §8.1 de [compresión de innovaciones](compresion_innovaciones.md), las igualdades de funciones también se admiten al actualizar.

En la norma conjunta de segunda media sumada en $k,\ell$, para cada $j\ge2$ el término con diferencias de $b_k$ cuesta $O_D(H/w)$. En efecto con $l=m-j+1$ sólo quedan $l=k,k+w$, con coeficientes de módulo $1/w$, y la suma sobre $\ell\ge j-1$ tras reindexar es parte de la cota para los $T$. Al sumar los $j$ el costo es $O_D(dH/w)=o(H)$. En el primer sumando sustituimos $b_k(m-1)$ por $b_k(m)$ con costo $O_D(H/w)$ por el mismo razonamiento. En el término de borde se resta $B_k^*$ con el signo correspondiente. Por Jensen y (PresupuestoTraslado) se concluye
$$
       \sum_{k=N}^{2N-w}\mathsf D_d(B_k^*)
          \le (1-c)\sum_{k=N}^{2N-w}\|B_k^*\|_2^2+o(H^2).
 \tag{PromedioReal}
$$
Cada promedio es medible y centrado como en (TrasladoReal) por el anidamiento previo. Al elegir un índice de cociente no mayor que el promedio ponderado y normalizar se concluye el enunciado. No se ha supuesto que las diferencias al actualizar sean operadores acotados sobre $L^2$.

**Estado.** La cota concierne a pruebas producidas por el fallo. Un criterio estricto en todas las pruebas de esa clase de medibilidad y centrado sería muy exigente. La pregunta es qué restricción adicional se obtiene al conservar el origen de los promedios como predicciones, con energía original de orden $H^2$ en la banda de anchos y $H^2/R$ divergente.

## 51. Borrar filas móviles mediante exclusión

**Resultado nuevo a tamaño finito.** Comparamos dos períodos mediante un proceso de exclusión en los mismos relojes. Una identidad válida para cualquier potencial de los huecos da una igualdad en ley de vectores de máximos módulo constantes. La diferencia de velocidades se puede medir eligiendo un intervalo ocupado entre huecos en vez de buscar el máximo sobre todo el anillo. La cota de su esperanza con signo sigue pendiente.

### 51.1. Construcción en los relojes directos

En esta sección $p$ cuenta huecos. Sean $P=n+p$, $n\ge2$, $p\ge1$, y $r,s$ pendientes cualesquiera. El perfil $h$ de período $P$ y pendiente $r$ evoluciona como en §3. Simultáneamente mantenemos una palabra cíclica $\sigma$ con $p$ unos (huecos) y $n$ ceros (sitios visibles). Una marca en $i$ actúa en $h$ como siempre y cambia el par $(\sigma_{i-1},\sigma_i)=10$ a $01$, dejando los otros tipos intactos. Las coordenadas visibles en la recta se enumeran crecientemente
$$
 x_{j+n}=x_j+P,\qquad d_j=x_j-j,\qquad d_{j+n}=d_j+p .
$$
Los índices siguen al sitio visible al intercambiarse. Al sonar $x_j$ con $k_j=d_j-d_{j-1}>0$ se resta uno a $x_j$ y a sus copias. No hay otro cambio de enumeración. En la construcción estacionaria conservamos la enumeración módulo traslación común por $Pp$, que determina $d_j\bmod p$.

Usamos una ley conjunta estacionaria de los gradientes y la enumeración en este cociente. Se obtiene por los promedios de [multilíneas](multilineas.md) §1, añadiendo una coordenada finita, desde datos independientes de los relojes futuros. Tomamos la marginal de gradientes cíclicamente invariante. La marginal de $\sigma$ se puede iniciar uniforme y lo sigue siendo, pues en cada palabra hay tantos pares $10$ como $01$, los grados de salida y entrada de su cadena. No se impone independencia entre $\sigma$ y $h$. En particular la intensidad total de intercambios es
$$
 \Lambda=\mathbb E\sum_{j=0}^{n-1}{\bf1}_{k_j>0}=\frac{pn}{P-1}.
$$
Cada $d_j$ levantado tiene desplazamiento medio por unidad $-\Lambda/n$. En efecto, todas las diferencias de dos $d_j$ son estacionarias y cada intercambio reduce en uno la suma del período. En los índices visibles las épocas en que suena cada $x_j$ actual se rigen por relojes de tasa uno independientes entre sí. Basta enumerar también los huecos y permutar las etiquetas de las marcas con la permutación conocida justo antes de cada llegada del superpuesto de tasa $P$. El índice nuevo sigue siendo uniforme dado todo el pasado y el tiempo de llegada. En particular los $k_j$ pierden una unidad en cada marca propia con $k_j>0$, pasando esa unidad a $k_{j+1}$.

Sea $V$ una función real arbitraria en $\mathbb Z/p\mathbb Z$. Introducimos
$$
 q=\frac{Pr-ns}{p},\qquad Q(d)=qd+V(d\bmod p),\qquad g_j=h_{x_j}+Q(d_j).
$$
Entonces $g_{j+n}=g_j-ns$. Sus gradientes son estacionarios y su velocidad media es
$$
 \bar v=v_P(r)-(q-r)\frac p{P-1}=v_P(r)+\frac{n(s-r)}{P-1}.
 \tag{VelVisible}
$$
En efecto $g_j-h_0-(q-r)d_j=(h_{x_j}+rx_j-h_0)-rj+V(d_j)$ es estacionario e integrable. Al sonar un hueco $g$ no cambia. Al sonar un sitio visible sin hueco inmediato a su izquierda se hace la actualización usual $g_j\gets1+\max(g_j,g_{j-1})$. En un intercambio se hace en cambio
$$
 g_j\gets h_{x_j-1}+Q(d_j-1),
$$
con datos izquierdos, pues la actualización directa ocurrió en la posición que acaba de dejar de ser visible. Los demás índices del período permanecen fijos.

### 51.2. Dos vectores en Palm por intercambio

Sea $a$ un perfil reflejado independiente de período $n$ y pendiente $s$ como en §3.1, $b_l=\max(a_l,a_{l+1})$. La ley empleada en lo que sigue es Palm por **intercambio de exclusión**, con datos anteriores al salto y con índice distinguido $j$,
$$
 \mathbb E_{\rm int}F=\Lambda^{-1}\mathbb E
       \sum_{j=0}^{n-1}{\bf1}_{k_j>0}F(j,h,x,a).
$$
Las alturas y el levantamiento se pueden anclar al evaluar $F$. En los contrastes siguientes toda variación de anclaje agrega la misma constante a los dos vectores.

Se forman $U,W$ con $p$ coordenadas. En cada coordenada se guarda el mayor puntaje asignado a ella y se usa $-\infty$ cuando queda vacía. Las asignaciones son las siguientes, con los destinos tomados módulo $p$.

| Vector | Puntaje | Destino |
|---|---|---|
| Ambos, para $l\ne j$ módulo $n$ | $h_{x_l}+qd_l+b_l$ | $d_l$ |
| $U$ | $h_{x_j-1}+q(d_j-1)+b_j$ | $d_j-1$ |
| $W$ | $1+h_{x_j}+qd_j+b_j$ | $d_j$ |
| $W$ | $1+h_{x_{j-1}}+qd_{j-1}+b_j$ | $d_{j-1}$ |

Los puntajes son independientes de la elección del representante de cada índice por $Pr=ns+pq$. Escribimos $\widehat U=U-\max U$ y análogamente para $W$.

**Proposición.** Sin (CU),
$$
 \boxed{\quad\widehat U\ \stackrel{\rm ley}=\ \widehat W,\qquad
 \mathbb E_{\rm int}[F(U)-F(W)]
   =\frac{v_P(r)-v_n(s)+n(s-r)/(P-1)}{\Lambda}.\quad}
 \tag{GruposMoviles}
$$
Vale para toda función medible con $F(z+\alpha)=F(z)+\alpha$ al sumar una constante real en todas las coordenadas y con $F(\widehat U)$ integrable. Se admiten vacíos.

**Prueba.** Sea $M=\max_{l\bmod n}(g_l+b_l)$. Si sólo evoluciona la parte directa con exclusión, $M-h_0-(q-r)d_0-a_0$ tiene ley constante y primer momento finito. El crecimiento medio de $M$ por unidad es $\bar v$. Si sólo evoluciona la parte reflejada, el crecimiento medio es $v_n(s)$. Como en (Contactos), al sonar $j$ reflejado se obtiene exactamente el valor que daría una marca directa usual en $g_j$, manteniendo fijo $b$. Compensando y restando, se cancelan las marcas visibles sin intercambio. Las de huecos no aportan. En los intercambios el máximo posterior real es $\max(U+V)$ y el virtual $\max(W+V)$. Así, para todo $V$ determinista,
$$
 \mathbb E_{\rm int}\big[\max(U+V)-\max(W+V)\big]
   =(\bar v-v_n(s))/\Lambda.
$$
Es esencial que la ley de los datos anteriores a la marca no dependa de $V$.

La derivada por la derecha al aumentar $V_i$ es acotada por uno para cada máximo y cuenta también los empates. Con $V_i=0$, $V_l=-t_l$ para $l\ne i$, da la misma probabilidad para los eventos
$$
 \{U_i>-\infty,\ U_l-U_i\le t_l\ \forall l\ne i\}
$$
y sus análogos para $W$. Estas funciones de distribución determinan las medidas restringidas a $i$ finito, incluyendo la masa en $-\infty$ por límites decrecientes. Particionando por el primer índice finito en cualquier orden fijo se obtiene la igualdad en ley anunciada. Finalmente $F(U)=\max U+F(\widehat U)$ y se usa $V=0$. Los momentos requeridos para los máximos anclados provienen del control a tamaño fijo de §51.1. $\square$

### 51.3. Reducción del costo a un promedio entre huecos

En particular se puede tomar
$$
 F(z)=\frac1{|I(z)|}\sum_{l\in I(z)}z_l,\qquad I(z)=\{l:z_l>-\infty\}.
$$
La integrabilidad se sigue del rango finito en media para $P$ fijo. Para $p=n$, $r=s$, $n$ diádico y $nr$ entero,
$$
 0\le\mathbb E_{\rm int}[F(U)-F(W)]
   =\frac{2n-1}{n}\,\mathbb E_r\min(p_0,p_n),
 \tag{CostoGrupos}
$$
donde a la derecha se vuelve al muestreo independiente de (Doble). Por §3.2, bajo (CU) una cota superior $C_K/n^2$ del lado izquierdo equivale a (Objetivo) localmente uniforme. Se emplean todos los compactos interiores, ampliando $K$ para redondear $r$ y luego sumando las diferencias diádicas como allí. La reducción es exacta. El control de los rangos a período fijo usado en la prueba no da esta cota.

## 52. Las filas de muchas líneas quedan ordenadas por los mismos relojes

**Resultado parcial sin (CU).** Extendemos (SitioN) y (OrdenN) de [multilíneas](multilineas.md) §§5–6. El orden del límite de muchas líneas se puede leer en un proceso finito que no usa las alturas ni la pendiente. Obtenemos un balance por umbral para los espaciamientos. El número de líneas tenderá a infinito a período fijo.

### 52.1. El balance antes de tomar límites

Sea $P\ge2$ el período. Sobre cada residuo colocamos un rango $R_i$, con los valores $1,\ldots,P$ una vez cada uno. Una marca en $i$ intercambia los rangos vecinos si $R_{i-1}<R_i$. Así $\sigma_i={\bf1}_{R_i\le p}$ sigue la exclusión de §51 para todo $1\le p<P$. Se usa un acoplamiento estacionario invariante por traslación cíclica con el perfil directo $h$ y los niveles de (LinN), todos en los mismos relojes. Se puede construir promediando primero con los gradientes y los rangos y extendiendo esa ley bilateralmente, y luego tomando las pérdidas estacionarias desde el pasado como en (AperN). Cada proyección binaria es uniforme por balance e irreducibilidad. En efecto el grafo no orientado de intercambios vecinos es conexo y los grados de entrada y de salida coinciden, lo que fuerza la conexión fuerte al contraer las clases de comunicación.

Recordamos $X_{\ell,i}=h_i-Q_{\ell,i}$,
$Y_{\ell,i}=X_{\ell,i-1}-X_{\ell,i}$,
$C_{\ell,i}=\max_{a\le\ell}Y_{a,i}^+$, $C_{0,i}=0$,
$q_{\ell,i}=C_{\ell,i}-Y_{\ell,i}$ y
$\lambda_{\ell,i}=C_{\ell,i}-C_{\ell-1,i}$.
En una marca de $i$ se suma $1+C_{\ell,i}$ a $X_{\ell,i}$ y se resta $C_{\ell-1,i}$ a $X_{\ell,i-1}$. Para abreviar escribimos $01,10,11$ para los eventos del par $(\sigma_{i-1},\sigma_i)$ en una arista fija en la ley ordinaria. Se tiene para todo $\ell$
$$
 \boxed{P\,\mathbb E\left[
 C_{\ell,i}{\bf1}_{01}+q_{\ell,i}{\bf1}_{10}
              +\lambda_{\ell,i}{\bf1}_{11}\right]
 =p(v_P(r)-1)-(1+r)\frac{p(P-p)}{P-1}=:B_p .}
 \tag{CorteRango}
$$

**Prueba.** Seguimos $\sum_{i\bmod P}\sigma_i(X_{\ell,i}+ri)$. Menos $p h_0$ tiene ley estacionaria y es integrable por (AperN). Su tasa de ganancia es $p v_P(r)$ antes de restar el ancla. Las ganancias en los tipos $01,10,11$ son respectivamente $1+C_{\ell,i}$, $1+r+q_{\ell,i}$ y $1+\lambda_{\ell,i}$, y no hay ganancia en $00$. Se compensa y se usan $\mathbb P(01)+\mathbb P(11)=p/P$, $\mathbb P(10)=p(P-p)/(P(P-1))$. Esto da la igualdad. En particular $C_{\infty,i}=\sup_\ell C_{\ell,i}$ es integrable sobre $01$ por monotonía, y $\mathbb E[q_{\ell,i}{\bf1}_{10}]$ es uniformemente acotada en $\ell$. Ambos controles son uniformes en $P,p$ en cada compacto de pendientes, usando $B_p/P\le v(r)-1+|1+r|$ por (Clon). $\square$

### 52.2. Orden conjunto con las etiquetas

A $P$ fijo, tomemos un límite conjunto
$$
  (R,Q_\ell/\ell,C_\ell/\ell)\ \Longrightarrow\ (R,W,D)
$$
por (OrdenN), con convergencia de momentos y $D_i=(W_i-W_{i-1})^+$. Entonces
$$
 \boxed{ W_i=W_{(R_i)}\quad\text{simultáneamente para todo }i,}
 \tag{RangosDeLineas}
$$
donde los paréntesis indican estadísticos de orden creciente con multiplicidad.

En efecto $q_{\ell,i}/\ell$ converge conjuntamente a $(W_{i-1}-W_i)^+$, ya que $Y_{\ell,i}=\eta_i+Q_{\ell,i}-Q_{\ell,i-1}$. Por (CorteRango) en cada arista adyacente los valores de $W$ respetan el orden de los dos rangos, usando todos los umbrales. Además la ley conjunta es estacionaria bajo el intercambio simultáneo de los dos pares al ascender los rangos. Para comprobarlo se pasa en la invariancia bajo una marca uniforme, como en (OrdenN), incluyendo $R$ en la prueba. Se puede reemplazar $C_{\ell-1}/\ell$ por $C_\ell/\ell$ con error que tiende a cero en primera norma por (FlujoN). La regla límite intercambia $W$ en sus ascensos y no lo cambia en empates o descensos, lo que por la compatibilidad adyacente equivale a mover $W$ junto con $R$.

Condicionemos ahora en el vector de **valores ligados a cada rango**, que se conserva en todos los intercambios de la ley límite. La ley de la permutación sigue siendo estacionaria bajo la dinámica de rangos. La proyección binaria de cada umbral sigue siendo uniforme y la velocidad media hacia la derecha del rango $a$ vale
$$
 u_a=\frac{a(P-a)-(a-1)(P-a+1)}{P-1}
     =\frac{P+1-2a}{P-1}.
$$
Es la diferencia de los flujos totales a dos umbrales. Para $a<b$ el número medio de intercambios de ese par por unidad es $(u_a-u_b)/P$. En efecto al seguir la diferencia de posiciones de $a$ menos $b$ reducida a $\{1,\ldots,P-1\}$ se resta $P$ al desplazamiento relativo exactamente en cada cruce del par. Para $P=2$ el avance relativo es dos en ese evento y la fórmula sigue siendo válida. Por estacionariedad la tasa es estrictamente positiva. Si los valores ligados a $a,b$ estuvieran invertidos, la compatibilidad adyacente impediría ese cruce. Esto prueba (RangosDeLineas). Para el cálculo en una arista dada usamos además que el condicionamiento preserva la simetría cíclica, pues el vector condicionado es invariante por rotación. Así
$$
 \mathbb P(R_{i-1}=a,R_i=b\mid(W_{(l)})_{l=1}^P)
       =\frac{2(b-a)}{P^2(P-1)},\qquad a<b.
$$

### 52.3. El término que queda en cada umbral

Promediamos (CorteRango) para $1\le\ell\le m$ y hacemos tender $m$ a infinito por la subsucesión elegida en §52.2. Con $s_j=\mathbb E(W_{(j+1)}-W_{(j)})$ resulta
$$
 \boxed{\displaystyle
 B_p=P\mathbb E[C_{\infty,i}{\bf1}_{01}]
 +P\lim_m\frac1m\sum_{\ell=1}^m\mathbb E[q_{\ell,i}{\bf1}_{10}]
 +\frac p{P(P-1)}\sum_{j<p} j(p-j)s_j .}
 \tag{EspaciosPorCorte}
$$
El primer término usa convergencia monótona y Cesàro. En $11$ se telescopa exactamente a $C_{m,i}/m$, con límite $D_i$. Se suma la probabilidad condicional de §52.2 sobre $a\le j<b\le p$, usando $\sum_{a\le j<b\le p}2(b-a)=pj(p-j)$. La existencia del límite central por esa subsucesión se deduce por diferencia. Para $p=P$ se obtiene la misma fórmula con ambos eventos de borde vacíos, que es (EspacN). Para $p=1$ desaparece la suma y queda la versión promediada de (SitioN).

**Límite del método.** El intercambio determina la permutación pertinente para cada pendiente. El término de $q_{\ell,i}$ en $10$ tiende a cero después de dividir por $\ell$, pero en (EspaciosPorCorte) se necesita su promedio sin esa división adicional. El control de primera norma en (CorteRango) no lo identifica. Tampoco se obtiene de (AperN) un error uniforme para comparar dos períodos.

## 53. Un solo lote en el semieje y una fórmula de ocupación

**Avance parcial bajo (CU).** Usamos la frontera de [frontera crítica](frontera_critica.md) §§1–3. Su velocidad de olvido $\beta=c_r=v'(r)$ es la de la característica. En esta sección la pendiente de entrada es $s\le r$. Denotamos por $\nu_s^\beta$ el límite de $\mu_s Q_t^\beta$, donde $\mu_s$ es el equilibrio ordinario restringido a los sitios positivos. Las pendientes se toman en una ampliación compacta interior. Escribimos
$$
 e_i^\beta(s)=s-\mathbb E_{\nu_s^\beta}\eta_i,\qquad
 A_n^\beta(s)=\sum_{i=1}^n e_i^\beta(s).
$$
Por (MediaFrontera), (SaturacionFrontera) y el orden del sufijo de esa nota,
$$
 e_i^\beta(s)\downarrow0,\qquad e_1^\beta(s)=v(s)/\beta,\qquad
 \beta e_{i+1}^\beta(s)=v(s)-\mathbb E_{\nu_s^\beta} f(\eta_i).
$$
El descenso y el paso a cero para $s<r$ siguen por el mismo orden y (ParedRapida). La construcción es en tiempo ordinario.

### 53.1. Experimento de inyección

Sacamos $\eta$ de $\nu_s^\beta$ y descartamos la primera coordenada. En el sufijo resultante iniciamos dos procesos de semieje, el primero sin cambios y el segundo con el lote $b=f(\eta_1)$ sumado en el nuevo sitio uno. El lote y el sufijo pueden estar correlacionados. Los relojes futuros son comunes e independientes de ambos. Sea $L_i(t)$ la diferencia entre el segundo y el primero. La ley del experimento no está sesgada por $b$.

**Proposición.** Se tiene
$$
 \boxed{\begin{aligned}
 e_i^\beta(s)-e_{i+1}^\beta(s)&=\int_0^\infty\mathbb E L_i(t)\,dt,\\
 e_n^\beta(s)&=\int_0^\infty\mathbb E\sum_{i\ge n}L_i(t)\,dt .
 \end{aligned}}
 \tag{OcupacionLote}
$$
En particular la suma de los tiempos de vida de todas las unidades tiene media $v(s)/\beta$, acotada localmente y sin pérdida al llegar a la pendiente crítica.

**Prueba.** Escribimos $\nu=\nu_s^\beta$, $Q_t=Q_t^\beta$, $U$ para el operador que olvida, $\partial_i F=F\circ\Phi_i-F$ para la transferencia usual en $i$, y $L=\sum_{i\ge1}\partial_i+\beta(U-I)$. En cilindros acotados
$$
 L U=U L+\partial_1 U,\qquad
 \frac{d}{dt}\nu U Q_t F=-\nu\partial_1 U Q_t F .
$$
Para la segunda igualdad se usa $\nu L=0$. Para justificarla a todo tiempo se puede desarrollar a ambos lados en series cerca de cero, como en [cono inverso](cono_inverso.md) §1. En efecto la identidad integrada
$$
 \nu U Q_t F=\nu U F-\int_0^t\nu\partial_1 U Q_w F\,dw
$$
vale en un intervalo de longitud fija independiente del largo del cilindro, por la cota factorial de esa nota, válida para $\beta\le1$. Pasa a toda función medible acotada por clase monótona, pues ambos lados son integrales respecto de medidas finitas con signo. Se itera por semigrupo aplicándola a $Q_u F$. El término $+\nu\partial_1 U Q_t F$ es la diferencia de las esperanzas de $F$ en el proceso con lote y en el proceso sin él. Es no negativo para $F$ creciente por orden.

El sufijo $\nu U$ está entre $\nu$ y $\mu_s$ en orden estocástico. Por invariancia de $\nu$ y convergencia de $\mu_s Q_t$ se tiene $\nu U Q_t\to\nu$ en cilindros, con convergencia de las medias por los momentos uniformes. Para $F=\eta_i$ se puede empezar con el recorte a $[-m,m]$ y usar convergencia monótona en las diferencias bajo el acoplamiento, primero en $m$ y luego en el horizonte. Así
$$
 \int_0^\infty\mathbb E L_i(t)\,dt
    =\nu U\eta_i-\nu\eta_i=e_i^\beta(s)-e_{i+1}^\beta(s).
$$
Sumamos por Tonelli. El total de las diferencias sólo se pierde al olvidar unidades en el borde. Se puede seguir cada una según §53.2 y el número de sus avances en cada tiempo finito es finito por la cota de tasa uno. Esto prueba también la afirmación sobre las vidas. $\square$

### 53.2. Orden simultáneo de todas las ocupaciones de cola

Para comparar $s_1\le s_2\le r$ se mantienen la misma $\beta$ y el mismo proceso futuro. Para toda función no negativa creciente $\varphi$ con $\varphi(0)=0$,
$$
 \sum_{i\ge1}\varphi(i)L_i^{s_1}(t)
       \le\sum_{i\ge1}\varphi(i)L_i^{s_2}(t)
 \quad\text{en un acoplamiento, a todo tiempo.}
 \tag{OrdenLote}
$$
En efecto, se toman las dos configuraciones iniciales ordenadas por el límite de las leyes de entrada acopladas. En particular $b_1\le b_2$. Para cada pendiente se construyen todos los procesos con $l=0,\ldots,b$ unidades añadidas. La diferencia entre $l$ y $l-1$ es una única unidad hasta su olvido. Asignamos a esa unidad la posición cero después de morir. En una marca propia avanza si el gradiente del proceso con $l-1$ unidades es no negativo, pues los gradientes son enteros. Para cada $l\le b_1$ ambos procesos de comparación con $l-1$ unidades están ordenados. Si las posiciones coinciden en un sitio positivo, todo avance de la unidad inferior es también avance de la superior. Desde sitios distintos el orden se conserva por el tamaño unitario de los avances y los olvidos comunes. Así se prueba (OrdenLote), sin ninguna independencia entre unidades.

Con $\varphi={\bf1}_{[n,\infty)}$ y usando también el orden directo de las leyes $\nu_s^\beta$ resulta
$$
       0\le e_n^\beta(s_2)-e_n^\beta(s_1)\le s_2-s_1 .
 \tag{LipschitzDeficit}
$$
Este resultado incluye el extremo $s_2=r$. La desigualdad inferior usa el orden de las trayectorias de unidades, pues el orden de las dos leyes iniciales por sí solo da la superior.

### 53.3. Dos experimentos distintos

En [frontera crítica](frontera_critica.md) §4 se usa la diferencia de leyes $\nu U-\nu$, realizable por un par ordenado. La inyección de §53.1 corresponde en cambio a la diferencia $\nu\partial_1 U$. La identidad integrada anterior da a cualquier tiempo $t$
$$
 (\nu U-\nu)Q_t\eta_i=\int_t^\infty \mathbb E L_i(w)\,dw.
$$
Al sumar en $i$ se identifica la masa media superviviente del primer experimento con el **tiempo residual total** del segundo. En particular, para la inyección, si $\tau_l$ es la vida de la unidad $l$,
$$
   \sum_{i\ge1}(\nu U-\nu)Q_t\eta_i
           =\mathbb E\sum_{l=1}^b(\tau_l-t)^+ .
$$
Esta conclusión usa el mismo olvido $\beta$ en el equilibrio y en el semigrupo. La tasa cambiada de (EscapeFrontera) no se puede sustituir directamente en esta identidad.

## 54. La pérdida total con una frontera más rápida

Para $s<r$ cercanos y $\beta=c_r$, $d=\beta-c_s>0$, sea $D_j$ la pérdida de altura en la fila $j$ al suprimir las marcas en la pared y a su izquierda desde el pasado infinito, con pared final en cero y evolución completa en equilibrio a pendiente $s$. Es el límite de (ParedRapida) de [frontera crítica](frontera_critica.md) §2.1. Se tiene $D_j\ge D_{j+1}\ge0$ y
$$
 \mathbb E D_j=\sum_{i>j} e_i^\beta(s),\qquad
 \mathcal W(s,\beta):=\mathbb E D_0=\sum_{i=1}^\infty e_i^\beta(s)
          =\int_0^\infty\mathbb E\sum_{i\ge1} i L_i(t)\,dt .
 \tag{CargaPared}
$$
En efecto las diferencias sucesivas de las pérdidas son las diferencias de los gradientes. Para $d$ fijo (ParedRapida) permite telescopar hasta infinito y (OcupacionLote) da la igualdad final. Es una carga en unidades de altura. El peso $i$ cuenta la distancia a la absorción en la configuración actual.

**Proposición bajo (CU).** Para $2<p\le3$ y $\gamma=(p+1)/(p-1)$ son equivalentes con uniformidad en todo compacto interior
$$
 \boxed{\quad \Delta_b=O_K(b^p)
  \quad\Longleftrightarrow\quad
  \mathcal W(s,\beta)\le C_K d^{\,1-\gamma},\quad
     s<r,\quad 0<d=c_r-c_s\le d_K .\quad}
 \tag{CargaRapida}
$$
En particular para (Objetivo) basta la estimación $d\mathcal W(s,\beta)\le C_K$. No se exige que la pérdida total sea finita en el punto crítico.

### 54.1. De la carga a la distancia

Fijemos $r\in K$ y tomemos $s=r-n^{-1/\gamma}$ en una ampliación interior, para $n$ suficientemente grande. Por (LipschitzDeficit), el descenso de $e_i^\beta(s)$ y (CU),
$$
  e_n^\beta(r)\le r-s+\mathcal W(s,\beta)/n
        \le C_K n^{-1/\gamma}.
$$
Para los demás $n$ se usa $e_1^\beta(r)=v(r)/\beta$. Aplicamos (CriterioFrontera) de [frontera crítica](frontera_critica.md) §3. Recordamos la dirección necesaria. Si falla la potencia, la selección bilateral de [I] (RecBi) con [G] (Pol) produce escalas $R=\sqrt{tH}$ y $H/R^{2/(p+1)}\to\infty$. (SenalFrontera) construye una excursión favorable enteramente en relojes a la izquierda de la pared típica, concatenando puentes de (PunQ) confinados y reconectando por [F] (Pu) en la escala del récord. Por Bessel en traslaciones espaciales separadas, entre dos destinos a distancia $a=O(R)$ queda una covarianza de orden $H$ con la indicadora de esa excursión. El cambio del destino determinista al número de olvidos cuesta $o(H)$ por [F] (EspP) con la potencia previa. El semieje no ve la excursión salvo una excepción exponencial por Chernoff para la pared. Por orden se deduce (NecesarioFrontera), $\sum_{i\le a}e_i^\beta(r)\ge c_*H$, que contradice la cota recién obtenida. Se toma el compacto ampliado para incluir las pendientes del récord y luego otro para el desplazamiento $r-s$. Para $p=3$, la presión cúbica implica (Objetivo) por las dos marginales de [F] (EspP) como en §3.2 y [multilíneas](multilineas.md) §4.

### 54.2. Estimación uniforme en la zona lejana

Para la otra dirección fijamos $\xi=(p+1)/(2p)$, $\alpha=2/(p+1)$, de modo que $\xi/(1-\xi)=\gamma$ y $\alpha\gamma=\gamma-1$. Suponemos la potencia en una ampliación compacta. Para $j\ge C_0 d^{-\gamma}$ entero y cualquier $a>0$ demostraremos
$$
 \mathbb E(D_j-D_{2j})\le
        C_{K,a}\, j^\alpha (j d^\gamma)^{-a}.
 \tag{TramoLejano}
$$
Damos los detalles del control de la pérdida cuando el óptimo ordinario toca la pared. Una cota de la probabilidad de contacto sin control de la magnitud dejaría dependencia en $d$.

Partimos de la construcción conjunta estacionaria de las pérdidas al principio de una losa de duración
$$
      T=3j/d,\qquad B=j/T^\xi
             =3^{-\xi}(j d^\gamma)^{1-\xi}.
$$
Usamos $C_0$ suficientemente grande para que $B\ge1$ y $d_K$ pequeño fijo. Al principio la pared está en cero y al final se observa $x=N_T+j$, con $N$ el conteo independiente de tasa $\beta$. Los campos iniciales de pérdidas y gradientes completos son independientes de los relojes futuros. La pérdida terminal en $x$ tiene la ley de $D_j$ por la construcción desde el pasado. Se puede ver esto primero en una construcción de duración previa finita, trasladando la pared a su posición terminal con los incrementos de Poisson invertidos, y luego pasando al límite. Para evaluar una altura terminal basta casi seguramente un número finito de filas iniciales por el cono de Poisson.

En el primer ensayo se usa la evolución completa real, con pendiente $s$. Para ensayos posteriores usamos los mismos relojes físicos y perfiles auxiliares ordinarios de pendiente
$$
 l=s-D d,\qquad D=1,2,4,\ldots,\quad D d\le\epsilon_0,
$$
independientes de los relojes y con $\epsilon_0$ fijo dentro del margen. Escribimos $D=0$ para el primer ensayo, distinguiendo este parámetro de las pérdidas $D_j$. Se anclan todas las alturas completas en cero al principio. El éxito pide
$$
 \sup_{u\le T}|N_u-\beta u|\le j/8,\qquad
 2j\le i\le C(1+D)j
$$
para el origen $i$ del óptimo hacia $x$ a pendiente $l$, y que el óptimo quede a la derecha estricta de la pared en toda la losa.

Para todo $q$ fijo la probabilidad de fallo por ensayo está acotada por
$$
           C_{K,q}\,[B(1+D)^\xi]^{-q}.
 \tag{EnsayoLejano}
$$
En efecto la excepción del reloj tiene probabilidad menor que cualquier potencia negativa de $T$ por $j\ge T^\xi$ y $\xi>1/2$. Además $(1+D)j\le C T$. Dado el reloj bueno, a edad $u$ la separación del centro característico respecto de la pared es al menos $3j/4+(\beta-c_l)u$, con $\beta-c_l$ entre dos múltiplos positivos de $(1+D)d$. A edad $T$ la contribución de $dT$ sola es $3j$, y la separación superior es $O((1+D)j)$. Usamos en las duraciones $w=2^{-k}T$ hasta la última en $[1,2)$ la tolerancia $\epsilon(j+(1+D)d w)$ con $\epsilon>0$ pequeña fija. La tolerancia relativa a $w^\xi$ es
$$
      \epsilon B\,2^{k\xi}\big(1+3(1+D)2^{-k}\big).
$$
Las potencias negativas de orden $q$ suman a lo sumo el miembro derecho de (EnsayoLejano) separando en $2^k\le1+D$ y el resto. Se usa [G] (TubM) para la potencia supuesta en cada tramo final, como en (CandidatoFrontera) de [frontera crítica](frontera_critica.md) §3.1. Se puede tomar un óptimo extremo que se restringe consistentemente. Las duraciones cubren cada edad con factor dos, usando la última para las edades menores que uno. Así se obtiene (EnsayoLejano).

En el primer éxito con $D=0$ la pérdida es a lo sumo la pérdida inicial $D_{2j}$ por monotonía espacial. En un éxito con $D\ge1$ se suma a ese mayorante un costo no negativo $Z_D$ con
$$
                  \|Z_D\|_2\le C_K (1+D)^2 B^2 T^{1/p}.
 \tag{CostoLejano}
$$
Para comprobarlo, al usar el camino auxiliar en el perfil completo real se obtiene $h^l_x(T)+h^s_i(0)-h^l_i(0)$. Se resta esto de $h^s_x(T)$ y se toma la parte positiva. Al pasar al perfil con supresiones se pierde además $D_i\le D_{2j}$. El término determinista de la resta entre completos es
$$
 T(v(s)-v(l))-(s-l)(x-i),
$$
de módulo $O_K((1+D)^2 d^2 T)$ por (CU) y las posiciones en el éxito. Se tiene $d^2T=9B^2T^{1/p}$. Las desviaciones a lo largo de las dos características tienen segunda norma $O_K(T^{1/p})$ por (ViajeActividad) de [borde de actividad](borde_actividad.md) §3, pues $x$ depende sólo de los olvidos. Para las alturas de entrada centradas, tanto $i$ como las dos anclas características $x-\lfloor c_l T\rfloor,x-\lfloor c_s T\rfloor$ están en una caja de radio $C(1+D)j$ en el éxito. El máximo en esa caja cuesta $O_K(((1+D)j)^\alpha)$ en segunda norma por [F] (EspP) y encadenamiento diádico. Esto es $O_K(((1+D)B)^\alpha T^{1/p})$. La suma de los mayorantes sirve como $Z_D$ definido sin condicionar en los éxitos.

En el primer éxito posterior al inicial se paga (CostoLejano) multiplicado por la raíz de la probabilidad del fallo precedente, usando Cauchy–Schwarz. Sumando en $D$ se obtiene $C_{K,q}B^{2-q/2}T^{1/p}$ para $q$ grande. En ausencia de éxitos usamos el camino vertical desde $x$. El incremento de la altura completa en ese sitio tiene segunda norma $O_K(T)$ por estacionariedad, compensación y la independencia del destino. El fallo final tiene probabilidad menor que cualquier potencia de $T^{-1}$ puesto que $1+D\asymp d^{-1}$ en el último ensayo y $B d^{-\xi}\asymp j^{1-\xi}$, con $j\ge T^\xi$. Para el costo inicial del camino vertical usamos
$$
             D_x\le D_{2j}+\mathbf1_{\{N_T<j\}}D_j .
$$
El término con $D_j$ tiene media $\mathbb P(N_T<j)\mathbb E D_j$ sin exigir además el fallo, por independencia. Esta probabilidad es exponencialmente pequeña en $T$ al fijar $d_K$ suficientemente pequeño. Para absorberla sin introducir una constante dependiente de $d$ escribimos
$$
 \mathbb E D_j\le \mathbb E D_{2j}
       +\epsilon_j\mathbb E D_j+C_{K,q} B^{2-q/2}T^{1/p},
 \qquad 0\le\epsilon_j\le C_K e^{-c_K T}.
$$
Se itera en $j,2j,4j,\ldots$ después de dividir por $1-\epsilon_j$. El producto de los factores inversos es uniformemente acotado, y para cada $d>0$ fijo el término terminal tiende a cero por (ParedRapida). Como $T^{1/p}\le j^\alpha$ y $B=3^{-\xi}(j d^\gamma)^{1-\xi}$, eligiendo primero $a'>\max(a,\alpha)$ y luego $q$ con $(1-\xi)(q/2-2)\ge a'$, la serie de errores es geométrica y se obtiene incluso
$$
       \mathbb E D_j\le C_{K,a} j^\alpha(j d^\gamma)^{-a},
       \qquad j\ge C_0 d^{-\gamma}.
 \tag{ColaPared}
$$
Esto prueba (TramoLejano).

### 54.3. Completar el control y localizar la incógnita

Elegimos $j=\lceil C_0 d^{-\gamma}\rceil$. Por (OrdenLote) y (CriterioFrontera) en la dirección que parte de la presión,
$$
 \mathcal W(s,\beta)
   =\sum_{i=1}^j e_i^\beta(s)+\mathbb E D_j
   \le \sum_{i=1}^j e_i^\beta(r)+C_K j^\alpha
   \le C'_K d^{\,1-\gamma}.
$$
Esto prueba (CargaRapida). Los controles de la zona lejana usaron (TubM) y (ViajeActividad) **a la potencia supuesta**. Aplicados a [G] (Pol) dan sólo la potencia previa. Para el exponente dos se necesita una cota independiente de orden $1/d$ para la carga de (CargaPared).

## 55. Contacto de la frontera con una máscara ordinaria

**Resultado bajo (CU).** Un equilibrio crítico y una máscara independiente de pendiente inferior dan una probabilidad de contacto acotada por el cuadrado de la diferencia de pendientes. Se obtiene además una identidad de leyes para la distancia vertical al máximo. La cota de esa distancia que cerraría (Objetivo) requiere otro paso.

### 55.1. Dos pendientes y un máximo infinito

Sea $\beta=c_r$, $l<s\le r$ en un compacto interior y $F_\beta(x)=v(x)-\beta x$. Sean $g$ el perfil de gradientes $\nu_s^\beta$ de §53, con altura en el borde $g_0$, y $a$ un perfil ordinario independiente reflejado de pendiente $l$. En particular $a_{i+1}-a_i$ tiene media $l$ y su marca en $i$ le suma $k_i^a=1+(a_{i+1}-a_i)^+$. Escribimos
$$
 b_i=\max(a_i,a_{i+1}),\quad
 M_i=\sup_{j\ge i}(g_j+b_j),\quad
 Y_i=M_i-g_i-a_i,\qquad i\ge0.
$$
Sean $S=g_0+b_0-M_1$ y $P=S^+=M_0-M_1$. El contacto cuenta los empates y se denota por $\{S\ge0\}$. Todo se observa en la ley producto ordinaria, sin sesgo por la posición del máximo. Recordemos que $g_i$ tiene gradiente $g_{i-1}-g_i$ de media $s-e_i^\beta(s)$.

Para $s-l>0$ fijo el máximo se alcanza y $Y_0$ tiene todos los momentos. En efecto, para $\alpha=2/(p+1)$ si se dispone de la potencia $p$, se tiene para todo $q<\infty$, $q\ge1$,
$$
 \left\|\max_{0\le j\le m}|g_j-g_0+sj|\right\|_q+
 \left\|\max_{0\le j\le m}|b_j-a_0-lj|\right\|_q
                        \le C_{K,q} m^\alpha,\qquad m\ge1.
 \tag{PerfilesContacto}
$$
Para el segundo máximo basta [F] (EspP) y encadenamiento o el máximo para $a$ hasta $m+1$. Para el primero en $s=r$ es (MomentosFrontera) de [frontera crítica](frontera_critica.md) §7. Para $s<r$, al fijar $s$ la ley $\nu_s^\beta$ domina a $\nu_s^{c_s}$ y está dominada por $\mu_s$. La primera comparación se ve en la construcción hacia atrás desde pared terminal cero, acoplando los dos conteos de olvidos por inclusión. La pared de mayor tasa queda más a la izquierda a toda edad. En el dominio común se parte de los mismos gradientes y cada posible transferencia adicional desde la izquierda sólo los aumenta, preservándose el orden al recortar el sufijo. Se pasa al límite en los prefijos fijados. Así se controla cada uno de los signos del máximo por los dos extremos. Para la existencia y los momentos a separación fija sólo se necesita [G] (Pol), reduciendo la potencia previa si hace falta. Por Markov a orden arbitrario en las coronas diádicas $[m,2m]$ el término $-(s-l)m$ domina con error sumable incluso tras multiplicar por cualquier potencia fija de $m$.

### 55.2. Dos balances exactos

Se cumplen
$$
 \boxed{\mathbb P(S\ge0)+\beta\mathbb E P
             =F_\beta(l)-F_\beta(s)=\int_l^s(\beta-v'(x))\,dx ,}
 \tag{ContactoPared}
$$
$$
 \boxed{(1-\beta)\mathcal L(Y_0)+\beta\mathcal L(Y_1)
                        =\mathcal L((Y_0-k_0^a)^+).}
 \tag{MezclaPared}
$$
Por (CU), cuando $s=r$, la primera suma está entre $\kappa(s-l)^2/2$ y $\Gamma(s-l)^2/2$, con $\kappa,\Gamma$ las cotas de secantes de $v'$ del compacto. Para $s<r$ se añade $(\beta-c_s)(s-l)$ a los dos extremos. El lado izquierdo cuenta una probabilidad y una media de sobrepaso. No se ha separado un minorante del mismo orden para la probabilidad sola.

**Prueba.** Comparemos la evolución de $g$ y la evolución de $a$ separadamente, al ritmo de sus propios relojes. El incremento de $M_0$ en una marca interior directa $i\ge1$ es idéntico al de una marca reflejada en $i$, como en (Contactos) de §3.1. Para $Y_0$ también lo es, pues las anclas no se mueven. Al sonar el sitio reflejado cero, $M_0$ gana $(1+S)^+-S^+={\bf1}_{S\ge0}$ por integralidad, y $Y_0$ se reemplaza por $(Y_0-k_0^a)^+$. En efecto la nueva altura $a'_0=1+b_0$ es también $b'_0$, mientras $M_1$ no cambia. En un olvido directo $g_j$ pasa a $g_{j+1}$. En media, el nuevo $M_0$ vale $\mathbb E M_1-l$ al evaluar el salto con las alturas ancladas en cero. Esto se debe a que $(b_{j+1}-a_1)_{j\ge0}$ tiene la misma ley que $(b_j-a_0)_{j\ge0}$ e independencia respecto de $g$. El incremento medio es por tanto $-l-\mathbb E P$. La ley del nuevo $Y_0$ es la de $Y_1$.

La tasa media de aumento de $M_0$ al evolucionar sólo $g$ es la de $g_0$, igual a $-\beta\mathbb E_{\nu_s^\beta}\eta_1=F_\beta(s)$ por (SaturacionFrontera). Al evolucionar sólo $a$ es $v(l)$. Restando la primera de la segunda se obtiene (ContactoPared). Para la segunda igualdad comparamos la deriva nula de una función acotada de $Y_0$ en cada una de las evoluciones. La cancelación deja, para toda esa clase de funciones $\psi$,
$$
   \beta\,\mathbb E[\psi(Y_1)-\psi(Y_0)]
          =\mathbb E[\psi((Y_0-k_0^a)^+)-\psi(Y_0)].
$$
Esto prueba (MezclaPared).

Para formalizar la comparación en dominio infinito se trunca primero a $0\le j\le m$, conservando $a_{m+1}$ en $b_m$. Las diferencias centradas en las anclas son estacionarias, las funciones cilíndricas admiten compensación y los saltos integrables se justifican por los momentos locales y los de los máximos finitos. Queda una marca extra de $a$ en $m+1$, que puede cambiar el máximo sólo si
$$
       g_m+1+b_{m+1}\ge g_0+a_0 .
$$
La probabilidad es menor que cualquier potencia negativa de $m$ para $l<s$ fijo por (PerfilesContacto). Su incremento está acotado por $k_{m+1}^a$ en el cálculo lineal y el costo para una prueba acotada es a lo sumo dos veces su norma. Desaparece pues al pasar al límite. En el salto de olvido se usan los máximos en $[1,m+1]$, que convergen en primera norma después de anclar. $\square$

La mezcla vale asimismo para el vector de $Y$ de cualquier familia finita de máscaras reflejadas acopladas estacionariamente entre sí **por los mismos relojes**, con pendientes todas menores que $s$, independiente de $g$. En el lado derecho se resta a cada coordenada su propio $k_0^a$ antes de la parte positiva. Basta aplicar la comparación a una función acotada del vector. En particular, en dimensión uno y para cada entero $z\ge0$,
$$
 \beta\{\mathbb P(Y_1\le z)-\mathbb P(Y_0\le z)\}
             =\mathbb P(z<Y_0\le z+k_0^a)
             \ge \mathbb P(Y_0=z+1).
 \tag{NivelPared}
$$
El $k_0^a$ del evento pertenece a la misma realización que $Y_0$.

### 55.3. Talla vertical requerida

A tasa crítica $s=r$, la siguiente cota, localmente uniforme para $\epsilon=s-l>0$ pequeño, es equivalente a la potencia $p$, $2<p\le3$,
$$
          \mathbb E Y_0\le C_K\epsilon^{-2/(p-1)} .
 \tag{AlturaContacto}
$$
En efecto una potencia disponible da (PerfilesContacto). Tomando $m_0=\lceil \epsilon^{-1/(1-\alpha)}\rceil$, hasta $m_0$ el costo es $O(m_0^\alpha)$ y de $m$ a $2m$, para $m=2^j m_0$, la parte positiva tiene esperanza $\le C_q m^\alpha(\epsilon m^{1-\alpha})^{1-q}$. Se suma con $q$ grande. A la inversa basta evaluar en el índice $n$ y usar $b_n\ge a_n$ para obtener
$$
      A_n^{c_s}(s)\le \epsilon n+\mathbb E Y_0 .
$$
Se elige $\epsilon=n^{-(p-1)/(p+1)}$ en un compacto ampliado, de donde $A_n^{c_s}(s)=O_K(n^{2/(p+1)})$. Se aplica (CriterioFrontera) en la dirección detallada en §54.1.

**Estado.** En el extremo la pregunta es si $\epsilon\mathbb E Y_0$ queda acotada. El balance de contacto da una cantidad de orden $\epsilon^2$ cerca del borde y el de mezcla compara dos leyes sucesivas. Ninguno de los dos cálculos por sí solo acota el primer momento en la escala requerida.

## 56. Energía de dos máscaras promediadas y sesgo de contacto

**Reducción bajo (CU).** Usamos la pared crítica, $s=r$, $\beta=c_s$ y la ley ordinaria $\nu=\nu_s^\beta$. Esta vez promediamos en la máscara **antes** de tomar cuadrados. El costo del olvido en esa energía ya es del orden requerido. Quedan un término de contacto en el borde y otro de respuesta en el interior, ambos no negativos.

### 56.1. Deriva a perfil fijo

Escribimos $X=(\eta_i)_{i\ge1}$ para los gradientes del perfil $g$ anclado en el borde, $\eta_i=g_{i-1}-g_i$. Para una máscara independiente de pendiente $l<s$ usamos las variables de §55 con subíndice de pendiente y ponemos
$$
 V_l(X)=\mathbb E_a Y_0(l),\quad
 I_l(X)=\mathbb P_a(S_l\ge0),\quad
 P_l(X)=\mathbb E_a S_l^+,\quad q_l=I_l+\beta P_l .
$$
Aquí $\mathbb E_a$ integra sólo la máscara. La función $F_\beta$ es la de §55. Escribimos $U$ para el olvido y $\partial_i$ para la diferencia en una marca interior directa. Con el generador $L$ de §53,
$$
 \begin{aligned}
 p_i^l(X)&=\partial_i V_l(X)
     =\mathbb E_a[\,g_i+f(\eta_i)+b_i-M_0\,]^+,\quad i\ge1,\\
 \sum_{i\ge1}p_i^l(X)&=v(l)-I_l(X),\\
 (U-I)V_l(X)&=\eta_1-l-P_l(X),\\
 L V_l(X)&=\beta\eta_1+F_\beta(l)-q_l(X).
 \end{aligned}
 \tag{DerivaMascara}
$$
En la primera línea se promedia la parte positiva. Las identidades valen para $\nu$ casi todo $X$.

La primera línea sigue de actualizar $g_i$ sin cambiar el ancla. Para la segunda se evoluciona sólo el perfil reflejado frente a $g$ fijo. Su ganancia media por unidad es $v(l)$, y la marca cero da $I_l$. Es la versión con un extremo de [G] (ConR). Para verificar el paso al límite, se usa el máximo hasta $m$ de §55.2. El término de $m+1$ tiende a cero en primera norma, incluso sumado en $m$. Para los demás, los incrementos con $i\le m$ son no negativos y están dominados por
$$
 f(\eta_i)\mathbf1_{\{g_i+f(\eta_i)+b_i\ge g_0+a_0\}} .
$$
La suma de las medias es finita a separación fija por (PerfilesContacto), los momentos locales y Hölder. Así converge la serie, también después de integrar sólo $a$. Para la tercera línea, el nuevo término en la media es $M_1-g_1-a_1$ en vez de $M_0-g_0-a_0$, por traslación de la máscara. La resta da exactamente la fórmula. La última línea resulta de sumar.

### 56.2. Dos términos con signo conocido

Fijamos $\epsilon>0$ pequeño en el margen de la ampliación y
$$
 l_1=s-2\epsilon,\quad l_2=s-\epsilon,\quad
 Z=V_{l_2}-V_{l_1},\quad
 D=q_{l_1}-q_{l_2},\quad D_P=P_{l_1}-P_{l_2},\quad
 b=F_\beta(l_1)-F_\beta(l_2)\asymp_K\epsilon^2 .
$$
Se tiene $Z,D,D_P\ge0$. Para verlo se acoplan las máscaras por las pendientes ordenadas de [A] con reflexión. Las diferencias $a_j(l_2)-a_j(l_1)$ son no decrecientes en $j$ y nulas en cero al anclar. Las diferencias análogas para $b_j$ están entre las diferencias para $a_j$ y $a_{j+1}$, de modo que también son no decrecientes. Así aumentan los puntajes, pero el del borde aumenta a lo sumo lo que aumentan los de todos sus competidores. Se aplica esto a $Y_0$ y $S$. No se está postulando un signo para $p_i^{l_2}-p_i^{l_1}$.

Por (ContactoPared), $\mathbb E D=b$. La medida $\mathbb P_D$ sobre perfiles con densidad $D/b$ respecto de $\nu$ pesa el cambio de la contribución de contacto. La identidad nueva es
$$
 \boxed{\displaystyle
 b\,\mathbb E Z
   = \mathbb E[D Z]
     +\frac12\mathbb E\sum_{i\ge1}(p_i^{l_2}-p_i^{l_1})^2
     +\frac\beta2\mathbb E(D_P-\epsilon)^2 .}
 \tag{EnergiaPared}
$$

**Prueba.** Por (DerivaMascara), $LZ=-b+D$ y $(U-I)Z=D_P-\epsilon$. Se usa la estacionariedad en $L(Z^2)$ y la identidad del cuadrado en cada salto. Para justificarlo se reemplazan $V_l$ por sus versiones hasta $m$. Son funciones del primer prefijo con todos los momentos, también tras una marca o un olvido, por los momentos locales. La compensación de las marcas que actúan sobre el prefijo da media cero de la deriva del cuadrado. Las funciones y sus traslaciones por $U$ convergen en segunda norma por (PerfilesContacto) y el control en coronas. Para las derivadas interiores, la suma de los mayorantes de §56.1 tiene segunda norma finita por la misma prueba, subiendo el orden en Hölder. Se aplica convergencia dominada al total de las derivadas y al total de los cuadrados. Se pasa por Cauchy–Schwarz en los productos con las funciones. Esto demuestra (EnergiaPared). $\square$

El último término ya satisface para cualquier $\lambda>0$ pequeño
$$
               \mathbb E(D_P-\epsilon)^2\le C_{K,\lambda}\epsilon^{2-\lambda}.
 \tag{CostoOlvido}
$$
En efecto $\beta\mathbb E D_P\le b$ y $D_P$ está acotado en toda norma finita uniformemente en $\epsilon$, ya que $P_{l_1}\le\mathbb E_a(\eta_1+b_0-b_1)^+$. Se interpola entre primera norma y un orden suficientemente alto. Se usa que $\beta$ está separado de cero.

### 56.3. Una separación del problema en dos estimaciones

Para $2<p\le3$ sea $\theta=2/(p-1)$. Son necesarias y conjuntamente suficientes para la potencia $p$ las cotas locales uniformes
$$
 \boxed{\begin{aligned}
 \mathbb E_D Z &\le C_K\epsilon^{-\theta},\\
 \mathbb E\sum_{i\ge1}(p_i^{l_2}-p_i^{l_1})^2
                     &\le C_K\epsilon^{2-\theta}.
 \end{aligned}}
 \tag{DosCostosPared}
$$
La necesidad se sigue de (AlturaContacto), $0\le Z\le V_{l_2}$ y la positividad de los tres términos de (EnergiaPared). Para la suficiencia, (CostoOlvido) con $\lambda<1$ permite deducir $\mathbb E Z\le C_K\epsilon^{-\theta}$. Se suman estas diferencias para $\epsilon,2\epsilon,4\epsilon,\ldots$ hasta que la separación esté entre dos constantes positivas fijadas en la ampliación. En la última separación basta [G] (Pol) y (PerfilesContacto), con constantes uniformes al estar separados. La suma geométrica da (AlturaContacto), que implica la potencia como en §55.3. En el extremo $p=3$ las escalas respectivas son $\epsilon^{-1}$ y $\epsilon$. En la primera prueba se evalúa $Z$ en una máscara promediada, de modo que también se puede usar una máscara independiente de la que define el sesgo, condicionalmente en $X$.

El balance aislado no permite quitar el primer término. En §63 se prueba por una excursión localizada que basta la segunda desigualdad. En particular (DerivaMascara) controla la suma absoluta de las respuestas de cada pendiente por $v(l)$ y de ahí da sólo orden uno para el segundo costo. La primera desigualdad tampoco se deduce de la masa total $b$ del cambio de contacto.

## 57. Primera caída del máximo y una trayectoria frente a la pared

Conservamos los perfiles de §55, $s=r$, $\beta=c_s$, $l=s-\epsilon<s$. En esta sección $N$ es el reloj de los olvidos, Poisson de tasa $\beta$ con $N_0=0$, independiente de los relojes físicos. Usamos la pared en la fila física $N_u$ y aplicamos en el directo $g$ sólo las marcas de las filas estrictamente a su derecha. En los mismos relojes construimos $a$ hacia atrás, por reflexión de la construcción ordinaria de [A] con pendiente $l$, **sin suprimir** ninguna marca. El perfil inicial $g(0)$, de ley $\nu_s^\beta$ en gradientes, es independiente del futuro de los relojes y de $N$. En cada corte determinista la ley de los dos gradientes en coordenadas de la pared es producto, porque el directo consulta el pasado y el reflejado el futuro. En una marca física se evalúa el directo antes y el reflejado después cuando se retira esa marca. No se supone previsibilidad de los contactos en el orden directo.

Definimos con anclas mantenidas a lo largo de la evolución
$$
 B(u)=g_{N_u}(u)+b_{N_u}(u),\qquad
 M(u)=\max_{j\ge N_u}\{g_j(u)+b_j(u)\},\qquad
 X(u)=\max\mathop{\rm argmax}_{j\ge N_u}\{g_j(u)+b_j(u)\}.
$$
Usamos valores posteriores en el sentido del tiempo físico. $X$ es la **posición física** del último maximizador. Sea $J^{\rm m}=X(0)$, posiblemente cero. Es una variable distinta de $J_\delta$.

### 57.1. Registros en el tiempo

**Proposición.** El proceso $M$ es no creciente y
$$
 \boxed{M(u)=\sup_{w\ge u} B(w).}
 \tag{RegistroPared}
$$
Las caídas positivas constituyen un proceso puntual estacionario de intensidad
$$
       \lambda_{\rm caida}=\mathbb P(S\ge0)+\beta\mathbb P(S>0),
       \qquad
       \text{intensidad por masa}=F_\beta(l)-F_\beta(s).
 \tag{IntensidadCaida}
$$
En particular $\lambda_{\rm caida}\le C_K\epsilon^2$. Las dos probabilidades son las ordinarias de §55.

**Prueba.** Sobre cada intervalo $[0,T]$ acotado basta considerar casi seguramente una cantidad finita de candidatos. En efecto las alturas directas en cada fila común son crecientes y las reflejadas decrecientes. Para $j>N_T$ los puntajes se acotan desde arriba por $g_j(T)+b_j(0)$, que tiende a $-\infty$ por las leyes de grandes números espaciales de (PerfilesContacto) en ambos cortes. No se necesita independencia entre esos dos cortes. El candidato en $N_T+1$ está uniformemente acotado desde abajo en la losa por los valores opuestos. Análogamente los candidatos de cualquier conjunto finito tienen trayectorias con un número finito de cambios en el intervalo. La reducción es muestra a muestra.

En una marca interior en $i$ se enfrenta la acción directa hacia adelante a la reflejada hacia atrás. La suma óptima se conserva por la trasposición de §3.1. En las filas a la izquierda de la pared no hay cambio del máximo. Al sonar la fila de la pared, sólo baja en uno el $b$ de esa fila entre los visibles. La caída vale uno si y sólo si el candidato de la pared sigue siendo maximizador, admitiendo empate, con los datos **posteriores**. Se usó integralidad. Al olvidar, se elimina del máximo el término del borde y la pérdida es $S^+$ con los datos anteriores trasladados a la pared. En cualquier caída se tenía $B=M$ inmediatamente antes.

Las tasas indicadas se obtienen por inserción de Poisson. Al insertar una marca en la pared en un tiempo fijo, los datos directos anteriores y los reflejados posteriores conservan su ley producto. Al insertar un olvido no cambian los datos directos anteriores ni el reflejado en filas físicas. Para la masa usamos (ContactoPared). La estacionariedad de las caídas se sigue trasladando el origen temporal y recentrando por la posición de la pared, pues sólo importan los gradientes iniciales y los relojes desde el corte. Se puede tomar la extensión estacionaria bilateral.

Para comprobar que el máximo acaba bajando sin límite, primero $M(T)-B(T)$ es ajustado por §55. En la fila $N_T$ se tiene, en probabilidad,
$$
 g_{N_T}(T)-g_0(0)\le T F_\beta(s)+o_{\mathbb P}(T),\qquad
 b_{N_T}(T)-b_0(0)=-T F_\beta(l)+o_{\mathbb P}(T).
$$
Para la primera desigualdad, comparamos por arriba con la evolución completa de equilibrio de pendiente $s$ desde altura cero, más la máxima diferencia de entradas hasta $N_T$. Todo origen admisible en el semieje está entre cero y $N_T$ y la supresión no puede elevar un premio. La diferencia de las entradas centradas es $o_{\mathbb P}(T)$ por (PerfilesContacto), [F] (EspP) y la ley de grandes números de $N$. En el proceso completo el incremento en el destino es el de una característica más una oscilación inicial en un intervalo de largo $O_{\mathbb P}(T)$, por [I] (TubDos) y [F] (EspP) en la potencia previa de [G] (Pol), usando la independencia del destino. Para la segunda igualdad se aplica la misma comparación en tiempo inverso al reflejado ordinario, usando las oscilaciones de la entrada en $T$ y la diferencia local entre $b$ y $a$. Como $F_\beta(l)-F_\beta(s)>0$, se tiene $M(T)-M(0)\to-\infty$ en probabilidad y por monotonía casi seguramente. Entre cualquier corte y la próxima caída se alcanza el nivel del máximo en el borde, lo que prueba (RegistroPared). $\square$

### 57.2. El olvido contra un camino que no lo consulta

Para datos de la máscara completa definimos una trayectoria $x_j$ desde la posición $j$ en tiempo cero. En una marca de $i$ a tiempo $u$ sólo puede avanzar desde $i-1$ a $i$, y lo hace si
$$
                   1+b_i(u)\ge b_{i-1}(u)
 \tag{DesempateMascara}
$$
en los datos posteriores a la marca. En cualquier otro caso se queda. Desde $i$ se queda y cobra la marca. Esta es la elección del sitio de mayor índice que preserva el premio de $b$ al pasar una marca hacia adelante. En efecto la regla para los valores anteriores es
$$
     b_i(u-)=1+b_i(u),\qquad
     b_{i-1}(u-)=\max(b_{i-1}(u),1+b_i(u)).
$$
Las trayectorias están ordenadas en $j$, puesto que sus mapas a cada marca son no decrecientes. No hay explosión por la cota del camino que avanza en toda ocasión desde el mismo sitio determinista. La construcción simultánea para todos los sitios enteros permite usar $j=J^{\rm m}$ sin atribuirle independencia de la máscara.

Sea $\mathcal T$ el primer tiempo positivo con $M(u)<M(0)$. Hasta esa caída la posición del último maximizador es $x_{J^{\rm m}}$. Más precisamente, si $x=x_{J^{\rm m}}$,
$$
 \boxed{\displaystyle
 \mathcal T=\inf\{u>0:\ N_u>x(u)\ \text{o bien hay marca física en }
                N_{u-}=x(u-)\text{ en }u\}.}
 \tag{PrimerCortePared}
$$
La trayectoria $x$ completa es independiente de los olvidos futuros.

Para probarlo, en cada marca interior los maximizadores posteriores son exactamente los destinos óptimos de los maximizadores anteriores bajo la regla de trasposición. En efecto el valor de cada par origen-destino se maximiza primero en el destino si se actualiza $b$ hacia atrás y primero en el origen si se actualiza $g$ hacia adelante. Tomando el mayor destino posible en cada origen, su monotonía da (DesempateMascara) para el último maximizador. Al eliminar un sitio que no es el último maximizador éste no cambia. Si es el último, es el único y hay caída. Lo mismo ocurre al bajar en uno el puntaje del sitio inicial de la lista. Esto prueba (PrimerCortePared), incluyendo los empates y la segunda causa de caída, que no se detectaría mirando sólo si el olvido sobrepasa la trayectoria. La independencia resulta de que el sitio de salida y las marcas de la máscara sólo usan $g(0)$ y los relojes físicos futuros.

### 57.3. Control direccional para un origen determinista

En un horizonte $T$ la trayectoria $x_j$ coincide, con una diferencia a lo sumo uno en posición en todo el tramo, con un óptimo del reflejado $a$ que en sentido físico parte de $j$ o $j+1$ en cero y se dirige al futuro. Para verlo, listemos las marcas que cobra $x_j$. La primera está en $j$ o $j+1$ y las siguientes están en la misma fila que la precedente o una más a la derecha. En cada cobro se elige para la continuación en $a$ la fila del cobro siguiente y en el último una de las dos que realiza $b$ en $T$. Antes del primer cobro se elige su fila. Si no hay cobros, se elige una fila que realiza $b_j(T)$. Esta lista da el valor $b_j(0)$ por trasposición. Si se hubiera omitido una marca de permanencia en la fila elegida para $a$, cobrarla daría un valor estrictamente mayor que $b_j(0)$ desde una de las dos filas permitidas, imposible. Así es un óptimo de $a$ con su regla de cobro obligatorio. En los intervalos entre cobros la posición de $a$ está a lo sumo una fila a la derecha de $x_j$.

Por tanto, en el régimen de una potencia disponible $p$, con $\xi=(p+1)/(2p)$,
$$
 \mathbb P\left(\sup_{0\le u\le T}|x_j(u)-j-c_l u|>1+D T^\xi\right)
               \le C_{K,q} D^{-q},\qquad D\ge1,\ T\ge1,
 \tag{TuboMascara}
$$
por [G] (TubM) para ambos destinos deterministas de la evolución reflejada. En la selección de fallo de [I] (RecBi) vale el análogo con $R_T$ de (EscBi) en lugar de $T^\xi$, por (TubBi) dentro de su ventana. Los cambios entre los lados de una marca se pueden incluir en la tolerancia constante. En ambos casos con $j$ aleatorio se usará el orden con trayectorias de orígenes deterministas, sin condicionar en $j$.

## 58. Dos criterios por el último maximizador y por el tiempo hasta perderlo

Para $2<p\le3$ ponemos
$$
 \gamma=\frac{p+1}{p-1},\qquad \chi=\frac{2p}{p-1}=\gamma+1,\qquad
 \xi=\frac{\gamma}{\chi},\qquad \alpha=\frac{2}{p+1}.
$$
La velocidad de la pared es $\beta=c_s$ y la pendiente reflejada $l=s-\epsilon$. Además de $J^{\rm m}$ de §57, definimos $J^{\rm ord}$ cambiando el perfil inicial $g$ por un equilibrio ordinario de pendiente $s$ independiente de la máscara, y tomando igualmente el último maximizador en $j\ge0$.

**Teorema condicional a (CU).** Son equivalentes la potencia de presión $p$ y cada una de las tres condiciones siguientes, siempre en todo compacto interior $K$,
$$
 \begin{aligned}
 &\lim_{A\to\infty}\limsup_{\epsilon\downarrow0}\sup_{s\in K}
       \mathbb P(J^{\rm ord}>A\epsilon^{-\gamma})=0,\\
 &\lim_{A\to\infty}\limsup_{\epsilon\downarrow0}\sup_{s\in K}
       \mathbb P(J^{\rm m}>A\epsilon^{-\gamma})=0,\\
 &\lim_{A\to\infty}\limsup_{\epsilon\downarrow0}\sup_{s\in K}
       \mathbb P(\mathcal T>A\epsilon^{-\chi})=0 .
 \end{aligned}
 \tag{DuracionContacto}
$$
En la dirección que parte de la potencia se obtienen colas menores que toda potencia inversa de $A$ en estas escalas. Por tanto son también equivalentes las correspondientes cotas sobre las medias o sobre cualquier momento positivo fijo de las variables reescaladas. La tercera condición es para origen temporal ordinario. En particular para (Objetivo) el tiempo aquí se mide en $\epsilon^{-3}$, pues el evento observado es una caída del máximo en una pared característica. El tiempo entre transmisiones de §2 conserva su escala buscada $\delta^{-2}$.

### 58.1. Suficiencia de la presión

En el acoplamiento ordenado de los gradientes $\nu_s^{c_s}\le\mu_s$ y con máscara común,
$J^{\rm ord}\le J^{\rm m}$, porque el puntaje en el perfil de pared supera al ordinario en una cantidad no decreciente con el índice y ambos perfiles se anclan en cero. Por (PerfilesContacto) si gana un sitio en $[m,2m]$, una oscilación de norma $q$ a lo sumo $C_q m^\alpha$ ha compensado $\epsilon m$. Sumando desde $m=\lfloor A\epsilon^{-\gamma}\rfloor$ por duplicaciones se obtiene la cota de cola indicada para las dos primeras variables, ya que $\gamma(1-\alpha)=1$.

Sea $T=A\epsilon^{-\chi}$, $A$ grande. Tomemos $j=\lfloor\kappa\epsilon T/4\rfloor$ con $\kappa$ del compacto ampliado en (CU). En $\{J^{\rm m}\le j,\ \mathcal T>T\}$ se cumple $N_T\le x_j(T)$ por (PrimerCortePared) y el orden. Pero $\beta-c_l\ge\kappa\epsilon$. Por (TuboMascara) y Chernoff esta probabilidad es menor que toda potencia inversa de $A$, pues $\epsilon T/T^\xi=A^{1-\xi}$ y $\epsilon^2 T\ge A$ para $\epsilon\le1$. La cola de $J^{\rm m}$ a umbral $j$ tiene el mismo control. Esta argumentación evita aplicar el tubo a una trayectoria elegida según la máscara.

### 58.2. El fallo ya separa el ganador ordinario

Supongamos que falla la potencia, seleccionamos el récord bilateral como en §54.1 y denotamos por $s$ su pendiente. Escribimos $H=1/b$, $R=\sqrt{tH}$, $d=H/R=R/t$. Se tiene
$$
            d^\gamma R\to\infty,\qquad
            d^\chi t=d^\gamma R,\qquad d\to0,
$$
pues $H/R^\alpha\to\infty$. Tomaremos $\epsilon=\lambda d$ con $\lambda>0$ pequeño fijo. Se incluyen desde el comienzo en compactos interiores las pendientes seleccionadas y sus desplazamientos. (EspBi) y (TubBi) se usan en la ventana de [I] §7.1. El desplazamiento $\lambda d$ cabe en ella, pues $d=O(t^{-1/4})$ por (EscBi), y todas las duraciones principales serán fracciones fijas de $t$.

Por (SenalFrontera) y el argumento de Bessel de [frontera crítica](frontera_critica.md) §3.3 hay un entero $m\in[\lceil R\rceil,C_*\lceil R\rceil]$ en que la suma ordinaria centrada de gradientes $S_m^{\rm ord}$ satisface
$$
       \mathbb E (S_m^{\rm ord})^+\ge b_* H/2 .
$$
Se usa aquí la covarianza anterior al cambio del destino al número de olvidos. El perfil en ese corte tiene ley ordinaria. La media cero da el mismo minorante para la parte negativa. Para el directo ordinario $h$ en el máximo y el reflejado independiente, sea
$$
       Z_m=h_m-h_0+a_m-a_0+\epsilon m .
$$
Por Jensen condicional en $h$, $\mathbb E Z_m^+\ge b_*H/2$. Además $\|Z_m\|_2\le C H$ por (EspBi) concatenando un número fijo de ventanas de tamaño $R$, en las dos pendientes. Cauchy–Schwarz da $\mathbb P(Z_m\ge b_*H/4)\ge\pi_*>0$ uniformemente. Fijamos $\lambda$ para que $\epsilon m\le b_*H/16$.

Para $u=\tau t$ con $\tau>0$ pequeño fijo, (EspBi) en ambas pendientes da
$$
 \left\|\max_{0\le i\le\lfloor R_u/2\rfloor}
      (h_i-h_0+b_i-a_0)^+\right\|_2\le C B_u+C
                            \le C\tau^{1/3}H+C .
$$
En el máximo se incluye el vecino de $a$ y se descarta la pendiente neta negativa. Las constantes son independientes de $\tau$ para el récord suficientemente avanzado según $\tau$. Fijamos $\tau$ de modo que la probabilidad de superar $b_* H/8$ sea menor que $\pi_*/2$. Como $R_u\ge\tau^{3/4}R$, para algún $\zeta>0$ fijo se concluye
$$
       \mathbb P(J^{\rm m}\ge\zeta R)
           \ \ge\ \mathbb P(J^{\rm ord}\ge\zeta R)
           \ \ge\ \pi_*/2 .
 \tag{GanadorLejano}
$$
Esto contradice cualquiera de las dos primeras condiciones por $\epsilon^\gamma R\to\infty$. En particular la necesidad del control del ganador ordinario no usa momentos críticos del semieje.

### 58.3. Una caída tardía en el fallo

Fijamos $j=\lfloor\zeta R/2\rfloor$. En $[0,T]$, $T=\tau' t$, la trayectoria $x_j$ permanece por encima de $j+c_l u-1-D R_T$ salvo una probabilidad menor que $\pi_*/8$ por (TuboMascara) en el récord. Se escoge $D$ grande antes de fijar $\tau'$. Por (CU) y (EscBi) se puede pedir
$$
        (\beta-c_l)T+1+D R_T
             \le \Gamma\lambda\tau' R+1+D(\tau')^{2/3}R
             \le \zeta R/4 .
$$
El error de la pared respecto de $\beta u$ es a lo sumo $\zeta R/10$ en el tramo salvo probabilidad que tiende a cero por $R^2/T=H/\tau'\to\infty$. Por tanto en el evento de (GanadorLejano), fuera de los dos errores, $x_{J^{\rm m}}\ge x_j$ queda estrictamente por encima de la pared durante todo el tramo, incluyendo los lados de los saltos. No ocurre ninguna de las dos causas de (PrimerCortePared). Así
$$
             \mathbb P(\mathcal T>\tau' t)\ge\pi_*/4
$$
eventualmente. Como $\epsilon^\chi t\to\infty$ se contradice la tercera condición. En las tres contradicciones primero se fijan los parámetros auxiliares, luego cualquier $A$ fijo y se avanza en el récord. Por último se deja $A\to\infty$. Concluida la equivalencia, para $p=3$ se vuelve a (Objetivo) por [F] (EspP) en las dos marginales como en §54.1.

### 58.4. Intervalos de Palm entre caídas

Sea $G_{\rm caida}$ el tiempo hasta el siguiente evento en Palm **por caídas positivas**, sin ponderar por el número de unidades perdidas. (RegistroPared) da infinitas caídas futuras casi seguramente y por estacionariedad también pasadas. El transporte de longitud entre épocas de §2 da
$$
 \mathbb P(\mathcal T>T)=\lambda_{\rm caida}
       \mathbb E^*_{\rm caida}(G_{\rm caida}-T)^+,\quad
 \lambda_{\rm caida}\mathbb E^*_{\rm caida}G_{\rm caida}=1,\quad
 2\mathbb E\mathcal T=\lambda_{\rm caida}
                       \mathbb E^*_{\rm caida}G_{\rm caida}^2.
$$
Basta así acotar el cociente del segundo al primer momento por $C_K\epsilon^{-3}$. (IntensidadCaida) y (CU) controlan la masa por unidad de tiempo al orden $\epsilon^2$. Esta información no da la cota requerida para el segundo momento.

## 59. Dos máximos separados por la eliminación de un candidato

Mantenemos la ley producto de §57 en un corte fijo y ponemos
$$
 I_1=\max\mathop{\rm argmax}_{i\ge1}(g_i+b_i),\qquad
 C(n,\epsilon)=\mathbb P(S\ge0,\ I_1\ge n),\quad n\ge1 .
$$
Se pide que gane el borde, admitiendo empates, y que al retirarlo quede un ganador lejano. Se usa el último ganador entre los restantes.

**Teorema bajo (CU).** Para $2<p\le3$, con $\xi=(p+1)/(2p)$, la potencia $p$ es equivalente a
$$
 \boxed{\displaystyle
   C(n,\epsilon)\le C_K n^{-1/\xi}\qquad
   (n\ge1,\ s\in K,\ 0<\epsilon\le\epsilon_K).}
 \tag{SegundoGanador}
$$
El extremo pide $n^{-3/2}$, uniformemente en la inclinación de la máscara $l=s-\epsilon$. En esta sección probamos la dirección que parte de la potencia. En §§60–61 se prueba la inversa. Se trata de una reducción. En particular no se da por demostrada la cota con exponente $3/2$.

### 59.1. Saltos físicos del ganador

En la construcción de §57, llamamos $L_n$ a la intensidad de caídas en las que el último ganador salta al menos $n$ sitios a la derecha, en posición **física**. Por inserción de una marca se tiene
$$
 L_n=\mathbb P(S=0,\ I_1\ge n)
                 +\beta\,\mathbb P(S>0,\ I_1\ge n),
 \qquad \beta C(n,\epsilon)\le L_n\le C(n,\epsilon).
 \tag{SaltoGanador}
$$
En una caída en marca física, antes de la marca el ganador era único en la pared y los datos de la fórmula son los posteriores, porque sólo baja el puntaje de la pared en una unidad. El ganador se mueve si queda empate y va entonces a $I_1$. En el olvido se usan los datos anteriores, se exige victoria estricta y se retira el primer candidato. No se resta uno a la distancia en este caso. Salvo las caídas, el último ganador sigue la trayectoria de (DesempateMascara), y en toda caída su posición física no decrece.

### 59.2. Dos saltos en un mismo intervalo

Escribimos $K_n(w)$ para el número de estos saltos en un intervalo determinista de largo $w$, renumerado con pared inicial en cero. Fijamos $n$ grande y
$$
 T_n=a\min(n^{1/\xi},n/\epsilon)
$$
con $a>0$ pequeño fijo. Para $1\le w\le T_n$, consideremos la trayectoria libre de la máscara desde $j=\lfloor n/2\rfloor$ al comienzo de ese intervalo. Si en todo el intervalo se tiene
$$
                n/4\le x_j(u)-N_u\le 3n/4 ,
$$
incluidos los lados de las marcas, el primer salto contado deja al ganador a su derecha, pues aun tras el olvido su distancia a la pared es al menos $n-1$. Desde entonces no puede quedar por debajo del testigo, por orden de las trayectorias y de los saltos en caídas. Por tanto no puede haber un segundo salto contado. No fue necesario iniciar ninguna trayectoria nueva en el instante del primer salto.

La deriva relativa en el intervalo es a lo sumo $\Gamma\epsilon w\le\Gamma a n$. Por (TuboMascara) y la cota maximal del Poisson centrado obtenemos a todo orden $q$ grande
$$
      \mathbb P(K_n(w)\ge2)\le C_{K,q}(w^\xi/n)^q .
 \tag{DosSaltos}
$$
Para el Poisson basta Doob en orden $q\ge2$ y los momentos $O_q(w^{q/2})$ a partir de duración uno. A $w<1$, dos saltos exigen al menos $n$ olvidos entre el instante anterior al primero y el anterior al segundo, pues el ganador nunca retrocede en filas físicas. Entonces la probabilidad es $\le C_{K,q} w^2 n^{-q}$ por la cola de Poisson, para $n$ grande.

En el intervalo completo escribimos el conteo como la indicadora de presencia más la suma, sobre todos sus subintervalos diádicos, de la indicadora de presencia en ambas mitades. Esto es exacto pues hay un número finito de eventos distintos. La presencia en cualquier intervalo exige además, cuando el testigo anterior se queda en su banda, que el ganador al final esté al menos a $n/4$ del borde. Por estacionariedad y (DosSaltos) resulta
$$
 T_n L_n\le
   \mathbb P(J^{\rm m}\ge n/4)
   + C_{K,q}(T_n^\xi/n)^q+C_{K,q} T_n n^{-q}.
 \tag{CuentaSaltos}
$$
En efecto hasta largo uno la suma de $2^k$ veces la cota a largo $2^{-k} T_n$ cuesta un múltiplo del término a $T_n$, para $q\xi>1$. A partir de allí se usa la estimación cuadrática en el largo. Se tomó $n$ suficientemente grande para que $T_n\ge1$.

Si $\epsilon n^{1/\gamma}\le1$ basta acotar el primer término por uno. Si $y=\epsilon n^{1/\gamma}>1$, entonces $T_n=a n^{1/\xi}/y$ y $T_n^\xi/n=a^\xi y^{-\xi}$. Por §58.1 la cola del ganador es $O_q(y^{-q})$ pues $n\epsilon^\gamma=y^\gamma$. Se obtiene en particular
$$
         L_n\le C_{K,m}n^{-1/\xi}(1+\epsilon n^{1/\gamma})^{-m}
 \tag{SaltosConDeriva}
$$
para cada $m$ fijo, subiendo $q$ también para el último término. Los $n$ acotados se cubren con $L_1\le1+\beta$. Esto prueba (SegundoGanador) desde la potencia.

### 59.3. Una consecuencia de la cota disponible

Se pueden combinar (SaltosConDeriva) e (IntensidadCaida) con una potencia **ya disponible**. Por Tonelli, el desplazamiento medio por unidad de tiempo debido a las caídas es $\sum_{n\ge1} L_n$. Se tiene
$$
       \sum_{n\ge1}L_n\le C_K\epsilon^{2(1-\xi)},\qquad
       \sum_{n\ge1}(2n-1)L_n\le C_K\epsilon^{1-\gamma}.
 \tag{DesplazamientosCaida}
$$
En la primera se suma el mínimo de $C\epsilon^2$ y $C n^{-1/\xi}$, separando en $n=\epsilon^{-2\xi}$. En la segunda se suma (SaltosConDeriva) hasta y después de $\epsilon^{-\gamma}$, con $m$ grande y usando $1/\xi=1+1/\gamma$. La segunda suma mide la intensidad de los cuadrados de saltos. La velocidad media debida a los avances ordinarios del último ganador es $\beta-\sum_{n\ge1}L_n$ por estacionariedad de $X-N$ y finitud de su media a separación fija. Es una estimación sobre el camino seleccionado, sin sustituirlo por una trayectoria desde un origen independiente.

## 60. Un máximo alto de la máscara a distancia prescrita

En §§60–61 suponemos un fallo de potencia y usamos el récord de §58.2 con pendiente $s$, velocidad $c=c_s$, escalas $H,R,t,d=R/t$ y exponentes de [I] (EscBi). El símbolo $H$ sin índices denota la escala de altura y $H_{u,w}(i,j)$ el premio de un puente directo. Todos los grandes factores auxiliares se fijan antes de avanzar en la sucesión. Las constantes de las estimaciones del récord no dependen de esos factores, salvo donde se indique. Nos interesa forzar que el ganador final de §57 esté tan lejos que toda su trayectoria directa reciente haya quedado a la derecha de la pared.

Por (PuenteAlto) y su confinamiento en [multilíneas](multilineas.md) §24.3, hay constantes $\tau,z,\pi,D>0$ y desplazamiento entero $m$ con
$$
 |m-c\tau t|\le D R,\qquad
 \mathbb P\{\text{existe camino en la banda con premio }
          \ge \tau t v(s)-s m+zH\}\ge\pi ,
 \tag{PremioEnBanda}
$$
desde un punto fijo a desplazamiento $m$ en tiempo $\tau t$. Se usa una banda de radio $DR$ respecto del segmento entre los extremos. Puede reducirse $\pi$ para que esté en $(0,1)$. El evento es creciente en las marcas de la banda y sólo usa éstas. En la prueba se permiten listas de cobros, añadiendo siempre los de permanencia omitidos.

### 60.1. Enunciado del ensayo para el futuro

Tomamos un entero $L$ grande y escribimos
$$
   A=L^{5/4},\qquad \epsilon=L^{-1/3}d,\qquad
   l=s-\epsilon,\qquad V=L\tau t,\qquad y=\lceil 3AR\rceil .
$$
Observamos una máscara $b$ en tiempo cero, construida hacia atrás desde el perfil reflejado ordinario $a(V)$ de pendiente $l$. Usamos sólo relojes de $[0,V]$ y esa entrada independiente. El origen espacial cero se puede trasladar determinísticamente. Escribimos
$$
 q_*=\lfloor c_l V\rfloor,\qquad
 \mathcal A=a_{q_*}(V)-l q_*+Vv(l),\qquad
 U_i=b_i(0)-\mathcal A-li .
$$
Fijamos $\delta_*=z/32$. Existe $C_*>0$ independiente de $L$ tal que para cualquier $w\in[-AR,0]\cap\mathbb Z$ fijado de antemano, simultáneamente
$$
 \begin{aligned}
 U_y&\ge (z/2)LH,\qquad
           \max_{0\le i\le AR}U_i\le 2\delta_*LH,\\
 U_i&\le C_*LH+(\epsilon/8)i\quad(i\ge0),\qquad
 U_w\ge-3\delta_* LH
 \end{aligned}
 \tag{MascaraLejana}
$$
con probabilidad al menos $\pi^L/2$, para $L$ suficientemente grande y después para el récord suficientemente avanzado. La cota de probabilidad es uniforme en $w$ y no pide los sucesos para todos los $w$ a la vez.

### 60.2. Máximos lineales con origen fijo

Usamos el máximo de premio inclinado con extremo final libre
$$
 W^\to_{u,w}(i;\sigma)=
     \max_j\{H_{u,w}(i,j)+\sigma(j-i)\}.
$$
La transposición de §57.2 da para todo perfil reflejado
$$
 b_i(u)=\max_j\{H_{u,w}(i,j)+b_j(w)\}.
 \tag{TranspuestaLibre}
$$
En efecto, hacia atrás una marca en $j$ lleva $b_j$ a $1+b_j$ y $b_{j-1}$ a $\max(b_{j-1},1+b_j)$, exactamente las dos filas de la operación traspuesta. Basta el cono desde $i$ en la losa, finito casi seguramente. Para la entrada lineal $a_j(w)=\sigma j$ se tiene $b_j(w)=\sigma j+\sigma^+$. Por tanto $W^\to_{u,w}(i;\sigma)$ se acota por el máximo de dos crecimientos corregidos de rectas en la evolución reflejada, en $i,i+1$. No se invierte una semilla ignorando su primera marca.

Para $w-u=V$ o $2V$, $|I|\le\lceil R\rceil$ en un intervalo entero y $|\sigma-s|\le C_L d$ se sigue
$$
 \mathbb P\{\max_{i\in I} W^\to_{u,w}(i;\sigma)>
                   (w-u)v(\sigma)+xH\}
               \le C\exp(C_1 L-x),\qquad x\ge0.
 \tag{LibreExponencial}
$$
Aquí $v(\sigma)$ designa la velocidad. Para ver el exponente a escala $H$, en cada recta reflejada se elige el destino en la ventana que maximiza la altura corregida y se prolonga en la dirección de evolución de esa recta, con relojes nuevos durante $t$, hasta un destino determinista a desplazamiento característico desde el centro de la ventana. Por [I] (PuBi) y acceso con probabilidad tendiente a uno, el premio inclinado adicional es $\ge t v(\sigma)-C H$ con probabilidad condicional $\ge1/2$. En el extremo fijo aplicamos Chernoff a $b=1/H$, con [A] (Sand) y $t\Delta_b(\sigma)\le2$ por (RecBi) en su ventana. Es la prueba de (VenN) de [multilíneas](multilineas.md) §3 con el parámetro de presión a la escala $t$. El margen de pendientes admite cualquier $C_L$ fijo al avanzar en el récord.

### 60.3. La entrada, la banda y los dos extremos inferiores

Con probabilidad que tiende a uno al crecer $L$ después del límite inferior en el récord,
$$
 \big|b_q(V)-a_{q_*}(V)-l(q-q_*)\big|
           \le\delta_*LH+\frac{\epsilon}{32}|q-q_*|
                        \quad\text{para todo }q\in\mathbb Z.
 \tag{EntradaLejana}
$$
En efecto (EspBi) implica para radios $m'R$ con $m'\ge1$ una norma $q'$ del máximo centrado a lo sumo $C_{q'} (m')^{2/3}H$, eligiendo duración $u$ con $R_u$ igual al radio ampliado por el vecino y usando (EscBi). En las coronas diádicas se compara con $(\delta_* L+c_0 L^{-1/3}m')H$. El cociente es $O(L^{-1/9})$ en su máximo y decrece geométricamente en ambos sentidos desde $m'\asymp L^{4/3}$. En el intervalo central se usa el término constante. El costo local de pasar de $a$ a $b$ queda absorbido. Se puede pedir también la misma estimación para $a_q(V)$. El ancla de $a(V)$ se cancela en cada $U_i$, por lo que basta la independencia de los gradientes terminales respecto de los relojes de la losa.

Desde $y$ concatenamos $L$ ensayos de (PremioEnBanda) en los relojes físicos futuros. La intersección $E$ tiene probabilidad $\ge\pi^L$ y es independiente de la entrada. Usa sólo la región a derecha estricta de $2AR+cu$ en el tiempo $u$ e incluso a distancia al menos $AR/2$ de esa recta, para $L$ grande, porque $LDR=o(AR)$. El camino termina en $y+Lm$ y su premio inclinado en $l$ supera $Vv(l)$ en al menos
$$
             z LH-C(L\epsilon R+V\epsilon^2)
                         = z LH-o_L(LH)
$$
por (CU) y $|Lm-cV|\le LDR$. En las comparaciones con $o_L$ el cociente indicado tiende a cero al crecer $L$, para índices suficientemente grandes según $L$. En (EntradaLejana) el error lineal en ese extremo es $O(\epsilon AR)=O(L^{11/12}H)$. Por (TranspuestaLibre) se obtiene la cota inferior para $U_y$.

En $w$ usamos el puente a desplazamiento $\lfloor c_l V\rfloor$. Su pérdida positiva a pendiente $l$ es a lo sumo $\delta_*LH$ con probabilidad que tiende a uno por (PuBi), $B_V\le C L^{1/2}H$ y la probabilidad de acceso. Esta probabilidad no disminuye al condicionar en $E$. Basta la asociación de dos eventos crecientes de Poisson, aquí verificable restringiendo a las cajas finitas de los dos ensayos, aproximando cada reloj por la ocupación de celdas temporales independientes, aplicando la desigualdad de asociación para Bernoulli por inducción y eliminando la malla. Casi seguramente se conservan los órdenes, las restricciones de banda y las listas de cobros desde una malla suficientemente fina. Con la entrada buena se obtiene la cota en $w$, uniformemente en su elección.

### 60.4. Cotas superiores y exclusión de los caminos que llegan desde cerca

Pongamos $\sigma_\pm=l\pm\epsilon/32$. En (EntradaLejana) para cualquier camino desde $i$ a $q$ con premio $H_{\rm cam}$ la contribución a $U_i$ se acota por
$$
 \max_{\sigma=\sigma_\pm}
 \{ H_{\rm cam}+\sigma(q-i)-Vv(\sigma)\}
       +\delta_*LH+\epsilon |i|/32+C(V\epsilon^2+\epsilon).
 \tag{DosRectasFuturas}
$$
Se expandió $v$ en $l$ con el redondeo de $q_*$. Por (LibreExponencial) en ventanas de longitud $\lceil R\rceil$ para $i\ge0$, con umbrales $C_2 L+ c_1\epsilon i/H$ y $c_1$ pequeño, el error de la cota superior global para $C_*$ suficientemente grande es
$$
              \le C(1+L^{1/3})\exp(C_1 L-C_2 L)
                        =o_L(\pi^L).
$$
Aquí se estima la intersección del fallo con (EntradaLejana), absorbiendo el costo de una ventana adicional. Se elige $C_2>C_1+|\log\pi|+1$. El resultado sobrevive al condicionamiento.

En la zona $0\le i\le AR$, primero miramos todos los caminos que permanecen estrictamente a la izquierda de la recta $2AR+cu$. Las contribuciones de esos caminos a los máximos sólo usan relojes ajenos a $E$ y la entrada, también ajena. Sin condicionar, el máximo sobre todos los caminos y esos $i$ es $\le 2\delta_* LH$ salvo una probabilidad que tiende a cero. En efecto $a_0(0)-\mathcal A$ tiene norma de orden dos $O(B_V+1)$ por (CarBi), y la oscilación espacial centrada al tiempo cero tiene norma $O(A^{2/3}H)$ por (EspBi). Ambas escalas son $o_L(LH)$. La misma conclusión para los caminos restringidos vale dado $E$.

Queda excluir una contribución grande de un camino que alcanza la recta. En el cruce se puede tomar un tiempo racional $u$ y una posición $k$ con $|k-2AR-cu|\le3$, pues los saltos son unitarios y las trayectorias constantes entre marcas. Incluimos los extremos temporales deterministas. Para el prefijo y cada $\sigma=\sigma_\pm$ tomamos $\sigma'=\sigma+\omega$ con $\omega=a_* A R/V$, $a_*>0$ pequeño fijo. Se tiene $k-i-c_\sigma u\ge AR/2$ para el récord avanzado y $L$ grande. Por (CU),
$$
 H_{0,u}(i,k)+\sigma(k-i)-uv(\sigma)
 \le W^\to_{0,u}(i;\sigma')-uv(\sigma')
                       - c_* L^{3/2}H ,
 \tag{PrecioCruce}
$$
porque la penalización es al menos $\omega AR/2-C V\omega^2$ y $A^2/L=L^{3/2}$. Para el sufijo basta el mayorante $W^\to_{u,V}(k;\sigma)-(V-u)v(\sigma)$. En (DosRectasFuturas) todos los demás términos cuestan $O(LH)$. Así, para que un camino de esta clase supere el nivel pedido, alguno de los dos máximos lineales centrados debe superar $c_*L^{3/2}H/3$.

Detallamos por qué el costo de esa excepción es $o_L(\pi^L)$ **sin** una unión sobre la escala microscópica. Se trabaja primero sobre cualquier lista finita de tiempos.

* Para el prefijo, en cada ventana de orígenes de largo $\lceil R\rceil$ se para en el primer exceso hacia adelante y se prolonga el ganador desde su destino hasta tiempo $2V$ mediante un puente a desplazamiento característico para $\sigma'$. Por (PuBi) a la duración restante, entre $V$ y $2V$, el costo es $\le C B_{2V}$ con probabilidad condicional al menos $1/2$. Los posibles tiempos de parada son deterministas en la lista y se usan relojes nuevos. Se aplica (LibreExponencial) a los orígenes de esa ventana en duración $2V$.
* Para el sufijo se para hacia atrás, desde $V$, en el primer exceso para alguno de los $k$ indicados. Se antepone un puente desde un único origen determinista en tiempo $-V$, el entero más cercano a $2AR-c V$. El desplazamiento se aparta del característico para $\sigma$ a lo sumo en $C(1+\epsilon V)\le C'R_V$, ya que $\epsilon V=O(L^{2/3}R)$ y $R_V\gtrsim L^{2/3}R$. Por (PuBi) el costo es $\le C B_{2V}$ con probabilidad condicional al menos $1/2$. Se aplica (LibreExponencial) al origen fijo.

En ambos casos el costo se absorbe en el umbral al crecer $L$. Las probabilidades, sumadas en las dos pendientes y las $O(1+A)$ ventanas necesarias, son a lo sumo
$$
        C(1+A)\exp(C_1 L-c_2 L^{3/2})=o_L(\pi^L).
$$
Se agotan las listas de racionales. Las paradas y la prolongación se hacen en la ley ordinaria, antes de dividir por $\mathbb P(E)$. Con ello se prueba (MascaraLejana).

## 61. El fallo fuerza un salto de orden $R$ en tiempo de orden $t$

Concluimos la recíproca de §59. Las constantes $L,A,\epsilon,l,V$ son las de §60. Se impondrá (MascaraLejana) después del corte terminal $T$ de una evolución directa. En una región anterior a $T$ y **fuera** del semieje se impondrá otra excursión que eleva el máximo inicial por encima del terminal. Para que esto fuerce un salto grande hay que controlar todas las trayectorias directas que pueden llegar al ganador terminal.

### 61.1. Tres controles del semieje en el récord

Partimos de $g_0(0)=0$ y gradientes de ley $\nu_s^{c_s}$, independientes de los relojes y los olvidos futuros. Ponemos $A_n^{c_s}(s)=\sum_{j=1}^n e_j^{c_s}(s)$ como en §53. Usaremos
$$
 \begin{aligned}
  A_{\lceil m'R\rceil}^{c_s}(s)&\le C(m')^{2/3}H\qquad(m'\ge1),\\
  \mathbb E |g_{N_u}(u)+sN_u-u v(s)| &\le C B_u\qquad(u\ge t).
 \end{aligned}
 \tag{MediasEnRecord}
$$

Para la primera cota se aplica (LlegarFrontera) de [frontera crítica](frontera_critica.md) §5 a velocidad $c_s$ y duración $u\ge t$. Verificamos la extensión a estas duraciones, utilizada también en [energía en una corona](energia_corona.md) §3. La construcción de esa nota de frontera sólo necesita $u^{1/3}\le B_u\le\sqrt u$ y las razones de (EscBi) en las edades diádicas desde $B_u$ hasta $u$. En efecto los desplazamientos auxiliares son $D R_u(w/u)^{5/8}$ a edad $w$, $D\le u^{1/100}$. Su cociente con la edad es a lo sumo $C D(B_u/u)^{1/8}\le C u^{1/100-1/16}$. Desde $u\ge t$ las pendientes que producen esas velocidades por (CU) están en el margen de [I] §7.1 y cada duración de (TubBi), (CarBi) y (EspBi) supera $H^{1/1000}$ para el índice avanzado. La razón de la tolerancia al radio local es al menos $D(u/w)^{1/24}$ y los costos se suman con factor $(w/u)^{1/4}$. El tramo de acceso de duración entre $B_u$ y $2B_u$ y las cotas de Poisson de §5.1 se mantienen. Por tanto la prueba con el primer ensayo exitoso da costo de primera norma $O(B_u)$, origen $i$ con $\|i\|_1\le C R_u$ y $i\ge R_u$ con probabilidad al menos $1/2$ eligiendo el primer $D$ grande, por (OrigenFrontera). Se usa la rama para edades mayores que $t$ de (EscBi) también cuando una lista de edades pasa por ambas ramas.

Por independencia de la entrada, ese candidato desde la altura inicial media y el centrado exacto en (SaturacionFrontera) dan
$$
       0=\mathbb E[g_{N_u}(u)+s N_u-u v(s)]
                     \ge \mathbb E A_i^{c_s}(s)-C B_u .
$$
Se toma $R_u=\lceil m'R\rceil$ y se usa $B_u/H\le(R_u/R)^{2/3}$. Para la segunda estimación de (MediasEnRecord), la entrada real en ese mismo origen puede acoplarse por encima de la altura ordinaria anclada en cero, por el orden contrario de los gradientes. El costo medio de su parte negativa centrada es $\le C B_u$ por (EspBi), subdividiendo en ventanas de largo $\lfloor R_u\rfloor$ dado $i$ y usando $\mathbb E i\le C R_u$. Esto controla la parte negativa de la altura final centrada. La media cero da el módulo.

En un corte determinista $T$, con $N=N_T$, definimos
$$
        Z_j=g_{N+j}(T)-g_N(T)+s j,\qquad j\ge0.
$$
Por estacionariedad, (MediasEnRecord), (EspBi) y el acoplamiento ordenado se tiene para $m'\ge1$
$$
       \mathbb E\max_{0\le j\le m'R}|Z_j|\le C (m')^{2/3}H .
$$
En efecto la diferencia con el perfil centrado ordinario es no negativa y creciente en $j$, con media en el último sitio a lo sumo $A_{\lceil m'R\rceil}^{c_s}(s)$. De aquí, con probabilidad tendiente a uno en el orden de límites de §60,
$$
 \begin{aligned}
       |Z_j|&\le\delta_* L H+\epsilon j/8\quad(j\ge0),\\
       |g_N(T)+sN-Tv(s)|&\le \delta_* L H
 \end{aligned}
 \tag{DirectoBueno}
$$
para $T/t$ entre uno y una constante fija por $L^{3/2}$. En la primera línea se suman las coronas de (EntradaLejana) ahora con Markov de orden uno, con el mismo factor $O(L^{-1/9})$ y suma geométrica. En la segunda se usa $B_T/H\le (T/t)^{1/2}$. Las constantes pueden depender del factor fijo que multiplica $L^{3/2}$.

### 61.2. Protección de todos los destinos lejanos

En el mismo rango de $T$ se cumple con probabilidad tendiente a uno
$$
 \begin{gathered}
 \text{todo óptimo directo del semieje que termine en }N_T+j,\quad j>AR,\\
 \text{está a distancia al menos } AR/2
                 \text{ a la derecha de la pared durante }[0,T].
 \end{gathered}
 \tag{ProteccionDerecha}
$$
Para estimar la probabilidad solamente, acoplamos el directo completo ordinario $h$ de pendiente $s$ por encima de $g$ en gradientes al inicio. Evolucionamos en los mismos relojes con todas las marcas restituidas en $h$. Se mantiene $g_i(u)-h_i(u)$ no decreciente en $i\ge N_u$ por orden. Por (TubBi) los óptimos ordinarios al destino $N_T+\lfloor AR\rfloor$ permanecen a distancia al menos $2AR/3$ de la pared, salvo probabilidad que tiende a cero. En efecto el destino se puede fijar dado el conteo de olvidos, la desviación máxima de éste respecto de $cu$ es $o_{\mathbb P}(R)$ a factores fijos en $T/t$ y $R_T/R=O(L^{9/8})=o(A)$. Para todo destino más a la derecha la misma protección sigue por orden de los óptimos izquierdos, eligiendo en cada empate el predecesor de menor índice. El mapa de esos predecesores en cada marca es no decreciente.

En un corte intermedio sea $i$ la posición de un óptimo del semieje hacia uno de tales destinos y sea $k$ la de un óptimo ordinario hacia el mismo destino. Este último sufijo es admisible en el semieje sin pérdida. Si $i$ quedara a menos de $AR/2$ de la pared entonces $i<k$ y $g_i-h_i\le g_k-h_k$ en el corte. La continuación desde $i$ puede usarse en el completo añadiendo los cobros omitidos, mientras la de $k$ se puede usar en el semieje. Por optimalidad se fuerza igualdad y la continuación de $i$ con un prefijo ordinario óptimo daría un óptimo ordinario pasando por $i$. Contradicción. Se pueden usar los cortes inmediatamente antes y después de cada marca y olvido o cortes racionales con el margen indicado. Esto prueba (ProteccionDerecha).

En lo sucesivo se conserva sólo el evento (ProteccionDerecha) definido con el semieje. **No** se conserva el evento auxiliar para $h$, que podría cambiar al intervenir sobre los relojes suprimidos.

### 61.3. Forzar una caída antes del corte

Fijamos un entero $K_0$ grande independiente de $L$, lo precisaremos al final. Tomamos
$$
    J=K_0 L,\quad T_0=J^{3/2}t,\quad T=T_0+J\tau t,
    \quad x_0=\lfloor cT_0-(2D+5)J R\rfloor,\quad w'=x_0+Jm .
$$
Aumentamos $D$ de (PremioEnBanda) si hace falta. Desde $(0,0)$ hasta $(x_0,T_0)$ usamos un puente completo. Con probabilidad tendiente a uno,
$$
       H_{0,T_0}(0,x_0)+s x_0\ge T_0v(s)-\delta_* L H .
 \tag{PuenteExterior}
$$
En efecto $|x_0-cT_0|\le C J R\le C R_{T_0}$ y $B_{T_0}\le J^{3/4}H$ por (EscBi). Usamos (PuBi) y el error exponencial de acceso por el cono. El costo de este puente es pequeño frente a $L H$ para $K_0$ fijo.

En $[T_0,T]$ pedimos $J$ veces el éxito de (PremioEnBanda), por concatenación desde $x_0$ hasta $w'$. Denotamos por $E_-$ su intersección. Los segmentos y sus bandas están en posiciones menores que $cu-2JR$ a tiempo $u$, por la elección de $x_0$. En el evento de reloj
$$
                 \max_{0\le u\le T}|N_u-cu|\le R
$$
todas las marcas consultadas por $E_-$ son suprimidas en la evolución directa. Además $-AR\le w'-N\le0$ para $L$ suficientemente grande, pues $J/A\to0$. El buen evento de reloj tiene probabilidad tendiente a uno en el récord para $L$ fijo. Dado el reloj bueno, $E_-$ tiene probabilidad al menos $\pi^J$ y es independiente de (DirectoBueno), (ProteccionDerecha) y (PuenteExterior) en conjunto. Los dos primeros eventos usan sólo la entrada y los relojes no suprimidos, y el tercero acaba antes de la banda. Sus probabilidades de fallo **no** se dividen por $\pi^J$.

En el tiempo $T$ pedimos además (MascaraLejana) con origen espacial $N$ y $w=w'-N$. El ensayo usa el futuro desde $T$ y tiene probabilidad condicional al menos $\pi^L/2$ dado todo lo anterior, pues la traslación y el sitio $w$ quedan fijos. En particular la intersección de todas las condiciones tiene probabilidad al menos $\pi^{J+L}/4$ para $L$ fijo suficientemente grande y el récord avanzado.

### 61.4. Comparación de premios y posición del último salto

Escribimos $\mathcal A$ con la traslación de §61.3 y
$$
                 B_*=Tv(s)-sN+\mathcal A .
$$
En el tiempo $T$, el puntaje de $N+j$ menos $B_*$ es
$$
         g_N(T)+sN-Tv(s)+ Z_j+U_j-\epsilon j .
$$
Por (DirectoBueno) y (MascaraLejana) el máximo no supera $(C_*+2\delta_*)L H$ sobre $B_*$. Para $j\le AR$ es a lo sumo $4\delta_* L H$ sobre $B_*$. En $j=y$ es al menos $(z/2-2\delta_*)L H-9\epsilon y/8$, mayor que $4\delta_* L H$ para $L$ grande. El último ganador satisface entonces $X(T)>N+AR$.

En el tiempo inicial, $M(0)\ge b_0(0)$ porque $g_0(0)=0$. Por (TranspuestaLibre) en la losa $[0,T]$ se puede usar el camino completo de (PuenteExterior) y $E_-$, incluso los tramos fuera del semieje, para minorar $b_0(0)$ desde $b_{w'}(T)$. Resulta
$$
    M(0)-B_*\ge J z H-4\delta_* L H+(l-s)(w'-N)
                                      \ge (K_0 z-4\delta_*)L H .
$$
Se fija $K_0$ tal que $K_0z>C_*+6\delta_*$. El valor $C_*$ ya se eligió en §60 sin usar $K_0$. Así $M(0)>M(T)$.

Miramos la última caída en $(0,T]$. Antes de ella el último ganador es la fila de la pared. Desde el sitio ganador posterior a la caída hasta $X(T)$ se puede seguir un tramo óptimo directo. En efecto en toda marca interior la rama que conserva el máximo y conduce al último ganador realiza el máximo directo hacia su sitio de llegada, pues si tuviera un competidor mejor aumentaría el máximo conjunto. Los olvidos y las marcas de la pared sin caída preservan esa rama. Se antepone un óptimo directo hasta el sitio posterior al último salto. Por (ProteccionDerecha) ese sitio está a distancia al menos $AR/2$ de la pared posterior. Por tanto hubo un salto físico de tamaño al menos $n=\lfloor AR/2\rfloor$.

Hemos probado, con constantes positivas fijas tras elegir $K_0$ y $L$, que en el fallo
$$
                 T L_n\ge \pi^{J+L}/4,\qquad
        n\asymp R,\quad T\asymp t,\quad \epsilon=L^{-1/3}H/R .
 \tag{SaltoEnFallo}
$$
La cota (SegundoGanador) daría en cambio $T L_n\le C_{K,L} t/R^{1/\xi}\to0$, ya que $R/t^\xi=(H/t^{1/p})^{1/2}\to\infty$. Esto prueba la recíproca. Se contradice incluso la cota restringida a $n\epsilon^\gamma$ mayor que cualquier umbral fijo, por §58.2. Para $p=3$ se concluye la equivalencia con (Objetivo) por (Vacio) y las dos marginales de [F] (EspP), con los compactos y el orden de límites de §54.1.

**Lo que queda abierto.** Hace falta obtener $C(n,\epsilon)\le C_K n^{-3/2}$ por una estimación independiente. La exclusión de dos saltos en §59 a la potencia previa da sólo $n^{-1/\xi_0}$ con $1/\xi_0<3/2$. La construcción de dos bandas muestra por qué una mejora de ese exponente constituiría una mejora del exponente de distancia.

## 62. Victoria estricta y segundo momento del salto

**Teorema bajo (CU).** En el directo de §57 permitimos ahora que cada marca de la fila de la pared eleve su altura en uno, sin consultar la fila de la izquierda. Ésta es la variante $\lambda=1$ de [frontera crítica](frontera_critica.md) §14.1. Se usa su ley estacionaria $\nu_s^{\beta,1}$ desde $\mu_s$ y la misma máscara ordinaria independiente en el corte fijo. La tasa $\beta=c_s$ y la separación $\epsilon=s-l$ son las de §59. Denotamos la probabilidad y la esperanza para este producto por $\mathbb P_1,\mathbb E_1$. Cada una de las cotas
$$
 \boxed{\begin{aligned}
 C_1(n,\epsilon)&:=\mathbb P_1(S>0,\ I_1\ge n)
                       \le C_K n^{-1-1/\gamma},\\
 \mathbb E_1[I_1^2\mathbf1_{\{S>0\}}]&\le C_K\epsilon^{1-\gamma}
 \end{aligned}}
 \tag{SaltoEstricto}
$$
es equivalente a la potencia $p$, con $\gamma=(p+1)/(p-1)$, para $2<p\le3$. Se mantiene la uniformidad de §59. En particular a $p=3$ basta demostrar la segunda cota con $C_K/\epsilon$. La masa del evento no se divide por la frecuencia de las victorias estrictas.

### 62.1. Evolución con cobro vertical

Para la comparación de los perfiles iniciales se dispone del orden de gradientes
$$
       \nu_s^{\beta,0}\le_{\rm est}\nu_s^{\beta,1}
                         \le_{\rm est}\mu_s .
$$
Se parte de la misma entrada y se mantienen las tres evoluciones ordenadas porque en la fila de la pared los aportes al primer gradiente son cero, uno y $f(\eta)\ge1$. Los límites y la estación se obtienen como en [frontera crítica](frontera_critica.md) §§1–2 y 14.1. Tras anclar las alturas en cero, la ventaja del perfil con supresión completa respecto del vertical es no negativa y creciente con la fila. Lo mismo vale entre el vertical y el ordinario. Por tanto para la cota de cola del ganador de §58.1 basta la ya demostrada con supresión completa.

En cada marca de la pared la subida en uno de su altura compensa la bajada en uno de $b$ allí. Se conservan todos los puntajes visibles. El máximo únicamente pierde en los olvidos, en cantidad $S^+$, calculada inmediatamente antes. De (SoloOlvidos) o del balance de §57 con ese cambio,
$$
  L_n^1=\beta C_1(n,\epsilon),\qquad
  L_1^1\le\beta\mathbb E_1 S^+=F_\beta(l)-F_\beta(s)\le C_K\epsilon^2.
$$
La primera igualdad se refiere a la intensidad de saltos de al menos $n$ filas físicas en caídas, por inserción de Poisson. Si hay empate al olvidar, el último ganador permanece en su sitio físico. Entre caídas se sigue el camino de (DesempateMascara). Se aplican sin cambios el testigo, el recuento y la estimación de §59.2. En particular (SaltosConDeriva) vale para $L_n^1$ bajo la potencia $p$.

### 62.2. La excursión en el fallo

Se conserva (MediasEnRecord). La primera cota se transfiere directamente por el orden anterior. Para la segunda, la media del primer gradiente es $s-(v(s)-1)/\beta$ por la compensación de §14.1 de la nota de frontera. Así el incremento medio de la altura de pared, incluyendo el cobro vertical, es $1-\beta\mathbb E_1\eta_1=v(s)-\beta s$ por unidad de tiempo. El control de la parte negativa en §61.1 usa sólo la comparación inferior con la altura ordinaria en la entrada y una trayectoria aún admisible, con premio al menos igual. De aquí (DirectoBueno).

En (ProteccionDerecha) la diferencia con el completo sigue ordenada en el espacio en cada corte, por el mismo orden de gradientes. Los tramos verticales en la pared siguen siendo admisibles en el completo, y los caminos ordinarios protegidos usan sólo marcas interiores. Por tanto la prueba por los dos sufijos vale también aquí. El ensayo $E_-$ se ubica estrictamente a la izquierda de la pared en el buen evento de olvidos. Su independencia condicional se conserva. (MascaraLejana) sólo usa la evolución libre posterior. Los puntajes se comparan entonces como en §61.4. Tras la última caída se sigue un óptimo directo, incluida la posibilidad de cobrar verticalmente en la pared, donde el único predecesor admisible es el propio sitio. Se obtiene (SaltoEnFallo) con $L_n^1$ en lugar de $L_n$. Ello contradice la primera cota de (SaltoEstricto) en el fallo.

### 62.3. Un solo momento

Para cualquier $q>1+1/\gamma$ fijo, la misma equivalencia vale con la cota
$$
 \mathbb E_1[I_1^q\mathbf1_{\{S>0\}}]
                       \le C_{K,q}\epsilon^{1-\gamma(q-1)} .
 \tag{MomentoSalto}
$$
En efecto, dada la potencia, sumamos (SaltosConDeriva) con los pesos $n^q-(n-1)^q$, separando en $\epsilon^{-\gamma}$ y tomando $m>\gamma(q-1)-1$. En sentido inverso (SaltoEnFallo) da a lo largo del récord un minorante $c_K R^q/t$ con los factores auxiliares ya fijos. Al dividir por el segundo miembro sin constante se obtiene como mínimo un múltiplo positivo de
$$
                 (R\epsilon^\gamma)^{q-1}\longrightarrow\infty
$$
ya que $\epsilon=L^{-1/3}R/t$. Esto prueba (MomentoSalto) y, con $q=2$, completa (SaltoEstricto). Para la supresión completa la misma prueba vale cambiando a la ley de §59 y al evento $\{S\ge0\}$, por las dos desigualdades de (SaltoGanador).

La primera potencia del salto satisface ya la primera cota de (DesplazamientosCaida) con el factor adicional $1/\beta$ al pasar a $\mathbb E_1$. En cambio para la segunda potencia usar sólo [G] (Pol) deja $\epsilon^{1-\gamma_0}$ con $\gamma_0>2$. Las deducciones desde la potencia cúbica hasta (Objetivo) y en sentido inverso son las de §§54.1 y 61.4. El extremo sigue abierto.

## 63. Basta una energía y basta medirla lejos de la pared

**Teorema bajo (CU).** Con cualquiera de las leyes de §§59 y 62, y para $2<p\le3$, cada una de las tres afirmaciones siguientes equivale a la potencia $p$. Las respuestas $p_i^l$ son las de §56.1. Con el cobro vertical incluimos además $p_0^l=\mathbb P_a(S\ge0)$ en las dos primeras sumas. Se integra primero la máscara, y el cuadrado se evalúa en el mismo directo.
$$
 \begin{aligned}
 &\mathbb E\sum_i(p_i^{s-\epsilon}-p_i^{s-2\epsilon})^2
                                \le C_K\epsilon^{3-\gamma},\\
 &\mathbb E\sum_i(p_i^{s-\epsilon})^2
                                \le C_K\epsilon^{3-\gamma},\\
 &\mathbb E\sum_{i=n}^{2n}(p_i^{s-\epsilon})^2
                  =o(\epsilon^3 n)\quad
       (\epsilon\downarrow0,\ n\epsilon^\gamma\to\infty,\ s\in K).
 \end{aligned}
 \tag{UnaEnergia}
$$
En particular se puede retirar la primera exigencia de (DosCostosPared). La última cota se pide a lo largo de toda sucesión en el régimen indicado.

**Demostración.** Damos aquí el argumento con las referencias a la prueba detallada en [energía en una corona](energia_corona.md) §§1–5. De la potencia a la primera cota se aplica §56.3, con la modificación de §5 de esa nota para la marca de la pared. Por (EscaparMascara), cada componente de $p^{s-\epsilon}$ tiende a cero en segunda norma al acercar $l$ a $s$. El punto de esa prueba es que el supremo a pendiente idéntica en dos perfiles ordinarios independientes es infinito. Si fuese finito con probabilidad positiva, en ese evento invariante las diferencias de los supremos de cola tendrían media cero y serían no negativas. Esto resulta truncando las distancias al supremo y promediando espacialmente el incremento de los puntajes. Habría por recurrencia infinitos sitios a distancia vertical acotada del supremo común. Al evolucionar sólo el directo durante una unidad con relojes independientes, los cobros verticales en esos sitios harían infinito el supremo, contra la estación de los incrementos. El orden de los perfiles de pared y la aproximación en prefijos dan (EscaparMascara). Se suma la primera cota en norma para separaciones $\epsilon/2^j$, lo cual da la segunda ya que $3-\gamma>0$. La segunda implica la última dividiendo por $\epsilon^3 n$.

En un fallo tomamos $\epsilon=a d$ con $a>0$ pequeño fijo, $J$ grande fijo después, $T=J\tau t$ y $n=\lceil8(D+1)JR\rceil$ con los parámetros de (PremioEnBanda). Escribimos $G(u)=g_{N_u}(u)$. En (CorrienteCorona), el incremento de $G+V_l+lN$ menos $Tv(l)$ es la suma de dos martingalas compensadas menos una integral no negativa. El integrando en el reloj físico de fila relativa $i$ es $p_i^l$ y en el de olvidos es $-P_l$. La parte de los olvidos tiene segunda norma $o(H)$ por (ContactoPared) o (SoloOlvidos), interpolación con los momentos locales y $t=o(H^3)$.

Concatenamos $J$ puentes altos desde $\lfloor 3n/2\rfloor$ a la derecha de la pared, usando sólo relojes en la banda determinista $n+R\le x-c_s u\le2n-R$. Se pide además que el reloj de olvidos esté dentro de $R$ de su media durante $[0,T]$. La entrada en el origen de los puentes tiene parte negativa centrada de primera norma $O(J^{2/3}H)$ y $V_l(0)=O_{\mathbb P,a}(H)$ por (InicialCorona), (InferiorCorona) y (MediasEnRecord). El cambio de pendiente cuesta a lo sumo $C(a+a^2)JH$. Así en la intersección de tres eventos independientes de entrada, olvidos y éxito de los puentes, de probabilidad acotada inferiormente, el incremento centrado supera $JzH/2$.

Al multiplicar por el indicador de esa intersección y tomar esperanza se anulan las integrales compensadas exteriores a la banda. Basta revelar de entrada los olvidos, la configuración inicial y la banda completa, manteniendo la compensación sólo fuera de ella. Dentro de la banda se inserta el indicador previsible del rango relativo $[n,2n]$, que vale uno sobre el buen evento de olvidos. Se vuelve a la filtración ordinaria para la isometría, como en §4.3 de la nota. Por Cauchy–Schwarz se obtiene
$$
       cH^2\le T\,\mathbb E\sum_{i=n}^{2n}(p_i^l)^2 .
$$
Pero $n\epsilon^\gamma\to\infty$ y $\epsilon^3 n\asymp H^2/t$. Esto contradice la última exigencia y prueba el teorema. $\square$

**Dos consecuencias.** Con las paredes paralelas verticales, (AsimetriaPared) y (CompararParedes) de §6 de la nota distinguen medir con la máscara de un contacto y con otra independiente dado el directo. Sólo la segunda medición contiene el costo cuadrático de las respuestas promediadas. Otra interpretación es (ExcesoServicio) de [frontera crítica](frontera_critica.md) §15.2. Para $l'=s-\epsilon,l=s-2\epsilon$ y $Z=V_{l'}-V_l$, la media de un nivel uniforme en el intervalo de servicio con sesgo por su longitud, menos $\mathbb E Z$, es la primera suma de (UnaEnergia) dividida por $2(v(l')-v(l))$. El denominador es de orden $\epsilon$. A $p=3$ se necesita una diferencia de medias acotada. (NivelServicio) da sólo $O_K(\epsilon\,\mathbb E Z)$.

## 64. La innovación de una sola fila en una cola temporal

**Resultado parcial bajo (CU).** Con cobros verticales en la pared crítica, se puede reemplazar la suma de energías de (UnaEnergia) por la varianza de la innovación al revelar **sólo el reloj de una fila física**. La cantidad a pronosticar es la diferencia entre dos máximos de corrientes en el tiempo, después de integrar la corriente reflejada. En esta reducción hay una ganancia estricta en el error para toda potencia disponible $p\in(2,3]$.

### 64.1. Ley y enunciado

A tiempo cero la pared de referencia está en la fila física cero. Hacia el pasado su posición en $-u$ es menos el conteo de olvidos en $(-u,0]$, con la convención de valores posteriores. Se usan las alturas directas $g$ en la ley de §62, realizadas desde el pasado de los relojes. En particular $g_0$ existe en toda la semirrecta temporal anterior. Sea $\mathcal F_k$ la información de los olvidos pasados y de las marcas pasadas de todas las filas físicas de índice $\le k$, y $\Pi_k$ la esperanza condicional correspondiente. Las historias de incrementos de la altura en una fila fija, mientras esté en el dominio, son medibles en la información hasta esa fila. Para esto se restringe el equilibrio completo en una época entera remota y se toma el límite monótono en gradientes al alejar la época. La construcción de [grupos de exclusión](grupos_exclusion.md) §11.1 y §14 vale con el cobro propio. En cada época entera basta la información hasta la fila consultada por la unilateralidad de [A] y la restricción. Entre épocas se usa la evolución directa. Al considerar incrementos de altura no interviene ninguna elección de ancla remota.

Para $l<s$ tomamos un perfil reflejado terminal de pendiente $l$ con $a_0(0)=0$, independiente de todo el pasado. Lo prolongamos hacia atrás con las propias marcas físicas, **sin** pared. La corriente $a_1(-u)-a_1(0)$ y la variable $a_1(0)$ juntas son independientes de $\mathcal F_0$. En efecto sólo usan el perfil terminal y los relojes de filas $\ge1$. Definimos, para la trayectoria de $g_0$ fijada,
$$
 \begin{aligned}
 \mathcal Q_l
   &=\max\left(0,\sup_{u\ge0}
        \{g_0(-u)-g_0(0)+a_1(-u)-a_0(0)\}\right),\\
 Y_l&=\mathbb E[\mathcal Q_l\mid\mathcal F_0],\\
 \mathcal I_\epsilon&=(I-\Pi_{-1})(Y_{s-\epsilon}-Y_{s-2\epsilon}).
 \end{aligned}
 \tag{FilaTemporal}
$$
En el supremo se admiten ambos lados de los saltos. La diferencia respecto de la cola ordinaria de [cola independiente](cola_independiente.md) §1 es el dato de entrada de la pared y el candidato adicional cero tras restar las anclas. El último olvido puede dejar un tramo de crecimiento vertical puro. En particular no se sustituye $g_0$ por una corriente libre.

Sea $l_1=s-2\epsilon$, $l_2=s-\epsilon$, y pongamos
$$
 Z=V_{l_2}-V_{l_1},\qquad B=P_{l_1}-P_{l_2},\qquad
 \mathcal E_\epsilon=\mathbb E\sum_{j\ge0}(p_j^{l_2}-p_j^{l_1})^2
$$
con el índice propio de §63 incluido. Si se dispone de la potencia $p$ y $\gamma=(p+1)/(p-1)$, entonces para cada $\delta>0$ pequeño fijo
$$
 \boxed{\displaystyle
   \left|\mathcal E_\epsilon-\beta\,\mathbb E\mathcal I_\epsilon^2\right|
       \le C_{K,p,\delta}\epsilon^{\,3-\gamma+1/p-\delta}.}
 \tag{CostoUnaFila}
$$
En particular la potencia $p$ equivale a
$$
   \boxed{\mathbb E\mathcal I_\epsilon^2\le C_K\epsilon^{3-\gamma}.}
 \tag{UnaFila}
$$
La equivalencia requiere una iteración para la vuelta, porque el error en (CostoUnaFila) usa una potencia de partida. A $p=3$ queda por demostrar la cota $O_K(\epsilon)$.

### 64.2. Cruce de la fila cero

Primero demostramos
$$
             M_0-g_0(0)-a_0(0)=\mathcal Q_l,\qquad
             \Pi_0 V_l=Y_l ,
 \tag{CruceTemporal}
$$
donde $M_0$ es el máximo de §55 en el corte cero con cobro vertical. La representación en el tiempo usa **las mismas marcas** de las filas positivas en el directo y en la prolongación del reflejado. El segundo miembro promediado sólo necesita la ley de los datos reflejados independientes de $\mathcal F_0$.

Para $u\ge1$ y $j\ge0$ fijo se tiene, con $\alpha=2/(p+1)$,
$$
   \|(g_j(-u)-g_0(0)+u v(s)+sj)^+\|_q
                       \le C_{K,q}(1+u+j)^\alpha .
 \tag{VolverAlCorte}
$$
En efecto sea $m$ el número de olvidos en esa duración. En coordenadas desde la pared de $-u$ usamos el camino de (LlegarFrontera), [frontera crítica](frontera_critica.md) §5, desde $i$ hasta $m$, con $0\le i\le m$. Es admisible con los cobros verticales y tiene premio al menos $uv(s)-s(m-i)-L$ donde $\|L\|_q\le C_q u^{1/p}$. La diferencia de entradas corregidas entre $m+j$ e $i$ está dominada por el doble de la oscilación corregida hasta $m+j$. El perfil relativo de $-u$ es de ley estacionaria independiente del conteo futuro, por la construcción desde el pasado y la traslación de las filas dado ese conteo. Así (PerfilesContacto) y el orden de §62 dan el costo indicado. Esta prueba sólo exige la parte positiva.

Para cada $j\ge1$ fijo, los óptimos hacia $(j,0)$ deben cruzar de cero a uno si se los remonta suficientemente lejos. En efecto de (VolverAlCorte) a tiempos enteros y Borel–Cantelli, las alturas en $1,\ldots,j$ a tiempo $-m$ son a lo sumo $g_0(0)-mv(s)+o(m)$. Un camino que se queda en esas filas puede cobrar a lo sumo $m+o(m)$ marcas, uniformemente sobre sus tiempos de cambio. Basta la ley fuerte uniforme en los prefijos de cada uno de los $j$ relojes, pues en cada fila permanece un solo intervalo. Como $v(s)>1$, tales caminos dejan de competir. Esta afirmación vale simultáneamente para todo $j$.

En la marca de cruce a tiempo $w$ el prefijo aporta a lo sumo $g_0(w)$ y la continuación con la marca y la prima terminal a lo sumo $1+b_1(w+)=a_1(w-)$ por (TranspuestaLibre). En el otro sentido, a partir de cualquier tiempo anterior al corte se espera en cero hasta la primera marca de uno. Se puede cobrar en cero mientras se espera, y desde la marca de uno se realiza la continuación libre, pues las filas positivas son interiores hasta el corte. Si no hay tal marca, basta usar $g_0(0)+a_1(0)$. Los valores de ambos lados se recuperan por tiempos racionales, pues las marcas de cero y uno son localmente finitas y disjuntas. El candidato propio es $g_0(0)+\max(a_0(0),a_1(0))$. Esto prueba la primera igualdad de (CruceTemporal). Al promediar primero en el perfil terminal se obtiene $V_l$ dado el pasado completo. La propiedad de torre prueba la segunda.

### 64.3. Cuánto cuesta ignorar las filas positivas

Para todo $q\ge1$ fijo y $\delta>0$ se cumple
$$
          \boxed{\|V_l-\Pi_0 V_l\|_q
                         \le C_{K,q,\delta}\epsilon^{-\gamma/p-\delta},
                  \qquad l=l_1,l_2 .}
 \tag{FilasOcultas}
$$
La ganancia frente a la escala $\epsilon^{1-\gamma}$ del propio potencial es una potencia estricta, pues $\gamma-1-\gamma/p=1/p$.

Para verlo fijamos $\tau>0$ pequeño y $U=\lceil\epsilon^{-\gamma-\tau}\rceil$. La parte del supremo de (FilaTemporal) con $u>U$, tomada en parte positiva, es $O_{K,q,\tau,D}(\epsilon^D)$ en norma $q$ para cualquier $D>0$. En efecto para $m\le u\le m+1$ se mayoran $g_0(-u)$ por $g_0(-m)$ y $a_1(-u)$ por $a_1(-m-1)$. Del lado directo usamos (VolverAlCorte) y del reflejado [I] (TubDos), primera línea, más [F] (EspP) en la entrada. Así el mayorante centrado tiene parte positiva de norma de cualquier orden $r$ acotada por $C_r m^\alpha$. La deriva a descontar es al menos $c_K\epsilon m-C_K$ por (CU). Para $m\ge U$ y $\epsilon$ pequeño, la norma $q$ de la contribución positiva es por tanto a lo sumo
$$
              C_{q,d} m^\alpha(\epsilon m^{1-\alpha})^{-d}
$$
para todo $d$ fijo, subiendo el orden $r$. La suma en los enteros $m\ge U$ tiene la cota afirmada eligiendo $d$ suficientemente grande, pues $1-\alpha=1/\gamma$ y $\epsilon U^{1-\alpha}\ge\epsilon^{-\tau/\gamma}$.

Para $u\le U$ reemplazamos $a_1(-u)$ por el dato de la característica calculado **sólo con la entrada terminal**,
$$
        A_l(u)=a_{1+k_u}(0)-l k_u+u v(l),\qquad
                    k_u=\lfloor c_l u\rfloor.
$$
La primera línea de [I] (TubDos) da
$\|a_1(-m)-A_l(m)\|_r\le C_r(1+m)^{1/p}$
para tiempos enteros. Entre $m$ y $m+1$ se usa la monotonía del reflejado y el hecho de que $k_u$ cambia a lo sumo en uno, con el costo de un gradiente terminal y una constante. Tomando el máximo en los $U$ intervalos resulta
$$
   \left\|\sup_{0\le u\le U}|a_1(-u)-A_l(u)|\right\|_q
                         \le C_r U^{1/p+1/r},\qquad r\ge q .
$$
La diferencia entre los supremos truncados se acota por esa misma variable. Después de promediar la expresión reemplazada sobre la entrada terminal queda una función $\mathcal F_0$-medible. Por Jensen al promediar ambas expresiones y contracción de $\Pi_0$, el error de proyección cuesta a lo sumo dos veces la suma de los dos errores. Se fija primero $\tau$ pequeño, luego $r$ grande con $(\gamma+\tau)(1/p+1/r)<\gamma/p+\delta$. Esto demuestra (FilasOcultas). En particular no se sustituyó una corriente completa por su recta determinista, que perdería la fluctuación espacial terminal de tamaño $U^\alpha$.

### 64.4. Restar dos balances

Tenemos la igualdad exacta
$$
 \boxed{\displaystyle
 \frac{\mathcal E_\epsilon}{\beta}
       =\|\mathcal I_\epsilon\|_2^2
          -2\mathbb E[(Z-\Pi_0 Z)B]-\|B-\Pi_0 B\|_2^2 .}
 \tag{RestoUnaFila}
$$
Es la suma de (EnergiaPorFila) de [grupos de exclusión](grupos_exclusion.md) §14 para $k\ge0$. Verificamos directamente los dos extremos. En el observador físico de [frontera crítica](frontera_critica.md) §15, al olvidar se cambia a los gradientes del sufijo de la pared inmediatamente anterior. Si $Z'$ es el nuevo valor, por traslación de las etiquetas y de las filas físicas
$$
         Z'\ \stackrel{\rm ley}=\ Z-\epsilon+B,\qquad
     \Pi_{-1}Z'\ \stackrel{\rm ley}=\ \Pi_0(Z-\epsilon+B).
$$
En efecto se traslada la pared anterior una fila a la derecha, llevando la información hasta $-1$ a la información hasta cero, y se usa $(U-I)Z=B-\epsilon$. La traslación de las filas y las etiquetas por una cantidad determinada por los olvidos conserva la ley conjunta con éstos por la construcción desde el pasado.

En los relojes físicos sólo las filas $\ge0$ cambian $Z$, y sus incrementos suman $d_v=v(l_2)-v(l_1)$ puntualmente. Al proyectar el proceso en la información hasta la fila $-1$ queda la deriva $d_v$ entre olvidos. Para justificarlo se compensan las marcas físicas primero en prefijos, como en (DiferenciaServicio), y se proyectan las integrales compensadas. Tienen media condicional cero, pues se pueden revelar los olvidos y todas las filas negativas de la losa sin modificar la compensación de las restantes. Para los saltos de olvido se proyectan los datos inmediatamente anteriores, por independencia de los incrementos futuros de los relojes visibles. Se pasa al límite como en (CuadradoPorFila), por isometría y (PerfilesContacto) a separación fija. Por estación del cuadrado en el proceso completo y en la proyección se tiene
$$
 \begin{aligned}
 0&=\mathcal E_\epsilon+2d_v\mathbb E Z+
                \beta\big(\|Z-\epsilon+B\|_2^2-\|Z\|_2^2\big),\\
 0&=2d_v\mathbb E Z+
       \beta\big(\|\Pi_0(Z-\epsilon+B)\|_2^2-\|\Pi_{-1}Z\|_2^2\big).
 \end{aligned}
$$
Se resta y se usa ortogonalidad, con $\mathcal I_\epsilon=(\Pi_0-\Pi_{-1})Z$ por (CruceTemporal). Queda (RestoUnaFila).

Por (SoloOlvidos) y el orden de máscaras, $B\ge0$ tiene media $O_K(\epsilon^2)$ y normas de cualquier orden fijo acotadas uniformemente por el control local del sobrepaso. Por interpolación, para cualquier $\delta'>0$ pequeño se tiene $\|B\|_2^2\le C_{K,\delta'}\epsilon^{2-\delta'}$ y $\|B\|_{q/(q-1)}\le C_{K,q,\delta'}\epsilon^{2-\delta'}$ tomando $q$ suficientemente grande. Usamos (FilasOcultas) en ese orden y Hölder. Como $2-\gamma/p=3-\gamma+1/p$, repartiendo la pérdida $\delta$ entre las dos estimaciones se obtiene (CostoUnaFila).

### 64.5. Iteración y alcance

Escribamos $\sigma(p)=3-\gamma$, estrictamente creciente de cero a uno para $2<p\le3$. Dada la potencia $p$, (UnaEnergia) y (CostoUnaFila) dan (UnaFila). Para la vuelta, supongamos la cota de una fila con exponente $\sigma_*\in(0,1]$. Si ya se dispone de una potencia $p$ con $\sigma(p)<\sigma_*$ entonces (CostoUnaFila) con $\delta=1/12$ implica
$$
          \mathcal E_\epsilon\le
          C_K\epsilon^{\min(\sigma_*,\,\sigma(p)+1/4)} .
$$
La ganancia en el exponente del error es al menos $1/4$ porque $1/p\ge1/3$. Por (UnaEnergia) se recupera la potencia correspondiente al mínimo. Se itera desde [G] (Pol), en a lo sumo cuatro mejoras. Se eligen de antemano compactos interiores anidados suficientes para aplicar cada implicación, partiendo del compacto deseado y dejando margen en cada ampliación. Las constantes pueden depender del compacto ampliado, de los exponentes y de las constantes de las estimaciones previas. La cota supuesta para la fila se pide en todo compacto interior. Si ya se dispone de una potencia mayor, la menor es inmediata para $0<b\le1$.

Esta iteración sólo mejora la potencia **si se mejora el costo de la fila**. En particular (FilasOcultas) ya retira la necesidad de sumar las normas de las innovaciones del sobrepaso sobre todas las filas positivas de (PropagarEnergia). Falta acotar la variación de los dos supremos promediados al revelar el Poisson en cero. En §64 no se dedujo una mejora de [G] (Pol) sin esa entrada adicional.

## 65. Revelar una fila que se mueve casi a velocidad característica

**Teorema bajo (CU).** Damos un criterio por una sucesión de observaciones parciales. En el extremo, se pide un costo **acotado en media por fila revelada**, sin una potencia pequeña prefijada. La fila sigue un reloj de velocidad $c_s-L\epsilon$, con $L$ fijo. Se revela una franja completa de marcas pasadas, de ancho espacial uno. Se miden sólo los cambios en la predicción antes de retirar el candidato del borde. No se ha probado el costo acotado.

### 65.1. Experimento finito y criterio

Partimos en tiempo cero con el semieje estacionario de §62, $g_0(0)=0$, $l=s-\epsilon$ y $\beta=c_s$. Dados $L>0$ fijo y $\epsilon$ pequeño separamos los olvidos en dos Poisson independientes
$$
   N=N'+N'',\qquad
   {\rm tasa}(N')=\beta-a,\qquad {\rm tasa}(N'')=a=L\epsilon.
$$
Ambos son independientes del dato inicial y de los relojes físicos. El horizonte $T$ es determinista. Desde el comienzo conocemos los dos conteos completos hasta $T$ y la entrada directa. Ésta es la información $\mathcal D_{-1}$. La máscara se entiende siempre integrada como en §56, sin realizarla en este experimento.

La fila móvil de índice $i$ contiene las marcas de posiciones físicas $x=N'_u+i$ a tiempo $u\in(0,T]$. A los tiempos de $N''$ se revelan estas filas completas, en orden $i=0,1,\ldots$ empezando en la primera época. Escribimos $\mathcal D_i$ para la información inicial más las filas $0,\ldots,i$. Dados los olvidos, las filas son Poisson independientes de tasa uno en el tiempo. Cuando se revela $i$ en la época $\tau_{i+1}$ de $N''$ ya no se usará ninguna de sus marcas posteriores, pues la pared pasará a distancia $i+1$ o mayor de $N'$. Omitimos las épocas mayores que $T$.

Para $0\le u\le T$ escribimos
$$
 C_u=g_{N_u}(u)+V_l(u)+lN_u-u v(l)-V_l(0).
$$
En el instante $w=\tau_{i+1}$ ponemos
$$
   x_i=\mathbb E[C_{w-}\mid\mathcal D_{i-1}],\qquad
   z_i=\mathbb E[C_{w-}\mid\mathcal D_i]-x_i .
$$
La predicción es sobre el valor **previo**. Dado el conteo $N''$ el número de términos es conocido. Sea
$$
 \begin{aligned}
  \Gamma(x,z)&=((x+z)^+)^2-(x^+)^2-2x^+z,\qquad
                                   0\le\Gamma(x,z)\le z^2,\\
  \mathcal R(T,L,\epsilon)&=\mathbb E\sum_{0\le i<N''_T}\Gamma(x_i,z_i).
 \end{aligned}
$$
Es el error en la aproximación lineal del cuadrado de la parte positiva. La cota superior se sigue de que la derivada es de Lipschitz dos.

Para $2<p\le3$ escribimos $\chi=\gamma+1$, $\gamma=(p+1)/(p-1)$. La potencia $p$ es equivalente a que para todo $L>0$ fijo,
$$
 \boxed{\displaystyle
 \frac{\mathcal R(T,L,\epsilon)}{L\epsilon T}
                 \le C_{K,L,p}\epsilon^{\,2-\gamma},
 \qquad T\ge \epsilon^{-\chi},\quad s\in K,\quad
                    0<\epsilon\le\epsilon_{K,L,p}.}
 \tag{FilaMovil}
$$
En particular basta en el extremo una cota uniforme sobre el promedio de los $z_i^2$, con el mismo denominador $\mathbb E N''_T$. La necesidad se afirma para el costo $\Gamma$. En la vuelta basta incluso
$$
       \mathcal R(T,L,\epsilon)=o(\epsilon^4 T^2)
                \quad\text{si}\quad
            \epsilon\to0,\quad T\epsilon^\chi\to\infty ,
 \tag{FilaMovilDebil}
$$
localmente uniforme y para todo $L$ fijo. La implicación de (FilaMovil) a (FilaMovilDebil) usa $T\epsilon^{3-\gamma}/(\epsilon^4T^2)=(T\epsilon^\chi)^{-1}$.

### 65.2. Identidad de las revelaciones

Ponemos $\widehat C_u=\mathbb E[C_u\mid\mathcal D_{N''_u-1}]$ con la información posterior a cada época. En una época de olvido $w$, sea $h_w$ la predicción del valor anterior **tras** la eventual revelación y $d_w$ la predicción de $P_l(w-)$ con esa misma información. Entonces
$$
  \boxed{\displaystyle
  \mathcal R(T,L,\epsilon)=
       \mathbb E[(\widehat C_T^+)^2]
            +\mathbb E\sum_{w\in N\cap(0,T]}
                      \{(h_w^+)^2-((h_w-d_w)^+)^2\}.}
 \tag{CargaRevelada}
$$
Los dos términos son no negativos.

En efecto, condicionalmente en los olvidos, la versión de (CorrienteCorona) con cobro vertical dice
$$
       C_u=\mathcal L_u-\mathcal A_u,\qquad
       \mathcal A_u=\sum_{w\in N\cap(0,u]}P_l(w-).
 \tag{MartingalaFisica}
$$
Aquí $\mathcal L$ es la suma de las integrales físicas compensadas con integrandos $p_j^l$, incluido $j=0$. Se cancelan el compensador de olvidos y su martingala al dejar las pérdidas sin compensar. En los relojes físicos los integrandos son previsibles con los olvidos conocidos y la suma de sus cuadrados es a lo sumo $v(l)^2$. En un intervalo sin olvidos los relojes de las filas ya reveladas están fuera del dominio. La predicción se mantiene entonces constante, ya que los incrementos de las integrales nuevas usan relojes no revelados y de compensador intacto. Se puede verificar primero con integrandos simples, condicionando en los olvidos, la entrada y las franjas visibles completas, y luego pasar por isometría. Si hay revelación, la predicción cambia en $z_i$ de media condicional cero. Después de esta operación, en **todo** olvido la predicción cambia en $-d_w$, por el salto real de $C$. Esto demuestra la identidad por suma desde $\widehat C_0=0$ y esperanza. A separación y duración fijas las sumas son integrables. Por ejemplo $\mathcal A$ tiene segundo momento finito por los momentos locales de los sobrepasos, inserción de Poisson y Cauchy con el número de olvidos. Para los valores proyectados se usa Jensen en cada época conocida dados los olvidos. El mismo razonamiento con momentos superiores o truncando el número de olvidos justifica la suma de los términos lineales de media cero.

### 65.3. La potencia controla el costo total

Tomemos $t_0=\epsilon^{-\chi}$, $H_0=\epsilon^{1-\gamma}=t_0^{1/p}=\epsilon^2t_0$. Bajo la potencia $p$ se tiene para $u\ge1$ y todo $q$ fijo
$$
       \|g_{N_u}(u)+s N_u-u v(s)\|_q\le C_{K,q} u^{1/p}.
 \tag{AlturaMovil}
$$
Para la parte negativa usamos (LlegarFrontera) y (DesvioFrontera) a velocidad crítica. El origen tiene norma de cada orden $O_q(u^\xi)$ y es independiente de la entrada. La oscilación de ésta se controla por (PerfilesContacto) y $\alpha\xi=1/p$. El cobro vertical sólo mejora el candidato. Para la parte positiva comparamos con una recta de equilibrio ordinario de pendiente $s-b$, $b=u^{\xi-1}$, anclada en cero en el corte inicial. Basta $u$ grande para permanecer en el compacto ampliado. La ventaja máxima de la entrada de pared sobre la ordinaria entre todos los orígenes no negativos cuesta $O_q(b^{1-\gamma})=O_q(u^{1/p})$, por (PerfilesContacto), [F] (EspP) y suma en coronas como en §55.3 con deriva $-b$. La evolución completa admite todos los cobros. En el destino $N_u$ de la evolución ordinaria se aplica [I] (TubDos), primera línea, pues el destino es independiente de sus relojes y de su entrada. El origen característico está a distancia de norma $O_q(u^\xi)$ de cero por (CU) y los momentos de Poisson. El costo determinista y del conteo restante es
$$
         \|u(v(s-b)-v(s))+bN_u\|_q
                   \le C_q (ub^2+b\sqrt u)\le C_q u^{1/p}.
$$
Las duraciones acotadas se cubren con los momentos locales y compensación. La estimación de incrementos a partir de cualquier corte determinista usa la estación del perfil en el marco de la pared.

De (AlturaMovil), (PerfilesContacto) y $\|V_l\|_q\le C_{K,q} H_0$ se deduce
$$
    \|C_u+(F_\beta(l)-F_\beta(s))u\|_q
        \le C_q\big(H_0+u^{1/p}+\epsilon\sqrt u\big),\quad u\ge1,
      \qquad  \sup_{u\ge0}\|C_u^+\|_2\le C H_0 .
$$
Para la segunda cota, si $y=u/t_0\ge1$, la primera norma de orden $q$ es a lo sumo $C_q H_0\sqrt y$ y la deriva descontada es al menos $c H_0 y$. Se usa $q>4$ para el segundo momento de la parte positiva. En tiempos menores basta la primera estimación y el control local.

Partimos $[0,T]$ en intervalos deterministas de largo a lo sumo $t_0$. En uno de ellos, $[b_1,b_2]$, la isometría y (UnaEnergia) dan
$$
 \|\mathcal L_{b_2}-\mathcal L_{b_1}\|_2^2
      \le C t_0\epsilon^{3-\gamma}=C H_0^2.
$$
Por (MartingalaFisica) y la estimación de incrementos de $C$, también
$\|\mathcal A_{b_2}-\mathcal A_{b_1}\|_2\le C H_0$.
Como $\mathcal A$ no decrece, Doob aplicado a $\mathcal L$ en el intervalo da
$$
       \left\|\sup_{b_1\le u\le b_2} C_u^+\right\|_2\le C H_0
$$
incluidos los valores previos. Para las predicciones $h_w^+$ con $b_1<w\le b_2$ vale la misma cota del máximo en segunda norma. Se dominan por las predicciones de ese único supremo respecto de la lista creciente de informaciones $\mathcal D_i$ y se vuelve a usar Doob. El número aleatorio de épocas es conocido desde $\mathcal D_{-1}$.

En (CargaRevelada), cada pérdida de cuadrado es a lo sumo $2h_w^+ d_w$. Al tomar esperanza del producto se puede reemplazar $d_w$ por $P_l(w-)$ por la definición condicional. La suma de estas últimas variables en el intervalo es el incremento de $\mathcal A$. Cauchy–Schwarz y las dos cotas de segunda norma anteriores pagan a lo sumo $C H_0^2$ por intervalo. El término terminal cuesta otro tanto por Jensen. Se necesitan $\lceil T/t_0\rceil$ intervalos, lo que prueba
$$
              \mathcal R(T,L,\epsilon)\le C T\epsilon^{3-\gamma}
                       \qquad(T\ge t_0).
$$
Esto demuestra la necesidad en (FilaMovil).

### 65.4. El fallo se detecta en las filas ya reveladas

En un fallo tomamos el récord y las constantes de (PremioEnBanda). Escribimos $s$ para la pendiente seleccionada, $\beta=c_s$, $d=H/R=R/t$, y fijamos según [energía en una corona](energia_corona.md) §4.2
$$
 \epsilon=\lambda_* d,\quad
 T_1=J\tau t,\quad n=\lceil8(D+1)JR\rceil,\quad
 i_0=\lfloor 3n/2\rfloor,\quad i_J=i_0+Jm .
$$
El parámetro $\lambda_*>0$ sólo modifica la separación de pendientes. El cobro vertical se mantiene activo. Con $\lambda_*$ pequeño fijo y después $J$ grande fijo imponemos la entrada y los puentes de esa referencia,
$$
 \begin{aligned}
 A&=\{V_l(0)+(g_{i_0}(0)+s i_0)^-\le JzH/4\},\\
 E&=\{\text{éxito en los }J\text{ puentes consecutivos de }
                           i_0\text{ a }i_J\}.
 \end{aligned}
$$
Son independientes y tienen probabilidades al menos $1/2,\pi^J$ para el récord avanzado. Por (InicialCorona) e (InferiorCorona) se puede fijar $J$ con ese control. $E$ utiliza sólo marcas en
$$
 \mathcal B=\{(x,u):0<u\le T_1,\quad n+R\le x-\beta u\le2n-R\}.
$$
Con $\sup_{u\le T_1}|N_u-\beta u|\le R$ esos caminos son admisibles. En $A\cap E$ y con ese reloj se tiene
$$
        g_{i_J}(T_1)+l i_J-T_1 v(l)-V_l(0)\ge J zH/2 .
 \tag{BandaAntes}
$$
En efecto al cobro de $J zH$ se le descuentan el costo de entrada y a lo sumo $C(\lambda_*+\lambda_*^2)JH$ por (CU), como en la referencia. Fijamos $J$ también con $T_1\ge t$.

Añadimos una duración $r t$ con $0<r\le1$ pequeño fijo y ponemos $T=T_1+r t$. Se elige $L$ **después de $r$** de modo que $L\lambda_* r> 32(D+1)J+4$. Para el récord avanzado $0<L\epsilon<\beta$. Definimos
$$
 F=\{\sup_{0\le u\le T}|N_u-\beta u|\le R,\
                           N''_T-N''_{T_1}>2n\}.
$$
Su probabilidad tiende a uno, por $T/R^2=O_J(1/H)$ y la media $L\lambda_* r R$ del segundo conteo. En $F$, todo punto de $\mathcal B$ tiene índice
$$
         0\le x-N'_u=x-N_u+N''_u\le2n+N''_{T_1}<N''_T .
$$
Así $A\cap E\cap F$ es medible en la información terminal del experimento. Es crucial dejar la duración adicional. En el propio tiempo $T_1$ las últimas marcas de la banda pueden seguir ocultas.

Comprobamos que esta prolongación no destruye la señal en esperanza. Para la demostración solamente realizamos una máscara terminal independiente, anclada en la posición $N_T$ con $a_{N_T}(T)=0$, y la propagamos libremente hacia atrás hasta $T_1$. Sea
$$
    \widetilde C_T=\max_{i\ge N_T}(g_i(T)+b_i(T))
                              +l N_T-Tv(l)-V_l(0).
$$
Su esperanza respecto de la máscara terminal, dado el dato físico completo, es $C_T$. Por (TuboMascara) en la escala del récord, salvo probabilidad $\le C_q (R_{rt}/n)^q$ el camino de la máscara desde $i_J$ durante la prolongación se aleja en todo momento de su característica a lo sumo $n/4$. Aquí se usa la versión con (TubBi) de §58, en el sitio determinista $i_J$. En $F$ ese camino queda estrictamente dentro del semieje, pues $i_J-\beta T_1\ge n+R$, $|\beta-c_l|rt\le\Gamma\lambda_*rR$ y $n/R$ es grande. Por (TranspuestaLibre) entonces
$$
          \max_{i\ge N_T}(g_i(T)+b_i(T))
                         \ge g_{i_J}(T_1)+b_{i_J}(T_1).
$$

En la misma construcción
$$
 B'= b_{i_J}(T_1)+l(N_T-i_J)-rt v(l)
$$
no tiene por qué ser pequeño en comparación con $H$ al realizar la máscara terminal. Hay una oscilación de esa entrada entre $N_T$ y el extremo característico lejano. Separamos
$$
  B'=A'+E',\qquad
  A'=a_{i_J+k}(T)-a_{N_T}(T)-l(i_J+k-N_T),
                      \quad k=\lfloor c_l rt\rfloor .
$$
Entonces $\mathbb E[A'\mid\text{datos físicos y olvidos}]=0$,
$\|\mathbf1_F A'\|_2\le C_J H$ por (EspBi) y
$\|(E')^-\|_2\le C B_{rt}$ por (CarBi) aplicada al reflejado y $b\ge a$. La primera cota de norma usa $|i_J+k-N_T|\le C_J R$ en $F$. En la segunda se cancelan las anclas. Para $r$ fijo y el récord avanzado, $B_{rt}\le r^{1/3}H$, $R_{rt}\le r^{2/3}R$.

Por otro lado, con $J$ ya fijado,
$$
       \|\mathbf1_A(\widetilde C_T)^-\|_2\le C_J H
                 \qquad(0<r\le1\text{ fijo}).
$$
Basta el candidato $N_T$, cuyo $b$ es no negativo. Para la parte negativa de $g_{N_T}(T)+sN_T-Tv(s)$ se repite la estimación por (LlegarFrontera) en §61.1 en segunda norma. El origen es independiente de la entrada y tiene segunda norma $O(R_T)$ por (DesvioFrontera) con la extensión a $T\ge t$. La entrada anclada domina en alturas a la ordinaria de pendiente $s$. Se aplica (EspBi) a ésta subdividiendo en ventanas de tamaño $R_T$ dado el origen. El costo restante es a lo sumo $JzH/4$ para $V_l(0)$ en $A$, más $O_K(\epsilon^2 T)$ y en segunda norma $O_K(\epsilon\sqrt T)$ por el conteo. Todos los costos son $O_J(H)$, uniformemente en $r$.

En el evento de tubo bueno usamos (BandaAntes) más $B'$, en el malo el mayorante de parte negativa. Al integrar sobre $A\cap E\cap F$, $A'$ se cancela si se toma en el evento completo. Por Cauchy–Schwarz, tanto al retirar el tubo malo en ese término como al pagar la parte negativa y la constante de (BandaAntes), el error total es $\le C_{J,q}H(R_{rt}/n)^{q/2}$. Queda
$$
 \mathbb E[\mathbf1_{A\cap E\cap F} C_T]
      \ge \mathbb P(A\cap E\cap F)\,JzH/2
                  -C B_{rt}-C_{J,q}H(R_{rt}/n)^{q/2}.
$$
La probabilidad es al menos $\pi^J/4$. Elegimos $r$ pequeño según esas constantes, luego $L$ como arriba, y sólo entonces avanzamos en el récord. El segundo miembro es $\ge c_*H$ con $c_*>0$ fijo. Por la medibilidad terminal, la misma cota vale con $\widehat C_T$. De (CargaRevelada) se obtiene
$$
             \mathcal R(T,L,\epsilon)\ge c_*^2 H^2 .
 \tag{RevelarEnFallo}
$$
Pero $T\epsilon^\chi\to\infty$ por §58.2 y $\epsilon^4 T^2\asymp H^2$. Esto contradice (FilaMovilDebil), completando la demostración. La equivalencia con (Objetivo) para el extremo es la de §54.1.

**Distinción entre los costos.** A $p=3$ las revelaciones son en número medio $L\epsilon T$ y el costo buscado de cada una en promedio es de orden uno. Se usa una fila que cambia de posición física muchas veces. Una trayectoria óptima puede salir y volver repetidamente a esa fila. La prueba por una sola entrada y una sola salida de [grupos de exclusión](grupos_exclusion.md) §15 para una fila física fija no se extiende mediante la sola sustitución del índice por $N'_u+i$.

### 65.5. Refuerzo sobre los cuadrados enteros

En [franjas móviles](franjas_moviles.md) §§1–6 se prueba que también es necesaria la cota suficiente sobre los cuadrados enteros de §65.1. Más precisamente, con $H_0,t_0$ de §65.3, la potencia da
$$
 \mathbb E\sum_{i<N''_T,\ i\ge0} z_i^2
      \le C_{K,L,p} H_0^2\lceil T/t_0\rceil,\qquad
 \mathcal R(T,L,\epsilon)\le C_{K,p} H_0^2 .
$$
La prueba de la segunda cota suma (CargaRevelada) con decaimiento por bloques de tiempo gracias a (PotencialMovil) y la deriva negativa. La primera requiere además controlar lo que se averigua tarde sobre el valor de $C$ en el comienzo del bloque. (ViejaFranja) lo hace con un acoplamiento en el que se renuevan las franjas alejadas por la derecha. La penalización en (CompararFranja) se obtiene inclinando una recta ordinaria de comparación en una cantidad pequeña respecto de $L\epsilon$. Esta prueba figura completa en la nota citada.

## 66. Dos corrientes independientes y un servicio común

**Teorema bajo (CU).** Sea $G(u)=g_0(0)-g_0(-u)$ para la historia del semieje vertical de §64. Tomemos, independientemente de $G$ y entre sí, dos corrientes $X_1,X_2$ del equilibrio ordinario a pendiente $l=s-\epsilon$, leídas en dirección de su propia evolución, con $X_a(0)=0$. Sea $J_a$ la parte entera de la primera edad que maximiza $X_a(u)-G(u)$ en $u\ge0$. Se toman trayectorias continuas a derecha en edades. El origen es ordinario y se usa la misma función de servicio en ambas pruebas. Entonces, localmente uniformemente,
$$
 \boxed{\displaystyle
    \text{potencia }p\quad\Longleftrightarrow\quad
    \mathbb P(J_1=J_2)
       =\mathbb E\sum_{j\ge0}\mathbb P(J_1=j\mid G)^2
                               \le C_K\epsilon^{3-\gamma}.}
 \tag{DosEdades}
$$
No se afirma que $G$ sea una corriente ordinaria del sistema completo. Los índices de aquí tampoco son las primeras discrepancias de (Objetivo).

**Demostración y dependencias.** Usamos dos notas con las pruebas completas, [cola independiente](cola_independiente.md) §8 y [coincidencia de corrientes](coincidencia_corrientes.md) §§1–6. Indicamos los pasos para pasar de (UnaFila) a (DosEdades).

1. Con $Q_l=\sup_{u\ge0}(X_1(u)-G(u))$ y $\mathcal P$ el reloj de la fila observada de $X_1$, sea $W_l=\mathbb E[Q_l\mid G,\mathcal P]-\mathbb E[Q_l\mid G]$. El paso desde revelar la fila física cero a revelar la uno usa (EnergiaPorFila) en $k=0$. Se pierde en norma a lo sumo $C_{K,\delta}\epsilon^{1-\delta}$ por (EmpateReflejado) y los momentos del sobrepaso. En la representación con fila uno se retira el candidato $g_0(0)+a_0(0)$ conservando $g_0(0)+a_1(0)$. El costo en el máximo es a lo sumo $S^+$. Queda (RelojReflejado), que compara $\|\mathcal I_\epsilon\|_2$ con $\|W_{s-\epsilon}-W_{s-2\epsilon}\|_2$ al costo indicado, usando la misma $\mathcal P$ en las dos predicciones.
2. Así la cota para $W_{s-\epsilon}$ sola implica (UnaFila). Para la otra dirección se suman las diferencias en norma acercándose a $s$ por mitades. El límite se anula porque el supremo a pendiente idéntica es infinito, por (EscaparMascara) y el orden, y el cambio de un prefijo finito del reloj deja de afectar la corriente a partir de una edad finita con probabilidad que tiende a uno al crecer la edad, por [G] (OriM). El límite es invariante al remuestrear cualquier prefijo y centrado dado $G$. Véase (BorrarPrefijo). Se obtiene (UnaCorrienteReflejada).
3. Para comparar $\mathbb E W_l^2$ con la coincidencia se trabaja primero en $[0,n)$, $n$ entero. Se comparte entre las réplicas una tasa $t\in[0,1]$ del reloj propio y se deja independiente todo lo demás salvo el servicio. Si $F(t)$ es la probabilidad de coincidencia así obtenida, (CandidatosCoincidentes) acota por $C(1+z)^d F(t)$ el número esperado de celdas que en ambas pruebas contienen candidatos a déficit a lo sumo $z$. El costo de un fallo local se estima por reemplazo en cajas crecientes en relación con ese mismo mayorante, antes de absorberlo con el ensayo de elevación en las filas estrictamente anteriores. Al insertar simultáneamente una marca en los dos relojes, para que cambien ambos ganadores hay que tener tales candidatos en la celda de la inserción, con un costo aleatorio controlado por (DuracionCoincidencia). En (DerivarCoincidencia) la derivada es una integral de productos de cambios por inserción. Resulta $|F'(t)|\le C_K F(t)$ y $\mathbb E W_l^2\le C_K F(0)$ para los datos truncados.
4. A la inversa, basta el primer grado de Poisson. Si $D(y,G)$ es la ganancia media del máximo neto al agregar una marca en el tiempo $y$ de la corriente, dado $G$, entonces
$$
       c_K F(0)\le\mathbb E\int_0^n D(y,G)^2\,dy
                                      \le\mathbb E W_l^2 .
$$
En efecto, en una proporción positiva de las coincidencias las dos realizaciones tienen cada una un intervalo de largo fijo después del ganador y dentro de su celda, sin salto de servicio. Para eliminar las excepciones se usa (CajaCoincidencia) para los dos relojes y el reloj físico de servicio. Una inserción en cada uno de esos intervalos eleva el máximo en al menos uno. Cauchy en cada celda da la primera desigualdad sin pedir que los dos intervalos se intersecten. La segunda es la proyección ortogonal en las integrales simples compensadas del reloj propio, condicional en $G$. Los máximos a separación fija tienen segunda norma finita y los primeros ganadores se estabilizan al agotar la semirrecta. Se concluye (CoincidirCorrientes), incluso con el primer grado, y por los dos pasos iniciales se obtiene (DosEdades). $\square$

**Otra ley de muestreo.** En [retraso de una etiqueta](retraso_etiqueta.md) §§1–4, la cola ordinaria de (ColaOrdinaria) se usa en dos pendientes directas $s,r$ con $r-s=s-l=\epsilon$ y una máscara de pendiente $l$. Para una unidad de discrepancia que se transmite en cero, bajo Palm **por unidad transmitida**, (Retraso) calcula cuánto demora en cruzar la misma etiqueta en los máximos transformados. El umbral usa el pasado de la corriente inferior, y la búsqueda usa el futuro de la superior, con el rango de la unidad y la marca ya insertada. (Edades) expresa el tiempo truncado a través del menor entre la diferencia de las cargas y el número de transmisiones recientes. (ContenidoEtiqueta) y (AjusteRetraso) prueban la equivalencia del ajuste en $\epsilon^{-\gamma}$ con la potencia $p$. La prueba telescopa las cargas recortadas en una lista finita de pendientes y elige la pareja por sus medias antes de observar la muestra. Esta ley Palm es distinta del origen de (DosEdades) y de Palm por eventos en §2.

**Pregunta.** Se necesita $\mathbb P(J_1=J_2)\le C_K\epsilon$ sin imponer la potencia cúbica. La posibilidad de eliminar por completo el reloj compartido y de usar sólo el primer grado son resultados parciales. No dan esa cota.

## 67. Dos registros opuestos y una ley de cruces en las pendientes

**Resultado bajo (CU).** Se puede medir la curvatura entre dos intervalos disjuntos de pendientes con dos registros que miran en sentidos opuestos. La tasa de un producto de dos variables locales en el corte de una marca queda determinada, aun si las máscaras de los dos registros tienen pendientes distintas. Las máscaras deben estar acopladas. Antes damos una verificación de la identidad de cruces con signo que también permite promediarlas por separado, con una corrección.

### 67.1. Una identidad por partes en una sola fila

Sean $U_i,V_i$, $i\in\mathbb Z$, dos campos de alturas con incrementos conjuntamente estacionarios en espacio y tiempo. Escribimos
$$
 D_i=U_{i-1}-U_i,\quad B_i=V_{i-1}-V_i,\qquad
 J_i(u)=U_i(u)-U_i(0),\quad K_i(u)=V_i(u)-V_i(0).
$$
En este apartado permitimos incrementos de signo cualquiera. Pedimos segundos momentos de los gradientes, variación total local de cada una de las dos corrientes con segundo momento finito y convergencia en segunda norma de $J_0(T)/T,K_0(T)/T$ a constantes $j,k$. Se usan trayectorias continuas a derecha con límites a izquierda. Entonces
$$
 \boxed{\displaystyle
 \mathbb E\left[\int_{(0,1]} B_1(u-)\,dJ_0(u)
                -\int_{(0,1]}D_0(u)\,dK_0(u)\right]
                       = j\,\mathbb E B_1-k\,\mathbb E D_0 .}
 \tag{CruceConSigno}
$$
El primer integrando es anterior y el segundo posterior. No se exige adaptabilidad a una filtración, pues las integrales son de variación finita.

**Prueba.** En $[0,T]$, al formar $J_0(T)B_1(T)$, el primer término de la regla del producto es la primera integral hasta $T$. El segundo es la integral de $J_0(u)$ contra $dK_0-dK_1$. Por traslación espacial su media coincide con la de la integral contra $dK_0$ de
$$
       J_0(u)-J_{-1}(u)=D_0(0)-D_0(u).
$$
Así la media de la diferencia de integrales hasta $T$ es la de $J_0(T)B_1(T)-D_0(0)K_0(T)$. Dividimos por $T$ entero, aplicamos estacionariedad al primer miembro y Cauchy–Schwarz con la convergencia en segunda norma al segundo. Los productos en tiempo acotado son integrables por las hipótesis. $\square$

### 67.2. Las variables a uno y otro lado del corte

Para $y<z$ tomemos el directo ordinario $h^z$ y el reflejado $a^y$ con $b_j^y=\max(a_j^y,a_{j+1}^y)$. Los directos de distintas pendientes se acoplan en orden con las mismas marcas según [A]. Los reflejados se acoplan en orden con esas marcas leídas hacia atrás. En un instante ordinario las dos familias son independientes entre sí. Definimos los dos campos con pendiente media positiva
$$
       U_i^{z,y}=\max_{j\ge i}(h_j^z+b_j^y),\qquad
       V_i^{y,z}=-\max_{j<i}(h_j^y+b_j^z).
$$
Conservamos las anclas en la evolución de cada altura. Para fijar los datos de una marca insertada en $i$, usamos los directos anteriores y los reflejados posteriores. En la lista siguiente todos los símbolos del miembro derecho se evalúan en esos datos, cuya ley de gradientes coincide con la ordinaria. Para el campo de la derecha escribimos
$$
 \begin{aligned}
 J_>&=\max_{j>i}(h_j^z+b_j^y),\quad
 H_-=\max(h_i^z+1+b_i^y,J_>),\\
 H_+&=\max(h_{i-1}^z+1+b_i^y,H_-),\\
 A_i^{z,y}&=H_+-H_-,\qquad
 E_i^{z,y}=(h_{i-1}^z+b_{i-1}^y-H_+)^+ .
 \end{aligned}
$$
Para el de la izquierda ponemos
$$
 \begin{aligned}
 J_<&=\max_{j<i}(h_j^y+b_j^z),\quad
 L_-=\max(h_{i-1}^y+1+b_i^z,J_<),\\
 C_i^{y,z}&=L_--J_<,\qquad
 B_i^{*,y,z}=(h_i^y+1+b_i^z-L_-)^+ .
 \end{aligned}
$$
El asterisco distingue el valor previo en la marca del valor en un corte ordinario, no indica sesgo adicional.

En la marca física de $i$ sólo pueden cambiar $U_i,V_i$. En cualquier otro corte el par de filas de la trasposición está incluido entero o no aparece. El valor anterior de $U_i$ es $H_-$ y el posterior $H_+$. El gradiente posterior $D_i$ es $E_i^{z,y}$, porque $U_{i-1}$ incluye el candidato $h_{i-1}^z+b_{i-1}^y$ y el máximo nuevo. Para $V_i$ los valores son $-L_-$ y $-J_<$, y el gradiente previo $B_{i+1}$ es $B_i^{*,y,z}$. En particular las dos corrientes en esa fila tienen incrementos respectivos $A_i^{z,y}$ y $C_i^{y,z}$.

Ambos campos tienen densidad media $z-y$ y corriente media $v(z)-v(y)$. En efecto difieren de $h_i^z+b_i^y$ en el primero y de $-h_i^y-b_i^z$ en el segundo por restos estacionarios con momentos de todo orden a separación fija. Para cada máximo se suman las coronas en el semieje correspondiente, usando la deriva lineal y [F] (EspP) en la potencia previa. Para la izquierda se incluye el costo de excluir el índice $i$ con los momentos del vecino. La convergencia temporal en segunda norma para las corrientes se deduce de [I] (TubDos) y [F] (EspP) para los incrementos en un sitio físico, con el signo temporal opuesto para el reflejado. Las listas se localizan casi seguramente en cada intervalo acotado como en §57.1, usando las alturas de los extremos opuestos del intervalo. La variación de las corrientes tiene los segundos momentos pedidos, pues $A_i^{z,y}\le(\eta_i^z)^+$ y $C_i^{y,z}\le(1+b_i^z-b_{i-1}^z)^+$ en los datos mixtos. Se usa inserción en las marcas de la fila y Hölder con su conteo como en [cola independiente](cola_independiente.md) §6.2.

### 67.3. Un producto sin resta en intervalos ordenados

Sean $r<l_2$, $l_1<s$. Aplicamos (CruceConSigno) a $U^{s,l_1},V^{r,l_2}$ e insertamos la marca de la fila cero. Se tiene
$$
 \begin{aligned}
   \mathbb E[A_0^{s,l_1}B_0^{*,r,l_2}
                   -C_0^{r,l_2}E_0^{s,l_1}]
       &=(v(s)-v(l_1))(l_2-r)
                           -(s-l_1)(v(l_2)-v(r)).
 \end{aligned}
 \tag{CruceOpuesto}
$$
Si $l_2\le l_1$ se anula el segundo producto **muestra a muestra**. En efecto $C_i^{r,l_2}>0$ exige $1+b_i^{l_2}>b_{i-1}^{l_2}$. Por el orden en las pendientes de la máscara también $1+b_i^{l_1}>b_{i-1}^{l_1}$, que fuerza $E_i^{s,l_1}=0$. Resulta
$$
 \boxed{\displaystyle
    \mathbb E[A_0^{s,l_1}B_0^{*,r,l_2}]
       =\int_{l_1}^s\!\int_r^{l_2}(v'(x)-v'(y))\,dy\,dx ,
        \qquad r<l_2\le l_1<s .}
 \tag{DosRegistros}
$$
En sentido opuesto si $s\le r$ se anula el primer producto, pues $A_i^{s,l_1}>0$ exige $\eta_i^s>0$ mientras que $B_i^{*,r,l_2}>0$ exige $\eta_i^r<0$. Entonces el segundo producto tiene media igual a la integral con signo opuesto.

Para $r=l-\epsilon$, $l_2=l_1=l$, $s=l+\epsilon$, la media en (DosRegistros) está entre $\kappa\epsilon^3$ y $\Gamma\epsilon^3$ por (CU). Esta potencia cúbica es la de una tasa de cruces y **no** una cota de presión. El producto exige que el gradiente directo cambie estrictamente de signo entre $r$ y $s$ en esa fila.

### 67.4. Diferencias en los dos extremos

Fijemos $r_1<r_2\le l_2\le l_1\le s_1<s_2$. Por orden de los gradientes directos, $A^{s,l_1}$ aumenta en $s$ y $B^{*,r,l_2}$ disminuye en $r$. Para la primera propiedad se resta el puntaje de $h_{i-1}^s$ en $H_-$ y para la segunda se resta $h_i^r$ en $L_-$. Tomando diferencias en (DosRegistros) se obtiene
$$
 \boxed{\displaystyle
  \mathbb E[(A_0^{s_2,l_1}-A_0^{s_1,l_1})
            (B_0^{*,r_1,l_2}-B_0^{*,r_2,l_2})]
    =\int_{s_1}^{s_2}\!\int_{r_1}^{r_2}(v'(x)-v'(y))\,dy\,dx .}
 \tag{ExtremosRegistros}
$$
Si coincide una pendiente directa con la de su máscara se conviene valor cero para el factor individual correspondiente. La fórmula se extiende así por la identidad con un intervalo vacío, sin definir un máximo infinito a pendiente idéntica. Es notable que el resultado no depende de las dos pendientes interiores admitidas, aunque cambien las variables medidas.

En (DosEdades) las dos corrientes de prueba son independientes. Reemplazar aquí las máscaras acopladas por dos independientes, conservando el producto y su media, no está justificado. El orden usado para anular el segundo término de (CruceOpuesto) se perdería, y realizar dos evoluciones reflejadas independientes durante la losa tampoco conservaría las dos trasposiciones.

## 68. La corrección al promediar las máscaras por separado

**Identidad demostrada bajo (CU).** Conservamos $r<l_2$, $l_1<s$ de §67. Las máscaras son ahora independientes condicionalmente en el directo. Aparece una diferencia discreta de covariaciones en lugar de la cancelación de (DosRegistros).

### 68.1. Respuestas y derivas

Escribamos $\bar U_i,\bar V_i$ para los promedios en la máscara de $U_i^{s,l_1},V_i^{r,l_2}$ con el directo fijo, y análogamente $\bar D,\bar B,\bar A,\bar C$. En los gradientes se usa el instante ordinario, en particular $\bar B$ se calcula **sin** insertar marca. En las alturas fijamos el promedio de $b_j^l(u)$ en $jl-uv(l)$ por elección de la constante aditiva. Equivale a tomar cada vez un perfil reflejado ordinario de incrementos, sumar su altura media y promediar el máximo relativo. En las marcas las alturas promediadas sólo cambian por el directo.

Sean $p_i(x)$ la respuesta de $\bar U_i$ al insertar una marca directa en $x$ y $q_i(x)$ la de $-\bar V_i$. Son no negativas y, con los parámetros de cada lado,
$$
 \begin{aligned}
 p_i(x)&=\mathbf1_{\{x\ge i\}}\,
       \mathbb E_a(h_x^s+f(\eta_x^s)+b_x^{l_1}-U_i)^+,\\
 q_i(x)&=\mathbf1_{\{x<i\}}\,
       \mathbb E_a(h_x^r+f(\eta_x^r)+b_x^{l_2}+V_i)^+ .
 \end{aligned}
$$
Entendemos que se integra la parte positiva y se resta el máximo antes de insertar. Para casi todo directo,
$$
       \sum_x p_i(x)=v(l_1)+\bar A_i,\qquad
       \sum_x q_i(x)=v(l_2)-\bar C_i .
 \tag{DosDerivas}
$$
En ambos máximos sin signo la suma de las respuestas a las marcas **reflejadas** es la velocidad reflejada. En efecto evolucionar el perfil reflejado frente al directo fijo conserva sus incrementos en ley y agrega esa velocidad al ancla en su propio tiempo. Para intervalos finitos se obtiene la igualdad por compensación, incluyendo la marca inmediatamente a la derecha del último índice. Las respuestas directas coinciden con las reflejadas cuando entran ambas filas de la trasposición. En $x=i$ la diferencia entre respuesta directa y reflejada vale $A_i$ para el máximo de la derecha y $-C_i$ para el de la izquierda. En el extremo de truncamiento queda una marca de borde cuya contribución tiende a cero.

Para detallar este límite, se conserva como candidato fijo el punto $i$ a derecha e $i-1$ a izquierda. Una ganancia en $x$ requiere que un puntaje de $x$ o $x-1$ alcance el del candidato fijo tras sumar a lo sumo uno más los módulos de un número fijo de gradientes vecinos directos y reflejados. La ganancia está acotada por el mismo costo local. A separaciones fijas la probabilidad de ese alcance es $O_m((1+|x-i|)^{-m})$ para todo $m$, por la deriva, [F] (EspP) con la potencia previa y momentos locales. Sirve también en el extremo de truncamiento. Por Hölder los mayorantes aleatorios son sumables en toda norma finita. Esto prueba (DosDerivas) al pasar al límite, al igual que en §56.1.

Los campos promediados satisfacen las hipótesis de §67.1. Los gradientes y las corrientes cumplen los mismos controles de momentos y convergencias por Jensen y §67.2. Para la variación en tiempo acotado se suman las ganancias de los prefijos y la deriva determinista del ancla. Las sumas convergen en segunda norma por compensación, isometría y los mayorantes anteriores, también en la norma del supremo en un intervalo fijo por la desigualdad maximal. Esto da las versiones continuas a derecha, con derivas continuas $-v(l_1),v(l_2)$ y saltos $p_i(x),-q_i(x)$. Las derivas totales previsibles son por tanto $\bar A_i,\bar C_i$. Se usa sólo la filtración de los directos.

### 68.2. Desplazar el segundo corte

Sea
$$
 \begin{aligned}
 W&=(v(s)-v(l_1))(l_2-r)-(s-l_1)(v(l_2)-v(r)),\\
 R(m)&=\mathbb E\sum_x p_0(x)q_m(x),\\
 T(m)&=\mathbb E[\bar A_0\bar B_{m+1}-\bar D_0\bar C_m].
 \end{aligned}
$$
Entonces
$$
 \boxed{\displaystyle T(m)=W+R(m)-R(m+1),\qquad m\in\mathbb Z .}
 \tag{CrucePromediado}
$$
En particular $T(m)=W$ para $m<0$, mientras que $T(0)=W-\mathbb E[p_0(0)q_1(0)]$.

**Prueba.** Aplicamos (CruceConSigno) a $\bar U_i,\bar V_{i+m}$. Tomar los dos integrandos anteriores daría $T(m)$ por (DosDerivas). Para el segundo hay que añadir con su signo el producto de los saltos
$$
  -\mathbb E\sum_x(p_{-1}(x)-p_0(x))(-q_m(x))
       =R(m+1)-R(m),
$$
por traslación. Las series son integrables por §68.1. Queda la fórmula, pues $R(m)=0$ para $m\le0$. $\square$

Para $m>0$, $R(m)$ es no negativo y decrece más rápido que cualquier potencia de $m$ **a separaciones fijas**, ya que cada sumando exige responder a distancia al menos $(m-1)/2$ de alguno de los cortes. Por ejemplo
$$
     \sum_{m\ge1}(T(m)-W)=R(1).
$$
No se infiere signo de los sumandos por separado. El desplazamiento $m=0$ ya tiene una corrección, aunque $\bar U_0,\bar V_0$ respondan en conjuntos disjuntos de filas. El gradiente $\bar D_0$ usa además la fila $-1$.

Para los intervalos adyacentes de §67.3, (CrucePromediado) da
$$
 \mathbb E[\bar A_0\bar B_1]+\mathbb E[p_0(0)q_1(0)]
     = W+\mathbb E[\bar D_0\bar C_0] .
 \tag{CostoSeparar}
$$
Sólo $W$ está acotado aquí por $C_K\epsilon^3$. En particular no se ha probado que el costo al separar las máscaras tenga ese orden.

## 69. Un concurso en una ventana de la recta, a pendientes iguales

**Teorema bajo (CU).** Tomemos un perfil directo ordinario $h$ y un reflejado ordinario independiente $a$ de **la misma pendiente** $s$. Se observan en un corte fijo. Escribimos $b_j=\max(a_j,a_{j+1})$ y
$$
 P_n(h)=\mathbb E_a
   \left(1+\max(h_{-1},h_0)+b_0-
                    \max_{-n\le j\le n}(h_j+b_j)\right)^+,\qquad n\ge1 .
$$
Se promedia la parte positiva. Para $2<p\le3$ y $\gamma=(p+1)/(p-1)$ se tiene, localmente uniformemente,
$$
  \boxed{\displaystyle
      \text{potencia }p
       \quad\Longleftrightarrow\quad
     \mathbb E_h P_n(h)^2\le C_{K,p}n^{-3/\gamma}.}
 \tag{CentroRecta}
$$
La ley del directo es la de la recta completa. No hay pared, origen Palm, torsión ni diferencia de pendientes en el concurso. La reducción es parcial. Queda por probar la cota $C_K n^{-3/2}$ sin suponer la potencia cúbica.

### 69.1. Un intervalo móvil finito

Sea $c=v'(s)$ y $k(u)=\lfloor cu\rfloor$, admitiendo también una traslación espacial entera fija. En un tramo determinista $[a_*,b_*]$ se inicia en
$$
             I_u=[k(u)-4m,k(u)+4m]\cap\mathbb Z
$$
el directo $g$ desde la restricción del equilibrio completo $h(a_*)$ a $I_{a_*}$, con la misma ancla. Se retienen los caminos que permanecen en los intervalos. En la izquierda sólo se cobra verticalmente, en cada cambio de intervalo se elimina el sitio izquierdo y el sitio que se agrega recibe altura $-\infty$. En las marcas interiores se actúa con la regla ordinaria, dando $-\infty$ si faltan ambos orígenes. Se puede quedar sin candidatos a plazos largos. A continuación sólo se usa este proceso hasta una parada en que queda al menos uno. Tenemos $g\le h$ con los relojes comunes.

Para trámites de protección, fijamos un conjunto determinista de marcas posibles $\mathcal B$ contenido en $|x-k(u)|\le m$. Puede ser vacío. Formamos otro directo **completo** $h^\circ$ desde $h(a_*)$ borrando todas las marcas de $\mathcal B$. En cada tiempo del tramo preguntamos si en cada uno de los dos corredores
$$
       -3m\le x-k(u)\le-2m,\qquad
        2m\le x-k(u)\le3m
$$
existe un camino óptimo de $h^\circ$ desde la entrada hasta algún sitio del corredor que haya permanecido en él durante todo el tramo transcurrido. Es equivalente a comparar los valores con los de la evolución restringida al respectivo corredor. La condición vale al inicio, es adaptada, depende sólo de la entrada y de los relojes exteriores a $\mathcal B$, y sólo puede perderse en una marca o un cambio de intervalo. En efecto los prefijos de esos caminos tienen la misma propiedad. Consideramos $m\ge10$. Tomamos $\sigma$ el primer fallo, con tope $b_*$, y llamamos éxito a que la condición valga hasta $b_*$ inclusive. Se usa la filtración física usual con la entrada dada de antemano.

En el éxito y hasta cualquier tiempo anterior al primer fallo,
$$
     g_x(u)=h_x(u)\qquad (|x-k(u)|\le 2m-1).
 \tag{ProtegerCentro}
$$
En efecto tomemos a ese tiempo una pareja de caminos del ensayo y un óptimo completo con las marcas reales al destino central. Cada tramo que transcurre fuera del espacio entre los dos caminos puede reemplazarse por el segmento correspondiente de la barrera que cruzó. Los cambios de orden implican encuentro porque las trayectorias son de saltos unitarios en un único reloj a la vez. En un encuentro se corta en el vértice común antes o después de la marca, respetando a qué tramo corresponde el cobro. Los tramos exteriores no consultan ninguna marca de $\mathcal B$, ni en sus extremos sobre las barreras. El segmento de barrera es óptimo entre esos dos puntos en el ambiente borrado, y cobra exactamente lo mismo en el ambiente real. Si el camino viene inicialmente del exterior, se usa en el primer encuentro el prefijo de barrera, óptimo con la entrada completa. Estas sustituciones no bajan el puntaje, conservan los cobros entre las barreras y dan un camino admisible para $g$. Esto prueba la igualdad, aun con múltiples salidas y retornos. Los óptimos usados están bien definidos por el cono finito de Poisson y la construcción puede hacerse simultáneamente entre épocas de cambio de las listas en los intervalos.

Para acotar la probabilidad de fallo basta encontrar en el **completo sin borrados** óptimos en los dos corredores hasta sus sitios medios terminales. Al borrar, los premios de esos óptimos no cambian y ningún rival aumenta. En particular, para longitud $w=b_*-a_*\ge1$, si se dispone de la potencia $p$, por [I] (TubDos)
$$
          \mathbb P(\text{fallo})\le C_q(w^\xi/m)^q,\qquad
              \xi=(p+1)/(2p).
 \tag{FalloCentro}
$$
Se cambia la constante por el redondeo y cuando el radio no excede la escala típica. En un récord de fallo de potencia vale la cota $C_q(R_w/m)^q$ para las duraciones de [I] (TubBi).

### 69.2. Potencial y costos hasta la parada

Usamos una máscara independiente ordinaria de pendiente $s$, de ancla $a_0=0$ y sólo su promedio. Ponemos
$$
   F(u)=\mathbb E_a\max_{x\in I_u}(g_x(u)+b_x),\qquad
   C(u)=F(u)-F(a_*)-(u-a_*)v(s).
$$
Al primer fallo sigue habiendo candidatos centrales, pues la marca de fallo no disminuye las alturas y en un cambio de intervalo se conserva el sitio central anterior. En particular $F$ se puede calcular hasta $\sigma$. Denotemos por $p_x(u)$ la ganancia media del máximo al insertar una marca del directo en $x$, con los datos anteriores, cero fuera del intervalo. Entonces
$$
    C(u\wedge\sigma)=M(u)-A(u),\qquad
    M(u)=\sum_x\int_{(a_*,u\wedge\sigma]}p_x(v)\,d\widetilde N_x(v),
       \qquad A\text{ no decreciente},\quad A(a_*)=0.
 \tag{PararCentro}
$$
Los $\widetilde N_x$ son los relojes físicos compensados. En efecto, para un perfil finito fijo que admite $-\infty$ y con al menos un candidato, la suma de las ganancias medias al actualizar la máscara es $v(s)$ por estación de sus incrementos y media del ancla. Son sólo las marcas del intervalo y la del vecino derecho. Las de dentro coinciden por trasposición con las ganancias directas, incluida la vertical del sitio izquierdo. Queda fuera una ganancia no negativa. Al cambiar de intervalo el máximo sólo puede bajar. Esto prueba la fórmula y $0\le\sum_xp_x\le v(s)$ hasta la parada. La inclusión de la marca de fallo usa el indicador previsible de $(a_*,\sigma]$.

En particular, si $x$ es de la banda central $|x-k(u)|\le m$ y $1\le n\le m-1$, se tiene
$$
     p_x(u)\le P_n(\tau_x h(u-))\qquad (u\le\sigma)
 \tag{DominarCentro}
$$
para casi todo tiempo, con $\tau_x h$ el perfil trasladado al sitio $x$. En efecto coinciden los candidatos en la ventana y las dos alturas de la actualización por (ProtegerCentro), mientras que en $F$ hay además otros competidores. Para el sentido opuesto, si $n\ge5m$, en ese mismo rango
$$
     p_x(u)\ge P_n(\tau_x h(u-)).
 \tag{CubrirCentro}
$$
Ahora todo el intervalo pertenece a la ventana, sus candidatos son a lo sumo los del completo y la actualización central sigue coincidiendo. La máscara se puede trasladar en ambos argumentos porque la ganancia no cambia al añadir una constante.

### 69.3. Oscilaciones ordinarias y la parada

Escribimos $\alpha=2/(p+1)$ y $Y_x(u)=h_x(u)+s x-u v(s)$. Si se dispone de la potencia $p$ y $1\le w\le C m^{1/\xi}$,
$$
  \left\|\sup_{a_*\le u\le b_*}\ \max_{x\in I_u}
      |Y_x(u)-Y_{k(a_*)}(a_*)|\right\|_q\le C_q m^\alpha .
 \tag{CajaCentro}
$$
Para verificarlo, reparametrizamos $x=k(u)+j$, $|j|\le4m$. A tiempo fijo la norma de un incremento está acotada por $C_q |j-j'|^\alpha$ por [F] (EspP). A $j$ fijo cuesta $C_q(1+|u-u'|)^{1/p}$ por [I] (TubDos) y el error de redondeo de un gradiente. Dentro de una unidad temporal el supremo de los incrementos a $j$ fijo tiene todos los momentos, por monotonía temporal en cada fila, a lo sumo un cambio de fila y momentos locales en las marcas. Se puede usar compensación y Hölder con el conteo. Usando mallas diádicas en ambas coordenadas, redondeando el espacio a enteros y congelándolo al cubrirlos, el mayor incremento al nivel $d$ hasta tener paso temporal a lo sumo uno y cubrir los enteros cuesta en norma $q$
$$
        C_q 2^{2d/q}\left(m^\alpha 2^{-d\alpha}
                       + w^{1/p}2^{-d/p}+1\right).
$$
Se pueden congelar las dos mallas por separado. Para los últimos tramos de tiempo usamos el control de una unidad en $O((1+w)m)$ celdas. La suma está acotada por $C_q m^\alpha$ elevando $q$ antes de usarla, pues $w^{1/p}\le C m^\alpha$.

Se deduce
$$
         \left\|\sup_{a_*\le u\le b_*}|C(u\wedge\sigma)|\right\|_q
                    \le C_q m^\alpha .
 \tag{PotencialCentro}
$$
Arriba usamos $g\le h$, (CajaCentro) y el máximo centrado de la máscara respecto de su ancla local en $k(u)$, de primera norma $O(m^\alpha)$ por [F] (EspP). Se tiene $\mathbb E a_{k(u)}=s k(u)$. Abajo basta evaluar en el centro donde vale (ProtegerCentro), pues $\mathbb E b_x\ge sx$. En la parada se puede evaluar en el sitio central inmediatamente anterior con su altura anterior, que no pudo disminuir en esa misma fila. Para $F(a_*)$ valen ambos controles.

Usaremos también esta versión en el récord de §60 con $a_*=0$, $k(0)=0$, $w=J\tau t$, $J\tau\ge1$ y $m=\lceil C_0 J R\rceil$ para $C_0\ge1$ fijo. Para todo $J$ grande fijo, en el récord avanzado,
$$
       \left\|\sup_u |C(u\wedge\sigma)|\right\|_q
           +\|F(0)-h_0(0)\|_q\le C_q J^{2/3}H ,
 \tag{CajaCentroBi}
$$
con $C_q$ independiente de $J$. En efecto, para $\ell\le 10m$ mayor que $R_{u_0}$, $u_0=H^{1/1000}$, usamos [I] (EspBi) a radio $\ell$. Al variar el radio por un factor $\lambda\ge1$, la escala de altura aumenta entre $\lambda^{1/2}$ y $\lambda^{2/3}$ por (EscBi). Así en el encadenamiento espacial el costo del nivel $d$ por incremento es $\le C_q J^{2/3}H\,2^{-d/2}$ hasta la escala mínima, ajustando el radio por constantes para el redondeo. En el tiempo se usa [I] (CarBi) a pasos mayores que $u_0$, con $B_w\le C\sqrt J H$ y $B_{w2^{-d}}\le 2^{-d/3}B_w$. Se paran las dos mallas al llegar a los respectivos mínimos. En las últimas cajas basta la suma de módulos de gradientes y los incrementos temporales unitarios, en una región que por caja tiene $O((1+u_0)^2)$ sitios y tiempos enteros, pues $R_{u_0}\le u_0$ y el centro se mueve a velocidad menor que uno. Los máximos locales en las unidades de tiempo tienen todos los momentos. El número total de sitios y tiempos enteros es $O_{J,C_0}(H^6)$ ya que $t\le H^3$ en el récord avanzado. El costo final en norma, tomando primero un orden $q'$ arbitrariamente grande, es $O_{J,C_0,q'}(H^{2/1000+6/q'})=o(H)$. Esto prueba la versión de (CajaCentro) y luego (CajaCentroBi) del mismo modo que (PotencialCentro).

### 69.4. Necesidad sin pérdida de potencia

Suponemos la potencia $p$. Primero, en el rango de (PotencialCentro), sea
$$
       Q(u)=\int_{a_*}^{u\wedge\sigma}\sum_xp_x(v)^2\,dv .
$$
Entonces
$$
            \|Q(b_*)\|_2\le C m^{2\alpha}.
 \tag{CuadradoCentro}
$$
Damos los detalles para que el uso posterior en sucesos dependientes de los mismos relojes sea explícito. Escribimos $C^*=\sup_u|C(u\wedge\sigma)|$ y $M^*=\sup_u|M(u)|$. A parámetros finitos hay momentos de todo orden, pues los integrandos están acotados y el conjunto de filas recorridas es finito. Para $A$ de (PararCentro),
$$
  A(b_*)^4\le4\int_{(a_*,b_*]} A(u)^3\,dA(u)
   =4\int_{(a_*,b_*]} A(u)^3\,dM(u)
          -4\int_{(a_*,b_*]} A(u)^3\,dC(u\wedge\sigma).
$$
$A$ es continuo salvo en tiempos deterministas de cambio de intervalo y sus saltos allí no coinciden con los de $M$. Por tanto la primera integral es centrada, usando $A(u-)$ en su lugar. Por partes la última integral tiene módulo $\le 2 C^* A(b_*)^3$. Resulta $\|A(b_*)\|_4\le 8\|C^*\|_4$, luego $\|M^*\|_4\le9\|C^*\|_4$. Por continuidad de $Q$, Fubini e isometría condicional,
$$
 \mathbb E Q(b_*)^2
   =2\mathbb E\int_{a_*}^{b_*}(Q(b_*)-Q(u))\,dQ(u)
   =2\mathbb E\int_{a_*}^{b_*}(M(b_*)-M(u))^2\,dQ(u)
   \le8\mathbb E[(M^*)^2 Q(b_*)].
$$
La segunda igualdad usa que la densidad temporal de $Q$ es previsible. Cauchy y (PotencialCentro) dan (CuadradoCentro).

Fijemos ahora $m=\lfloor n/6\rfloor\ge10$ y $T=m^{1/\xi}$. En $[0,T]$ queremos controlar
$$
       Z=\int_0^T\sum_{|x-k(u)|\le m} P_n(\tau_x h(u-))^2\,du .
$$
Usamos $\mathcal B$ vacío. Para cada intervalo diádico $D$ de $[0,T]$ de largo al menos uno reiniciamos la construcción en su extremo izquierdo con la restricción del mismo proceso completo en ese instante. Se mantiene $k(u)=\lfloor cu\rfloor$. Llamemos $Q_D$ al costo parado y $G_D$ al éxito. Si $G_D$ vale, la porción de $Z$ en $D$ es a lo sumo $Q_D$ por (CubrirCentro). En caso contrario dividimos y usamos la misma regla en ambas mitades, hasta el nivel de longitudes $[1,2)$. En ese nivel final, en caso de fallo, usamos el costo real de $Z$ en el intervalo, a lo sumo $C m$ porque $P_n\le v(s)$ por la misma trasposición finita de §69.2.

El costo esperado del primer intervalo es $O(m^{2\alpha})$ si contamos $Q_{[0,T]}$ incluso en fallo. En el nivel $d\ge1$ con largo al menos uno basta cargar cada $Q_D$ sobre la excepción del padre. Por Cauchy, (CuadradoCentro) y (FalloCentro) el costo esperado total de ese nivel es
$$
             \le C_q m^{2\alpha} 2^d\,2^{-(d-1)\xi q/2}.
$$
El costo extra de los fallos finales es $O_q(T m^{1-q})$. No se condiciona una estimación de tubos ni una isometría en el fallo del intervalo anterior. Sumamos con $q$ grande. Por estacionariedad de los incrementos en la recta
$$
       T(2m+1)\,\mathbb E P_n^2=\mathbb E Z
               \le C m^{2\alpha}.
$$
Como $2\alpha-1-1/\xi=-3/\gamma$, esto prueba la necesidad para $n$ grande, y los demás casos se cubren por acotación.

### 69.5. Suficiencia por una banda interior

Supongamos que falla la potencia $p$ en un compacto. Tomamos el récord de §60 con sus constantes de (PremioEnBanda). Para evitar conflicto escribimos $m_0$ para el desplazamiento de ese puente, y fijamos
$$
     T=J\tau t,\quad k(u)=\lfloor cu\rfloor,\quad
     m=\lceil 8(D+1)JR\rceil,\quad n=\lfloor m/2\rfloor .
$$
La banda $\mathcal B$ comprende $|x-k(u)|\le m$ en $0<u\le T$. Iniciamos la construcción a tiempo cero con $h_0(0)=0$. Sea $E$ la concatenación de $J$ éxitos de (PremioEnBanda), desde cero a $Jm_0$ en tiempo $T$. Los caminos completos de esos éxitos están en la banda por la elección del ancho. $E$ es creciente en las marcas de $\mathcal B$ y $\mathbb P(E)\ge\pi^J$. La parada $\sigma$ y el éxito $G$ de la protección se determinan sin usar esas marcas. Por (FalloCentro), en su versión del récord, $R_T/m\le C J^{-1/4}$ y por tanto $\mathbb P(G)\ge 3/4$ tomando $J$ grande antes de avanzar en la sucesión.

En $G\cap E$, como $\sigma=T$ y $\mathbb E b_{Jm_0}\ge sJm_0$,
$$
                       C(\sigma)\ge J z H-F(0).
$$
Para controlar el costo en $G^c$ fijamos la entrada y todos los relojes exteriores a la banda. Al añadir marcas dentro de la banda, $g$ aumenta o se conserva a tiempo fijo, y el instante de parada ya está fijado. Por la asociación de los puntos de Poisson,
$$
    \mathbb E[\mathbf1_E\mathbf1_{G^c} C(\sigma)^-]
         \le\mathbb P(E)\mathbb E[\mathbf1_{G^c} C(\sigma)^-].
$$
Basta condicionar en conteos de celdas finitas y refinar como en [franjas móviles](franjas_moviles.md) §7.3. Por independencia de $E$ frente a la entrada y $G$, (CajaCentroBi) y (PararCentro),
$$
    \mathbb E[\mathbf1_E M(T)]
       \ge \mathbb E[\mathbf1_E C(\sigma)]
       \ge\mathbb P(E)\big(3JzH/4-C J^{2/3}H\big)
       \ge c_J H
 \tag{SenalCentro}
$$
para $J$ grande fijo y el récord avanzado. Importa que ambos costos conserven el factor $\mathbb P(E)$.

Al multiplicar la martingala por $\mathbf1_E$, las integrales fuera de la banda tienen media cero. Se pueden revelar todas las marcas de $\mathcal B$ al inicio y compensar las demás, incluidos los indicadores previsibles de la parada. Para la integral en la banda volvemos a la filtración ordinaria. Cauchy, isometría, (DominarCentro) y estacionariedad dan
$$
        c_J^2 H^2\le
        \mathbb E\int_0^{T\wedge\sigma}
                 \sum_{|x-k(u)|\le m}p_x(u)^2\,du
        \le T(2m+1)\mathbb E P_n^2 .
$$
Con $d=H/R$ se tiene $H^2/(tR)=d^3$ y $n d^\gamma\to\infty$ por (RecBi). Resulta $\mathbb E P_n^2\ge c'_J d^3$, incompatible con la cota en (CentroRecta). Se probó la suficiencia, con el orden de parámetros indicado y las ampliaciones de [I] §7. En el extremo, el paso de la potencia tres a (Objetivo) está en [I] (Vacio) o §54.1. $\square$

### 69.6. Formulación sin amplitudes y tres perfiles de una sola ley

Sean $h,h^1,h^2$ tres directos independientes con gradientes de ley ordinaria $\mu_s$. Para $d=1,2$ pongamos
$$
  L_d(n)=\max\operatorname*{arg\,max}_{-n\le j\le n}
       \{h_j+\max(h^d_{-j},h^d_{-j-1})\}.
$$
Entonces
$$
 \boxed{\displaystyle \text{potencia }p
          \quad\Longleftrightarrow\quad
       \mathbb P\{L_1(n)=L_2(n)=0\}\le C_K n^{-3/\gamma}.}
 \tag{TresRectas}
$$
También se puede exigir la cota $C_K n^{1-3/\gamma}$ para $\{L_1(n)=L_2(n)\in[-n/2,n/2]\}$. Las dos expresiones no preguntan por la coincidencia junto a los extremos.

**Prueba.** La reflexión da las máscaras de §69. Definimos $\pi_j(h)=\mathbb P(L_1(n)=j\mid h)$ para esta ventana. Por [coincidencia espacial](coincidencia_espacial.md) §1 (PremioPonderado) y la prueba de §2 en un intervalo finito, para $b>1$ arbitrario,
$$
      \pi_0(h)\le P_n(h)\le C_b
                      \sum_{|j|\le n}(1+|j|)^{-b}\pi_j(h).
$$
Se usa integralidad para la contribución de $h_0$. Para la de $h_{-1}$ se tiene $b_0-b_{-1}\le (a_1-a_0)^+$ y se usa (PremioPonderado) alrededor de $-1$ con el gradiente trasladado. Las constantes usan sólo la potencia previa. El costo de $|j|>n/2$ en la última suma es $O(n^{-b})$. Para $|j|\le n/2$, ser último ganador implica serlo en la ventana de radio $\lfloor n/2\rfloor$ centrada en $j$. Trasladando, la segunda norma de $\pi_j$ es a lo sumo la de la probabilidad condicional central en esa ventana menor. Basta tomar $b=2$ y aplicar la desigualdad triangular en segunda norma. Por independencia condicional $\mathbb E\pi_j^2=\mathbb P(L_1(n)=L_2(n)=j)$. Esto prueba (TresRectas) y la cota sumada. Para el regreso desde ésta, a cada $|j|\le n/2$ la ventana original queda incluida en la de radio $2n$ centrada en $j$. Por tanto cada sumando es al menos la probabilidad central a radio $2n$. Se divide por el número de sitios y se usa monotonía en el radio. $\square$

En particular basta acotar la probabilidad de que para ambos $d$, en toda la ventana, $h_j+h^d_{-j}\le h_0+h^d_0$, por $C_K n^{-3/2}$. En efecto en cada máximo que gana en cero se elige allí una de las dos ramas y se conservan sólo los competidores de esa rama. Las cuatro combinaciones tienen la misma probabilidad por traslación separada de los perfiles. La recíproca se prueba en §70.

## 70. Retirar el vecino en las tres rectas

**Resultado bajo (CU).** La condición suficiente al final de §69 es también necesaria. No hace falta elegir un ganador en los empates. Con tres perfiles ordinarios independientes $h,h^1,h^2$ de pendiente $s$, definimos
$$
   E_n=\{h_j+h^d_{-j}\le h_0+h^d_0
                    \text{ para }d=1,2,\ -n\le j\le n\}.
$$
Se tiene, localmente uniformemente,
$$
    \boxed{\displaystyle
       \text{potencia }p\quad\Longleftrightarrow\quad
       \mathbb P(E_n)\le C_{K,p} n^{-3/\gamma}.}
 \tag{DosSumas}
$$
La prueba del sentido nuevo no compara los gradientes máximos en una ventana de tamaño creciente. Usa una sola fila elegida en un corte anterior, de modo que un reloj fresco pueda transferir el mejor puntaje con vecino al concurso sin vecino.

### 70.1. Comparación para una lista fija

Sea $I$ un conjunto finito no vacío, $g$ una lista real fija en $I$ y $a$ un reflejado ordinario de pendiente interior $s$. Denotemos por $M^a,M^b$ los máximos de $g_i+a_i,g_i+b_i$ en $I$, respectivamente, $b_i=\max(a_i,a_{i+1})$. Escribamos $C_i^a(z)$ y $C_i^b(z)$ para los eventos de déficit a lo sumo $z$ respecto del máximo correspondiente. Sea $J$ el último ganador del segundo máximo. Para los pesos de (PesoEspacial) y $d>2m\gamma_0$ de [coincidencia espacial](coincidencia_espacial.md) §1,
$$
     \boxed{\displaystyle
       \mathbb E_a\sum_{i\in I} w_i \mathbf1_{C_i^a(z)}
                \le C (1+z)^d\, \mathbb E_a w_J,\qquad z\ge0.}
 \tag{TransferirVecino}
$$
Las constantes tienen las mismas dependencias que en (PremioPonderado), con la potencia previa $p_0>2$, sin dependencia de la lista.

**Prueba.** Usamos la evolución propia del reflejado en tiempo creciente hacia cero, con actualizaciones $a_i\leftarrow1+\max(a_i,a_{i+1})$ a tasa uno. Se conservan las anclas en cada tramo. Para $k\ge1$ elegimos $J(-k)$ por la lista con vecino en el corte $-k$ y ensayamos si hay alguna marca de esa fila en $(-k,-k+1]$. Denotemos este éxito por $B_k$. Su fallo tiene probabilidad condicional $e^{-1}$ dada la historia hasta $-k$. La lista fija no usa esta evolución. Si $B_k$ ocurre,
$$
                M^a(0)\ge M^b(-k)+1 .
$$
Se toma $K_*$ el menor $k\ge1$ que acierta. Por condicionamiento sucesivo en el orden cronológico,
$$
  \mathbb P(K_*>k)=e^{-k},\qquad
  \mathbb P(K_*=k\mid\mathcal F_{-k})
                    =(1-e^{-1})e^{-k+1},
$$
donde $\mathcal F_{-k}$ da el pasado y los gradientes en ese tiempo. Estas afirmaciones sólo usan tiempos deterministas, aunque la búsqueda de $K_*$ recorre el tiempo al revés.

Sea $L_i(k)$ el máximo número de marcas cobrables en la losa de largo $k$ hacia $i$ desde cualquier origen, sin contar la altura de entrada. Depende sólo de los relojes de la losa. La cuenta de las palabras de predecesores da $\mathbb P(L_i(k)\ge u)\le 2^u k^u/u!$ para $u\ge1$. Por lo tanto para enteros $u\ge0$
$$
        \mathbb P(K_*=k,\ L_i(k)=u\mid\mathcal F_{-k})
                     \le C e^{-c(k+u)} .
 \tag{EsperaVecino}
$$
Para $u\le16k$ usamos el fallo de los $k-1$ ensayos recientes y para $u>16k$ la cota de palabras. No se exige independencia de los dos sucesos.

Si $L_i(k)=u$, todo origen que contribuye está a distancia a lo sumo $u$ a la derecha de $i$. Con $x_j=a_{j+1}-a_j$,
$$
     a_i(0)-a_i(-k)\le u+u\max_{0\le v\le u}|x_{i+v}(-k)|.
$$
Cuando $K_*=k$, la pertenencia a $C_i^a(z)$ en cero exige entonces, en el corte $-k$,
$$
        C_i^b\left(z+u+u\max_{0\le v\le u}|x_{i+v}|\right).
$$
En este paso usamos $b_i(-k)\ge a_i(-k)$. Descomponemos el máximo de módulos en $[y,y+1)$, $y$ entero no negativo, y retenemos que algún desplazamiento $v\in[0,u]$ alcanza $y$. Al sumar en $i$ con pesos usamos (EsperaVecino) y, en los datos anteriores, (PremioPonderado) con ese desplazamiento y déficit $z+u(y+2)$. El resultado es a lo sumo
$$
 C\,\mathbb E w_J \sum_{k\ge1,\ u,y\ge0}
       e^{-c(k+u)}(u+1)e^{-c' y}(1+z+u(y+2))^d.
$$
Esto da (TransferirVecino). $\square$

### 70.2. El extremo y las sumas de gradientes

Para $I=[-n,n]$, $g=h$ y $w_i=(1+|i|)^{-2}$, (TransferirVecino) con $z=0$ acota la probabilidad condicional de ganar en cero sin vecino, admitiendo empates, por
$$
          C\sum_{|i|\le n}(1+|i|)^{-2}\pi_i(h)
$$
con la notación de §69.6. Por reflexión y el mismo estrechamiento de ventana de ese apartado,
$$
 \mathbb P(E_n)^{1/2}\le C\left(n^{-2}+
       \mathbb P(L_1(\lfloor n/2\rfloor)=L_2(\lfloor n/2\rfloor)=0)^{1/2}
                                  \right)
$$
para $n\ge2$. En el otro sentido la probabilidad con los dos últimos ganadores centrales es a lo sumo $4\,\mathbb P(E_n)$ por §69.6. Esto prueba (DosSumas).

Sólo interviene la ley espacial de los gradientes. En efecto para $j\ge1$ pongamos $R_j(\eta)=\sum_{i=1}^j\eta_i$ y $L_j(\eta)=\sum_{i=1-j}^0\eta_i$. Con tres muestras ordinarias independientes $\eta,\eta^1,\eta^2$ de $\mu_s$, el evento es
$$
    \boxed{\displaystyle
    R_j(\eta)\ge\max_{d=1,2} L_j(\eta^d),\qquad
    L_j(\eta)\le\min_{d=1,2} R_j(\eta^d),\qquad 1\le j\le n .}
 \tag{ConoTres}
$$
Las dos mitades de una misma muestra conservan su ley conjunta. En particular no se multiplican dos probabilidades de supervivencia unilaterales. La estimación buscada es $O_K(n^{-3/2})$ y sigue abierta.

## 71. Tres corrientes ordinarias a tiempo fijo

**Enunciado bajo (CU).** Sean $X,B^1,B^2$ los incrementos bilaterales de tres corrientes ordinarias independientes a pendiente $s$, en un sitio físico, cada una anclada en cero en el instante ordinario cero. Usamos
$$
  S^d(u)=X(u)+B^d(-u),\qquad
  U_R=\mathbb P\left\{\sup_{|u|\le R} S^d(u)=0
                                      \text{ para }d=1,2\right\} .
$$
Sea además $\mathcal W_R$ la probabilidad de que para cada $d$ haya algún máximo en $[0,1]$ en el mismo concurso, permitiendo tiempos diferentes. En este apartado probamos, para $R\ge1$ y con constantes locales uniformes,
$$
        \text{potencia }p\quad\Longrightarrow\quad
                          U_R\le C_{K,p} R^{-3/\gamma}.
 \tag{InstanteTemporal}
$$
En §72 se prueba la recíproca y la equivalencia con la estimación del mismo orden para $\mathcal W_R$, cuya suficiencia se había obtenido en [ventana de entrada](ventana_entrada.md) §6. No se supone independencia entre las dos mitades de ninguna corriente.

### 71.1. Una marca a la derecha del corte

Realizamos en toda la recta $h$ directo ordinario y $a$ reflejado ordinario en ambas coordenadas, a la misma pendiente $s$, con los mismos relojes, cada uno en su sentido de evolución. Ponemos $b_i=\max(a_i,a_{i+1})$. Se conservan las anclas en cada losa considerada. Sea $\mathcal F_x$ la información de los relojes de filas $\le x$ en **todos** los tiempos. Para $x,u$ deterministas,
$$
     A_{x,u}=\{h_x(u)+a_{x+1}(u)
             =\sup_{|v-u|\le R}(h_x(v)+a_{x+1}(v))\}
$$
satisface
$$
        \mathbb E\big(\mathbb P(A_{x,u}\mid\mathcal F_x)\big)^2=U_R.
 \tag{ProyectarInstante}
$$
En efecto los incrementos de $h_x$ son medibles en $\mathcal F_x$ y los de $a_{x+1}$ se construyen con las filas estrictamente posteriores, según [A] (Cola) y [predicción de una fila](prediccion_fila.md) §2. Son por ello independientes de $\mathcal F_x$. Se aplica estacionariedad. En los supremos sobre intervalos deterministas los dos relojes no tienen marcas simultáneas y cada valor en una marca está en uno de los dos tramos abiertos contiguos.

Para la diferencia por inserción $\Delta_{i,u}$ de un funcional $Y$ en segunda norma se tiene
$$
 \sum_{x\in\mathbb Z}\int_{\mathbb R}
       \mathbb E\big(\mathbb E[\Delta_{x+1,u}Y\mid\mathcal F_x]\big)^2du
                      \le \operatorname{Var}Y .
 \tag{PrimerGradoPorFila}
$$
Se entiende en las regiones de inserción usadas, donde las integrales de las diferencias están definidas. Basta ensayar integrales compensadas en la fila $x+1$ con coeficientes temporales simples acotados medibles en $\mathcal F_x$. Son ortogonales para filas distintas por condicionamiento e isométricas en cada fila. Su producto escalar con $Y$ integra la predicción de la diferencia por Mecke. La desigualdad sigue por proyección y agotamiento. Aquí no se revela ninguna parte de la fila de la inserción.

### 71.2. Protección simultánea por los dos lados del tiempo

Fijamos $c_0=\inf_{s\in K}v'(s)>0$, $m=\lfloor c_0R/32\rfloor$, $T=m^{1/\xi}$ y $k(u)=\lfloor cu\rfloor$, $c=v'(s)$. Tomamos $R$ grande. En cada intervalo diádico $D=[a_*,b_*]$ de $[0,T]$ de longitud $w\ge1$ usamos $I_v$ de §69 y borramos, para el ensayo de protección, la banda $|y-k(v)|\le m$ dentro de $D$. Hacemos el ensayo de §69.1 hasta el extremo final para el directo con entrada $h(a_*)$. Hacemos también el ensayo para $b$ **desde** $b_*$ hacia $a_*$. En este segundo ensayo se piden desde dos sitios de los respectivos corredores en $a_*$ caminos óptimos a la prima $b(b_*)$ que permanezcan en sus corredores. Son caminos de la regla directa, optimizados hacia adelante para el valor de la máscara por trasposición. Los sufijos de esos caminos son óptimos hacia la prima. Se usan las marcas borradas en ambos ensayos, en el sentido de trabajar con el ambiente que las omite.

Sea $G_D$ el éxito conjunto. Es medible en la entrada directa, la prima terminal y las marcas de $D$ **fuera** de la banda, luego es invariante bajo inserciones en la banda. Por (FalloCentro) y (TuboMascara) de §57.3 para los sitios medios de los dos corredores, para cada $q$ fijo
$$
          \mathbb P(G_D^c)\le C_q(w^\xi/m)^q .
 \tag{DosProtecciones}
$$
Para la segunda prueba también basta encontrar los óptimos en los corredores antes de borrar, pues los rivales no mejoran. En $G_D$, para todos los puntos de la parte $|y-k(v)|\le 2m-1$ en $D$, los valores $h_y(v),b_y(v)$ se alcanzan en el ambiente real con trayectorias restringidas a $I$ en sus respectivos tramos. Para el primero es (ProtegerCentro). Para el segundo se intercambia en cada excursión exterior como en esa prueba, usando el sufijo óptimo de la barrera si el camino termina fuera. La prima a tiempo $b_*$ es la misma en ambas versiones. La propiedad de los caminos a $b$ es la identidad de trasposición aplicada en el tramo hasta $b_*$.

Sea $M_D$ el máximo con entrada $h(a_*)$, prima $b(b_*)$ y trayectorias restringidas a $I$ en $D$, ahora con todas las marcas. Con $i=k(a_*)$, $j=k(b_*)$, lo centramos en
$$
       \Lambda_D=h_i(a_*)+a_j(b_*)+wv(s)-s(j-i).
$$
Las anclas pueden elegirse en esos dos cortes desde las orientaciones exteriores. Así $\Lambda_D$ no cambia en ninguna inserción interior. En $G_D$, $M_D$ es finito y
$$
   h_j(b_*)+a_j(b_*)\ \le\ M_D\
       \le \max_{z\in I_{b_*}}(h_z(b_*)+b_z(b_*)).
$$
Por [I] (TubDos) para $h_j(b_*)-h_i(a_*)$ y [F] (EspP) a radio $4m+1$,
$$
       \|\mathbf1_{G_D}(M_D-\Lambda_D)\|_q\le C_q m^\alpha ,
                   \qquad\alpha=2/(p+1).
 \tag{CostoDosProtecciones}
$$
Se define el producto como cero fuera de $G_D$, incluso si no hay camino. Se usa $w\le T$ y $w^{1/p}\le m^\alpha$. Sólo se ha estimado el costo sobre un éxito, sin tomar una ley condicional de las entradas.

### 71.3. De una victoria a un aumento de al menos uno

Para casi todo $u$ de $D$ y $|x-k(u)|\le m-2$, salvo una excepción $H_{x,u}$ de probabilidad $O_q(R^{-q})$ para todo $q$, se tiene
$$
   \max_{y\in I_u}(h_y(u)+b_y(u))\le
     \sup_{|v-u|\le R}(h_x(v)+a_{x+1}(v)).
 \tag{AtravesarFila}
$$
En efecto, por [I] (TubDos) hacia atrás y (TuboMascara) hacia adelante en duración $R$, de cada $y$ se obtiene un óptimo directo cuyo origen en $u-R$ es $\le x$ y una continuación a la prima en $u+R$ con extremo $\ge x+1$. Se usan tolerancias $c_0 R/4$ y la unión sobre $8m+1$ sitios. Los centros distan al menos $c_0R-5m$ del corte requerido y $R/R^\xi$ crece como potencia. La concatenación cruza de $x$ a $x+1$ en una marca en tiempo $v$. El prefijo antes del cruce vale a lo sumo $h_x(v)$ y el resto con esa marca a lo sumo $a_{x+1}$ del lado que la incluye en tiempo reflejado. Es la actualización $a_{x+1}\leftarrow1+b_{x+1}$. Puede tomarse el límite por tiempos regulares ya que $h_x$ no salta en esa marca. Esto prueba (AtravesarFila).

En $G_D\cap A_{x,u}\cap H_{x,u}^c$ el valor $M_D$ es a lo sumo $h_x(u)+a_{x+1}(u)$, cortando cualquier candidato en $u$. Al insertar una marca en $(x+1,u)$ se puede concatenar el prefijo restringido que da $h_x(u)$ con el salto y el sufijo restringido que da $b_{x+1}(u)\ge a_{x+1}(u)$. De aquí
$$
                     \Delta_{x+1,u} M_D\ge1 .
 \tag{MarcaTrasFila}
$$
La elección de la fila **siguiente** conserva el condicionamiento exacto de (ProyectarInstante). En cualquier éxito $G_D$ el incremento es no negativo, se gane o no, por monotonía.

### 71.4. Integración en las escalas de tiempo

Sea $D^-$ el padre de $D$ y
$$
 Y_D=\mathbf1_{G_D}\mathbf1_{G_{D^-}^c}(M_D-\Lambda_D),
$$
omitiendo el segundo indicador en el intervalo inicial. Se toma cero donde se anula un indicador. Las bandas son las mismas en un tramo y en la restricción de su padre, pues se mantienen el ancho y el centro. Por tanto los indicadores **no cambian** al insertar en $(x+1,u)$ en la región de §71.3. Esto vale también para los datos exteriores del padre. Las diferencias de $Y_D$ son allí no negativas. Por (CostoDosProtecciones), Hölder y (DosProtecciones),
$$
           \|Y_D\|_2\le C_b m^\alpha 2^{-b d}
$$
para todo $b>0$ fijo, donde $d$ es la profundidad del intervalo. En efecto para $d\ge1$ el costo de su padre entra con exponente $1/4$ en probabilidad y se toma el orden $q$ suficientemente grande.

Para cada $u$ seguimos la cadena de intervalos que lo contienen hasta la última longitud en $[1,2)$. Si hubo algún éxito se puede usar el primero. Por (MarcaTrasFila) y la no negatividad, casi seguramente para casi todo $u$ en la región de §71.3,
$$
 \mathbf1_{A_{x,u}}\le\mathbf1_{H_{x,u}}+
        \mathbf1_{G_{D_{\rm fin}(u)}^c}
        +\sum_{D\ni u}\Delta_{x+1,u}Y_D .
$$
Proyectamos en $\mathcal F_x$ y tomamos norma dos con suma en $x$, integral en $u$ y esperanza, restringiendo a $|x-k(u)|\le m-2$. Los dos errores cuestan $O_b(m^{-b})$ a cualquier orden, por Jensen, la medida $O(Tm)$, (AtravesarFila) y (DosProtecciones) a duración menor que dos. Dentro de cada nivel los intervalos son disjuntos salvo extremos. Aplicamos (PrimerGradoPorFila) a cada uno y sumamos las normas entre niveles. Por (ProyectarInstante),
$$
       \sqrt{T(2m-3)U_R}
          \le O(m^{-1})+\sum_{d\ge0} C_b m^\alpha 2^{d/2-bd}
          \le C m^\alpha .
$$
Esto demuestra (InstanteTemporal) por $2\alpha-1-1/\xi=-3/\gamma$. El argumento no aplica una isometría en una medida condicionada al éxito de las barreras. Se incorpora cada indicador en el funcional antes de calcular sus diferencias. $\square$

## 72. Del instante a la celda y regreso a la presión

**Resultado bajo (CU).** Con las tres corrientes independientes de §71 y $2<p\le3$,
$$
 \boxed{\displaystyle
  \text{potencia }p\quad\Longleftrightarrow\quad
        U_R\le C_{K,p} R^{-3/\gamma}
       \quad\Longleftrightarrow\quad
        \mathcal W_R\le C_{K,p} R^{-3/\gamma}.}
 \tag{TresCorrientes}
$$
En el término intermedio se observa exclusivamente el instante ordinario cero, sin elegirlo en función de una de las corrientes. Se obtiene además un costo polinómico por admitir candidatos a déficit $z$.

### 72.1. Control con pesos en la celda

Tomamos $R$ entero grande y partimos $[-R,R]$ en celdas $[j,j+1)$, $-R\le j<R$. No hay saltos en sus bordes casi seguramente. Escribimos $C_j^a(z)$ para la existencia en la celda de un puntaje $S^a$ a déficit a lo sumo $z$ del máximo de la búsqueda y $C_j(z)=C_j^1(z)\cap C_j^2(z)$. Para $w_j=(1+|j|)^{-4}$ definimos
$$
     F_R=\sum_j w_j\mathbb P(C_j(0)),\qquad
     A_R=\sup_{z\ge0}(1+z)^{-d}\sum_j w_j\mathbb P(C_j(z)).
$$
Usamos una potencia previa $p_0>2$ en una ampliación del compacto. Sea $\xi_0=(p_0+1)/(2p_0)$, $\xi_0<\lambda<1$, $\kappa>2/(1-\lambda)$ y $d>6\kappa$. Entonces
$$
                  A_R\le C F_R .
 \tag{CeldaPonderada}
$$

**Prueba.** Usamos la versión sin relojes compartidos de [coincidencia de corrientes](coincidencia_corrientes.md) §§2–4, con dos cambios. El servicio es ahora la corriente ordinaria $X$ leída al revés y con signo cambiado al parametrizar por el tiempo propio de cada $B^a$. Se invierte el orden de las celdas conservando sus pesos. El control por reemplazo para el servicio es el de las alturas ordinarias que se verifica en §2.1 de esa nota antes de considerar la pared. La segunda modificación es usar la norma
$$
    \|Y\|_w^2=\sum_j w_j\mathbb E(\mathbb E[Y_j^1\mid X])^2
            =\sum_j w_j\mathbb E[Y_j^1Y_j^2]
$$
para la misma función de $X$ y una prueba independiente. Se pueden incluir los relojes de $X$ en el condicionamiento cuando se consulten tales relojes.

Para un suceso $E_j$ de probabilidad $\le\delta$ en cajas de radio $L\ge1$ de los tres ambientes, con centros deterministas que pueden depender de $j$, se tiene
$$
     \sum_jw_j\mathbb P(C_j(z),E_j)
            \le C A_R(1+z)^d(1+L)^{3d}\sqrt\delta .
 \tag{CajaPonderada}
$$
En efecto, en (CajaCoincidencia) para cada $j$ se reemplazan las cajas de las corrientes en el último nivel de fallo $k$, con radios $T_k=2^k\lceil L+T_{\min}\rceil$ hasta factores fijos. Se cambian las tres cajas conjuntamente, con una sola copia del servicio. Las alturas cambian a lo sumo $CT_k^3$ en sus incrementos en el evento de conteos admisibles, de probabilidad condicional al menos $1/2$ para los nuevos relojes. Al cobrar el fallo de ese nivel se descartan las exigencias posteriores y se usa independencia de las cajas originales reemplazadas respecto de los datos nuevos. El índice de la celda no cambia y la suma lleva el mismo $w_j$. Cuesta a lo sumo $2\min(\delta,C_b T_k^{-b})A_R(1+z+CT_k^3)^d$ para $k\ge1$ y la misma expresión con $\delta$ para $k=0$. Se suma con $b>6d$. Del mismo modo (FalloCoincidencia) para un tubo de duración $T$ y radio $D T^\lambda$ hacia cualquier celda determinista, que puede depender de $j$, conserva el costo $C_b A_R(1+z)^d T^{-b}$ para todo $b$. La cobertura de §2.2 de esa nota usa sólo la cota anterior, sin desplazar la celda que se está cobrando.

Aplicamos (ElevarCoincidencia) a $T$ el primer entero par $\ge T_*(1+z)^\kappa$. Se eleva una sola prueba en la banda de edades entre $T/2$ y $T$ respecto de su celda, con intensidad adicional $16(1+z)/T$. La probabilidad de elevar el máximo estrictamente es al menos $1/2$ en el candidato fuera del fallo de tubo. La densidad $Z_j$ actúa sólo en relojes de la prueba, independientes de $X$. El camino del nuevo ganador elegido debe tocar la banda. Al sumar en la posición $j+h$ del ganador, la norma de cada lista de indicadores desplazada aumenta a lo sumo en $(1+|h|)^2$, pues $w_j\le(1+|h|)^4w_{j+h}$. Si $|h|\le4T$ y la densidad no excede dos, esto cuesta en total $C(1+T)^3\sqrt{F_R}$. Se usa que el ganador elegido en $j+h$ implica $C_{j+h}^a(0)$, suficiente aunque se admitan empates. Para la densidad mayor que dos se integra la cota de (CajaPonderada) en $j+h$ con la prueba $Z_j>x$, usando el mínimo de $C\exp(-cT^\upsilon)$ y $C_m x^{-m}$ de (DensidadCoincidencia), $\upsilon>0$. Eso cuesta menos que cualquier potencia inversa de $T$ por $\sqrt{A_R}$ incluso tras la suma sobre $|h|\le4T$. Para $|h|>4T$ la trayectoria es anterior a la banda o se necesita el fallo de tubo hacia la celda ganadora a duración $|h|+T$. Como en §4 de esa nota, se toma la media geométrica de la cota de ese fallo a orden arbitrariamente alto y de la cota con $Z_j>x$ para integrar desde $x=1$. Se absorbe también el factor $(1+|h|)^2$ subiendo el orden antes de sumar. Queda
$$
  \|\mathbf1_{C_j^a(z)}\|_w
      \le C(1+T)^3\sqrt{F_R}
              + C_b T^{-b}(1+z)^{d/2}\sqrt{A_R}.
$$
Como $d/2>3\kappa$, se divide por $(1+z)^{d/2}$, se fija $T_*$ grande y se absorbe. $A_R$ es finito antes de la absorción. Esto prueba (CeldaPonderada). $\square$

### 72.2. Qué se pierde al fijar el instante

Se tiene
$$
   U_R\le\mathcal W_R\le F_R\le
               C\big(U_{R/3}+R^{-3}\big),\qquad R\ge 6\ \text{entero}.
 \tag{TiempoOcupado}
$$
En efecto fijemos $0<\delta<1/4$. En cada réplica que logra el máximo en la celda, pedimos que haya un tramo de largo $\delta$ en ella donde se mantiene el máximo. La excepción exige en esa celda una marca del reloj propio de $X$ en sus últimas $\delta$ unidades, una del reloj de $B^a$ en las primeras $\delta$ o dos marcas de esos relojes distantes a lo sumo $\delta$. Basta considerar el primer tramo donde se logra el máximo. Esta prueba de caja cuesta $O(\delta)$ por independencia de los dos relojes. Por (CajaPonderada) y (CeldaPonderada), la parte de $F_R$ que pierde esta condición en alguna réplica es $\le C\sqrt\delta F_R$. Se fija $\delta$ para conservar al menos $F_R/2$.

Dado $X$, si la probabilidad de ese éxito favorable en una réplica es $p_j(X)$ y la de máximo exactamente en $u$ es $q(u,X)$, por integración y Cauchy,
$$
        \delta^2 p_j(X)^2\le
             \left(\int_j^{j+1}q(u,X)\,du\right)^2
                       \le\int_j^{j+1}q(u,X)^2\,du .
$$
En $|j|\le R/2$ cada instante de la celda tiene una ventana de radio $R/3$ alrededor dentro de la búsqueda original. Por traslación de los incrementos e independencia condicional, $\mathbb E q(u,X)^2\le U_{R/3}$. El resto de los pesos suma $O(R^{-3})$. Se suman las desigualdades con $w_j$, usando que los dos éxitos favorables son independientes dado $X$. Esto prueba (TiempoOcupado). Las dos réplicas no necesitan compartir el tramo que eligieron.

### 72.3. La vuelta por una marca de prueba

Damos una vuelta directa desde $F_R$ al costo (PruebaVentana) de [ventana de entrada](ventana_entrada.md) §1, evitando el argumento iterativo de §6 de esa nota. En la construcción de §71.1 tomamos el corte entre $0$ y $1$ y el instante cero. Se identifica la corriente directa de $h_0$ con $X$ y la de $a_1$ en su orientación con $B$. Sea $d_R$ la ganancia recortada de (ContactoVentana), con entrada directa la de $h_{-1}$, reloj de la fila cero y entrada reflejada la de $a_1$. En las anclas comunes de la fórmula el máximo consultado es al menos $\sup_{|u|\le R}(h_0(u)+a_1(u))$ y el numerador antes de restar el máximo es $1+\max(h_{-1},h_0)+\max(a_0,a_1)$ en el instante cero. Por ello
$$
        0\le d_R\le Z\mathbf1_{C_0^1(Z)},\qquad
            Z=1+(\eta_0)^++(a_0-a_1)^+ .
 \tag{CostoTemporalLocal}
$$
Proyectamos en $\mathcal F_0$, información mayor que la de $a_R$ de (ContactoVentana). Para el cuadrado de esta proyección se usan dos completaciones independientes de las filas positivas, conservando en particular el mismo reloj cero en todos los tiempos. Denotemos por $Z_1,Z_2$ los dos valores de $Z$. Para $y\ge1$,
$$
   \mathbb P\{C_0(z),\ \max(Z_1,Z_2)\ge y\}
                          \le C F_R(1+z)^d e^{-c y}.
 \tag{SensorTemporal}
$$
En efecto, así como en (GradienteCoincidencia) de [coincidencia de corrientes](coincidencia_corrientes.md) §2.2, se cubre el exceso de un gradiente ordinario por las pruebas locales de (CajaPonderada) a radios $C L_0^{k+1}y$ con costos $\le C(1+L_0^k y)^2\exp(-c y 2^k)$ para $k\ge0$. Se usa $w_0=1$. Para el gradiente directo sólo se precisan las filas no positivas. Para el reflejado, el reloj de la fila cero hacia el futuro pertenece a la caja de la corriente común, y los de filas positivas a la de la copia de $B$. La unión es una caja del reflejado ordinario en esa marginal. (CajaPonderada) permite la prueba conjunta en esos datos. El reemplazo se hace en la esperanza total tras desintegrar el cuadrado. Distingue la corriente común y cada una de las dos privadas, sin exigir independencia del gradiente reflejado y del reloj cero. Se suma en $k$ y se aplica (CeldaPonderada).

Al partir según $\max Z_a\in[y,y+1)$, en el producto de las dos ganancias se requiere $C_0(y+1)$ y se paga a lo sumo $(y+1)^2$. Sumando (SensorTemporal) se obtiene
$$
             \mathbb E a_R^2\le
               \mathbb E(\mathbb E[d_R\mid\mathcal F_0])^2
                        \le C F_R.
 \tag{ContactoDesdeCelda}
$$

A radios no enteros se usa monotonía del costo al reducir la ventana al radio entero anterior. Recordemos la implicación necesaria de verificar en [ventana de entrada](ventana_entrada.md) §§2–4. En un fallo de potencia, a radio $R=\sqrt{tH}$ del récord, (FalloVentana) da $\mathbb E a_R^2\ge c(H/R)^3$. El máximo de esa prueba admite todos los cortes de un tubo, incluyendo las dos opciones a ambos lados de la fila de inserción. Esto permite (CorteVentana). Se revelan las marcas de las bandas de los puentes por filas y en cada fila cronológicamente, de modo que el integrando proyectado está acotado en segunda norma por la predicción de (ContactoVentana). En la cota inferior, los dos márgenes de tiempo $R$ en los extremos cuestan $o(H)$ por (PuBi) y estacionariedad de las dos alturas. El máximo sin condicionar se controla prolongando el primer exceso hacia un extremo determinista a escala de radio $C J R$ y costo de altura $O(J^{2/(p_-+1)}H)=o_J(JH)$. Se elige $J$ y luego se avanza en el récord, de modo que el evento de los puentes tiene probabilidad acotada inferiormente. La comparación usa la proyección en la banda interior y no pide que las filas positivas del directo sean independientes del perfil espacial completo. Como $(H/R)^3 R^{3/\gamma}\to\infty$, (ContactoDesdeCelda) y (TiempoOcupado) contradicen el fallo si se dispone de la cota de (TresCorrientes) para $U_R$. Con §71 y $U_R\le\mathcal W_R$ esto completa las dos equivalencias. $\square$

## 73. Resultados relacionados con las tres pruebas de contacto

**Estado bajo (CU).** Las demostraciones completas están en las notas enlazadas. Registramos aquí las leyes y los pasos para conectarlas con el objetivo.

**Niveles.** En [cúspide](cuspide.md) §§1–6 se usa $r<l<s$, $D_i=h_i^r-h_i^s$, $\delta=s-r$, y el perfil $g_j^\alpha=\min(h_j^r,h_j^s+\alpha)$ con $M^\alpha=\max_j(g_j^\alpha+b_j^l)$. Los directos están en orden, la máscara se muestrea independientemente en el corte. En la trayectoria con la máscara hacia atrás, el aumento de $M^\alpha$ en una marca $i$ es la longitud de la intersección en (AreaCuspide). Al sumar en el nivel entero se tiene exactamente $A_i^{s,l}B_i^{*,r,l}$. Por (DosRegistros), al dividir su media por $\delta$, la tasa es
$$
       d_l=\frac{l-r}{s-r}v(s)+\frac{s-l}{s-r}v(r)-v(l).
$$
La división corresponde a Palm por unidad presente, donde se suman los niveles $D_{-1}<\alpha\le D_0$ y se divide por $\delta$. Si $V^\alpha=\mathbb E_a M^\alpha$, la energía de inserciones directas de $V^{\alpha+k}-V^\alpha$ es a lo sumo $2k d_l$ para $k\ge1$ por estación de su cuadrado en esa ley. La diferencia es de módulo a lo sumo $k$ y la deriva media extra en cada nivel es $d_l$.

Para $s-l=l-r=\epsilon$, (DosCuspides) equivale a la potencia $p$ por el criterio de una sola energía en esa nota. Se necesitan dos máscaras independientes y el mismo nivel de Palm, con probabilidad de coincidencia $O_K(\epsilon^{3-\gamma})$. Al volver al origen ordinario y anclar $D_0=0$, los niveles que dan el sitio cero como último ganador forman un intervalo $I_0$ vacío o que contiene cero. Por transporte desde la posición del nivel hasta su ganador $\mathbb E|I_0|=\delta$. (CostoMesetas) exige, en el extremo, la cota
$$
       \mathbb E\sum_{j\in\mathbb Z}
          \left(\mathbb E_a|I_0\cap[jK,(j+1)K)|\right)^2
                          \le C\epsilon,\qquad K=\lceil1/\epsilon\rceil .
$$
El promedio en $K$ niveles antes de elevar al cuadrado se justifica con la cota de energía de la diferencia, a costo $O(K d_l)$. La primera media de $|I_0|$ sola no cubre este costo cuadrático.

En [colores de la cúspide](colores_cuspide.md) §§1–4, $\theta_n=M^n-M^{n-1}$ es binario y su media de Palm en esas pendientes vale $1/2$. Las actualizaciones intercambian bloques $0^A1^B$ por $1^B0^A$ y (ParesColor) identifica la tasa media de pares de colores distintos. Por (CriterioColor) basta el ajuste uniforme de la espera del primer uno posterior al nivel de Palm en escala $\epsilon^{1-\gamma}$. Se puede reemplazar el uno por un valor mayor que $1/8$ en las probabilidades condicionales dadas las dos alturas directas. En el fallo, (BloqueColor) produce un tramo de valores condicionales pequeños y transfiere una fracción positiva de ese tramo a la ley de Palm. La tasa de pares no da el ajuste de la espera.

**Una variable entera a pendiente única.** Para $S_j^d=h_j+h_{-j}^d$ de §70 ponemos
$$
       D_n^{\rm int}=\sum_{d=1}^2\max_{|j|\le2n}S_j^d
                       -\max_{|j|\le n}(S_j^1+S_j^2).
$$
En [persistencia en una ventana](persistencia_ventana.md) §§1–3, (IgualdadInterior) equivale a (DosSumas). Se pide $\mathbb P(D_n^{\rm int}=0)\le C n^{1-3/\gamma}$, o bien la misma cota para $\mathbb E\exp(-u D_n^{\rm int})$ a $u>0$ fijo. Para la implicación directa se suman los candidatos a déficit acotado en el intervalo interior. Para la inversa, (CandidatosConPeso) permite usar los últimos ganadores de ambas listas en lugar de todos los ganadores, por lo que al sumar no se cuentan múltiples sitios de empate en cada muestra. (GibbsConPeso) también permite muestrear en cada lista con pesos proporcionales a $\exp(u S_j^d)$.

**Una observación de un puente.** En [un bit de un puente](bit_puente.md) §§1–4, $Y=H^+_{0,T}(-\lfloor cT\rfloor,0)$, $b_*$ es su mediana inferior y $\mathcal G$ da los relojes con $0.49T\le u\le0.51T$, $n\le x+c(T-u)\le2n$. (UnBit) pide
$$
      \operatorname{Var}(\mathbb P(Y>b_*\mid\mathcal G))=o(1)
                  \qquad (T^\xi=o(n),\ n=o(T)).
$$
Bajo la potencia $p$ se puede incluso remuestrear esa caja sin cambiar $Y$ salvo probabilidad que tiende a cero, por confinamiento. En el fallo, $J$ puentes altos consecutivos en la caja dan señal en el bit tras conectar con los extremos en duraciones $J^{7/4}t$. La prueba retiene el suceso de los puentes altos al aplicar Cauchy a la proyección. El criterio es equivalente a la potencia, también al promediar el costo de una franja de (FranjaBit). Todavía falta el pequeño orden en esa estimación.

## 74. Transporte con velocidades separadas y un solo par de extremos

**Estado.** Reducciones bajo (CU), sin nueva potencia. Usamos las pendientes y derivadas de $v$ de [I], las alturas directas muestreadas en origen ordinario con los mismos relojes y la ley por unidad de [dualidad de colores](dualidad_colores.md). En particular, el ordenamiento de clases en una discrepancia múltiple sigue §1 de esa nota.

### 74.1. Qué se puede fijar en la lista

En [dualidad de colores](dualidad_colores.md) §§1–3, las funciones $\Phi^l,\Psi^q$ tienen incrementos binarios $\phi^l,\theta^q$ en los niveles $n$ del intervalo exterior $(r,s]$. La primera cuenta por orden creciente las clases de $(r,l]$ en cada sitio. La segunda usa la máscara reflejada independiente en el corte y vale $\Psi^q(n)=\max_i(\min(h_i^r,h_i^s+n)+b_i^q)$. La identidad (TrasponerLista) permite restringir el intervalo usando colas de incrementos binarios. En §§4–5, si $r<q<q+\epsilon<s$ con distancias a los extremos acotadas por debajo, el contenido $W(n)$ del supremo futuro de $\Psi^q-\Phi^{q+\epsilon}$ por encima de su valor actual tiene la recursión
$$
 W(n-1)=(W(n)+\xi_n)^+,\qquad \xi_n=\theta_n^q-\phi_n^{q+\epsilon}.
$$
Bajo Palm por unidad de $(r,s]$ con nivel distinguido $\alpha$,
$$
  \frac{\epsilon}{s-r}\mathbb E_*W(\alpha)
    =\mathbb P_*(\xi_\alpha=1)
       +\operatorname{Cov}_*(\xi_\alpha,W(\alpha)).
$$
La cota superior uniforme de la covarianza equivale a (Objetivo) por (CostoExterior) y (ColaBinariaExterior). (AjusteTransporteLista) da una versión por distancia de emparejamiento de las unidades en $(q+\epsilon,q+2\epsilon]$. El §6 de esa nota permite prescindir de la máscara mediante el ajuste de las sumas centradas de $\phi^x$ entre extremos $x\pm a$ para un intervalo de anchos positivos. A continuación basta fijar ambos extremos de una vez para todo el compacto de centros.

Para $2<p\le3$ pongamos $\nu=2/(p+1)$. Los criterios se entienden en cada compacto interior $K$ de pendientes. Se toma margen dentro del abierto de (CU) para aplicar los resultados de presión y elegir, por ejemplo, $r<\min K\le\max K<s$ fijos, también interiores. Para la suficiencia, si se pierde la potencia en un compacto, $K$ comprende con margen el intervalo de selección de [I] §7. En el caso de un abierto no conexo se trabaja localmente en cada componente y se usa un recubrimiento finito.

**Proposición (ExtremosFijos).** La cota local $\Delta_b(x)=O(b^p)$ equivale al ajuste uniforme en $x\in K$, $m\to\infty$, de
$$
 m^{-\nu}\sum_{j=1}^m\left(\phi^x_{\alpha+j}-z_x\right),
 \qquad z_x=\frac{x-r}{s-r},
 \tag{ExtremosFijos}
$$
bajo la misma ley de Palm por unidad de $(r,s]$ para todos los $x$. Basta un par por compacto. También sirven $r(x),s(x)$ deterministas en un compacto interior común con
$\min(x-r(x),s(x)-x)\ge g>0$, por ejemplo **un único ancho fijo** de (ColorMedio). En particular para $p=3$ el único proceso del criterio con extremos fijos es una lista estacionaria de colores de marginal uniforme en $(r,s]$ observada bajo Palm, y se pregunta por el ajuste de los conteos centrados a escala $\sqrt m$ en cada umbral, uniformemente en el umbral. No se toma un supremo aleatorio sobre umbrales.

### 74.2. Bloques ordinarios deterministas

En tiempo $u$ escribimos
$$
 S_y(i,N;u)=h_i^y(u)-h_{i+N}^y(u)-yN .
$$
Con $D_i=h_i^r-h_i^s$, $L_i=D_i-D_{i-1}$ y $F(n)=\Phi^x(n)-z_x n$, en tiempo cero se tiene
$$
 F(D_{i+N})-F(D_i)
   =S_x(i,N;0)-(1-z_x)S_r(i,N;0)-z_x S_s(i,N;0).
 \tag{InterpolarColor}
$$
Es una igualdad de sumas en lotes completos. La necesidad de (ExtremosFijos) se prueba como [dualidad de colores](dualidad_colores.md) §6.1. Detallamos el cambio de constantes. $F$ es 1-Lipschitz. Con $N=\lceil m/(s-r)\rceil$ se aproximan los niveles entre $D_0$ y $D_N+m$ por $D_i$ con $0\le i\le2N$. Basta redondear $(n-D_0)/(s-r)$ y proyectar al rango $[0,2N]$. El error en niveles es a lo sumo
$$
 s-r+2\max_{0\le i\le2N}|D_i-D_0-(s-r)i|.
$$
Por [F] (EspP) y encadenamiento, este error y el máximo de $|F(D_i)-F(D_0)|$ en el mismo rango tienen norma $O_b(N^\nu)$ para cada orden fijo $b$. Para el encadenamiento se suman máximos de incrementos diádicos a orden $q\ge b$, $1/q<\nu$, con razón $2^{1/q-\nu}$. Se promedia en todas las unidades de los sitios $1,\ldots,N$ con divisor $(s-r)N$. Cauchy y $\|D_N-D_0\|_2=O(N)$ dan la cota de momentos requerida bajo Palm.

Recíprocamente (ExtremosFijos) implica el ajuste del lado derecho de (InterpolarColor) dividido por $N^\nu$ para **extremos deterministas**. Tomemos $i=0$ y un entero $J$ uniforme en $[2N,3N]$ independiente. Para $j=0,N$ bastará controlar $F(D_J)-F(D_j)$. Llamemos $H_i$ a la distancia estrictamente positiva al siguiente sitio con $L>0$. Por [G] (Pol) y [F] (EspP) a la potencia previa, $\sup\mathbb P(H_i>b)\to0$ pues los extremos están separados. Se descartan $H_j>b$, $H_J>b$ y $D_{3N}-D_0>C N$ a costo arbitrariamente pequeño eligiendo $b,C$ grandes fijos, por estacionariedad y Markov.

En el resto, $\alpha'=D_j+1$ es una unidad de alguno de los $b$ sitios siguientes. Se reemplaza también $D_J$ por $D_J+1$ a costo total a lo sumo dos en el incremento de $F$. Cada longitud $m=D_J-D_j$ tiene a lo sumo $b$ preimágenes admisibles en $J$ pues el sitio de la unidad $D_J+1$ es único. Para $A N^\nu>4$, la probabilidad restante de un exceso de $A N^\nu$ queda acotada por
$$
 \frac{b}{N+1}\mathbb E\sum_{i=j+1}^{j+b}
   \sum_{D_{i-1}<\alpha'\le D_i}
    \sum_{m=1}^{\lfloor C N\rfloor}
        \mathbf1_{\{|F(\alpha'+m)-F(\alpha')|>A N^\nu/2\}} .
$$
La longitud cero no contribuye. Las dos primeras sumas dan $b(s-r)$ veces la media de Palm de la última. Se aplica el ajuste con umbral $A/(2C^\nu)$ para todas las longitudes suficientemente grandes. El resto se anula al dividir por $N+1$. La resta de los dos incrementos con el mismo $J$ da la afirmación para el bloque fijo. En particular no se necesita evaluar el ajuste de Palm en una longitud dependiente de la muestra.

### 74.3. Anular todas las velocidades auxiliares

**Lema (SepararVelocidades).** Bajo (CU) vale la siguiente extensión. Para cada $x\in K,N\ge1$ se puede elegir una cantidad acotada $k$ de pendientes auxiliares $y_j$ en un compacto interior común, con $|y_j-x|\ge g>0$, y coeficientes reales acotados $a_j$. Todos estos datos son deterministas, pueden depender de $x,N$ y no se exige separación entre auxiliares. Basta para la potencia $p$ que se tenga el ajuste uniforme de
$$
 N^{-\nu}\left(S_x(0,N;0)+\sum_{j=1}^k a_j S_{y_j}(0,N;0)\right).
 \tag{SepararVelocidades}
$$
La necesidad para cualquier elección se sigue de [F] (EspP). En particular basta el ajuste de la **masa total centrada de una sola pareja** a distancia fija, tomando $k=1$ y $a_1=-1$.

**Prueba.** Por [G] (Pol) fijamos $p_0>2$ admisible sobre la ampliación. Para $u\ge1$, $e=\lfloor c_y u\rfloor$, [I] (TubDos), primera desigualdad aplicada a los dos extremos, da
$$
 \|S_y(i+e,N;v+u)-S_y(i,N;v)\|_2\le C u^{1/p_0}.
 \tag{TrasladarBloque}
$$
Los puntos y tiempos son deterministas. El mismo cálculo para $u\ge0$ y desplazamiento entero a distancia a lo sumo dos de $c_yu$ da $C(1+u^{1/p_0})$, usando los momentos locales y, para tiempos menores que uno, monotonía de la altura en tiempo y el control a tiempo uno.

Fijados $x,N$ abreviemos $S_y(i)=S_y(i,N;0)$ y $T_b S_y(i)=S_y(i+b)$. Se puede completar la lista con coeficientes cero para fijar $k$ o pasar a subsucesiones con $k$ fijo. Definamos
$$
 u_j=\frac{N}{|c_{y_j}-c_x|},\qquad e_j=\lfloor c_{y_j}u_j\rfloor .
$$
Valen $N\le u_j\le C_g N$ por (CU). A cada subconjunto $B\subseteq\{1,\ldots,k\}$ le corresponde evaluar el paréntesis de (SepararVelocidades) en el sitio $i+\sum_{j\in B}e_j$ y tiempo $\sum_{j\in B}u_j$. Por estacionariedad conjunta cada evaluación tiene la cota de ajuste original. Por (TrasladarBloque) traemos todos los bloques al tiempo cero. Para la pendiente $y$ podemos tomar el sitio
$$
 i+\sum_{j\in B}b_j(y),\qquad
 b_j(y)=\operatorname{redondeo}\big((c_{y_j}-c_y)u_j\big).
$$
El error de redondeo en sitios es $O(k+1)$, de costo acotado en norma. El costo de tiempo es $O_{g,k}(N^{1/p_0})=o(N^\nu)$ en norma.

La suma alternada con signos $(-1)^{|B|}$ aplica a cada perfil el operador $\prod_j(1-T_{b_j(y)})$. En $y=y_j$ el factor $j$ se anula exactamente. En $y=x$ los desplazamientos son $\pm N$. Hasta signo y traslación determinista sale el ajuste de
$$
             N^{-\nu}(1-T_N)^k S_x(0).
 \tag{DiferenciaAislada}
$$
En particular las cancelaciones no usan una hipótesis de mezcla de los perfiles.

Supongamos ahora un fallo de potencia y tomemos (RecBi) de [I] §7. Sean $\lambda,h,\pi>0$ las constantes de [I] (Hueco), con $d=H/R$ y $N=\lfloor h R\rfloor$, de modo que
$$
 \mathbb P\{J_{\lambda d}(\rho)>N\}\ge\pi,\qquad N^\nu=o(H).
$$
Para $x=\rho,\rho+\lambda d$, consideremos las sucesiones aleatorias
$$
            Z_j^x=H^{-1}S_x(jN,N;0),\qquad j\in\mathbb Z .
$$
Ambas pendientes están en el margen de (EspBi) para todo índice suficientemente avanzado. Para $M\ge1$,
$$
 \left\|\sum_{j=0}^{M-1}Z_j^x\right\|_2\le C_h(1+M)^{2/3}.
 \tag{SublinealBloques}
$$
En efecto se usa $R_u=\max(R,M N)$ en (EscBi), $u\ge t$, de modo que $B_u/H\le(R_u/R)^{2/3}$. La suma es un solo incremento centrado. Por estación las leyes conjuntas de los dos procesos son ajustadas en el producto numerable, por ejemplo usando la cota para $M=1$ y umbrales crecientes con $|j|$.

En todo límite subsecuencial, cada sucesión es estacionaria en $j$, con marginal de segundo momento finito. Por (DiferenciaAislada) y $N^\nu=o(H)$ su diferencia de orden $k$ es cero casi seguramente en cada entero. Si $k=0$ la propia sucesión es cero. Para $k\ge1$ es un polinomio aleatorio en $j$ de grado menor que $k$, por integración sucesiva de diferencias. Es constante casi seguramente, pues cualquier polinomio no constante tiene módulo divergente en los enteros positivos, incompatible con el ajuste de las marginales iguales. Por semicontinuidad, (SublinealBloques) pasa al límite para cada $M$ fijo. Dividir por $M$ y luego hacerlo crecer da que la constante es cero.

Por tanto $Z_0^{\rho+\lambda d}-Z_0^\rho\to0$ en probabilidad. En cambio, en el evento de (Hueco) esta diferencia es $-\lambda d N/H\to-\lambda h$, con probabilidad al menos $\pi$. La contradicción demuestra (SepararVelocidades). Aplicando el lema a (InterpolarColor) se completa la prueba de (ExtremosFijos). Para $p=3$ se vuelve a (Objetivo) por [I] (Vacio). $\square$

**Alcance.** La reducción (SepararVelocidades) también vale con $|x-y_j|\ge g N^{-\sigma}$ si $0\le\sigma\le p_0\nu-1$. El costo temporal total en norma es entonces $O(N^{(1+\sigma)/p_0})=O(N^\nu)$, suficiente para el ajuste. Esta variante se aplica directamente a masas ordinarias. El paso por Palm de §74.2 usó densidad exterior acotada por debajo.

## 75. Un concurso con alturas redondeadas y un número fijo de bits

**Reducción bajo (CU).** Usamos el control de rivales en la segunda norma de [persistencia en una ventana](persistencia_ventana.md) §§5 y 9. Los §§4–8 de esa nota permitían reducir la información compartida usando un prefijo y un muestreo exterior. Aquí se reduce a la vez el tamaño de las tres entradas. Para $2<p\le3$ definamos
$$
 \nu=\frac2{p+1},\quad \xi=\frac{p+1}{2p},\quad
 \beta=\frac3\gamma=\frac{3(p-1)}{p+1},\quad
 \lambda=\frac{1+1/\xi}2,\qquad
 \theta=\frac{\beta}{2\lambda}=\frac{3(p-1)}{3p+1}.
$$
Son $1<\lambda\le5/4$ y $3/7<\theta\le3/5$. Fijemos $1<\omega<\lambda$, por ejemplo $(1+\lambda)/2$. Tomamos las mismas tres entradas independientes de (TresRectas) a pendiente $s$ en un compacto interior. Cada una de las tres listas de puntajes
$$
                 h_j,\qquad b_j^1,\qquad b_j^2,\qquad
              b_j^a=\max(h^a_{-j},h^a_{-j-1})
$$
se ancla por separado en cero y se observa sobre $[-n,n]$. La palabra de cada lista tendrá longitud a lo sumo $C_{K,p,\omega} n^\theta$ bits. La codificación se define en §75.2. El concurso recibe sólo las tres palabras y devuelve cero si hay alguna excepción de codificación. En otro caso reconstruye tres listas $\bar h,\bar b^1,\bar b^2$ y devuelve uno si cero es el último ganador de **ambos** máximos de $\bar h+\bar b^a$.

**Proposición (ConcursoFinito).** La potencia de presión $p$ equivale, con uniformidad local, a
$$
                \mathbb P\{\text{el concurso devuelve uno}\}
                         \le C_{K,p,\omega} n^{-\beta}.
 \tag{ConcursoFinito}
$$
Para $p=3$ se piden $O_K(n^{-3/2})$ con $O_K(n^{3/5})$ bits por lista, tomando $\omega=9/8$. El tamaño es una cota determinista de comunicación de cada entrada. No se exige que el codificador lea sólo esa cantidad de gradientes. Las leyes de las palabras se heredan de los tres perfiles ordinarios. No se suponen uniformes ni con símbolos independientes dentro de cada palabra.

### 75.1. Variación total en la ley ordinaria

Para una lista $f$ de las tres y un intervalo de $m$ aristas consecutivas, con una constante $C_K$ que no depende de $q$, se tiene
$$
 \mathbb P\left\{\sum_{i=j+1}^{j+m}|f_i-f_{i-1}|>C_K m\right\}
                                      \le C_{K,q}m^{-q}
                     \qquad(q\ge1).
 \tag{VariacionOrdinaria}
$$
Basta el caso del gradiente ordinario, pues el módulo de una diferencia de máximos de dos vecinos está acotado por la suma de los módulos de dos diferencias consecutivas.

Para justificar una cota de cola tan pequeña sin suponer mezcla, usamos los testigos locales de [premio espacial](premio_espacial.md) §1.1 y [Palm por unidad](palm_unidades.md) §2. A nivel entero $y\ge y_0$ grande fijo, $\{|\eta_i|>y\}$ está cubierto salvo nulidad por sucesos $E_{i,y,l}$, $l\ge0$, con
$$
 \mathbb P(E_{i,y,l})\le C(1+\Lambda^l y)^2 e^{-c y 2^l},
 \qquad \text{radio espacial}\le C\Lambda^{l+1}y .
$$
Explicamos el radio, pues un control de la duración por sí solo no daría independencia. En (Orden) de la segunda nota se comparan rectas durante a lo sumo $C\Lambda^{l+1}y$ tiempos, hacia los dos destinos vecinos. Se restringen los cálculos a ese radio espacial con una constante aumentada. Si una cadena hacia atrás desde alguno de esos destinos alcanza el borde, declaramos fallo usando sólo las filas hasta el borde. Por la cadena de primeras marcas su probabilidad es a lo sumo $C e^{-c\Lambda^{l+1}y}$. Fuera de ese fallo el evento de que viole la comparación la pareja de rectas se determina con las filas de la caja. Vale lo mismo para la desviación inicial. Se toma $\Lambda\ge2$ como en esa construcción. Al pasar al equilibrio basta la inclusión casi segura de §2 de la referencia, sin imponer el control de caja a los relojes anteriores a cada ensayo.

Para $m$ grande retenemos sólo los testigos con $C\Lambda^{l+1}y\le m^{1/4}$. La probabilidad de que ocurra alguno de los omitidos en todo el intervalo es $O_q(m^{-q})$ a cada orden, pues $y2^l\ge(\Lambda^l y)^{\log_\Lambda 2}$ y se puede reservar la mitad del exponente para sumar en $y,l$. Sea $Z_i$ el máximo entre $y_0$ y los $y+1$ con testigo retenido que ocurre en $i$. Fuera de la excepción $|\eta_i|\le Z_i$, por integridad. Las colas de $Z_i$ son exponenciales uniformes, y los $Z_i$ son independientes dentro de cada clase de residuos módulo $2\lceil m^{1/4}\rceil+1$ por disjunción de filas. Eligiendo $C_K$ grande fijo y usando Chernoff en cada clase, la probabilidad de que alguna media de clase supere $C_K$ es $\le C m^{1/4}\exp(-c m^{3/4})$. Esto prueba (VariacionOrdinaria).

### 75.2. Una regla de codificación determinista

Fijemos $L=\lceil n^\theta\rceil$. Para una de las tres listas ancladas $f$ pedimos que la variación en $[-L,L]$ sea a lo sumo $C L$ y que en las dos ramas desde $d$ hasta $\min(2d,n)$ en valor absoluto sea a lo sumo $Cd$, para los $d=2^l L<n$, $l\ge0$. El incumplimiento de cualquiera devuelve una única palabra de excepción. Su probabilidad es $O_q(n^{-q})$ a todo orden, por (VariacionOrdinaria) sobre intervalos completos y unión. Se fija $C$ de acuerdo con esa cota, para las tres leyes y todos los parámetros del compacto.

En el centro $|j|\le L$ conservamos exactamente los incrementos enteros. En cada rama $d<|j|\le\min(2d,n)$, se empieza en su primer sitio y se conserva su valor. Se recorre hacia afuera, guardando una nueva posición y su valor entero la primera vez que la altura difiere en más de $z_l=\lceil 2^{l\omega}\rceil$ del último valor guardado, y se repite. En la reconstrucción se usa en todo el tramo el último valor guardado más $z_l$. Así
$$
  \bar f_j=f_j\quad(|j|\le L),\qquad
     f_j\le\bar f_j\le f_j+2z_l\quad(d<|j|\le\min(2d,n)).
 \tag{RedondeoExterior}
$$

Para contar bits, se puede representar un entero con signo $a$ por una cadena de longitud a lo sumo $C'(1+\log(1+|a|))$ que indique primero en unario la longitud de su escritura binaria. En el centro el costo es $O(L)$ por la cota de variación. En cada rama el valor inicial tiene módulo $O(d)$ por la suma geométrica de las variaciones. Se escriben ese valor, la cantidad de cambios, y después las distancias e incrementos desde la posición guardada anterior. La suma de las distancias y de los módulos de los incrementos es $O(d)$ y la cantidad de cambios es $\le Cd/z_l$. Por concavidad del logaritmo el costo total es a lo sumo
$$
          C'\log(2+d)+C'\frac{d}{z_l}\log(2+z_l).
$$
Aquí se usa que $x\log(1+D/x)$ crece en $x>0$ a $D$ fijo. La suma de los primeros términos es $O(\log^2(2+n))$ y la de los segundos $O(L\sum_{l\ge0}(1+l)2^{-l(\omega-1)})=O(L)$. Con el indicador de excepción y relleno se obtiene el tamaño fijo anunciado.

### 75.3. Rivales en cada corona del récord

Si vale la potencia $p$, por (RedondeoExterior) el éxito del concurso implica las dos victorias originales con selección del último ganador. En efecto el puntaje en cero se conserva y los de sus rivales sólo aumentan. Basta (TresRectas) de §69.6.

En el otro sentido, supongamos que falla la potencia y usemos (RecBi) en un intervalo compacto ampliado, a pendiente $s=\rho$ del récord. En este párrafo escribimos $L_a(m)$ para los últimos ganadores originales a radio $m$ y
$$
          \pi_m(h)=\mathbb P_b\{L_1(m)=0\mid h\}.
$$
Hay radios $N_*\asymp R$ con
$$
               \|\pi_{N_*}\|_2\ge c\,\frac H{\sqrt{t R}} .
 \tag{GanadorGrande}
$$
En efecto, §69.5 da esa cota para $P_m$ de (CentroRecta) en un radio $m\asymp R$. En §69.6 se acotó $\|P_m\|_2$ por $C(\|\pi_{\lfloor m/2\rfloor}\|_2+m^{-2})$. El error es despreciable porque $H/\sqrt{tR}=(H/R)^{3/2}$ y $H\ge\sqrt R$. Usamos $N_*=\lfloor m/2\rfloor$. Tomamos $n=\lfloor\min(R,N_*/40)\rfloor\asymp R$, y definimos $L,d,z_l$ para ese $n$.

Sea $\bar\pi_n(h)$ la probabilidad de éxito del primer concurso redondeado dado $h$, contando como fracaso también las excepciones de esas dos listas. Si $L_1(N_*)=0$ y se pierde la victoria en radio $n$, fuera de las excepciones alguna fila $j$ con $d<|j|\le\min(2d,n)$ tenía puntaje original al menos $M_{N_*}-4z_l$. Lo mismo vale si el nuevo empate se decide contra cero. Como en la victoria original $p_{N_*}\ge1$, podemos usar (RivalExacto) con $a_*=1$ en [persistencia en una ventana](persistencia_ventana.md) §9. Allí se aplica la proyección previsible al cambio de un máximo por un suplemento de amplitud $1+4z_l$ en la corona de rivales. Las barreras diádicas permiten una duración $W$ dada por $R_W=d$ sin pérdida de potencias.

Tenemos $c_1 R^{3/7}\le d\le R,\ 20d\le N_*$ y $W\ge t(d/R)^{1/\xi}$ por la rama $B_W\le H(W/t)^{1/p}$ de [I] (EscBi). Por la desigualdad triangular en segunda norma después de integrar la máscara, usando Jensen en las excepciones,
$$
 \begin{aligned}
 \|(\pi_{N_*}-\bar\pi_n)^+\|_2
 &\le C_q n^{-q}+C\sum_{d=2^l L<n}\frac{1+4z_l}{\sqrt{dW}}\\
 &\le C_q n^{-q}+\frac C{\sqrt{tR}} (R/L)^\lambda
                    \sum_{l\ge0}2^{-l(\lambda-\omega)}
 =o\left(\frac H{\sqrt{tR}}\right).
 \end{aligned}
 \tag{CostoRedondeo}
$$
En efecto $\lambda(1-\theta)=\nu$ y $R^\nu=o(H)$ en el récord. Ésta es la razón de exigir $\omega<\lambda$ mientras que el conteo de bits requería $\omega>1$. Se eligió $q$ grande fijo.

Por independencia de las máscaras condicionalmente en el directo, el concurso devuelve uno con probabilidad
$$
      \|\bar\pi_n\|_2^2\ \ge\ c'\frac{H^2}{tR}=c'(H/R)^3 .
$$
Esto contradice (ConcursoFinito) porque $n^\beta(H/R)^3\asymp(H/R^\nu)^3\to\infty$. La selección de pendientes y los compactos son los de §69.5. Para el extremo el paso de la potencia tres a (Objetivo) es [I] (Vacio). $\square$

**Consecuencia.** Si $\mathcal C_n$ sólo da la palabra del directo, también basta la cota $O_K(n^{-\beta})$ para $\|\mathbb E[\pi_n\mid\mathcal C_n]\|_2^2$. En efecto $\bar\pi_n$ es medible respecto de esa palabra y menor o igual que $\pi_n$, de modo que se compara con esa proyección. La necesidad es Jensen. En esta versión se pueden completar las dos copias del directo independientemente dada su palabra común y usar los dos concursos originales. La tasa buscada para estas copias sigue abierta.

### 75.4. La misma codificación sin vecino

Se puede usar $b_j^a=h^a_{-j}$ y aceptar **cualquier empate** en el concurso redondeado. Con esta convención la necesidad se sigue de (DosSumas) de §70. Para la suficiencia, la probabilidad condicional de ganar originalmente en cero sin vecino en una ventana de radio $m$ domina $\pi_m(h)/2$. En efecto, si cero gana con vecino en la máscara, una de las dos ramas en cero alcanza el máximo y por lo tanto gana en el concurso de esa sola rama. Cada rama tiene la misma ley en incrementos, incluso a directo fijo. Se hereda así (GanadorGrande) en norma. Se usa $n=\lfloor\min(R,N_*/50)\rfloor$ para cumplir $N_*\ge41d$. La cota (RivalExactoSimple) de [persistencia en una ventana](persistencia_ventana.md) §10 da el mismo (CostoRedondeo) con las probabilidades condicionales sin vecino. Los demás pasos quedan intactos.

En particular, en esta versión las tres palabras pueden producirse con la **misma** regla a partir de tres listas directas de igual ley, invirtiendo los índices de las otras dos después de reconstruir. La regla avanza hacia afuera en cada rama, por lo que conmuta con invertir los índices.

## 76. Dos ensayos con los relojes de una losa

### 76.1. Cuatro premios entre esquinas

**Resultado bajo (CU).** En [dualidad de colores](dualidad_colores.md) §§7–8 se puede retirar toda entrada de equilibrio del criterio de discrepancias. Para $\xi=(p+1)/(2p)$ tomamos $T=N^{1/\xi}$,
$a=\lfloor-c_x T-A N\rfloor$, $b=\lceil-c_x T+A N\rceil$, $c_x=v'(x)$. Sea $G(i,j)$ el premio de $(i,-T)$ a $(j,0)$, con los cobros de la fila de partida permitidos. Usamos $-\infty$ sin acceso en la optimización y declaramos $M=0$ en el ensayo si falta algún acceso. Con todos los accesos ponemos
$$
 M=G(a,0)+G(b,N)-G(a,N)-G(b,0).
$$

Por intercambio $M\ge0$, y con acceso $M=0$ equivale a que se toquen algún óptimo de $a$ a $0$ y algún óptimo de $b$ a $N$. La potencia $p$ equivale a
$$
       \lim_{A\to\infty}\limsup_{N\to\infty}
                \sup_{x\in K}\mathbb P\{M=0\}=0
 \tag{MongeFinito}
$$
en cada compacto interior. Una segunda versión cuenta las unidades de $(r,s]$ entre dos pendientes exteriores fijas que llegan a $[1,N]$ desde $(a,b]$, con las unidades de la izquierda inicialmente prioritarias. En (NucleoNombres) cada corte de los índices de prioridad da la evolución de un mínimo de las dos alturas. (VelocidadNombre) recupera la lista intermedia por velocidades retrospectivas a horizontes enteros crecientes, volviendo a asignar los nombres al comenzar cada horizonte.

En ambas versiones el ensayo se compara con la masa $B(l,u)$ de $(l,u]$ en $[1,N]$. Si los orígenes de los dos óptimos extremos a pendientes $l,u$ quedan encerrados, el ensayo da al menos $B(l,u)$ por (EncerrarOrigen). Se toman $x-l=u-x=d_* A N/T$ con $d_*$ pequeño según (CU). Bajo la potencia, [G] (OriM) y [F] (EspP) dan probabilidad de fallo $O_q(A^{-q})$ tanto para ese encierro como para $B(l,u)\ge d_* A N^2/T$, con $A$ grande fijo y después $N$ grande. En el fallo de potencia, se usa el vacío de [I] (Hueco) en $N=\lfloor hR\rfloor$ con $l=\rho,\ u=\rho+\lambda H/R,\ x=(l+u)/2$. A $A$ fijo, $T/t\to\infty$ y $R_T=o(TH/R)$ por (EscBi). Así, con probabilidad tendiente a uno los orígenes quedan por fuera en el orden de (ExcluirOrigen), que da la cota superior por $B(l,u)$. La intersección con el vacío conserva probabilidad positiva. La prueba detallada en §8 de la referencia distingue las elecciones extremas de óptimos. El orden de límites es el de (Objetivo).

### 76.2. Una componente del bit en dos cajas

**Resultado bajo (CU).** En [predicción del bit](prediccion_bit.md) §§1–5, $Y=H^+_{0,T}(-\lfloor c_x T\rfloor,0)$ y $X=\mathbf1_{\{Y>b_*\}}$ con la mediana inferior $b_*$. Se consideran dos cajas en $0.49T\le u\le0.51T$, con $j+c_x(T-u)$ en $[-2n,-n]$ y $[n,2n]$, respectivamente. Se toma la proyección de Poisson de $X$ en los núcleos soportados en la unión con número de argumentos en **cada** caja en
$$
                      (b\log T,\ a T^{1-2/p}].
$$
Para $b>0$ bastante pequeño y $a>0$ fijo, basta y es necesario para la potencia $p$ que la segunda norma de esa proyección tienda a cero, localmente en $x$, cuando $T^\xi=o(n)$ y $n=o(T^{3/4})$. Pueden usarse más cajas a desplazamientos fijos disjuntos en unidades de $n$, por (CajasSimultaneas).

Para la necesidad se remuestrea toda la unión por confinamiento. Para la suficiencia el récord da un predictor creciente acotado por caja a partir de un recorte Lipschitz por debajo del bit y un promedio de traslaciones. En cada caja se eleva a una potencia fija dicho predictor, se normaliza a media uno y se resta uno. El contraste del bit promediado contra el producto de esos pesos centrados no se anula, por (ContrasteCajas). Toda combinación no vacía de sesgos da victoria con probabilidad alta por los puentes interiores, el ajuste de los enlaces y asociación. Los órdenes bajos de cada peso se descuentan por (ListaSemilla) y §37.1. Los altos cuestan por (EnergiaSemilla), que da orden $T$ para la integral del momento de cualquier orden fijo de la ganancia de inserción de $Y$ en la caja. La restricción de grados se conserva al ampliar las cajas interiores antes de aplicar Jensen a las traslaciones. Esto prueba la reducción, sin una estimación independiente de esos órdenes intermedios.

## 77. Amplificación del vacío en el récord

**Enunciado bajo (CU).** En el récord bilateral (RecBi) de [I] §7 para el fallo de una potencia $2<p\le3$, tomemos la pendiente $\rho$ del récord, $c=v'(\rho)$ y las escalas $H,t,R,d=H/R$. Afirmamos que para **todas** las sucesiones $\delta>0$ y $N$ entero positivo con
$$
                     \delta=o(d),\qquad N=o(R),
$$
se tiene en el acoplamiento estacionario ordinario
$$
                 \boxed{\quad\mathbb P\{J_\delta(\rho)>N\}\longrightarrow1.\quad}
 \tag{VacioAmplificado}
$$
Se usa el margen y las constantes locales de la selección en el intervalo ampliado. Es una afirmación condicionada al fallo de la potencia. Su consecuencia será una regla suficiente sin especificar cuán pequeña debe ser la tolerancia de vacío. No se deduce aquí el ajuste de (Objetivo).

La idea es probar una cota de concentración de la altura condicional en el pasado lejano. Se suma el efecto de exigir puentes altos en cada caja por separado. Las cajas son disjuntas y se eligen sin conocer el óptimo. Al aplicar la desigualdad de ocurrencia disjunta de [auditoría del vacío](auditoria_vacio.md) en muchos cortes, una probabilidad apreciable de discrepancia exigiría una variación de tamaño fijo en cada uno de muchos incrementos ortogonales de la predicción del mismo evento.

### 77.1. Insumos, unidades de medida y orden de límites

Para un camino de duración $s$ y desplazamiento $m$, de premio $G$, llamamos $G+\rho m-sv(\rho)$ a su premio centrado. Se suma sobre tramos al concatenar. Sólo se usan caminos accesibles. En las estimaciones de momentos para premios individuales se usa $H^+$ y por separado se paga la falta de acceso. Por [auditoría del vacío](auditoria_vacio.md) §3 y (TuboBit) de [un bit de un puente](bit_puente.md) hay $\tau,z,\pi,D>0$ fijos y un entero $k$ con $|k-c\tau t|\le D R$ tales que, desde un sitio fijado, en duración $\tau t$ se puede avanzar $k$ con premio centrado al menos $zH$ y dentro del tubo de radio $D R$ alrededor de la característica con probabilidad $\ge\pi$. Se toma el evento creciente de existencia de tal camino, que se decide dentro del tubo. Se amplía $D$ para absorber bordes y redondeos.

Elegiremos $J$ entero grande **fijo** y escribiremos
$$
    r=J^{7/4},\quad C_J=2r+J\tau,\quad w=C_J t,\quad
                     B=B_w,\quad W=R_w
$$
con (EscBi). En §77.2 se determinan constantes para la geometría de los caminos que son independientes de $J$. En §77.3 se fija $J$ para toda la prueba. Trabajamos con $m$ losas de duración $w$, desde $-mw$ hasta cero. Tomamos primero el límite superior en el récord para cada $m$ fijo y luego $m\to\infty$. Los cocientes de (EscBi) dan
$$
      B\le C J^{7/8}H,\quad W\asymp R_{rt}\ge J^{7/6}R,\quad
      B_{mw}\le\sqrt m\, B,\quad R_{mw}\le m^{3/4}W .
$$
Las constantes implícitas son uniformes en $J$ grande. En las pruebas probabilísticas de escala $w$ se puede avanzar primero suficientemente en el récord según los parámetros fijos.

### 77.2. Muchos tramos con movimiento y premio acotados

Numeramos las losas en orden cronológico, de $1$ a $m$. En el corte de tiempo físico $u\le0$ asignamos al sitio $i$ el índice $j=\lfloor(i-cu)/W\rfloor$. Un óptimo del equilibrio ordinario de pendiente $\rho$ hacia el sitio cero en cero da una lista $j_0,\ldots,j_m$ con $j_m=0$. Si $G_l$ es el premio centrado del tramo en la losa $l$, existen variables no negativas $Z_l(j)$, función de esa sola losa, tales que simultáneamente sobre los caminos
$$
             G_l/B+|j_l-j_{l-1}|\le C+Z_l(j_l),
       \qquad \mathbb P(Z_l(j)>a)\le C e^{-a},\quad a\ge0 .
 \tag{CostoListaVacio}
$$
En efecto, para las dos pendientes $\rho\pm W/w$ se usa el máximo libre centrado en la pendiente correspondiente, con destinos en el bloque $j$. Se divide por $B$, tomando el máximo de la parte positiva de ambos. La cota de cola es (PuBi) y ambas pendientes están en el margen. Al volver a $\rho$ se elige el signo según el desplazamiento centrado, lo que resta su módulo por $W/w$, pagando $O(B)$ por (CU). Puesto que $W^2=wB$, el redondeo de los índices cuesta a lo sumo uno en unidades de $B$.

Escribimos $V=\sum_l|j_l-j_{l-1}|$. Fuera de probabilidad $\le e^{-m}$ vale para **toda** lista con $j_m=0$
$$
                      \sum_l Z_l(j_l)\le C_1 m+V/2 .
$$
En efecto, para una lista fija se aplica Markov exponencial a parámetro $1/2$, por independencia de losas. La suma de los pesos $e^{-V/4}$ sobre esas listas vale $(\sum_{a\in\mathbb Z}e^{-|a|/4})^m$. Se elige $C_1$ grande fijo.

Para el óptimo, salvo probabilidad $O_q(m^{-q})$ a todo orden después de tomar límite superior en el récord,
$$
         \sum_l G_l\ge-m B,\qquad \max_l |j_l|\le C_2 m^{3/4}.
 \tag{ListaEquilibrio}
$$
Para la primera cota tomamos $i_*=-\lfloor cmw\rfloor$. El premio centrado total es la diferencia de altura centrada desde $i_*$ hasta el destino, menos el incremento inicial centrado desde $i_*$ hasta el origen elegido. El primer término tiene normas $O_q(B_{mw})$ por (CarBi). Por (TubBi) se puede confinar a todo el camino a radio $m^\epsilon R_{mw}$ con error de cualquier orden en $m$, tomando
$$
             0<\epsilon<3/4-(1+1/p_-)/2
$$
con $p_->2$ de (RecBi). Esto da la segunda cota pues $R_{mw}/W=m^{(1+1/p_-)/2}$. Para el incremento inicial aplicamos (EspBi) al radio $2m^\epsilon R_{mw}$ aumentando la duración. El costo en cualquier norma es $O_q(m^{2\epsilon/3} B_{mw})$, por (EscBi). Basta Markov a orden elevado pues $1/2+2\epsilon/3<1$. Se trabaja sin condicionar las cotas de perfil en el origen aleatorio.

En consecuencia $V\le C_3m$ y $\sum_l Z_l(j_l)\le C_4m$. Hay constantes $A,C_5$ independientes de $J$ tales que en al menos $3m/4$ losas
$$
                    |j_l-j_{l-1}|\le A,\qquad G_l\le C_5 B .
 \tag{TramoBueno}
$$
Además las listas con $V\le C_3m$ y $j_m=0$ son a lo sumo $C_6^m$ por la misma suma de pesos.

### 77.3. Una caja por bloque y enlaces fuera de la caja

En la losa $l$ reservamos $rt$ al comienzo y $rt$ al final. Queda un intervalo central de duración $J\tau t$. Para el bloque terminal de índice $j$, en el instante inicial $u_1$ de esa parte central, elegimos $x_1$ entero más próximo a $cu_1+(j+1/2)W$. El extremo de la parte central será $x_2=x_1+Jk$. Sea $E_{lj}$ el suceso de $J$ puentes altos sucesivos de §77.1 entre estos puntos, con extremos intermedios fijados por avances $k$. Es creciente, tiene probabilidad al menos $\pi^J$ y sólo usa los relojes en
$$
    \mathcal B_{lj}=\{(x,u)\text{ de la parte central}:
                  |x-cu-(j+1/2)W|\le (J+1)(D+2)R\}.
$$
Estas cajas son disjuntas para $J$ grande fijo pues $W\ge J^{7/6}R$. En particular los sucesos son independientes. Las partes de enlace no pertenecen a ninguna caja.

Sea $B_{lj}^{\rm enl}$ el éxito simultáneo de los siguientes enlaces en las dos partes reservadas de la losa. Se requiere ir desde todos los sitios iniciales de índices de bloque $i$ con $|i-j|\le A$ a $x_1$ y de $x_2$ a todos los sitios terminales del bloque $j$, con premio centrado en cada enlace $\ge -JzH/4$. Sólo se usan los relojes de esas dos partes. Afirmamos que
$$
         \lim_{J\to\infty}\limsup_{\rm récord}
               \sup_{l,j}\mathbb P((B_{lj}^{\rm enl})^c)=0 .
 \tag{EnlacesVacio}
$$
En efecto, a duración $s=rt$ los apartamientos de los avances valen $O_A(W+JDR)=O_A(R_s)$. Para dejar explícita la simultaneidad, damos el argumento del árbol de [G] (Todos) en estas escalas.

En el intervalo de sitios variables, a distancia $O_A(R_s)$ alrededor de la referencia característica, hacemos bisecciones hasta llegar a puntos, de profundidad $L\le C_A+\lceil\log_2 R_s\rceil$, prolongando los puntos ya separados con un solo hijo. A cada nodo se asigna el centro de su intervalo trasladado a la velocidad $c$ hasta su corte y redondeado. Las hojas están en el extremo variable. Entre niveles $a-1,a$, $1\le a\le L$, se usan duraciones $s_a=c_*s2^{-a/2}$ con $c_*>0$ elegido para que la suma no supere $s/2$. La raíz se une al extremo fijo en el tiempo restante. El orden de los cortes se invierte según el extremo variable sea el inicial o el final. Todos los premios se ensayan en tiempo directo.

En cada arista el error de desplazamiento es $\le C_A(1+R_s2^{-a})\le C'_A R_{s_a}$ por (EscBi), y en la raíz es $O_A(R_s)$. Las duraciones son al menos $c_A s^{5/8}$ pues $R_s\le s^{3/4}$. Por el cono y unión hay acceso en todas las aristas salvo probabilidad tendiente a cero. Por (PuBi) se acota la norma $q>6$ del máximo de los déficits centrados a nivel $a$ usando $H^+$ por
$$
            C_{A,q} 2^{a/q} B_{s_a}
                        \le C'_{A,q}2^{a(1/q-1/6)} B_s .
$$
Por la misma estimación en la raíz y suma, en acceso simultáneo el costo máximo de concatenar tiene norma $O_{A,q}(B_s)$ al multiplicar por el indicador de acceso. No se exige disjunción de los enlaces. Como $B_s\le J^{7/8}H$, esto prueba (EnlacesVacio).

Fijamos $\zeta>0$ tan pequeña que $2C_6\zeta^{1/4}\le e^{-1}$. Fijamos después $J$ grande para tener la disjunción de las cajas, $JzH/2\ge C_5 B+2H$ y la probabilidad de fallo de cada enlace simultáneo menor que $\zeta$ en el récord avanzado. Para una lista fija, por independencia temporal la probabilidad de al menos $m/4$ fallos de $B_{l,j_l}^{\rm enl}$ es a lo sumo $2^m\zeta^{m/4}$. Sumamos sobre las $C_6^m$ listas. Por tanto salvo una excepción de probabilidad de límite superior $O_q(m^{-q})$ para cada orden, el óptimo de §77.2 tiene al menos $m/2$ tramos con (TramoBueno), con $|j_l|\le C_2 m^{3/4}$ y con éxito de los enlaces. Llamemos a tales tramos utilizables. El éxito de $E_{l,j_l}$ permitiría unir sus extremos con premio centrado superior al original por al menos $2H$. Este último hecho sólo utiliza la existencia de los enlaces y el evento de la caja. En la comparación el resto del camino está fuera de la losa entera.

### 77.4. Una cota contra intervalos elegidos desde el pasado

Denotemos por $\mathcal F_m$ la información disponible al tiempo $-mw$, que incluye los perfiles ordinarios en acoplamiento y los relojes pasados. Las alturas se anclan en un tiempo determinista anterior o igual y se conservan las anclas. Los relojes posteriores son independientes de esa información. Sea $Y=h_0^\rho(0)$. Para todo intervalo cerrado $I$ de longitud a lo sumo $aH$ elegido con $\mathcal F_m$ se cumple, con $m\ge1$ entero y $a\ge0$ fijos,
$$
       \limsup_{\rm récord}\sup_I\mathbb P\{Y\in I\}
                  \le C(1+a)m^{-1/8}.
 \tag{AntiatomoFuturo}
$$
Se admite una traslación de $Y$ medible en $\mathcal F_m$. La cota es en la ley total, permitiendo optimizar la posición del intervalo para cada pasado.

Basta $a=1$, cubriendo en general por $\le1+\lceil a\rceil$ intervalos. Sea $F=\mathbf1_{\{Y>\sup I\}}$. Para cada par $l,j$ en el rango $|j|\le C_2 m^{3/4}$ ponemos $Q_{lj}=\mathbf1_{E_{lj}}/\mathbb P(E_{lj})-1$. Se tiene
$$
 \mathbb E[F Q_{lj}]\ge
    \mathbb P\{Y\in I,\ \text{tramo }l\text{ utilizable y }j_l=j\}.
 \tag{ElevarCaja}
$$
Para probarlo se fijan el pasado y todos los relojes fuera de la caja $\mathcal B_{lj}$. Si el evento de la derecha tiene probabilidad condicional positiva, existe una realización interior que lo verifica. Se conservan el prefijo y el sufijo del óptimo fuera de la losa en esa realización. Los enlaces requeridos también están en el exterior de la caja. En cualquier realización interior con $E_{lj}$, reemplazando el tramo completo se supera el extremo superior de $I$. Por tanto la media condicional del producto de la izquierda es uno menos la media condicional de $F$, que domina la probabilidad condicional de la derecha. Si ésta es cero, basta la asociación de $F$ y $E_{lj}$ como funciones crecientes del Poisson interior, por la prueba por particiones de [predicción del bit](prediccion_bit.md) §4. En particular, nunca se afirma que una caja vista desde el ganador sea independiente del ganador.

Sumando (ElevarCaja), por independencia y centrado de los $Q_{lj}$ y Cauchy,
$$
 \frac m2\big(\mathbb P\{Y\in I\}-\mathbb P\{\text{excepción de §77.3}\}\big)
   \le\mathbb E\left[F\sum_{l,j}Q_{lj}\right]
   \le (C m^{7/4}\pi^{-J})^{1/2}.
$$
Esto da (AntiatomoFuturo). La mejora compara la cantidad de tramos de un solo camino con la raíz de la cantidad de cajas que se ensayaron antes de conocerlo.

### 77.5. Probar un cuantil en cada corte

Escribimos $A=h^\rho,\ B^{\rm alt}=h^{\rho+\delta}$ para las alturas. Sea $\mathcal D=\{J_\delta(\rho)\le N\}$ en el corte final. Para cualquier $m$ fijo y umbral entero $b_m$ medible en $\mathcal F_m$, denotemos por $Q_m=\mathbb P(Y>b_m\mid\mathcal F_m)$ la cola condicional. Afirmamos, uniformemente en la elección de ese umbral,
$$
 \mathbb E[\mathbf1_{\mathcal D}\mathbf1_{\{Y>b_m\}}]
           \le \mathbb E Q_m^2+C m^{-1/8}+o(1).
 \tag{DosCertificados}
$$
Aquí y en las estimaciones que siguen $o(1)$ se entiende en el récord con los horizontes fijos. Para cotas dadas en límite superior se puede usar como resto positivo el exceso sobre la cota.

En $\mathcal D$ ningún óptimo de $B^{\rm alt}$ hacia cero puede encontrarse con uno de $A$ hacia $N$ en la losa completa desde $-mw$. En efecto el intercambio en un encuentro daría
$B^{\rm alt}_0(0)-A_0(0)\le B^{\rm alt}_N(0)-A_N(0)$, imposible por la discrepancia. En particular sus marcas cobradas son disjuntas.

El valor del primer óptimo al sustituir el perfil inicial por $A$ es al menos $Y-o_{\mathbb P}(H)$ sin condicionar en $\mathcal D$. Para verlo tomamos un óptimo hacia cero por cada perfil. Ambos orígenes están a distancia $O_{\mathbb P,m}(R)$ de $-cmw$, por (TubBi), el margen de pendientes y $mw\delta=o_m(R)$ por (CU). Si están en una ventana de radio $K'R$ alrededor de esa referencia, la pérdida frente al máximo de $A$ es a lo sumo la oscilación inicial de $B^{\rm alt}-A$ en ella, de esperanza $\le(2K'R+2)\delta=o(H)$ para cada $K'$ fijo, por orden. Se toma luego $K'$ arbitrariamente grande.

Asimismo $Y'=A_N(0)+\rho N$ satisface $Y'-Y=o_{\mathbb P}(H)$. Para cada $0<e<1$ fijo puede usarse (EspBi) con $R_s=eR$ cuando $N\le eR$, lo que da norma $\le C\sqrt e\,H$. El tiempo $s$ supera el mínimo de (EspBi) en el récord avanzado. Se hace luego $e\downarrow0$.

Fuera de probabilidad $o(1)$ las dos pérdidas tienen módulo $\le H$ y sobre $\mathcal D\cap\{Y>b_m\}$ dan certificados disjuntos de $Y>b_m-H,\ Y'>b_m-H$, ambos con la entrada de $A$. Condicionalmente en $\mathcal F_m$, los dos eventos son crecientes en los relojes futuros. Se aplica la desigualdad de ocurrencia disjunta como en [auditoría del vacío](auditoria_vacio.md) §5, fijando los umbrales antes de revelar esos relojes. Los testigos sólo usan sus listas de marcas y los orígenes fijados en cada certificado. Se puede truncar a una caja, discretizar por ocupación de celdas de tiempo y agotar los orígenes, pues los eventos de existencia de los certificados son crecientes. Se obtiene como mayorante en esperanza el producto de las dos probabilidades condicionales más $o(1)$. La primera excede $Q_m$ a lo sumo en la probabilidad condicional de $Y\in[b_m-H,b_m]$. Para la segunda basta $[b_m-2H,b_m]$ y la excepción $|Y'-Y|>H$. Como los factores son a lo sumo uno, (AntiatomoFuturo) da (DosCertificados).

Fijemos $0<q<1$ y elijamos $b_m$ el menor entero con $Q_m\le q$. La diferencia $q-Q_m$ está acotada por la masa condicional en $b_m$. Por (AntiatomoFuturo),
$$
                       \mathbb E|Q_m-q|\le C m^{-1/8}+o(1).
 \tag{CuantilFuturo}
$$
El anclaje entero de la altura puede hacerse en el primero de una lista finita de tiempos que se va a usar. En ningún paso se ancla retrospectivamente $Y$ en su valor final.

### 77.6. Ortogonalidad entre horizontes

Para $m>l\ge1$ fijos, la información $\mathcal F_l$ contiene $\mathcal F_m$. Ponemos
$$
 Z_m=\mathbb P(\mathcal D\mid\mathcal F_m),\quad
 F_m=\mathbf1_{\{Y>b_m\}},\quad
 Y_l^*=A_{-\lfloor clw\rfloor}(-lw)-\rho\lfloor clw\rfloor+lw v(\rho).
$$
Por (CarBi), $\|Y-Y_l^*\|_2\le C\sqrt l\,H$, con $J$ ya fijo. Por tanto para $K'\ge1$
$$
 \mathbb E|F_m-\mathbf1_{\{Y_l^*>b_m\}}|
          \le C l/(K')^2+C(1+K')m^{-1/8}+o(1).
 \tag{ResolverCuantil}
$$
Se aplicó (AntiatomoFuturo) a $[b_m-K'H,b_m+K'H]$. En particular se puede resolver la prueba con error pequeño en $\mathcal F_l$ si se toma $m$ lo bastante grande después de fijar $l$.

Supongamos por contradicción que en una subsucesión $\mathbb P(\mathcal D)\ge a_0>0$. Pongamos $q=a_0/2$. Por (CuantilFuturo) y (DosCertificados),
$$
   \mathbb E[(Z_m-\mathbf1_{\mathcal D}) F_m]
      \ge q a_0-q^2-C m^{-1/8}-o(1).
$$
Al sustituir $\mathbf1_{\mathcal D}$ por $Z_l$, el error se acota por el lado derecho de (ResolverCuantil), pues la versión de $F_m$ que usa $Y_l^*$ es medible en $\mathcal F_l$. En consecuencia, fijado $l$, se puede fijar $m>l$ tal que
$$
          \liminf_{\rm subsucesión}\|Z_m-Z_l\|_2\ge a_0^2/8.
$$
Primero se elige $K'$ suficientemente grande según $l,a_0$ y luego $m$ suficientemente grande según $K',a_0$. Se usa Cauchy con $\|F_m\|_2\le1$.

Arrancamos en $l=1$ y repetimos la elección más de $64/a_0^4$ veces, un número finito antes de avanzar en el récord. En todos los horizontes se usa el mismo evento final $\mathcal D$. El acoplamiento se puede iniciar en el tiempo más antiguo con ambas alturas ancladas en cero en la fila cero. Los cálculos condicionales con el pasado ampliado no cambian porque los relojes siguientes siguen siendo independientes y cada altura se traslada por una constante conocida. Las diferencias consecutivas de los $Z$ son ortogonales por expectativas condicionales anidadas. La suma de sus segundas normas al cuadrado es a lo sumo $\|\mathbf1_{\mathcal D}\|_2^2\le1$, contradicción al tomar límite inferior en la suma finita. Esto prueba (VacioAmplificado). $\square$

### 77.7. Basta una probabilidad positiva arbitraria de detectar la diferencia

**Consecuencia bajo (CU).** Para $\gamma=(p+1)/(p-1)$, la potencia $p$ equivale a que en cada compacto interior $K$ existan $A_K<\infty$ y $\epsilon_K>0$ con
$$
 \boxed{\displaystyle
 \liminf_{\delta\downarrow0}\ \inf_{x\in K}
   \mathbb P\{J_\delta(x)\le\lfloor A_K\delta^{-\gamma}\rfloor\}
                  \ge\epsilon_K .}
 \tag{UnaDeteccion}
$$
La necesidad se sigue de la dirección directa de [I] (Vacio). Si falla la potencia, se exige (UnaDeteccion) en el intervalo compacto ampliado de selección del récord. Como $Rd^\gamma\to\infty$, se puede tomar $N=\lfloor\sqrt{R d^{-\gamma}}\rfloor$, $\delta=(A_K/N)^{1/\gamma}$, aumentando $A_K$ a un número positivo si hace falta. Se tiene $N=o(R)$ y $\delta=o(d)$. Por los posibles redondeos basta aplicar (VacioAmplificado) con $N+1$. Resulta una probabilidad de detección tendiente a cero, contradicción. Para $p=3$ se deduce el ajuste de (Objetivo) por [I] (Vacio), con el orden de límites y el origen ordinario de §1.

### 77.8. Ventanas del tamaño del récord y orígenes comunes

**Refuerzo.** En (VacioAmplificado) también se admite $N\le C_*R$ con $C_*<\infty$ arbitrario fijo. Más precisamente, en este rango y para $0\le\delta=o(d)$, sea $\mathcal D^{\rm sep}_m$ la existencia de óptimos de $B^{\rm alt}$ hacia cero y de $A$ hacia $N$ sin encuentro desde $-mw$ hasta cero. Entonces
$$
       \lim_{m\to\infty}\limsup_{\rm récord}
                            \mathbb P(\mathcal D^{\rm sep}_m)=0.
 \tag{EncuentroProlongado}
$$
En particular se puede usar una sola pendiente en esa fórmula. Se incluyen los encuentros en ambos extremos de la losa.

**Prueba.** (EspBi) ahora da $\|Y'-Y\|_2\le C(C_*) H$, subdividiendo el intervalo en un número acotado de tramos. En §77.5 se utiliza tolerancia $m^{1/16} H$ en lugar de $H$. La probabilidad de fallo para la diferencia de alturas es $O_{C_*}(m^{-1/8})$ y la otra pérdida sigue siendo $o_{\mathbb P}(H)$ para $m$ fijo. El costo de los intervalos en (AntiatomoFuturo) pasa a $O(m^{-1/16})$. Por tanto (DosCertificados) vale con error $O_{C_*}(m^{-1/16})+o(1)$ para **cualquier** evento final $\mathcal D$ que implique la existencia de los dos óptimos disjuntos a ese horizonte. Sólo se integra la desigualdad para los certificados condicionalmente en el pasado, y no hace falta que $\mathcal D$ sea creciente.

Para una contradicción, si para horizontes enteros arbitrariamente grandes el límite superior es mayor que $a_0>0$, fijamos primero la cadena finita de §77.6 con el nuevo error. Elegimos luego uno de esos horizontes mayor que el último de la cadena y tomamos $\mathcal D$ igual a la separación a dicho horizonte. Los sufijos de los óptimos son óptimos con las entradas de equilibrio correspondientes en cada corte por la evolución de alturas. Así se dispone de los certificados en toda la cadena, y la misma suma ortogonal da la contradicción en una subsucesión. El evento de detectar la discrepancia implica separación a cualquier horizonte por intercambio. $\square$

**Uniformidad en la ventana de pendientes.** En (EncuentroProlongado) y (VacioAmplificado) se puede reemplazar la pareja por $x,x+\delta$ con $|x-\rho|\le a d$ para una constante $a>0$ pequeña fija, manteniendo las escalas del mismo récord. En efecto en §77.1 el mismo puente con desplazamiento $k$ pierde en el centrado a $x$ a lo sumo
$$
             (D a+C\tau a^2)H
$$
por (CU), $dR=td^2=H$. Se fija $a$ para mantener $z/2$, ampliando $D$ por la variación de velocidad de tamaño $O(a d)$ en duración $\tau t$. Todas las pendientes de (PuBi), (EspBi), (CarBi) y (TubBi) utilizadas después siguen dentro del margen, pues $W/w\le d$ y $d=O(\sqrt b)$ donde $b=1/H$. Se repite la prueba a velocidad $c_x$ con esas constantes. El argumento por subsucesiones permite el supremo determinista sobre $x$ y $N\le C_* R$.

### 77.9. Un único ensayo de corriente o de cuatro esquinas

En (UnaDeteccion) se puede sustituir la distancia por el tiempo hasta el siguiente evento de transferencia de discrepancia en una fila ordinaria. La suficiencia usa el cono de [I] §10.1. Si los primeros $\lceil 3A_K\delta^{-\gamma}\rceil$ sitios coinciden al inicio, para observar una transferencia por el último en tiempo $A_K\delta^{-\gamma}$ hace falta una cadena de primeras marcas desde la izquierda, de probabilidad tendiente a cero. El último sitio es determinista, así que tiene la probabilidad ordinaria de la prueba. La necesidad usa el ajuste temporal de [I] §10.1 o el siguiente argumento. En duración $T=A_K\delta^{-\gamma}$ el incremento de corriente de cada pendiente $y$ tiene media $Tv(y)$ y norma del desvío $O_K(T^\nu)$ bajo la potencia, por (TubDos) y (EspP) entre los extremos de la traslación característica. La diferencia de medias es al menos $c_K T\delta$. Si no hubo transferencia, los dos incrementos son iguales. La probabilidad de igualdad es a lo sumo $C_K A_K^{-1/\gamma}$ por Markov. Se toma $A_K$ grande fijo.

En la notación de [PRIMER_PROBLEMA](../PRIMER_PROBLEMA.md), bajo Palm **por eventos** de desacuerdo de salida, con $G$ la brecha al siguiente y $\mathbb E_{\mathcal D}^*$ su esperanza de Palm, la nueva condición necesaria y suficiente es
$$
 \boxed{\displaystyle
   \exists A_K<\infty:\quad
    \liminf_{\delta\downarrow0}\inf_{x\in K}
       \frac{\mathbb E_{\mathcal D}^*(G\wedge A_K\delta^{-\gamma})}
            {\mathbb E_{\mathcal D}^*G}>0 .}
 \tag{FraccionPalm}
$$
En efecto, el conjunto de tiempos en una brecha que ven el siguiente evento en a lo sumo $T$ tiene longitud $G\wedge T$. Se divide por la brecha media para pasar a tiempo ordinario. La intensidad es positiva por [Palm por unidad](palm_unidades.md) §3 y hay eventos en ambos sentidos por la ley de grandes números y la diferencia estricta de flujos. No se cambia a Palm por masa ni se usa renovación. En el extremo se pregunta si una fracción positiva uniforme de la media se conserva al truncar a una constante por $\delta^{-2}$.

En (MongeFinito) de §76.1 basta asimismo que existan $A_K,\epsilon_K>0$ con
$$
            \liminf_{N\to\infty}\inf_{x\in K}
                   \mathbb P\{M_{N,A_K}(x)>0\}\ge\epsilon_K .
 \tag{UnaEsquina}
$$
Idéntica conclusión para $P_{N,A_K}$ de (RectangulosFinitos). Para la necesidad se usa §76.1. En el fallo se puede fijar $x=\rho$, $N=\lfloor R\rfloor$, $T=N^{1/\xi}$ y $L=T/t\to\infty$. Tomamos $l=\rho-d L^{-1/8}$ y $u=\rho+d L^{-1/8}$. La masa de $(l,u]$ en $[1,N]$ se anula con probabilidad tendiente a uno por §77.8. Además
$$
       \frac{R_T}{Td}\le L^{-1/4},
        \qquad \frac N{Td}\le L^{-1}.
$$
Por (CU) y (TubBi) se verifica la disposición de (ExcluirOrigen) con probabilidad tendiente a uno para cada $A_K$ fijo. Por eso ambos ensayos dan cero con esa probabilidad. Esta contradicción prueba la suficiencia. Las cotas de detección y de fracción de la media permanecen pendientes.

## 78. Otros resultados para concursos y premios de puentes

**Avances parciales bajo (CU).** En [persistencia en una ventana](persistencia_ventana.md) §§11–12 se prueba (RivalRelativo) para una lista determinista cualquiera. Una máscara ordinaria independiente da al rival a distancia entre $d$ y $2d$ y déficit $\le z$ un costo relativo $C(1+z)d^{-\sigma}$ ante candidatos de tolerancia unitaria, con los pesos espaciales de §1 de esa nota. Se admite $\sigma<(q-1)/(2(q+1))$ si se dispone de la potencia $q>2$ en una ampliación. Se combina con la cota absoluta (RivalExacto) en segunda norma tras promediar la máscara. En (ConcursoPorBloques) se ensayan las sumas de máximos de bloques de cada una de las tres listas centradas por separado. Para $p=3$ basta transmitir $O(n^{0.402})$ bits por lista. Sigue abierta la cota $O_K(n^{-3/2})$ para el éxito de los dos ensayos.

En [predicción del bit](prediccion_bit.md) §7, (KendallPuente) equivale a la potencia $p$ por comparación del signo de las diferencias de premios de dos puentes trasladados entre réplicas independientes. El rango aleatorizado da el signo no negativo aun con empates. En [enlaces cobrados](enlaces_cobrados.md) §§1–10, (GradosConEnlaces) impide deducir la extinción de grados logarítmicos simplemente de los costos de añadir una marca y listas cortas en la franja central. En ese ejemplo se cobran los enlaces reales y se exige pasar por una de varias listas de puntos prefijados. Para la semilla sin restricciones, (CorteUniforme) controla la esperanza del costo total de inserción en cualquier tiempo interior. La prueba condiciona por el exterior de un intervalo temporal, usa la conmutación del generador con el semigrupo y promedia el costo por Mecke.

## 79. Dos marcas y un máximo creciente

**Resultado bajo (CU).** En la ley ordinaria de equilibrio de pendiente $s\in K$, con $K$ compacto interior, se tiene
$$
 \boxed{\displaystyle
 -\tfrac12\mathbb E f(\eta_0)^2\le
 C_n(s)=\operatorname{Cov}_s\left(f(\eta_0),\sum_{a=1}^n\eta_a\right)
 \le C_K\log^4(2+n) .}
 \tag{ActividadLog}
$$
Aquí $f(x)=1+x^+$ y $n\ge1$. Se cuenta sólo una ganancia del máximo izquierdo en cierto nivel. Esto evita exigir una operación que produzca dos caminos óptimos separados en el corte mismo. El costo del cambio de medida se estima contrayendo los tiempos de las marcas anteriores que pueden influir en la inserción.

### 79.1. Integrando de dos marcas

Usamos [predicción del bit](prediccion_bit.md) §§8–9, (DeslizarActividad), y [extinción de marca](extincion_marca.md) para el corte finito. Recordamos las definiciones para fijar los signos. Escribimos $F=h_0(0),G=h_n(0)$ con un ancla común anterior a todo el cálculo. En el corte $v\in(-T,0)$, $T=(1+n)^{60}$, $h_i=h_i(v-)$ y $B_i^F,B_i^G$ son ahora los premios futuros **sin restar el valor final**, con $-\infty$ si falta acceso. Para una arista $i,j=i+1$ ponemos $H_a=1+\max(h_{a-1},h_a)$ y
$$
 a_F=H_i+B_i^F-F,\quad b_F=H_j+B_j^F-F,\quad
 x=b_F^+-a_F^+,\quad
 d=(1+H_i+B_j^F-F-\max(0,a_F,b_F))^+ .
$$
Los correspondientes símbolos de $G$ son $a_G,b_G,y,e$. El exceso $d$ mide la ventaja del orden $i,j$ respecto de $j,i$ al añadir dos marcas consecutivas en $v$. Definimos
$$
 I_i(v)=\int_0^{(e-d)^+}\min(x^-,y^-+z)\,dz .
$$
Por la prueba de (DeslizarActividad) hasta tiempo $-T$ y la cota del resto,
$$
 C_n(s)+\tfrac12\mathbb E f(\eta_0)^2
        =\int_{-T}^0\mathbb E\sum_i I_i(v)\,dv+ O_K(1).
 \tag{CorteActividad}
$$
La cota inferior de (ActividadLog) se sigue de la identidad de horizonte infinito. Se tiene $d,e\le(1+H_i-H_j)^+\le f(\eta_i)$, $x^-\le f(\eta_i)$ y por tanto $I_i\le f(\eta_i)^2$. Si $I_i>0$ entonces $x<0,\ e>d$, $a_F>0$ y $B_j^G$ es finito.

### 79.2. La cuenta determinista

En un ambiente real escribamos $\Delta=G-F$ para la diferencia de los dos valores finales y, moviendo el corte $u$, pongamos
$$
 L(u)=\max\{h_k(u)+B_k^F(u): B_k^F(u)>-\infty,\
                          B_k^G(u)<B_k^F(u)+\Delta\}.
 \tag{IzquierdaEstricta}
$$
El máximo vacío es $-\infty$. En cada corte se incluyen en $h$ las marcas ya procesadas y en $B$ sólo las restantes. Siempre $L\le F$. Es no decreciente. En efecto para un sitio admisible antes de una marca se sigue una continuación óptima a $F$ a través de esa marca. El puntaje hacia $F$ en el sitio alcanzado no baja. Si allí la desigualdad estricta fallase, siguiendo el mismo paso y luego la mejor continuación a $G$ ya fallaría antes. Esto también prueba la propiedad entre cortes arbitrarios. Por integralidad, para $b\ge0$ entero,
$$
 \#\{\text{marcas con salto estricto de }L
                     \text{ y }L(\text{después})\ge F-b\}\le b+1 .
 \tag{CuentaIzquierda}
$$

Supongamos $I_i(v)>0$ en el ambiente original. En el ambiente con dos marcas adicionales $i,j$ en ese orden, los valores finales son
$$
        F'=H_i+B_i^F+d,\qquad G'=1+H_i+B_j^G .
$$
Se usa la nueva diferencia $\Delta'=G'-F'$. Justo después de $j$ el sitio $i$ califica para (IzquierdaEstricta), pues
$$
       H_i+B_i^G\le G'-e<G'-d=H_i+B_i^F+\Delta' .
$$
Justo antes de $j$ sus dos premios futuros son $\max(B_i^F,1+B_j^F)=B_i^F+d$ y $1+B_j^G$. Ya no califica por igualdad. El sitio $j$ tampoco califica en ninguno de los dos cortes, pues $1+H_i+B_j^F\le F'$ y el premio de cada destino aumenta en uno hacia atrás en $j$ si es finito. Para los demás sitios ambos puntajes están inalterados respecto del ambiente original, en particular el de $F$ es a lo sumo $F$. Se concluye
$$
          L'(v-)\le F < H_i+B_i^F=L'(v)=F'-d,
 \tag{SaltoDos}
$$
donde $v-$ aquí se lee entre las dos inserciones y la prima distingue el ambiente modificado. Este argumento incluye la falta de acceso cruzado. No se afirma que las ramas que salen de $i$ y $j$ sean óptimas para ambos destinos a la vez.

### 79.3. Convertir las dos inserciones en un salto observado en los relojes ordinarios

En $(v-1,v)$ sea $\mathcal P$ el conjunto de marcas desde las que parte una cadena en tiempos estrictamente crecientes hasta la marca ficticia $(i,v)$, permitiendo saltos de fila de módulo a lo sumo uno, incluido cero. Sea $k_i(v)=|\mathcal P|$. Hay constantes absolutas $a,C>0$ tales que
$$
                  \mathbb P(k_i(v)>b)\le C e^{-a b}.
 \tag{TamanoPasado}
$$
En efecto, una cadena de al menos $m$ marcas tiene probabilidad $\le3^m/m!$ por la cuenta de palabras desde el extremo fijo. Se toma $m=\lfloor b/10\rfloor$ para $b$ grande. Sin tal cadena, todas las marcas están en una banda de $2m+1$ filas y la cola de su conteo total se acota por Chernoff.

Para enteros $b\ge1$ escribamos $E_i(v)=\{I_i(v)>0,\ f(\eta_i(v-))\le b,\ k_i(v)\le b\}$. Se cumple
$$
 \boxed{\displaystyle
      \int_{-T}^0\mathbb E\sum_i\mathbf1_{E_i(v)}\,dv
                         \le e(b+1)^2 .}
 \tag{MarcasReales}
$$
Aquí $e$ en el mayorante es la base del logaritmo natural. Ponemos $\epsilon=1/(b+1)$. Para $i,v$ fijos, contraemos todos los tiempos de $\mathcal P$ por la transformación
$$
         t\longmapsto v-1+(1-\epsilon)(t-v+1).
$$
Se preserva el orden de todo par de marcas a distancia de filas cero o uno. En efecto se conserva dentro de $\mathcal P$, y una marca exterior anterior y vecina de una interior también pertenecería al conjunto si su tiempo estuviese en la unidad. Las demás no se pueden cruzar en contra del orden. Por lo tanto $\mathcal P$ es identificable en la salida por la misma definición con extremo $(i,v)$, y la transformación es inyectiva. La altura en el corte no cambia, ya que los operadores en filas no vecinas conmutan.

La ley imagen restringida a $E_i(v)$ tiene densidad a lo sumo $(1-\epsilon)^{-b}\le e$ respecto del Poisson. En efecto, el evento $k_i(v)\le b$ y la lista de tiempos que se mueven en él se determinan en $|j'-i|\le b+1$ buscando hasta $b+1$ antecesoras. Se condiciona en el exterior de esa caja de una unidad temporal y en los conteos por fila en ella. En los símplices de tiempos ordenados la densidad original es constante. Se parte según los órdenes y el subconjunto a mover, y el jacobiano en cada pieza es $(1-\epsilon)^{k_i(v)}$. Por inyectividad no se paga el número de piezas. La evolución puede anclarse antes de $-T-1$, sin usar para el ancla las marcas que se mueven.

En la imagen no hay ninguna marca en las filas $i-1,i,j$ en $(v-\epsilon,v)$. Ponemos una marca en $i$ a tiempo $u$ uniforme en ese intervalo, seguida de una en $j$ a tiempo $v$. La primera conmuta con todas las que quedaron entre $u$ y $v$. Así las alturas inmediatamente antes y después de $j$ y los premios futuros son los de (SaltoDos), y no hubo otra marca en $i$ entre las dos. Al olvidar el resto de las restricciones, la integral de la izquierda de (MarcasReales) está acotada por $e/\epsilon$ veces
$$
   \sum_i\int_{-T}^0\int_{v-\epsilon}^v
       \mathbb P\left\{\begin{array}{l}
       \text{en el ambiente con las marcas }(i,u),(j,v),\\
       \text{la primera es la última de }i\text{ anterior a }v,\\
       \text{la segunda se cuenta en (CuentaIzquierda)}
                   \end{array}\right\}\,du\,dv .
$$
Por Mecke para pares de marcas esta integral es la esperanza del número de pares reales con esas propiedades. Para cada segunda marca la primera tiene a lo sumo una elección y el nivel $\Delta$ en (CuentaIzquierda) se calcula una sola vez en el ambiente real. Se obtiene la cota anunciada.

### 79.4. Truncamiento y una ganancia logarítmica

De hecho se obtiene una potencia menor del logaritmo. En (SaltoDos) el máximo izquierdo atraviesa, hasta $F'-d$ inclusive, al menos $a_F$ niveles enteros estrictamente por encima de $F$, incluso si su valor previo fuese $-\infty$. En particular, si $f(\eta_i)\le b$, se atraviesan al menos $x^-$ niveles en $[F'-2b,F']$, pues $x^-\le a_F\le f(\eta_i)$ y $d\le f(\eta_i)$. Como $e-d\le b$ en ese suceso, (MarcasReales) con el peso del número de niveles atravesados en lugar del indicador da
$$
          \int_{-T}^0\mathbb E\sum_i I_i(v)\mathbf1_{E_i(v)}\,dv
                  \le e\, b(b+1)(2b+1).
$$
El número de niveles cruzados se suma a lo largo de todos los saltos del mismo $L$ y cada nivel se cuenta a lo sumo una vez.

Los demás sumandos no nulos requieren $f(\eta_i)>b$ o $k_i(v)>b$. Se aplican (TamanoPasado), la cola exponencial local de [F] (EspP) y Cauchy con la cuarta potencia de $f$. En $-4T\le i\le0$ el pago integrado es $\le C_K T(1+T)e^{-c_K b}$. Para $i>0$ falta acceso a $F$. Para $i<-4T$ hace falta una cadena de $|i|$ avances específicos en duración $\le T$ y se paga $C_K T\sum_{m>4T}(T^m/m!)^{1/2}\le C'_K$. Basta fijar $b=\lceil C'_K\log(2+n)\rceil$ con $C'_K$ grande. Por (CorteActividad) resulta
$$
             \boxed{\displaystyle C_n(s)\le C_K\log^3(2+n).}
 \tag{ActividadLogTres}
$$
Esto incluye (ActividadLog). $\square$

## 80. Todas las potencias estrictamente inferiores a tres

**Consecuencia de (ActividadLogTres) bajo (CU).** Para todo compacto interior $K$ hay $C_K<\infty$ tal que, para $n\ge2$ y $s,s+\delta\in K$ en acoplamiento ordinario,
$$
   \boxed{\displaystyle
       \mathbb P\{J_\delta(s)>n\}
          \le \frac{C_K\log^3(2+n)}{\delta^2 n}.}
 \tag{VacioLogTres}
$$
Así, para cada $\gamma>2$ fijo se obtiene el ajuste a exponente $\gamma$ y, por [I] (Vacio), la potencia $p=(\gamma+1)/(\gamma-1)$ si $2<\gamma<3$. Dada una potencia anterior $\gamma_0>2$ se puede tomar, por ejemplo, $\gamma'=1+\gamma_0/2$. El costo logarítmico en (VacioLogTres) es independiente de esa elección. Para $\gamma=2$ queda una pérdida que diverge con $\delta\downarrow0$.

### 80.1. Comparación de actividad y gradiente

Usamos el cálculo de [borde y actividad](borde_actividad.md) §§1–4. Damos una verificación con un pequeño margen en la potencia que evita necesitar la estimación puntual óptima de dos observaciones. Para $n$ diádico, $w(x)=(1-|2x-1|)^+$, $w_i=w(i/n)$ escribimos
$$
       X=\sum_i w_i(f(\eta_i)-v(s)),\qquad
       Y=\sum_i w_i(\eta_i-s),\qquad c=v'(s).
$$
Por (CoronasActividad) y suma por partes se tiene
$$
                 \mathbb E XY\le C_K n\log^3(2+n).
$$
En efecto para $c_j=\operatorname{Cov}(f(\eta_0),\eta_j)$, la estacionariedad aplicada al producto de dos gradientes no vecinos da $c_j=c_{1-j}$ para $j\ge2$, usando mezcla espacial para fijar la constante en la ecuación de diferencias. La mezcla se obtiene aproximando por funciones de un número finito de filas de relojes por [A] §3. La autocorrelación de los pesos es $n\Gamma(j/n)+O(1)$ con $\Gamma(u)=\int w(x)w(x+u)\,dx$ no creciente para $u\ge0$, Lipschitz y de soporte $[-1,1]$. El corrimiento de un sitio en la simetría cuesta $O(n)$ en total y basta la cota superior de $\sum_{j=1}^l c_j=C_l$ para $l\le n$.

Supongamos disponible en una ampliación una potencia $2<p<3$ y pongamos $\nu=2/(p+1)$, $\xi=(p+1)/(2p)$. Para cada $\epsilon>0$ pequeño fijo usaremos
$$
            \|Y\|_2\le C n^\nu,\qquad
            \|\mathcal L Y\|_2\le C_\epsilon n^{\nu-1+\epsilon}.
$$
La primera se deduce por suma por partes de [F] (EspP). Para la segunda, $\mathcal L Y=\sum_i(w_{i+1}-w_i)(f(\eta_i)-v(s))$. Basta la cota de covarianza de dos actividades separadas por $l$ de orden $O_\epsilon(l^{-2(1-\nu)+2\epsilon})$, por suma doble. Esta cota es consecuencia de (DosPuntos) en [pasado simétrico](pasado_simetrico.md) §5. Para explicitar el margen, se puede proceder así.

Para $l$ grande tomamos duración $a=\lfloor l^{1/\xi-\epsilon}\rfloor$ y $\lambda=l^{-(1-\nu)+\epsilon}$. Condicionalmente en todo el pasado hasta $-a$, sustituimos en cada uno de los dos cálculos los relojes de fuera del tubo de radio $l/4$ alrededor de su característica por relojes nuevos independientes, separados entre sí y de todos los originales. Las dos observaciones resultantes son condicionalmente independientes y cada una conserva su ley condicional original. La probabilidad de cambiar alguna es $O_M(l^{-M})$ para todo $M$ por [G] (TubM) en régimen de potencia en ambos ambientes y ambos destinos vecinos, pues $l/a^\xi\sim l^{\xi\epsilon}$. Basta por Hölder que la esperanza condicional de la actividad centrada en cada sitio tenga segunda norma $O(\lambda)$.

En efecto desde $-a$ ponemos dos equilibrios de pendientes $s\pm\lambda$ con entradas independientes del pasado, compartiendo los relojes futuros con la observación. Sus actividades tienen esperanzas condicionales $v(s\pm\lambda)$. Por (CU), los orígenes típicos de la pendiente mayor quedan a la izquierda de los originales, y los de la menor a la derecha, aun comparando destinos vecinos. La separación de los centros es al menos $\kappa a\lambda-1$ y $a\lambda/a^\xi\sim l^{\xi\epsilon}$. Por [G] (OriM) y el intercambio de caminos se encierra la actividad entre ambas salvo una probabilidad $O_M(l^{-M})$ a todo orden. Para la cota superior se cruzan el óptimo de la pendiente mayor al destino derecho con el original al destino izquierdo. Al permutar colas resulta el orden de los gradientes, y se usa que $f$ es creciente. Para la otra cota se intercambian los papeles. El error en segunda norma aun después de condicionar es despreciable por Jensen y Hölder con los momentos locales. Como $v$ es localmente Lipschitz resulta la cota requerida.

En el intervalo $[0,n]$ ponemos $D(t)=\int_0^t(X(u)-cY(u))\,du$. Por (PrimitivaActividad) de la misma nota de borde,
$$
                       \sup_{0\le t\le n}\|D(t)\|_2\le C n^{1+1/p}.
$$
Recordemos que se reemplaza la integral de $X$ por las corrientes centradas ponderadas, con costo $O(\sqrt{nt})$ por compensación. Para $j=\lfloor ct\rfloor$, cada corriente centrada en $i$ es la suma inicial de los gradientes centrados de $i-j+1$ a $i$ más el desvío característico $h_i(t)-h_{i-j}(0)-tv(s)+sj$, de segunda norma $O((1+t)^{1/p})$ por §25.3. En $Y(u)$ se usa el mismo control en diferencias vecinas, con costo $O((1+u)^{1/p})$ por suma por partes y la variación acotada de los pesos. Integrar la suma trasladada con factor $c$ da la misma suma doble, salvo una fracción de un paso de costo $O(n^\nu)$.

Por integración por partes en $D(t)Y(t)$, continuidad de $D$ y estacionariedad,
$$
        n\,\mathbb E[(X-cY)Y]=\mathbb E[D(n)Y(n)]
                    -\int_0^n\mathbb E[D(u)\mathcal L Y(u)]\,du .
$$
A $n$ fijo se compensa la parte martingala por los momentos locales de cuarto orden y Hölder. Por Cauchy y $c$ separado de cero obtenemos
$$
         \mathbb E Y^2\le C_{K,\epsilon}
              (n\log^3(2+n)+n^{\nu+1/p+\epsilon}).
 \tag{ActividadSuaveLog}
$$

### 80.2. Dos aplicaciones, sin iterar hacia el extremo

Tomamos una potencia previa $p>2$ de [G] (Pol), menor que tres. Se fija $\epsilon>0$ tan pequeño que $\nu+1/p+\epsilon<7/6$, posible porque para $p=2$ la suma sin $\epsilon$ vale $7/6$. En particular $\mathbb E Y^2\le C_K n^{7/6}$. Si coinciden los primeros $n$ gradientes en las dos pendientes, los valores no centrados de $Y$ coinciden y las medias distan $\delta n/2$. Por Chebyshev,
$$
         \mathbb P(J_\delta(s)>n)\le C_K/(\delta^2 n^{5/6}),
$$
extendiendo a todo $n\ge2$ con el diádico inferior. Da ajuste para $\gamma=12/5$ y por [I] (Vacio) se dispone de la potencia $17/7$ localmente. Si la potencia previa era mayor se puede disminuir directamente.

En la segunda aplicación con $p=17/7$ se tiene $\nu+1/p=7/12+7/17=203/204$. Tomamos $0<\epsilon<1/204$. Entonces $\mathbb E Y^2\le C_K n\log^3(2+n)$, y el mismo argumento da (VacioLogTres). Todas las ampliaciones compactas son finitas en número y se hacen dentro del intervalo de (CU). Se obtiene también ajuste en la escala $\delta^{-2}\log^3(2/\delta)$, tomando primero $\delta\downarrow0$ a $A$ fijo y luego $A\to\infty$. $\square$

## 81. Dos máximos a una arista de distancia

**Lema bajo (CU).** Vamos a demostrar una estimación sin factores logarítmicos. Se usan las potencias ya obtenidas en §§79–80 para controlar lo que puede cobrar un camino en una banda angosta. No se utiliza la presión cúbica.

### 81.1. Enunciado y organización de las cotas

Fijamos dos destinos ordinarios en $(0,0),(n,0)$, $n\ge1$, y el equilibrio entero de pendiente $s$ en un compacto interior $K$. Usamos $c=v'(s)$ y escribimos $V=v(s)$ para no confundir el flujo con la época del corte $v$. Se permite ampliar $K$ dentro del intervalo de (CU). En $v\in[-N,0]$, con $N$ finito arbitrario, sean $B_k^F,B_k^G$ los premios futuros sin centrar hacia esos dos destinos, como en §79. Sean $F,G$ sus alturas finales desde el equilibrio y $h_k=h_k(v)$ las alturas en el corte. Los cortes de Lebesgue casi seguramente no llevan una marca. Cuando se use un intervalo pasado se mantienen anclas desde antes de ese intervalo.

Con $j=i+1$ pedimos
$$
 J_i(v)=\{B_i^F,B_j^G\ \text{finitos},\
                       B_i^F+B_j^G>B_i^G+B_j^F\}.
$$
Este símbolo local para la condición de Monge se distingue de la distancia $J_\delta(s)$. Dados los relojes futuros y en $J_i(v)$ escribimos
$$
 b_{i,k}=\max(B_k^F-B_i^F,B_k^G-B_j^G),\qquad
 Y=h_i,\qquad D_i=\max_k(h_k+b_{i,k})-Y .
$$
Es una única lista de precios dada por el futuro. El precio puede ser $-\infty$. Se tiene $b_{i,i},b_{i,j}\ge0$. Para familias de sucesos $E=E_i(v)$ escribimos
$$
 \mu(E)=\int_{-N}^0\mathbb E\sum_i\mathbf1_{J_i(v)}\mathbf1_{E_i(v)}\,dv,\qquad
 M(z)=\mu(D_i\le z),\qquad A=\sup_{z\ge0}\frac{M(z)}{(1+z)^d}.
$$
Integrales de variables no negativas se denotan también por $\mu$. A $n,N$ fijos $A<\infty$ por el cono del primer destino. Probaremos, con un exponente absoluto $d$ fijo suficientemente grande,
$$
                  \boxed{ A\le C_K\quad\text{para todo } n,N .}
 \tag{AristaCercana}
$$

Tomamos $p=11/4$ por §80 y [I] (Vacio), $\xi=15/22$ y $\alpha=69/100$. Usaremos [candidato estricto](candidato_estricto.md) §§1–4 con esta elección. Se fija $z\ge0$ y se escribe $r=r_0\lceil1+z\rceil$ para un entero $r_0$ suficientemente grande que se elegirá al final. Servirán las escalas enteras
$$
       P=r^{20},\qquad W=10P,\qquad Z=W^4,\qquad
       L=Z^{12},\qquad S=2L^{30}.
 \tag{EscalasArista}
$$
Se trabaja siempre con las mismas escalas al comparar medidas para este $z$.

Llamaremos error a una cantidad no negativa acotada, para cada $q>0$, por $C_{K,d,q} r^{-q} A$. Toda suma de una cantidad polinómica en $r$ de errores con constantes uniformes sigue siendo un error. También lo es, **en intersección con $D_i\le u$ para $u$ polinómico en $r$**, el costo en $\mu$ de cualquiera de los siguientes fallos.

1. Una prueba de los relojes hasta $v$ en una losa de duración polinómica, eventualmente con auxiliares independientes, cuya probabilidad es menor que toda potencia inversa de $r$ a futuro e índice fijos, uniformemente en la entrada. Es (RecienteEstricto).
2. Que un gradiente en un sitio fijado por el futuro, incluso a una antigüedad polinómica, exceda en módulo una potencia positiva de $r$. Es (GradienteEstricto).
3. Que algún óptimo de equilibrio a un sitio fijado por el futuro, en un corte de antigüedad polinómica, se desvíe en las últimas $a$ unidades de tiempo más de $D a^\alpha$ de su característica, para $a$ que crece como potencia positiva de $r$. Es (TuboEstricto) y (TuboAnteriorEstricto). Se toma $D$ fijo localmente uniforme.

Estos controles se usan antes de condicionar en ningún ganador. Las constantes de los errores no dependen de $n,N,z,r_0$. La magnitud $A$ en los errores se refiere siempre a la misma pareja $n,N$ y pendiente, aun si el pasado consultado se extiende antes de $-N$.

### 81.2. Apartar a los competidores lejanos sin elegir ganadores de lado

Sea $E=E_i(v)$ el suceso formado por las siguientes cotas, todas con la misma $Y=h_i$,
$$
 \begin{array}{rll}
      h_k+b_{i,k}\le Y-3r &&(|k-i|>W),\\
      h_k\le Y+Z,\qquad b_{i,k}\le Z,\qquad
                      h_k+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{array}
 \tag{RestriccionesArista}
$$
En particular $D_i\le Z$. Afirmamos
$$
                         M(z)\le C\mu(E)+\text{error}.
 \tag{AcercarArista}
$$

Para cada arista por separado añadimos un Poisson de tasa $12r/P$ en el tubo de §81.1 hacia $i$ en las últimas $P$ unidades. Si $D_i\le z$, fuera del error de confinamiento, un óptimo original hacia $i$ permanece en el tubo. Condicionalmente en los relojes originales se pueden cobrar sin cambiar los avances todas las marcas nuevas en la trayectoria ocupada. Con probabilidad al menos $3/4$ se ganan al menos $6r$.

Fuera de errores, ningún sitio a distancia mayor que $W$ puede mejorar, y todas las mejoras en los demás sitios cuestan a lo sumo $C P^2$ en altura. En efecto, para propagar una modificación se parte dentro del tubo, que cae en $[i-2P,i+2P]$, y se avanza hacia la derecha. La cadena de primeras marcas en las filas siguientes bajo tasa a lo sumo dos excluye el avance adicional de $8P$ salvo un fallo exponencial en $P$. Además el máximo de cobros hacia cada sitio a distancia $\le W$ en la losa aumentada es a lo sumo $40P$ salvo tal fallo por la cuenta de palabras. En las filas a distancia $\le 60P$ al inicio de la losa y en el corte original podemos exigir $|\eta|\le P$ por §81.1. Esto da el costo $C P^2$ comparando con la vertical desde el mismo sitio de llegada. También $|h_k-Y|\le C P^2$ inicialmente en $|k-i|\le W$, y por $D_i\le z$ queda $b_{i,k}\le z+C P^2$ allí.

Así se cumple $E$ en el ambiente aumentado, pues $z\le r$ y $Z$ domina a $P^2$. Para volver a la ley ordinaria la densidad es $D_+=\exp(-\lambda U)(1+\lambda)^m$ con $\lambda=12r/P$, volumen $U\le C P^{1+\alpha}$ y conteo $m$. Se tiene $\lambda^2 U\le C r^2 P^{\alpha-1}$ que decrece como una potencia de $r$. La probabilidad de $D_+>2$ **bajo la ley aumentada** es menor que toda potencia inversa de $r$, pues la media de $\log D_+$ allí es $O(\lambda^2 U)$ y basta la cola de Poisson a distancia constante por $1/\lambda$ de la media. Como prueba de los relojes y las adiciones se descuenta en la medida original bajo $D_i\le z$ por §81.1. Con $D_+\le2$ basta dos veces la probabilidad ordinaria de $E$, lo que prueba (AcercarArista).

### 81.3. La trayectoria elegida y las cajas de la losa

Fijamos la entrada en $v-S$ y el futuro posterior a $v$. En la losa $[v-S,v]$ elegimos un óptimo $\chi$ hacia $i$ por una regla fija de prioridad entre certificados, como en [extinción de marca](extincion_marca.md) §6.1. Un certificado especifica la lista ordenada de marcas cobradas y las decisiones de avance o permanencia. Puede omitir cobros verticales. Al maximizar se incluyen todos los posibles. Se toma por ejemplo el orden lexicográfico entre listas empatadas, con un orden fijo para la lista vacía. Se ancla la entrada en un sitio determinista.

**Forma de condicionamiento utilizada en lo que sigue.** Integramos por Mecke múltiple la lista de $\chi$, incluyendo la posibilidad de cero marcas. En cada integrando se fija una lista admisible $\pi$, con su valor $Y_\pi$ desde la entrada y su trayectoria, y se insertan sus puntos en un Poisson de fondo ordinario. Llamemos $D_\pi$ al suceso de que la lista quede elegida y se verifique $E$. Este suceso es decreciente en los puntos de fondo.

En efecto la selección prohíbe certificados mejores o empatados con prioridad, y en las restricciones se puede sustituir $Y$ por $Y_\pi$. Los únicos requisitos sobre alturas restantes son superiores. A futuro fijo los precios son constantes. Al reintegrar, la suma de las masas de $D_\pi$ da exactamente la probabilidad de $E$, porque hay una única lista elegida, incluyendo las decisiones. Se puede trabajar primero con cada longitud, palabra de decisiones y secuencia de filas, sobre el simple de tiempos estrictamente ordenados, y sumar por Tonelli. Conos finitos garantizan la selección, aun después de insertar una lista finita. No condicionamos simultáneamente en el buen comportamiento del resto de los relojes.

Dividimos la losa en $S/L$ tramos de duración $L$. En coordenada lateral $x-i+c(v-t)$ para una fila $x$ al tiempo $t$, usamos en cada tramo bandas de anchura $\lceil L^\alpha\rceil$ con extremos en los múltiplos de esa anchura. Conservamos todas las cajas así formadas cuya banda interseca $[-D_1 S^\alpha,D_1 S^\alpha]$, donde $D_1$ es grande fijo. Se adopta una partición semiabierta para las medidas. La unión determinista $\mathcal B$ tiene volumen $\le C S^{1+\alpha}$. Para una lista fija $\pi$ retiramos todas las cajas cuyo cierre toca la trayectoria, incluyendo ambos sitios en un avance y ambos lados de un corte temporal. Escribimos $\mathcal U_\pi$ para la unión de las cajas retiradas y $\mathcal R_\pi=\mathcal B\setminus\mathcal U_\pi$. No hay puntos de la lista en $\mathcal R_\pi$.

Llamamos regular a la lista si en cada tramo toca a lo sumo $C_0$ cajas conservadas, para una constante grande fija. Cuando es regular las secciones de $\mathcal U_\pi$ tienen a lo sumo $C L^\alpha$ sitios. La masa $\mu(E,\ \chi\text{ no regular})$ es un error. En efecto por el tubo de longitud $S$ hacia $i$ basta considerar sitios a distancia $\le 3S$ de $i$ en todos los cortes. El prefijo a cada corte es óptimo hacia su sitio. Aplicando los tubos de duración $L$ en todos esos sitios y en los $S/L$ extremos derechos deterministas de los tramos, cada tramo recorre en la coordenada lateral un intervalo de longitud $\le 2D L^\alpha+2$. Se usa §81.1 con $D_i\le Z$.

### 81.4. Excluir un rival que pasa mucho tiempo fuera de las cajas visitadas

Para $\pi$ fija, sea $Q_\pi$ la existencia de una trayectoria desde la entrada de la losa a alguna fila $|k-i|\le W$ en $v$, de valor final al menos $Y_\pi-2Z$ incluyendo la altura de entrada, que ocupe $\mathcal R_\pi$ por tiempo al menos $S/4$. Se admiten en este ensayo todos los relojes, incluso las marcas de $\pi$. Afirmamos
$$
                  \mu(E)\le 4\mu(E,\ Q_\chi^c)+\text{error}.
 \tag{ExteriorArista}
$$

En el integrando de Mecke aumentamos la intensidad del fondo en $\mathcal R_\pi$ en $\lambda=40Z/S$. Denotamos por $\mathbb P_+$ esta ley y $\mathbb P$ la ordinaria en el fondo. Como $D_\pi$ es decreciente, si ocurre tras la adición ya ocurría antes. Si antes se tenían $D_\pi$ y $Q_\pi$, elegimos un testigo de $Q_\pi$ antes de mirar los puntos adicionales. Durante la ocupación exterior se pueden cobrar sobre él marcas adicionales de media al menos $10 Z$ sin cambiar sus avances. Con probabilidad $\ge1-Ce^{-c_1 Z}$ el nuevo premio con entrada supera $Y_\pi+Z$, violando $D_\pi$ aun si la lista sigue elegida. Por adición independiente,
$$
       \mathbb P_+(D_\pi)\le
             \mathbb P(D_\pi\cap Q_\pi^c)+Ce^{-c_1 Z}\mathbb P(D_\pi).
 \tag{AumentoExterior}
$$
El cambio de ley es sobre el fondo antes de imponer $D_\pi$.

Para el minorante de la izquierda usaremos la densidad de $\mathbb P_+$ respecto de $\mathbb P$, que es
$$
           \mathcal Z_\pi=\exp(-\lambda|\mathcal R_\pi|)
                                  (1+\lambda)^{N_{\rm fondo}(\mathcal R_\pi)} .
$$
Al reintegrar sobre $D_\pi$ el conteo de fondo allí es el conteo **completo** del ambiente en $\mathcal R_\chi$ porque se quitaron todas las cajas tocadas por el certificado.

En el ambiente completo ordinario pidamos que para la unión $\mathcal B$ y cada caja por separado el conteo se aparte de su volumen $U$ a lo sumo en $(1+\sqrt U)\log^2 S$. Por Chernoff y el número polinómico de cajas el fallo bajo $E$ es un error por §81.1. En este éxito, simultáneamente para toda lista regular elegida,
$$
 \begin{aligned}
  |\log\mathcal Z_\chi|
   &\le C\lambda^2 S^{1+\alpha}
      +C\lambda\log^2 S\left(S^{(1+\alpha)/2}
                                      +(S/L)L^{(1+\alpha)/2}\right)\\
   &\le C Z^2 S^{\alpha-1}
         + C Z\log^2 S\left(S^{(\alpha-1)/2}+ L^{(\alpha-1)/2}\right)=o(1).
 \end{aligned}
$$
Se restaron del conteo de la unión sólo las cajas retiradas, a lo sumo $C_0 S/L$. En particular $Z L^{(\alpha-1)/2}=Z^{-0.86}$. No se usó concentración de un conteo de Poisson condicional en la elección del camino. Reintegrando las densidades sobre $D_\pi$ y descartando listas no regulares y los fallos de conteo, el lado izquierdo de (AumentoExterior) integrado es al menos $\mu(E)/2$ menos un error. El término exponencial es un error porque $\mu(E)\le(1+Z)^d A$. Queda (ExteriorArista).

### 81.5. Excluir un rival disjunto que permanece cerca

En cada una de las dos mitades de duración $a=S/2$, llamemos $Q_\pi^{\rm int}$ al suceso, unido sobre ambas mitades, de que haya en ella una trayectoria que cumpla las siguientes condiciones.

1. No cobra ninguna de las marcas de $\pi$ en esa mitad y termina en una fila a distancia $\le 3S$ de $i$.
2. Ocupa $\mathcal U_\pi$ durante al menos $a/2$ en la mitad.
3. Su premio $g$ en esa mitad y su desplazamiento $m$ satisfacen $g+s m-a V\ge-a^{2/5}$.

Se cumple
$$
                       \mu(E,\ Q_\chi^{\rm int})\le\text{error}.
 \tag{InteriorArista}
$$
Descartamos las listas no regulares como en §81.3. Para cada lista regular fija esta prueba es creciente sólo en el Poisson de fondo, pues se realiza con una lista de marcas disjunta de la de $\pi$. Por Harris su intersección con $D_\pi$ cuesta a lo sumo $\mathbb P(D_\pi)$ por la probabilidad fresca de la prueba. En cada mitad $\mathcal U_\pi$ es ahora una banda determinista de secciones de tamaño $\le C L^\alpha\le a^{1/20}$, y hay $\le a^2$ destinos. Por (TuboPrefijado) de [extinción de marca](extincion_marca.md) §6 el costo fresco es menor que toda potencia inversa de $a$. Reintegrando y usando $\mu(E)\le(1+Z)^d A$ se obtiene (InteriorArista).

El mecanismo de (TuboPrefijado) requiere una potencia previa suficientemente alta. Con $p=11/4$ una adición de tasa $a^{-11/20}$ en la banda tiene densidad acotada en segunda norma y permitiría ganar al menos $a^{9/20}/4$ con probabilidad condicional al menos $1/2$. Esto excede el déficit y la escala $a^{4/11}$ de la cola exponencial de la recta libre por [A] (Sand). La ocupación de media duración basta. La estimación se aplica en cada mitad desde un origen libre, sin restringir las marcas del certificado que el rival hubiera querido usar en la otra mitad.

### 81.6. Comprobaciones ordinarias para los caminos de los dos lados

En $E$ imponemos además, a costo de un error, las siguientes propiedades en el ambiente completo.

- Se cumple $|h_j-Y|\le r$ por (GradienteEstricto).
- Todo óptimo de equilibrio hacia $|k-i|\le W$ permanece en $\mathcal B$ y termina cada mitad a distancia $\le 3S$ de $i$. Esto se sigue del tubo de duración $S$ y $W=o(S^\alpha)$, eligiendo $D_1>D+2$ en §81.3.
- Cada uno de tales óptimos tiene premio centrado en cada mitad al menos $-a^{2/5}$.

Para la última propiedad, por los tubos de duración $a$ en las dos mitades, aplicados a los destinos de la lista completa de radio $3S$, basta considerar desplazamientos $m$ con $|m-ca|\le D a^\alpha$. Cada tramo es óptimo punto a punto. Para esos pares de extremos elegimos $s'$ en el margen con $v'(s')=m/a$, por (CU). La pérdida determinista al pasar de $a v(s')-s'm$ a $aV-sm$ es $O(a^{2\alpha-1})=O(a^{0.38})$. Por [F] (Pu) en la dirección exacta a $s'$ el déficit de $H^+$ tiene normas de todo orden de tamaño $O(a^{4/11})$. En efecto, como en [F] §5.1, se toman $b=\varepsilon a^{-4/11}$ y $M_*=C_0 b^{-1/4}$ en (SupPu). Se fija $C_0$ grande por la potencia $11/4$ y luego $\varepsilon$ pequeño para $a M_* b^3\le1$. El costo $(M_*a)^{1/3}$ es $O(a^{4/11})$ y el margen de velocidades es fijo. La falta de acceso tiene costo exponencial por el cono, pues las velocidades quedan separadas de uno. Por Markov a orden arbitrario y unión en un número polinómico de pares, el fallo está cubierto por una prueba reciente de §81.1. Se aplica en $D_i\le Z$. No se evaluó una cota puntual en un extremo previamente sesgado por selección.

### 81.7. Aumento forzoso de un máximo

Para cada corte $u$ y nivel entero fijo $\ell$ usamos las dos clases de [extinción de marca](extincion_marca.md) §3, según $B_k^G(u)\le B_k^F(u)+\ell$ o $B_k^G(u)>B_k^F(u)+\ell$. Denotamos sus respectivos máximos de $h_k(u)+B_k^F(u)$ y $h_k(u)+B_k^G(u)$ por $L_\ell(u),R_\ell(u)$, con valor $-\infty$ en vacío. Ambos son no decrecientes por (MaximosNivel), también siguiendo cada continuación óptima como en §79.2. En el corte $v$ ponemos $D_k^*=B_k^G-B_k^F$ cuando hay al menos un acceso, permitiendo valores infinitos. Por Monge los valores están ordenados en el índice, pues dos accesos cruzados obligan a tener ambos accesos alineados.

En $J_i(v)$ tenemos $D_i^*<D_j^*$. Elegimos el entero $\ell$ más próximo a $b_*=B_j^G-B_i^F$ en $[D_i^*,D_j^*)$. Es medible en el futuro y deja $i$ a la izquierda y $j$ a la derecha.

En $E$ con las propiedades de §81.6 se cumple
$$
 \begin{aligned}
   &|\ell-(G-F)|\le 5Z,\qquad
          F-L_\ell(v)\le Z,\qquad G-R_\ell(v)\le Z+r .
 \end{aligned}
 \tag{MargenNivel}
$$
En efecto $D_i^*-b_*\le b_{i,i}\le Z$ y $b_*-D_j^*\le b_{i,j}\le Z$, por lo que se cambia $b_*$ a lo sumo en $Z+1$. Además
$$
     0\le F-Y-B_i^F\le Z,\qquad -r\le G-Y-B_j^G\le Z .
$$
En el segundo minorante se usó el competidor $j$. Estos competidores también dan los déficits en (MargenNivel). Por la primera línea de (RestriccionesArista), todos los ganadores de ambos lados están en $|k-i|\le W$. Para ellos $h_k\ge Y-Z-r\ge Y-2Z$, pues allí $b_{i,k}\le Z$.

Afirmamos que en estas condiciones, si tampoco ocurren $Q_\chi$ ni $Q_\chi^{\rm int}$, al menos uno de los dos máximos aumenta estrictamente en $[v-S,v]$. En efecto, de permanecer constantes, elegimos sendos ganadores en el corte $v-S$ y prolongamos por óptimos hacia los destinos correspondientes. Cada uno permanece en su lado y sus prefijos llevan la altura ordinaria en todos los cortes hasta $v$, por la constancia de los máximos. Terminan la losa en ganadores de sus lados. Por (OrdenEncuentros) de [extinción de marca](extincion_marca.md) §5 uno de los dos caminos evita a $\chi$ en una mitad entera. En particular allí no cobra marcas de $\chi$. En breve, si a través de $\chi$ se pudiera pasar de la rama izquierda a la derecha, resultaría $R_\ell-L_\ell\le\ell$ por empalme. Si se pudiera pasar en el orden contrario resultaría $R_\ell-L_\ell>\ell$. Tener encuentros de ambos caminos con $\chi$ en ambas mitades daría los dos órdenes.

El camino así obtenido alcanza una altura de al menos $Y-2Z$ y queda en $\mathcal B$. Por $Q_\chi^c$ su tiempo en $\mathcal R_\chi$ a lo largo de la losa es menor que $S/4$. Luego en la mitad disjunta pasa al menos $S/4=a/2$ en $\mathcal U_\chi$. El control de premio de §81.6 en esa mitad da $Q_\chi^{\rm int}$, contradicción.

### 81.8. Integrar sobre el corte

Se cuenta en una misma realización ordinaria, sin inserciones. Para cada $v$, los intervalos $[D_i^*,D_{i+1}^*)$ de las aristas estrictas son disjuntos. Por lo tanto para cada nivel hay a lo sumo una arista que lo elige. El número de niveles a considerar en toda la integral es a lo sumo $10Z+1$ por (MargenNivel), ya que $G-F$ es fijo.

Para cada nivel, los cortes donde aumenta algún máximo durante las últimas $S$ unidades y satisface (MargenNivel) tienen longitud total $\le 2S(2Z+1)$. En efecto se considera el último aumento de ese máximo hasta el corte, que tiene valor posterior a distancia a lo sumo $2Z$ de su cota final. Por integralidad y monotonía hay a lo sumo $2Z+1$ tales aumentos por lado. Cada uno se cobra durante $S$ unidades a lo sumo. La prueba admite un salto desde $-\infty$. Basta el cono finito desde $-N-S$, y el ancla puede fijarse al inicio de ese intervalo.

Con (AcercarArista), (ExteriorArista), (InteriorArista) y §81.6 se deduce
$$
       M(z)\le C_K S Z^2 + C_{K,d,q}r^{-q}A .
$$
El exponente de $r$ en $S Z^2$ es $80(12\cdot30+2)=28960$. Fijamos $d=30000$, luego $q=1$ y $r_0$ suficientemente grande para que el último coeficiente sea a lo sumo $1/2$ para todo $z$. Dividimos por $(1+z)^d$ y tomamos supremo, con $r\le2r_0(1+z)$. Se obtiene $A\le C'_K+A/2$ y queda (AristaCercana). $\square$

## 82. Regreso al primer desacuerdo

**Demostración de (Objetivo) bajo (CU).** La cota (AristaCercana) da sin pérdida la cota que faltaba en §79. En efecto para el integrando de §79.1, $I_i(v)>0$ exige $x<0$ y $e>d$ en la notación de las dos inserciones. Por [predicción del bit](prediccion_bit.md) §10 la arista verifica $J_i(v)$. Para recordar la estricticidad, en la igualdad de Monge con los dos accesos cruzados se tendría $B_i^F-B_j^F=B_i^G-B_j^G$. Como $a_F>0$ y $x<0$, resulta $d=(1+B_j^F-B_i^F)^+\ge e$, imposible. Además
$$
       F<H_i+B_i^F,\quad G<1+H_i+B_j^G,\quad H_i=h_i+f(\eta_i),
$$
luego $D_i\le f(\eta_i)$ por integralidad, con el déficit de §81.1. Por $I_i\le f(\eta_i)^2$, (GradienteEstricto) de [candidato estricto](candidato_estricto.md) y (AristaCercana) tenemos uniformemente en el horizonte $N>0$, entero $n\ge1$ y pendiente $s\in K$
$$
   \int_{-N}^0\mathbb E\sum_i I_i(v)\,dv
     \le \sum_{a\ge1} a^2\mu(D_i\le a,\ f(\eta_i)=a)
     \le C_K \sum_{a\ge1} a^2(1+a)^{30000}e^{-c_K a}<\infty .
$$
Para $a=1$ basta $M(1)$ y para $a\ge2$ se toma el umbral $a-2$ en (GradienteEstricto). Basta tomar $N=(1+n)^{60}$ y usar (CorteActividad). Alternativamente se usa convergencia monótona y (DeslizarActividad). En particular
$$
                         \sup_{s\in K,\,n\ge1} C_n(s)<\infty .
 \tag{ActividadAcotada}
$$

Repetimos §80.1 con $p=11/4$ que ya se dedujo de la cota logarítmica. Ahora la suma por partes da $\mathbb E XY\le C_K n$, y $\nu+1/p=8/15+4/11<1$. Tomando $\epsilon>0$ con $\nu+1/p+\epsilon<1$ se obtiene $\mathbb E Y^2\le C_K n$ para el gradiente con pesos triangulares. Aquí $Y$ vuelve a tener la notación de §80.1. Para un compacto interior $K$ se trabaja en una ampliación que incluye $s+\delta$ para $s\in K$, $0<\delta\le\delta_K$. El argumento de §80.2 da, en el acoplamiento de los dos equilibrios ordinarios con los mismos relojes,
$$
             \sup_{s\in K}\mathbb P\{J_\delta(s)>n\}
                         \le \frac{C_K}{n\delta^2},\qquad n\ge2 .
 \tag{PrimeraDiscrepancia}
$$
Con $n=\lfloor A/\delta^2\rfloor$ a $A>0$ fijo el límite superior al bajar $\delta$ es a lo sumo $C_K/A$. Por tanto
$$
   \boxed{\displaystyle
        \lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{s\in K}
           \mathbb P\{J_\delta(s)>\lfloor A/\delta^2\rfloor\}=0 .}
 \tag{ObjetivoCU}
$$
El origen es un sitio fijo en un instante ordinario. No aparece hipótesis de renovación, independencia de salidas ni Palm en la deducción. Esto concierne a (Objetivo) de [I] condicionado a (CU). El enunciado no establece la regularidad (CU) ni identifica una distribución límite para la altura con $k-1\sim ct$. $\square$

## 83. Control de dependencias desde la potencia dos

**Variante de arranque.** Se puede prescindir de [G] (Pol) en la prueba de §§79–82. Detallamos el argumento porque permite verificar que la primera ganancia de potencia no presupone ninguna mejora del exponente cuadrático. Se conservan las convenciones de §1. El recorrido usa [A] §3 y (Sand), [B] §2, [F] (Pu), (ColPu), (OrdP), (EspP) y el sentido difícil de [I] (Vacio) con la prueba de [auditoría del vacío](auditoria_vacio.md) §§1–5.

### 83.1. Insumos a potencia dos y momentos en el corte

De [A] usamos los equilibrios ordinarios conjuntos, su construcción por relojes pasados, el orden y $\mathbb E f(\eta_0)=v(s)$. Para la presión cuadrática, dado un vector de premios $b$ de soporte viable finito no vacío, sea $U(b)=\mathbb E_h\max_i(h_i+b_i)$, con $h_0=0$ en la entrada. La operación $R_i$ de anteponer una marca de $i$ aumenta $b_i$ en uno y sustituye $b_{i-1}$ por el máximo de su valor y el nuevo $b_i$. Entonces $q_i=U(R_i b)-U(b)\ge0$ y $\sum_i q_i=v(s)$. En efecto al anteponer una losa de duración $u$ el aumento medio es $uv(s)$ por estacionariedad en gradientes, y compensando en tiempo directo es $u\sum_i q_i$ pues el máximo con premios fijos se prueba en cada marca con el perfil ordinario previo. Sólo interesan las filas del soporte y el aumento se domina por $f$ local. Explorando hacia atrás desde un destino, los saltos de $U$ son así no negativos de suma de tasas ponderadas $v(s)$. La exponencial compensada, localizando a conos finitos y usando Fatou como en [B] §2, da con Jensen
$$
       0\le\Delta_\theta(s)\le e^{\theta v(s)}-1-\theta v(s)
                           \le C_K\theta^2,\qquad 0<\theta\le1.
$$

Esto activa [F] §§2 y 5 para $p=2$. En particular los testigos de [candidato estricto](candidato_estricto.md) §§3–4 para un sitio determinista se pueden usar ya con $\alpha=4/5$ en la prueba de [persistencia en una ventana](persistencia_ventana.md) §1. Para evitar depender del caso base ponderado de esa prueba, verificamos aquí lo que hace falta para (MomentosCorte).

Sea una lista determinista finita de suplementos $b_i$ y $N_z$ el número de sitios con puntaje $h_i+b_i$ a distancia $\le z$ del máximo. Para $m\ge1$ entero tomamos $A_m=\sup_z(1+z)^{-d_m}\mathbb E N_z^m$ para esa lista, inicialmente finito, con $d_0=0$ y $d_m>20(1+3d_{m-1})$. En la expansión por tuplas de $m$ sitios la prueba de (RecienteTupla), (GradienteTupla) y (TuboTupla) de la referencia vale con esos pesos uno. En detalle, al retroceder la entrada de todos los candidatos en una duración $u$ basta aumentar el déficit en el máximo de los $m$ crecimientos individuales, por monotonía del máximo de la lista. En la cuenta de palabras de (RecienteEstricto) se usa por ello una unión sobre $m$ extremos y sobre sus $O(m u')$ gradientes vecinos donde $u'$ es la cota de la clase de cobros. El momento auxiliar de un gradiente en una posición determinada por la tupla se elige de orden $>d_m+2$. Se absorbe con los testigos a $p=2$ exactamente como en (GradienteEstricto). Los tubos usan $1-4(1-4/5)>0$. En particular bajo la suma de tuplas a déficit $z$ se pueden descartar con costo $O_b(T^{-b})(1+z)^{d_m}A_m$ para todo $b$ los fallos de tubo de longitud $T$, de conteos recientes con cola exponencial y de gradientes de módulo mayor que $T$ a antigüedad $T$, aun en una cantidad polinómica de desplazamientos.

Para cada tupla realzamos el último sitio como en §81.2 con $T=\lceil T_*(1+z)^{20}\rceil$, tasa $12(1+z)/T$ y tubo de exponente $4/5$. El costo cuadrático de la tasa por el volumen es $O(T^{-1/10})$. La densidad mayor que dos se descarta en la realización aumentada como fallo de la prueba auxiliar sobre la tupla original. Con probabilidad al menos $1/2$ salvo los fallos indicados el máximo sube estrictamente, de modo que el nuevo ganador elegido está a distancia $\le10T$ del último sitio. Además el máximo sube a lo sumo $CT^2$, por el cono, los cobros hacia los sitios próximos y los gradientes en la entrada, como en §81.2. Los otros $m-1$ candidatos no bajan y quedan a déficit $\le z+CT^2$. Al volver a la ley ordinaria con densidad $\le2$ se suman los posibles últimos sitios alrededor de un solo ganador. Queda
$$
 \tfrac12\mathbb E N_z^m
   \le C T\,\mathbb E N_{z+CT^2}^{m-1}
               +C_bT^{-b}(1+z)^{d_m}A_m .
$$
Con $N_u^0=1$, por inducción, división por $(1+z)^{d_m}$ y $T_*$ grande, se absorbe el último término y $A_m$ es uniformemente acotada sobre las listas. Con el mismo control de gradientes en las tuplas, se aplica [predicción del bit](prediccion_bit.md) §9.1 a la lista de premios futuros fijada para obtener (MomentosCorte). La condicional en esa lista no utiliza información de la entrada. La extinción y el resto en [extinción de marca](extincion_marca.md) §§1–2 usan ya (DensidadMonge) de §22 con $p=2$. Esto completa las dependencias de §79 sin (Pol).

### 83.2. Primera aplicación de la comparación con $p=2$

En §80.1 los controles de tubos y orígenes a la escala con margen se deducen directamente de las pruebas ordinarias de [candidato estricto](candidato_estricto.md) §§3–4, sin peso. Basta en la duración $a=\lfloor l^{1/\xi-\epsilon}\rfloor$ usar exponente de tubo $\xi+\xi\epsilon/4$, ya que $a^{\xi+\xi\epsilon/4}=o(l)$ y $a\lambda\sim l$. El argumento vale en $p=2$. La cota característica de §25.3 también vale allí. En efecto, para tiempo $t\ge1$ sean $U=t^{1/p}$, $R=\sqrt{tU}$ y $m=\lfloor ct\rfloor$. Para $t\ge t_0(K)$ las pendientes $s\pm U/R$ y la velocidad $m/t$ pertenecen a los márgenes interiores correspondientes. El déficit de $h_m(t)-h_0(0)+sm-tV$ se controla en segunda norma por $CU$ mediante [F] (Pu), con $b=\varepsilon/U$ y $M=C b^{p-3}$. La falta de acceso se absorbe por el cono exponencial y la vertical desde $m$ con los momentos de [F] (EspP). Para el exceso, los máximos lineales a pendientes $s\pm U/R$ aportan $O(U)$ en segunda norma por (ColPu), pagando $O(U)$ de curvatura. Resta el máximo en $i$ de
$$
             h_i(0)-h_0(0)+si-(U/R)|i|.
$$
En $|i|\le2^j R$ la oscilación sin penalización tiene norma $q$ a lo sumo $C_q2^{j\nu}U$ para $q$ grande por (EspP) y subdivisión diádica. Al descontar $2^{j-1}U$ en cada corona, las segundas normas positivas son sumables por Hölder y Markov, pues $\nu<1$. En $1\le t<t_0(K)$ basta la suma de un número acotado de gradientes y una corriente en un intervalo acotado. Para esta última, los momentos de todo orden siguen de Hölder con el número de marcas y de Mecke aplicado a la suma de las potencias de las amplitudes locales. Así se justifica la misma primitiva temporal.

En (ActividadSuaveLog) usamos ahora $\epsilon=1/1000$ y $p=2$. El resultado es $\mathbb E Y^2\le C_K n^{2b_*}$ para el peso triangular con $b_*=3503/6000$. Sale el ajuste con $\gamma_*=1/(1-b_*)=6000/2497$ como en §80.2. La contrapositiva probada en [auditoría del vacío](auditoria_vacio.md) §§1–5 da presión a $p_*=2/b_*-1=8497/3503$. En la segunda aplicación
$$
            b_*+1/p_*+1/1000<1,
$$
así que se obtiene (VacioLogTres) y luego la potencia $11/4$ por la misma contrapositiva. Los únicos usos del sentido difícil de (Vacio) hasta aquí se hacen para exponentes estrictamente menores que tres. A partir de este punto se aplican §§81–82 sin modificaciones, ahora con los tubos de §81 sólo después de contar con $11/4$. $\square$

## 84. Consecuencias para las corrientes y la brecha de Palm

Aplicamos una última vez [auditoría del vacío](auditoria_vacio.md) §§1–5, ahora a (ObjetivoCU) y $p=3$. Así
$$
                         \Delta_b(s)=O_K(b^3).
 \tag{PresionFinal}
$$
Por [F] (EspP) con esta potencia, la suma espacial centrada de $n$ gradientes ordinarios tiene varianza $\le C_K n$ y colas de Bernstein. Si no hay discrepancias en las $n$ aristas, las dos sumas sin centrar coinciden y sus medias distan $n\delta$. Al menos una se desvía en $n\delta/2$. Por tanto, reduciendo $\delta_K$ si es preciso,
$$
          \boxed{\displaystyle
            \mathbb P\{J_\delta(s)>n\}\le C_K e^{-c_K n\delta^2}
           \quad(n\ge1,\ s\in K,\ 0<\delta\le\delta_K).}
 \tag{ColaFinal}
$$
Aquí y en lo que sigue los controles de las dos leyes marginales se aplican en una ampliación fija del compacto.

Sea $\mathcal T_\delta$ la espera del §2 en la fila cero, desde el instante ordinario. Para $y=s,s+\delta$ sea $X^y(t)=h_0^y(t)-h_0^y(0)$, incremento de corriente en unidades de altura. Para $t\ge1$
$$
           \|X^y(t)-tv(y)\|_4\le C_K \sqrt t .
$$
En efecto con $m_y=\lfloor t v'(y)\rfloor$ descomponemos el incremento centrado en
$$
 h_0^y(t)-h_{-m_y}^y(0)+ym_y-tv(y)
        \quad+\quad h_{-m_y}^y(0)-h_0^y(0)-ym_y .
$$
El primer sumando tiene cuarta norma $O_K(t^{1/3})$ por el argumento característico de §83.2 a potencia tres, usando [F] (Pu) en cuarta norma y tomando $q$ bastante grande para sumar las cuartas normas en las coronas. El segundo tiene cuarta norma $O_K(\sqrt t)$ por (EspP). Las medias de las dos corrientes difieren en al menos $c_K t\delta$ por (CU). En ausencia de desacuerdo de salida los incrementos son iguales. Así por Markov
$$
               \mathbb P\{\mathcal T_\delta>t\}
                     \le\min(1,C_K\delta^{-4}t^{-2}),\qquad t>0 ,
$$
aumentando la constante para $t<1$.

Bajo Palm **por eventos de desacuerdo de salida** sea $G$ el tiempo al siguiente evento, retomando la notación de §2. Por (Eventos) y Tonelli, sin independencia entre brechas,
$$
 \frac{\mathbb E_{\mathcal D}^*G^2}{2\mathbb E_{\mathcal D}^*G}
       =\int_0^\infty\mathbb P(\mathcal T_\delta>t)\,dt
       \le C_K\delta^{-2}.
 \tag{SegundoMomentoPalm}
$$

La intensidad es finita y estrictamente positiva por la compensación predecible con el indicador de transferencia y la diferencia estricta de flujos. La cota de la espera al hacer $t\to\infty$ y la estacionariedad garantizan eventos hacia ambos sentidos del tiempo. En particular la identidad de longitudes da $\mathbb E_{\mathcal D}^*G=1/a_\delta$, con $a_\delta$ la intensidad por eventos. También se obtiene directamente para $A\ge1$
$$
     \boxed{\displaystyle
      \sup_{s\in K}
      \frac{\mathbb E_{\mathcal D}^*(G-A/\delta^2)^+}
           {\mathbb E_{\mathcal D}^* G}\le C_K A^{-2}.}
 \tag{TruncamientoFinal}
$$
Es el control buscado inicialmente por la representación temporal. Tanto (SegundoMomentoPalm) como (TruncamientoFinal) son consecuencias de la prueba espacial. No intervienen como hipótesis en (ObjetivoCU). $\square$
