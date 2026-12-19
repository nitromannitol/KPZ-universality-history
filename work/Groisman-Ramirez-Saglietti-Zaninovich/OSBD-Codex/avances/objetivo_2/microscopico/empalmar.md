# Hacer coincidir dos pares de perfiles en una ventana con masa

## 1. Una transición ordinaria común

Sean dos celdas admisibles según [muestreo](muestreo.md), con la misma longitud $R$ y pendiente de referencia $r_0$, y entradas dadas, que pueden ser distintas en los dos sistemas. Trasladamos para que coincidan los centros. La traslación es entera. Las coordenadas y los premios se expresan en las unidades $R,\sqrt R$ a duración $S=R^{3/2}$. Fijemos $0<q<1/10$. Hacemos evolucionar ambos sistemas con acoplamiento de dos losas **ordinarias** desde $-S$ hasta $-q S$, completando en otro paso la parte final. Sean $F^\pm_i$ las salidas centradas en el nuevo corte, $i=1,2$, con los anclajes iniciales propios. Escribimos $D_i=F_i^- -F_i^+$.

Para todo $R$ suficientemente grande hay un acoplamiento de esas dos losas con probabilidad al menos $p_0>0$ del siguiente éxito. Las constantes son uniformes en $q$, en las entradas admisibles y en el compacto de pendientes.
$$
 \begin{aligned}
 |F_i^\pm(y)|&\le C_*(1+|y|) \qquad\text{en la recta},\\
 F_1^\pm-F_2^\pm&\ \text{es constante en }[-w,w],\\
 D_i(w/4)-D_i(-w/4)&>3d_1,\\
 |F_i^\pm(y)-F_i^\pm(y')|&\le d_1/8
     \quad(|y|,|y'|\le w,\ |y-y'|\le\beta).
 \end{aligned}
 \tag{TramoComun}
$$
En las evaluaciones en un punto se usa la fila más próxima y en las condiciones de ventana se ensayan todas las filas incluidas. Se usan $w,d_1$ de [dos puntas](dos_puntas.md) y un $\beta>0$ fijo pequeño. La segunda condición se pide por separado para cada signo. Es una igualdad de los gradientes **enteros**.

## 2. Distribución de las losas

Utilizamos en orden temporal las siguientes duraciones relativas, que suman $1-q$.
 
1. Una losa inicial de duración $a$ de [entradas §2](entradas.md), independiente en los dos sistemas. Llamamos $g_i^s$, $s=+,-$, a sus salidas.
2. Una losa breve de duración $\gamma$, independiente en cada sistema, donde pediremos dos premios ajustados a sus propios precios.
3. Un conector ordinario de duración $h$, común a los dos sistemas.
4. Una losa breve de duración $\gamma$, común a los dos sistemas, donde pediremos dos premios iguales.
5. Una losa ordinaria final común de duración $\lambda=1-q-a-h-2\gamma\in[1/2,1]$ con núcleo $P$.

Todos los grupos de la lista son independientes. Primero se describen las restricciones del evento de éxito. Los centros de las dos losas breves son $z_1=-D-2$ y $z_2=D+2$. Para un centro dado la evaluación en cada corte de un precio escrito con ese argumento usa la fila más próxima de ese corte.

Pedimos (DosPrecios) en ambas salidas iniciales y su oscilación a lo sumo $\epsilon$ en radio $u$ de cada $z_j$. Sea $C$ la constante de crecimiento de esas salidas. Fijamos $A=100(C+1)$. Para $P$ tomamos (Aumento) y las condiciones de [dos puntas §2](dos_puntas.md) con este $A$, cotas $C_A$, precisión $\epsilon$ en el origen y $\epsilon'=d_1/32$ en el destino. Fijamos $\beta$ para esta última, reduciendo si hace falta. La precisión $\epsilon$ se elige
$$
            0<\epsilon<10^{-5}\min(1,d_0,d_1).
$$
El radio $u$ podrá reducirse. Con $V(y)=P(z_2,y)-P(z_1,y)$ ponemos
$$
  \Delta_i=\tfrac12\sum_{s\in\{+,-\}}
             (g_i^s(z_2)-g_i^s(z_1))+ V(0).
$$
Por los controles anteriores $|\Delta_i|\le C_3$ para una constante fija.

En la primera losa breve pedimos para el sistema $i$ los premios
$$
             H_{i1}=H,\qquad H_{i2}=H-\Delta_i
$$
y en la segunda, en ambos centros, el premio $H$. Aquí $H$ será grande según las constantes anteriores. Usamos en cada caso [premios locales §1](../premios_locales.md), (Premios), (Inactivo) con radio $u$, precisión $\epsilon$ y penalización $A$ para las trayectorias inactivas. Podemos redondear los objetivos de la primera losa a una malla finita de error $\le\epsilon$ para definir eventos medibles. En lo que sigue usamos $2\epsilon$ como tolerancia al evaluar los premios pedidos en esa primera losa.

En el conector, cuyo núcleo es $Q$, pedimos
$$
        Q(x,y)\le\epsilon(1+|x|)^{1/20}-A'|x-y|,
       \qquad
        |Q(x,y)|\le\epsilon
                   \quad(|x-z_j|,|y-z_j|\le u,\ j=1,2)
 \tag{Enlazar}
$$
con $A'\ge A$ grande. La segunda cota, incluido acceso, es una exigencia adicional. Ambas se pueden pedir con probabilidad al menos $1/2$. En efecto la primera se obtiene por (Trayecto) de [coronas §1](../coronas.md) en las unidades de referencia para $h$ suficientemente chico, con fallo $\le1/8$. En la segunda basta $u\le h^{2/3}$ y $h$ suficientemente chico. En las unidades del conector y trasladándose a cada centro el supremo en esas cajas es ajustado en valor absoluto por (TechoRecta), (PisoCaja) y el factor de altura al volver es $h^{1/3}$. Se obtiene fallo $\le1/4$ al elegir $h$ chico y luego $R$ suficientemente grande.

## 3. Verificación determinista

En un sistema $i$ con entrada alisada de signo $s$ y destino $|y|\le w$, para cada $j$ hay una trayectoria de valor al menos
$$
       g_i^s(z_j)+H_{ij}+H+P(z_j,y)-6\epsilon .
 \tag{DosCobros}
$$
En efecto se concatenan los caminos activos garantizados para cada centro en las dos losas breves con el conector de (Enlazar) y un óptimo de la losa final. El error de entrada es $\epsilon$, los de los premios son $2\epsilon,\epsilon$ y los otros dos a lo sumo $\epsilon$ cada uno. Con dos pasos activos en el mismo centro se tiene también el mayorante con $+6\epsilon$.

Mostramos que para $H$ grande, luego $A'$ grande y $u<1/10$ suficientemente chico, todos los ganadores dan esos dos pasos en un mismo centro. Denotemos por $x_0,\ldots,x_4=y$ las coordenadas extremas de las cuatro últimas losas y $a_j=|x_j-x_{j-1}|$ en este párrafo. Cada losa breve activa tiene $a_j\le 2u$ y contribución $\le H+C_3+1$. Una inactiva cuesta a lo sumo $\epsilon(1+|x_{j-1}|)^{1/20}-A a_j$. En el conector tenemos el primer techo de (Enlazar) y en el último tramo (LinealFresca) con coeficiente $A$. Como $|x_k|\le1+\sum_j a_j$, el crecimiento de la entrada y los términos positivos fuera de las losas activas se absorben dejando
$$
          N_{\rm act}(H+C_3+1)+C_4-(A'-A)a_2
$$
como techo, con $C_4$ independiente de $H,A',h,\gamma,u$. En efecto los términos lineales nuevos tienen coeficiente $\le C+3$ y el costo por las dos distancias activas en esa absorción está acotado. Por (DosCobros) el piso es $2H-C_5$ con $C_5$ fijo. Primero elegimos $H$ suficientemente grande para exigir los dos pasos, incluyendo que todos los objetivos redondeados superen el umbral de (Premios). Luego elegimos $A'$ para impedir un cambio de centro en el conector, pues tal cambio implica $a_2\ge1$.

Restando los precios nominales de (DosCobros), centro dos menos centro uno, se obtiene
$$
 V(y)-V(0)
      +\begin{cases}
            -s_i/2,&s=+,\\
             s_i/2,&s=-,
       \end{cases}
 \qquad
 s_i=(g_i^--g_i^+)(z_2)-(g_i^--g_i^+)(z_1)\ge d_0 .
$$
Por (Aumento) y el error $6\epsilon$ el ganador de la pendiente mayor usa el primer centro y el de la menor usa el segundo, para todo $|y|\le w$. Por tanto, en cada signo, la salida difiere de la correspondiente sección de $P$ más una constante en a lo sumo $6\epsilon$. Esto da la variación de $D_i$ y el módulo de (TramoComun). Además en la **segunda** losa breve cada ganador obtiene al menos $H-1$ pues el margen total en (DosCobros) y su mayorante es menor que uno.

Para un mismo signo y dos destinos cualesquiera, un ganador en el primer sistema y otro en el segundo cobran una marca común en la segunda losa breve, por el requisito de (Premios). Las dos muestras tienen los mismos relojes desde el comienzo de esa losa. Al intercambiar en la marca las continuaciones se obtiene
$$
                F_1^s(y)+F_2^s(y')\le F_1^s(y')+F_2^s(y).
$$
El mismo argumento con los destinos cambiados da la igualdad exacta. No se necesita que una única marca sirva simultáneamente para todos los destinos.

## 4. Orden de las constantes y probabilidad

Tras fijar $a,C,A,w,d_1,p,C_A,\epsilon,\beta$ como arriba, fijamos $H,A'$ por §3, luego $h$ en (Enlazar), después $u$ suficientemente chico para todas las oscilaciones, la separación de centros y el conector. Podemos reducir $u$ también para las evaluaciones redondeadas. Se usa (Premios) eligiendo $\gamma$ pequeño según esos parámetros y $\pi=1/4$ para su fallo condicional. Se mantiene $\lambda\in[1/2,1]$ para todo el rango de $q$. Los umbrales de $R$ son posteriores a todas estas elecciones.

La parte inicial, el conector y la losa final tienen un éxito conjunto de probabilidad acotada inferiormente por una constante, usando independencia y las cotas uniformes en las duraciones permitidas. Dados ellos los premios se piden en las dos losas privadas y una compartida. Son tres exigencias independientes, cada una con probabilidad $\ge3p'/4$ para un $p'>0$ fijo por (Premios) y el rango compacto de alturas. El uso de $V(0)$ en $\Delta_i$ sólo elige una condición en los relojes todavía independientes. En particular cada sistema conserva la ley ordinaria completa antes de imponer el éxito común. Finalmente (Crecer) en la duración total $1-q$ permite agregar la primera condición de (TramoComun) con pérdida de a lo sumo la mitad de la probabilidad ya obtenida, eligiendo $C_*$ grande. Esto prueba la afirmación.

