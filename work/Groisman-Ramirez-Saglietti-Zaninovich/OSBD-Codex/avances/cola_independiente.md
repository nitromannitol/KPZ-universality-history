# Una cola ordinaria de dos corrientes independientes

**Resultado parcial bajo (CU).** Todas las pendientes se consideran en compactos interiores con margen de ampliación. Fijamos $s$, $l=s-\epsilon$, $\epsilon>0$ pequeño y escribimos
$$
        k(z)=1+z^+,\qquad v_s=v(s),\qquad 
        \Delta v=v_s-v(l),\qquad \bar c=\Delta v/\epsilon.
$$
El instante y el sitio de observación son ordinarios. El movimiento de la segunda corriente se lee hacia atrás. Las dos corrientes son independientes y sus saltos no se reducen a unidades. La cola de esta nota es de servicio exhaustivo. A diferencia de (ColaFisica) de [frontera crítica](frontera_critica.md), ambas corrientes provienen de equilibrios ordinarios sin pared.

## 1. El mismo contenido en dos direcciones

Usamos los relojes bilaterales y la construcción de [competencia de corrientes](competencia_corrientes.md) §4.1. Sean $h$ de pendiente $s$ en sentido directo y $a$ reflejado en espacio y tiempo de pendiente $l$. Las alturas se anclan una sola vez por orientación. Escribimos
$$
 b_j=\max(a_j,a_{j+1}),\qquad
 \eta_j=h_{j-1}-h_j,\quad x_j=a_{j+1}-a_j .
$$
En cada corte determinista los perfiles de gradientes son independientes y en la coordenada $j$ tienen medias $s,l$. Para cada $i$ los procesos de incrementos de $h_i$ y $a_{i+1}$ son independientes. De hecho, en una losa finita, la primera trayectoria se obtiene con el perfil directo en el extremo anterior y los relojes de las filas $\le i$, la segunda con el perfil reflejado en el extremo posterior y los relojes de las filas $\ge i+1$. Los dos perfiles son independientes entre sí y de los relojes interiores. Se puede agotar la recta temporal con tales losas.

Definimos
$$
 C_i(t)=h_i(t)+a_{i+1}(t),\quad
 M_i(t)=\sup_{u\le t} C_i(u),\quad Q_i(t)=M_i(t)-C_i(t).
$$
En los saltos escribimos ambos valores laterales en tiempo físico. Al cortar justo después de una marca se incluye en el supremo también el valor anterior. Las marcas de las dos filas de $C_i$ son disjuntas casi seguramente. Se tiene
$$
 \boxed{\displaystyle
      M_i(t)=\max\{h_i(t)+a_{i+1}(t),\
                    \sup_{j\ge i+1}(h_j(t)+b_j(t))\}.}
 \tag{ColaOrdinaria}
$$
En particular, el primer candidato usa $a_{i+1}$ y no $b_i$. En tiempo físico $Q_i$ recibe las llegadas $a_{i+1}(u)-a_{i+1}(t)$ entre $u$ y $t$ y trata de descontar el servicio $h_i(t)-h_i(u)$ en los tiempos de las marcas de $i$. En cada una de éstas pasa a $(Q_i-k(\eta_i))^+$ con valores previos. La parte no descontada es el crecimiento de $M_i$. Es la recursión de Lindley con lotes en esa dirección.

**Prueba.** Para un corte fijo el máximo de la derecha es finito por las pendientes asintóticas, que también se obtienen de [G] (Pol) y [F] (EspP) por Borel–Cantelli. Fijado $j>i$, remontamos un óptimo directo desde $(j,t)$ hasta $t-2^m$. Para $m$ suficientemente grande su origen está a la izquierda de $i$ casi seguramente, por [G] (OriM) y $c_s>0$ en el compacto. Esto vale simultáneamente para los enteros $j>i$. En su paso de $i$ a $i+1$, que ocurre en una marca de $i+1$ a tiempo $u$, el prefijo da a lo sumo $h_i(u)$. El resto, incluida esa marca y la prima $b_j(t)$, da a lo sumo $1+b_{i+1}(u+)=a_{i+1}(u-)$ por la transposición de [objetivo.md](objetivo.md) §60.2. Así $h_j(t)+b_j(t)\le M_i(t)$.

En sentido inverso partimos de cualquier $u<t$ sin marcas en las dos filas. Si no hay marcas de $i+1$ hasta $t$, entonces $C_i(u)\le C_i(t)$. En caso contrario sea $w$ la primera de ellas. Tenemos $a_{i+1}(u)=1+b_{i+1}(w+)$ y $h_{i+1}(w+)\ge1+h_i(u)$. Por (TranspuestaLibre) la suma de esas dos alturas en $w+$, la directa y $b$ en $i+1$, da un valor admisible al prolongar hasta $t$ y maximizar sobre $j\ge i+1$. Esto prueba la otra desigualdad. Basta usar racionales para $u$, pues los dos relojes son localmente finitos.

Las identidades se toman simultáneamente en cortes racionales. En cada intervalo acotado, los candidatos de la derecha de (ColaOrdinaria) que pueden alcanzar el máximo están en un conjunto finito casi seguramente. En efecto cotamos $h_j$ por el valor al final del intervalo y $b_j$ por el del principio. La suma tiende a $-\infty$ al crecer $j$ y el primer candidato tiene un ínfimo finito. Así pasamos a los dos lados de cada marca. En la izquierda basta la finitud local de los dos relojes. Esto da la identidad por trayectoria y la regla de servicio. En particular, por la representación espacial, $Q$ es estacionario en tiempo y espacio.

En la dirección espacial, en el mismo corte,
$$
  \boxed{\displaystyle
       Q_{i-1}=\big[(Q_i+x_i)^+-\eta_i\big]^+ .}
 \tag{AlternarOrdinaria}
$$
En efecto
$$
 \sup_{j\ge i}(h_j+b_j)=\max\{h_i+a_i,M_i\}
                         =h_i+a_i+(Q_i+x_i)^+ .
$$
Los incrementos alternos de esta segunda recursión, hacia la izquierda, proceden también de dos perfiles independientes. En esta dirección se permiten incrementos de ambos signos en cada paso.

## 2. Escala necesaria y suficiente

Para $2<p\le3$ y $\theta=2/(p-1)$, la potencia $p$ de presión es equivalente a cualquiera de las dos afirmaciones siguientes, localmente uniformes,
$$
 \boxed{\displaystyle
   \lim_{A\to\infty}\limsup_{\epsilon\downarrow0}\sup_{s\in K}
        \mathbb P(\epsilon^\theta Q_0>A)=0,
    \qquad
       \mathbb E Q_0\le C_K\epsilon^{-\theta}.}
 \tag{TallaOrdinaria}
$$
La necesidad vale para cualquier norma $q\ge1$ fija en lugar de la media. En particular a separación positiva se dispone de todas las integrabilidades necesarias más abajo, aplicando la potencia de [G] (Pol).

