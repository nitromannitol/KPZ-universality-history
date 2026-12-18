# Seleccionar los nodos de desplazamiento con los dos exteriores

**13 de diciembre de 2026.** El factor $s_M$ en los momentos de la suma de [125] refleja el ancho del corredor de la raíz. Para la media de la diferencia mixta se puede usar $s_H$, a la escala del grupo de visitas que se retira. La selección se hace antes de aprovechar [151] y queda fija en la fibra de cada nodo al que se aplica el cambio de medida.

## 1. Enunciado

Sean los datos de [134, §2] para $A=A_1$ y $J=B_1$, $A_0=B_0=\varnothing$, con la extensión de [138, §1]. Es decir, la raíz determinista tiene $M\ge\ell^{1+c}$ filas de Poisson de tasa uno, $M\le\ell^P$, tiempo $M\lambda$ y $\lambda\asymp\ell$. Los intervalos $A,J$ tienen tamaños entre $H/4$ y $H$, márgenes $\ge c_0 M$ y hay $m$ filas libres a ambos lados de la frontera $f$ que los separa, con $A$ a la izquierda. Exigimos
$$
  \ell^{c_1}\le m\le H/4,\qquad m\le\ell^{6/5},\qquad
  H\le\min(\ell^{2-\zeta},M\ell^{-c_2}),\qquad
  \max J-f\le C_0 H ,
$$
con exponentes y constantes positivos fijos. Usamos $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $q_h=h/\ell$, $D=\sqrt\lambda$ y los presupuestos de [126, §§1 y 4] y [138, §1], en particular para algún $\eta>0$,
$$
          1\le b\le B\le d\ell^{-\eta},\qquad d\le s_m\ell^{-\eta}.
$$
Si $H\le\ell$, usamos los cargos nulos y $b=B=\lceil\ell^\xi\rceil$ con $0<\xi<1/4$ y $D\ell^\eta\le d$ de [136]. En ambos casos los cargos de los conjuntos vacíos son nulos. Escribamos $Q_H=\min(1,q_H)$.

Con el convenio de cero en inviabilidad de la raíz, para todo $\epsilon>0$,
$$
 \begin{split}
 |\mathbb E\delta(A,J)|\le C_\epsilon\ell^\epsilon
  \bigg[ &\frac{b s_H}{d^2} q_H(H^{-2/3}+\ell^{-5/6})\\
         &+\frac{b^2}{s_m} Q_H^2
              \left\{\left(\frac d{s_m}\right)^4+\frac{b s_H}{d^2}\right\}
                 + q_H Q_H H^{-1/3} b/s_m\bigg] .                  \tag{1}
 \end{split}
$$
El primer término emplea a la vez la selección de nodos y la suma a diferentes distancias de [151]. El resultado concierne al módulo de la media.

## 2. Una lista calculada sin las filas del grupo derecho

En la notación de [126] tomamos $p=\max J-f$ y $T=M\lambda$, de modo que $H/4\le p\le C_0H$. Retiramos las $p$ filas posteriores a $f$ y adelantamos la cara restante en $p\lambda$. En $[0,T-p\lambda]$ el perfil a maximizar es
$$
           R(x)=C(x)+F^{\rm ext}(x+p\lambda),
$$
donde $F^{\rm ext}$ es el libre posterior a $f+p$ hasta el tiempo $T$. El máximo es $\bar L$ en una raíz de $M-p$ filas de pendiente $\lambda$. Los dos márgenes de la frontera son macroscópicos. El test sólo usa los relojes de las primeras $f$ filas y de las posteriores a $f+p$.

Simultáneamente para cada corte relevante $x$ de la raíz completa, donde $C(x)+F(x)\ge L-20b$, se cumple salvo fallo arbitrario
$$
             |x-f\lambda|\le K w_M,\qquad R(x)\ge\bar L-K s_H.    \tag{2}
$$
En efecto, como en [12, (6)], con $K$ polilogarítmico, la duración de las $p$ filas después de ese corte en una cadena testigo es $p\lambda+u$, $|u|\le K w_H$, por [08, (2)] pues $b=o(s_m)$. La misma cota en las caras de tamaño proporcional a $M$ da el corredor. Los pesos libres en esas $p$ filas y duraciones son
$$
            p(\lambda+2D)+(1+1/D)u+O(Ks_H)
