# Ensayo de unión por puentes en una red de separaciones comparables

**Intento incompleto.** En esta nota (Varias) es la estimación que se intentó demostrar. Los pasos §§2–3 sólo reducen la comparación a varias secciones independientes sobre intervalos. El cierre por prolongaciones libres falla en §4. Las estimaciones que se prueben por otros medios se enuncian por separado.

## 1. Comparación en términos de tres parámetros

Usamos $P_A=D_T$ y $P_R=R_1$ de [tubos](tubos.md) en las unidades de $T$. Dadas posiciones $u_1<\cdots<u_l$ en $[-A,A]\cap\Delta_T\mathbb Z$ y alturas $f_i$ reales o $-\infty$, escribimos
$$
       M(P;f,g)=\max_{i,y}\{f_i+P(u_i;y)-g(y)\}
$$
con cualquier conjunto de destinos en $[-A,A]\cap\Delta_T\mathbb Z$ y umbrales reales $g(y)$. Se considera al menos un dato finito y un destino. La localización de los soportes se hace con $A\ge1$ fijo. Suponemos $l\ge2$ y
$$
                 d\le u_{i+1}-u_i\le K d
             \qquad(1\le i<l),\qquad 0<d\le 2A
$$
con $K\ge1$ fijo. En todas las estimaciones se admiten $l,d$ variables con estas restricciones. Se buscaron constantes $D_0,C,c_1,\kappa>0$ para las cuales si
$$
     T^{-1/5}\le d,\qquad D_0\le D\le c_1(\log T)^{1/3},
                \qquad l\le\log T ,
$$
entonces, uniformemente en las alturas y umbrales,
$$
 \begin{split}
   &\big|\mathbb P\{M(P_A;f,g)\le0\}
                  -\mathbb P\{M(P_R;f,g)\le0\}\big|\\
   &\hspace{8mm}\le C(1+d^{-1})e^{-c_1 D^3}
                 +C(1+d^{-1})^2 e^{C l D^3}T^{-\kappa}.
 \end{split}
 \tag{Varias}
$$
La cota sólo se usará donde su miembro derecho se haga pequeño. Los exponentes y constantes admiten uniformidad en compactos de direcciones interiores y en errores de redondeo acotados.

## 2. Normalización vertical