**Prueba.** Dada la potencia, por [F] (EspP) las sumas espaciales centradas tienen norma $q$ a lo sumo $C_{q,K}m^\alpha$, $\alpha=2/(p+1)$, en $m$ pasos. Vale lo mismo para el máximo en todos los prefijos hasta $m$ por encadenamiento diádico. En efecto al ampliar $m$ hasta la próxima potencia de dos basta sumar en cada profundidad $d$ el costo del peor de $2^d$ bloques disjuntos de longitud a lo sumo $2m/2^d$, usando una norma $q'>\max(q,1/\alpha)$ para ganar $2^{-d(\alpha-1/q')}$. Por (ColaOrdinaria), hasta $m_0=\lceil\epsilon^{-1/(1-\alpha)}\rceil$ esto cuesta $O_K(m_0^\alpha)$ en cada norma fija, incluyendo el vecino en la definición de $b$. Desde $m$ hasta $2m$ con $m=2^j m_0$ la parte positiva de los competidores relativos a $C_0$ cuesta en norma $q$ a lo sumo
$$
            C_{K,q,D} m^\alpha(\epsilon m^{1-\alpha})^{-D}
$$
para todo $D$ fijo. Basta usar el momento de orden $(D+1)q$ del máximo de las oscilaciones frente a la deriva negativa $\epsilon m$ y un término acotado. Al sumar para $D$ grande se obtiene la cota, pues $\theta=\alpha/(1-\alpha)$.

Para la suficiencia del ajuste usamos únicamente la parte anterior a (GanadorLejano) de [objetivo.md](objetivo.md) §58.2. En el fallo hay un récord de escala $H\to\infty$, $R=\sqrt{tH}$, $H/R^\alpha\to\infty$, $d=H/R\to0$ y una separación $\epsilon=\lambda d$ con $\lambda>0$ fija. Para algún $m\asymp R$ y $c,\pi>0$ uniformes,
$$
              \mathbb P\{h_m-h_0+a_m-a_0\ge cH\}\ge\pi.
$$
Ese paso usa la señal de la suma directa en el récord, Jensen en la reflejada independiente y el segundo momento (EspBi). Cambiar $a_0$ por $a_1$ cuesta una variable de primera norma acotada. Usando $b_m\ge a_m$ resulta $\mathbb P(Q_0\ge cH/2)\ge\pi/2$ para todos los índices grandes, en contradicción con el ajuste porque $\epsilon^\theta H=\lambda^\theta(H/R^\alpha)^{1+\theta}\to\infty$. Esto prueba la equivalencia. A $p=3$ se vuelve a (Objetivo) por [I] (Vacio), como en §54.1 de la misma referencia, con $n=\lfloor A/\delta^2\rfloor$ y tomando el límite superior en $\delta$ antes de hacer $A\to\infty$.


## 3. Balances de segundo momento y transporte de registros

Todos los datos sin indicación lateral se toman ahora en tiempo ordinario antes de insertar cualquier marca. Abreviamos $Q=Q_0$ y escribimos
$$
 \begin{aligned}
    B_i &= M_{i-1}-M_i,\qquad
    d_i^a=(-Q_i-x_i)^+,\qquad d_i^h=(\eta_i-(Q_i+x_i)^+)^+,\\
    K_h&=k(\eta_0),\qquad K_a=k(x_1),\qquad
    D=(K_h-Q)^+,\\
    P&=(K_a+(h_1-h_0)^+-Q)^+ .
 \end{aligned}
$$
Por (AlternarOrdinaria)
$$
           B_i=d_i^a+d_i^h,\qquad \mathbb E B_i=\epsilon .
 \tag{RegistroOrdinario}
$$
En efecto $B_i=\eta_i-x_i+Q_{i-1}-Q_i$. Estos registros son masas no negativas. En tiempo físico una marca en la fila $i$ aumenta sólo $M_i$, en $(k(\eta_i)-Q_i)^+$, con datos previos. Por tanto traslada esa cantidad de $B_i$ a $B_{i+1}$. En particular el traslado nunca excede la masa previa. Para ver la regla de evolución basta el supremo temporal de cada fila, ya que la marca tiene signo negativo en $C_{i-1}$ y deja invariantes todos los $C_j$ salvo $C_i$ y $C_{i-1}$. La masa ordinaria a tiempo fijo y la masa anterior a una marca de la misma fila pueden tener leyes distintas, pues la segunda ve una actualización reflejada.

### 3.1. Inserción y orientación de las dos corrientes

Por Mecke calculamos los dos lados de una marca de la fila cero a partir de los perfiles ordinarios. El previo de $Q$ no cambia al insertar, pues (ColaOrdinaria) no consulta $a_0$ ni las filas reflejadas a su izquierda. El valor posterior es $(Q-K_h)^+$. Al insertar en la fila uno, en cambio,
$$
            Q(0-)=Q+P-K_a,\qquad Q(0+)=Q+P.
 \tag{InsertarOrdinaria}
$$

En efecto el directo sube en uno más la parte positiva de $h_0-h_1$ en la fila uno. Por (ColaOrdinaria) el máximo posterior crece entonces respecto del ordinario en
$$
   \big(1+\max(h_0,h_1)+b_1-M_0\big)^+
       =\big(K_a+(h_1-h_0)^+-Q\big)^+ .
$$
La parte $C_0$ posterior no se altera. La relación con el previo se sigue del incremento de $Q$ en $K_a$ en (ColaOrdinaria). La fórmula usa el mismo $Q$ y las mismas alturas no intervenidas en ambos lados. En particular la corriente de llegadas y la corriente de servicios son independientes, pero usar $Q$ como contenido anterior también en una llegada perdería la corrección $P-K_a$.

Se tiene $0\le P\le K_a$. Más precisamente,
$$
     P=(K_a-Q)^+
          +\mathbf1_{\{h_1>h_0,\ h_1+b_1=M_0\}} .
$$
Si $h_1\le h_0$ sólo se ve el primer término. En caso contrario, $Q\ge h_1-h_0+K_a-1\ge K_a$ y sólo cabe la ganancia unitaria, exactamente en el empate o victoria indicados.

### 3.2. Dos fórmulas para la misma esperanza

Tomando la media de los saltos de $Q$ se obtiene $\mathbb E D=\Delta v$. Para la segunda potencia se tiene
$$
 \begin{aligned}
  2\Delta v\,\mathbb E Q
   &=2\operatorname{Cov}(K_a-K_h,Q)+T,\\
 T&=\mathbb E[K_h^2-D^2+2K_aP-K_a^2].
 \end{aligned}
 \tag{TiempoOrdinario}
$$
En efecto en la fila cero el cambio del cuadrado es $-2K_h Q+K_h^2-D^2$, en la fila uno es $2K_a Q+2K_a P-K_a^2$. Las compensaciones se justifican por Mecke en un intervalo unitario, con (InsertarOrdinaria) y los momentos de §2 y de los dos sitios para integrar los valores absolutos.

