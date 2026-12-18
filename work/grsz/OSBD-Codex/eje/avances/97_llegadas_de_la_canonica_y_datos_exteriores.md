# Llegadas de la canónica y datos exteriores en una transición rápida

**13 de diciembre de 2026.** Describimos la ley de los dos lados de un salto de tamaño dos de la cadena libre que retrasa los cruces. El error se mide en la esperanza de la suma sobre tales saltos. Se usan [69, (4)], [91]–[92] y el cálculo local [96]. La regla de lectura procede de [05, §§1–2] y se justifica a continuación.

## 1. La cadena y la medida de las llegadas

Sea $L$ el libre de $m$ filas de relojes independientes de Poisson de tasa uno y duración $T=m\ell$. En un corte $t$ que divide las marcas en pasado y futuro, sean $X_a$ el libre en las primeras $a$ filas pasadas e $Y_a$ el de las filas futuras de $a$ a $m$. Ponemos $X_0=0$. La etiqueta canónica es el menor índice donde $X_a+Y_a$ es máximo, cambiándolo a cero si su altura pasada es cero. Al cortar junto a una marca especificamos a qué lado pertenece. Todas las sumas son realizables y su máximo es $L$.

Consideremos una marca de fila $r$ y usemos $X,Y$ excluyéndola de ambas partes. Sean $M_a=X_a+Y_a$, $M=\max_a M_a$, $z=X_r+1+Y_r$ y sea $d$ el primer índice $a\ge1$ con $X_a=X_r$. El libre con la marca es $\max(M,z)$. Justo después de la marca, los candidatos al menor índice se obtienen del primero que da $M$ si $M\ge z$ y de $r$ si $z\ge M$. Justo antes se cambia este último candidato por $d$ si $z\ge M$. En efecto para usar la marca se debe poder acceder a $r$ con altura $X_r$, y desde la marca se puede recoger $Y_r$. El primer índice que da $M$ no pertenece a $(d,r]$ si $d<r$, por monotonía de $Y$. Así, si después el menor índice es $r$, se recoge la marca y el anterior es $d$ con la convención de cero. En los demás casos no se recoge y la etiqueta se conserva. En particular la altura pasada en la etiqueta aumenta en uno en cada marca recogida, y se conserva en las demás. De cero al inicio llega a $L$ al final y las etiquetas de las marcas recogidas son no decrecientes. Esto construye una cadena óptima $\pi$ aun en presencia de empates.
Para $1\le i\le m$, a tiempo determinista $t$, definamos el evento
$$
 \begin{split}
   E_i&=\{X_i>X_{i-1},\quad M_a\le M_i\ (a<i),\quad
                                  M_a\le M_i+1\ (a>i)\},\\
   W_{i,h}&=\{X_{i+h}=X_i,\quad Y_{i+h}=Y_i\}
                       \qquad(0\le h\le m-i).
 \end{split}                                                     \tag{1}
$$
La inserción de una marca en $i+h$ produce una marca recogida con etiqueta anterior $i$ si y sólo si se cumple $E_i\cap W_{i,h}$. En efecto se necesita que $i$ sea el inicio de la meseta pasada y que $z$ gane estrictamente a todo $M_a$ para $a<i+h$. Para $h>0$, ensayar $a=i$ fuerza $Y_{i+h}=Y_i$ por integralidad. Luego basta (1) también para los índices intermedios, y el caso $h=0$ es directo.

Escribamos $\langle F\rangle_h$ para
$$
       \int_0^T\sum_{i=1}^{m-h}
                  \mathbb E[{\bf1}_{E_i\cap W_{i,h}} F(i,t)]\,dt. \tag{2}
$$
Para un test sobre la caja con la marca, $F(i,t)$ se evalúa **tras** insertar la marca, manteniendo $X,Y$ para las dos partes sin ella. (2) es la esperanza de la suma del test en $\pi$ sobre las llegadas de desplazamiento $h$ con predecesor positivo. Es la fórmula de Mecke, inmediata al condicionar en el número de puntos en la fila, distinguir uno en su lista uniforme y cancelar el factor de la elección con el factorial de la masa de Poisson. Por [92, (1)], $\langle 1\rangle_2\le C_\nu(m/\ell+\ell^{-1/2})$ pues cada llegada tal omite una fila distinta.

