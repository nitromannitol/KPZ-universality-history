# 083 · Energía de indicadores, coalescencia y un piso de varianza con exponente $2/5$

15 de diciembre de 2026, versión 2. BD bilateral clásico en $\mathbb Z$, con adhesión lateral y relojes de Poisson de tasa uno independientes entre columnas. Al sonar $i$ se sustituye $h_i$ por $\max(h_i+1,h_{i-1},h_{i+1})$. Los caminos pueden omitir marcas, cada retorno usa el mismo reloj y no se recortan las alturas al evolucionar. Una marca de corte se cuenta en el pasado.

Se desarrolla la adenda «Energía de los indicadores de nivel» de revisiones/077.md, dictamen del 15 de diciembre de 2026 sobre 077_losas.md v1. La cota espacial de 081_separacion.md v1 permite cerrar la recurrencia también en la vertical. La iniciamos sólo con la recta redondeada de edad previa cero, interponiendo una copia fresca de esa misma entrada, para después cubrir edades arbitrarias y el equilibrio. El piso se deduce de 082_hueco.md v1 sin una hipótesis de curvatura.

Insumos adicionales de avances. 001_insercion.md v2 §§1–4, 002_afin.md v2 §§1,3–4, 007_equilibrio.md v2 §§1–3, 010_semilla.md v2 §§1–2, 013_penalizacion.md v2 §1, 016_antepasados.md v1 §§1–4 y 028_variacion.md v2 §§1–3. Se especifican los usos de 077, 081 y 082 en los apartados correspondientes.

## 1. Ley de muestreo y resultados

Sea $K\subset(-r_*,r_*)$ un compacto de pendientes interiores, $r\in K$, con $r_*$ definido al comienzo de 010 y $\ell(t)=\log(2+t)$. Usamos la ley ordinaria de los relojes. En cada una de las tres entradas siguientes, los relojes posteriores al tiempo cero son independientes de la entrada.

* Recta exacta $h_i(0)=-ri$, que para $r=0$ da el plano.
* Recta redondeada $h_i(0)=\lfloor U-ri\rfloor$ con una sola fase $U$ uniforme en $[0,1)$.
* Equilibrio minimizante $\nu^r$ de 007, anclado en cero. Sus gradientes $\eta_i=h_{i-1}-h_i$ son enteros de media $r$.

Fijemos una edad previa $a\ge0$, una duración $s\ge1$, $b=a+s$ y un destino entero $y$. Sea $I_y(a,b)$ el menor antepasado óptimo en el corte $a$ para $y$ en $b$. También se puede tomar el mayor con regla común a todos los destinos. Las constantes son uniformes en $r,a,s,y$. Se obtiene
$$
          \mathbb P\{I_y(a,b)\ne I_{y+1}(a,b)\}
                       \le C_K s^{-2/5}\ell(s)^{3/5}.
 \tag{527}
$$
Para dos entradas de la lista, de edades previas cualesquiera y pendiente común $r$, con gradientes conjuntamente invariantes por traslación e independientes de una losa ulterior de duración $s$ usada por ambas, se tiene en la salida de la losa
$$
       \mathbb E|\eta_y^{(1)}-\eta_y^{(2)}|
                       \le C_K s^{-1/5}\ell(s)^{9/5}.
 \tag{528}
$$
Estos controles son a sitio y edades deterministas. En particular (528) mejora (515) en la construcción del mismo pasado de 081 §6.

Desde la recta exacta, con $W_T(r;y)=h_y(T)+ry$ y a tiempo determinista real $T$ suficientemente grande,
$$
 \begin{aligned}
      \inf_{m\in\mathbb R}\mathbb E|W_T(r;0)-m|
                   &\ge c_K T^{1/5}/\ell(T)^{13/10},\\
        \operatorname{Var} W_T(r;0)
                   &\ge c_K T^{2/5}/\ell(T)^{13/5}.
 \end{aligned}
 \tag{529}
$$
En particular el piso de varianza vale en la vertical para el plano. La mejora sobre (516) de 082 proviene de ampliar la ventana de coalescencia en su estimación (519). El argumento de esa nota sólo necesita una probabilidad de encuentro separada de cero en la ventana.

## 2. Energía de indicadores enteros

