# Anchura de los tiempos de entrada con premio cercano al máximo

**Resultado parcial bajo (CU).** Aplicamos la variación de intensidad de [objetivo.md](objetivo.md) §33 a la entrada temporal de un tándem estacionario. La banda que interesa aquí tiene posición aleatoria. Para sumar sobre sus ubicaciones usaremos tanto la ley de intensidad alta como la de intensidad baja y localizaremos el máximo en la primera o un competidor lejano en la segunda. Obtenemos una ganancia de potencia sin pérdida logarítmica para todos los momentos de orden al menos uno.

## 1. Máximos y estimación

Sea $2<p\le3$ una potencia de presión disponible en una ampliación del compacto interior de pendientes. Usamos la ley ordinaria de una corriente $A$ en la fila cero del equilibrio bilateral en la recta, a pendiente $r$, y los relojes completos de las filas $1,\ldots,m$ independientes de esa entrada, con $m\ge1$. Sean
$$
 c=v'(r),\qquad \xi=\frac{p+1}{2p},\qquad R=m^\xi,\qquad
 \sigma=\frac{1/\xi-1}{2}=\frac{p-1}{2(p+1)} .
$$
Por [G] (Pol) se puede tomar una potencia que da $\sigma>1/6$. Todas las constantes pueden depender de la ampliación y de la estimación de presión disponible. El tiempo de observación en la fila $m$ es cero. Por [A] (Cola) la altura es
$$
 M=\max_{s\in N_1,\ s\le0}\{A(s)+C_m(s)\},\qquad
 C_m(s)=1+H_{s,0}(1,m)
$$
con el anclaje de $A$. Aquí $N_1$ es el reloj de la fila uno, $H$ es el premio de una semilla entre los extremos sin contar la marca inicial y las opciones sin acceso valen $-\infty$.
Es la expansión del tándem según la primera marca de entrada a la fila uno. Para $m$ fijo las opciones tienden a $-\infty$ al ir $s$ a $-\infty$, por la tasa $v>1$ de la entrada y la ley fuerte de los $m$ relojes. En efecto, en cada fila se cobra en un solo intervalo y el máximo error respecto de su longitud es $o(|s|)$ uniformemente en los subintervalos de $[s,0]$.

Sea $U$ el último tiempo ganador, es decir el origen temporal por últimos reinicios, según [reinicio_ancestral.md](reinicio_ancestral.md) §6.1. Para $0\le h\le m^{1/p}$ ponemos
$$
 \mathcal I_h=\{s\in N_1:\ s\le0,\ A(s)+C_m(s)\ge M-h\},
 \qquad W_h=\max_{s\in\mathcal I_h}|s-U|.
$$
Entonces para cada $q\ge1$ fijo
$$
 \boxed{\displaystyle \mathbb E W_h^q\le C_q(1+h)R^{q-\sigma}.}
 \tag{AnchoTiempo}
$$
La misma cota vale para el diámetro de $\mathcal I_h$ con cambio de constante. En particular abarca la separación de dos óptimos empatados y la del último óptimo con el último candidato a costo una unidad. La potencia para la primera media cuando $h=1$ es $\xi(1-\sigma)=(p+3)/(4p)$ en $m$. No se pide que la altura del competidor sea un valor independiente ni se toma $\mathcal I_h$ de un perfil de entrada determinista.

## 2. Localización ordinaria de los candidatos

Escribamos $u_*=-m/c$. Para todo $l$ fijo y $z\ge1$,
$$
 \mathbb P\!\left(\sup_{s\in\mathcal I_h}|s-u_*|\ge zR\right)
                         \le C_l z^{-l}.
 \tag{LocalizarTiempo}