En espacio se obtiene
$$
 \begin{aligned}
  2\epsilon\,\mathbb E Q
      &=2\operatorname{Cov}(x_0-\eta_0,Q)+S,\\
  S&=\mathbb E[(x_0-\eta_0)^2-(d_0^a)^2-(d_0^h)^2-2\eta_0d_0^a].
 \end{aligned}
 \tag{EspacioOrdinario}
$$
Basta elevar al cuadrado (AlternarOrdinaria) para $i=0$, usando $(z^+)^2=z^2-((-z)^+)^2$ en cada paso y $(Q+x_0)^+=Q+x_0+d_0^a$ en el término lineal. Ambos restos $T,S$ están uniformemente acotados por los momentos locales. Al cambiar $k(x_1)$ por $k(x_0)$ en la covarianza temporal también se pierde a lo sumo una constante, pues por traslación y (AlternarOrdinaria)
$$
 \operatorname{Cov}(k(x_1),Q_0)-\operatorname{Cov}(k(x_0),Q_0)
        =\operatorname{Cov}(k(x_0),Q_{-1}-Q_0),
 \qquad |Q_{-1}-Q_0|\le |x_0|+|\eta_0|.
$$

Hay por tanto una cancelación que no requiere el extremo cúbico,
$$
 \boxed{\displaystyle
   \big|\operatorname{Cov}
      \big(k(x_0)-k(\eta_0)-c_s(x_0-\eta_0),Q\big)\big|
       \le C_K.}
 \tag{TangenteOrdinaria}
$$
En efecto para la secante $\bar c$ resulta directamente de restar las dos fórmulas. Para la tangente se usa $|\bar c-c_s|\le C_K\epsilon$ por (CU) y $|\operatorname{Cov}(x_0-\eta_0,Q)|\le\epsilon\mathbb E Q+C_K$ por (EspacioOrdinario). Finalmente $\epsilon^2\mathbb E Q$ está uniformemente acotado por §2 con una potencia previa $p_0>2$.


## 4. Separación de las dos covarianzas y costo bajo la masa espacial

Usamos los dos perfiles en el corte cero. Escribimos $E_a$ para promediar la máscara dejando fijo el directo y $E_h$ para la otra integración. Definimos
$$
 \begin{aligned}
      V_i=E_a Q_i,\quad U_i=E_h Q_i,\quad m=\mathbb E Q,\qquad
      W_i=Q_i-V_i-U_i+m,\\
      B=B_0,\quad b=E_a B,\quad \tilde b=E_h B,\quad
      B^\circ=B-b-\tilde b+\epsilon .
 \end{aligned}
$$
Omitimos el índice cero. Por (RegistroOrdinario)
$$
 \begin{aligned}
      V_{-1}-V&=l-\eta_0+b,\\
      U_{-1}-U&=x_0-s+\tilde b,\\
      W_{-1}-W&=B^\circ .
 \end{aligned}
$$
La última diferencia ya no contiene los incrementos de ninguno de los dos perfiles. Es la componente de interacción en la descomposición ortogonal del incremento espacial. En particular,
$$
   \mathbb E[BW]=-\tfrac12\mathbb E(B^\circ)^2.
$$
En efecto $\mathbb E[WB^\circ]=\mathbb E[WB]$ por independencia y centrado condicional. Se usa luego la estacionariedad de $W^2$.

### 4.1. Un sesgo por unidad espacial

Escribimos $\mathbb E_B$ para la ley de densidad $B/\epsilon$ respecto del producto ordinario, sin inserción temporal. Tenemos
$$
 \boxed{\displaystyle
      \mathbb E_B(V+U)
             =m+\mathbb E_B Q+\frac1{2\epsilon}\mathbb E(B^\circ)^2 .}
 \tag{DosPerfilesOrdinarios}
$$
Ambas correcciones son no negativas y su suma es $O_{K,\delta}(\epsilon^{-\delta})$ para todo $\delta>0$. En efecto (RegistroOrdinario) se simplifica a
$$
                   B=(\eta_0^+-Q-x_0)^+ .
$$
Por tanto sobre $\{B>0\}$, $Q+B\le |\eta_0|+|x_0|$, y $\mathbb P(B>0)\le\epsilon$ por integralidad. Los momentos locales y Hölder dan $\mathbb E[B(Q+B)]\le C_{K,\delta}\epsilon^{1-\delta}$, y $\mathbb E(B^\circ)^2\le\mathbb E B^2$ por proyección ortogonal. Esto prueba la cota.

En particular, bajo esta ley basta estimar las dos medias al reemplazar **uno solo** de los perfiles por una copia independiente, con cota $O_K(1/\epsilon)$ en la suma para la potencia cúbica. Al conservar ambos la media del contenido ya es menor que toda potencia inversa fija de $\epsilon$. Por (DosPerfilesOrdinarios), sustituir la media de las dos pruebas con un perfil renovado por esa última no está justificado.

En detalle se separan las dos covarianzas espaciales como
$$
  \begin{aligned}
   \operatorname{Cov}(\eta_0,Q)
       &=\epsilon(\mathbb E_B V-m)+\tfrac12\mathbb E(V_{-1}-V)^2,\\
   \operatorname{Cov}(x_0,Q)
       &=\epsilon(m-\mathbb E_B U)-\tfrac12\mathbb E(U_{-1}-U)^2 .
  \end{aligned}
$$
Se aplica estacionariedad a los cuadrados de $V,U$. Los incrementos tienen segunda norma uniformemente acotada. Sustituyendo (DosPerfilesOrdinarios) obtenemos
$$
   \boxed{\begin{aligned}
       \operatorname{Cov}(\eta_0,Q)&=-\mathbb E[B U]+O_K(1),\\
       \operatorname{Cov}(x_0,Q)&=\mathbb E[B V]+O_K(1).
   \end{aligned}}
 \tag{SignosOrdinarios}
$$
Así la primera covarianza está acotada por arriba y la segunda por abajo, sin la potencia cúbica. Para el objetivo hacen falta las otras dos direcciones.

### 4.2. Una comparación de leyes, sin acotar todavía las medias

Si $f:\mathbb R\to\mathbb R$ es de Lipschitz uno,
$$
 \left|\mathbb E_B f(W)+\mathbb E f(W)
   -\frac1\epsilon\mathbb E[(b+\tilde b) f(W)]\right|
                   \le\frac{\mathbb E(B^\circ)^2}{2\epsilon}.
 \tag{LeyesOrdinarias}
$$
Tomando una primitiva $G$ de $f$ nula en cero se usa la estación de $G(W_i)$ y
$|G(W_{-1})-G(W)-f(W)B^\circ|\le(B^\circ)^2/2$. El sumando con $b$ corresponde a renovar la máscara bajo $\mathbb E_B$, el de $\tilde b$ a renovar el directo. Por tanto a toda escala que crece como una potencia inversa estrictamente positiva de $\epsilon$, las dos mezclas equiprobables de leyes se aproximan en las pruebas de Lipschitz uno tras reescalar $W$. Esto es una comparación para la componente centrada en ambos perfiles.