Por ahora usamos sólo las entradas enteras. Tomemos por traslación los destinos $0,1$ y sea $G=h_0(b)-h_1(b)$, $Y_d=\mathbf1_{\{G\ge d\}}$ para $d\in\mathbb Z$. Denotemos por $\mathcal G_u$ los relojes de $(u,b]$, revelados en sentido inverso desde $b$, y por $D_{k,u}$ la diferencia por adición de una marca en la columna $k$ a tiempo $u$ sobre el ambiente ordinario. Para $m_0=a+s/2$ pongamos
$$
 q_{k,d}(u)=\mathbb E[D_{k,u}Y_d\mid\mathcal G_u],\qquad
 A=\sum_{d\in\mathbb Z}\mathbb E\operatorname{Var}(Y_d\mid\mathcal G_{m_0}).
$$
Se verifica
$$
 \int_a^{m_0}\mathbb E\sum_{k,d} q_{k,d}(u)^2\,du
       \le A=\tfrac12\mathbb E|G-G'|\le C_K .
 \tag{530}
$$
Aquí $G,G'$ tienen pasados condicionalmente independientes dada la misma losa $(m_0,b]$. La igualdad se sigue de que el número de niveles enteros cruzados entre dos valores enteros es exactamente su distancia. El último control usa las primeras normas uniformes de los gradientes, por 010 §2 para la recta, 007 §3 por límite en equilibrio y el hecho de que el redondeo de una recta cambia cualquier diferencia de dos alturas en a lo sumo uno. En efecto la evolución de la recta redondeada es en cada sitio y edad $\lfloor U+h_i^{\rm recta}\rfloor$, ya que todos los pagos son enteros.


La desigualdad de (530) es la isometría inversa de 077 §1, por nivel, en sólo la primera mitad cronológica de la losa. Para detallarla, en una caja con vecinos exteriores omitidos se restringe la entrada entera efectiva al tiempo $a$, independiente de las marcas de la losa. La esperanza del indicador condicionada en las marcas ya reveladas se obtiene promediando esa entrada y la palabra cronológica del prefijo hasta $u$. Su salto cuando se revela una marca en $k$ es la diferencia entre incluirla y no incluirla con ese mismo prefijo promediado. Es la proyección $q_{k,d}$ de la caja, evaluada sobre el futuro estricto. Entre marcas la serie de Poisson de ese prefijo es diferenciable, pues el indicador es acotado. Como en 001 §3, la isometría en la exploración desde $m_0$ hasta $a$ identifica la integral del cuadrado de las proyecciones con la segunda media de la diferencia entre las dos esperanzas condicionales. Ésta está acotada por la media de la varianza condicional dado el futuro desde $m_0$.

Se pueden tomar las proyecciones respecto de todas las columnas futuras porque las exteriores son independientes de la caja y de la entrada. Por los conos de 001 §1 hay estabilización exacta en cajas crecientes para los dos destinos, también después de una inserción fija. Por acotación de los indicadores hay convergencia en segunda media y lo mismo para sus proyecciones. Se pasa al límite por Fatou a la izquierda y por esa convergencia a la derecha para cada nivel. Se suma por Tonelli. Esta justificación permite átomos en la ley de $G$. Por promedio hay un $u$ determinista en $(a,m_0)$ para el que la energía instantánea es $\le 2A/s$. Fijamos uno de esos cortes, con las versiones de proyecciones dadas por integración del pasado independiente.

## 3. El signo y la ubicación del nivel testigo

Sea $t=b-u\ge s/2$, $H(i,y)=H_{u,b}(i,y)$. A $s$ grande elegimos $0<d_0<d_1<1$ como en 016 §4, con $\max_{r\in K}|r|<R(d_0)$ y $[-d_1,d_1]$ en el interior de $\mathcal I$ de 010. Sea $J=[-\lfloor d_1t\rfloor,\lfloor d_1t\rfloor]\cap\mathbb Z$. Sea $E\in\mathcal G_u$ el evento de acceso desde todos los sitios de $J$ a ambos destinos. Su fallo cuesta $C e^{-c s}$ por los alcances de 001 §1 y una unión finita. Se permite agrandar ligeramente el compacto de direcciones para las filas extremas. Los ganadores de los dos destinos en $u$ están en $J$ salvo otro fallo $\le C e^{-c s}$ por 077 §1 y 016 §4. En detalle, la envolvente (72) de 013 §1 a edad $u$ absorbe el redondeo acotado, y los premios de desplazamiento mayor que $d_0t$ en módulo se separan linealmente de $tv(r)$ comparando en (9) con una pendiente de módulo entre $\max_K|r|$ y $R(d_0)$. El ensayo en dirección $c$ con $R(c)=r$ usa (10) de 002. Los orígenes más allá de $2t$ se excluyen por el alcance. La holgura entre $d_0,d_1$ absorbe el desplazamiento de un sitio del segundo destino. El fallo de localización de los ganadores no se impone al proyectar en $\mathcal G_u$.

