# Revisión adversarial de [156] · Cambios sucesivos y duración

**Dictamen favorable bajo [155, (1)].** Revisé [156](156_cambios_sucesivos_en_una_malla.md), SHA-256 con prefijo f3a558366d172231. Tomo como hipótesis [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md), versión ebb068e2923cd977. Sólo la necesito en [156, §6] para el producto con el residuo centrado. No encontré una implicación inválida en (2)–(7) ni en el cierre de (1). La conclusión controla el módulo de la media en la ley original de una raíz determinista, para cada orden fijo $n$. La prueba no da uniformidad al hacer crecer $n$ con $\ell$.

## 1. Rango y particiones comunes

Conservo [152, §1](152_seleccionar_nodos_con_los_dos_exteriores.md) completo. En particular $p=\max J-f\in[H/4,C_0H]$, $H/M\le\ell^{-c_2}$ y quedan márgenes macroscópicos a ambos lados de las $p$ filas. Los cargos y presupuestos son los de [126, §§1 y 4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) con [138, §1](138_margenes_mas_alla_de_tres_medios.md) para $H>\ell$. Se usan cargos nulos con $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$, $d\ge\sqrt\lambda\,\ell^\eta$ para $H\le\ell$. Se mantienen $m\ge\ell^{c_1}$, $m\le\min(H/4,\ell^{6/5})$ y $1\le b\le B\le d\ell^{-\eta}$, $d\le s_m\ell^{-\eta}$. Así $20b/d$ y $20b/s_m$ pierden una potencia, también tras multiplicar por polilogaritmos.

Para $1\le r\le n$ sean $a=1,\ldots,r+1$ las particiones deterministas con orígenes espaciados $w_H/(r+1)$ módulo $w_H$. Pongo $d_i^a=1$ si $I_i$ evita todos los puntos de división de $a$, y cero en otro caso. Como $2d^2/w_H\le2\ell^{-2\eta}$, para $\ell$ grande cada índice excluye a lo sumo una partición, aun con los intervalos cerrados. Para una tupla $U$ de $r$ índices, $D_a=\prod_{i\in U}d_i^a$ satisface
$$
  1=\sum_a D_a\prod_{c<a}(1-D_c)
    =\sum_a\sum_{V\subseteq\{1,\ldots,a-1\}}
        (-1)^{|V|}\prod_{i\in U}\left(d_i^a\prod_{c\in V}d_i^c\right).
$$
Así, en cada sumando las restricciones se factorizan por índice. La selección aleatoria que se inserta después corresponde **sólo** a la partición $a$. Los puntos usados para todas sus comparaciones quedan fuera de cada $I_i$ admisible de la tupla. Esta propiedad simultánea es la que podría perderse eligiendo la partición por índice.