Se obtiene asimismo una simetría aproximada al considerar el rectángulo de dos réplicas. Sean $h',a'$ copias independientes de cada orientación, independientes del par inicial. Escribimos
$$
    Y=Q(h,a)+Q(h',a')-Q(h,a')-Q(h',a).
$$
Al sesgar por $B(h,a)$ dejamos las dos copias independientes sin sesgo. Para todo $f$ de Lipschitz uno,
$$
 \boxed{\displaystyle
     |\mathbb E_B f(Y)-\mathbb E_B f(-Y)|
                   \le 4\epsilon^{-1}\mathbb E B^2.}
 \tag{RectanguloOrdinario}
$$
En efecto el incremento espacial de $Y$ es la misma combinación de los cuatro $B$ porque los dos gradientes por separado se cancelan. Su segundo momento es a lo sumo $16\mathbb E B^2$. Al aplicar la prueba con la primitiva de $f$, en el término lineal las dos contribuciones positivas dan $2\epsilon\mathbb E_B f(Y)$ por intercambio de las dos parejas. Las negativas dan $-2\epsilon\mathbb E_B f(-Y)$ al intercambiar una sola orientación.


## 5. Separación de las covarianzas temporales

Ponemos $d=E_a D$, $\tilde d=E_h D$, y para $j\ge1$
$$
  P_j=(1+\max(h_j,h_{j-1})+b_j-M_0)^+,\quad
  p_j=E_a P_j,\quad \tilde p_j=E_h P_j.
$$
Así $P_1=P$. La misma ganancia $P_j$ de $M_0$ se obtiene al actualizar $h$ en $j$ o actualizar $a$ en $j$ en la dirección reflejada. En efecto para $j\ge2$ se usa la transposición habitual en $j-1,j$ y para $j=1$ se incluye el candidato $h_0+a_1$. Por tanto $P_j\le\min(k(\eta_j),k(x_j))$.

### 5.1. Integrar una de las orientaciones

A perfil complementario fijo, casi seguramente,
$$
      \sum_{j\ge1}p_j=v(l),\qquad
      \sum_{j\ge1}\tilde p_j=v_s-\tilde d .
 \tag{SumasOrdinarias}
$$
En la primera se hace evolucionar sólo la máscara en su propia dirección, en la segunda sólo el directo. En ambos casos se resta del máximo la altura de referencia de la orientación que evoluciona. El máximo anclado tiene media constante por estacionariedad. La deriva media sin anclar vale $v(l)$ o $v_s$. En el primer cálculo la fila cero no influye, en el segundo contribuye $D$, pues sólo sube $h_0$ en $K_h$. Esto prueba las sumas por compensación.

Para justificar el cálculo, truncamos el máximo a $1\le j\le n$ y al candidato $h_0+a_1$. A $n$ fijo se usa la estación de los gradientes de la orientación que evoluciona y se compensan los saltos finitos. En la máscara la marca en $n+1$ puede contribuir por $b_n$. Se la domina por
$$
 k(x_{n+1})\mathbf1_{\{h_n+b_n+k(x_{n+1})\ge h_0+a_1\}}.
$$
Los demás incrementos de máximo salvo la fila cero se dominan por
$$
 k(\eta_j)\mathbf1_{\{h_j+b_j+k(\eta_j)\ge h_0+a_1\}},
$$
pues en el truncamiento se mantiene la transposición de esas filas. Ambas dominaciones son sumables en el índice en toda norma fija a $\epsilon>0$ fijo por Hölder, (EspP) a la potencia previa, los momentos locales y la deriva espacial negativa. La marca cero está dominada por $K_h$. Estas cotas integran en las dos orientaciones y por Fubini permiten las dos identidades casi seguras.

### 5.2. El sesgo por masa temporal

Denotamos por $L_h,L_a$ los generadores sobre la ley ordinaria de cada perfil en su propia dirección. Por (SumasOrdinarias),
$$
 L_h V=v(l)-K_h+d,\qquad
 L_a U=v_s-K_a-\tilde d .
$$
En efecto las diferencias de $V$ por marca directa son $d-K_h$ en cero y $p_j$ en $j\ge1$. Las diferencias de $U$ por marca reflejada son $\tilde p_j-K_a\mathbf1_{\{j=1\}}$ en $j\ge1$. Escribimos
$$
 \mathcal E_h=\mathbb E[(d-K_h)^2+\sum_{j\ge1}p_j^2],\qquad
 \mathcal E_a=\mathbb E\sum_{j\ge1}
                  (\tilde p_j-K_a\mathbf1_{\{j=1\}})^2 .
$$
Ambas cantidades son $O_K(1)$ por las sumas de masas y los segundos momentos locales. Aplicando la estación a los cuadrados de $V,U$ queda
$$
 \begin{aligned}
    \operatorname{Cov}(K_h,Q)
          &=\mathbb E[D V]-\Delta v\,m+\tfrac12\mathcal E_h,\\
    \operatorname{Cov}(K_a,Q)
          &=\Delta v\,m-\mathbb E[D U]+\tfrac12\mathcal E_a.
 \end{aligned}
 \tag{SepararOrdinaria}
$$
La justificación por recortes de §5.1 se mantiene para estos cálculos, pues las sumas de los incrementos convergen absolutamente en segunda norma y los potenciales truncados convergen en esa misma norma. Las fórmulas de generador se usan en el sentido de dichas sumas.

Al sustituir en (TiempoOrdinario),
$$
 \boxed{\displaystyle
     \mathbb E[D(V+U)]
         =\Delta v\,m+\tfrac12(\mathcal E_a-\mathcal E_h+T).}
 \tag{RenovarOrdinaria}
$$
En particular,
$$
     \operatorname{Cov}(K_h,Q)=-\mathbb E[D U]+O_K(1),\qquad
     \operatorname{Cov}(K_a,Q)=\mathbb E[D V]+O_K(1).
$$
Como en (SignosOrdinarios), hay un sentido ya acotado en cada una de las dos covarianzas. Para (Objetivo) es necesario y suficiente que **ambos** costos no negativos $\mathbb E[D V]$, $\mathbb E[D U]$ sean $O_K(1)$. Esto se sigue de (TallaOrdinaria), (RenovarOrdinaria) y $\Delta v\asymp_K\epsilon$. Con un solo perfil, sin renovar, $\mathbb E[D Q]\le\mathbb E K_h^2$ ya es uniforme por la regla de servicio. El cambio de ley entre esos dos cálculos sigue siendo un problema abierto.


## 6. El contacto de una máscara bajo Palm de transmisiones

**Teorema bajo (CU).** Sean $l<s<r$ y tomemos los dos equilibrios directos de pendientes $s,r$ en el acoplamiento ordenado ordinario de [A]. Usamos una máscara reflejada independiente de pendiente $l$. Escribimos
$$
   u=\frac{v(r)-v(s)}{r-s},\qquad
   w=\frac{v(s)-v(l)}{s-l},\qquad
   \Delta K=k(\eta_0^r)-k(\eta_0^s),\qquad
   S=h_0^s+b_0-\sup_{j\ge1}(h_j^s+b_j).