En $E$ la lista $L_i=H(i,0)-H(i,1)$, $i\in J$, es entera y no creciente por cruce. Al insertar en $k\in J$ con actividad $f_k=\max(1,\eta_k(u),-\eta_{k+1}(u))$, la pareja terminal nueva es el máximo coordenado de la antigua y la pareja $(h_k(u)+f_k+H(k,y))_{y=0,1}$, por 001 §2. Su diferencia $G^{k,u}$ queda entre $G$ y $L_k$. Por tanto, para cada $d\in\mathbb Z$,
$$
 \begin{cases}
      D_{k,u}Y_d\ge0,& L_k\ge d,\\
      D_{k,u}Y_d\le0,& L_k<d .
 \end{cases}
 \qquad
       |q_{k,d}(u)|=\mathbb E[|D_{k,u}Y_d|\mid\mathcal G_u]
               \quad\text{en }E .
 \tag{531}
$$
Se conoce este signo por el futuro solo. No se afirma que la respuesta de la diferencia $G$ tenga ese mismo signo determinado por el futuro.

Supongamos ahora que los antepasados elegidos en $u$ son $k<l$, ambos en $J$. Las comparaciones entre esos dos orígenes tienen una desigualdad estricta por la elección extrema común. Hay dos casos.

* Con mínimos tenemos $L_k>G\ge L_l$, pues $k$ pierde estrictamente en el destino uno. Insertando en $k$, la lectura cero gana $f_k$, luego $G^{k,u}=\min(G+f_k,L_k)\ge G+1$. El indicador con $d=G+1$ sube en uno.
* Con máximos tenemos $L_k\ge G>L_l$, pues $l$ pierde estrictamente en el destino cero. Insertando en $l$ se obtiene $G^{l,u}=\max(G-f_l,L_l)\le G-1$. El indicador con $d=G$ baja en uno.

En ambos casos $L_k\ge d>L_l$. Para cada nivel $d$ entre $L_{\max J}$ excluido y $L_{\min J}$ incluido hay una única arista $(i_d,i_d+1)$ con $L_{i_d}\ge d>L_{i_d+1}$. Dado un entero $R_0\ge1$, para los mínimos incluimos como candidatos los pares $(i,d)$ con $i\in[i_d-R_0+1,i_d]\cap J$, y para los máximos los de $[i_d+1,i_d+R_0]\cap J$. Denotemos por $\mathcal C$ el conjunto para la regla fijada, vacío fuera de $E$. Se eligió sólo con el futuro. Si $l-k\le R_0$, entonces $i_d\in[k,l-1]$ y el par testigo está en $\mathcal C$.

Por (57) de 010 §2, aplicado a dos orígenes deterministas en el compacto ampliado,
$$
     \mathbb E|\mathcal C|
     \le R_0\,\mathbb E[\mathbf1_E(L_{\min J}-L_{\max J})]\le C R_0 .
 \tag{532}
$$
En $E$ se pueden reemplazar los premios por los de piso cero para usar (57). No se condiciona ese control en el cruce. La distancia entre los antepasados no decrecientes tiene media uno por traslación de la ley de gradientes a la edad $u$ e integrabilidad del alcance. En los saltos mayores que $R_0$ se usa Markov. En el resto, por (531), la probabilidad de un salto localizado y positivo se acota por $\mathbb E\sum_{\mathcal C}|q_{i,d}(u)|$. La selección del nivel a partir de $G$ no sesga esta suma porque se incluyeron todos los niveles y sitios candidatos **antes** de proyectar.

