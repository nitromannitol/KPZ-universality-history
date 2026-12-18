# Primer desacuerdo, inserciones y varianza de un intervalo

Esta comprobación identifica los usos de V389 §§79–84, V007 y V376 que pueden aislarse de sus hipótesis originales. Se usa el núcleo de la auditoría hasta N059. En las afirmaciones condicionadas se escribe por separado qué falta. Los parámetros pueden variar en un compacto de precios interiores, ampliado dentro del intervalo cuando se perturba el precio.

## 1. Distancia de primer desacuerdo y Palm de salida

Fijemos $r,r+\delta$ en el compacto, $0<\delta\le1$. Bajo el acoplamiento básico estacionario ordenado de los dos equilibrios sean $J_\delta$ la primera posición de desacuerdo de los gradientes a partir de la fila 1 en el instante ordinario y $\mathcal T_\delta$ la espera hacia el futuro, desde el instante ordinario, de una marca de la fila cero en la que las dos actividades previas discrepan. Las dos marginales respetan (Difusivo). Si $J_\delta>n$, coinciden las dos sumas de $n$ gradientes. Si $\mathcal T_\delta>t$, coinciden los dos incrementos de la corriente. Sus diferencias de medias son $n\delta$ y $t[v(r+\delta)-v(r)]\ge d t\delta$ respectivamente, con $d>0$ por (Inversas) y compacidad del casco convexo. Una de las dos desviaciones absolutas alcanza al menos la mitad de la diferencia. Por Markov a un orden par $\ge 2p$ y cota por uno en la escala corta,
$$
 \begin{split}
 \mathbb P(J_\delta>n)&\le C_p(1+n\delta^2)^{-p},\\
 \mathbb P(\mathcal T_\delta>t)&\le C_p(1+t\delta^2)^{-p},\qquad p>0 .
 \end{split}
 \tag{Primer-desacuerdo}
$$
Esto recupera (Objetivo) de [I] incluso antes de (CU). En particular la cota de cada momento positivo de orden $q$ es $C_q\delta^{-2q}$, tomando $p>q$.

La intensidad $a_\delta$ de marcas con desacuerdo de salida está en $(0,1]$. Por compensación es la probabilidad ordinaria de actividad estrictamente mayor en el precio alto, positiva por la diferencia de medias. No se condiciona por el total transferido. Casi seguramente hay puntos en ambas semirrectas arbitrariamente lejos por la cota de la espera y estacionariedad. Definimos la esperanza Palm de eventos $\mathbb E^*$ por la suma de los observables trasladando sucesivamente cada evento en $[0,1)$ al origen, promediada y dividida por $a_\delta$. Para el tiempo hasta el siguiente evento $G$ en esa ley,
$$
 \mathbb P(\mathcal T_\delta>t)
 =a_\delta\mathbb E^*(G-t)^+,\qquad
 \mathbb E^*G=a_\delta^{-1},\qquad
 \frac{\mathbb E^*G^{q+1}}{(q+1)\mathbb E^*G}=\mathbb E\mathcal T_\delta^q .
 \tag{Brecha}
$$
En efecto asignamos cada instante al evento inmediatamente anterior y pedimos que le resten más de $t$ unidades en el intervalo. El promedio del tiempo así cubierto en $[0,1)$ coincide con el promedio de tiempo así servido por los eventos que empiezan en $[0,1)$. Basta descomponer en los bloques unitarios del otro índice, trasladar por enteros y sumar por Tonelli. Esto prueba la primera igualdad. Se toma $t=0$ y se integra contra $qt^{q-1}$ para las otras dos. Se recuperan las dos estimaciones Palm de V389 §84 sin independencia ni supuesto de renovación.

## 2. Comparador escalar de los límites espaciales

