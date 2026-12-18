# Peso de la interacción con visitas en ambos extremos

**13 de diciembre de 2026.** Extensión de [120]–[121] por los perfiles invariantes de [124] y la malla de [125]. El tamaño de las perturbaciones se mide **después** de restar una constante por grupo. El número total de nodos entra con potencia $1/2$.

## 1. Hipótesis y conclusión

En la ley de [119, §1] de $M$ filas de Poisson y duración $T=M\lambda$, $\lambda\asymp\ell$, tomemos una frontera $f$ y $m$ filas libres de requisitos antes y después, con $f-m$ y $M-f-m$ al menos una proporción fija de $M$. Sean
$$
 A_0\subseteq A_1\subseteq[1,f-m],\qquad
 B_0\subseteq B_1\subseteq[f+m+1,M]
$$
conjuntos deterministas de filas. Los libres $C,F$ de [120] se cortan en $f$. Los perfiles $C_{A_i},F_{B_i}$ exigen respectivamente las visitas en cada cara. Escribamos $L=\sup(C+F)$ y $D_S=L-L_S$ para la pérdida al imponer $S$ en la caja entera. Usamos cero para todas estas pérdidas si son inviables las visitas completas. Sea
$$
 \delta_*=\delta(A_1\setminus A_0,B_1\setminus B_0\mid A_0\cup B_0)
$$
con el signo de [117, (1)]. Fijamos $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$. Para $\eta>0$ fijo pedimos
$$
 \ell^\eta\le m,\quad 1\le b\le B\le d\ell^{-\eta},
                 \quad d\le s_m\ell^{-\eta},                       \tag{1}
$$
con $b,B$ enteros. Supongamos que hay constantes enteras deterministas $a_i,e_i\in[0,B-b]$ tales que, salvo fallo de potencia arbitraria, en todo corte $z$ con $C(z)+F(z)\ge L-20B$,
$$
     |C(z)-C_{A_i}(z)-a_i|\le b,\qquad
     |F(z)-F_{B_i}(z)-e_i|\le b,\qquad i=0,1 .                    \tag{2}
$$
Pedimos también en la frontera $f+m$ **la cota inferior de la derecha**. En notación de perfiles de esa frontera, cuando $C_{f+m}+F_{f+m}\ge L-20B$ debe cumplirse $F_{f+m}-F_{f+m,B_i}\ge e_i-b$. Es suficiente el fallo de potencia prefijada tan grande como exijan las cotas, el grado de las cajas y la integración de los momentos. Las elecciones de márgenes y de $\eta$ no dependen de la caja particular. Para $Y$ de módulo $\le1$ legible en los relojes de las primeras $f$ filas, pongamos
$$
          \mathcal D=\sup_Y\big|\mathbb E[Y(Z-\mathbb E Z)]\big|,
                    \qquad Z=D_{B_1}-D_{B_0}.
$$
Entonces, para todo $\epsilon>0$,
$$
 |\mathbb E\delta_*|\le C_\epsilon\ell^\epsilon
   \left[
    \frac{b s_M}{d^2}\mathcal D
     +\frac{b^2}{s_m}\left(\frac d{s_m}+\frac{b s_M}{d^2}\right)
   \right] .                                                      \tag{3}
$$
Se incluyen los conjuntos vacíos. Se requiere control de los costos individuales de las caras como en (2), no una cota de déficits relativos $D_S$ para todo conjunto de exigencias previas.

## 2. Detección a la derecha y aproximación sobre nodos buenos

Escribamos $[u]_b=\max(-b,\min(b,u))$ con la convención correspondiente en infinito y
$$
  g_i(z)=[C(z)-C_{A_i}(z)-a_i]_b,\qquad
  h_i(z)=[F(z)-F_{B_i}(z)-e_i]_b .
$$
Sea
$$
 \Phi(Y)=\tfrac12\big\{\sup_z(Y(z)+F(z)-h_0(z))
                       -\sup_z(Y(z)+F(z)-h_1(z))\big\}.
$$
Se tiene $|\Phi|\le b$. En la regularidad de (2),
$$
      \delta_*=2(\Phi(C-g_0)-\Phi(C-g_1)),
       \qquad 2\Phi(C)=Z-(e_1-e_0).                               \tag{4}
$$
En efecto las exigencias sin truncamiento cuestan a lo sumo $2B$ en un corte óptimo libre, de modo que ningún máximo real utilizado en (4) requiere cortes con déficit libre mayor que $2B$. Los máximos truncados para $Y=C+u$, $\|u\|_\infty\le b$, sólo necesitan cortes **relevantes**, es decir con $C+F\ge L-20b$. Se ha usado viabilidad completa salvo excepción arbitraria como en [06, §2] o por la suma de $M$ exponenciales de tasa uno.

