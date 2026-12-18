# Actividad en dos bloques y una primera cota de potencia para el perfil

**Sin (CU), localmente uniforme para $r<r_*$.** En el equilibrio ordinario, ponemos $T_i=\eta_i-r$, $f_i=1+\eta_i^+$, $v=v(r)$, $c=v'(r)$, $M=\mathbb E f_0^2$ y $S_n=\sum_{i=1}^n\eta_i$. Demostramos
$$
             \boxed{\quad \operatorname{Var} S_n\le
                      C n^{3/2}\log^{3/2}(2+n).\quad}
 \tag{BloquesLibres}
$$
El argumento usa [densidad](densidad.md), [encaje](encaje.md) y [control inicial](puntual.md). Adapta las secciones 79 y 80 de la [prueba del Objetivo 1](../../prueba_objetivo.md). El cambio es que no se intenta retirar la inserción inicial en una sola covarianza. La combinación con pesos de suma cero permite retirarla con un primer momento del costo de inserción y sin una tasa previa para el perfil.

## 1. Covarianza a corte finito

Sean $a_j=\operatorname{Cov}(f_0,\eta_j)$, $C_m=\sum_{j=1}^m a_j$, $Q_m=S_m-mr$. Para $T\ge2$ escribimos $A_i^y$ para la ganancia en el destino $(y,0)$ de una inserción en $(i,-T)$ y $L_y=\sum_i A_i^y$. Condicionando en los relojes entre el corte y el destino se tiene $\mathbb E L_y=v$ por (Asignar). Mostramos que
$$
       \big|C_m-\mathbb E[Q_m L_0]\big|\le C\log^3(2+T)
                 \qquad (1\le m\le T).
 \tag{RestoLibre}
$$

Para precisar las dependencias, se usa la identidad de [predicción del bit, §8](../../prediccion_bit.md) sólo en $[-T,0]$, con destinos $F=h_0(0)$ y $G=h_m(0)$. Usando las variables de esa identidad en cada tiempo $u$, con $x=A_{i+1}^0-A_i^0$, $y=A_{i+1}^m-A_i^m$ y $d,e$ las ganancias adicionales de las inserciones en orden $i,i+1$ respecto del orden opuesto,
$$
 \begin{split}
 C_m+M/2&=\int_{-T}^0\mathbb E\sum_i I_i(u)\,du+\mathbb E[Q_m L_0-P_{-T}],\\
 I_i(u)&=\int_0^{(e-d)^+}\min(x^-,y^-+z)\,dz,\\
 P_{-T}&=\sum_i\Psi(A_i^0,A_i^m),\qquad
           \Psi(a,b)=\tfrac12(b^2-a^2)-\tfrac12((b-a)^+)^2 .
 \end{split}
 \tag{DeslizarFinito}
$$
Aquí los $A$ se evalúan a $u$ en el integrando y a $-T$ en el potencial de borde. Verificamos el signo. Al intercambiar la marca de prueba con una marca vecina por Mecke, el cambio medio por arista de $Q_m L_0$ es $d(y-x)$ en la configuración sin la marca real. El del potencial es
$$
   \Psi(x^++d,y^++e)-\Psi(x^+,y^+)
       -\Psi(x^-+d,y^-+e)+\Psi(x^-,y^-).
$$
Si $e>d$ se tiene $x\le0$ porque la preponderancia estricta de la fila derecha fuerza $d$ máximo. Si $e<d$ se tiene $y=0$ por esa misma propiedad y por (Orden) de [poisson](poisson.md) para el signo negativo de $y$, válido también a tiempos terminales iguales. Sustituyendo y usando la primitiva de la parte positiva, la diferencia de los cambios es $I_i$. En el tiempo terminal el potencial sólo tiene el valor $-f_0^2/2$. En todo corte acotado se integran las variaciones absolutas por (GradExp), Cauchy–Schwarz y el cono factorial con hasta dos avances adicionales gratuitos. Esto justifica (DeslizarFinito) sin (CU).