Sea $r_n\to r$ y supongamos que (Perfil) converge en ley a $B_*$ por una subsucesión. Sean $a,b\ge0$, $m=\lfloor an\rfloor$, $l=\lfloor bn\rfloor$ y $t=l/v'(r_n)$. Apliquemos (Poisson-cx) desde cero a $h_0(t)-h_m(0)$ con la ley de precio $r_n$. Al centrar y cambiar de signo, dividir por $\sqrt n$ y usar (Viaje), el miembro mayor en orden convexo difiere en primera norma en $o(1)$ de
$$
              (h_m(0)-h_{-l}(0)+r_n(m+l))/\sqrt n .
$$
Por traslación e interpolación su ley converge a la de $B_*(a+b)$. En el otro miembro la Poisson es independiente del incremento espacial y vale el límite normal centrado. También para $b=0$ se tiene, con $N$ normal estándar independiente,
$$
              B_*(a+b)\ge_{\rm cx} B_*(a)+\sqrt{b\,j/c}\ N.
$$
Pasamos tests convexos Lipschitz por (Difusivo) y la varianza de la Poisson. Por aproximación con tangentes se extiende a convexos integrables. Para incrementos se puede trasladar el origen y cambiar el signo. El resultado no identifica una ley conjunta ni establece independencia de incrementos. El piso de varianza de (Piso) ya vale en la sucesión completa.


## 3. El contacto entero y la geometría de tres destinos

Con las notaciones de N059, $\int D_{ab}\,d\lambda=M_{b-a}-j/2$. En V007 y V376 se modifica directamente el potencial. Con $x=A_{i+1}^a-A_i^a$ e $y=A_{i+1}^b-A_i^b$, aquí $X_a=x^-$, $X_b=y^-$ y $U_a=x^+$, $U_b=y^+$. Si $d_b-d_a<0$, tenemos $X_b=0$ por cruce y $U_b=0$ porque $U_b>0$ saturaría $d_b$ en su máximo. Si $d_b>d_a$, tenemos $U_a=0$ por la misma saturación. Luego para $z\ge0$ en este segundo caso
$$
 -y+(y^+-x^++z)^+-(y^--x^-+z)^+
                      =\min(X_a,X_b+z)
$$
y en el primero la expresión es cero para $z<0$. Esto verifica ambos signos en la resta de potenciales, incluso sin accesos cruzados. La diferencia del potencial entero respecto del continuo es $(A_i^b-A_i^a)^+/2$. Su integral desaparece en el extremo remoto por (Respuesta), y en el terminal da $j/2$ porque cobra sólo la fila $b$. Por tanto coincide con la corrección en (Mitad) y (Masas).

En V116 §2, para $a<b<e$ e $I_{ae}>0$, se tiene $X_a>0$ y $d_e>d_a$. Escribamos $Z_x=h_x^{i+1}$, $W_x=X_x+d_x$ para cada destino $x$. Si un ganador de $Z_b$ parte de $k\le i$, hay accesos de $i$ a $a$ y de $k$ a $b$. Intercambiar da $L_b-Z_b\ge L_a-Z_a=X_a$. Si parte de $k\ge i+1$, intercambiar con el acceso de $i+1$ a $e$ da $R_b-Z_b\ge R_e-Z_e=W_e$. Por consiguiente $X_b\ge X_a$ o $W_b\ge W_e$. Con $p=d_e-d_a>0$, $s=d_b-d_a$, la lista de $ae$ tiene longitud $p$ y la de $be$ longitud $(p-s)^+$.

- Si $X_b\ge X_a$, la lista de $be$ domina el comienzo común en longitud, y la de $ab$ paga $X_a$ durante $s^+$.
- Si $W_b\ge W_e$ tenemos $X_b\ge X_e+p-s$. Para $0\le s\le p$, la de $be$ domina hasta $p-s$ y la de $ab$ domina el tramo restante trasladado a cero. Para $s<0$ basta la de $be$ hasta $p$. Para $s>p$ basta la de $ab$ en $[s-p,s)$.

