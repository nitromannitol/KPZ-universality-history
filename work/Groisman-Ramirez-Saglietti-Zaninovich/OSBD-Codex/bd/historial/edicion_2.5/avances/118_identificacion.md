# 118 · Identificación conjunta mediante el horizonte estacionario

15 de diciembre de 2026, versión 1. Se sustituye la invocación de 116 v1 §5. Usamos 113–115 v1, 116 v1 §§1–4 y 117 v1. En la comparación seguimos la estrategia de [Dauvergne y Zhang, versión 3, §§2–4](https://arxiv.org/pdf/2412.13032v3#page=15) con la sustitución de segundo orden y las rampas de ../avances/auditoria_kpz/prueba/72_unicidad.md, N297, huella 6343eccc7c41. La cota (862) usada en la sustitución se obtuvo por los dos lados del horizonte. No recurrimos al enunciado de caracterización de esos autores.

## 1. Acción sobre varias entradas en el mismo ambiente

Con las hipótesis de 117 §1, sea $R=\mathcal L$ la referencia y $A$ el otro campo. Usamos $P_{s,t}$ para la hoja de tiempos $s,t$ de un campo $P$ y $P_t=P_{0,t}$. Por 117 §1 basta la ley de la hoja de 0 a 1, suponiendo para todos los intervalos la independencia, la composición, (828) y (853), también tras un cambio determinista de unidades. Para $k\ge1$ y posiciones reales $y_1,\ldots,y_k$ elegimos $0<a_1<\cdots<a_k<1$ y tomamos el vector $B$ de brownianos y los perfiles $U_i$ de (856) independientes de ambos campos. Afirmamos
$$
 \left(B,\big((A_1 U_i)(y_i)\big)_{i\le k}\right)
            \ \stackrel{\rm ley}=\ 
 \left(B,\big((R_1 U_i)(y_i)\big)_{i\le k}\right).
 \tag{864}
$$
El hecho de que figure todo $B$ será necesario en §5. Basta comparar una prueba boreliana $\psi(B)$ de módulo a lo sumo uno multiplicada por $\varphi$ de las $k$ alturas, con valor y derivadas continuas hasta orden dos acotados por uno. Sirven, tras multiplicación por constantes, las partes reales e imaginarias de las funciones características.

Realicemos $A,R,B$ independientes. En el intervalo de 0 a 1 usamos $R$ hasta $s$ y $A$ después de $s$, componiendo por máximo y suma. Usamos la identidad a duración cero. Para comparar los cambios de $s$ a $t=s+d\le1-\gamma$, fijamos $0<\gamma<1/2$ y ponemos
$$
       H_i=R_s U_i,\qquad G_i(z)=A(z,t;y_i,1),\qquad
       m_i=\max_z\{H_i(z)+G_i(z)\}.
$$
El exterior consta de $B$, la primera hoja $R_s$ y la última $A_{t,1}$. Es independiente de las dos hojas en $(s,t)$ que queremos comparar. Para $P=A_{s,t}$ o $P=R_{s,t}$, las alturas respectivas son
$$
                 V_i(P)=\max_z\{(P H_i)(z)+G_i(z)\}.
 \tag{865}
$$
Por (853) y la extensión de 117 §1, a exterior fijo cada $V_i(P)$ tiene la misma ley para ambas elecciones de $P$. Los máximos existen por los controles siguientes.

## 2. Dónde puede intervenir la losa corta

Tomamos $\ell=d^{2/3}$ y $u,L,q,\alpha$ de (861). Llamamos rápida a una excepción de probabilidad $\le C_{j,\gamma}\ell^j$ para todo $j$, uniformemente en $s,t$ en los rangos indicados, con constantes que pueden depender de las listas. Escribimos $Z\ge1$ para controles de todas las normas uniformemente acotadas, que pueden aumentar un número fijo de veces. Por (857), la envolvente para el browniano en radios diádicos y (831), con $w=1-t\ge\gamma$,
$$
 \begin{aligned}
 |H_i(x)-H_i(0)|&\le |x|+Z(1+|x|)^{3/4},\\
 |G_i(z)+(z-y_i)^2/w|&\le Z(1+|z|)^{1/4},\\
 |P(x;z)+(x-z)^2/d|&\le Z(1+|x|+|z|)^{1/4}.
 \end{aligned}
$$
Todos los $m_i,V_i(P)$ tienen momentos uniformes de cada orden. Para el piso tras restar $H_i(0)$ basta $x=z=0$. Para el techo, la suma $(x-z)^2+(z-y_i)^2$ domina un múltiplo positivo de $x^2+z^2$ menos una constante. Absorbe los crecimientos anteriores dejando a lo sumo un polinomio en $Z$. Para $H_i(0)$ se usan de la misma forma (831) con duración $s\le1$ y (856), o el valor cero si $s=0$.

En $Z\le u$ y para $u$ grande, los máximos de (865) se alcanzan sólo con $|x|\le2L, |z|\le L$. También
$$
              E_i=\{z:H_i(z)+G_i(z)\ge m_i-\alpha\}
                          \ \subset\ [-L,L].
$$
En efecto para $|x|+|z|\ge L=u^{10}$ el coste cuadrático domina $C_\gamma[1+|x|+|z|+u(1+|x|+|z|)^{3/4}]$ por un factor creciente, y para $E_i$ basta la misma cuenta con $x=z$. Para todo $|z|\le L$ el máximo de $(PH_i)(z)$ por separado también se restringe a $|x|\le 2L$, pues en el exterior $|x-z|\ge|x|/2$ y se puede competir desde $x=z$.

En $[-3L,3L]$ exigimos además
$$
 \begin{aligned}
    |P(x;z)+(x-z)^2/d|&\le\sqrt\ell\,u,\\
    |H_i(x)-H_i(z)|&\le\sqrt\ell\,u
                                   \qquad (|x-z|\le\ell).
 \end{aligned}
 \tag{866}
$$
La primera condición es para todos los pares de la caja y la segunda a distancia $\le\ell$. Para la primera se usa (828) en cada cuadrado de lado $\ell$, para la segunda el máximo browniano con deriva acotada en intervalos de longitud $2\ell$ de una red de paso $\ell$. El número polinómico de pruebas permite pagar todos los fallos con una excepción rápida, incluido $Z>u$.

Para $|z|\le L$ y $|x|\le 2L$, a distancia $b\ell=|x-z|$ la oferta de $x$ menos $H_i(z)$ está acotada por $\sqrt\ell[(2+b)u-b^2]$ por subdivisión. La oferta desde $z$ da piso $-\sqrt\ell\,u$ para la diferencia. Así todos los ganadores distan de $z$ menos de $q=\ell u^3$ y
$$
       |(PH_i)(z)-H_i(z)|\le C\sqrt\ell\,u^2<\alpha/3 .
$$
En particular en el buen suceso, para ambas losas,
$$
    |V_i(P)-m_i|\le\alpha,\qquad
         V_i(P)=\max_{z\in E_i}\{(PH_i)(z)+G_i(z)\}.
 \tag{867}
$$

## 3. Un único perfil para las consultas compatibles

Usamos las celdas cerradas de paso $q$ que tocan $[-2L,2L]$, prolongando completas las de los extremos. En la celda $I$ llamamos activo a $i$ si $\operatorname{dist}(I,E_i)\le q$. El exterior es incompatible si alguna celda contiene dos índices activos $i<j$ tales que $H_j-H_i$ no es constante allí. Ésta es una propiedad **sólo del exterior**, medible por los máximos de $H_i+G_i$ en las celdas engrosadas, los máximos globales y la oscilación de la diferencia de perfiles. Por (857) y la independencia respecto de $G_i$, las hipótesis de (862) valen para cada $i<j$. Por unión,
$$
            \mathbb P\{\text{exterior incompatible}\}
                                      \le C_\gamma\ell^{0.9}.
 \tag{868}
$$

Fijamos en la unión de las celdas una función continua $F$, partiendo de cero en el borde izquierdo. En cada celda copiamos los incrementos de $H_i$ para el menor índice activo, o incrementos nulos en ausencia de activos. Fuera del intervalo cerrado damos valor $-\infty$. En un exterior compatible, para cada $z\in E_i\cap[-L,L]$ se tiene
$$
          F(x)-F(z)=H_i(x)-H_i(z)\qquad(|x-z|\le q).
$$
En efecto $i$ está activo en cada celda tocada por la ventana, y se conserva la continuidad al pasar de una a otra.

En éxito de (866) toda distancia de hasta $\ell$ en el soporte de $F$ cuesta en oscilación a lo sumo $2\sqrt\ell\,u$, pues intervienen a lo sumo dos celdas con longitud no nula. La cuenta del término $-b^2$ de §2 deja también todos los ganadores de $(PF)(z)$ dentro del radio $q$ en $|z|\le L$. En exterior compatible y éxito de los recortes anteriores tenemos por tanto
$$
        V_i(P)=
        \max_{z\in E_i\cap[-L,L]}
             \{(PF)(z)-F(z)+H_i(z)+G_i(z)\}.
 \tag{869}
$$
Definimos el vector de la derecha para todo exterior usando $m_i$ si el conjunto es vacío. Para su medibilidad se puede aproximar el umbral cerrado por $H_i+G_i>m_i-\alpha-1/n$ en ese compacto, usando puntos densos y ambos extremos, y después tomar el límite de supremos. El caso vacío se reconoce por el máximo en $[-L,L]$.

El vector así definido tiene la misma ley para ambas losas a exterior fijo, por (853) extendida a la entrada única $F$ y la continuidad de la salida. En la comparación multiplicada por el indicador de exterior compatible podemos sustituir ambas lecturas por (869), pagando en esperanza sólo la excepción rápida para las pruebas acotadas. La ley de (869) se compara **sin restringirla al éxito** de los recortes.

## 4. Cancelación en las demás consultas

En los exteriores incompatibles usamos para cada losa
$$
        \varphi(V(P))=\varphi(m)+
          \sum_i\partial_i\varphi(m)(V_i(P)-m_i)+\mathcal R(P),
      \qquad |\mathcal R(P)|\le C_k\max_i|V_i(P)-m_i|^2 .
$$
Los términos constante y lineal tienen las mismas esperanzas condicionales para las dos losas por (865) y (853). Sobreviven a esa igualdad tanto el indicador de incompatibilidad como $\psi(B)$, ambos medibles en el exterior. En el resto sí restringimos a (867) y pagamos $C_k\alpha^2$ por (868). En el fallo se usan Cauchy y los cuartos momentos de §2. El coste de comparar en un paso las esperanzas de los tests de §1, contando ambos tipos de exterior, es así
$$
         C_\gamma(\ell^{0.9}\alpha^2+\ell^2)
                           \le C'_\gamma \ell^{1.89}.
 \tag{870}
$$

Con $d=(1-\gamma)/n$ se suma sobre $n$ pasos hasta $1-\gamma$ a coste $O_\gamma(\ell^{0.39})\to0$. Para el intervalo restante de longitud $\gamma$, con $H_i=R_{1-\gamma}U_i$, comparamos ambas lecturas desde ese perfil con $H_i(y_i)$. Por (857) sus incrementos en las unidades de la última losa tienen ley browniana de deriva $a_i\gamma^{1/3}$, independiente de la losa. Por 113 §2 la diferencia tiene primera norma $\le C\gamma^{1/3}$ en ambas leyes. Esto da el mismo orden para la prueba a $k$ fijo. Tomando $\gamma\downarrow0$ queda (864).

## 5. Concentración de toda la lista de tiempos

Sean $x_1\le\cdots\le x_k$ los lugares de origen, repetidos si hace falta, y $y_i$ los destinos en el orden correspondiente. Sea $W>0$. Definimos $\phi_j$ continua, nula a la izquierda de $x_j-1$, de pendiente $jW$ hasta $x_j$, de pendiente $-2W$ desde allí hasta $x_k+1$ y constante después. Sea $U_i^W$ el perfil de (856) usando $B+\phi$. Se puede restar antes $\phi_j(0)$ a cada modificación. Las constantes sólo añaden la correspondiente a la fila $i$ en $|p|_b$, cancelada al reanclar. A $W$ fijo la ley de $B+\phi-\phi(0)$ es absolutamente continua respecto de la de $B$, pues se cambian las medias de los incrementos gaussianos en una partición finita por los quiebres y el cero, conservando los puentes y los incrementos exteriores. Como (864) incluye $B$, se puede ponderar por la densidad, usando truncación si hace falta. Por independencia, (864) se mantiene para las entradas transformadas, con sus datos de entrada transformados incluidos.

Para cada lista $p_i\le\cdots\le p_1$ sea $r_p=\max\{(x_i-p_i)_+,(p_1-x_i)_+\}$. Se tiene
$$
                  |p|_\phi\le iW-W\min(r_p,1).
 \tag{871}
$$
Para la lista constante en $x_i$ el valor es $iW$. En efecto integramos las pendientes desde menos infinito hasta $p_i$ en la fila $i$ y a continuación hasta $p_1$ en las filas de índices decrecientes. La longitud total de las porciones con pendiente positiva es a lo sumo uno. Si la primera porción positiva ocurre en la fila $j$, empieza no antes de $x_j-1$ y todos los picos siguientes están a la izquierda de $x_j$ o en el mismo punto. Si no hay tales porciones la cota de longitud es trivial. La longitud positiva en la propia fila $i$ es a lo sumo $1-\min((x_i-p_i)_+,1)$. Las demás pendientes positivas no superan $(i-1)W$. Esto descuenta al menos $W\min((x_i-p_i)_+,1)$ respecto de $iW$. Además, toda porción entre $x_i$ y $x_i+1$ tiene pendiente $-2W$ cualquiera que sea la fila, lo que descuenta al menos $2W\min((p_1-x_i)_+,1)$. Esto demuestra (871) también cuando coinciden los lugares.

Para $P=A_1$ o $R_1$ comparemos los dos supremos
$$
    \sup_{p_i\le\cdots\le p_1}
            \big\{|p|_B+P(p_1;y_i)\big\},
         \qquad
    \sup_{p_i\le\cdots\le p_1=x_i}|p|_B .
$$
Son finitos casi seguramente por (831), el crecimiento a lo sumo lineal de $B[i,x]=U_i(x)+B[i,0]$ y (856). Agreguemos a ambas ofertas $|p|_\phi-iW$. La lista constante en $x_i$ conserva los valores $B_i(x_i)+P(x_i;y_i)$ y $B_i(x_i)$ respectivamente. Para cada $\epsilon>0$, (871) excluye de ambos supremos las listas con $r_p\ge\epsilon$ si $W$ es suficientemente grande en la muestra. En las restantes todos los $p_j$ están a distancia menor que $\epsilon$ de $x_i$, por lo que las ofertas originales se aproximan a los dos valores indicados por continuidad a $k$ fijo. El sumando nuevo es siempre no positivo. Restando ambos supremos y tomando los límites resulta simultáneamente
$$
               (P U_i^W)(y_i)-U_i^W(x_i)
                           \longrightarrow P(x_i;y_i)
                          \quad(1\le i\le k).
 \tag{872}
$$
El vector de las diferencias tiene la misma ley para $A_1,R_1$ a cada $W$ por (864) con el cambio de medida, pues los valores restados son funciones de los datos iniciales. Pasando al límite se identifican las leyes de toda lista finita de consultas de la hoja.

## 6. Conclusión para BD

La reducción de 117 §1 da $A\stackrel{\rm ley}=\mathcal L$ en $C_{\rm loc}(\mathcal D)$ sin recurrir a 116 §5. Por 112, 113 y (853) se aplica a todo límite de las interpolaciones de (832). El ajuste y la identificación única implican
$$
                   A_T^{\rm int}\ \Longrightarrow\ \mathcal L
                              \quad\text{en }C_{\rm loc}(\mathcal D)
 \tag{873}
$$
para BD bilateral clásico, en las unidades de (832) y bajo (817). En particular vale a lo largo de cualquier sucesión determinista de precios interiores en un compacto con margen, usando $\chi(q_T)$ de (775), por (776), (779) y extracción de una subsucesión de precios convergentes dentro de cualquier subsucesión. Esto prueba la versión en escalas adaptadas con independencia lógica de 108. Después de (795) se pueden usar las unidades clásicas de (801). La uniformidad en el precio se refiere a la ley del campo para cada elección determinista del precio. La convergencia conjunta en (873) comprende las cuatro coordenadas de la semilla en el mismo ambiente.