Recordamos la cota de la integral de [Objetivo 1, §§79.2–79.4](../../prueba_objetivo.md). Se tiene $0\le I_i\le f_i^2$ con $f_i$ leído justo antes de $u$. Cuando $I_i>0$, al añadir las dos marcas en $i,i+1$ la segunda causa un salto del máximo izquierdo estricto de §79.2. Para comprobarlo se anclan las alturas al comienzo y se llaman $B_k^F,B_k^G$ a los premios futuros sin altura inicial. Con $H_i=1+\max(h_i,h_{i-1})$, los nuevos valores terminales son
$$
              F'=H_i+B_i^F+d,\qquad G'=1+H_i+B_{i+1}^G .
$$
En efecto se tiene $x<0$ y $e>d$. Después de la segunda marca, $i$ satisface $B_i^G<B_i^F+G'-F'$ porque $H_i+B_i^G\le G'-e$, y su puntaje hacia $F$ es $F'-d>F$. Antes de esa marca hay igualdad en la comparación de premios porque los de $i$ son $B_i^F+d$ y $1+B_{i+1}^G$. La fila $i+1$ no satisface la desigualdad estricta en ninguno de esos dos cortes y los demás puntajes hacia $F$ son a lo sumo $F$. El máximo sobre el lado estricto es no decreciente al mover el corte, pues seguir una continuación óptima a $F$ no permite perder la desigualdad estricta (de lo contrario se usa la continuación a $G$). Con $f_i\le b$ el salto alcanza al menos $F'-d\ge F'-b$. Por integralidad hay a lo sumo $b+1$ saltos así a lo largo de todo el tiempo para los dos destinos en una misma realización. El nivel se calcula con la diferencia terminal de esa realización.

Anclamos el perfil antes de $-T-1$ para no usar en el ancla las marcas intervenidas. Para convertir las dos marcas coincidentes en un par real exigimos que en la unidad anterior haya a lo sumo $b$ marcas en el conjunto de antecesores de $(i,u)$ por cadenas de filas a distancia a lo sumo uno y tiempos crecientes. Se contraen sus tiempos por el factor $1-1/(b+1)$ anclado al principio de esa unidad. Se conserva el orden entre filas iguales o vecinas, pues toda marca anterior vecina a una movida también se movería. El conjunto es recuperable, y el costo de densidad es a lo sumo $(1-1/(b+1))^{-b}\le\mathrm e$ en los símplices de las listas de Poisson. La decisión con corte de $b$ antecesoras usa sólo $2b+3$ filas. Se puede ubicar la marca de $i$ uniformemente en el hueco final de longitud $1/(b+1)$ sin cambiar el resultado. Al usar Mecke para el par hay una sola primera marca posible por cada segunda, la última anterior de $i$. La integral del indicador en estas restricciones es por tanto a lo sumo $\mathrm e(b+1)^2$. Además el salto del máximo atraviesa al menos $x^-$ niveles entre $F'-2b$ y $F'$ pues $x^-\le H_i+B_i^F-F\le f_i$. Como $I_i\le b x^-$, se pueden contar esos niveles una sola vez, dando $\mathrm e b(b+1)(2b+1)$ para la integral ponderada.