$$
Entonces
$$
 \boxed{\displaystyle
           \mathbb E[\Delta K(1+S)^+]=(r-s)(s-l)(u-w).}
 \tag{AdMascara}
$$
Por tanto, si $\mathbb E_{\rm tr}$ designa Palm por **unidad transmitida** de las discrepancias de las dos pendientes superiores, con datos directos previos y máscara nueva ordinaria, se obtiene
$$
  \boxed{\displaystyle
   \mathbb E_{\rm tr}\big[\mathbf1_{\{S\ge0\}}+S^+\big]
       =\frac{F_u(l)-F_u(s)}u
       =\mathbb E_{\nu_s^{u,1}} S^+,\qquad F_u(y)=v(y)-uy .}
 \tag{TransmisionMascara}
$$
En la última expresión se reemplaza sólo el directo de pendiente $s$ por el semieje de velocidad $u$ con cobro vertical propio y se usa la misma definición de $S$ con una máscara independiente. La última igualdad usa la prueba de (SoloOlvidos) de [frontera crítica](frontera_critica.md) §14.6, allí enunciada a velocidad crítica. Aquí $c_s<u<c_r$ por (CU), y §14.1 de esa nota con $r_*=v'^{-1}(u)>s$ da $\mathbb E\eta_1=s-(v(s)-1)/u$. La estación de $V_l$ da por tanto $0=v(l)-1+u(\mathbb E\eta_1-l-\mathbb E P_l)$, como se requiere. Los máximos se dominan por los de la ley crítica de velocidad $c_s$ y supresión completa de [objetivo.md](objetivo.md) §55.1, pues más olvidos aumentan los gradientes al alinear los bordes en el corte final. Para ese orden basta acoplar los relojes de olvidos por inclusión y usar que la pared de velocidad mayor estuvo siempre más a la izquierda o igual, como en [reloj periódico](reloj_periodico.md) §2.1.

La primera igualdad se deduce de (AdMascara) por compensación, pues $\mathbb E \Delta K=v(r)-v(s)$, $S$ es entero y la máscara se toma nueva a la época de observación. El orden de la media es $(s-l)(r-l)$, localmente uniforme.

### 6.1. Registros del máximo completo

Para cada pendiente directa $z=s,r$, usamos ahora **todos** los candidatos desde la fila propia, con $b$ en cada uno,
$$
        H_i^z=\sup_{j\ge i}(h_j^z+b_j),\qquad
        R_i^z=H_{i-1}^z-H_i^z
                     =(h_{i-1}^z+b_{i-1}-H_i^z)^+ .
$$
La notación $H$ aquí sólo designa los máximos con prima. Realizamos los dos directos hacia adelante y la máscara hacia atrás en los mismos relojes, con independencia en cortes fijos. Como en §1 los máximos se calculan localmente con listas finitas. Por la transposición, en una marca de la fila $i$ sólo puede cambiar $H_i^z$. Para calcular el cambio usamos los valores directos anteriores y los reflejados posteriores. Con $J^z=H_{i+1}^z$ y $C^z=h_i^z+1+b_i$ en esos datos, resulta
$$
      H_i^z(-)=\max(C^z,J^z),\qquad
      H_i^z(+)=\max(C^z+(\eta_i^z)^+,J^z).
$$
En efecto al remontar la marca se eleva $b_i$ en uno y hacia adelante el cobro directo en $i$ es $1+(\eta_i^z)^+$. Para $H_{i-1}^z$ y todos los índices menores se incluyen ambas filas de la trasposición completa, de ahí su invariancia. Así la cantidad
$$
           A_i^z=\big((\eta_i^z)^+-(J^z-C^z)^+\big)^+
$$
se transfiere de $R_i^z$ a $R_{i+1}^z$ sin otro cambio. En particular $0\le A_i^z\le R_i^z(-)$.

Por orden de gradientes $R_i^r\ge R_i^s$, ya que todos los competidores posteriores relativos al propio de $R_i$ disminuyen al aumentar la pendiente directa. Asimismo $J^r-C^r\le J^s-C^s$, por lo que $A_i^r\ge A_i^s$.

En los datos de la marca ponemos $e=b_{i-1}(-)-1-b_i\ge0$ por transposición, independiente de la elección $z$ entre $s$ y $r$. Se tiene
$$
    R_i^z(-)=\big(e+\eta_i^z-(J^z-C^z)^+\big)^+,\qquad
    A_i^z=(R_i^z(-)-e)^+ .
$$
La última identidad usa $(J^z-C^z)^+\ge0$. Luego la clase alta $R_i^r-R_i^s$ tiene prioridad exacta,
$$
           A_i^r-A_i^s=\min(A_i^r,R_i^r(-)-R_i^s(-)).
$$
En particular, si salta una unidad baja de $R_i^s$, saltan todas las altas del mismo sitio.

### 6.2. Conteo de adelantamientos

Las densidades de las clases baja y alta son respectivamente $s-l$ y $r-s$, y sus velocidades asintóticas son $w,u$. Para comprobarlo, en cada tiempo fijo
$$
        H_i^z=h_i^z+a_i+T_i^z,\qquad
        T_i^z=\max(0,x_i+Q_i^z).
$$
Aquí $Q_i^z$ es el de §1 para la pendiente $z$. El resto es estacionario e integrable a separaciones fijas por §2. Las sumas de $R_i^z$ son diferencias de $H^z$ en los extremos y las corrientes en una fila son los incrementos temporales de $H^z$ en ella. Al dividir por la longitud espacial o temporal, los restos se anulan en primera norma. Para $h^z,a$ las leyes de grandes números con los signos correctos se obtienen por [F] (EspP) en espacio, y por la primera línea de [I] (TubDos) más (EspP) en tiempo. Basta usar una potencia previa de [G] (Pol). La pendiente del máximo es por tanto $z-l$ en la convención de gradientes, y la corriente $v(z)-v(l)$. Restando las dos pendientes directas se tienen los datos de la clase alta.

Contamos los pares de una unidad alta de $i$ que salta y una baja presente en $i+1$ justo antes de la marca. La intensidad por fila y unidad de tiempo es
$$
                      (r-s)(s-l)(u-w).
$$
Precisamos el uso de [A] §4, pues las masas anteriores dependen de los relojes futuros. Se ordenan en cada sitio las unidades altas por delante de todas las bajas y se mantienen dentro de cada clase en orden de llegada. Por prioridad, cada par cambia de orden a lo sumo una vez y sólo al ser contado. Las fronteras de las etiquetas de [A] (Eti) son las sumas espaciales iniciales menos las corrientes de sus clases. Las leyes de grandes números anteriores valen en cada punto de una malla finita del rectángulo escalado, y la monotonía de las fronteras da (Eti) uniformemente, incluidos los tiempos izquierdos. El cubrimiento de todas las etiquetas por los intervalos de sitios se tiene casi seguramente por el mismo límite espacial en probabilidad y la monotonía, primero en tiempos enteros y luego en los intermedios.