## 2. Dominio y test local

En lo que sigue fijamos
$$
  \ell^{3/2}\le m\le\ell^2,\quad D=\sqrt\ell,\quad
    q=m/\ell,\quad R=\ell^{1/10},\quad \Lambda=\log(2+\ell),
             \quad k=\lceil\Lambda^2\rceil,\quad B=\ell^{3/100}.
$$
Se entenderá siempre en (2) que $m$ es entero. En $h=2$ ponemos $j=i+2$ y restringimos por ahora las sumas e integrales a
$$
 \mathcal A=\{(i,t): 2\le i,\ j\le m-1,\ 
                T\ell^{-1/50}\le t\le T(1-\ell^{-1/50})\}.
$$
Se puede restringir más $\mathcal A$ a cualquier subconjunto determinista medible. Usaremos el subíndice $2,\mathcal A$ para (2) en esa región.
En la terna de $i$ a $j$ desde $t$ hacia el pasado, en una ventana de duración $R$, tomemos $P,N,Q$ en orden $i,i+1,j$. Hacia el futuro usamos $j,i+1,i$. Las dos lecturas excluyen la marca insertada. Con las variables de [96, §§1–3] denotemos por
$$
                 c=\max(0,\min(k,m_R^-,1+m_R^+))
$$
el costo truncado. Se aplica el piso cero también en las llegadas malas, donde las dos lecturas aisladas podrían tener mínimos negativos. En la ley armónica y en las llegadas buenas el piso no cambia el valor. Se usará ese test en cada llegada efectiva quitando su propia marca para hacer las dos lecturas. Afirmamos
$$
   \left|\langle c\rangle_{2,\mathcal A}
                    -\kappa\langle1\rangle_{2,\mathcal A}\right|
                           \le C q\ell^{-1/100}.                  \tag{3}
$$
Habrá además una clase de llegadas buenas, con masa de las restantes en $\mathcal A$ a lo sumo $C q\ell^{-1/100}$. En la caja con la marca, para cada llegada buena se cumplen las siguientes condiciones.

* La canónica está en $i$ desde $t-3R$ hasta justo antes de $t$, y en $j$ desde $t$ hasta $t+3R$. Recoge alguna marca de $i$ en $[t-3R,t-R)$ y de $j$ en $(t+R,t+3R]$.
* En $[t-R,t+R]$, entre las filas $i$ y $j$, el costo de exigir una marca en $i+1$ respecto del libre local es exactamente $c$. La canónica alcanza el libre local.
* Toda cadena de la caja de déficit respecto de $L$ a lo sumo $B$ pasa por $i$ a tiempo $t-R$ y por $j$ a tiempo $t+R$. Se permite cualquier etiqueta de corte compatible, es decir con las filas anteriores menores o iguales y las posteriores mayores o iguales.

Cada afirmación es sobre la trayectoria y los relojes de una caja determinista. No se afirma que la ley en una llegada escogida a posteriori sea la ley armónica.

## 3. Márgenes en los dos tableaux

Para un $t$ fijo en el rango indicado apliquemos [69, §2] al pasado y al futuro en orden reflejado, respectivamente, con $m$ letras en ambos. Sean $X^{[2]}_a,Y^{[2]}_a$ las segundas longitudes en los niveles correspondientes a $X_a,Y_a$ (cero si faltan). Salvo un conjunto de masa $\le C q\ell^{-1/4}$ bajo (2) con $h=2$ en $\mathcal A$, son mayores que $1000R$ todos los números
$$
 \begin{gathered}
 M_i-\max_{a<i}M_a,\qquad M_i-\max_{a>j}M_a,\qquad
       X_{j+1}-X_j,\quad Y_{i-1}-Y_i,\\
              X_i-X^{[2]}_{j+1},\qquad Y_j-Y^{[2]}_{i-1}.
 \end{gathered}                                                   \tag{4}
$$
En el suceso sumado son inicialmente $\ge-1$ por (1) y los entrelazamientos. Los dos primeros también dan márgenes en $X_i-X_{i-1}$ e $Y_j-Y_{j+1}$, respectivamente.
En cada tableau de duración $u$ el primer valor terminal con escalera $z$ satisface $z\le u+\Lambda^2(\sqrt{mu}+m)$ salvo fallo de potencia arbitraria por [91, (2)]. Se descarta ese fallo antes de sumar en índices e integrar, a costo despreciable pues $mT$ es polinómico. Para cada $i$ que verifica (1) con $h=2$ y tenga el margen ensayado $\le1000R$ hacemos un cambio con parámetro entero $1\le e\le\lfloor\ell^{47/100}\rfloor$.

