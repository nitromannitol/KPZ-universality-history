# Rareza relativa uniforme para la parte positiva de los gradientes

**14 de diciembre de 2026. Objetivo B.** Adaptamos el argumento de arista estricta a una familia de pesos. Usamos el orden en las pendientes y una comparación de entrada en un solo sentido. La estimación relativa se mantiene en todo horizonte finito y en todo el intervalo de pendientes suficientemente negativas.

## 1. Candidatos y pesos

Usamos la ley ordinaria, la orientación, las alturas enteras y los premios de [254, §§1–2]. Para cada $n\ge1$, horizonte $N>0$, $-N<u<0$, arista $i,j=i+1$ y entero $z\ge0$ ponemos
$$
 \begin{split}
 J_i&=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\},\\
 b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\qquad
 d_i(h)=\max_k(h_k+b_{i,k})-h_i,\\
 C_i(z)&=J_i\cap\{P_j-P_i\le z,\ d_i(h(u))\le z\},\\
 \mu_z(X)&=\int_{-N}^0 \mathbb E\sum_i {\bf1}_{C_i(z)} X_i(u)\,du .
 \end{split}                                                        \tag{1}
$$
Sólo se evalúan las diferencias de precios en $J_i$. La restricción $P_j-P_i\le z$ es parte de esta elección, adicional a la de la prueba superior. El déficit es no negativo. El cono de acceso da $\mu_z(1)\le N+N^2/2$ pues las filas con acceso al primer destino forman un intervalo de largo en ley $1+\mathrm{Pois}(-u)$, siguiendo hacia atrás los relojes sucesivos. Por [254, (4)] se tiene
$$
       D>0,\ f_i\le z\quad\Longrightarrow\quad C_i(z).
                                                                    \tag{2}
$$
En efecto $1+Q_j-Q_i\ge d_b>d_a=(1+P_j-P_i)^+$. En particular hay desigualdad estricta si ambos precios cruzados son finitos. Las cotas de $F,G$ en esa misma fórmula dan el déficit requerido.

Sean $d\ge1$ fijo, $0\le\lambda_0\le1$ y $0<\beta<\beta_0$, con $\beta_0>0$ absoluto que fijamos en §3. Definimos
$$
             w(z)=(1+z)^d e^{\lambda_0 z^\beta},
       \qquad A=\sup_{z\in\mathbb Z_{\ge0}}\frac{\mu_z(1)}{w(z)}.
                                                                    \tag{3}
$$
En lo que sigue $C,b>0$ sólo dependen de $d,\beta$ y de una pendiente auxiliar fijada una vez. En particular ni $\lambda_0$ ni el horizonte ni la distancia ni la pendiente $\rho$ por debajo de la auxiliar afectan esas constantes. Escribimos $\mathcal G_u$ para los relojes posteriores a $u$ hasta los destinos, $\mathcal F_t$ para el pasado hasta $t$, incluyendo el equilibrio a ese tiempo.

Para $L\ge1$ y un ensayo $T_i(u)$ con
$\Pr(T_i(u)\mid\mathcal G_u\vee\mathcal F_{u-L})\le\delta$ en $J_i$, $0\le\delta\le1$, se tiene
$$
               \mu_z({\bf1}_T)\le C e^{C L^{2\beta}}\sqrt\delta\,
                                    w(z) A .                        \tag{4}
$$
Para cualquier fila $p_i(u)$ elegida de manera medible con el futuro $\mathcal G_u$, $a\ge0$ determinista y $y\ge0$,
$$
      \mu_z\big({\bf1}_{\{\eta_{p_i(u)}^+(u-a)>y\}}\big)
                     \le C e^{C(1+a)^{2\beta}-b y} w(z) A .
                                                                    \tag{5}
$$
Finalmente para el cono de dos puntas de [254, §2],
$$
                       \mu_z({\bf1}_{\{k_i(u)>y\}})
                             \le C e^{-b y} w(z) A .                 \tag{6}
$$
Estas desigualdades aún no acotan $A$.

## 2. Retroceso de la entrada

La fuente del método es la [prueba reunida](../../avances/prueba_objetivo.md), 7aee037f6303ef62, parte VI §§1–2, (RecienteEstricto). Rehacemos la cota con el peso (3). La independencia del perfil en diferencias y de $\mathcal G_u$ y la estacionariedad permiten reemplazar $h(u)$ por $h(u-L)$ en (1) si también trasladamos a $u-L$ todos los observables del perfil y sólo conservamos el futuro original. Es igualdad de integrales para funciones de esas dos entradas, manteniendo $i,u$ y la lista de precios, con $\{P_j-P_i\le z\}$ fija. No se desplazan los destinos.

Introducimos el supremo auxiliar
$$
        B_*=\sup_{z,p}
           \frac{\mu_z(\exp(\sqrt{\eta_{p_i(u)}^+(u)}))}{w(z)} .
$$
Es finito por el cono, la independencia del perfil y la cota ordinaria exponencial de [216, §5], uniforme por orden. En particular $A\le B_*$. Para retroceder, consideremos la mayor cantidad de marcas de una trayectoria desde un origen cualquiera en $u-L$ hasta $i$ en $u$. La probabilidad de al menos $m$ es a lo sumo $2^m L^m/m!$ por enumeración hacia atrás de los pasos y medida factorial. Para $m\ge16L$ es $\le e^{-b m}$, también dados $\mathcal G_u,\mathcal F_{u-L}$.

Separamos los conteos hasta $v_0=\lceil16L\rceil$ y las clases $(v/2,v]$, $v=2^j v_0$, $j\ge1$. En cada clase de extremo superior $v$,
$$
  h_i(u)\le h_i(u-L)+v(1+Y),\qquad
             Y=\max_{0\le j<v}\eta_{i-j}^+(u-L).
