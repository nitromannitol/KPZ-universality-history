# 022 · Intercambio bilateral de marcas y coste de contactos

14 de diciembre de 2026, versión 1. BD clásico lateral en equilibrio minimizante de pendiente $r$ en un compacto interior, relojes ordinarios de tasa uno. Insumos de esta carpeta en 001 v2 §§1–3, 007 v2 §3, 016 v1 §§1–2 y 018 v1 §3. El método de las capas y de los contactos ponderados proviene de avances/objetivo_2/forma/poisson.md §2, dos_bloques.md §1 y momentos_tiempo.md §§1–3 del programa de densidad fija, copia del 14 de diciembre. En el bilateral la orientación de la transmisión depende de las dos alturas nuevas y la transición lateral cobra cero. Damos la cuenta con ambos cambios.

## 1. Inserción hacia varias lecturas

Fijemos $m$ puntos deterministas $(y_a,t_a)$ en una caja de tiempo y espacio de diámetros a lo sumo $U\ge2$. Escribimos $h_a=h_{y_a}(t_a)$ para las coordenadas del vector terminal $h$, distinguiéndolas por la ausencia de argumento temporal de las alturas de columna $h_i(u)$. Usamos un ancla anterior a todas las operaciones. Para $c_a$ reales con $\sum_a c_a=0$, $|c_a|\le C_0$ y $|b|\le C_0 U$, sea
$$
                    Y=c\cdot h-b .
$$
Las diferencias espaciales y temporales de $h$ tienen normas $q$ acotadas por $C_q U$ para $q<\infty$. Para el espacio basta sumar gradientes de momentos uniformes por (24) en equilibrio. Para el tiempo, en cada unidad se acota el incremento por el número de marcas de la columna por la máxima actividad antes de sus marcas. El número tiene ley de Poisson y el máximo tiene cola exponencial por la adición de un punto y (24). Sumamos las normas por unidades.

Para $p\ge2$ entero fijemos $\phi(x)=x^{p-1}$. Una inserción en $(i,u)$ da el vector $A=h^i-h$ de incrementos en las lecturas. Las coordenadas con $t_a<u$ se toman iguales a cero. Cada componente satisface $0\le A_a\le f_i$ con $f_i=\max(1,\eta_i,-\eta_{i+1})$ en el corte. Para cada lectura $a$ definimos
$$
 \begin{aligned}
 \mathcal P_a(h,A)
    &=\int_0^{A_a}\phi\big(c\cdot(h+(A-w)^+)-b\big)\,dw,\\
 K_a(u)&=\mathbb E\sum_{i\in\mathbb Z}\mathcal P_a(h,h^i-h).
 \end{aligned}
$$
La parte positiva se toma coordenada a coordenada. Es un recorrido por capas del aumento de las alturas, desde los niveles de $w$ grandes a los pequeños. Para la coordenada $a$ se paga sólo durante su propio recorrido.

Si $u_0<u_1\le\min_a t_a$ y $\max_a t_a-u_0\le U$, se tiene
$$
       |K_a(u_1)-K_a(u_0)|\le
        C_p L^3\big(\mathbb E|Y|^{p-2}+L^{p-2}\big),
               \qquad L=\log(2+U).
 \tag{125}
$$
La constante depende también de $m,C_0$ y del compacto de pendientes. El exponente cero da uno. En el borde de una lectura se usa la inserción justo anterior a leerla. Se permite trasladar todas las coordenadas y el ancla. Los valores de $K$ fuera de los tiempos terminales son continuos por estabilización en conos, la continuidad de los tiempos de las marcas y dominación en los momentos locales. En detalle, a horizonte fijo la suma de los incrementos de una lectura sólo recorre sitios de su cono de acceso. Condicionado en los relojes futuros ese conjunto es finito y las amplitudes de prueba tienen sus normas uniformes por independencia. Así para toda lectura y todo corte considerado,
$$
           \left\|\sum_i A_a\right\|_q\le C_q(1+U),
       \qquad \mathbb E\sum_i A_a=j=v(r)\quad(u\le t_a).
 \tag{126}