$$
Damos el detalle sobre los candidatos que no alcanzan el máximo. Para un destino fijo tras una losa de longitud $w\ge1$, desde el equilibrio ordinario, [G] (OriM) se extiende a los orígenes con premio a costo $\le C_* w^{1/p}$ del óptimo, para cada $C_*<\infty$ fijo. En efecto, a distancia $\ge b w^\xi$ del centro con $b$ grande y $b w^{\xi-1}$ acotado, el margen en [flujo_insercion.md](flujo_insercion.md) §2.2, prueba de (LejosInsercion), es $\ge c_1 b^2 w^{1/p}$ frente al candidato característico, salvo error $O_l(b^{-l})$ para cualquier $l$. Se comparan las pendientes $r\pm\gamma b w^{\xi-1}$ con $\gamma$ pequeña. El descuento lineal $\gamma b w^{\xi-1}$ por unidad de desvío excede el costo cuadrático de pendiente y el déficit del puente característico en al menos la mitad del descuento total salvo esos errores. La ganancia de altura inicial sobre el perfil de pendiente $r$ en la corona de radio $2^i b w^\xi$ se acota por una cuarta parte del descuento por [F] (EspP) y Markov, sumando las colas, pues tiene normas de orden alto $\le C_l(2^i b)^{2/(p+1)}w^{1/p}$. Esto deja margen para el costo $C_* w^{1/p}$. Si $b w^{\xi-1}$ supera una constante grande, basta el cono.

Para un candidato $s\ge u_*+zR$ cortamos el camino en $-w$ con $w=m/c-zR/2$. Sólo hay algo que probar si $w\ge m/(2c)$. A ese tiempo el camino anterior a su entrada en la fila uno está en una fila $\le0$, de modo que el desplazamiento restante es al menos $m=cw+czR/2$. Se puede completar la parte anterior eligiendo un óptimo desde el perfil en $-w$ hasta la fila cero en $s$. Para $s\le u_*-zR$ usamos $w=m/c+zR/2$; en $-w$ el camino ya está en una fila $\ge1$ y el desplazamiento restante es menor que $m=cw-czR/2$. En este caso podemos mejorar el prefijo hasta $-w$ utilizando la altura ordinaria. En los dos casos el premio obtenido desde la losa queda a costo a lo sumo $h$ del óptimo. El radio normalizado $czR/(2 w^\xi)$ es al menos $c_2 z^{1-\xi}$ y $h\le C_*w^{1/p}$. Aplicando la versión anterior con orden suficientemente alto se deduce (LocalizarTiempo). Para duraciones acotadas se ajusta la constante.

## 3. Estimación en una ventana de posiciones posibles del ganador

Fijamos $R^{1/2}\le d\le m^2$, y suponemos $m$ grande. Usaremos intervalos
$$
 t_i=u_*+i d/64,\qquad I_i=[t_i,t_i+d/64),\qquad
 I_i^+=[t_i-d/8,t_i+d/8].
$$
Sea $H_i$ el evento $U\in I_i$ y $W_h\ge d$. Para $|i|\le m^2$ ponemos
$$
 B_i=1+R/d+d/R+|i|,\qquad \epsilon_0=1/100,\qquad
 L_j=2^{-j}d^{1/\xi}B_i^{-\epsilon_0},\qquad
 b_j=\frac{cd}{64}2^{-j/4}.
$$
El índice $j$ va desde cero hasta el último $J$ con $L_J\ge 2d$. Este rango existe y $2^J\ge c_3 m^{1/10}$, pues $B_i\le C m^2$ y $d^{1/\xi-1}\ge m^{(1-\xi)/2}\ge m^{1/8}$.

### 3.1. Las bandas y los eventos anteriores

En las filas hasta cero se observa el equilibrio con cuatro destinos en la fila cero y tiempos
$$
                  t_i-d/8,\quad t_i,\quad t_i+d/64,\quad t_i+d/8 .
$$
Se elige el predecesor izquierdo en los empates. Sea $E_j$ la prueba de que en los tiempos $t_i-u$ con $L_j\le u\le 2L_j$ los cuatro óptimos están a distancia a lo sumo $b_j$ de sus características. Para el destino en $t_i+x$ la recta tiene posición $-c(u+x)$ en esos tiempos. Usamos la banda
$$
 \mathcal B_j=\{(a,t_i-u):L_j<u<2L_j,\ |a+cu|\le cd/16\}.