* Para el primer o quinto margen se aumenta en $e$ la primera longitud $X_a$ en todos los $a\ge i$. Para el segundo o sexto se aumenta $Y_a$ en todos los $a\le j$.
* Para el tercero se aumenta $X_a$ en $a\ge j+1$ e $Y_a$ en $a\le j$, ambos en $e$. Para el cuarto se aumenta $Y_a$ en $a\le i-1$ y $X_a$ en $a\ge i$.

Se mantienen los entrelazamientos, $E_i$ y $W_{i,2}$. En el segundo caso de la lista todas las sumas aumentan por igual. El margen ensayado crece exactamente en $e$. Por [69, (4)] la masa de la imagen es al menos una constante por la de partida ya que
$$
                 e(\Lambda^2(\sqrt{mu}+m)+e)/u=o(1)
$$
para cada lado y el Vandermonde aumenta. En la imagen se mantiene como dato el índice $i$ de la suma. El intervalo de márgenes iniciales de longitud $1000R+1$ da a lo sumo $C R$ preimágenes contando el parámetro. Por (2), la cota para la masa total se obtiene multiplicando $\langle1\rangle_{2,\mathcal A}\le C q$ por $C R\ell^{-47/100}$ y agregando las excepciones. Esto prueba (4).

## 4. Borrar dos intervalos

Usaremos simultáneamente en $a=1,\ldots,m$ que los incrementos de los libres de prefijos y de sufijos en el sentido creciente, entre $t-3R$ y $t+3R$, excluida la marca, son a lo sumo $20R$ salvo fallo de potencia arbitraria. Lo justificamos para los prefijos, aplicando a los sufijos la inversión de tiempo y filas. En el mayorante estacionario de [91, §1] tomemos $\lambda=2$. A tiempo $v=t-3R$ el valor estacionario en cualquier $a$ es al menos la entrada $F_0(v)$ de media $2v$. Todo competidor que parte de un valor inicial en las filas tiene peso $\le\sum_{l\le m}Q_l+L_m(v)$, de orden a lo sumo $v+o(v)$ con el fallo admitido por [91, (2)], la cola de las geométricas y $v\gg m$. Luego simultáneamente existe una trayectoria estacionaria óptima que entra por la fuente en cada uno de esos extremos.