Por consistencia de la elección extrema de 016 §1, coincidir en $u$ implica coincidir en $a$. Cauchy sobre el producto de probabilidad y conteo, (530), (532) y la elección de $u$ dan
$$
 \begin{aligned}
  \mathbb P\{I_0(a,b)\ne I_1(a,b)\}
     &\le C e^{-c s}+1/R_0+C\sqrt{R_0 A/s}\\
     &\le C' e^{-c s}+C'(A/s)^{1/3}.
 \end{aligned}
 \tag{533}
$$
En la segunda línea se elige $R_0=\lceil(s/A)^{1/3}\rceil$ a $s$ grande, o se envía $R_0$ a infinito si $A=0$. Hasta aquí ya se tiene una tasa $C s^{-1/3}$ por la cota cruda de (530).


## 4. Cerrar con una segunda recta redondeada fresca

Fijemos por ahora el dato redondeado de edad previa cero y denotemos por $\lambda_r(t)$ la mayor de las dos probabilidades de cambio entre destinos vecinos, con mínimos o máximos, en duración $t$ para ese dato. Usamos 028 §§1–3 con la segunda entrada igual a la recta redondeada fresca de pendiente $r$, de fase uniforme independiente de los relojes y de la primera entrada. Sea $D$ la diferencia de alturas entre las dos entradas. Si sus gradientes son conjuntamente invariantes por traslación, de igual media $r$, independientes de los relojes posteriores y con cuarta norma finita, para la diferencia de gradientes en la salida de duración $t$ tenemos
$$
 \mathbb E|\eta_0^{(1)}(t)-\eta_0^{(2)}(t)|
   \le C\sum_{l=1,2,4,\ldots}
         \frac{\|D_l-D_0\|_4}{l}
                         \min(1,l\lambda_r(t))^{3/4}.
 \tag{534}
$$
Es (161) con penalización cero. Detallamos la sustitución de su hipótesis sobre la segunda entrada. La variación con $k$ tramos de (159) no crece bajo la evolución común en caja, porque cada diferencia se actualiza a un valor entre las diferencias vecinas incluyéndose a sí misma, y se permiten repeticiones de un mismo sitio en la lista que realiza la variación. Para cualquier segunda entrada, en cada intervalo de destinos que comparten su antepasado mínimo $x$, la diferencia en la salida es un máximo de dos ramas monótonas por cruce con accesos a cada lado de $x$, como en (160). En $[0,N]$ la variación total requiere a lo sumo $3N_{\rm c}+2$ tramos, con $N_{\rm c}$ el número de aristas de cambio de ese antepasado. Su media es a lo sumo $N\lambda_r(t)$ por traslación del dato redondeado en gradientes.

Se agotan a $t$ fijo las cajas $[-N,2N]$ con $N$ diádico, pagando el fallo de conos con error $o(1)$ después de dividir por $N$ gracias a los momentos de los gradientes de entrada y al alcance factorial. Al descomponer los tramos iniciales en diádicos disjuntos se usan a longitud $l$ a lo sumo $C\min(N/l,1+N_{\rm c})$ intervalos, con la malla de $[-N,3N]$. Para la contribución de esa longitud se aplica Hölder a todos los incrementos posibles y a sus indicadores de uso, sin suponerlos independientes. Dividiendo por $N$ queda el sumando de (534) con $\lambda_r(t)+1/N$ en vez de $\lambda_r(t)$. En las aplicaciones $\sum_l\|D_l-D_0\|_4/l$ converge en diádicos, por lo que se toma el límite por dominación. Esto justifica (534) sin suponer estacionariedad temporal de la segunda entrada.

Apliquemos (530) a la recta redondeada de edad previa cero, $b=s$. Para construir $G,G'$ tomamos dos copias independientes de la evolución hasta $s/2$, incluidas sus dos fases independientes, con los mismos relojes en la segunda mitad. Interponemos al tiempo $s/2$ una tercera recta redondeada con fase uniforme fresca e independiente y le damos esa misma segunda mitad de relojes. Los tres perfiles de entrada al intervalo común son conjuntamente invariantes en gradientes y tienen media $r$. La variación de alturas de entrada de cada copia con respecto a la tercera satisface
$$
         \|D_l-D_0\|_4\le C\sqrt l\,\ell(s)^{3/2}
                  \qquad(l\ge1)
