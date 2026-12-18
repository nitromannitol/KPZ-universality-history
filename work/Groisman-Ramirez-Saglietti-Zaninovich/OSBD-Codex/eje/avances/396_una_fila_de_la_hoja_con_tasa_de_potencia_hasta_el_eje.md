# Una fila de la hoja con tasa de potencia hasta el eje

**15 de diciembre de 2026. Objetivo B.** En la notación de [393, §1], con fase común determinista y ley ordinaria, existen $a_1,C,u_0$ uniformes para $0<c\le c_0<1$ tales que si $u\ge u_0$, $K\ge u^{a_1}$, $k\le u$ y $|x|,|y_i|\le u$,
$$
    d_{\rm BL}\left(\left(A^+_{0,1}(x;y_i)\right)_{i\le k},
                       \left(R_{0,1}(x;y_i)\right)_{i\le k}\right)
                                                    \le C/u .        \tag{1}
$$
La distancia se refiere a las leyes, con tests de módulo a lo sumo uno y 1-Lipschitz en la norma máxima. Se permiten repeticiones y todas las posiciones son deterministas. Se usa el piso antes de centrar sólo al final. El enunciado crudo condicionado al acceso de toda la lista se sigue con el mismo orden por [383].

## 1. Plan de intercambio y ancla

Seguimos N348 §§3–4 y 8, N340 §5 y la variante de N350 §1.1, con rutas y versiones en [393, §1], revisadas en LW1–9 y LZ1–10 para las hipótesis de esa línea. La comparación de pruebas a través del ensamble se hace aquí por [395]. No empleamos el resultado para la hoja a muchos orígenes, ni la transferencia de una columna que lo preparará.

Por ahora admitimos $k\le v$ y $|x_i|,|y_i|\le v$ como en [393], con orígenes $x_i$ que pueden ser distintos hasta §4. Convolucionamos el test una sola vez con el producto de $k$ copias de una densidad suave fija escalada a $[-1/v,1/v]$. El resultado $\varphi$ conserva ambas cotas, cambia el test a lo sumo en $1/v$ y sus parciales de orden $p\le4$ tienen módulo $\le C_p v^p$ por integración de las derivadas de las densidades. Esto admite índices repetidos con constantes independientes de $k$. Usamos las dos comparaciones extremas de [393, §4] y cambiamos una losa por vez en el interior. La separación de pasado y futuro en cada paso se hace con los cortes deterministas de [393, §3].

En un paso con $t=s+d$ usamos $H_i,G_i,m_i,X_i(P)$ de [393, §3]. Sea $\mathcal N$ la malla de $\lceil 2L/r_0\rceil$ subdivisiones iguales en $[-L,L]$. Como ancla tomamos el vector $B$ con coordenadas
$$
   B_i=\operatorname{clip}_{[-R_0/2,R_0/2]}
               \max_{z\in\mathcal N}(H_i(z)+G_i(z)),\qquad
                    R_0=b^{-1},\quad \lambda=2\beta .
$$
Aquí y abajo el recorte de $-\infty$ es el extremo inferior. Por [393, (3)–(4)] salvo $\mathcal E_*$ el recorte no actúa y
$$
       0\le m_i-B_i\le\beta,\qquad |X_i(P)-B_i|\le\alpha_0+\beta<\lambda .
                                                                    \tag{2}
$$
El ancla tiene la misma ley para los dos pasos centrales e incluso la usamos idéntica. Recortamos el desplazamiento en cada coordenada a $[-\lambda,\lambda]$, con error de esperanza $O(\mathcal E_*)$ en el test acotado.

## 2. Hasta tres variables de integración

Al expandir $\varphi$ por Taylor en el segmento desde $B$ hasta el vector recortado, el término constante se cancela y el resto tras el grado tres cuesta $\le C k^4 v^4\lambda^4$. En cada monomio de grado $p=1,2,3$ sean $p_i>0$, $i\in D$, las multiplicidades, con suma $p$, y $\psi(B)$ la derivada con su coeficiente. Se cumple
$$
          |\psi|\le C v^p,\qquad \operatorname{Lip}(\psi)
                                               \le C k v^{p+1}.
$$
Si $|B_i|\le R_0/2$, para $m\ge1$ entero se tiene
$$
 \left(\operatorname{clip}_{[-\lambda,\lambda]}(X-B_i)\right)^m
 =\lambda^m-\int_{-R_0}^{R_0}
       m(a-B_i)^{m-1}\mathbf1_{\{|a-B_i|\le\lambda\}}
                                     \mathbf1_{\{X\le a\}}\,da
$$
por integración de la derivada, también para $m$ par. Al multiplicar se cancela entre las dos leyes la parte sin pruebas. Para cada $\varnothing\ne S\subset D$ resta comparar
$$
 \begin{aligned}
     &\mathbb E\int_{[-R_0,R_0]^S}\psi(B)\,W_0(B_S,a)
                       \prod_{i\in S}\mathbf1_{\{X_i(P)\le a_i\}}\,da,\\
     &W_0(B_S,a)=(-1)^{|S|}\lambda^{p-\sum_{i\in S}p_i}
      \prod_{i\in S}p_i(a_i-B_i)^{p_i-1}\mathbf1_{\{|a_i-B_i|\le\lambda\}} .
 \end{aligned}                                                       \tag{3}