Los mismos argumentos valen con integrales, y todos los desplazamientos en las sumas son enteros. Se obtiene
$$
 D_{ab}+D_{be}\ge D_{ae},\quad I_{ab}+I_{be}\ge I_{ae},
 \quad I_{ab}+I_{be}-I_{ae}\ge (B_{ab}+B_{be}-B_{ae})/2 .
$$
Cuando $I_{ae}=0$ basta la no negatividad y (Mitad). La última desigualdad no exige un signo de la diferencia de los tres pesos $B$.

## 4. Término mixto exacto, antes de (CU)

Escribamos
$$
 T_i=\eta_i-r,\quad X_n=\sum_{i=1}^n(f_i-j),\quad
 Y_n=\sum_{i=1}^n T_i,\quad V_n=\mathbb E Y_n^2,\quad
 a_l=\mathbb E f_0 T_l,\quad C_n=\sum_{l=1}^n a_l .
$$
La $X_n$ en este apartado es una suma espacial. De (Mixta) y (Masas), con $M=\mathbb E f_0^2$ y $D_n=\int D_{0n}\,d\lambda$,
$$
 C_n=M_n-M/2,\qquad 0\le D_n=M_n-j/2\le C.
$$
En particular todas las sumas parciales $C_n$ están acotadas en módulo. La estacionariedad aplicada a $T_0^2$ da $a_0-a_1=M$. Para $T_0T_l$, $l\ge1$, la misma cuenta da
$$
 0=a_{l+1}-a_l+a_{1-l}-a_{-l}-\mathbf1_{\{l=1\}}M .
$$
El último término es el producto de los saltos simultáneos $-f_0,f_0$ a la marca de cero, y los momentos para compensar existen por (Gradiente). De aquí $a_{-1}=a_2$ y por inducción $a_{-l}=a_{l+1}$. Al agrupar los pares,
$$
 \begin{aligned}
 \mathbb E X_nY_n
 &= n a_0+\sum_{l=1}^{n-1}(n-l)(a_l+a_{l+1})\\
 &= n M+2\sum_{m=1}^n C_m-C_n
 = n j +2\sum_{m=1}^n D_m-C_n .
 \end{aligned}
 \tag{Mixta-entera}
$$
En $n=1$ la penúltima forma da $M+a_1=a_0$, de modo que el borde es indispensable. La simetría y la cota de $C_n$ implican además $\sup_{n,l}|\mathbb E X_n T_l|\le C$. Basta separar los índices a izquierda y derecha de cero.


## 5. Resto en la varianza con exponente característico general

Suponemos en este apartado **dos insumos adicionales** a (Difusivo) y (Mixta-entera). Para cada $\epsilon>0$ y algún $0<\Theta<1/2$,
$$
 \begin{aligned}
 \|X_m\|_2&\le C_\epsilon m^{1/2+\epsilon},\\
 \|Z_i(t)\|_2&\le C(1+t)^\Theta,\qquad
 Z_i(t)=h_i(t)-h_{i-\lfloor ct\rfloor}(0)+r\lfloor ct\rfloor-jt.
 \end{aligned}
 \tag{Transporte-auxiliar}
$$
Indicaremos la verificación de los insumos en las filas que activan esta implicación. Para $1\le t_*\le n$ y $1\le m\le n$ definimos
$$
 R_n(t)=\int_0^t (X_n-cY_n)(u)\,du,\qquad
 G_{n,m}=\frac1m\sum_{q=0}^{m-1}\tau_qY_n,\qquad
 \tau_qY_n=\sum_{i=1}^n T_{i+q}.
$$
Entonces
$$
 \sup_{0\le t\le t_*}\|R_n(t)\|_2\le C n t_*^\Theta,\quad
 \|G_{n,m}\|_2\le C\sqrt n,\quad
 \|\mathcal L G_{n,m}\|_2\le C_\epsilon m^{-1/2+\epsilon}.
$$
En efecto la integral de $X_n$ se sustituye por la suma de corrientes centradas con coste $\sqrt{ntM}$ por las martingalas compensadas sin saltos comunes. Con $a(t)=\lfloor ct\rfloor$ esa suma es
$$
       \sum_{i=1}^n\sum_{d=0}^{a(t)-1}T_{i-d}(0)
        +\sum_{i=1}^n Z_i(t).