$$
por (507) de 081 §1 para la edad $s/2$ y el coste acotado de los dos redondeos. Por la desigualdad triangular y (534) en cada comparación,
$$
      A\le C\ell(s)^{3/2}\sum_{l=1,2,4,\ldots}
           l^{-1/2}\min(1,l\lambda_r(s/2))^{3/4}
       \le C'\ell(s)^{3/2}\sqrt{\lambda_r(s/2)} .
 \tag{535}
$$
Las dos sumas son geométricas, con potencias $l^{1/4}$ hasta el recíproco de la probabilidad y $l^{-1/2}$ después. Si la probabilidad es cero, la suma es cero.

En (533) queda, para $s$ suficientemente grande,
$$
       \lambda_r(s)\le C e^{-c s}
             + C s^{-1/3}\ell(s)^{1/2}\lambda_r(s/2)^{1/6}.
 \tag{536}
$$
El cociente de $\lambda_r(s)$ por $s^{-2/5}\ell(s)^{3/5}$ es a lo sumo una constante más una constante por el mismo cociente a $s/2$ elevado a $1/6$. En efecto $1/3+(2/5)/6=2/5$ y $1/2+(3/5)/6=3/5$. Elegimos una cota $D_*$ que absorba $C+C D_*^{1/6}$ y los tiempos acotados $s\ge1$. La inducción por intervalos diádicos prueba (527) para la recta redondeada de edad previa cero, con ambas elecciones extremas y constantes independientes de $r$.

## 5. Todas las edades y el dato real

En (534) usemos ahora como primera entrada cualquiera de las tres leyes de §1 a una edad arbitraria. Por (506) de 081 §1 y el redondeo, basta usar $\|D_l-D_0\|_4\le C\sqrt l\,\ell(l)^{3/2}$. En el factor de selección sustituimos $\lambda_r(t)$ por el mayorante $\rho(t)=\min(1,C_K t^{-2/5}\ell(t)^{3/5})$ ya probado para la segunda entrada fresca. Para $0<\rho\le1$ se tiene
$$
    \sum_{l=1,2,4,\ldots}
       l^{-1/2}\ell(l)^{3/2}\min(1,l\rho)^{3/4}
             \le C\sqrt{\rho}\,\ell(1/\rho)^{3/2}.
$$
Hasta $1/\rho$ se saca la mayor potencia logarítmica. En la cola, a $j$ escalas diádicas por encima de ese corte, basta pagar un factor $C(1+j)^{3/2}$ con la caída $2^{-j/2}$. Como $\ell(1/\rho(t))\le C_K\ell(t)$, la distancia de los gradientes de salida de las dos evoluciones en los relojes comunes es a lo sumo $C t^{-1/5}\ell(t)^{9/5}$, donde $9/5=3/10+3/2$. Interponiendo esa misma recta en la comparación de dos entradas cualesquiera se obtiene (528).

Volvamos al corte $m_0=a+s/2$ de (530) para cualquiera de las entradas enteras. Los dos perfiles condicionalmente independientes previos a la última mitad se pueden muestrear como copias independientes a edad $a+s/2$ y darles la misma losa final. Por (528),
$$
                A\le C s^{-1/5}\ell(s)^{9/5}.
 \tag{537}
$$
Por (533), $(A/s)^{1/3}\le C s^{-2/5}\ell(s)^{3/5}$. Esto da (527) para las dos entradas enteras a toda edad previa, también en equilibrio.

Para la recta real usamos los mismos relojes en toda la evolución con una fase uniforme independiente. Al corte $a$ tenemos $\bar h_i(a)=\lfloor U+h_i(a)\rfloor$ para la recta redondeada. Cualquier origen óptimo real en ese corte sigue siendo óptimo redondeado para ese mismo destino, porque el premio posterior es entero y el piso es no decreciente. Si para dos destinos vecinos coinciden tanto los antepasados mínimos como los máximos de la evolución redondeada, llamemos $i_-,i_+$ a esos extremos comunes. Las dos diferencias de premios futuros $H_{a,b}(i_\pm,0)-H_{a,b}(i_\pm,1)$ son iguales al gradiente terminal redondeado. Todo origen óptimo real de uno de los dos destinos está en ese intervalo y tiene acceso a ambos. En efecto, si alcanza cero, se cruza su ruta con la de $i_-$ a uno y si alcanza uno se usa la de $i_+$ a cero. Los extremos ya tienen ambos accesos. Por monotonía de la diferencia de premios entre los dos extremos, la diferencia en ese origen también es la misma. Así todos los orígenes óptimos reales de cualquiera de las lecturas ganan en ambas, pues ambas listas de valores difieren en una constante sobre la unión de los ganadores. En particular los dos extremos reales son comunes. Una unión sobre los dos fallos para la recta redondeada demuestra (527) para la recta real, sin una distancia mínima del gradiente a los enteros.