$$
Para $m$ grande está en las filas estrictamente negativas, y su volumen $V_j$ es comparable con $d L_j$. En $E_j$ los caminos hacia **todos** los tiempos de $I_i$ están dentro de la banda durante la losa, los que llegan en tiempos fuera de $I_i^+$ quedan fuera. Para los destinos anteriores al comienzo de la losa basta causalidad y para los demás se usa el orden de posiciones al retroceder desde una misma fila con desempate fijo, en el tramo común de tiempos como en [objetivo.md](objetivo.md) §33.2. Los márgenes dados por $b_j$ separan los dos casos. Los relojes de las filas positivas y los premios $C_m$ no se intervienen.

Para todo $l$ fijo grande vale
$$
 \mathbb P(E_j^c)\le C_l B_i^{-l}2^{-lj}.
$$
Además para $j\ge1$ hay un evento $D_j$ hasta $t_i-2L_j$ tal que
$$
 E_{j-1}^c\cap E_j\subset D_j,\qquad
 \mathbb P(D_j)\le C_l B_i^{-l}2^{-lj}.
$$
Es la prueba de (TestigoAnterior) en [objetivo.md](objetivo.md) §33.1. En efecto el radio $b_j$ sobre la anchura natural $L_j^\xi$ es al menos $c_4 B_i^{\epsilon_0\xi}2^{j(\xi-1/4)}$ y se aplica [G] (TubM) con orden suficientemente alto. Para $D_j$ se ensayan en la losa anterior los dos extremos redondeados hacia fuera de cada intervalo permitido a tiempo $t_i-2L_j$, con tolerancia $(b_{j-1}-b_j)/2$. El fallo de alguna prueba es $D_j$. El éxito abarca los sitios intermedios por el orden de las trayectorias y $b_J\to\infty$ permite absorber el redondeo. Se toma $D_0$ igual al espacio entero.

### 3.2. El primer éxito en intensidad variable

En cada $j$ por separado se acopla una familia creciente $\omega_z$ de intensidades $1+z$ dentro de $\mathcal B_j$, para $|z|\le\delta_j=(2\sqrt{V_j})^{-1}$. Los puntos tienen coordenada auxiliar de intensidad y se revelan en orden creciente de esa coordenada como en §33.2 de la nota principal. El exterior, incluidos todos los relojes de las filas positivas y la historia anterior a la losa, es común. Para comparar las alturas entre configuraciones se usa la misma ancla previa y se prescinde del anclaje de la corriente en cero, que sólo aporta una constante común a los candidatos.

Sea $\tau_j$ el primer parámetro para el que ocurre $H_i\cap E_j\cap D_j$ en $\omega_z$, infinito en su ausencia. Con $P_j=\mathbb P(\tau_j<\infty)$ en este acoplamiento afirmamos
$$
 \mathbb P(H_i\cap E_j\cap D_j)
 \le C(1+h) \sqrt{d/L_j}\ P_j .
 \tag{VisitaTiempo}
$$
En efecto, la mezcla uniforme de intensidades domina con constante absoluta a la ley ordinaria. Basta conservar las intensidades con $z$ del mismo signo que $N(\mathcal B_j)-V_j$ en la densidad $\exp(-z V_j)(1+z)^{N(\mathcal B_j)}$, que entonces es al menos $\exp(V_j(\log(1+z)-z))\ge e^{-C}$. A exteriores fijos, $\tau_j$ es tiempo de parada de un proceso con cantidad finita de saltos en la banda. La versión continua a derecha alcanza el primer éxito cuando éste existe.