$$
por las colas simultáneas y Taylor en la duración comparable. En $F^{\rm ext}$ ese incremento temporal contribuye $-(1+1/D)u+O(Ks_H)$ por [07, (MC3)] en el corredor ampliado. Al comparar con la cadena obtenida del máximo de $R$ usando las $p$ filas a duración exacta $p\lambda$ resulta (2), con ambos lados en cada corte. En esa concatenación se puede usar el libre con los dos extremos excluidos en las $p$ filas, lo que sólo cuesta a lo sumo dos. Todos los cortes usados caben en los dominios por los márgenes y las mismas cotas de duración.

Consideremos la malla de nodos $x_j$ e intervalos $I_j$ de [126, §2], de paso $d^2$, y dos particiones auxiliares con orígenes deterministas de celdas de longitud $w_H$ trasladadas entre sí por $w_H/2$. En cada partición tomamos las celdas que intersectan un corredor fijo $|x-f\lambda|\le K_{\rm aux}w_M$ con $K_{\rm aux}$ mayor que el prefactor del corredor original, suficientemente grande para contener los nodos y todos los máximos de $R$ en la regularidad. Se incluyen ambos extremos de esas celdas interiores a la duración reducida. Asignamos cada nodo a una sola de las dos particiones y a una celda en la que esté dentro de la mitad central. Se resuelven los empates en favor de la primera partición. Los nodos asignados a cada celda son consecutivos. Para cada uno, $I_j$ está estrictamente dentro de la celda, por $d^2/w_H\le\ell^{-2\eta}$.

En cada partición por separado seleccionamos una celda si en su extremo izquierdo $R$ dista a lo sumo $K_1s_H$ del máximo de $R$ en los puntos de división de **esa partición** en el corredor, incluyendo todos los extremos de las celdas consideradas. Aquí $K_1$ es un polilogaritmo prefijado suficientemente grande. Sea $e_j^\circ$ el indicador para la celda asignada a $j$. Se verifican tres propiedades.

1. Si $I_j$ contiene un corte relevante, $e_j^\circ=1$ en la regularidad. En efecto por [07, (MC3)] en las dos caras, la oscilación de $R$ en una celda de cada partición es $\le K s_H$, por cancelación de las pendientes. Se usa (2).
2. El número de celdas seleccionadas en las dos particiones es $\le\ell^\alpha$ con fallo de potencia arbitraria, para cada $\alpha>0$. Por el mismo módulo y el corredor del máximo de $R$, todo extremo izquierdo seleccionado satisface $R\ge\bar L-K_2s_H$. Tomamos $\omega>0$ menor que $\min(c_2/4,\alpha/4)$ y cubrimos la duración reducida por celdas de ancho $w_H\ell^\omega\le w_{M-p}$. Por [119, (3)] con umbral $K_2s_H$ en esa caja, el número de estas celdas que contienen un extremo así es $\le\ell^{\alpha/2}$ con fallo arbitrario, por momentos de todo orden. En cada una hay $\le C\ell^\omega$ extremos.
3. En la desintegración de [125, §3] para el nodo $j$, el indicador $e_j^\circ$ es constante dados el exterior de $C$ en $I_j$, los terminales y los datos de la cara derecha. En efecto los puntos de la partición usada para **ese** indicador son exteriores a $I_j$. No se pide que estén fijos los indicadores de los demás nodos.

## 3. La suma seleccionada

Para los pesos de [125, (3)] del desplazamiento $g_1$ de [126], ponemos
$$
                \widehat S_u=\sum_{j\le u}e_j^\circ W_j.
$$
Para todo $\alpha>0$, salvo fallo arbitrario,
$$
                  \max_{u\le N}|\widehat S_u|
                  \le C_\alpha\ell^\alpha b s_H/d^2.               \tag{3}
$$
En efecto por [125, (5)] y Markov con potencias suficientemente grandes se acota la suma **sin** los indicadores en cada segmento de índices de longitud $\le 2+w_H/d^2$ por $C\ell^{\alpha/3}b s_H/d^2$, simultáneamente por unión polinómica. Aplicamos luego la propiedad 2 con $\alpha/3$. Cada celda aporta un segmento, recortado eventualmente en $u$. No se están estimando los momentos de los pesos condicionados en la selección.