$$
En $Y_n(u)$ se tiene la traslación $\tau_{-a(u)}Y_n(0)$ más $Z_0(u)-Z_n(u)$. Integrando con factor $c$, reaparece la suma doble con un resto de una fracción de un bloque, de norma dos $O(\sqrt n)$. Los errores de los $Z$ cuestan $O((n+t_*)t_*^\Theta)$. Las otras dos cotas se siguen de (Difusivo) y $\mathcal L G_{n,m}=m^{-1}\sum_{q=0}^{m-1}(f_q-f_{n+q})$.

Por el producto de $R_n$ continuo de variación finita con $G_{n,m}$ y estacionariedad,
$$
 t_* \mathbb E[(X_n-cY_n)G_{n,m}]
  =\mathbb E[R_n(t_*)G_{n,m}(t_*)]
          -\int_0^{t_*}\mathbb E[R_n(u)\mathcal L G_{n,m}(u)]\,du .
$$
Bastan las cuartas normas locales para compensar a $n$ fijo. Para volver del promedio a $Y_n$, la cota de $\mathbb E X_nT_l$ cuesta $O(q)$ en dos bordes de longitud $q$. El otro término se controla por
$\mathbb E Y_n(\tau_qY_n-Y_n)=-\|\tau_qY_n-Y_n\|_2^2/2=O(q)$
por (Difusivo). Queda el error normalizado
$$
 \frac1n|\mathbb E X_nY_n-cV_n|
 \le C_\epsilon\big(\sqrt n\,t_*^{\Theta-1}
                    +t_*^\Theta m^{-1/2+\epsilon}+m/n\big).
$$
Tomamos $\delta=(1-2\Theta)/(3-\Theta)$, $t_*=n^{5/(2(3-\Theta))}$ y $m=\lceil n^{1-\delta}\rceil$. En efecto el tiempo es a lo sumo $n$. Los tres exponentes con $\epsilon=0$ son $-\delta$. Por tanto
$$
 \frac{c V_n}n
  = j+\frac2n\sum_{m=1}^n D_m
     +O_\epsilon(n^{-\delta+\epsilon})
  =\frac2n\sum_{m=1}^n M_m
     +O_\epsilon(n^{-\delta+\epsilon}).
 \tag{Varianza-auxiliar}
$$
En particular hay equivalencia con la convergencia de la media de masas, y la positividad del límite, si existe, ya valía por (Piso).

Para $\Theta=1/3$ se tiene $\delta=1/8$, $t_*=n^{15/16}$ y $m=\lceil n^{7/8}\rceil$. Como comprobación separada de V007, con insumos más débiles $6/11$ en lugar de $1/2+\epsilon$ y $4/11$ en lugar de $\Theta$ podemos integrar hasta $n$ y tomar $m=\lceil n^{6/7}\rceil$. Sin la simetría en el error de borde basta $n^{6/11}\sqrt m$. Los tres órdenes antes de dividir por $n$ son $n^{15/11-1/2}$, $n^{15/11-30/77}$ y $n^{6/11+3/7}$, a lo sumo $n^{75/77}$. Con la simetría y $m=\lceil n^{15/16}\rceil$ se obtiene el error normalizado $n^{-1/16}$. Las potencias de V007 y V376 son correctas una vez disponibles esos insumos.


## 6. Qué se usa de §§79–84

**§§79, 80 y 83.** Se reconstruyeron la resta de potenciales, el salto en el máximo estricto, la contracción y el cobro en la llegada en M25–M28. En la versión de horizonte finito N043 §4 se verifica el corte en $C\log(2+T)$ y se estima el extremo inicial después de una suma por partes. Para los pares individuales aquí se retira ese extremo a distancia fija por C02, antes de pedir uniformidad a la integral restante. El argumento es distinto del que pide (MomentosCorte) para una lista arbitraria. M03 da la suma de saltos de §83.1, sin la hipótesis de curvatura. No se importa de esa sección la activación de [F] ni se invoca [I] (Vacio) en sentido inverso.

