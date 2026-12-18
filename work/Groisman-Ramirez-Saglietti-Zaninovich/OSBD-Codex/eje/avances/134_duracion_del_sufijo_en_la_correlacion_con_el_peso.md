# Duración del sufijo en la correlación con el peso

**13 de diciembre de 2026.** El exponente $2/3$ de [133] requiere centrar las omisiones por la duración efectiva. Aquí se usa el propio cambio de un nodo para controlar la duración al multiplicarla por el peso de [125]. Así se puede reservar el factor de los momentos de la malla para el residuo con media pequeña.

## 1. Una suma de costos ensayada en las filas anteriores

Sean los datos de [133, §1] con $J$ de $H$ filas, $M\ell^{-c_2}\ge H\ge r\ge\ell^{c_1}$, $H\le\ell^{3/2}$, $c_2>0$ y $r\le c_0 M/20$. Además de $p,p',D$ de allí, usamos $\kappa_D$ de [03, (7)]. Si $Y$ lee sólo los relojes de las primeras $l$ filas, $|Y|\le1$, $l+r\le\min J$, entonces
$$
 \left|\mathbb E\left[Y\big\{
       D_J-\kappa_D p H-\kappa_D p'(V_J-\lambda H)\big\}\right]\right|
       \le C_\epsilon\ell^\epsilon q_H
                               (r^{-2/3}+\ell^{-5/6}) .           \tag{1}
$$
Se usa la convención de cero para la pérdida en inviabilidad como en [128].

En efecto [128, (3)] permite sustituir $D_J$ por $\sum_{i\in J}c_i$ con el último término de error. Para cada fila $i$ se tiene
$$
       |\mathbb E[(c_i-\kappa_D\mathbf1_{O_i})Y]|
                    \le C_\epsilon\ell^\epsilon/(\ell s_r).       \tag{2}
$$
Aquí hace falta la **prueba por fila** de [20, (3)] ya usada en [21, §5] y [123, §3], con $m=\lfloor r/2\rfloor$. El test de relojes se detiene antes de $i-1-m$. Para $m<\ell$, que no está en el enunciado de [20, (3)], precisemos los alcances.

* El anclaje de la prueba del prefijo en [04, §3] se toma $m$ filas antes de la fila privada. La inversión y la duplicación son deterministas. La escala de la mayor ventana en [20, §2] se elige con $\sqrt{H_{\max}}=s_m\ell^{-\rho}$ y la menor con $\sqrt{H_{\min}}=\ell^\rho$, con $\rho>0$ suficientemente pequeño según $c_1,\epsilon$. Se cumplen los márgenes respecto de $w_m,w_M$ y las longitudes crecen como potencias. La regularidad del extremo temporal y los estimadores de prefijos de [03, §3] mantienen sus hipótesis. En particular estos últimos no exigen que $H_{\min}$ exceda $\ell$.
* [20, (4)–(5)] sólo exige los márgenes de la fila en la madre y las restricciones de radio que acabamos de verificar. La prueba de [04, (R1)] usa [07, (MC3)] en dos perfiles de alturas proporcionales a $M$ y repartos en intervalos de longitud de potencia $\ll w_m$ con margen. Los mismos repartos conservan la marca de brecha de [20, (5)] con el aumento del umbral allí indicado.
* En [04, (R2)] se ensaya la disjunción en una banda de altura proporcional a $m$ y en [04, (R3)] se usa además el vecindario de radio $m/100$ para las anclas. [08, §§2–4] aplica en ambos casos para $m\ge c\ell^{c_1}$, porque los umbrales de disjunción y de retorno allí empleados divididos por $s_m$ pierden una potencia. Si en el retorno falta una de las anclas cercanas se conserva una banda de altura proporcional a $m$ sin encuentro. Si están las dos, el test de sustitución de [04, §4] se lee en el vecindario como antes. Los costos canónicos de una cara en [08, (4)] sólo usan el lado permitido. Se puede redondear el radio a un múltiplo entero fijo con factor de comparabilidad.

Por tanto se conserva el costo por radio $C_\alpha K\ell^\alpha(1+\sqrt{W/H'})/(\ell s_m)$ de [20, §2] para radios temporales consecutivos $H'\le W$, con $\sqrt{W/H'}\le\ell^{2\rho}$. La potencia del costo sin radio admisible es la de [20] por la cota de omisión de una fila en la madre. La elección de pérdidas pequeñas da (2), uniformemente en $i$. Como $r\le\ell^{3/2}$, se tiene $1/s_r\le r^{-2/3}$. Sumando (2) y usando [133, (1)] se obtiene (1).

## 2. Probar la duración en un solo nodo

Tomamos las hipótesis de [126, §§1 y 4] con exigencias previas vacías, $A=A_1$ a la izquierda y $J=B_1$ a la derecha. Pedimos que sean intervalos y ambas longitudes estén en $[H/4,H]$, con $H$ como en §1, y que haya por lo menos $m$ filas libres a cada lado de la frontera $f$. Suponemos $\ell^{c_1}\le m\le H/4$ y márgenes $\ge c_0M$ para los intervalos. En (1) se tomará $l=f$ y $r=\lfloor m/2\rfloor$, reduciendo $c_1$ y los márgenes si hace falta. En esta sección $b,B,d$ son los de [126] y $W_j$ los pesos de la malla de [125] para el costo centrado del grupo $A$. Con $S_N=\sum_j W_j$ se cumple
$$
      \left|\mathbb E[S_N(V_J-\lambda |J|)]\right|
                     \le C_\epsilon\ell^\epsilon w_H b/s_m .       \tag{3}
$$
En efecto para un perfil $Y_0$ en la frontera $f$ escogemos el último corte que maximiza $Y_0+F$, y desde allí la canónica del sufijo de las filas posteriores a $f$. Denotemos por $\Theta(Y_0)$ su duración en $J$ menos $\lambda |J|$, truncada en módulo a $L_H=K_0 w_H$ con $K_0$ polilogarítmico grande. Esta lectura se define para los perfiles por tramos del cambio de [125], con los dos lados de los saltos y el último extremo de la meseta en el lado que corresponda. Se puede extender por cero ante un dato no admisible. Es medible por maximización en las listas de cortes. No consulta la realización física a la izquierda de $f$ aparte del argumento funcional. Para $Y_0=C$ recupera la duración canónica por herencia y la regla de último cruce, y el recorte no actúa salvo fallo arbitrario por [08, (2)].

Si alteramos $C$ sólo en un intervalo $I_j$ de [125] en módulo $\le b$, todo maximizador está en la región relevante $C+F\ge L-20b$ de [126]. Si no hay tal corte en $I_j$ la lectura no puede cambiar. Y si los dos sufijos seleccionados tienen una marca común en las $m$ filas posteriores a $f$, sus colas desde esa marca son idénticas, por la regla canónica aplicada al mismo problema restante. En detalle, cada cola es óptima o se podría aumentar el peso. Entre las óptimas se puede reemplazar por la inferior conservando hasta la marca, así que ambas usan esa elección y los últimos cruces posteriores. El instante de entrada a $J$ también es posterior o igual al de la marca y queda determinado por esa cola, incluso si la marca es de la última fila previa a $J$. Por tanto una diferencia de $\Theta$ exige la disjunción de los sufijos en esa banda. Al anteponerles prefijos libres hasta sus cortes, se obtienen dos cadenas de déficit $\le2b$ en la raíz. Esto implica el suceso $\mathcal E$ de [126, §2].

Aplicamos [125, (4)] con funcional $\Theta/L_H$ y con desplazamientos nulos en todos los nodos salvo $j$. El peso de ese nodo no cambia, pues (3) de la misma nota usa sólo su propio desplazamiento. El primer término del cambio es $\Theta(C)/L_H$. La segunda trayectoria difiere sólo en $I_j$ y en a lo sumo $b$ en la regularidad. Por la detección anterior,
$$
    |\mathbb E[W_j\Theta(C)]|
       \le 2L_H\Pr(\mathcal E,\ I_j\text{ contiene un corte relevante})
                                                +O_A(\ell^{-A}).
$$
Sumamos esta desigualdad por [119, (3)] a ancho $d^2$, que permite limitar la cuenta de tales intervalos por $\ell^{\epsilon'}$ con fallo arbitrario. Como $\Pr(\mathcal E)\le K b/s_m$ y la retirada del recorte cuesta sólo errores arbitrarios por momentos, resulta (3). Aquí no se necesitó una estimación del tamaño de $S_N$ en una ley condicionada por los cortes.

## 3. Consecuencia para la interacción con signo

En [126, (3)] y su mejora [130, (9)] se puede sustituir
$$
       (b s_M/d^2)\mathcal D \quad\text{por}\quad
       (b s_M/d^2)q_H(m^{-2/3}+\ell^{-5/6})
                     +q_H H^{-1/3} b/s_m                         \tag{4}
$$
bajo las condiciones de §2. Precisamente, en el lado derecho final se conservan las pérdidas de potencia arbitrariamente pequeñas en todos los términos.

En efecto en [126, §3] para $A_0=\varnothing$ se toma $a_0=0$ y el desplazamiento es cero. En la otra aplicación se llega a $\mathbb E[S_N\Phi(C)]$ con $2\Phi(C)=D_J-e_1$ fuera de la excepción arbitraria, tomando $e_0=0$. Podemos sustraer cualquier constante de tamaño polinómico por [125, (4)]. Sustraemos también el término lineal de duración. Por (3) y $|p'|\le C\ell^{-2}$ su precio es
$$
               C_\epsilon\ell^\epsilon\ell^{-2}w_H b/s_m
                     =C_\epsilon\ell^\epsilon q_H H^{-1/3} b/s_m.
$$
El residuo se evalúa multiplicando (1) por el tope $\ell^{\epsilon'}\sqrt N\,b/d$ de [125, (6)] y tomando como test $S_N$ truncado y dividido por ese tope. Es legible en los relojes de las primeras $f$ filas y el truncamiento cuesta una excepción arbitraria por los momentos polinómicos. Como $\sqrt N\le K s_M/d$, resulta (4). Las comparabilidades de los tamaños permiten usar $H$ en lugar de $|J|$ en las cotas.

Se ha cambiado sólo el último producto de [126, §3]. Si se mejora por otro método el costo de los nodos malos en [126, (6)], la presente sustitución sigue siendo válida sin regularidad adicional dentro de las fibras de [125]. El uso de la duración del sufijo impide concluir una cota de orden $q_H m^{-2/3}$ para el costo sin corrección contra **cualquier** test.