En ese éxito fijamos un ganador $U$ y su camino del equilibrio hacia la fila cero en $U$. El premio de su candidato aumenta al menos por cada punto nuevo que se agrega sobre el sitio que ocupa en la banda. A desfase de intensidad $w$ ese conteo tiene distribución $\operatorname{Pois}(w L_j)$ dados los datos hasta $\tau_j$, por incrementos independientes tras la parada. En cualquier nuevo éxito a $\tau_j+w\le\delta_j$ existe un candidato en un tiempo exterior a $I_i^+$ con premio a costo $\le h$ del nuevo máximo. Su valor es idéntico al que tenía en el primer éxito. En efecto su trayectoria en la configuración **mayor** no utiliza ninguna marca de la banda, y la eliminación de marcas no puede aumentar la altura. Su premio anterior era a lo sumo el máximo en el primer éxito. Por tanto el nuevo máximo aumentó a lo sumo $h$.

La longitud esperada de los éxitos, dado el proceso hasta un primer éxito finito, está acotada por
$$
 \int_0^\infty\mathbb P(\operatorname{Pois}(wL_j)\le h)\,dw
       =\frac{1+\lfloor h\rfloor}{L_j}.
$$
Dividiendo por $2\delta_j$, multiplicando por $P_j$ y usando la dominación anterior se prueba (VisitaTiempo). La medición en la fila cero sólo necesita las trayectorias del equilibrio en las filas no positivas. Para el máximo en el tándem se usan tiempos de paso en $N_1$ y el evento es medible. La intervención de una banda acotada no afecta la finitud de los conjuntos de candidatos a costo acotado.

### 3.3. Cobrar la probabilidad del primer éxito

Para $j\ge1$ usamos $P_j\le\mathbb P(D_j)$ porque la prueba es exterior, de modo que tras sumar (VisitaTiempo) para esos índices el costo es $\le C_l(1+h)d^{-\sigma} B_i^{-l}$ para todo $l$ fijo. La excepción $E_J^c$ cuesta menos que toda potencia inversa de $m$. Si ocurre $H_i$ y $E_J$, hay un primer nivel con $E_j$ y entonces ocurre $D_j$. Sólo resta estimar $P_0$. En lo que sigue $\omega_\pm=\omega_{\pm\delta_0}$ en la banda de índice cero.

* Si hubo algún éxito y $E_0$ se verifica además en $\omega_+$, un ganador en la configuración de intensidad máxima queda en $I_i^+$ y su **último** ganador queda allí también. En efecto todos los candidatos exteriores conservan su valor al pasar del éxito a $\omega_+$, por el camino de la configuración mayor. El ganador elegido en el éxito no baja, y ningún candidato exterior a su derecha lo igualaba. Si lo supera un candidato nuevo, debe estar dentro de $I_i^+$.

* Si hubo algún éxito con $|U-u_*|\le d/2$, el competidor separado por $d$ en ese éxito sigue a costo $\le h$ en $\omega_-$. Su tiempo dista al menos $d/2$ de $u_*$. En efecto está fuera de $I_i^+$ y por $E_0$ en el propio éxito se preserva su valor al reducir la intensidad, mientras el máximo no puede crecer.

Las dos densidades de los extremos respecto de la ley ordinaria tienen normas acotadas de todo orden fijo por la transformada de Poisson, pues en cada momento el término lineal en $z$ se cancela y $V_0 z^2=1/4$. Ponemos $\theta=7/8$ y $p_i=\mathbb P(U\in I_i^+)$ en la ley ordinaria. La primera observación y Hölder dan
$$
 P_0\le C p_i^\theta+C_l B_i^{-l}.
 \tag{IntensidadAlta}
$$
Si $d>R$ usaremos la siguiente mejora,
$$
 P_0\le C_l\left((1+|i|)d/R\right)^{-l}+C_l B_i^{-l}.
 \tag{IntensidadBaja}