Sea $\mathcal E$ la existencia de dos cadenas de déficit $\le20b$ disjuntas en marcas en las $m$ filas posteriores a $f$. Si $\Phi(C+u)\ne\Phi(C+u')$, con módulos de las perturbaciones a lo sumo $b$, necesariamente ocurre $\mathcal E$ en la misma regularidad. Como en [120, §1] se toman los maximizadores del lado estrictamente mayor al multiplicar por dos y pasar los términos negativos al otro lado. Usando los sufijos con exigencias, compartir una marca en la banda permitiría intercambiar las colas conservando los requisitos de los dos máximos del lado menor, incluidos los dos cargos constantes. Esto da contradicción, pues en esos cortes los $h_i$ son los costos reales centrados. Por tanto los dos sufijos exigidos son disjuntos en la banda.

Para obtener testigos de $\mathcal E$ hay que recuperar los cargos $e_i$, que pueden ser mayores que $b$. Las cadenas formadas por los prefijos libres y esos sufijos reales cuestan $\le4b+e_i+b$ respecto de $L$ ya que la maximización perturbada pierde a lo sumo $4b$ en la comparación libre. En particular tienen déficit menor que $20B$. A su paso por $f+m$ se reoptimiza libremente todo el resto de cada cadena. Se gana al menos $e_i-b$ por la última hipótesis, al tiempo que se conservan los tramos disjuntos de las $m$ filas. Ambas cadenas pasan a tener déficit $\le6b$. Si se usan supremos basta aproximarlos con error menor que $b$ y que un cuarto de la diferencia estricta. Queda probada la detección. Por [119, (2)] se tiene $\Pr(\mathcal E)\le K b/s_m$.

Cubramos el corredor fijo $|z-f\lambda|\le K_0 w_M$ por una malla de paso $d^2$, con dos intervalos adicionales en cada extremo. Se elige $K_0$ polilogarítmico que contenga todos los cortes relevantes salvo fallo arbitrario por [08, (2)]. Los intervalos son interiores a $[0,T]$ para $\ell$ grande. En [125] tomamos $k=f-m$ y el número de nodos interiores es $N\le K w_M/d^2$. La regularidad (1) de esa nota se deduce de [07, (MC3)] en el corredor ampliado y de que $1+\lambda^{-1/2}\to1$. Fijamos las pérdidas de excepción tan grandes como hagan falta para todas las sumas de esta prueba. Se aplica [125] con desplazamientos en los nodos interiores iguales a $g_i(x_j)$ para un $i$ fijo. Estos son funciones de los déficits a tope $B$ incluso en inviabilidad, por $0\le a_i\le B-b$.

Sea $\mathcal Z$ la existencia de algún corte relevante en un $I_j$ de nodo malo, es decir que falla $\mathcal B_j$ de [125]. Entonces
$$
       \Pr(\mathcal Z)\le K d/s_m,\qquad
       \Pr(\mathcal Z\cap\mathcal E)\le K (b/s_m)(d/s_m).          \tag{5}
$$
En efecto, en la regularidad de (1) de [125] el fallo requiere un $y\in I_j$ con $G_f(y)\le6H$, $H=1000 Qd$ en esa nota. Por [07, (MC3)] en las dos caras, a distancia $\le2d^2$ de un corte relevante se tiene $C(y)+F(y)\ge L-Kd$, pues las pendientes se cancelan. La duplicación de [124, §3] y Greene dan dos cadenas de peso al menos $C(y)-G_f(y)$ cada una en el sistema duplicado. Como en [120, §3] se sustituyen las copias por prefijos reales, conservando la disjunción en las últimas $m$ filas antes de $f$, y se completa por el mismo sufijo libre. Se obtienen dos cadenas de déficit $\le Kd$ disjuntas en esa banda. Por [119, (2)] sin test y $Kd/s_m\le\ell^{-\eta/2}$ sale la primera cota. Para la segunda se conserva por [119, (2)] en la banda derecha una testigo de déficit $\le20b$ que pasa en $f$ por un intervalo de nodo malo. La prueba de mal comportamiento sólo lee la cara izquierda. Se retiraron las condiciones de regularidad de esa testigo antes de aplicar [119].

## 3. Suma y centrado

Con la notación de [125] en cada aplicación, para $i$ fijo, la trayectoria final $C^{v^{(N)}}$ da exactamente $\Phi(C-g_i)$ si se cumple la regularidad y no ocurre $\mathcal Z$. En efecto, si un intervalo de malla contiene un corte relevante, ambos nodos son interiores y buenos. Por (2) de [125] y el tubo de esa nota tenemos $G_f>3H>B$ en todo el intervalo. Por [124, (6)] el costo truncado a nivel $B$ es constante allí. En la construcción de [125, §2] las dos puntas reciben el mismo desplazamiento y se conservan todas las marcas del intervalo, con lo que se realiza el desplazamiento exacto en ambos lados de cada corte. Sin $\mathcal E$ ni siquiera se necesita esta igualdad de perfiles para la igualdad de funcionales.

En el telescopado de $\Psi_0-\Psi_N$, la variación en el paso $j$ es nula salvo que $I_j$ contenga un corte relevante y ocurra $\mathcal E$. Esto se ve haciendo las mismas modificaciones auxiliares en los otros intervalos. Por [119, (3)] la cantidad de $I_j$ que contienen cortes relevantes es $\le\ell^{\epsilon'}$ salvo fallo arbitrario para cualquier $\epsilon'>0$, pues $20b/d$ es pequeño como potencia. Así por (5), usando también $\psi(a_j)=1$ en la regularidad de [125, (1)],
$$
 \left|\mathbb E[\Phi(C)-\Phi(C-g_i)]
       -\mathbb E\sum_{j=1}^N\mathbf1_{\mathcal B_j}\psi(a_j)
                               (\Psi_{j-1}-\Psi_j)\right|
       \le C_{\epsilon'}\ell^{\epsilon'} K\, b^2 d/s_m^2.          \tag{6}
$$
Los costos en las excepciones se integran por los topes y los tamaños polinómicos.

Por [125, (4)] la suma ponderada en (6) tiene esperanza igual, salvo error arbitrario, a la de $\sum_j W_j\Psi_{j-1}$. Para sustituir allí $\Psi_{j-1}$ por $\Psi_0$, ponemos $S_u=\sum_{j\le u}W_j$ y usamos
$$
   \sum_j W_j(\Psi_{j-1}-\Psi_0)
       =\sum_{l=1}^{N-1}(S_N-S_l)(\Psi_l-\Psi_{l-1}).
$$
En la regularidad el módulo de la derecha queda acotado por $4b\ell^{\epsilon'}\mathbf1_{\mathcal E}\max_u|S_u|$. Por [125, (6)] con la misma pérdida, $\sqrt N\le K s_M/d$ y la probabilidad de $\mathcal E$, el costo integrado es a lo sumo
$$
                  C_{\epsilon'}\ell^{2\epsilon'} K\,
                          \frac{b^2}{s_m}\frac{b s_M}{d^2}.
$$
En particular no se paga un factor $N$ por los cambios de los sumandos anteriores.

Finalmente $S_N$ es legible en las primeras $f$ filas. En $\mathbb E[S_N\Psi_0]$ se puede sustraer la media de $\Phi(C)$ por [125, (4)] con un error menor que cualquier potencia. Se usa (4) de aquí y se trunca $S_N$ a módulo $\ell^{\epsilon'}\sqrt N\, b/d$ antes de usar $\mathcal D$. El costo del truncamiento es menor que cualquier potencia por [125, (6)] y los momentos polinómicos de las cantidades involucradas, incluidos los del total de marcas. El resultado en módulo es $\le C\ell^{\epsilon'} K(b s_M/d^2)\mathcal D$ salvo esos errores. Restamos los cálculos para $i=1$ e $i=0$ y usamos (4). Eligiendo $\epsilon'$ menor que $\epsilon/4$ se obtiene (3). Todos los tests se construyeron para una frontera y conjuntos deterministas.

## 4. Verificación de (2) para intervalos

Supongamos que los cuatro conjuntos son intervalos, posiblemente vacíos, de tamaños $\le H_0\le\ell^{3/2}$, y tomemos $b=\lceil\ell^\xi(1+\sqrt{q_{H_0}})\rceil$, $q_h=h/\ell$, con $\xi>0$ fijo. Se pueden tomar $a_i,e_i$ redondeando al entero más próximo los tamaños por $v_2(\lambda)$ y $B=b+\lceil C(1+q_{H_0})\rceil$ con $C$ suficientemente grande, siempre que (1) valga.

En efecto todos los cortes exigidos en §1 en cualquiera de las dos fronteras están en sus respectivos corredores por [08, (2)], pues $20B\le s_M$ para $\ell$ grande y hay márgenes de proporción fija. La pendiente de cada cara usada difiere de $\lambda$ en un relativo $\le K M^{-1/3}$. La prueba local de [10, (1)] con [06, (3)] sólo requiere la cota (D) para el tramo en que se imponen las visitas, con ampliación a altura polilogarítmica si es corto. En particular se aplica a cualquier altura madre de grado fijo, en los relojes simultáneos antes de elegir los cortes. Por $H_0\le\ell^{3/2}$ se absorben los términos $q_{H_0}\ell^{-5/6}$ y, usando si hace falta el tamaño efectivo $h\le\min(M,H_0)$, también $q_h M^{-1/3}\le\sqrt{q_h}$. El último término acota, salvo constante y polilogaritmos, el precio de usar $v_2(\lambda)$ en vez del centro en la pendiente efectiva ya que $|v_2'|\le C\ell^{-2}$. Basta pedir las pérdidas de potencia en [10] menores que $\xi$. Vale en particular la cota inferior que se requirió después de las $m$ filas.