La cota de §80.1 para $X,Y$ de peso triangular se sigue incluso en valor absoluto con $Cn$ para la mixta, por §4 y suma por partes en el peso del primer factor. En efecto cada intervalo de índices del primer factor tiene covarianza acotada con un gradiente individual. El peso se escribe como integral sobre sus superniveles, que son intervalos. La cota $\mathbb E Y^2\le Cn$ se sigue por el mismo argumento de superniveles con (Difusivo) y Minkowski. Las medias sin centrar de $Y$ a dos precios distan $n\delta/2$ para $n$ diádico par. Ya tenemos el resultado de vacío para todo entero en §1. En el cálculo antiguo, $\nu+1/p$ baja de $7/6$ al pasar de dos y a $17/7$ es $203/204$. Partiendo de dos y usando $1/1000$ en el exponente de §80.1 resulta $b_*=(7/6+1/1000)/2=3503/6000$ y $2/b_*-1=8497/3503$, con $b_*+3503/8497+1/1000<1$. Son cálculos correctos. La derivación de potencia de presión a partir del vacío queda sustituida en la ruta del paisaje.

**§81.** M45–M54 contienen la prueba que se necesita en tiempos distintos. En particular la afirmación de §81 para destinos simultáneos, aun concedida, no bastaría en M55. El pago de (Aristas) con $w(z)=\exp[(\log(2+z))^{100}]$ sólo sustituye la cota polinómica dentro de la suma con cola exponencial. Damos a continuación la verificación del exponente polinómico con un insumo posterior explícito. Es una comprobación independiente del uso antes de (CU).

**§§82 y 84.** La restricción de (Contacto) a tiempos iguales y (Mixta) dan (ActividadAcotada). La comparación triangular y §1 dan (PrimeraDiscrepancia) y (ObjetivoCU). El control de Palm y la cuarta norma temporal están cubiertos por §1 y (Difusivo). La cota exponencial espacial y la presión de §84 requieren argumentos adicionales. No se deducen de Markov a órdenes fijos.


## 7. Recuperación independiente de (AristaCercana) con exponente 30000

**Hipótesis extra de este apartado.** Supongamos que $v'$ es localmente Lipschitz y que el máximo libre de $H+r\Delta i$ hacia una fila fija, centrado por $j s$, tiene, para $s\ge1$, norma $p$ a lo sumo $C_p s^{4/11}$ para todo $p$ finito y en todo el compacto ampliado. Indiquemos las modificaciones exactas de N053 y N058. Basta el mismo insumo con $1/3$.

1. En (Consulta) usemos $w(z)=(1+z)^{30000}$ y $\Phi(y)=(1+y)^{30004}$. En lugar de la pérdida exponencial en logaritmos aparece una potencia fija de $2+L$. En efecto $w(z+a(1+y))\le w(z)(1+a)^{30000}(1+y)^{30000}$ y la suma sobre $y$ diádico con el divisor $\Phi$ converge. Las palabras se suman igual, los testigos absorben todo polinomio y el coste con $\ell$ en (Sitio) se vuelve polinómico. De este modo los fallos a toda potencia de un parámetro se transfieren a ese mismo orden arbitrario por (Consulta) si las listas, la duración y el déficit son a lo sumo polinómicos en él. Se conserva también (Intervalo) con la pérdida allí indicada, pues el horizonte de encaje crece como exponencial de un cuadrado de logaritmo y el costo del fallo se puede pedir a toda potencia del logaritmo en el exponente.