$$
Para $|i|\ge 24$, (IntensidadAlta) basta pues $I_i^+$ está a distancia $\ge c_5 |i|d$ de $u_*$ y se usa (LocalizarTiempo). En los demás índices $I_i\subset[u_*-d/2,u_*+d/2]$. Usamos entonces la segunda observación con (LocalizarTiempo) en $\omega_-$ a través de Hölder, aumentando el orden. Esta es la utilidad de disponer de una banda que permite proteger los tiempos exteriores por ambos lados.

## 4. Suma e integración

En el rango $R^{1/2}\le d\le m^2$ concluimos
$$
 \mathbb P(W_h\ge d)\le C_l(1+h)d^{-\sigma}
 \begin{cases}
     (R/d)^{1/4},&d\le R,\\
     (d/R)^{-l},&d>R .
 \end{cases}
 \tag{ColaAnchoTiempo}
$$
En efecto, en (VisitaTiempo) a $j=0$ se paga $\sqrt{d/L_0}=d^{-\sigma} B_i^{\epsilon_0/2}$. Los costos de la forma $C_l B_i^{-l}$ con exponentes arbitrariamente grandes son sumables en $i$, conservando potencias arbitrarias de $(d/R)^{-1}$ si $d>R$. Lo mismo vale en ese rango para el primer costo de (IntensidadBaja). Los errores menores que toda potencia inversa de $m$ se absorben pues se han usado a lo sumo $2m^2+1$ índices, y la probabilidad de que $|i|>m^2$ para el intervalo que contiene $U$ es menor que toda potencia inversa de $m$ por (LocalizarTiempo).

Para $D=R/d\ge1$, en (IntensidadAlta) agrupamos $|i|\le 32D$ primero y luego $2^a 32D<|i|\le 2^{a+1}32D$, $a\ge0$. Por la multiplicidad acotada de los $I_i^+$ y (LocalizarTiempo), la suma de $p_i$ en la primera clase es $O(1)$ y en las demás es $O_l(2^{-al})$. Por Hölder sobre la cantidad de índices por clase,
$$
 \sum_{|i|\le m^2} B_i^{\epsilon_0/2}p_i^\theta
          \le C D^{1-\theta+\epsilon_0/2}\le C D^{1/4}.
$$
Esto demuestra (ColaAnchoTiempo).

Finalmente integramos la cola contra $q d^{q-1}$, tomando $l$ grande. Hasta $R^{1/2}$ el costo crudo $R^{q/2}$ es suficiente. En $[R^{1/2},R]$ vale $q>\sigma+1/4$ y a partir de $R$ se utiliza la segunda rama hasta $m^2$. Para $d>m^2$ basta (LocalizarTiempo) a radio $d/2$ y orden alto. Esto prueba (AnchoTiempo), con $m$ acotado incluido por ajuste de constantes.


La misma demostración permite retener para cualquier $a\ge0$ fijo la estimación
$$
 \mathbb E\left[W_h^q(1+|U-u_*|/R)^a\right]
                      \le C_{q,a}(1+h)R^{q-\sigma}.
 \tag{AnchoConCentro}
$$
En efecto en la suma para cada $d$ se multiplica el costo de cada $I_i$ por $C_a(1+|i|d/R+d/R)^a$. Los errores de potencias arbitrarias lo admiten pues el factor es $\le C_a B_i^{2a}$. Para $d>R$ se aumenta el exponente de (IntensidadBaja). Para $d\le R$ en la primera clase el factor es acotado y en la corona de índice $j$ crece a lo sumo como $C_a 2^{ja}$, absorbible por el aumento del orden en (LocalizarTiempo). Los índices omitidos y los tramos inicial y final de la integral se tratan con (LocalizarTiempo) y Hölder. No se aplica Hölder a la cota final (AnchoTiempo), lo que perdería parte de la potencia.

## 5. Respuesta exacta de un corte a una unidad de entrada

Usamos las llegadas $X_m(x;A)$ de [resolvente_entrada.md](resolvente_entrada.md) §4 para explicitar la entrada y el corte inicial $x$. Para $s$ real sea
$$
                   A^s(u)=A(u)+\mathbf1_{\{u\ge s\}} .