$$
En efecto el origen está entre $i-v$ e $i$. Mientras tanto $\max_k(h_k+b_{i,k})$ no decrece con las alturas, por las verticales. Así $C_i(z)$ exige en la entrada
$$
             d_i(h(u-L))\le z+v(1+Y).
$$

En $Y=y$ entero se amplía a $z+v(1+y)$ también la restricción sobre $P_j-P_i$. Tras el retroceso, unión sobre $v$ filas y Markov, la integral de estas condiciones previas y $J_i$ cuesta a lo sumo
$$
 v e^{-\sqrt y} B_*\,w(z+v(1+y)).
$$
La razón del peso al de $z$ es a lo sumo
$$
       (1+v)^d(1+y)^d
           \exp\big((v^{2\beta}+(1+y)^{2\beta})/2\big),
$$
por subaditividad y $2ab\le a^2+b^2$. Para $2\beta<1/2$ se suma en $y$ a costo $\le C e^{C v^{2\beta}} B_* w(z)$ incluyendo el factor $v$. Antes de integrar se multiplica por la cota condicional de la clase y $T_i$, que vale $\delta$ en la inicial y es $\le C\sqrt\delta\,e^{-b'v}$ en las siguientes. Es legítimo pues el nuevo candidato y el valor de $Y$ se miden con la información condicionante. La suma da (4) con $B_*$ en lugar de $A$.

## 3. Testigo a una sola pendiente y absorción

Fijamos la pendiente auxiliar $\rho_*$ correspondiente a la dirección $1/2$ en [216, §5]. Para cada $\rho\le\rho_*$ usamos el acoplamiento de los dos equilibrios ordinarios con gradientes ordenados y relojes comunes. Basta una realización estacionaria en toda la recta temporal, obtenida desde la ley conjunta invariante en cada corte por consistencia. También basta que cada marginal use una entrada estacionaria independiente del futuro en cada horizonte. En particular una excedencia de la parte positiva a $\rho$ implica la misma a $\rho_*$. No acotamos la parte negativa de este modo.

Usamos la parte VI §4 de la [prueba reunida](../../avances/prueba_objetivo.md) ya citada, (TestigoEstricto), para $m=1$ a **la sola pendiente** $\rho_*$. Recordamos su contenido preciso. Para $y$ grande, en un sitio y corte fijos, el suceso $\eta^{\rho_*}>y$ queda cubierto salvo un nulo por ensayos en los relojes anteriores a ese corte, en número acotado por nivel $j\ge0$, con
$$
   \text{duración}\le C L_0^{j+1} y,\qquad
   \text{probabilidad}\le C\exp(-b_0 y\,2^j),\qquad L_0>1 .
$$
Se toma allí inclinación auxiliar pequeña fija y horizonte inicial un múltiplo fijo de $y$, absorbiendo $|\rho_*|$ en el margen. La comparación final de la prueba en el nivel creciente es sólo en probabilidad ordinaria y se elimina **antes** de ponderar, dando la inclusión salvo un nulo. Se usa (CU) en un compacto fijo con margen alrededor de $\rho_*$, disponible según III.102–103 y los dictámenes consignados en [254, §1]. Las estimaciones de la parte VI §4 proceden de [F](../../notas/F/OSBD_Bernstein_apertura.md), (OrdP), (ColPu), (EspP), y del ajuste de orígenes antes de la comparación de contactos. No se aplica un resultado de compactos en una pendiente variable, ni un equivalente de varianza al eje. La revisión integral de la línea superior permanece pendiente.

Por unión numerable en los sitios y Tonelli en $u$ esta cobertura basta para $p_i(u)$ a la antigüedad $a$. Los ensayos se prueban a futuro fijo, usando cada uno la losa determinista de longitud $L=1+a+C L_0^{j+1} y$. Fijamos
$$
             \beta_0=\min(1/4,\log 2/(4\log L_0)).
$$
Entonces $L_0^{2\beta}<\sqrt 2$ y la suma de (4) con $B_*$ sobre los niveles, absorbiendo $C L_0^{2\beta(j+1)} y^{2\beta}$ en el exponente negativo, da (5) con $B_*$ en lugar de $A$. A $a=0$, para $y_0$ fijo grande la parte $\eta^+>y_0$ del numerador de $B_*$ es a lo sumo
$$
      C w(z) B_* \sum_{y>y_0,\ y\in\mathbb Z}e^{\sqrt y-b(y-1)}
                      \le w(z)B_*/2 .
$$
La otra parte es $\le e^{\sqrt{y_0}} w(z) A$. Esto prueba $B_*\le C A$ y por tanto (4)–(5), ampliando las constantes a valores pequeños de $y$.

Para (6) basta (4) con $L=1$. En efecto la probabilidad ordinaria de una cadena de dependencia de $m$ marcas reales es $\le 2\cdot3^m/m!$. Si no existe y $m=\lfloor y/10\rfloor$, todo el cono cabe en $\le 2m+2$ filas en una unidad y su conteo se domina en el suceso por el de ese rectángulo. La cola sobre $y$ es exponencial por Chernoff. Esta prueba es la de §79.3 (TamanoPasado) para dos puntas y se hace en relojes solos. $\square$

El crecimiento subexponencial de $w$ en (3) permite sumar (5)–(6) en las clases $f_i+k_i$. Para controlar el exceso de [254] resta conseguir una cota absoluta de $A$ con $\lambda_0$ adecuado. El paso de (4) con una losa grande a un costo pequeño exige comparar explícitamente $L^{2\beta}$ con el exponente de su probabilidad de fallo.