Por inversión de las fronteras, para etiquetas en un intervalo de tamaño $O(n)$ las posiciones a tiempos $nt$, $0\le t\le1$, divididas por $n$, son sus posiciones iniciales reescaladas más $u t$ para la clase alta o $w t$ para la baja, con error uniforme $o_{\mathbb P}(1)$. Por lo tanto los pares contados en las filas de llegada $1,\ldots,n$ durante $(0,n]$ están en la malla de etiquetas normalizadas de un entorno de radio $o_{\mathbb P}(1)$ de la imagen del cuadrado unidad por
$$
                 (y,t)\longmapsto(y-ut,y-wt).
$$
Las etiquetas se normalizan por $n$ veces su propia densidad. Los pares de la imagen de cualquier cuadrado interior $[\delta,1-\delta]^2$ cambian de orden dentro de la caja, con probabilidad tendiente a uno simultáneamente, al comparar las posiciones en dos tiempos separados a ambos lados de cada $t$ usando $u>w$. Este es el cálculo de (Mapa) y (Cru) de [A]. El determinante en módulo vale $u-w$. El número de pares dividido por $n^2$ converge en probabilidad a la intensidad afirmada.

Para identificar la media basta que el número de cruces en una celda unitaria tenga segundo momento finito. De hecho al aplicar Mecke a una sola marca del conteo, la clase alta transferida está acotada por $k(\eta_i^r)$ y la masa baja en la fila siguiente vale exactamente
$$
              R_{i+1}^s(-)=(1+h_i^s+b_i-H_{i+1}^s)^+.
$$
Estas variables tienen todos los momentos a separación fija por los gradientes locales en los datos mixtos del corte ordinario. Aplicando Mecke a la suma de las segundas potencias de los productos multiplicada por el número de marcas de la celda y usando Cauchy–Schwarz con ese número más uno, se obtiene el segundo momento del conteo. Así los promedios son uniformemente integrables por estacionariedad. No se ha condicionado el reloj en la masa inicial.

Finalmente, si $R_{i+1}^s(-)>0$ entonces $J^s<C^s$ y también $J^r<C^r$. En este evento $A_i^r-A_i^s=k(\eta_i^r)-k(\eta_i^s)$. Por consiguiente en la inserción de la fila cero el producto de la cantidad alta que salta y la baja en la fila uno es $\Delta K(1+S)^+$. Tomando esperanza con Mecke se concluye (AdMascara).


## 7. Una unidad de discrepancia como pared

Usamos una tercera pendiente directa $z\le s$, ordenada junto con $s,r$ con los mismos relojes, y tomamos $l<z$. Puede usarse $z=s$. Escribimos $L_i=\eta_i^r-\eta_i^s$ y $L=L_0$. En §6 la clase alta se puede reemplazar directamente por $L_i$, manteniendo como clase baja $R_i^z$. En efecto cada transferencia positiva de $R_i^z$ requiere $\eta_i^z>0$ y entonces $\eta_i^s>0$ obliga a saltar a las $L_i$ unidades. La velocidad de la clase alta sigue siendo $u$ y la cantidad alta transferida en cero sigue siendo $\Delta K$. El mismo recuento da
$$
  \mathbb E_{\rm tr}(1+S_{z,l})^+
                          =\frac{F_u(l)-F_u(z)}u
 \tag{AdBajo}
$$
con $S_{z,l}$ el margen del candidato de la fila cero en el directo $z$ con máscara de pendiente $l$. Esta prueba tampoco requiere la construcción de la clase alta como diferencia de dos registros anticipativos.

### 7.1. Ley estacionaria vista desde la unidad

Bajo Palm por unidad a tiempo ordinario se sesga por $L/(r-s)$ y se elige uniformemente una de esas unidades en la fila cero. Denotamos la esperanza por $\mathbb E_{\rm un}$. La seguimos con el orden de [A] y recentramos el espacio en ella, manteniendo todos los datos directos y su rango en el sitio. Esta ley es estacionaria. En efecto desde cada sitio inicial se envía a la posición de cada una de sus unidades en tiempo $T$ el valor de una prueba no negativa vista desde esa unidad a tiempo $T$. Por transporte en espacio la media de la suma enviada en cero coincide con la de la recibida en cero. Las unidades se conservan y están en correspondencia por el orden. La segunda suma tiene la misma media que a tiempo cero por estación de los directos. Los relojes físicos futuros son ordinarios, pues sólo se sesgó por datos del corte inicial.

Sea $J$ el indicador de que la unidad saltaría si sonase ahora su fila. Entonces para toda prueba integrable $f$ de los directos sin el rango
$$
                   \mathbb E_{\rm un}[J f]=u\,\mathbb E_{\rm tr} f,
                   \qquad
                   \mathbb E_{\rm un}J=u .
$$
Es una igualdad de medias porque la cantidad de rangos seleccionados es $\Delta K$. Miramos el directo de pendiente $z$ restringido al semieje desde la unidad. En marcas interiores sigue la regla ordinaria. Cuando suena el sitio de la unidad y $J=0$, necesariamente $\eta_0^z\le0$, por lo que la marca eleva la altura en la pared en exactamente uno. Si $J=1$, la pared avanza un sitio y se descarta la fila actual, sin modificar ningún dato del sufijo de alturas. Este mecanismo da cobro vertical u olvido en el mismo reloj, con selección dependiente del estado. No implica que los olvidos sean Poisson.

### 7.2. Ecuación de energía en la pared dependiente

En los gradientes del directo $z$ usamos $V_l,I_l,P_l,p_i^l$ de [objetivo.md](objetivo.md) §56, con máscara integrada y $p_0^l=I_l$. Fijamos $l_1<l_2<z$ y ponemos
$$
 \begin{aligned}
 \epsilon &=l_2-l_1,\quad d_v=v(l_2)-v(l_1),\quad
 Z=V_{l_2}-V_{l_1},\quad w_i=p_i^{l_2}-p_i^{l_1},\\
 B&=P_{l_1}-P_{l_2},\qquad C=B-w_0 .
 \end{aligned}
$$
Así $C\ge B\ge0$ por el orden de las máscaras. El costo cuadrático es
$$
       \mathcal E_{\rm un}
        =\mathbb E_{\rm un}\left[
             \sum_{i\ge1}w_i^2+(1-J)w_0^2+J(B-\epsilon)^2
                              \right].
$$

Se tiene la identidad
$$
 \boxed{\displaystyle
     \tfrac12\mathcal E_{\rm un}+u\,\mathbb E_{\rm tr}[C Z]
       =(u\epsilon-d_v)\mathbb E_{\rm un}Z
           +u\epsilon(\mathbb E_{\rm tr}Z-\mathbb E_{\rm un}Z).}
 \tag{EnergiaTransmision}
$$
El primer miembro es no negativo. En efecto el cambio de $Z$ por marca interior es $w_i$, el propio vale $w_0$ si no salta la unidad y $B-\epsilon$ si salta, por la identidad de olvido de (DerivaMascara). La suma de los cambios es $d_v+J(C-\epsilon)$ porque $\sum_{i\ge0}w_i=d_v$. Las fórmulas se aplican a este directo de la recta por la misma integración sólo en la máscara que en §5.1, con la marca reflejada cero contribuyendo ahora $I_l$ al máximo. Al compensar se anula la media de la suma, lo que recupera la diferencia de (AdBajo) entre las dos pendientes de la máscara. Compensando el cuadrado se obtiene (EnergiaTransmision).

