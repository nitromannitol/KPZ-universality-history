# Costo de la prescripción de las alturas

## 1. El costo de un perfil

Usamos las posiciones y perfiles de [malla](malla.md) con los parámetros de [eliminar](eliminar.md), en particular $p=m+1$, $H\ge C_0\log(2p)$ y $pH\le\epsilon_0\log T$. Las $m$ alturas $f_i$ son de máximo cero. Para una constante fija $C_1$ pedimos
$$
              \sum_{i=1}^{m-1}
                   \frac{(f_{i+1}-f_i)^2}{u_{i+1}-u_i}
                                \le C_1 pH .
 \tag{Energia}
$$
Los destinos $y\in\mathcal Y$ están en $[-L/2,L/2]\cap\Delta_T\mathbb Z$ con umbrales $|g_y|\le(\log T)^2$, y $\mathcal Y$ no es vacío. Para cada lista de parámetros con $\sum k_q\le C_1 H$ por hueco, incluyendo los bordes fijos, se tiene
$$
 \begin{split}
  &\big|\mathbb P\{D_T h_k\le g\ {\rm en}\ \mathcal Y\}
               -\mathbb P\{R_1 h_k\le g\ {\rm en}\ \mathcal Y\}\big|\\
  &\hspace{30mm}\le C e^{C pH} T^{-\kappa}
 \end{split}
 \tag{CostoNodos}
$$
para cierto $\kappa>0$. Las probabilidades incluyen la aleatoriedad de la entrada y la del núcleo independiente. Las constantes son independientes de la cantidad de nodos y de $p,H$.

**Energía nodal.** Sea $b(q)$ la parte determinista de (DatoNodal) y $s_q=\sqrt{d(q)}$. Entonces
$$
      \sum_{e=[q,q']}\frac{(b(q')-b(q))^2}{d_e}\le C pH.
 \tag{EnergiaMalla}
$$
En efecto la energía de la cuerda de las alturas prescritas es el primer miembro de (Energia) y en los dos tramos de extensión de esa cuerda es cero. La de $B L d_*(x)$ es a lo sumo $2 B^2 L^3$. La del descenso restante de (DatoNodal) se acota por $C\Lambda^2\sum_q k_q$ pues cada nodo se usa a lo sumo dos veces y $s_q^2\le 2d_e$ en los tramos adyacentes. Se suman las tres con un factor tres. En particular $|f_i|\le C\sqrt{L pH}$ por Cauchy–Schwarz desde un centro de altura cero. Los $b(q)$ y todos los $b(q)+v s_q$, $-1\le v\le2$, quedan acotados en módulo por $C(pH)^{2/3}$.

**Comparación de las leyes de entrada.** Dada una trayectoria $h$ ponemos $v_q=(h(q)-b(q))/s_q$. La ley de $h_k$ tiene respecto de la medida $\mu$ de [transición](../cuantitativo/transicion.md) densidad
$$
          \prod_q s_q^{-1}\mathbf1_{\{0\le v_q\le1\}}
             \prod_{e=[q,q']} p_{d_e}(h(q')-h(q))^{-1},
 \tag{PesoMalla}
$$
donde $p_t(z)=(4\pi t)^{-1/2}e^{-z^2/(4t)}$. En efecto bajo $\mu$ las alturas en los nodos tienen medida de Lebesgue en el primero por las densidades de transición. En ambas leyes al condicionar en ellas se tienen los mismos puentes independientes y las mismas prolongaciones libres. Los valores en nodos auxiliares fuera de la red son observaciones de entrada permitidas por (PruebasPotencia).