2. A duración $s$ polinómica en la tolerancia $h$, creciendo al menos como una potencia positiva de ella, tomemos $\alpha=69/100$. En un corte anterior $v$ unidades, con $s^\alpha\le v\le s$, imponemos al máximo libre centrado de duración $v$ la cota en módulo $s^{0.37}$, al precio $r$ y a los dos precios $r\pm\lambda$ con $\lambda=d_0 s^{\alpha-1}$. El fallo es menor que cualquier potencia inversa por hipótesis y la transferencia. Para un camino cuyo desplazamiento difiere de $cv$ en $x$ en módulo, la cota superior a precio $r$ es
$$
                  s^{0.37}-\lambda x+C s\lambda^2 .
$$
Aquí se usa el precio en el sentido del desvío. Si $x\ge s^\alpha$, el último término es $\le\lambda x/4$ tomando $d_0$ pequeño, y $\lambda x\ge d_0s^{0.38}$. La entrada en el corte difiere de la recta, relativa a la fila central, en a lo sumo $C\sqrt{1+x}\,(\log s)^{C_2}$ por (Intervalo) en las $O(s)$ filas viables por el cono salvo error. Este coste es $o(\lambda x)$ en ese rango. El óptimo de la recta está en $x<s^\alpha$ y allí el coste de entrada es $o(s^{0.37})$. Al compararlo con los óptimos del equilibrio, todos éstos tienen también $x<s^\alpha$ y su premio con el precio y centrado difiere de cero en a lo sumo $3s^{0.37}$ a $s$ grande.


   Se piden los controles en las antigüedades enteras en ese rango, en $s^\alpha$ y en $s$. Para un óptimo hacia el destino cada sufijo es óptimo desde el perfil del corte correspondiente. Por monotonía de la fila entre consultas el radio $3s^\alpha$ basta en toda la losa, incluso antes de la primera antigüedad consultada. El argumento vale también hacia todas las filas necesarias al final de cada mitad.

3. Tomemos en N058 $P=h^{20}$, $W=10P$, $Z=W^4$, $L=Z^{12}$, $a=L^{30}$, $S=2a$ y radios $3s^\alpha$. El control de densidad de (Aumentar) requiere $h^2P^{\alpha-1}=h^{-4.2}$. Las cajas tocadas por la lista tienen ancho $O(L^\alpha)$ y son $O(S/L)$ por las consultas del paso 2 a todas las filas al final de cada tramo de longitud $L$. En (Lejos) el coste del conteo centralizado es
$$
    O\big(Z(\log S)^{B_2}(S^{(\alpha-1)/2}+L^{(\alpha-1)/2})\big)=o(1)
$$
pues $ZL^{(\alpha-1)/2}=Z^{-0.86}$. El cuadrático $O(Z^2 S^{\alpha-1})$ también tiende a cero. En (Cerca) el ancho por época es $O(L^\alpha)\le a^{1/20}$ a $a$ grande. Use en la condición de premio la tolerancia $a^{2/5}$, suficiente por el paso 2. Agregar en esa región una tasa $a^{-11/20}$ cuesta en el segundo momento de la densidad $\exp(O(a^{-1/20}))$ y gana al menos $a^{9/20}/4$ con probabilidad condicional al menos $1/2$ en un camino con ocupación $\ge a/2$ escogido antes de agregar. La hipótesis sobre el máximo libre, con $4/11<2/5<9/20$, y Cauchy–Schwarz sobre la densidad dan un fallo menor que toda potencia inversa. Se usa la inclusión de O38, sin condicionar en la elección del rival.

4. Las restantes comparaciones de máximos y el conteo de (Últimos-niveles) son deterministas. Producen $C S Z^2+C_q h^{-q}A$, con $S Z^2$ de orden $h^{80(12\cdot30+2)}=h^{28960}$. Como $h=r_0\lceil1+z\rceil$, tras dividir por $w(z)$, elegir $q=1$, fijar $r_0$ grande y tomar el supremo se absorbe el último término. Las constantes de los fallos son independientes de $r_0$ al usar $z\le h$.

Esto prueba la implicación condicional de §81 incluso a tiempos terminales distintos. Para M54 no se necesita verificar estas hipótesis adicionales.

