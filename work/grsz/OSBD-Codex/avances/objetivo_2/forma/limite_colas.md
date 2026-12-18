# Del tándem al equilibrio de la recta

**Sin (CU).** Usamos [diferenciabilidad](diferenciabilidad.md) y [entrada de Poisson](poisson.md). El parámetro de la recta es $r$ y se mide $\eta_i=h_{i-1}-h_i$. Todos los cortes son de tiempo ordinario.

## 1. Pendientes interiores realizadas

En (FormaUno) se obtuvo que para cada $c\in(0,1)$ hay un único apoyo $r(c)=-g'(c)$ que minimiza $v(r)-cr$. La aplicación $r(c)$ es continua y no decreciente. Además
$$
 \lim_{r\to-\infty}v(r)=1,\qquad v(r)>1\quad(r\in\mathbb R).
$$
La segunda afirmación se muestra en [A, §2.1](../../../notas/A/OSBD_integrabilidad_bulk.md) eligiendo entre la fila del destino y el uso de la fila anterior hasta la primera marca posterior a la mitad del intervalo. Para la primera, con $r<0$, en una lectura hacia atrás de duración $t$ y con a lo sumo $Dt$ marcas cobrables, una opción ganadora hace a lo sumo $Dt/|r|$ avances. Para todo $\epsilon>0$ y $l=\lceil(1+\epsilon)t\rceil$, la probabilidad de cobrar $l$ marcas con las primeras $l$ decisiones de ese tipo es a lo sumo
$$
 \mathbb P\{\mathrm{Pois}(t)\ge l\}
        \sum_{d\le Dt/|r|}\binom ld .
$$
Para una palabra dada se usa la exploración en tiempo decreciente por esperas exponenciales independientes. El primer factor tiene exponente estrictamente negativo en $t$ y el segundo tiene tasa superior tendiente a cero cuando $r\to-\infty$, por $\binom ld\le(el/d)^d$ para $d>0$. Tomamos $D$ grande fijo para que la excepción de más de $Dt$ cobros sea exponencialmente pequeña por (Cam) de [A]. La ley de grandes números del máximo afín y el límite $\epsilon\downarrow0$ dan la afirmación.

Por convexidad toda subpendiente de $v$ a argumento finito es estrictamente positiva. Sea $r_*=\lim_{c\uparrow1}r(c)$, posiblemente infinito. Cuando $c\downarrow0$, $r(c)\to-\infty$, pues un límite finito minimizaría $v$. Para $r<r_*$ todas las subpendientes de $v$ son menores que uno por monotonía y la definición de $r_*$. Así $v$ es estrictamente convexa en $(-\infty,r_*)$, ya que una cuerda de igualdad daría dos apoyos a una misma dirección interior. Si $r_*$ es finito, $v$ es afín de derivada uno a su derecha. Por ahora conservamos la posibilidad de que $\partial v(r)$ sea un intervalo a un $r$ dado.

Para cada $r=r(c)$, [A, §3](../../../notas/A/OSBD_integrabilidad_bulk.md) da una única ley de equilibrio $\mu_r$ con densidad determinista $r$, y $\mathbb E_{\mu_r} f_0=v(r)=j$. Recordamos los argumentos necesarios para la identificación. Para cualquier equilibrio invariante por traslaciones de primer momento finito, media $m$ y flujo $j'$, el máximo sobre la entrada media da $j'\ge v(m)$. Se tiene entonces
$$
 \mathbb E\,\mathcal C_c(\eta_0)=j'-cm\ge g(c),\qquad
 \mathcal C_c(x)=1+(1-c)x^++cx^- .
 \tag{Costo}
$$
En igualdad, también cada componente de densidad espacial determinista minimiza. En efecto la densidad de Birkhoff es invariante por la dinámica en cada tiempo fijo por conservación y por $J_{\pm n}(t)/n\to0$ casi seguramente, que se deduce de integrabilidad por suma de colas. Por tanto se puede desintegrar la invariancia primero a tiempos racionales para una familia numerable de cilindros y luego por continuidad. Así la densidad es $r$ casi seguramente por unicidad del apoyo. En cualquier ley con densidad determinista $m$ se tiene $j'=v(m)$ por la ley de grandes números desde la entrada de media espacial $m$ de [A, §2.1] y la integrabilidad uniforme de las medias temporales de las corrientes estacionarias integrables.