$$
Se usa la misma familia de relojes en ambos tándems. La entrada alterada permite la fórmula bilateral porque su diferencia con la ordinaria es acotada. Ponemos $V=\max\mathcal I_1$, $D=V-U\ge0$. El perfil alterado no tiene por qué ser de equilibrio. En la ley ordinaria original, para $s,x$ deterministas se cumple
$$
 \boxed{\displaystyle
 \mathbb E\big[X_m(x;A)-X_m(x;A^s)\big]
                         =\mathbb E(D-|s-x|)^+.}
 \tag{RespuestaTiempo}
$$
Para todo $q\ge1$ fijo,
$$
 \begin{aligned}
 \sup_{s,x}\mathbb E|X_m(x;A)-X_m(x;A^s)|^q
      &\le C_q R^{q-\sigma},\\
 \int_{\mathbb R}\mathbb E|X_m(x;A)-X_m(x;A^s)|^q\,ds
      &\le C_q R^{q+1-\sigma}.
 \end{aligned}
 \tag{MomentosRespuesta}
$$
A $q=1$ la integral es exactamente $\mathbb E D^2$. Por Jensen se conservan los mayorantes para las diferencias de las llegadas medias dadas $A$.

**Prueba.** Para un destino en tiempo $y$ escribamos $U_y,V_y$ para las mismas elecciones entre tiempos de entrada que en cero. El último ganador en la entrada alterada es $V_y$ si $U_y<s\le V_y$, y es $U_y$ en el resto. En efecto si el ganador ya cobra la unidad no se lo puede superar ni empatar más tarde. Si no la cobra, la integralidad del premio hace que sólo los candidatos a una unidad puedan empatar, y se elige el último. Por inversión de los mapas de corte, las dos llegadas difieren en la longitud de los tiempos de destino para los que el origen pasa desde un tiempo $\le x$ a otro $>x$. En fórmulas, salvo extremos nulos,
$$
 X_m(x;A)-X_m(x;A^s)
   =\int_{\mathbb R}
    \mathbf1_{\{U_y<s\le V_y,\ U_y\le x<V_y\}}\,dy .
$$
El conjunto integrado es un intervalo por la monotonía de los orígenes en cada versión. La afirmación se necesita para $s$ fijo y para casi todo $s$ respecto de Lebesgue, sin coincidencia con marcas del primer reloj. En la esperanza de la integral se sustituye $(U_y,V_y)$ por $(y+U,y+V)$ por estacionariedad. La longitud en $y$ de la intersección que queda es $(D-|s-x|)^+$, que da (RespuestaTiempo).

Para elevar la longitud de un intervalo a la potencia $q$ basta integrarlo con peso $q2^{q-1}|y-(x+m/c)|^{q-1}$. En efecto a longitud dada la menor integral se obtiene centrando el intervalo en $x+m/c$. Tras la misma sustitución anterior, en la intersección se cumple
$$
       |y-(x+m/c)|\le |U-u_*|+D .
$$
Esto da como mayorante de la primera esperanza en (MomentosRespuesta)
$$
 C_q\,\mathbb E[(D-|s-x|)^+(|U-u_*|+D)^{q-1}] .
$$
Se usa $(D-|s-x|)^+\le D$ o bien la integral $D^2$ en $s$, y (AnchoConCentro) concluye ambas afirmaciones.

**Alcance.** (RespuestaTiempo) trata la perturbación de una unidad en la altura de la entrada. La densidad de [resolvente_entrada.md](resolvente_entrada.md) §1 mide la respuesta a desplazar el **tiempo del corte** sin alterar la entrada. La primera está determinada por la separación de dos candidatos en los mismos relojes futuros. La segunda, al tomar su cuadrado, requiere comparar dos futuros independientes con una entrada común. No se ha deducido una cota de ese cuadrado a partir de (AnchoTiempo).