Estas operaciones se justifican recortando en un prefijo fijo en las coordenadas de la unidad. La estación de §7.1 se aplica a la función truncada y sólo se requieren el reloj propio y las filas del prefijo en cada estado. La traslación del origen al saltar consulta una fila más. Los recortes de los potenciales convergen en segunda norma, aun incluyendo el sufijo desde uno, por (EspP) a la potencia previa de [G] (Pol) y la separación $z-l_2>0$ fija. Las sumas de los incrementos interiores tienen dominación sumable en segunda norma como en §5.1. El sesgo adicional de la unidad queda cubierto por Hölder con los momentos de $L$ a separaciones fijas. De aquí el paso al límite.


## 8. La innovación de una sola fila vista desde la corriente reflejada

**Reducción bajo (CU).** Volvemos al semieje crítico con olvidos independientes y cobro vertical propio. Usamos los objetos de [objetivo.md](objetivo.md) §64, en particular $\beta=c_s$, $l_1=s-2\epsilon$, $l_2=s-\epsilon$. En coordenadas de la pared al tiempo cero definimos la función de edades
$$
                       G(u)=g_0(0)-g_0(-u),\qquad u\ge0 .
$$
Dada $G$, tomamos una corriente ordinaria de una fila de pendiente $l$, independiente de $G$, iniciada a tiempo cero en el equilibrio de la recta y observada en dirección de su propia evolución. Sean $X_l(u)$ sus incrementos desde cero y $\mathcal P$ únicamente el reloj de su fila, a tiempos positivos. Ponemos
$$
  Q_l(G)=\sup_{u\ge0}\{X_l(u)-G(u)\},\qquad
  T_l(G,\mathcal P)=\mathbb E[Q_l(G)\mid G,\mathcal P].
$$
El supremo incluye cero y los dos lados de los saltos. Las dos predicciones se calculan con el mismo reloj $\mathcal P$, integrado sólo después de restar. Conservamos la ley de $G$ del semieje. No se necesita generar las filas por encima de cero del directo para calcularlo.

Para todo $\delta>0$ fijo se tiene
$$
 \boxed{\displaystyle
   \left|\|\mathcal I_\epsilon\|_2
          -\|\mathcal J_\epsilon\|_2\right|
                              \le C_{K,\delta}\epsilon^{1-\delta},
 \qquad
 \mathcal J_\epsilon=
       (I-\mathbb E[\cdot\mid G])\big(T_{l_2}(G,\mathcal P)
                                          -T_{l_1}(G,\mathcal P)\big).}
 \tag{RelojReflejado}
$$
Así el objetivo equivale a $\mathbb E\mathcal J_\epsilon^2=O_K(\epsilon)$ por (UnaFila). En esta variante la información revelada es exclusivamente el reloj de la corriente **ordinaria**, con el perfil de servicio $G$ dado.

### 8.1. Empates en la fila propia

En la ley de esta pared, con una máscara independiente de pendiente $l=s-\epsilon$ o $s-2\epsilon$, tenemos
$$
       \mathbb P(S\ge0)\le C_K\epsilon^2\log(2/\epsilon).
 \tag{EmpateReflejado}
$$
Esto se obtiene como en [grupos de exclusión](grupos_exclusion.md) §8.1, usando la ganancia determinista de uno al actualizar la máscara en cero. Detallamos una forma de conservar sólo una potencia del logaritmo.

Realizamos la máscara en una losa de duración uno, partiendo de su ley ordinaria independiente y con relojes propios en dirección reflejada. Sea $m\ge1$ la primera fila a la derecha de cero sin marcas en toda la losa. En la palabra de marcas en $0,\ldots,m-1$ agregamos al final una marca en cero, conservando el resto del orden. La evolución de la máscara en las filas no negativas sólo depende de esa palabra y de los relojes de las filas superiores, con independencia de los tiempos individuales de dicha palabra dado su orden. En efecto la fila $m$ permanece fija y las operaciones de las filas mayores no consultan las inferiores. El efecto del agregado es elevar $b_0$ en exactamente uno sin tocar $b_j$ para $j\ge1$. Así cada empate o victoria en el corte original da victoria estricta después del agregado.

La ley de la palabra modificada y de los datos necesarios del exterior tiene densidad acotada por la longitud de la palabra resultante frente a la ley original. Para verlo, a $m$ fijo cada palabra de largo $n$ tiene probabilidad $e^{-m}/n!$ antes de restringirla a contener las letras $1,\ldots,m-1$. Añadir el cero terminal mantiene esa restricción, el dato de que la fila $m$ está vacía y las probabilidades del exterior. El cociente es $n+1$ y hay a lo sumo una preimagen. La longitud original tiene cola exponencial, pues $m$ es geométrica y se suman el conteo Poisson de la fila propia y $m-1$ conteos Poisson condicionados a ser positivos, independientes dado $m$. 
Al truncar la longitud en $C\log(2/\epsilon)$, con $C$ grande, la probabilidad de error cuesta $O_K(\epsilon^2)$. Como $\mathbb P(S>0)\le\mathbb E S^+=O_K(\epsilon^2)$ por (SoloOlvidos), resulta (EmpateReflejado).

### 8.2. Cambiar la fila revelada

En la notación de (EnergiaPorFila) de [grupos de exclusión](grupos_exclusion.md) §14 ponemos
$$
        Z=V_{l_2}-V_{l_1},\quad
        B=P_{l_1}-P_{l_2},\quad
        a_j=(\Pi_j-\Pi_{j-1})Z,\qquad b_j=(\Pi_j-\Pi_{j-1})B.
$$
Por (CruceTemporal) de §64 se tiene $a_0=\mathcal I_\epsilon$. Por (EnergiaPorFila) en $j=0$,
$$
           \|a_0\|_2^2=\|a_1+b_1\|_2^2
                     +\beta^{-1}\|\Pi_0(I_{l_2}-I_{l_1})\|_2^2 .
$$
El último término cuesta $O_K(\epsilon^2\log(2/\epsilon))$ por (EmpateReflejado), Jensen y la cota de los indicadores por uno. Por (SoloOlvidos) y los momentos locales $\|b_1\|_2\le\|B\|_2\le C_{K,\delta}\epsilon^{1-\delta}$. Por lo tanto
$$
        \left|\|a_1\|_2-\|\mathcal I_\epsilon\|_2\right|
                             \le C_{K,\delta}\epsilon^{1-\delta}.
$$
La misma identidad permite interpretar el último término en la expresión de $\|a_0\|_2^2$ como la contribución del tramo posterior al último olvido, pero sólo precisamos la igualdad de normas.

### 8.3. Eliminar el último candidato