Para la unicidad, un acoplamiento estacionario por relojes comunes se obtiene por promedios temporales desde el producto, con marginales fijas y dependencia en cono finito. La transferencia $f(x)=1+x^+$ y lo retenido $x-f(x)$ son no decrecientes, luego la variación absoluta media de la discrepancia sólo puede bajar por cancelación en cada llegada. Por estacionariedad y compensación no hay cancelaciones. Dos discrepancias opuestas a distancia finita en un cilindro de valores fijados podrían hacerse cancelar. Se congela la fila anterior a la que alimenta la primera discrepancia y se hacen sonar repetidamente los relojes inmediatamente anteriores a cada sitio sucesivo hasta que en ambas copias la discrepancia transportada se pueda enviar entera. Se la envía y se mantiene congelado el destino final. El número suficiente de marcas se fija en el cilindro y la ausencia de cancelación hasta cada paso asegura que la discrepancia llegue con el mismo signo y al menos la misma magnitud. Esto contradice la ausencia de cancelaciones, pues la lista finita tiene probabilidad positiva. Por lo tanto hay orden global casi seguro y la densidad determinista determina la orientación. A igual densidad la media espacial del módulo de la discrepancia es cero casi seguramente, dando igualdad. La construcción siguiente también da la existencia.

## 2. Aproximación por una entrada simple

En (Tandem) de tasa $j=v(r)$ resulta
$$
                  \lim_{n\to\infty}\mathbb E h_n(0)/n=-r .
 \tag{Entrada}
$$
Para el minorante tomamos $t=n/c$. A tiempo $-t$ la primera fila tiene altura al menos $h_0(-t-E)+1$, con $E$ la edad del reloj de la fila uno, exponencial de media uno independiente de la entrada. Seguimos con el premio de la semilla de la fila uno a $n$ en $t$. Por (PuenteForma) de [cruces](cruces.md) y la ley de grandes números de la entrada, el cociente queda por encima de $(-j+g(c))/c-\epsilon=-r-\epsilon$ con probabilidad tendiente a uno, para cada $\epsilon>0$. La parte negativa es uniformemente integrable por el minorante con $\Gamma_n$ de (Tandem) y el segundo momento de la entrada en esa duración independiente.

Para el mayorante, toda opción de (Tandem) nace a tiempo $-u$ en la fila cero con altura $h_0(-u)$, al pasar a la fila uno. Si $m-1\le u<m$, $m\ge1$ entero, su premio posterior incluida esa primera marca está acotado por el de una trayectoria de duración $m$ desde la fila cero a $n$, prolongando hacia el pasado por permanencia en cero. Se usa allí un reloj auxiliar independiente de tasa uno. En consecuencia, para todo $z$,
$$
 h_n(0)\le \sup_{m\ge1}\{h_0(1-m)+W_m^{(n)}(z)-zn\},
$$
donde $W_m^{(n)}(z)$ es el máximo con premio $z$ por avance, desde origen libre al destino $n$. Se pueden completar con relojes independientes las filas negativas. La cota se puede usar con distinto $z$ en cada sumando. Para $m\ge Dn$ tomamos $z<r$ fijo, con $v(z)<j$ por §1, y para $m<Dn$ tomamos $z=r$. Los términos lejanos, después de sumar $rn$, tienen máximo positivo de esperanza $o(1)$ si $D$ es suficientemente grande. En efecto (LibreForma) y Chernoff dejan una penalización de al menos $(j-v(z))m/2$ antes del término $(r-z)n$ salvo probabilidad $Ce^{-bm}$. El segundo momento de la parte positiva se acota por $C(m+n)^2$ por (Cam). Para $m<Dn$ las mismas desigualdades dan máximo positivo después de sumar $rn$ de esperanza $o(n)$. Más precisamente, para $m\ge\delta n$ se fija una tolerancia arbitraria $\epsilon m$ en cada una de esas desigualdades y se suman las colas como antes. Para $m<\delta n$ se acota la parte positiva por $(1+|r|)$ veces la máxima cantidad de marcas cobrables en duración $\lceil\delta n\rceil$ al mismo destino, de media $O(\delta n+1)$. Esto prueba (Entrada).