$$
La última igualdad es la del potencial de equilibrio de 016 §2. Para límites laterales se puede también truncar al cono ampliado una unidad y usar que el supremo de la actividad de una columna en una unidad se acota por uno más los dos gradientes iniciales en módulo y los incrementos de altura de sus vecinos en esa unidad. Estos argumentos dan integrabilidad de las sumas con el peso polinómico que define $K_a$.

## 2. Orientación elegida en una arista

Al pasar el tiempo de la marca de prueba sobre una marca real se intercambian dos operadores. Si las columnas coinciden o están a distancia mayor que uno, éstos conmutan. Para cada arista no orientada de vecinas usamos la adición de un punto para la marca real, **sumando primero los dos papeles posibles de la marca real**. La ley de base es la del ambiente sin ninguna de las dos marcas, y las cuatro configuraciones se evalúan con los mismos demás relojes. Denotemos por $b_i'=h_i(u-)+f_i$ los valores nuevos para marcas simples. Orientemos la arista como $(i,l)$, $|l-i|=1$, con $b_i'\ge b_l'$. Se admite desempate fijo. Con superíndices de inserción en orden cronológico, en cada coordenada del vector de lecturas,
$$
 H=h^{li}=h^i\vee h^l,\qquad
 U'=H-h^i,\quad X=H-h^l,\quad d=h^{il}-H\ge0 .
$$
En efecto en el orden $l,i$ queda en $l$ el valor $b_l'$ y en $i$ el valor $b_i'$. En el orden $i,l$ la única mejora posible es transmitir a $l$ el valor $b_i'$. La evolución posterior preserva máximos coordenada a coordenada. En caso de empate $d=0$.

Para los tiempos sin atravesar lecturas, la variación de $K_a$ se obtiene integrando en tiempo la suma sobre aristas de las esperanzas de
$$
 \begin{aligned}
  &\mathcal P_a(H-U',U'+d)-\mathcal P_a(H-U',U')\\
  &\qquad-\mathcal P_a(H-X,X+d)+\mathcal P_a(H-X,X).
 \end{aligned}
 \tag{127}
$$
En la primera línea la marca real está en $i$, en la segunda en $l$. La orientación aleatoria sólo reorganiza la suma ya tomada bajo la misma ley de base. Para justificar la cuenta en la recta se puede fijar cada columna de prueba. Su efecto al deslizarla es constante por tramos entre sus marcas y las vecinas, pues en cualquier otra marca los operadores conmutan. El coste absoluto integrado en tiempo y sumado es finito antes de usar (125). Se acotan las respuestas de la pareja por $f_i+f_l$, y para que haya contribución hace falta acceso futuro desde al menos una de las dos columnas hacia alguna lectura posterior. En distancia mayor que $4U+4$ de todas esas lecturas el alcance de Poisson da una cola exponencial en la distancia, integrable también con los pesos por Hölder y los momentos anteriores. Dentro hay $O_m(1+U)$ columnas. Esto justifica la adición de un punto y la suma de las diferencias.