La trayectoria de la fuente a $(v,a)$ se cruza con una trayectoria libre desde el origen a $(v',a)$ para $v'=t+3R$. En efecto la primera empieza por entrar en la primera fila más tarde y acaba antes. En una fila, los dos intervalos cerrados de las particiones de tiempo tienen un punto en común, pues los tiempos de corte pasan de uno a otro orden. Intercambiando las colas obtenemos
$$
               L_a(v')-L_a(v)\le F_a(v')-F_a(v).
$$
En esta operación se pueden usar cortes sin marcas interiores de frontera salvo en la salida de la fuente, tomando ambos límites en una marca para asignarla exactamente una vez por recorrido que la recoge. Más explícitamente se puede dividir el tiempo en las posiciones antes y después de las marcas de la palabra superpuesta, incluyendo las de la fuente, con aristas de peso uno en su fila y cero en las demás. Los cambios de fila tienen peso cero. Los caminos en esa rejilla se encuentran en un vértice y el intercambio conserva el peso total. El lado derecho es Poisson de media $12R$ por [91, §1]. Chernoff y unión dan el resultado.
Sea $\mathcal R$ este evento de incrementos. Podemos incluir en él que cada reloj tenga marcas en todo intervalo de longitud $C_0\Lambda$, y a lo sumo $C_1\Lambda$ en cualquier intervalo de esa longitud, con fallo $O_A(\ell^{-A})$ para $A$ arbitrario fijado de antemano. Consideraremos como evento aparte $\mathcal C$ que cada reloj de la terna en cada mitad de duración $R$ tenga a lo sumo $2R$ marcas, con fallo exponencial en $R$.

Ponemos $X^0_a$ para las primeras longitudes justo antes de $t-R$ e $Y^0_a$ para las del futuro después de $t+R$. La segunda longitud de cada restricción exterior se indica con el mismo superíndice $0$. En cada tableau fijamos todas las longitudes salvo
$$
             X^0_{i+1},X^0_j \quad\text{e}\quad
             Y^0_{j-1},Y^0_i
$$
respectivamente. Se requiere que los datos fijados sean de alguna configuración admisible. Con $x=X^0_i$, $y=Y^0_j$, impongamos a esos datos el evento $\mathcal D_i$ siguiente,
$$
 \begin{gathered}
    x+y-\max_{a\notin[i,j]}(X^0_a+Y^0_a)>500R,\qquad
    X^0_{j+1}-x>500R,\quad Y^0_{i-1}-y>500R,\\
            x\ge X^{0,[2]}_{j+1},\qquad y\ge Y^{0,[2]}_{i-1}.
 \end{gathered}                                                   \tag{5}
$$
En el evento sumado en (2) con (4) y $\mathcal R$ se cumple (5), pues las segundas longitudes sólo pueden crecer al agregar tiempo en el sentido de lectura y cada primera longitud varía en a lo sumo $20R$. Cada suma disminuye entre cero y $40R$, de modo que el primer margen puede caer en a lo sumo $40R$. Por monotonía, (5) implica además $x-X^0_{i-1}>500R$ e $y-Y^0_{j+1}>500R$.

En (5), por los entrelazamientos, todas las elecciones
$$
 (X^0_{i+1},X^0_j)=(x+u^-,x+v^-),\quad
 (Y^0_{j-1},Y^0_i)=(y+u^+,y+v^+),\qquad 0\le u^\pm\le v^\pm\le 3R
                                                                    \tag{6}
$$
son legales, con exactamente la misma masa por [69, (4)] pues no se varía ningún nivel terminal. Si se cumple el empate $W_{i,2}$, en $\mathcal R$ los incrementos en (6) son a lo sumo $20R$ antes de usar $\mathcal C$. La fila $i$ a izquierda sólo aumenta con sus propias marcas ya que la anterior permanece por debajo de $x$. Lo mismo pasa en $j$ a derecha. Así en $\mathcal C$ el empate implica incluso $v^\pm\le2R$.
## 5. Identificación de la medida

En $\mathcal D_i\cap\mathcal R\cap\mathcal C$, la conjunción $E_i\cap W_{i,2}$ equivale a las dos condiciones [96, (1)] para las lecturas de §2 con sus propias diferencias exteriores $u^\pm,v^\pm$. En efecto, las ternas evolucionan sin entrada de la fila anterior por el margen de §4. La condición de los dos empates se reduce entonces a [96, (1)]. Si se cumplen ambos empates, los competidores en $a\notin[i,j]$ están en desventaja por (5) y $\mathcal R$. También $X_i>X_{i-1}$. Esto da la equivalencia.

Denotemos por $\mathcal T_i$ el evento de las dos condiciones de [96, (1)], calculadas sólo con las dos ternas y las cuatro diferencias. El evento
$$
                     \mathcal D_i\cap\mathcal C\cap\mathcal T_i    \tag{7}
$$
es por tanto equivalente al sumado en (2) con $h=2$ salvo las excepciones de (4), $\mathcal R$ y $\mathcal C$. Se reemplazan los indicadores en la medida **sin condicionar** dentro de la integral y suma. La masa total de sus diferencias absolutas es $\le C q\ell^{-1/4}$ por §3 y la cota polinómica de $mT$.

Dado el exterior de (5), el peso condicional de cada elección de (6) tiene un factor común $\omega$ que sólo depende de ese exterior. Los dos tríos de relojes interiores en los intervalos abiertos son independientes entre sí y del exterior. En (7), por $\mathcal C$ las opciones requeridas en $\mathcal T_i$ tienen $v^\pm\le2R$. Se suman todas dentro del rango de (6). Por (2) de [96] el resultado sobre cualquier test de los dos tríos y las diferencias es $\omega$ por su integral en dos copias independientes de la ley armónica con sus pares uniformes, con el indicador de $\mathcal C$. El fallo de $\mathcal C$ bajo esa ley también es exponencialmente chico en $R$, por Chernoff y el crecimiento polinómico de la densidad [96, (2)] en las cuentas. Se puede descartar antes de sumar sobre $i$ e integrar en $t$, pues $\omega\le1$. Al comparar con el test uno, la masa total del factor exterior es $\langle1\rangle_{2,\mathcal A}+O(q\ell^{-1/4})\le C q$.

Así cualquier test de módulo $\le k$ de esos datos locales, el mismo en todas las llegadas, tiene integral en (2) con $h=2$ sobre $\mathcal A$ igual a $\langle1\rangle_{2,\mathcal A}$ por su media en las dos leyes armónicas, con error de módulo $\le C k q\ell^{-1/4}$. Aplicando [96, (8)] queda (3). Por [96, (4)] podemos retener además en ambas lecturas las holguras
$$
                J(R)-u>B,\qquad J(R)+I(R)-v>B                  \tag{8}
$$
con costo en masa a lo sumo $C q((1+B)/\sqrt R+\ell^{-1/4})$. Llamamos buenas en $\mathcal A$ a las llegadas que verifican (7), $\mathcal R$ y (8), en el ambiente con la marca distinguida quitada. Esto da la cota anunciada para la masa restante.
## 6. Significado de una llegada buena

Pongamos de nuevo la marca en $j$. En la caja completa el peso máximo es
$$
                    x+P^-(R)+1+P^+(R)+y.                       \tag{9}
$$
Por (5) y $\mathcal R$, entre $t-3R$ y $t+3R$ cualquier corte en una fila $a\notin[i,j]$ tiene peso total a lo sumo $x+y-500R+40R+1$, aun contando la marca insertada. Ninguna cadena de déficit $\le B$ admite tal etiqueta. La canónica pasa de $i$ a $j$ justo en la marca y por monotonía permanece en esas filas en los tramos indicados en §2. La convención de etiqueta cero antes de recoger una marca no interviene porque, por el acierto de huecos, una cadena óptima no puede esperar tanto para recoger su primera marca. Las marcas de los dos tramos de duración $2R$ a los lados se recogen por maximalidad.

En el corte $t-R$, si se elige la etiqueta $i+1$ o $j$, la parte de la cadena hasta justo antes de $t$ tiene peso a lo sumo
$$
                     x+\max(u^-+T^-(R),v^-+Q^-(R)).
$$
Aquí se usó que la cadena permanece en la terna, y $T^-$ es la función de dos relojes de [96, §1]. Por (8) ese peso es menor que $x+P^-(R)-B$. El resto vale a lo sumo $1+P^+(R)+y$ por el empate futuro. Se contradice la tolerancia en (9). El argumento reflejado obliga a la etiqueta $j$ en el corte $t+R$. Esto prueba la última propiedad en §2.

El libre local en la terna a través de los dos intervalos vale $P^-(R)+1+P^+(R)$. Las dos cotas de [96, §1] y la marca insertada dan la mayoración y se alcanza permaneciendo en $i$ hasta saltar en esa marca a $j$. Para visitar la fila intermedia hay dos posibilidades.

* Si se la usa antes de $t$, sea $z$ la distancia al centro de la primera marca que se recoge en ella. Antes de esa marca se recogen a lo sumo $P^-(R)-P^-(z)$, y desde ella hasta el centro, a lo sumo $T^-(z)$. Se alcanzan ambas cotas, pues en la lectura inversa el libre de dos filas $Q,N$ que termina en una marca de $N$ necesariamente la usa. Se recoge luego la marca insertada y todas las de $j$ en la segunda mitad. Usar la intermedia en ambas mitades no puede mejorar el peso, por la cota de la segunda mitad.
* Si sólo se la usa después de $t$, la marca insertada se pierde. Tomando la última marca usada en la fila intermedia a distancia $z$ se obtiene la pérdida $1+J^+(z)$ por el mismo razonamiento en la otra lectura.

Al minimizar se obtiene el costo sin truncar de §2. La primera marca de $N$ a distancia $O(\Lambda)$ en la lectura pasada da costo $O(\Lambda)$ por las condiciones de $\mathcal R$. Por tanto el truncamiento no actúa y se prueba la propiedad restante. En particular los intervalos centrales $[t-R,t+R]$ de dos llegadas buenas son disjuntos.
