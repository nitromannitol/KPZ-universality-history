# Lectura integral de 18–22 · Inmovilidad y duplicación

**Dictamen interno del 14 de diciembre de 2026, Santiago de Chile.** Verifiqué las implicaciones de [18](../prueba/18_franja.md), [19](../prueba/19_replicas.md), [20](../prueba/20_inmovilidad.md), [21](../prueba/21_duplicacion.md) y [22](../prueba/22_escalas.md) concediendo sólo los enunciados anteriores que se enumeran en §1. La prueba de duplicación es localmente uniforme en el interior y sigue sin suponer curvatura, regularidad de potencia previa, presión, identificación browniana ni estimaciones posteriores de caminos. El último párrafo de 19 es una implicación separada con hipótesis Lipschitz. No encontré una brecha que exija modificar las hipótesis. Esta lectura matemática interna de Codex no certifica por sí sola las premisas ni el resto de la prueba del paisaje.

Hay dos aportes adicionales para revisar. En §4 doy un mismo mayorante que permite demostrar (Llegada), (Celda) y (Celda-preliminar) antes de probar duplicación. En §6.2 refuto el atajo de declarar independientes los máximos de origen libre de celdas suficientemente separadas. Su covarianza es estrictamente positiva a cualquier distancia finita. La independencia utilizada en 19 y 21 sobrevive porque las variables a las que se aplica se restringen en espacio y tiempo.

## 1. Alcance exacto de las premisas

La numeración de líneas cuenta desde el título, incluidos los blancos. En las citas por número, 04 designa únicamente [04_listas](../prueba/04_listas.md). El registro de versiones está en §9. Leí las reconstrucciones y rehice las inferencias antes de contrastar los dictámenes particulares de §8.

* [01, 5–31 y 121–134](../prueba/01_modelo.md). Relojes independientes de tasa uno, avances de una fila al sonar la fila de llegada, cobro según la fila posterior, incluidas las permanencias. En $(a,b]$ la marca de un corte efectivo se cobra en el tramo que termina allí. Uso (Palabras), (Caminos), el cruce geométrico, $W_t$ y la asociación de los relojes. La asociación para ausencias a origen libre se deduce agotando los recintos finitos. No hace falta la desigualdad de ocurrencia disjunta.
* [03, 12–18, 67 y 133–143](../prueba/03_equilibrio.md). En la ley ordinaria de $\mu_z$, $\mathbb E(h_{i-1}-h_i)=z$ y $\mathbb E J_i(t)=t v(z)$. El corte inicial es determinista e independiente de los relojes posteriores. Uso (Poisson-cx) exclusivamente con ambas observaciones en la misma fila y tiempo de comparación inicial cero. No uso una ley ponderada por el tamaño de una marca ni por un contacto.
* [04, 5–25 y 65](../prueba/04_listas.md). Para una lista determinista de soporte finito no vacío, el incremento de $V_z$ por una marca inversa está en $[0,j_z]$ y $M_s=V_z(A_s)-V_z(A)-j_zs$ es una martingala al leer hacia atrás sin recorte. De la línea 65 sólo se necesita la geometría de la inversión. Los plazos de (Oscilación) en 04, 55–63 no se extrapolan a otros regímenes.
* [06, 198–204](../prueba/06_velocidad.md). $v$ es convexa y $C^1$, $c_z=v'(z)\in(0,1)$ varía continua y estrictamente en $I$ y $z=-G'(c_z)$. [07, 88–92](../prueba/07_encaje.md) basta para redondeos de una fila, también cubiertos por (Difusivo).
* [13, 57–75](../prueba/13_bandas.md). (Viaje) compara en la misma realización $Q_n=h_{-n}(0)-h_0(0)-rn$ con la corriente centrada en cero a tiempo $n/c$, con error de primera norma $o(\sqrt n)$ localmente uniforme. (Piso) da $\mathbb E|Q_n|\ge d\sqrt n-C$. La función de esta última cota en 20, 49 es distinta de la del orden convexo en 20, 109.
* [16, 3–9](../prueba/16_difusivo.md). Uso (Difusivo) con cualquier orden fijo finito, incluidos los máximos espaciales. Para
  $$
      A_t^z(i)=h_i^z(t)+zi-j_zt,\qquad j_z=v(z),
  $$
  en un intervalo determinista de diámetro $L$ la norma $p$ de la oscilación de $A_t^z$ es $\le C_p\sqrt{L+1}$. Se resta el extremo izquierdo y se acota por dos veces el máximo de los módulos. Esto vale en ambos sentidos, sin reversibilidad espacial. El tiempo es determinista.

Tomo un compacto $K\Subset I$ y ampliaciones intervalares interiores fijas, de forma que quepan $r\pm3h$ cuando $h$ sea pequeño. Las constantes pueden depender de estas ampliaciones y de los parámetros fijos que se indiquen. La uniformidad en pendientes, centros y tiempos significa cotas comunes para elecciones deterministas, incluso móviles. Declaro los casos con simultaneidad en una misma realización. Los máximos con falta de acceso usan $H=-\infty$. Sólo cuando se toma explícitamente la parte positiva o se trunca a un intervalo se cambia ese valor. En particular, nunca se compone usando $H^+$.

Para una trayectoria $\pi$ de duración $\Delta t$ y desplazamiento $\Delta i$ escribo $Z_z(\pi)=H(\pi)+z\Delta i-j_z\Delta t$, con $H(\pi)$ el número de cobros. El máximo de $Z_z$ a duración fija $t$ y destino cero con origen libre es $W_t(z)-tj_z$. Para una lista $A$ escribo $V_z(A)=\mathbb E_{\mu_z}\max_i(A_i+\xi_i)$ con $\xi_0=0$.

## 2. De listas a franjas · 18, líneas 3–56

### 2.1. El plazo y la lista

Para $m=\lfloor c_zs\rfloor$,
$$
 X_z(s)=A_s^z(m)-A_0^z(0),\qquad
 U_z(T)=1+\sup_{0\le s\le T}\mathbb E|X_z(s)|.
$$
El tránsito es centrado por los dos promedios exactos de 03. Separar una corriente y un incremento espacial da $U_z(T)\le C\sqrt{1+T}$. Esto no acota la esperanza de un supremo temporal del tránsito.

En 18, 30–42, fijo una lista $A$ de diámetro viable $\le2R+6$, $R\ge1$. A relojes fijos, la lectura sin recortes de plazo $s$ representa $V_z(A_s)$ por la media de $\max_i(A_i+h_i^z(s))$ sobre una entrada $\xi$ independiente, anclada en cero. En la segunda expresión empleamos la misma entrada. Al reanclar en $-m$ queda su misma ley de gradientes y $\mathbb E \xi_{-m}=zm$, por lo cual
$$
 \mathbb E_\xi\max_i(A_i+\xi_{i-m})=V_z(A)+zm.
$$
La resta de máximos y Jensen dan
$$
 \mathbb E|M_s|
 \le\mathbb E\max_{i\in\operatorname{supp} A}
     |h_i^z(s)-\xi_{i-m}+zm-j_zs|
 \le\mathbb E|X_z(s)|+C\sqrt R .                         \tag{1}
$$
En la última desigualdad se fija una fila del soporte antes de mirar la entrada o los relojes y se pagan las dos oscilaciones en los cortes extremos. Vale para valores arbitrarios de las entradas viables y listas con huecos. La forma a un solo plazo de (1) será útil en 20, 75.

### 2.2. Paradas y desaparición del soporte