En [152, §2] la raíz reducida tiene $M-p$ filas de pendiente $\lambda$. El perfil $R$ en los puntos de división usa únicamente $C$ allí y la cara posterior desde $\max J+1$. Cada celda que contiene un corte relevante queda seleccionada por [152, (2)] y la oscilación $\le K s_H$ de [07, (MC3)](07_tres_brazos.md) tras cancelar las pendientes. La mitad central de una celda sólo se usaba para garantizar la inclusión de $I_i$, aquí exigida directamente. Se amplía el corredor determinista a todos los nodos y extremos de las particiones utilizadas. Para contar celdas sirve [119, (3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) en la raíz reducida con ancho $w_H\ell^\omega$ y umbral $K s_H$. Para $\omega>0$ suficientemente pequeño el ancho es $\le w_{M-p}$ y el cociente presupuesto sobre raíz del ancho pierde una potencia. Cada celda ampliada cubre $O(\ell^\omega)$ puntos de división. Resultan $\le\ell^{\alpha'}$ celdas seleccionadas salvo fallo arbitrario, para cada $\alpha'>0$.

## 2. Productos separados y cambio de medida

Fijados $a,V$, el peso filtrado es $z_i=W_i e_i^a d_i^a\prod_{c\in V}d_i^c$, con cero donde no esté definido el selector. [125, (5)](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) vale también para el subconjunto determinista admitido en cada segmento. Al separar por paridad, cada índice simple del desarrollo tiene todos los demás a distancia al menos dos. El argumento condicional de [125, §3] se mantiene. Por momentos y unión sobre segmentos de longitud $\le2+w_H/d^2$, la suma sin los $e_i^a$ cuesta $\le C\ell^{\alpha'} b s_H/d^2$ simultáneamente. Se suman luego los segmentos de las celdas seleccionadas. Por $|W_i|\le K b/d$ se obtiene
$$
  \sup_I\left|\sum_{i\in I}z_i\right|\le C\ell^{2\alpha'}T_H,\qquad
  \sum_i z_i^2\le K\ell^{\alpha'}(2+w_H/d^2)(b/d)^2
                       \le K'\ell^{\alpha'}T_H^2 .
$$
No se condicionaron los momentos en la lista. Estas cotas rigen también al fijar el primer índice y conservar los filtros originales en la cola.

Verifiqué la recurrencia de (2). En el producto de la suma simple por la de orden $u-1$ las tuplas permitidas aparecen $u$ veces. Para el índice extra $i$ de un producto prohibido, el menor vecino $j$ de la tupla antigua puede ser $i-1,i,i+1$. Si es $i+1$ hay que excluir $i-1$ a la izquierda. Si es $i-1$ se debe permitir $i+1$ a la derecha, pues éste puede ser el segundo vecino. Los límites $\min(j-2,i-2)$ y $j+2$ hacen ambas cosas y cubren la repetición $i=j$. Los dos intervalos restantes quedan sin restricciones cruzadas. La suma de los módulos de los pares extraídos cuesta a lo sumo $3\sum_i z_i^2$, de modo que la inducción con $D_0=C\ell^{2\alpha'}T_H$ da (2) al elegir $2n\alpha'<\alpha$.

Para (3) se fijan los terminales, las expulsiones, las alturas en las dos puntas, el exterior de $C$ y la cara derecha. En el tubo bueno de $i$, [124, (3)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) a tope $B$ y [125, §3] conservan el vector completo de desplazamientos y el perfil de entrada en $f-m$. Por ello son comunes los $W_j,\beta_j$ con $|i-j|\ge2$, aun si hay una punta compartida. Los selectores usados son exteriores por §1. Basta esta constancia sobre $\mathcal B_i$ porque $W_i$ y $\beta_i$ se anulan fuera. Cuando la masa condicional de $\mathcal B_i$ es positiva se puede representar cada multiplicador común por su media condicional restringida a $\mathcal B_i$ y normalizada por esa masa.

En (3) las dos cuentas interiores al activar $i$ son $a_i+v_{i-1}-g(x_i)$ y $n_i-a_i+g(x_i)$. Son las de la lectura anterior al reparto $a_i-g(x_i)$, también cuando hay ceros entre el segmento inicial y $i$. Se conserva la ley auxiliar exterior. Esto da el signo de (3) por [125, (4)]. Para $\Theta$ se aplica esa identidad a $\Theta/(K_0w_H)$ y se repone el factor. El costo sigue siendo de potencia arbitraria.

En (4) se desarrolla $1-\prod_{i\in U}e_i^a$ por inserciones sucesivas. Cada término contiene $1-e_i^a$ junto a $W_i$. En la ley original regular, $1-e_i^a=1$ excluye cortes relevantes en $I_i$. Los dos perfiles auxiliares de (3) se acoplan de modo que coincidan fuera de $I_i$ y ambos distan a lo sumo $b$ de $C$. Todos los máximos de las lecturas siguen siendo relevantes, incluido el último de la duración. La diferencia de (3) es entonces cero. En $\Delta_k$ se aplica esto por separado a las listas hasta $k-1$ y $k$. Si aparece $1-\beta_k$ vale $i\ge k+2$, y con $W_{k+1}$ vale $i\ge k+3$. Ambas distancias bastan. Se obtiene así la sustitución **en esperanza** y, usando la lectura uno, la media despreciable de cada suma seleccionada de orden positivo. El número de tuplas es polinómico para $n$ fijo.

## 3. Expansión y errores de activación

Por [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) y [126, (4)] se tiene $\delta(A,J)=2(\Psi_0-\Phi(C-g))$ en la regularidad. $R_0$ usa $\Psi_N$ en el último término. Para $H>\ell$ el desacuerdo exige nodo malo relevante y disjunción a la derecha, a precio $K(b/s_m)(d/s_m)^4$ por [130, §6](130_dos_cadenas_disjuntas_con_una_salida_comun.md). Sus márgenes se cumplen porque $d\ge\ell^\eta$ y $f-m,M-f$ son macroscópicos. Para $H\le\ell$ el desacuerdo exige $Z_1(20b),\mathcal E,Z_R$ de [136, §3](136_precio_de_dos_omisiones_en_la_malla.md). El factor adicional es $q_H^2$. En ambos casos $|\Psi_N-\Phi(C-g)|\le2b$.

Los mismos sucesos cubren $(1-\beta_k)\Delta_k\ne0$ porque $\psi=1$ en la regularidad. Para $\Delta_k\ne0$ se retira el requisito de nodo malo, manteniendo en el caso corto $Z_0(20b)$ y $Z_R$. En [119, (3)] con ancho $d^2$ y presupuesto $20b$ cada celda relevante afecta a un número acotado de $I_k$, incluyendo las puntas. Luego sólo hay $\le\ell^{\alpha'}$ pasos que pagar salvo fallo arbitrario. Tras (4) se usa (2) simultáneamente y se toma el módulo. El tope $2b$ por paso y las probabilidades de [119, (2)], [130, §6] y [136, (4)] dan (5), incluido $T_H^r$.

Para comprobar (6) se vuelve a los pesos originales antes de aplicar (3) en $k$. El coeficiente de $\Psi_0$ es $S_{r+1}$ por extracción del índice mínimo. El de $-\Delta_l$ es
$$
  \sum_{k=l+1}^N W_k S_r(k+2:)
       =W_{l+1} S_r(l+3:)+S_{r+1}(l+2:)\qquad(l<N).
$$
Para $l=N$ queda cero. La convención $S_0(\varnothing)=1$ incluye $r=0$. El vecino se paga con $K b/d$ después de (4), sin hacer cambio de ley en un índice adyacente a un multiplicador. Así, para $r<n$, el error al sustituir $R_r$ por $\mathbb E[S_{r+1}\Psi_0]-R_{r+1}$ cuesta
$$
 C_{\alpha,n}\ell^\alpha T_H^r L_H\big((d/s_m)^4+b/d\big).
$$
Con $T_H\le1$, se suman $n$ errores y se usa (5) para $R_n$. Esto deja exactamente los tres precios de (1) que multiplican a $L_H$.

## 4. Primera marca común y duración

En cada producto de orden $r\ge1$ para $S_r\Theta(C)$ en (4) se aplica (3) con $v=0$ al menor índice $i$. El cambio de lectura depende de $i$ y de la realización original, sin dependencia de la tupla restante. Ésta se suma **antes** de tomar módulos, con los filtros de esa misma partición, y cuesta $C\ell^{\alpha'}T_H^{r-1}$ por §2. La lectura de [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) toma el último máximo y después la canónica libre del sufijo. Al completar los dos sufijos con prefijos libres reales los déficits son $0$ y $\le2b$, por la perturbación de módulo $\le b$. Si hay marca común en la fila $f+t$, la cola desde justo después de la marca, todavía en esa fila, es óptima para el mismo problema en ambas cadenas. La elección de últimos cruces obliga a iguales salidas desde $f+t$ inclusive. Esto incluye el caso de varias marcas en la fila.

Pongo $u=\min J-f-1\ge m$. Con una marca común hasta $f+u$ las dos duraciones coinciden. Si la primera marca común está en $J$, tomo $h<t\le2h$ con $h=m,2m,\ldots$. Sean $z_a,z'_a$ las salidas de ambas cadenas en $f+a$. Se tiene $z_t=z'_t$ y $z_p=z'_p$. Para $a=u,t$, [08, (2)](08_geometria_minima.md) da
$$
  |z_a-z_0-a\lambda|+|z'_a-z'_0-a\lambda|\le K w_h
$$
porque $m\le u<t\le2h$ y $2b/s_m=o(1)$. Restando las estimaciones de $u$ y $t$ se cancela la diferencia de los cortes iniciales y queda $|z_u-z'_u|\le 2K w_h$. Es la cota de la diferencia de duraciones incluso si la marca está en la primera fila de $J$. El truncamiento es de Lipschitz uno. Sin marca común en las $p$ filas se usa $2K_0w_H$.

Si el primer encuentro está en $J$ hay disjunción en las primeras $h$ filas posteriores a $f$. Si no hubo encuentro hasta la salida de $J$, se toma $h=p$. Todas las bandas son deterministas, de altura al menos $m$ y con márgenes macroscópicos. Para $H\le\ell$ un cambio exige además $Z_0(20b)$ porque $g(x_i)>0$ y hay corte relevante en $I_i$. Es una condición de existencia con propiedad de prefijo en $f$, admitida por [119, (2)] en cada banda. [136, (5)] permite el presupuesto $20b\le d$. Así la probabilidad conjunta cuesta $C_\alpha\ell^\alpha Q_H b/s_h$ en ambos rangos. Los sucesos son de la raíz original, aun cuando la primera marca común dependa de auxiliares. La cota por la suma de sus indicadores ponderados vale para casi toda elección auxiliar en la regularidad original, que es simultánea en las cadenas y cortes de [08, (2)]. Después de promediar y contar los $I_i$ relevantes queda
$$
 \sum_{h=m,2m,\dots\le p} w_h/s_h+w_H/s_p
       \le C s_p+w_H/s_p\le C' s_H .
$$
Esto prueba (7). En este cobro sólo se usa una activación para $H\le\ell$.

## 5. Centrado y alcance final

En la regularidad $2\Psi_0=D_J-e_1$. La media despreciable de los productos seleccionados permite retirar $\mathbb E D_J-e_1$ y pasar de $V_J-\lambda|J|$ a $V_J-\mathbb E V_J$. (7) se probó también para cada sumando seleccionado de la inclusión y exclusión. Como $\kappa_D$ está acotado por [03, (7) y (13)](03_puente_todas_las_escalas.md), $p'=-1/(D(1+D)^3)$ y $\ell^{-2}w_H=q_H H^{-1/3}$, la parte de duración tiene el precio de [156, §6] con $T_H^{r-1}$.

Para el resto, cada suma seleccionada recortada y dividida por el tope de (2) es un test de [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) con $l=f$ y $g=\max J+1$. Los costos de prefijo se definen con su propio truncamiento incluso en inviabilidad. El test se calcula sin incluir indicadores de viabilidad o regularidad de la raíz. Se mantienen todos los márgenes de [155, (1)] porque $|J|\asymp H$. Al retirar el recorte y las excepciones bastan los momentos del total de marcas y los topes polinómicos. Se obtiene $C_{\alpha,n}\ell^\alpha T_H^r q_H(H^{-2/3}+1/s_H)$. Sumando en $1\le r\le n$ con $T_H\le1$ y usando §3 se verifica (1). La distinción entre media real y cargo determinista es esencial para esta aplicación.

Como contraste finito de índices comprobé en memoria los coeficientes formales de (6) y la partición por menor vecino de §2 para $1\le N\le16$, $0\le r\le7$, y la inclusión y exclusión para todo patrón de hasta $r$ particiones prohibidas con $1\le r\le10$. No aparecieron discrepancias. La justificación para todo orden fijo está en los argumentos anteriores.