## 6. Ventana de coalescencia y piso de fluctuaciones

En el proceso de pares de 082 §2 sea $\mathcal C_n$ el evento de que los dos premios de origen $-n$ y cero con precio terminal $-ry$ admiten un destino óptimo común. El entrelazamiento con el proceso original y la trasposición conjunta de 082 §2 sólo usaron (485) en la unión sobre $n+1$ aristas de llegada. Al sustituir (527) se obtiene
$$
  \mathbb P(\mathcal C_n)\ge 1-C_K (n+1) T^{-2/5}\ell(T)^{3/5}.
 \tag{538}
$$
Si $r=1$ pertenece al interior, se puede pasar a ese valor desde precios vecinos. A $T,n$ fijos, en los conos finitos la existencia de un maximizador común es una condición cerrada en el precio. La probabilidad en el límite es al menos el límite superior de las probabilidades a precios próximos. Para los momentos también basta el paso por continuidad dominada de 082 §2.

Tomemos $\kappa_K>0$ pequeño. A $T$ grande la probabilidad de (538) es al menos $3/4$ para todo $n\le\kappa_K T^{2/5}/\ell(T)^{3/5}$. Las pruebas de 082 §§3–7 se mantienen en toda esta ventana. En efecto, para $n\ge C_0\ell(T)$ la pérdida por un cambio de tipo anterior a la primera unidad es $o(1)$ por los dos conos de esa unidad. Dado que $n=o(T)$ uniformemente en la ventana, la pérdida por salir del recinto $|k|\le C_1 T$ sigue siendo exponencial y la cantidad esperada de malas marcas sigue acotada por $C T^2 e^{-c l}$ para el corte de antecesores $l=\lceil C_2\ell(T)\rceil$ de 082 §5. Las constantes de compresión y de la ganancia con dos marcas auxiliares a $r\ge0$ no dependen de $n$.

En particular, al recortar el precio como en 082 §7 y sumar desde $\lceil C_0\ell(T)\rceil$ hasta $n-1$, para la primera distancia $M_n$ entre los premios corregidos de los dos orígenes en la regla de pares queda $2(4M_n+1)M_n\ge c n/\ell(T)^2$. Se absorbe el error acotado del entrelazamiento (518) a $n\ge\ell(T)^3$ y se refleja en la regla original para $r<0$. Así
$$
 \mathbb E|W_T(r;-n)-W_T(r;0)|
       \ge c_K\sqrt n/\ell(T),\qquad
   \ell(T)^3\le n\le\kappa_K T^{2/5}/\ell(T)^{3/5}.
 \tag{539}
$$
Para el entero inferior del extremo superior, la desigualdad triangular alrededor de cualquier centro común y la igualdad de las leyes de las dos lecturas dan la primera línea de (529). En efecto $\sqrt n/\ell(T)$ es comparable a $T^{1/5}/\ell(T)^{1+3/10}$. Basta usar el centro de media y Cauchy para la segunda.

También en (487) de 077 §3 (con las hipótesis y el muestreo de ese apartado) puede reemplazarse el término de error de la última línea por $C(1+m)s^{-2/5}\ell(s)^{3/5}$. Allí sólo se sustituye la unión sobre las aristas de la ventana al corte intermedio mediante (527), usando la edad previa $a+s/2$. El resto de los fallos es exponencial y los controles de las dos marginales del núcleo no cambian.

La derivación de (527) usó de 081 los controles espaciales que se obtuvieron allí con la tasa anterior (485), sin recurrir a la nueva ventana. La aplicación de 082 se hace sólo al final de esta prueba y no usa la exclusión de la faceta. En particular (529) se obtiene sin una hipótesis sobre las segundas derivadas de las funciones de forma.