En 18, 47–54, sobre la sección final de radio $R+2$ la lista tiene valores $zi$. La propagación recortada sólo necesita las marcas en un recinto determinista finito a $T$ fijo. Las altas a valor $-\infty$ y las bajas de índices no aumentan $V_z$. Los cambios de sección ocurren a tiempos deterministas ajenos a las marcas casi seguramente. El margen permite la convención continua por derecha en lectura inversa, incluso si una trayectoria original toca el borde. En un instante de corte coincidente con una marca, la lectura que la incluye conserva también la opción que la excluye, por monotonía de la actualización inversa. Así el proceso
$$
 Y_s=V_z(\widehat A_s)-j_zs
     \ge \max_i(\widehat A_s(i)-zi)-j_zs
$$
domina los precios de todas las trayectorias originales de esa duración hacia tiempo $T$. En la desigualdad se usó Jensen sobre la entrada anclada. Si desaparece el soporte viable, no puede volver a aparecer y se fija $Y=-\infty$ desde entonces. Se tiene $Y_0\le C\sqrt R$ restando dentro de la esperanza una altura corregida de media cero de la sección terminal. Las únicas subidas son por marcas y cada una vale a lo sumo $j_z$.

Escribo $Q=U_z(T)+\sqrt R$. En una parada viable $\sigma$ el diámetro es $\le2R+4$. Condicionados los relojes ya leídos, la lista $\widehat A_\sigma$ y el plazo $T-\sigma$ quedan fijados. El resto de la lectura, sin recortes y desde esa lista, usa relojes frescos por la propiedad fuerte de Markov en tiempo inverso. Para esta propiedad basta primero una lista finita de relojes, aproximar la parada por tiempos diádicos desde arriba y usar continuidad por la derecha. Las proyecciones finitas determinan la ley para todos los relojes. La monotonía da para cada $u\le T-\sigma$
$$
 Y_{\sigma+u}-Y_\sigma\le M_u^{(\widehat A_\sigma)} .
$$
La parte positiva de la martingala libre es submartingala. La desigualdad débil de Doob y (1) en el plazo restante acotan por $1/2$ la probabilidad condicional de una subida de $2CQ$, con $C$ uniforme. Reiniciando en las primeras subidas, completar $k$ cuesta a lo sumo $2^{-k}$. En el complemento el máximo vale a lo sumo $Y_0+k(2CQ+j_z)$. Como $Q\ge1$ y $j_z$ es acotado, se obtiene (Franja). El argumento no precisa que $Y$ recortado sea martingala.

### 2.3. Inversión de la lista de cobros

Para 18, 56 considero una trayectoria de $i$ en cero a $y$ en $t\le T$. Si hay cobros, la lista de sus filas es $p_1=i+\delta,\ldots,p_m=y$, con $\delta\in\{0,1\}$ y pasos cero o uno. En el ambiente reflejado $(u,x)\mapsto(T-u,-x)$ se parte de $-y$ y se cobran $-p_m,\ldots,-p_1$, con las permanencias adicionales que haya. El desplazamiento es $y-i-\delta$. El precio anterior excede al nuevo en a lo sumo $|z|$ a igual duración. Entre cobros se permanece en el reflejo de la fila del siguiente cobro original, a distancia a lo sumo uno de la fila reflejada original. La lista vacía corresponde a una vertical.

Si $t$ coincide con el último cobro, la marca reflejada en $T-t$ queda sobre el borde inicial abierto. Para $t>0$ extendemos por permanencia desde $T-t-\rho$ con $0<\rho<\min(1,t)$ y perdemos a lo sumo $j_z\rho$ de centrado. La pendiente de la franja reflejada sigue siendo $c'\in[0,1]$. El corrimiento espacial adicional es $\le\rho$. Mandando $\rho$ a cero,
$$
 P_z^{\mathrm{inicio}}(R)
 \le P_z^{\mathrm{final,reflejado}}(R+2)+|z| .
$$
El tiempo cero no tiene cobros y los bordes deterministas carecen de marcas casi seguramente. La primera orientación ya demostrada se aplica con radio $R+2$, y $\sqrt{R+2}\le\sqrt{3R}$. Una única marca de avance sin ninguna marca en la fila de partida muestra por qué no puede exigirse que la lista reflejada llegue siempre a $-i$. Los límites antes y después de una marca se obtienen por aproximación dentro de los tramos correspondientes. En particular el corte de máximo desvío que sigue no será tratado como parada.

## 3. Réplicas y cierre local · 19, líneas 3–111

### 3.1. Las dos escalas provisionales y el signo

Abrevio $w_h=v'(r+h)-v'(r-h)$, $c=v'(r)$, $j=v(r)$. En 19, 3–42 se toma
$$
 b=h^{-1}+hTw_h,\qquad U=\max(b,U_r,U_{r-h},U_{r+h}),\qquad R_*=U/h ,
$$
con las $U_z$ a plazo $T$. En particular $hU\ge1$, $\sqrt{R_*}\le U$, $hTw_h\le U$. En duración fija $0<t\le T$ hacia $(y,0)$, $m=\lfloor ct\rfloor$, el término de entrada es $S(x)=A_{-t}^r(x)-A_{-t}^r(y-m)$. Así $Z_r+S(x)=H+h_x(-t)-h_{y-m}(-t)+rm-jt$. El máximo $X$ tiene la ley de $X_r(t)$.

Si el desvío máximo está entre $sR_*$ y $2sR_*$, se corta en el máximo, admitiendo un límite anterior a una marca. En el sufijo de duración $u$ el error firmado es $e=y-i(-u)-cu$. Tomamos $z=r+h\,\operatorname{sgn}(e)$ para obtener
$$
 Z_r^{\rm suf}=Z_z^{\rm suf}-h|e|+u[v(z)-v(r)-c(z-r)]
                      \le Z_z^{\rm suf}-sU+U .
$$
El corchete está en $[0,hw_h]$ por convexidad. Si el corte es anterior a la marca, ésta pertenece al sufijo, y si es posterior, al prefijo. Los supremos con una época fija cubren simultáneamente los cortes en la franja determinista de radio $2sR_*$. El prefijo a $r$ y los dos sufijos posibles tienen máximos positivos de cola exponencial en unidades $C\sqrt s\,U$ cuando $s\ge1$. El máximo de $|S|$ en la sección inicial tiene norma $p$ a lo sumo $C_p\sqrt{sR_*}$ incluido el redondeo de una fila.

Si $s\ge8a$, $a\ge1$, y el prefijo, el mayor de los sufijos y $|S|$ no llegan a $sU/8$, la suma con el descuento anterior es menor que $-aU$. El costo por corona es a lo sumo $Ce^{-d\sqrt s}+C_p s^{-p/2}$. Con $s=C_0a\,2^k$ y $p>2q$ se obtiene la primera cota de (Salida-franja). Se agrega la franja central al umbral $aU$ para la segunda. Omitiendo $S$, queda sólo el término exponencial en $\sqrt a$.

### 3.2. Déficit y primera norma sin sesgar un óptimo

Para 19, 47–63 escribo $W^{\rm fr}_y$ para el máximo restringido sin entrada, centrado y con $-\infty$ permitido. La definición de $U$ da $\mathbb P(X<-aU/4)\le4/a$. Salvo el error de salida y el de oscilación $>aU/4$, en el complemento hay un óptimo de equilibrio en la franja con $Z_r\ge-aU/2$. Esto da $\mathbb P(W^{\rm fr}_y<-aU/2)\le C/a$.