Restamos a todas las alturas y a los umbrales $\max_i f_i$. Por (TechoRecta) y (PisoCaja) de [techos](../cuantitativo/techos.md) podemos suponer $|g(y)|\le C_A D^2$. En efecto todos los precios en la caja tienen módulo menor que esa cota para una constante grande con costo $Ce^{-d' D^3}$. Un umbral inferior al intervalo impide el evento gracias a la semilla de altura cero y un umbral superior es inactivo. Si no quedan restricciones se termina.

Existe $\Lambda=C_2\sqrt d\, D^{3/2}$ con $C_2$ fijo tal que, para ambas leyes, simultáneamente para toda pareja de centros consecutivos y todo destino,
$$
                   |P(u_{i+1};y)-P(u_i;y)|\le\Lambda
$$
salvo costo $C(1+d^{-1})e^{-d' D^3}$. En efecto se aplica (ModuloCaja) de [módulo](../cuantitativo/modulo.md) a distancia $K d$ con $u=D^{3/2}$ y el parámetro de caja un múltiplo de $D$. Para $K d>1$ se encadenan a lo sumo $C_A$ pasos de tamaño uno o menor en la red o el continuo. El término $T^{-1/3}D^3$ se absorbe usando $d\ge T^{-1/5}$. Sobre este suceso podemos sustituir los datos por
$$
                       f'_i=\max_j(f_j-\Lambda|j-i|).
$$
En efecto cada precio adicional está dominado por la opción desde el índice $j$ que lo produce, por suma de las diferencias consecutivas. Los nuevos valores son finitos, de máximo cero, módulo $\le l\Lambda$ y diferencias vecinas $\le\Lambda$. En adelante usamos esos valores.


## 3. Separación en un corte temprano

Fijaremos $J$ grande, luego $N$ grande según $J,K$, y usaremos
$$
     r=\frac{d}{ND},\qquad s=r^{3/2}T,\qquad t=T-s,\qquad B=t/s .
$$
Podemos exigir $r\le1/2$, $t\ge T/2$ y $s\ge T^{1/2}$ para $T$ grande. Tomamos en OSBD los desplazamientos centrales $\lfloor cs\rfloor$ y $m-\lfloor cs\rfloor$ para el $m$ del núcleo total. En la escala de $s$ las posiciones, alturas y destinos se transforman en
$$
                 b_i=u_i/r,\qquad a_i=f'_i/\sqrt r,\qquad Y=y/r .
$$
Por composición exacta, el evento con los datos nuevos equivale a que para cada $Y$ se cumpla
$$
        \sup_{i,x}
           \left\{a_i+P_s(b_i;x)+Q(x;Y)\right\}\le g(y)/\sqrt r ,
 \tag{Empalmar}
$$
donde $P_s$ usa la primera losa de [tubos §1](tubos.md), $Q$ la continuación independiente de [tubos §3](tubos.md), tomando en ambas la misma clase de núcleo. En la referencia se usa la escala del paisaje dirigido y composición en el continuo. En OSBD todos los centros y destinos están en la red de $\Delta_s=\Delta_T/r$. Para $C_3$ fijo se tiene
$$
 \begin{gathered}
      ND\le b_{i+1}-b_i\le KND,\qquad
      |b_i|,\ |Y|\le C_3 B^{2/3},\\
      |a_{i+1}-a_i|\le C_2\sqrt N D^2,\qquad
      |a_i|\le C_2 \sqrt N\, lD^2\le (\log t)^2.
 \end{gathered}
$$
Asimismo $|g(y)|/\sqrt r\le B^{1/3}(\log t)^2$ por §2 para $T$ grande.

Con costo $Cl e^{-d' D^3}$ podemos pedir, simultáneamente para todos los $i$ y destinos,
$$
 \begin{aligned}
    P_s(b_i;b_i)&\ge -C_4D^2,\qquad
      P_s(b_i;x)\le C_4D^2-kD|x-b_i|,\\
    Q(x;Y)&\le Q(b_i;Y)+D^2+\epsilon D|x-b_i|,
                  \qquad Q(b_i;Y)>-\infty .
 \end{aligned}
$$
Se usan [techos](../cuantitativo/techos.md) tras traslación y (Continuacion). Las constantes $C_4,k$ son independientes de $J,N,\epsilon$ y se pueden tomar comunes a las primeras líneas parabólicas $U_i$ en lugar de las secciones iniciales. Se elegirá $\epsilon\le k/2$ al final. Basta por ello restringir para cada $i$ el supremo a $I_i=[b_i-W,b_i+W]$, $W=JD$, tomando $J$ suficientemente grande para que $(k/2)J>2C_4+4$. Ahora fijamos $N>\max(N_J,4J)$ en (SepararSecciones). Toda reducción en la cota $d_0 s^{1/3}$ necesaria en esos controles se respeta para $T$ grande.

En el evento con este recorte determinista podemos reemplazar las secciones por copias independientes, por (SepararSecciones) con costo $Cl e^{-d' D^3}$. Para la referencia son ya los $U_i$. Para OSBD, condicionando en $Q$, el evento recortado es la intersección de pruebas de barrera superior en cada sección. La barrera en $x\in I_i$ usa el ínfimo en $Y$ de $g(y)/\sqrt r-a_i-Q(x;Y)$, con restricciones inactivas para precios ausentes. Al haber independizado las secciones, se puede usar (SemillaPotencia) de [semilla](../cuantitativo/semilla.md) para cada una, siempre que $c_1$ se elija suficientemente pequeño con $JD\le\nu(\log s)^{1/3}$. El costo adicional total es $Cl s^{-a}$. No se condiciona en la realización de ninguna cota de localización en estos pasos.


## 4. Completar el dato en los huecos

Tras los cambios anteriores se evalúa la continuación $Q$ sobre las entradas $a_i+U_i(x-b_i)$ en $I_i$, líneas independientes de $Q$. Completamos por los puentes y los extremos libres de [conexión](conexion.md). Se intentó sustituir el máximo sobre ventanas por el máximo global con costo $Cl e^{-d' D^3}$. Verificamos la parte de las conexiones acotadas.

Las alturas en los extremos de $I_i$ quedan por debajo de $a_i+(C_4-kJ)D^2$ y en su centro están por encima de $a_i-C_4D^2$ por (CajaAiry). En el hueco entre $I_i$ e $I_{i+1}$ el ruido del puente sobre su cuerda queda por debajo de $D^2$ salvo costo $C e^{-d' D^3}$, pues la duración es $\le KN D$. Tomamos $j$ el índice de mayor $a_j$ entre $i,i+1$. En cualquier punto $x$ del hueco el precio con continuación está por tanto por debajo de
$$
                  a_j+Q(b_j;Y)+(C_4-kJ+2+\epsilon KN)D^2 .
$$
Se ha aplicado (Continuacion) en $b_j$. En las dos semirrectas el incremento libre desde el borde está por debajo de $D^2+D z$ para toda distancia $z\ge0$ sólo con una penalización positiva en la cota. Para que la continuación no pueda ganar allí necesitamos también controlar la caída, pues (Continuacion) crece con $z$.


**Punto de fallo.** Elegir $\epsilon KN$ pequeño elimina los puentes interiores al comparar con la opción en $b_j$. En las semirrectas no se obtiene el signo necesario. Incluso aplicando (TechoRecta) a la duración posterior, el intercepto a nivel de error $e^{-c D^3}$ es de orden $B^{1/3}D^2$ en las unidades actuales, mientras que se dispone de una caída de orden $D^2$. La razón $B$ puede crecer aun con separaciones fijas en las coordenadas originales. Por tanto aplicar sin más (UnionAiry) a esta entrada dejaría sin controlar la contribución de orígenes exteriores. No se usará (Varias) como resultado demostrado.