$$
En particular $|S|\le3$, $\sup|W_0|\le C$, $\int|W_0|\,da\le C\lambda^p$. El número de comparaciones de (3) es $\le C k^3$.

## 3. Explorar sólo los índices de $S$

A $a$ fijo recorremos desde $-L$ la malla de paso $h'=2L/\lceil 2L/h\rceil$ hasta salir por la derecha. En cada nodo visitado $z$ se deja una marca si $H_i(z)+G_i(z)\ge a_i-\eta$ para algún $i\in S$. Con marca se avanza $r'=\lceil r_0/h'\rceil h'$ y sin marca $h'$. Cada marca $z$ aporta dos intervalos
$$
         [z-h',z+r'+h']\cap[-L,L],\qquad [z-4h',z+r'+4h'] .
$$
Sea $C_*$ la unión de los primeros y $J_j$ las componentes de la unión de los segundos. Para una lista no vacía de a lo sumo $M=12000$ marcas se satisfacen las hipótesis geométricas de [395], con un entero fijo suficientemente grande. La lista determina los nodos visitados y los signos que debe producir en ellos la regla de marca. Dentro de los $J_j$ hay en total $O_M(1)$ nodos visitados, pues en el interior del salto desde una marca no se visita ninguno, y sólo se añaden bordes de longitud $4h'$ por lado. También hay allí $O_M(1)$ nodos de $\mathcal N$ por su separación $\ge r_0/2$. La malla completa de la búsqueda tiene $\le b^{-2}$ nodos y las listas con $\le M$ marcas son a lo sumo $b^{-D_0}$ para $D_0$ fijo.

En los controles de [393, (3)–(4)], fuera de $C_*$ en la ventana cada posición está a distancia $\le h'$ de un nodo visitado sin marca, y el margen $\eta$ domina la oscilación de $H_i+G_i$ y el costo $\alpha_0$. Fuera de la ventana basta la localización del supremo en (4) de esa nota. Por tanto para la lista verdadera basta pedir
$$
               (P H_i)(z)+G_i(z)\le a_i,\qquad i\in S,\quad z\in C_* .
                                                                     \tag{4}
$$
Con lista vacía el producto de (3) vale uno para ambas leyes. Estas sustituciones se cobran en la lista verdadera. Para cada lista fija en (4) basta un conjunto numerable determinista $C$ de $C_*$ que contenga los extremos, las fronteras de celdas de la fase en el tiempo $t$ dentro del conjunto y puntos densos en cada parte restante. Para $P=A$ las dos funciones son constantes por celda, para $P=R$ la primera es continua por composición del paisaje y la segunda constante por celda. Los puntos aislados se incluyen.