Tomo $k>q$ franjas trasladadas por múltiplos de $\lceil4C_0aR_*\rceil$. Los $W^{\rm fr}_l$ son iid. La existencia de cada trayectoria contenida sólo consulta marcas de su franja, y las regiones en espacio y tiempo son disjuntas aunque una fila física aparezca en dos regiones en épocas distintas. Evalúo todos los $X_l$ en un mismo equilibrio. Por los dos cortes extremos y (Difusivo),
$$
 \|X_l-X_1\|_p+\|\sup|S_l|\|_p\le C_{p,k}\sqrt{aR_*} .
$$
Salvo error $\le C_q a^{-q}$, cada diferencia y oscilación cuesta a lo sumo $aU/8$. En ese evento $X_1<-aU$ implica $W^{\rm fr}_l\le X_l+\sup|S_l|<-3aU/4$ para todo $l$. El costo incondicional de los $k$ déficits es $\le(C/a)^k$. No se multiplica la probabilidad de esos déficits condicionando en el control espacial. La cola izquierda nueva de $X$ permite repetir el primer argumento ahora a todo orden, ajustando constantes cuando $1\le a<4$. El máximo libre $W_t(r)-jt$ domina en ley al restringido y tiene la cola superior anterior. Integrando ambas colas con $q>p$ se obtiene (Momento-franja), sin tomar momentos de $-\infty$. A $t=0$ los dos tránsitos centrados valen cero.

En 19, 68–88 sea $V_l$ el recorte de $W_l^{\rm fr}$ a $[-aU,aU]$, usando $-aU$ si falta acceso. Cuando un óptimo de equilibrio está en su franja la diferencia de ambos máximos es a lo sumo $\sup|S_l|$. El recorte de ambos es contractivo. En el fallo se pagan $2aU$ con probabilidad $C_{q+1}a^{-q-1}$. Retirar el recorte en $X_l$ cuesta en media a lo sumo $\mathbb E|X_l|^{q+1}/(aU)^q\le C_q a^{-q}U$. Resulta
$$
 D=\mathbb E|X_l-V_l|\le C\sqrt{aR_*}+C_q a^{-q}U .
$$
Como $\mathbb E X_l=0$, $|\mathbb E V_l|\le D$. Jensen condicional en $V_1$ y la independencia de $V_2$ dan
$$
 \mathbb E|X_1|\le 2D+\mathbb E|V_1-V_2|
       \le 4D+\mathbb E|X_1-X_2|
       \le C\sqrt{aU/h}+C_q a^{-q}U .
$$
Primero se fija $a$ para hacer pequeño el coeficiente de $U$ en el segundo término. Luego se usa $C\sqrt{aU/h}\le\epsilon_0U/2+C^2a/(2\epsilon_0h)$. La relación $\sqrt{R_*}\le U$ por sí sola no permitiría absorber la raíz. Se toma el supremo de las medias en $t$ y se suma el uno de $U_r$. Con $U\le b+U_r+\max(U_{r-h},U_{r+h})$ y $\epsilon_0/(1-\epsilon_0)\le\epsilon$ resulta (Retroacción).

### 3.3. Por qué no se pierde el compacto

En 19, 93–109, desde $|z-r|\le h/2$ y en el paso $k$ se usa la mitad de la distancia al borde de $[r-h,r+h]$, al menos $2^{-k-2}h$. Se sigue un vecino que realiza el máximo de (Retroacción). La variación de velocidad usada es $\le w_h(r)$. El término acumulado es
$$
 C\sum_{k\ge0}4^{-k}\big(2^k/h+hTw_h(r)\big),
$$
y el resto a profundidad $n$ es $\le C4^{-n}\sqrt{1+T}$. El límite se toma con $h,T$ fijos. Así se obtiene (Local-exacto) sin un minorante de potencia de $w_h$.

De aquí en adelante $B=1/h$, $R=B^2$. Si $Tw_h\le R$, para cada $|z-r|\le h/4$ se aplica la primera parte de 19 al centro $z$ con paso $h/4$. Sus tres precios están dentro de $h/2$. Las unidades provisionales satisfacen $U'\le CB$ y $R_*'\le C R$. Para el desvío de cualquier óptimo hacia una fila determinista basta (Salida-franja) a parámetro $a$ reducido por la constante de comparación de radios, más el déficit del tránsito al mismo parámetro. Se absorben valores acotados de $a$ en la constante. Esto prueba (Escala-propia) para todo plazo determinista hasta $T$.

El uso en 19, 111 es **condicional**. Si $v'$ es localmente Lipschitz con constante $L$ en una ampliación, tomar $B=C_1(1+t)^{1/3}$ con $C_1^3\ge2L$ y margen suficiente para $1/B$ da $t w_{1/B}\le B^2$. El tránsito a fila y tiempo iniciales deterministas tiene norma $p$ de orden $(1+t)^{1/3}$ y el incremento espacial centrado tiene norma $p$ de orden raíz de la distancia. Es exactamente lo anunciado bajo el nombre (Momentos-E). Esas cotas a exponente clásico no intervienen en lo que sigue.

## 4. Un cálculo común a 21, 12–24 y 22, 57–72

Esta es una variante propuesta en la presente lectura. Basta (Franja), (Local-exacto) y $Tw_h\le R$, con $B=1/h$, $R=B^2$. El cálculo funciona antes de (Corto), (Inmovilidad), (Duplicación) y (Reloj).

Fijemos una celda determinista de radio $D R$ centrada en $x$ en la coordenada $i(u)-cu$, $D\ge0$ fijo. Impongamos que una de las puntas, elegida de antemano, esté en esa celda. La otra es libre. La duración es toda $T$. Para $q(\pi)=R^{-1}\sup_{0\le u\le T}|i(u)-cu-x|$, cualesquiera $l,s\ge0$ y $\rho=1/8$, obtengo
$$
 \mathbb P\left\{\exists\pi:\ q(\pi)\ge s,\quad
                  Z_r(\pi)/B+\rho q(\pi)\ge l\right\}
          \le C_D e^{-d_D(\sqrt l+\sqrt s)} .              \tag{2}
$$
Sólo se usa una celda de referencia. La constante es uniforme en su posición.

En una corona $\nu\le q(\pi)\le2\nu$, $\nu=1,2,4,\ldots$, cortar al máximo da en el tramo que toca el extremo restringido un desvío respecto de su duración de módulo al menos $(q(\pi)-D)R$. Esto vale tanto para prefijo como para sufijo, restando las dos posiciones transversales. Si ese desvío firmado es $e$, se aplica $z=r\pm h/4$ con signo de $e$, cualquiera si es cero. La pérdida en el resto tangente es a lo sumo $Thw_h/4\le B/4$. Para el otro tramo se usa $r$. Con $P_1$ el máximo positivo del tramo a $r$ y $P_2$ el mayor de los dos de precio desplazado, en la franja de radio $2\nu R$ resulta
$$
 Z_r/B+\rho q(\pi)
       \le (P_1+P_2)/B-\tfrac18 q(\pi)+(D+1)/4.