Usamos el cruce de §64.2 con la máscara ordinaria construida hacia atrás en los relojes físicos del semieje. Sean $X_l(u)=a_1(-u)-a_1(0)$ y $\mathcal P$ el reloj físico de la fila uno en las edades positivas. Esto realiza la ley indicada al comienzo de §8. En efecto el perfil reflejado terminal y los relojes físicos de filas positivas son independientes de $\mathcal F_0$. Los datos de las filas $>1$ y el perfil terminal son también independientes de $\mathcal F_1$. Así
$$
       \Pi_1 Q_l(G)=T_l(G,\mathcal P),\qquad
       \Pi_0 Q_l(G)=\mathbb E[Q_l(G)\mid G].
$$
Por la misma prueba de cruce, con $M_1=\sup_{j\ge1}(g_j(0)+b_j(0))$,
$$
     g_0(0)+a_1(0)+Q_l(G)=\max\{g_0(0)+a_1(0),M_1\}.
$$
En efecto cada candidato a derecha cruza de cero a uno en el pasado suficientemente lejano y en el argumento inverso, si no hay otra marca de uno, se conserva el premio $a_1(0)$. El candidato que falta para el máximo $M_0$ de §64 es $g_0(0)+a_0(0)$. El error al agregarlo es no negativo y a lo sumo $S^+$. Esta identidad también garantiza la integrabilidad de $Q_l(G)$ en toda norma fija a separación positiva.

El máximo completo con ancla $g_0(0)+a_0(0)$ da $V_l$ al promediar la máscara terminal dado todo el pasado físico. El término $a_1(0)-a_0(0)$ desaparece al tomar la diferencia de las dos proyecciones por independencia. De aquí
$$
       \|a_1-\mathcal J_\epsilon\|_2
                 \le\sum_{l=l_1,l_2}\|(S_l)^+\|_2
                 \le C_{K,\delta}\epsilon^{1-\delta}.
$$
La última desigualdad vuelve a usar (SoloOlvidos), los momentos locales y la interpolación. Sumando la cota de §8.2 se concluye (RelojReflejado). No se ha acotado todavía el costo de revelar el reloj en el supremo ordinario frente a la función de servicio aleatoria común.

### 8.4. Una sola pendiente de la corriente ordinaria

Podemos retirar la resta entre pendientes en (RelojReflejado). Sean
$$
     W_l=T_l(G,\mathcal P)-\mathbb E[Q_l(G)\mid G],\qquad
     \sigma(p)=3-\frac{p+1}{p-1}.
$$
Entonces a $2<p\le3$ la potencia $p$ equivale a la cota localmente uniforme
$$
 \boxed{\displaystyle
  \mathbb E W_{s-\epsilon}^2
  =\mathbb E\operatorname{Var}\!\left(
          \mathbb E\!\left[\sup_{u\ge0}\{X_{s-\epsilon}(u)-G(u)\}
                                  \mid G,\mathcal P\right]\Bigm|G\right)
                 \le C_K\epsilon^{\sigma(p)}.}
 \tag{UnaCorrienteReflejada}
$$
La suficiencia es inmediata por desigualdad triangular, (RelojReflejado) y (UnaFila) de §64. En efecto $\mathcal J_\epsilon=W_{s-\epsilon}-W_{s-2\epsilon}$. Para la necesidad, por las mismas referencias la potencia implica
$$
             \|W_{s-\epsilon}-W_{s-2\epsilon}\|_2
                             \le C_K\epsilon^{\sigma(p)/2}.
$$
Por suma geométrica en $\epsilon/2^j$ basta probar que $W_{s-\epsilon/2^j}$ tiene límite cero. La sucesión converge en segunda norma en el espacio de $(G,\mathcal P)$ por la suma de las diferencias. Para identificar el límite fijamos la pendiente $s$ y volvemos a sortear el reloj $\mathcal P$ sólo en $[0,t]$ con $t$ determinista finito. Mostraremos
$$
   \lim_{l\uparrow s}\mathbb E|W_l(G,\mathcal P)-W_l(G,\mathcal P')|=0.
 \tag{BorrarPrefijo}
$$

Para verificarlo usamos la misma entrada de equilibrio de la corriente ordinaria y realizamos los dos relojes con iguales datos fuera del tramo intervenido. La diferencia en supremos está acotada en módulo por $X_l(t)+X'_l(t)$, pues dentro del tramo los dos incrementos son crecientes y después del tramo los datos de la fila anterior coinciden, de modo que la diferencia en la fila propia sólo puede contraerse. El mayorante tiene segunda norma uniformemente acotada para $t$ fijo. Esto sigue de (TubDos) con (EspP) o directamente de los momentos locales, la compensación de las marcas en el tramo y Cauchy–Schwarz.

Para cada $T>t$ fijo las dos corrientes coinciden a partir de $T$ salvo probabilidad tendiente a cero uniformemente al hacer $T\to\infty$. En efecto si la trayectoria óptima ordinaria de cada versión hacia la fila propia en $T$, arrancando en $t$, no parte de esa misma fila, las alturas terminales son iguales. Todo candidato que viene de una fila anterior es común y la mejor de esas opciones alcanza el máximo en las dos versiones. La excepción se acota por [G] (OriM) con la potencia previa y una desviación de la mitad de $c_l(T-t)$ en ambas marginales. En cada una el perfil a tiempo $t$ tiene su ley de equilibrio y los relojes posteriores son frescos. La igualdad se conserva al seguir usando los mismos relojes.

Por otra parte
$$
                       Q_l(G)\longrightarrow\infty
                              \quad\text{en probabilidad al subir } l\uparrow s .
$$
En efecto por §8.3 y el orden de gradientes de la pared frente a la recta, $Q_l(G)$ domina en ley al contenido de (ColaOrdinaria). En la recta y a pendiente idéntica, el máximo de los puntajes en los sitios positivos es infinito casi seguramente por [energía en una corona](energia_corona.md) §2 y traslación. Al anclar la máscara en uno, cualquier prefijo fijo coincide con el de pendiente $s$ con probabilidad tendiente a uno en el acoplamiento de [A]. Esto da la divergencia por truncamiento.

Hasta el tiempo $T$ fijo los candidatos están acotados por $X_l(T)$, de leyes ajustadas uniformemente al subir $l$. Luego, con probabilidad tendiente a uno al tomar primero $l\uparrow s$ y luego $T\to\infty$, ambas versiones del supremo se calculan desde $T$ y los datos allí coinciden. La integrabilidad uniforme y Jensen prueban (BorrarPrefijo).

El límite de la sucesión en segunda norma coincide así con su versión tras renovar cualquier prefijo entero del reloj. Condicional en $G$ y en el resto del reloj, son dos copias independientes de la misma ley, que por tanto es puntual. El límite resulta medible en $G$ por trivialidad de la sigma álgebra de cola de los tramos independientes del reloj. Además tiene esperanza nula dado $G$ por la definición de $W_l$. Esto prueba que es cero, y la suma geométrica inicial da (UnaCorrienteReflejada) sin pedir uniformidad al identificar el límite.