Sea $P_i^a$ el premio futuro desde $i$ al destino $a$, con la convención de inaccesibilidad. Para las lecturas posteriores al corte,
$$
 X_a=(b_i'+P_i^a-(h^l)_a)^+,\qquad
 d_a=(b_i'+P_l^a-H_a)^+\le b_i'-b_l'.
$$
Si $U'_a>0$ entonces $H_a=b_l'+P_l^a$ y hay igualdad en la última cota. Por ello en el recorrido de $U'+d$ se recorren primero exactamente las capas de $U'$ y después las de $d$. En efecto por encima del umbral $b_i'-b_l'$ participan sólo las coordenadas con $U'_a>0$, todas con ese mismo desplazamiento. Las dos primeras expresiones de (127) se reducen juntas a $\mathcal P_a(H,d)$. El coste con signo queda
$$
       \mathcal P_a(H-X,X)+\mathcal P_a(H,d)
                              -\mathcal P_a(H-X,X+d).
 \tag{128}
$$
En lecturas anteriores a la arista se anulan las componentes de $U',X,d$, por lo que (127)–(128) siguen valiendo entre instantes de lectura cualesquiera.


## 3. Áreas y saltos

Pongamos $m_i=f_i+f_l$. A igual altura $H_a+z$ de la coordenada que paga, $-X_a<z<d_a$, las otras coordenadas $k$ respecto de $H_k$ en los dos recorridos de (128) son
$$
 \begin{aligned}
 C_k(z)&=\begin{cases}
       \max(-X_k,z),&z<0,\\
       (d_k-d_a+z)^+,&z>0 ,
         \end{cases}\\
 A_k(z)&=\max(-X_k,d_k-d_a+z).
 \end{aligned}
$$
Escribamos
$$
                  I_{ak}=\int_0^{(d_k-d_a)^+}
                                      \min(X_a,X_k+s)\,ds .
$$
Se tiene $\int_{-X_a}^{d_a}|C_k(z)-A_k(z)|\,dz=I_{ak}+I_{ka}$. Si $d_k\ge d_a$, sólo contribuyen los $z<0$ y se integra el indicador de $z+s>-X_k$ para $0<s<d_k-d_a$. Si $d_k<d_a$, al integrar en $0<s<d_a-d_k$ las dos longitudes de los conjuntos $z-s>-X_k$ en $(-X_a,0)$ y $-X_k<z-s<0$ en $(0,d_a)$ suman $\min(X_k,X_a+s)$. Así el módulo de (128) es a lo sumo
$$
             C_p(|Y|+C m_i)^{p-2}
                        \sum_{k\ne a}(I_{ak}+I_{ka}).
 \tag{129}
$$
Se usó que todas las coordenadas de las alturas intermedias están entre sus valores de base y esos valores más $m_i$.

Fijemos el par ordenado de lecturas $a,k$. En cualquier ambiente, para un corte $w$ anterior a ambas lecturas, definamos
$$
 \mathcal M(w)=
  \max\{h_j(w)+P_j^a(w): P_j^a(w)>-\infty,\
                      P_j^k(w)<P_j^a(w)+h_k-h_a\}.
$$
Aquí $h_a,h_k$ son los valores terminales de ese mismo ambiente y el máximo vacío es $-\infty$. Esta cantidad es no decreciente en $w$. En efecto, desde un origen admisible se sigue una continuación óptima hacia $a$. Si se perdiese la desigualdad estricta en el nuevo corte, se usaría la misma porción de camino para alcanzar $k$ y fallaría la desigualdad estricta original. El puntaje a $a$ no disminuye al usar la altura real de la continuación en el nuevo corte.


Supongamos $I_{ak}>0$, con $u$ anterior a ambas lecturas. En particular $X_a>0$ y $d_k>d_a$. En el ambiente con las dos inserciones en orden $i,l$, denotando con primas las lecturas finales, tenemos
$$
                 h'_a=b_i'+P_i^a+d_a,\qquad
                 h'_k=b_i'+P_l^k .
$$
Después de la segunda marca el sitio $i$ cumple la desigualdad estricta, pues $b_i'+P_i^k\le h'_k-d_k<h'_k-d_a$. Da valor $h'_a-d_a$. Justo antes de esa marca, desde $i$ los premios hacia $a,k$ son $P_i^a+d_a$ y $P_l^k$, respectivamente, por la opción de saltar a $l$ sin cobrar. Hay entonces igualdad en la comparación y $i$ no califica. Desde $l$ tampoco se cumple la desigualdad estricta, ya que $b_i'+P_l^a\le h'_a$ y ambos premios desde $l$ ganan uno al retroceder por la marca. Cualquier otro sitio que utilice la segunda marca en una continuación óptima hacia $a$ queda excluido porque llegaría al sitio $l$ que no califica. Sin usarla, su puntaje es a lo sumo el valor de base $h_a$, pues la primera marca sólo cambió $i$ y ya pasó. Por tanto $\mathcal M$ en el ambiente nuevo salta en la segunda marca desde un valor $\le h_a$ hasta uno $\ge h'_a-d_a$.

La diferencia $h'_a-d_a-h_a$ es al menos $X_a$. Si $m_i\le B$ entero, se cruzan al menos $X_a$ niveles enteros en $[h'_a-2B,h'_a]$, pues $X_a,d_a\le B$. Además $I_{ak}\le B X_a$. Estos hechos se refieren a la altura terminal del ambiente con las dos marcas.

## 4. Contar con el mismo peso

Sea $B=\lceil C'_p L\rceil$. En la integral de cada término de (129) restringimos a $m_i\le B$ y a que haya a lo sumo $B$ antecesoras de las tres columnas $i-1,i,i+1$ en $(u-1,u)$ en el sentido de 018 §3. Para la orientación aleatoria se pueden sumar las dos orientaciones posibles. Por las colas exponenciales de (24) y 018, el error integrado es $O_p(1)$, aquí con notación de constante determinista dependiente de $p$. En efecto en la zona de distancia $\le4U+4$ de alguna lectura se usa Cauchy con $I_{ak}\le m_i^2$, los momentos de $Y$ y el volumen $O_m(U^2)$, aumentando $C'_p$. Fuera de esa zona la cola del acceso da directamente un error acotado por el mismo argumento.

Comprimimos las antecesoras en esa unidad hacia su comienzo con factor $1-1/(B+1)$ como en 018 §3. El coste de densidad es $\le e$. No cambian las alturas del corte ni las lecturas posteriores. Agregamos la primera marca en $i$ en un punto uniforme del hueco final, con coste $B+1$ en la integral temporal, y la segunda en $l$ en el corte $u$. La primera conmuta con todas las marcas del hueco. Por tanto justo antes y después de la segunda se tienen exactamente los perfiles utilizados en §3. El peso se puede acotar por
$$
              C_p\big(|Y'|^{p-2}+B^{p-2}\big)
$$
con $Y'$ calculado en el ambiente nuevo, pues todas las lecturas son posteriores al corte y $|Y-Y'|\le C B$.


Aplicamos la fórmula de adición de dos puntos en columnas distintas en sentido inverso, con esta cota y reteniendo que la primera marca ha de ser la última de $i$ anterior a la segunda. Así se suma sobre marcas reales en el mismo ambiente y el mismo $Y'$. Cada segunda marca tiene a lo sumo dos primeras posibles, una por vecino. Los niveles enteros recorridos en saltos distintos de $\mathcal M$ no se repiten, y para el par $a,k$ todos los niveles contados están en el intervalo de longitud $2B$ que termina en la **misma** altura terminal $h'_a$. Tomamos ancla entera, posible por la integralidad del equilibrio. Con $I_{ak}\le B X_a$ obtenemos para el coste truncado integrado y sumado sobre las aristas la cota
$$
          2 C_p e(B+1) B(2B+1)
               \big(\mathbb E|Y|^{p-2}+B^{p-2}\big).
$$
Aquí reaparece la ley ordinaria por la fórmula de adición. Se puede realizar la transformación con una ancla común anterior a $u_0-1$ para todas las marcas probadas. Sumar en los pares finitos prueba (125).

El control es de valor absoluto y conserva la dependencia entre lecturas. Cuando la orientación espacial de la arista se invierte, la posición relativa de los dos destinos respecto del sitio transmisor también cambia. La cuenta no prueba que el término con signo (128) tenga siempre el mismo sentido para pruebas convexas.