Sea $\nu_n$ la ley del perfil visto desde una fila uniforme en $1,\ldots,n$ a tiempo cero, completando los gradientes en las filas no positivas originales por ceros. Por (Tasa) y (Entrada) se tiene
$$
 \int \mathcal C_c(\eta_0)\,d\nu_n
       =j+c\,\mathbb E h_n(0)/n\ \longrightarrow\ g(c).
$$
Por $0<c<1$ hay ajuste coordenada a coordenada y en el producto, ya que para un desplazamiento fijo se puede ampliar el sumatorio por un número fijo de filas y usar (Entrada) a la nueva longitud. Todo límite es invariante por traslaciones y por la evolución de la recta. En efecto, las ventanas observadas a tiempo positivo fijo no ven la entrada si el cono de dependencia queda dentro de las filas positivas lejos del borde. Se puede truncar el cono con un error uniformemente pequeño por la cola de Poisson y luego usar la estacionariedad temporal del tándem. Fatou y (Costo) dan la igualdad de costos para ese límite, lo que prueba
$$
                            \nu_n\longrightarrow\mu_r .
 \tag{PromedioColas}
$$
Se tiene además convergencia de primeros momentos por convergencia de los de $\mathcal C_c$ y truncación. El mismo argumento de conos da la convergencia conjunta local de alturas relativas en cualquier lista finita de puntos de espacio y tiempo, ancladas en la primera época observada.

## 3. Consecuencias para las fluctuaciones

Para $m\ge0$ entero, $Q(t)=h_0(t)-h_m(0)$ en la ley ordinaria de la recta, y $\Pi_j$ independiente,
$$
 \boxed{\qquad Q(t)\ \ge_{\rm cx}\ Q(s)+\Pi_j(t-s),\qquad 0\le s\le t .\qquad}
 \tag{ConvexoColas}
$$
En efecto promediamos (OrdenPoisson) sobre $p=1,\ldots,n$ y $q=p+m$. Para pasar con funciones Lipschitz usamos (PromedioColas). Las corrientes de los sitios uniformes son no negativas con medias $jt$ que convergen a la media límite, y las diferencias iniciales son sumas de un número fijo de gradientes con primeros momentos convergentes. Esto último vale para cada desplazamiento fijo pues el promedio de las esperanzas de los costos en una ventana de $n$ índices trasladada por un entero fijo tiene el mismo límite por (Entrada). Todo ello da integrabilidad uniforme. Por ejemplo,
$$
 \begin{split}
 \operatorname{Var}(h_0(t)-h_m(0))&\ge \operatorname{Var} S_m+jt,\\
 \mathbb E|J_0(t)-jt|&\ge\mathbb E|\Pi_j(t)-jt|
             \sim\sqrt{2jt/\pi}.
 \end{split}
 \tag{RuidoTemporal}
$$
La primera vale con varianzas extendidas por aproximación creciente del cuadrado centrado por sus prolongaciones tangentes. La segunda usa $m=0$ y el límite normal con integrabilidad uniforme por segundo momento. El orden convexo vale para cada pendiente realizada como $r(c)$, sin constantes, y el equivalente de Poisson es uniforme cuando $j$ queda en un compacto de $(1,\infty)$.

**Por qué pasar por el tándem.** En la recta, a una inserción remota le corresponde una suma de respuestas sobre todos los sitios. Su media constante no da integrabilidad uniforme para multiplicar por un test de los gradientes presentes. Los argumentos de [predicción del bit, §9](../../prediccion_bit.md) controlan esa suma mediante momentos de candidatos bajo hipótesis geométricas. Para (Generador) la entrada simple recibe en el pasado toda la masa media y permite el paso al límite sin esas hipótesis.