Por cada tramo en orden de izquierda a derecha, agrupamos la potencia $\sqrt{4\pi d_e}$ de la inversa con $1/s_q$ del nodo izquierdo. El producto por tramo cuesta una constante, y queda una sola inversa de escala, $\le e^{H/2}$. Como hay $O(pH)$ tramos, el costo total de estos prefactores es $\le e^{C pH}$. Para la parte exponencial de cada tramo usamos, con una función suave $\theta$ de soporte en $[-1,2]$ igual a uno en $[0,1]$,
$$
     F_e(v,w)=\theta(v)\theta(w)
       \exp\left(\frac{(b(q')-b(q)+s_{q'}w-s_q v)^2}{4d_e}\right).
$$
La norma integral de la derivada mixta $\partial_v\partial_w F_e$ está acotada por
$$
                    C\exp\big(C(b(q')-b(q))^2/d_e\big)
$$
porque las escalas divididas por $\sqrt{d_e}$ son acotadas y las pérdidas polinómicas se absorben en el exponencial. Se representa $F_e$ como integral de dos umbrales inferiores contra esa derivada como en [conexión §3](conexion.md). Se escribe cada indicador de intervalo como diferencia de dos umbrales inferiores, ignorando conjuntos de medida $\mu$ nula en sus bordes. Al multiplicar, todos los umbrales sobre una misma altura se combinan por máximo. Por (EnergiaMalla) el costo total en variación de la mezcla es $\le e^{C pH}$. No se multiplica una inversa de la escala más fina por cada nodo.

Para cada término de la mezcla queda una integral $K(P;f_*,g)$ con $f_*$ activa en todos los nodos de la partición, con valores de módulo $\le C(pH)^{2/3}$. Se aplica (PruebasPotencia) a duración $T$ con cota $(\log T)^3$. La finitud y Fubini se verifican usando cualesquiera un nodo de entrada y un destino activo para acotar por arriba la longitud vertical, con alturas acotadas uniformemente en los umbrales de la mezcla a $T$ fijo. En efecto si la entrada es $\beta+a$ con $\beta(0)=0$, la longitud en $a$ queda acotada por $[g_y-(P\beta)(y)-f_*(q)+\beta(q)]_+$ para esos dos nodos. En el de salida se usan los momentos de la corriente con entrada browniana. Al integrar el error uniforme se obtiene (CostoNodos).

## 2. Retirar la restricción de energía

Con los centros de §1, sean ahora $f_i$ arbitrarios, incluyendo $-\infty$, al menos uno finito, y $\max_i f_i=0$. Existen alturas deterministas $f'_i$ de máximo cero que satisfacen (Energia) con constante fija y tales que el cambio de la acción de cada núcleo $P$ en esos centros, hacia cualquier lista de destinos en la ventana del enunciado, tiene probabilidad $\le C e^{-cH}$.


En efecto para $d_i=u_{i+1}-u_i$ fijemos
$$
                       a_i=C_2(L d_i+\sqrt{H d_i}).
$$
Por (ControlHoja) en [dominio](dominio.md) y la cola de un incremento gaussiano, con $C_2$ suficientemente grande para ambas leyes se tiene
$$
                   |P(u_{i+1};y)-P(u_i;y)|\le a_i
$$
simultáneamente para todo $i$ y todo destino salvo costo $Ce^{-cH}$. Aquí $\rho^2\le\sqrt{H d_i}$ y se paga una unión sobre $m-1$ incrementos con $H\ge C_0\log(2p)$. Ponemos $d'(i,j)$ igual a la suma de los $a_k$ entre los dos centros y $f'_i=\max_j(f_j-d'(i,j))$. Por desigualdad triangular las diferencias entre alturas sucesivas están acotadas por $a_i$. Así
$$
            \sum_i \frac{(f'_{i+1}-f'_i)^2}{d_i}
                         \le C(L^3+pH)\le C' pH .
$$
En el evento de control de los incrementos se tiene $f_j-d'(i,j)+P(u_i;y)\le f_j+P(u_j;y)$ para todo $i,j,y$ de interés. Como $f'_i\ge f_i$, ambas acciones coinciden. Esto incluye la lista de un solo centro con las sumas vacías.