Para cada $a$ y cada ley del paso se cumple
$$
 \Pr\left(\#\text{marcas}>M,\ X_i(P)\le a_i\ \forall i\in S\right)
                                                  \le C b^5+\mathcal E_* .
                                                                     \tag{5}
$$
En efecto salvo $\mathcal E_*$ se requiere $m_i\le a_i+\alpha_0$ para todos esos índices. Para algún $i\in S$ habría más de $4000$ nodos separados por al menos $r_0$ con valor de $H_i+G_i$ en $[a_i-\eta,a_i+\alpha_0]$. Dividimos en celdas de longitud $p_0=r_0/4$ que tocan la ventana. Asignamos cada frontera a una sola celda. En alguna de cuatro clases de índices módulo cuatro al menos mil celdas tienen supremo en esa franja, y ninguna excede el límite superior.

Fijamos el índice y la clase. Alargamos cada celda en $p_0$ a cada lado conservando intervalos disjuntos. Remuestreamos $H_i$ por Gibbs dentro de ellos, con los datos de $G_i$ independientes y fijados. Para los cuatro nodos $u_0,u_1,u_2,u_3$ equiespaciados del intervalo ampliado, la combinación
$$
        Z=(H_i(u_1)-H_i(u_0)+H_i(u_2)-H_i(u_3))/2
$$
en el puente libre es normal centrada de varianza $p_0$, independiente del residuo tras quitar $Z$ por la función lineal por tramos con valores $0,1,1,0$. Se comprueba tomando covarianzas con las alturas del puente libre de difusión dos. Fijados además los residuos, las normales siguen independientes con truncamiento inferior por la barrera. El supremo en el centro es $d_j+Z_j$ con $d_j$ fijado. Se puede intersectar la celda central con la ventana y omitirla si no hay valores activos.

En la ley verdadera todos los $|Z_j|$ son $\le b^{-0.001}\sqrt{p_0}$ salvo $\mathcal E_*$ por [393, (3)], ya que $p_0^{-0.0005}=O(b^{-0.000487})$. A datos condicionados fijos sean $P_j$ la probabilidad de exceso y $Q_j$ la de estar en la franja con esa restricción sobre $|Z_j|$. Se tiene
$$
       Q_j\le C(1+b^{-0.001})\frac{\eta+\alpha_0}{\sqrt{p_0}}P_j
                  \le C b^{0.006}P_j .
$$
Si el intervalo útil es no vacío, el umbral de exceso en unidades normales es $\le b^{-0.001}+(\eta+\alpha_0)/\sqrt{p_0}$. El truncamiento inferior se cancela en el cociente o reduce el numerador. Para la normal estándar el cociente de densidad y cola derecha en $x$ es $\le C(1+x_+)$ por integración en un intervalo a derecha de ancho $1/(1+x_+)$. Integramos la derivada del logaritmo de la cola a lo largo de la franja y usamos que la cota tiende a cero. Por independencia, sumando en subconjuntos de $m=1000$ celdas el costo de al menos $m$ aciertos y ningún exceso es
$$
        \le \frac{(C b^{0.006})^m}{m!}
                 \Big(\sum_j P_j\Big)^m\exp(m-\sum_j P_j)\le C_m b^6 .
$$
Tras integrar y unir las clases y los índices se obtiene (5). Al pagar el volumen $\le C b^{-3}$ de (3) podemos omitir todas las listas largas por $C v^C b^2+\mathcal E_*$.

## 4. Comparación con origen común

Tomamos ahora $x_i=x$ para todos los índices. En consecuencia $H_i=H$ y, en cada lista prefijada no vacía y corta, (4) es exactamente una prueba superior con
$$
                         g_a(z)=\min_{i\in S}(a_i-G_i(z)).
$$
Se puede exigir que todos los $G_i$ tengan módulo $\le C v^C$ en la ventana, a costo $\mathcal E_*$ por [393]. Es una condición del exterior en [395], donde el futuro completo se usa como dato independiente. Se puede decidir en los puntos deterministas de los tests y mallas con los mismos controles. Fuera de la condición se anula el peso y se toma $g_a=0$. Esta restricción se puede realizar antes de enumerar las listas.

El peso de [395] es $\psi(B)W_0(B_S,a)$ multiplicado por el indicador de producir la lista prefijada y la condición sobre el futuro. El vector $U$ consta de las lecturas de $H$ en los nodos interiores visitados y en los nodos interiores de $\mathcal N$. El número de esas lecturas es acotado independientemente de $k$. Para cualesquiera valores reales asignados a ellas cada $B_i$ es 1-Lipschitz en la norma máxima. Si los cambiamos en a lo sumo $\rho$, en la integral en $a$ se pagan las siguientes variaciones.

* La derivada y los factores polinómicos de (3) cambian en a lo sumo $b^{-C}\rho$ por las cotas de §2 y el rango de $a,B_i$.
* Los indicadores de soporte de $W_0$ sólo pueden cambiar en franjas de ancho $\le2\rho$ junto a sus fronteras para los niveles $a_i$. Cada decisión de marca sólo puede cambiar si queda un $a_i$ a distancia $\le\rho$ del valor correspondiente de $H_i+G_i+\eta$ en el nodo. Para un test de lista se usan sólo los nodos especificados por esa lista, también si los nuevos valores ya producen otra. Hay a lo sumo $3 b^{-2}$ franjas para esas decisiones.

El volumen y todas las cotas son polinómicos, de modo que vale [395, (1)] para $D$ fijo suficientemente grande, incluso extendiendo por cero el peso y la barrera fuera del cubo de (3). Las variables de integración son a lo sumo tres. Por [395, (2)] con $N>D_0+10$ la diferencia para cada lista cuesta $C b^N$. La ley usada para $\psi(B)$ es la conjunta con la lista, sin condicionar en que se la haya producido.

## 5. Suma

Sumando los términos de (3) y las listas, el error en cada paso interior es
$$
        C v^C(\beta^4+b^2+b^{N-D_0})+\mathcal E_* .
$$
Las potencias de $v$ fuera del término a precisión arbitraria se fijan antes de tomar $\epsilon$ pequeño. Como $4\cdot0.485=1.94$, podemos asegurar costo $\le C b^{1.503}$ con $0<\epsilon<0.003$, disminuyéndolo más en las restricciones anteriores. Fijamos después $A_*$ para los números finitos de precisiones y de cotas de potencia requeridos, uniformemente para las listas y las posiciones. La suma de $\le b^{-3/2}$ pasos interiores cuesta $O(v^{-1})$. Con [393, §4] y el retorno al test original, se conserva ese orden.

Para $u$ grande elegimos $l=\lceil u^{3/(2\epsilon)}\rceil$ en [393, (1)], de modo que $u\le v\le2u$. Basta $a_1>A_*/\epsilon$ para asegurar $K\ge b^{-A_*}$ y se obtiene (1). La elección sólo da existencia de un exponente. $\square$