$$
En el evento de (2), para $l+\nu$ grande según $D$ se necesita $P_1+P_2\ge c_0(l+\nu)B$. Por (Franja) y (Local-exacto) cada máximo tiene cola exponencial en unidades $C\sqrt\nu B$. La probabilidad de esta corona cuesta
$$
 C_D\exp[-d(l+\nu)/\sqrt\nu]\le C_D\exp[-d'(\sqrt l+\sqrt\nu)] .
$$
Se ajusta el prefactor en el régimen acotado. Sólo se suman $\nu\ge s/2$. Para $q(\pi)<1$ se tiene $s\le1$ y se usa directamente (Franja) a $r$ con radio $R$ y umbral $(l-\rho)B$ cuando $l$ es grande. Esto cierra (2) sin unión sobre las filas de una celda.

* En 21, a partir de cierto índice, se puede usar $D=2$ en torno a $a_n$ pues $2\eta_iR+1\le 2R$. La primera cola de (Llegada) sale con $l=A,s=0$. Para la segunda, si $A\ge L/\rho$ se toma $l=0,s=A$. El intervalo restante se absorbe en $C_L$. En particular la primera cota es independiente del $L$ que se fijará en 21, 68.
* En 22, a $B=B_T$, la primera parte de (Celda) sale con $l$ y $s=0$. Para la segunda se usa el umbral cero en (2) y $s=l/\rho$.
* Para (Celda-preliminar) se fija el centro de una de las dos celdas de ancho $R$, de modo que $D=1/2$. Si $m=|b-a|\ge1$, la otra punta asegura $q(\pi)\ge m-1/2\ge m/2$. Para $m=0$ basta $q\ge0$. Por ello con $\kappa=\rho/2=1/16$ el suceso de 22, 68 implica el de (2) a $s=m/2$ y nivel $l$. Esto incluye $l=0$.

La penalización aquí es pequeña. No sustituye a la de 21, 75, que debe pagar un desplazamiento de precio de $3h$ y todavía dejar pendiente para retirar la entrada. Usar $r\pm3h$ en (2) requeriría otro control de la variación de velocidad fuera del intervalo inicial.

## 5. Una losa corta · 20, líneas 3–109

Sea una sucesión determinista $r_i\in K$, $h_i\downarrow0$, $T_i>0$, con $Tw_h/R\to0$ y $m=\lfloor cT\rfloor$, omitiendo el índice. Para cada entero $N$ fijo se tiene $NTw_h\le R$ desde cierto índice dependiente de $N$. Las constantes de (Escala-propia) y la cota $U_r(NT)\le CB$ son comunes a estos $N$. No se exige $T\to\infty$.

### 5.1. Ausencias en bloque · líneas 12–24

Supongamos que en una subsucesión la ausencia de un camino con origen libre, llegada a la celda $|y-m|\le\delta R$ y precio $\ge-\epsilon B$ tiene probabilidad $\ge p>0$, con ambas tolerancias fijas. Se usa un óptimo de equilibrio hacia $\lfloor cNT\rfloor$. En primer lugar se acotan su desvío y el déficit del tránsito con (Escala-propia). Se paga una fila al redondear. A ese radio ya fijado se quita la entrada por el máximo espacial de (Difusivo). Esto permite fijar $D$, independiente de $N$, para que con probabilidad $\ge9/10$ exista una trayectoria sobre $[0,NT]$ con $|i(u)-cu|\le DR$ y $Z_r\ge-DB$. Luego (Franja) en ambos sentidos permite fijar $D'$ independiente de $N$ para que con probabilidad $\ge9/10$ todos los prefijos desde cero y sufijos hasta $NT$ en esa franja tengan $Z_r\le D'B$.

Por traslación entera de la celda, en cada corte final de una losa de duración $T$ se cubre la sección del tubo con a lo sumo $k=O(1+D/\delta)$ celdas para $i$ grande. Agregar marcas conserva los movimientos de un camino y aumenta débilmente sus cobros, aun con $r<0$ al mantener el desplazamiento. Por asociación de las ausencias, la probabilidad de que falten los caminos pedidos en todas esas celdas es $\ge p^k$. Se puede restringir primero a un número finito de filas y pasar por continuidad de las probabilidades al agotarlas. Distintas losas usan relojes independientes en intervalos semiabiertos disjuntos.

Primero se fija $M$ con $M\epsilon>D+2D'$. Se elige luego un único $N$ con
$$
 1-(1-p^{kM})^{\lfloor N/M\rfloor}>1/2 .
$$
Finalmente se toma el índice grande para ese $N$. Con probabilidad positiva coinciden el camino largo, los dos controles de precio y un bloque de $M$ ausencias consecutivas. Sobre ese bloque cada tramo del camino largo pierde más de $\epsilon B$. Fuera de él sólo quedan un prefijo y un sufijo, de precio total $\le2D'B$. Esto contradice el precio $\ge-DB$. Resulta (Celda-corta). No hubo una elección de $N$ creciente con el índice, ni se condicionó la ley de las ausencias en la del camino largo.

### 5.2. Centros de búsqueda y medio momento · líneas 28–58

Por diagonalización lenta se elige $\delta_i=\epsilon_i\downarrow0$ con probabilidad de fallo $o(1)$. Una celda tiene finitos destinos y casi seguramente hay finitas palabras hacia ellos. Se desempata por una regla medible trasladable con el centro, con desplazamiento relativo cero en el fallo. Desde $x_k=km$ se buscan las piezas hacia atrás. En el paso $l$ el centro $x_l$ usa sólo los relojes posteriores a $lT$. Condicionalmente a éstos, trasladar el problema por $x_l-m$ conserva la ley conjunta del desplazamiento $D_{i,l}$ y del indicador de éxito. Por inducción estos pares son iid e independientes de la entrada de tiempo cero. Se tiene
$$
 x_{l-1}=x_l-m+D_{i,l},\qquad x_0=\sum_{l=1}^k D_{i,l}.
$$
La llegada real $y_l$ está a distancia $\le\delta_iR$ de $x_l$ en el éxito. Para $O_l$ la oscilación de $A_{lT}^r$ en radio $\delta_iR+1$ alrededor de $x_l$,
$$
 A_{lT}^r(x_l)\ge A_{lT}^r(y_l)-O_l
       \ge A_{(l-1)T}^r(x_{l-1})-\delta_iB-O_l .
$$
De esta forma se paga el paso entre dos filas distintas a igual tiempo con el perfil de ese corte. El centro $x_l$ es independiente del perfil de gradientes de dicho corte. Por ello $\mathbb E O_l\le C(\sqrt{\delta_i}B+1)$ sin condicionar en el éxito. La llegada $y_l$ no tiene por qué ser independiente del perfil.

Para $X^{(k)}=A_{kT}^r(km)-A_0^r(0)$ se obtiene $\|X^{(k)}\|_2\le C(B+\sqrt k)$ por la cota a tiempo $kT$ y $|km-\lfloor ckT\rfloor|\le k$. Escribo $S(x)=A_0^r(x)-A_0^r(0)$. Su ley para $x\ne0$ es la de $-\operatorname{sgn}(x)Q_{|x|}$ por traslación. Por centrado y (Piso), $\mathbb E S(x)^+=\mathbb E|S(x)|/2\ge d\sqrt{|x|}-C$ en ambos sentidos. Sea $E_k$ el éxito de todas las búsquedas. Al condicionar en los relojes posteriores a cero, $x_0$ y $E_k$ quedan fijados, por lo cual se puede usar ese piso en el término de entrada. Los demás términos positivos se estiman quitando la indicadora. Sumando las desigualdades previas resulta
$$
 d\,\mathbb E[\sqrt{|x_0|/R}\,\mathbf1_{E_k}]
 \le C(1+\sqrt k/B)+k\delta_i+Ck(\sqrt{\delta_i}+1/B)+C/B . \tag{3}
$$
En el límite superior con $k$ fijo queda una constante común a todos los $k$. Para $k=1$ el desplazamiento ficticio en el fallo es cero, de modo que $D_i/R$ es ajustado. En una subsucesión convergente a $D$, para cada $k$ pasan las leyes producto. Con el test acotado $\min(M,\sqrt{|\sum_l u_l|})$ eliminar la indicadora cuesta a lo sumo $M\mathbb P(E_k^c)=o(1)$. Después se hace crecer $M$. Para copias independientes de $D$ queda
$$
 \sup_{k\ge1}\mathbb E\sqrt{|D_1+\dots+D_k|}\le C.
$$
En particular, si $\phi$ es la función característica de $D$, $|1-\phi(u)^k|\le2C\sqrt{|u|}$ para todo $k$. A $|u|$ pequeño el lado derecho es menor que uno, así que $|\phi(u)|=1$ o se llegaría a una contradicción al crecer $k$. En dos frecuencias de razón irracional las exponenciales correspondientes son constantes casi seguramente, forzando una sola posibilidad para $D$. La cota de medio momento descarta toda constante distinta de cero. Esto prueba (No-traslación). No se ha requerido ninguna norma uniforme de los desplazamientos en los fallos, y (3) no da por sí sola una cota para $k$ creciente con $i$.

### 5.3. Ensayo en otras pendientes y todos los cortes · líneas 62–93

En el éxito, el origen y el desvío de la llegada respecto de $m$ son $o_{\mathbb P}(R)$. Para $|z-r|\le h/4$,
$$
 Z_z=Z_r+(z-r)(\Delta i-cT)-T[v(z)-j-c(z-r)]
       \ge-o_{\mathbb P}(B).
$$
Aquí $hR=B$, $Thw_h=o(B)$ y $|\lfloor v'(z)T\rfloor-m|\le Tw_h+1=o(R)$. Al ensayar el camino en el equilibrio de precio $z$ se pierden en los dos extremos sólo las oscilaciones de $A^z$. Para justificarlo, primero se toma el máximo en radios deterministas $\lambda R+2$ alrededor de cero y del destino característico del precio $z$. Su primera norma es $\le C(\sqrt\lambda B+1)$. Luego del límite sobre la sucesión se envía $\lambda$ a cero. El costo es $o_{\mathbb P}(B)$ aunque el camino dependa de los relojes de la losa. Por tanto $X_z(T)^-/B\to0$ en probabilidad y en primera norma por la segunda norma de (Escala-propia). Por centrado se obtiene $\mathbb E|X_z(T)|=2\mathbb E X_z(T)^-=o(B)$.

Para una celda terminal determinista de radio $a_i=o(R)$ y centro entero $b$, sea $A$ la lista de valores $zi$ allí y $-\infty$ fuera. Restar $h_b+zb$ dentro de la esperanza da $0\le V_z(A)\le C\sqrt{1+a_i}=o(B)$ cualquiera que sea $b$. Por (1) sólo en el plazo final, $\mathbb E|M_T|\le\mathbb E|X_z(T)|+C\sqrt{1+a_i}=o(B)$. Para $\lambda>0$, desde cierto índice, Jensen y Doob dan
$$
 \mathbb P\{\sup Z_z>\lambda B\}
    \le \frac{\mathbb E M_T^+}{\lambda B-V_z(A)}=o(1)
$$
sobre todos los sufijos de época inicial libre hacia esa celda, sin restringir los orígenes. El mismo resultado para prefijos desde la celda inicial se obtiene por §2.3. Basta ensanchar una fila la celda reflejada y pagar $|z|$. El plazo terminal de (1) permite controlar todos los cortes sin introducir un supremo de errores asintóticos.

En el éxito de la pieza elegida, sus puntas quedan con alta probabilidad en dos celdas deterministas de radios $o(R)$ alrededor de cero y $m$. A $r$ los dos precios de cada corte suman $\ge-\delta_iB$. Los mayorantes anteriores para ambos dan entonces cotas de sus módulos $o_{\mathbb P}(B)$ simultáneamente en los cortes. En el prefijo aplicamos además los dos mayorantes a $r\pm h/4$. Por la identidad de cambio de precio,
$$
 \tfrac h4\sup_{0\le u\le T}|i(u)-i(0)-cu|
        \le o_{\mathbb P}(B)+hTw_h=o_{\mathbb P}(B).
$$
Con el origen ya controlado existe una envolvente determinista $\eta_i\downarrow0$, $\eta_iR\ge2$, que da (Barrera-corta). La existencia de alguna trayectoria tal se decide con las marcas de su franja. Basta enumerar los posibles saltos y cobros, comprobar los lados de cada marca y los dos extremos, pues entre marcas los precios y la desviación firmada son afines. La elección usada para demostrar alta probabilidad puede haber consultado otras regiones.

### 5.4. Dos signos y orden convexo · líneas 97–109

Tras redondear y trasladar los centros, agrandando los radios por una constante si hace falta, queda llegada $m$ y centro inicial entero $a$ con $n=|a|$, $n/R\to d>0$ finito. Sea $E$ la existencia de una conexión de precio $\ge-LB$ para $L>0$ fijo. Depende de los relojes de la losa y es independiente de $S(a)$. En $E$,
$$
 X_r(T)\ge S(a)-LB-\Delta,\qquad \Delta/B\to0
                      \ \text{en probabilidad},
$$
donde $\Delta$ suma las dos oscilaciones en las celdas de radios $o(R)$. No se necesita independencia de $\Delta$ y $E$.

Con $\varepsilon=-\operatorname{sgn}(a)$, $S(a)$ tiene la ley de $\varepsilon Q_n$. Para el test $f(x)=(x-L-1)^+$, por (Viaje), convexidad y (Poisson-cx) en la fila cero,
$$
 \mathbb E f(S(a)/B)\ge
    \mathbb E f\big(\varepsilon(\Pi-\lambda)/B\big)-o(1),
       \qquad \Pi\sim\mathrm{Pois}(\lambda),\qquad \lambda=nj/c .
$$
La comparación a $n/c$ es una estimación marginal de la ley de entrada. Puede usarse aunque ese tiempo resulte mayor que $T$. El test compuesto con cualquiera de los dos signos sigue siendo convexo Lipschitz. En cada subsucesión con $r\to r_0$ y signo fijo, $\lambda/B^2\to d v(r_0)/v'(r_0)>0$. La Poisson centrada normalizada converge a la normal de esa varianza y su segunda norma está acotada. La esperanza límite del test es estrictamente positiva. Por (Difusivo), $\|f(S(a)/B)\|_2$ está acotada. Cauchy–Schwarz y la extracción en el compacto dan $\liminf\mathbb P\{S(a)>(L+1)B\}>0$. Un piso de varianza aislado no bastaría para garantizar una cola sobre todo nivel fijo.

Finalmente
$$
 \mathbb P(E)\,\mathbb P\{S(a)>(L+1)B\}
    \le\mathbb P\{X_r(T)>B/2\}+\mathbb P\{\Delta>B/2\}\to0 .
$$
Se obtiene (Cruce-costoso) sin una tasa y sin aplicar la comparación de Poisson a una dirección espacial inversa.

## 6. De barreras a duplicación · 21, líneas 12–98

### 6.1. Espacio y tiempo de las variables localizadas

Para $a_n=n\lceil R\rceil$ las celdas de radio $2\eta_iR$ centradas en $a_n$ y en $a_n+m$ contienen las puntas de cualquier barrera trasladada por $a_n$. Usamos (Llegada) verificada en §4. Para $n=\sigma(2l+1)$ y $n'=\sigma(2l+2)$, $\sigma=\pm1$, el desfase entre la entrada $n'$ y la salida $n$ tiene módulo dividido por $R$ tendiente a uno, uniformemente en $l$. Por (Cruce-costoso), (Barrera-corta) y traslación, a $L$ fijo
$$
 \inf_{l,\sigma}\mathbb E G_l^\sigma\longrightarrow1 .
$$
Aquí el indicador exige ambas barreras y ausencia de conexión de precio $\ge-LB$ de la entrada exterior a la salida interior. El límite es para probabilidades marginales. No se afirma que todos los pares sean buenos en el mismo ambiente.

En 21, 29–47, sea $V_l=Y_n+Y_{n'}+4-LG_l^\sigma$ y $V_l(A)$ la versión que restringe todos los caminos a la unión de las franjas de radio $AR$ de ambos índices, $A\ge4$. Las barreras ya son locales. Si cambia un máximo positivo, se perdió un camino de precio positivo que salió de la franja de su destino. Si cambia la presencia de la conexión, se perdió un testigo de precio $\ge-LB$ que también salió de la suya. Por tanto
$$
 \mathbb P(V_l\ne V_l(A))\le C_L e^{-d_L\sqrt A}.
$$
Los máximos restringidos no exceden a los originales y los indicadores están acotados. Por los momentos de (Llegada) y Hölder a orden $2p$,
$$
 \|V_l-V_l(A)\|_p\le C_{L,p}e^{-d_{L,p}\sqrt A}.
$$

Para índices separados por $m_A=\lceil4A+8\rceil$ o más, en todo tiempo las distancias entre los centros más próximos de los pares son al menos $(2m_A-1)\lceil R\rceil>2AR$. Dentro de cada clase módulo $m_A$ las versiones recortadas son conjuntamente independientes. Para $m$ variables independientes centradas de normas $2q$ acotadas por $b$, $q$ entero, el momento de la suma sólo conserva productos con cada índice al menos dos veces. Hay a lo sumo $\sum_{j\le q}\binom mj j^{2q}\le C_q m^q$ y su módulo esperado es $\le b^{2q}$. La norma $2q$ de la suma es $\le C_q b\sqrt m$.

Descomponemos $V_l-\mathbb E V_l$ en la versión centrada a $A=4$ más los incrementos centrados de $A$ a $2A$ diádicos. Cada incremento se agrupa por clases de $m_{2A}$, pues su región mayor tiene radio $2AR$. Tomando $2q\ge p$, el costo total en norma $p$ para un prefijo de longitud $k$ es
$$
 C_{L,q}\sqrt k\left(1+\sum_{A=4,8,\ldots}
                                A e^{-d_{L,q}\sqrt A}\right).
$$
Para cada $k$ fijo se pasa al límite por convergencia en norma, quedando la misma constante para todo $k$. Esto justifica (Sumar-celdas) con cualquier orden fijo $p\ge2$ y sin independencia entre clases, signos o radios distintos.

### 6.2. Intento de omitir el recorte, refutado

A cualquier $T>0$ fijo y para dos celdas terminales finitas no vacías $C_1,C_2$, sean $Y_1,Y_2$ las partes positivas de los máximos de $Z_r/B$ de duración $T$ con origen libre hacia cada celda. Afirmo que
$$
                       \operatorname{Cov}(Y_1,Y_2)>0 .       \tag{4}
$$
Esto se refiere a las variables sin recorte de 21, 14. Puede haber una separación arbitrariamente grande entre las celdas.

Sean $a=\min(C_1\cup C_2)$, $b=\max(C_1\cup C_2)$ y $\mathcal A$ la lista de marcas de la fila $a$ en $(0,u]$ para $0<u<T/8$. Fijada la lista, los demás relojes son independientes y los dos máximos son crecientes al añadir marcas. Por asociación, la covarianza condicionada es no negativa. Se puede agotar el número de filas y truncar los valores antes de usar la asociación, y después pasar por los momentos finitos de (Palabras). Para $g_j(\mathcal A)=\mathbb E[Y_j\mid\mathcal A]$ se tiene por tanto
$$
 \operatorname{Cov}(Y_1,Y_2)\ge
       \operatorname{Cov}(g_1(\mathcal A),g_2(\mathcal A)).
$$

En el resto de los relojes imponemos la siguiente configuración. En las filas $a-1,\ldots,b$ durante $(0,T]$, excluida la parte de la lista $\mathcal A$, sólo hay $M$ marcas de $a$ en $(T/4,T/2]$ y una de cada fila $a+1,\ldots,b$ en intervalos de tiempo sucesivos disjuntos dentro de $(T/2,T]$. Este evento tiene probabilidad positiva acotada inferiormente de modo independiente de $u<T/8$. Una trayectoria que comience a la izquierda de $a-1$ no puede entrar, pues esa fila carece de marcas. Una que empiece a la derecha de $a$ no cobra las $M$ marcas y su precio tiene una cota independiente de $M$. Si $\mathcal A$ está vacía y $M$ es grande, para cada destino $y$ considerado el máximo positivo sin dividir por $B$ es
$$
 M+(y-a)+r(y-a)+r^+-v(r)T .
$$
Se parte de $a$, o de $a-1$ saltando a $a$ en la primera marca si $r>0$, y se cobran las $M$ marcas y todos los avances hasta $y$. Agregar una marca temprana de $a$ aumenta ambos máximos en una unidad antes de dividir por $B$. En el resto de las configuraciones el cambio es no negativo. Así, para algún $\delta>0$ independiente de $u$,
$$
 \Delta_j=g_j(\mathcal A)-g_j(\varnothing)
       \ge\delta\,\mathbf1_{\{\mathcal A\ne\varnothing\}}
       \qquad (j=1,2).
$$
Pongamos $p=1-e^{-u}$. Como $0\le\Delta_j\le g_j(\mathcal A)$ y $\Delta_j=0$ con lista vacía, $\mathbb E\Delta_j\le p^{3/4}\|Y_j\|_4$ por Hölder y Jensen. Por ello
$$
 \operatorname{Cov}(Y_1,Y_2)
 \ge \mathbb E[\Delta_1\Delta_2]-(\mathbb E\Delta_1)(\mathbb E\Delta_2)
 \ge \delta^2 p-p^{3/2}\|Y_1\|_4\|Y_2\|_4>0
$$
a $u$ suficientemente pequeño. Los momentos son de la ley original y no dependen de $u$. Esto prueba (4). No se deduce de aquí un signo para la covarianza de los $V_l$, que contienen además indicadores de barreras. El intento fallido sería justificar la independencia a distancia finita de los máximos libres sólo con la separación de los destinos. En 19, 55 los máximos ya estaban confinados y en 21, 44 se agrupan las versiones restringidas.

### 6.3. Encuentros ordenados y cuenta del costo · líneas 51–64

Sea $x$ el origen de una trayectoria hacia $m$, $\sigma=\operatorname{sgn}(x)$ y $k=\max(0,\lfloor(|x|/\lceil R\rceil-1)/2\rfloor)$. Con $k\ge1$ se tiene $|x|\ge(2k+1)\lceil R\rceil$. Del lado de $x$ se conservan sólo los pares buenos entre los primeros $k$. En sus $2b$ franjas, $b$ la cantidad de pares buenos, elegimos sendas barreras. Las franjas están estrictamente ordenadas para $i$ grande porque $\eta_i\to0$. La trayectoria comienza al lado exterior de todas y termina al lado interior incluso con el redondeo de $m$. Al encontrarse con una barrera continúa al lado exterior de todas las siguientes. Se pueden elegir los encuentros sucesivamente de fuera hacia dentro, aunque haya reencuentros más tarde.

Los saltos son unitarios y casi seguramente no hay marcas simultáneas en filas distintas. Al cruzarse por un salto los caminos tienen la misma fila después de la marca y ambos la cobran, uno por llegada y el otro por permanencia. Se corta allí dejando la marca en el tramo que termina. Cada segmento entre encuentros se completa con el prefijo de la barrera de partida y el sufijo de la barrera de llegada. Cada complemento tiene $Z_r/B\ge-1$ por (Barrera-corta). En un par bueno la conexión resultante va de la celda inicial exterior a la terminal interior, de modo que su precio total es $<-L$ en las unidades elegidas.

| Segmento para $b>0$ | Cantidad | Mayorante de $Z_r/B$ |
|---|---:|---|
| Hasta el primero | 1 | $1+Y_j$ |
| Dentro de un par bueno | $b$ | $2-L$ |
| Entre dos pares buenos | $b-1$ | $2+Y_j$ |
| Desde el último hasta $m$ | 1 | $1+Y_0$ |

Cada $j$ en la primera y tercera filas es el índice exterior del par de llegada y se usa una vez. La parte constante suma $4b-Lb$. Agregar los demás $Y$ y cuatro unidades por par descartado sólo aumenta el mayorante. Si $b=0$, incluida la posibilidad $x=0$, alcanza $Y_0$. Esto da (Atravesar) simultáneamente para todas las trayectorias hacia ese destino. Los cortes pueden depender de todo el ambiente porque el argumento es determinista una vez fijadas las barreras.

### 6.4. Retirada de las distancias y contradicción · líneas 68–98

De §4 se fija $\mathbb E Y_n\le C_0$ antes que $L$. Elijo $L>2(2C_0+44)$ y luego el índice grande para que en ambas orientaciones $\inf_l\mathbb E G_l^\sigma\ge1/2$. Así $\mathbb E V_l^\sigma\le-40$. Para $D_k^\sigma$ la suma de los $k$ términos centrados, por §6.1 a $p>4$,
$$
 \mathbb E(D_k^\sigma-10k)^+
       \le\frac{\mathbb E|D_k^\sigma|^p}{(10k)^{p-1}}
       \le C_{p,L} k^{1-p/2}.
$$
La serie es convergente. Con $F=Y_0+\sum_{\sigma=\pm1}\sum_{k\ge1}(D_k^\sigma-10k)^+$, donde el signo recorre $\{-1,1\}$, se tiene $\mathbb E F\le C$. La desigualdad simultánea anterior da $Z_r/B\le F-30k$. Como $|x|/R<(2k+3)\lceil R\rceil/R\le4k+6$, queda
$$
             Z_r/B\le F+36-6|x|/R .                          \tag{5}
$$
Aquí sí hay simultaneidad en todos los orígenes a destino $m$. No se intercambió un límite cualitativo de buenas barreras con una unión sobre una cantidad creciente de pares.

Para $z=r\pm3h$ sólo se emplea el equilibrio ordinario de ese precio y (Difusivo). Con $S_z(x)=A_0^z(x)-A_0^z(0)$,
$$
 \mathbb E\sup_x\{S_z(x)/B-|x|/R\}\le C .
$$
En radio $R$ basta el máximo espacial. En la corona $2^l R\le|x|\le2^{l+1}R$, el máximo de los módulos en unidades de $B$ tiene norma $p$ a lo sumo $C_p2^{l/2}$. El exceso esperado sobre $2^l$ cuesta $C_p2^{l(1-p/2)}$, sumable ya a $p>2$.

La identidad a verificar antes de tomar medias es
$$
 \max_{x,\pi:x\to m}\{S_z(x)+Z_r(\pi)-(z-r)x\}
          = h_m^z(T)-h_0^z(0)+rm-jT .
$$
Los coeficientes de $x$ se cancelan. La perturbación $|(z-r)x|/B=3|x|/R$ deja en (5) margen para la estimación anterior. Tomando medias se obtiene $T[v(z)-j]-(z-r)m\le CB$. Al sumar los dos signos el término de $m$ desaparece exactamente y
$$
 hT w_{2h}\le T\!\int_0^{3h}w_u\,du\le2CB .
$$
Si fallara la duplicación local uniforme en $K$, se elegirían $r_i\in K$, $h_i\downarrow0$ con $w_{2h}/w_h\to\infty$. Ambas variaciones son estrictamente positivas. Eligiendo $T=R/\sqrt{w_hw_{2h}}$ se tendría
$$
 Tw_h/R=\sqrt{w_h/w_{2h}}\to0,\qquad
 hT w_{2h}/B=\sqrt{w_{2h}/w_h}\to\infty ,
$$
en contradicción con el cálculo en esa misma sucesión. El uso de $r\pm3h$ ocurre después del descuento (5). Aplicar (Escala-propia) a estos precios con el paso original $h$ en este punto carecería de justificación.

## 7. Unidades intrínsecas · 22, líneas 5–72

### 7.1. Masas de intervalos

La medida $dv'$ no tiene átomos y es positiva en cada intervalo interior no degenerado. Sea $C_*$ una constante de duplicación en una ampliación de $K$. Dos intervalos adyacentes de longitud $h$ tienen masas comparables con factor $C_*^2$, pues el doble aumento de radio $h/2\to h\to2h$ desde el centro de cualquiera cubre al otro. Se reduce $h_0\le1$ para que entren las ampliaciones y también el último redondeo diádico. Aplicando la comparación a cada mitad central y su vecina exterior,
$$
 (1+C_*^{-2})w_h(r)\le w_{2h}(r)\le C_* w_h(r).
$$
Para $2^k h\le H<2^{k+1}h$ se itera y se redondea. Se puede tomar $0<\alpha<1$ no mayor que $\log_2(1+C_*^{-2})$ y $\beta>1$ no menor que $\log_2 C_*$. Así se obtiene (Radios). Fijando $H$ resulta $w_h(r)\le C h^\alpha$ y por tanto continuidad Hölder local de $v'$.

Las masas de $[r-h,r]$ y $[r,r+h]$ son cada una comparables al total $w_h(r)$. Integrar en $u\in[h/2,h]$ y usar $w_{h/2}\ge C_*^{-1}w_h$ da el piso de orden $h w_h$ del resto de la tangente en ambos signos, con cota superior inmediata por monotonía. Para $|r'-r|\le D H$ se incluye el intervalo de radio $H$ de un centro en el de radio $(D+1)H$ del otro y viceversa. Esto da comparabilidad de $w_H$ con constante según $D$, para $(D+2)H$ suficientemente pequeño. En (Vecino) se cambia primero de radio en $r\pm ah$ y después de centro a radio $ah$. El cambio de centro usa $D=1$, por lo que el factor $a^{-\alpha}$ se conserva incluso para $a$ creciente con $ah$ pequeño.

### 7.2. La inversa y su tramo constante

La función $t_r(B)=B^2/w_{1/B}(r)$ es continua y estrictamente creciente a infinito para $B\ge B_0=1/h_0$. El umbral $t_0(r)=t_r(B_0)$ está uniformemente acotado por compacidad y positividad de $w_{h_0}$. Sea $\bar t=\max(t,t_0(r))$ y análogamente $\bar s$. Entonces $t_r(B_t)=\bar t$ y para $1\le s\le t$,
$$
 d(B_t/B_s)^{2+\alpha}\le
 \bar t/\bar s=(B_t/B_s)^2\,w_{1/B_s}(r)/w_{1/B_t}(r)
 \le C(B_t/B_s)^{2+\beta}.
$$
La razón $\bar t/\bar s$ está entre $t/s$ dividido por $\max(1,\sup_K t_0)$ y $t/s$. Esto verifica (Reloj) con $\theta=1/(2+\beta)$ y $\Theta=1/(2+\alpha)$. En particular $2\Theta<1$ implica $R_t=o(t)$ uniformemente. Si $|z-r|\le D/B_t(r)$ y $t$ es grande, $t_z(B_t(r))\asymp_D t$. Por (Reloj) en el centro $z$, $B_t(z)\asymp_D B_t(r)$. En esta deducción sólo se usan cotas de comparabilidad, sin derivar ninguna equivalencia cúbica.

### 7.3. Plazo propio y una sola celda

Para cada duración determinista $t$, se toma $h=1/B_t(r)$ en el propio centro $r$. La identidad o desigualdad $t w_h\le B_t^2$ permite usar (Escala-propia) incluso por debajo del umbral. Esto da (Tránsito-propio), siendo $B_t\le B_T$ para $t\le T$. El confinamiento de todos los óptimos de equilibrio hacia una fila fija se aplica en ese mismo plazo. Para quitar la entrada se usa su oscilación centrada en radio $ClR_t+2$, con norma $q$ a lo sumo $C_q\sqrt l B_t$. Frente a $lB_t$ el costo es $\le C_q l^{-q/2}$ y se elige $q\ge2p$, junto con el déficit del tránsito. Así $Z_r\ge-ClB_t$ para todos esos óptimos salvo el error indicado. El caso $t=0$ es inmediato.

Las dos últimas estimaciones de 22 se verificaron en §4 con el único requisito temporal $Tw_{1/B_T}\le B_T^2$. En particular se usa el tramo que toca el extremo restringido, que es el prefijo si la celda es inicial. La cota simultánea vale para una celda fija con todos los caminos pertinentes. Si se permitieran todos los centros a la vez, las verticales sobre infinitas filas a $T>0$ tendrían supremo de premios infinito casi seguramente por independencia de sus conteos de Poisson.

## 8. Contraste posterior y alcance del dictamen

En el grafo de [dependencias](../DEPENDENCIAS.md) la cadena revisada corresponde a S01–S07 y S09–S20. S07 tiene la hipótesis adicional declarada. S08 es una vía distinta fuera de los cinco archivos encargados. El paso variable de 19, 98 evita necesitar S08 o el minorante cuadrático de (Apoyo-medio). Para la lectura del grafo conviene precisar lo siguiente.

* En S02 y S11 el uso de M05 consiste en invertir una **lista de cobros**. No se usan sus restricciones temporales para acotar la martingala en otros plazos. En S09 basta la asociación de F10 en [01, 121–134](../prueba/01_modelo.md). [15, 127](../prueba/15_aristas.md) es otra aplicación de esa propiedad.
* En S13 se puede citar directamente [13, 57–62](../prueba/13_bandas.md) para (Viaje) junto con F25 en la misma fila. El costo $o(\sqrt n)$ en primera norma es suficiente, con el máximo de segunda norma de M57 para pasar del test a la probabilidad. La línea 109 de 20 no requiere una comparación de Poisson en una dirección prohibida.
* El cálculo (2) permite que S14 y S20 compartan una estimación anterior a la duplicación. S20 no necesita aplicar un enunciado restringido a $Tw_h/R\to0$ en el régimen $Tw_h/R=1$. La repetición explícita en 22, 64 ya salva esa diferencia de alcances.

Contrasté el resultado con [N065, líneas 15–72](franja.md), [N069, líneas 14–88](losa_corta.md), [N074, líneas 16–22](multiescala.md), [N026, §§2–3 y 5–7](duplicacion.md), [O44, líneas 138–144](../OBJECIONES.md) y [V003, líneas 114–133](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md). Concuerdan sobre el paso con variación de radio, la orientación de los encuentros, los costos de traslación y el orden de los límites. Los archivos [60, 5–14](../prueba/60_compacidad.md) y [61, 13–21](../prueba/61_conversion.md) se consultaron sólo para reconocer el enunciado de destino de 19, 111. La versión actual de (Inversas) corresponde a N173.

**Conclusión.** Desde las premisas de §1 queda justificada la duplicación local uniforme y el uso de las unidades propias antes de conocer la curvatura. Las estimaciones de este tramo no demuestran por sí solas $w_h\asymp h$, una ley límite del perfil ni la identificación del paisaje. La refutación (4) afecta a un posible reemplazo de la localización, sin invalidar el argumento escrito. Los cálculos adicionales (2) y (4) son de esta lectura y quedan disponibles para contraste independiente.

## 9. Versiones comprobadas

Las fechas son las de modificación en Santiago, UTC−03. Las versiones N de los capítulos pertenecen a la carpeta [prueba](../prueba/), las cuatro lecturas previas a [lecturas](./), V003 a la carpeta de control de la edición consolidada. Los dos índices finales son instantáneas de consulta que pueden cambiar durante la auditoría. Los SHA-256 fueron calculados sobre los archivos completos.

| Versión | Archivo | Fecha y hora local | SHA-256 |
|---|---|---|---|
| N017 | 01_modelo.md | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | 03_equilibrio.md | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N029 | 04_listas.md | 2026-12-14 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| N173 | 06_velocidad.md | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N031 | 07_encaje.md | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N048 | 13_bandas.md | 2026-12-14 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| N058 | 15_aristas.md | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N055 | 16_difusivo.md | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N062 | 18_franja.md | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N063 | 19_replicas.md | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N066 | 20_inmovilidad.md | 2026-12-14 20:42:53 | `66f91f32d30bd314517935d7e616684939586aa220e09c4dc0e4689b02138665` |
| N067 | 21_duplicacion.md | 2026-12-14 20:45:24 | `c5bc3bcceeb6fc6052903e6e9397ee63d6c898f3e56ab23cc87fc09bdce648b8` |
| N068 | 22_escalas.md | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N001 | 60_compacidad.md | 2026-12-14 18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| N168 | 61_conversion.md | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| N026 | duplicacion.md | 2026-12-14 18:46:13 | `29c2f67f02fa273d62c745c76666d8f0f1a56a3029dcd3f78b426c7d3ae57517` |
| N065 | franja.md | 2026-12-14 20:42:11 | `7f3cfec2d04189d70042b6ef6d729334ce72f36d60b9c57d00f64aa41254511a` |
| N069 | losa_corta.md | 2026-12-14 20:48:01 | `75b18cfcaf7b01ffb82841eb5086c42608b4cce4ee88b1c9735e167f0d9eafa0` |
| N074 | multiescala.md | 2026-12-14 20:55:21 | `89dba1964f47de10d9c028c3733736301a4145550478cb9d4fd1a69532017361` |
| V003 | forma.md | 2026-12-14 17:19:15 | `ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d` |
| — | OBJECIONES.md | 2026-12-14 23:16:26 | `13531c8c8bad265afe67e1089afde6490821cc209294e1a4d407423522c11a02` |
| — | DEPENDENCIAS.md | 2026-12-14 23:20:51 | `2914fcb51d77df41891fcb60066ade736d9e072994220ad2c93c2be8dbb63b71` |