Para el cambio de [125, (4)] multiplicamos ambos integrandos por $e_j^\circ$ en el término $j$. La comparación condicional y la cota de la media de $W_j$ de [125, §3] siguen valiendo, por la propiedad 3. De ahí también $|\mathbb E\widehat S_N|\le C_A\ell^{-A}$ para todo $A$. El indicador se calcula en la trayectoria original. En particular no se requiere que la lista se conserve si se alteran todos los nodos simultáneamente.

Repetimos entonces [126, §3]. En (6) de esa nota se puede insertar $e_j^\circ$ en la suma de los cambios de lectura, porque en la regularidad cada diferencia $\Psi_{j-1}-\Psi_j$ no nula requiere un corte relevante en $I_j$. La pérdida por nodos malos es la de [130, §6] para $H>\ell$ y la de [136, §3] si $H\le\ell$. En ambos casos, con pérdida arbitraria, es
$$
               \frac{b^2}{s_m}Q_H^2(d/s_m)^4 .
$$

Al usar el cambio de cada nodo y reemplazar las lecturas por la inicial, se tiene la identidad
$$
 \sum_j e_j^\circ W_j(\Psi_{j-1}-\Psi_0)=
       \sum_{k=1}^{N-1}(\widehat S_N-\widehat S_k)(\Psi_k-\Psi_{k-1}).
$$
Hay a lo sumo $\ell^\alpha$ diferencias no nulas salvo fallo arbitrario, cada una de módulo $\le2b$, por [119, (3)] a ancho $d^2$ y la detección de [126]. Su existencia exige $\mathcal E$ de [126, §2] y, para $H\le\ell$, también $Z_0(20b)$ y $Z_R$ de [136, §3]. Se usa [119, (2)] o [136, (4)] con $\iota=0$ y (3) de aquí. Resulta el precio
$$
                    \frac{b^2}{s_m}Q_H^2\frac{b s_H}{d^2}
$$
con pérdida arbitraria. Los errores en las excepciones se pueden tomar de potencia arbitraria porque todos los pesos, topes y números de operaciones son de tamaño polinómico. El cambio correspondiente a $A_0$ es nulo.

## 4. Ensayar el costo y la duración

Queda por estimar $\mathbb E[\widehat S_N\Psi_0]$ con $2\Psi_0=D_J-e_1$ en la regularidad y con $e_1$ el cargo determinista de [126, §1]. Por la media de la suma seleccionada podemos restar cualquier constante de tamaño polinómico, con error arbitrario. Al restar el término de duración se tiene, para todo $\alpha>0$,
$$
 \left|\mathbb E[\widehat S_N(V_J-\lambda |J|)]\right|
                 \le C_\alpha\ell^\alpha w_H Q_H b/s_m .           \tag{4}
$$

En efecto, en la identidad de [134, §2] con sólo el desplazamiento del nodo $j$ y $\Theta$ la duración centrada y truncada, se incluye el indicador $e_j^\circ$ por la propiedad 3. El cambio sólo puede detectarse en el suceso de [134, §2], y cuando $H\le\ell$ se conserva $Z_0(20b)$ como en [136, §3]. La suma de las cotas de módulos de los cambios no aumenta al incluir el indicador y se obtiene (4) por [134, (3)] con el factor de [136] en el segundo caso. Esto utiliza la activación para estimar los cambios de lectura, sin condicionarlos en su presencia. Como $|p'|\le C\ell^{-2}$ y $\kappa_D$ está acotado, (4) produce el último término de (1).

Por construcción, $\widehat S_N$ sólo lee relojes hasta $f$ y desde $f+p+1$ inclusive. Truncando en (3) y dividiendo por el tope se obtiene un test permitido por [151, (1)] con $l=f$, $g=f+p+1$. Los márgenes de potencia para el tamaño de $J$ se conservan reduciendo $c_1$ si es necesario. Como $|J|\asymp H$, se obtiene el primer término de (1), con pérdida arbitraria, para el producto con
$$
             D_J-\kappa_D p(\lambda)|J|
                        -\kappa_D p'(\lambda)(V_J-\lambda |J|).
$$
Aquí $p(\lambda)=(1+\sqrt\lambda)^{-2}$ se distingue del entero $p$ de §2. Después de fijar las pérdidas menores que $\epsilon$ se combinan las cotas y queda (1).