La cola del número de antecesoras es $\le C e^{-d b}$ por la unión sobre cadenas de longitud $\lfloor b/10\rfloor$ de costo $3^{\lfloor b/10\rfloor}/\lfloor b/10\rfloor!$ y, si faltan, el conteo total en una banda de radio $\lfloor b/10\rfloor+1$. Para $f_i$ se usa (GradExp). En las filas $-4T\le i\le0$ se paga $C(1+T)^2 e^{-d'b}$ por Cauchy–Schwarz. A la izquierda de esas filas se necesita acceso desde $i$ a $F$, por lo que basta la cola factorial, y a la derecha $x<0$ es imposible. Elegir $b=\lceil C_1\log(2+T)\rceil$ da una cota $C\log^3(2+T)$ para toda la integral.

Para $P_{-T}$, en los dos conos de origen de los destinos se acota $|\Psi(a,b)|$ por $C(a+b)$ por la máxima amplitud de inserción de esas filas. Ésta es a lo sumo $C_2\log(2+T)$ salvo una probabilidad menor que cualquier potencia de $T^{-1}$ prefijada, eligiendo $C_2$ grande por (GradExp), la unión en $[-4T,4T]$ y los conos de Poisson. Para todo $q\ge1$ fijo,
$$
                 \|L_y\|_q\le C_q(1+T).
 \tag{Crudo}
$$
En efecto las respuestas están acotadas por los $f_i$ del corte y se suman únicamente sobre las filas con acceso, que se determinan por los relojes posteriores independientes. Se condiciona en esos relojes y se usa la triangular. Así la excepción anterior cuesta $O(1)$ por Hölder usando también $|P_{-T}|\le C(L_0+L_m)^2$, y en el resto basta $\mathbb E(L_0+L_m)=2v$. Esto da (RestoLibre).

## 2. Cancelación del término de entrada

Para las dos mitades sea
$$
 w_i=\mathbf1_{\{1\le i\le n\}}-\mathbf1_{\{n<i\le2n\}},\qquad
              Y=\sum_i w_i T_i,\qquad X=\sum_i w_i(f_i-v).
$$
Se cumple
$$
                         |\mathbb E XY|\le C n\log^3(2+n).
 \tag{ActividadDos}
$$
En efecto $a_j=a_{1-j}$ para $j\ge2$ por estacionariedad aplicada a $\eta_0\eta_j$, que da $a_{j+1}-a_j+a_{1-j}-a_{-j}=0$. La constante de esa diferencia vale cero por ergodicidad espacial, incluso sólo promediando en $j$ si se usa la densidad determinista. Para ser precisos, ambos promedios de $a_j$ y de $a_{1-j}$ tienden a cero por el teorema ergódico en segunda media y (GradExp). Además $a_0-a_1=M$ por estacionariedad de $\eta_0^2$. Las compensaciones son legítimas por los momentos locales. Con $\Gamma(l)=\sum_i w_i w_{i+l}$, $b_j=\Gamma(j)+\Gamma(j-1)$ para $j\ge1$, queda
$$
   \mathbb E XY=M\Gamma(0)+\sum_{j=1}^{2n} b_j a_j,\qquad
   \sum_{j\ge1} b_j=\left(\sum_i w_i\right)^2=0 .
$$
Se tiene $\sum|b_j|\le C n^2$ y $\sum_{j\ge1}|b_j-b_{j+1}|\le C n$ porque la variación total de $w$ es cuatro. En (RestoLibre) tomamos $T=(2+n)^{200}$. Por suma por partes basta acotar
$$
                    \mathbb E\left[L_0\sum_j b_j T_j\right].
$$
Tomemos $m=(2+n)^5$ y promediemos por traslación, reemplazando en la media $L_y$ por $L_0$ para $1\le y\le m$. Para controlar esta operación,
$$
                    \mathbb E|L_y-L_0|\le C y T^{-1/12}.
$$
En efecto, por traslación de cada marca al origen se acota para destinos vecinos por la esperanza de la variación total en el espacio de la respuesta a una marca. Cada nivel entero positivo de esa respuesta es un intervalo acaso vacío, ya que cada punto actualizado conserva su indicadora de nivel o copia la de su vecino izquierdo. Su soporte es finito por el cono y la variación total es dos veces el máximo. Se usa (ExtincionLibre) y se telescopa.

Excepto con probabilidad $\le C T^{-20}$ se tiene $|T_j|\le C'\log T$ en la ventana de las sumas trasladadas por (GradExp). En la excepción usamos (Crudo), Hölder y las cuartas normas de $T_j$ para pagar $O(n^2 T^{-9})$ en el promedio. El cambio en el resto cuesta a lo sumo $C n^2(\log T)m T^{-1/12}$. Con el peso fijo $L_0$, la media de las sumas es
$$
              \sum_j b_j\,\frac1m\sum_{y=1}^m(T_{j+y}-T_y)
$$
por la cancelación exacta. En el suceso controlado su módulo es a lo sumo $C n^3\log T/m$ por los dos bordes. Basta multiplicar por $L_0$ y usar su media $v$. Todos estos costos son acotados. Esto demuestra (ActividadDos) sin necesidad de una norma uniforme de orden superior del peso.

## 3. Evolución a tiempo de orden $n$

Para $0\le t\le n$ ponemos
$$
                    D(t)=\int_0^t(X(u)-cY(u))\,du .
$$
Se tiene
$$
 \sup_{0\le t\le n}\mathbb E|D(t)|\le C n^{3/2}\sqrt{\log(2+n)},
 \qquad \sup_{0\le t\le n}\|D(t)\|_2\le C n^2 .
 \tag{PrimitivaInicial}
$$
La segunda es inmediata por (GradExp). Para la primera, sean $k(t)=\lfloor ct\rfloor$ y $Z_i(t)=h_i(t)-h_{i-k(t)}(0)-tv+rk(t)$. Se tiene $\mathbb E Z_i(t)=0$ y
$$
            \mathbb E |Z_i(t)|\le C\sqrt{(1+t)\log(2+t)} .
$$
Como en (CaraEquilibrio) de [concavidad](concavidad.md) basta la parte negativa y se usa [ControlInicial](puntual.md) para la semilla, la independencia del fallo de acceso y el perfil, y la regularidad local de $g$. Para tiempos acotados basta el primer momento de la corriente. Se cumplen
$$
 J_i(t)-vt=\sum_{l=0}^{k(t)-1} T_{i-l}(0)+Z_i(t),\qquad
 T_i(t)=T_{i-k(t)}(0)+Z_{i-1}(t)-Z_i(t) .
$$
En la integral de $X$ el reemplazo por las corrientes centradas ponderadas cuesta en segunda norma $O(\sqrt{nt})$ por compensación de las marcas, sin variación conjunta entre filas distintas. La primera identidad deja por los $Z$ un error en primera norma de orden $n\sqrt{(1+t)\log(2+t)}$. En la integral de $cY$ se usa la segunda identidad y suma por partes. El error de los $Z$ por unidad de tiempo cuesta en primera norma $C\sqrt{(1+t)\log(2+t)}$ por la variación de $w$. El término restante es la misma suma ponderada de los $T_{i-l}(0)$ más una fracción de un paso de primera norma $O(n)$. Esto prueba (PrimitivaInicial).

Por el producto de $D(t)Y(t)$ y estacionariedad,
$$
 n\mathbb E[(X-cY)Y]
      =\mathbb E[D(n)Y(n)]-\int_0^n\mathbb E[D(t)\mathcal L Y(t)]\,dt,
 \qquad \mathcal L Y=\sum_i(w_{i+1}-w_i)(f_i-v) .
$$
La martingala compensada tiene integral de media cero por los momentos locales y la variación finita de $D$ a $n$ fijo. Por (GradExp) y Jensen las variables $Y/n$ y $\mathcal L Y$ tienen colas exponenciales uniformes. Truncándolas a $C_3\log(2+n)$ y usando (PrimitivaInicial) en primera norma y en la excepción en segunda norma, obtenemos
$$
          |\mathbb E[(X-cY)Y]|\le C n^{3/2}\log^{3/2}(2+n).
$$
Por (ActividadDos) y $c$ separado de cero se cumple la misma cota para $\mathbb E Y^2$.

Finalmente $V_n=\operatorname{Var}S_n$ verifica $\mathbb E Y^2=4V_n-V_{2n}$. Se tiene $V_m/m^2\to0$ a cada pendiente por densidad determinista y (GradExp). Por telescopía
$$
       V_n/n^2=\sum_{k=0}^\infty
             \frac{4V_{2^k n}-V_{2^{k+1}n}}{4(2^k n)^2} .
$$
La cota de $\mathbb E Y^2$ da (BloquesLibres) al sumar, con constantes uniformes pese a que el límite del telescopio sólo se usó puntualmente.

