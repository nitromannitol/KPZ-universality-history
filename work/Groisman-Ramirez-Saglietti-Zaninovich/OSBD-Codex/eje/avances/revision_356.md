# Revisión adversarial de [356] · Tasa de potencia del perfil y de la varianza

15 de diciembre de 2026. Revisión independiente de [356, §§1–5](356_tasa_de_potencia_para_el_perfil_y_la_varianza.md), SHA-256 `f3b5eb01426915af055a67b21b10d66cd0c38ee63a8944eeb59069676c091005`.

**Dictamen favorable.** Verifiqué (1)–(5) con las entradas ya revisadas de la línea del eje. Queda justificado un mismo $0<b\le1/20$ para el error de varianza y el primer costo de (3)–(5). La regularidad de $\Gamma_M$ se obtiene para cada $0<\lambda<2b/(1+2b)$ y la tasa en $W_1$ para cada $0<e_2<b/4$. No encontré una objeción matemática. Detallo por qué la tasa depende de separar los dos costos de la factorización y de agrupar las derivadas antes de estimarlas.

## 1. Ley, escalas y dependencias

Se trabaja en la ley ordinaria bilateral a época cero, con $r=Mp$ y $p$ determinista en un compacto negativo, admitiendo ampliaciones fijas en ese semieje. Las alturas físicas aparecen en diferencias, $\eta_i=h_{i-1}-h_i$ de media $r$, $f_i=1+\eta_i^+$ de media $j=v(r)\ge1$. Por [271, §1] y [282, (1)] hay constantes positivas uniformes que acotan por ambos lados $c'=M^2 v'(Mp)$. Con $c=v'(r)$, para los ensayos de [353]–[354] se pasa a
$$
 M_r=c^{-1/2}=M/\sqrt{c'},\qquad p_r=r/M_r\to-1.
$$
Esta segunda elección da velocidad reducida uno. Las alturas de inserción y las integrales de contacto siguen siendo físicas. El test en (4) usa en cambio $W_i=(h_{x_i}-h_0+r x_i)/(M\sqrt n)$, con la unidad $M$ original. Las comparaciones entre separaciones mantienen fijo el precio físico y por ende $M_r$. El cambio de precio en (1)–(2) se hace a $M$ fijo.

No hay circularidad en tomar [325, (1)] como entrada. [325, §§1–2] obtuvo la identificación de varianza por [305, §§2–4] después de verificar su hipótesis con [323, (1)] y [324, (1)], a la tasa anterior. La existencia del límite se prueba allí a precio fijo haciendo tender la longitud a infinito, para lo cual basta la banda de longitudes de [305]. De esas notas se obtiene
$$
 \mathfrak m_\infty=\lim_{d\to\infty}\mathfrak m_d
       =\frac{c\chi(r)}2=\frac{c'\Gamma_M(p)^2}2,\qquad
 0<c_0\le\Gamma_M(p)\le C.
$$
El límite con tasa de [354, §4] es el mismo por unicidad. En §5 de este informe doy además una verificación directa del coeficiente a partir de las masas.

Las otras entradas tienen el siguiente alcance.

* [353, §§3–4] mejora la localización en la ley marcada y el paso a listas exteriores. [354, (4)] mejora la comparación de la ley condicional de la etiqueta con su marginal **en media** en la escala inicial. La geometría de ambas pruebas sigue usando el reloj adaptado de [285, §§1–2] y [307]. No requiere la nueva aproximación a varianza límite.
* [355, (2)] admite intervalos de longitud $\le Dn$ y tests invariantes Lipschitz de listas finitas arbitrarias. Sus dos términos son $n^\Theta M^{-1}\|\Phi\|_2$ y $n^{\Theta+1/2+\epsilon}\sum_l\Lambda_l$, con $\Theta=7/20$. Es importante que no haya un factor $M$ en el segundo. La prueba pasa por [355, (1)] a duraciones físicas $\le D' M^2$, con $D'$ fijo capaz de cubrir $1/c$, y por [286, (2)–(3)], [304, (2)] y [278, (1)]. El refinamiento se detiene con ancho comparable a $\max(1,1/(cn))$. En la parte de ancho mayor que dos se usa $j-1=O(1/M)$. El número de refinamientos es $O(1+\log n)$ sin sumar hasta $\log M$ cuando éste es mayor. No se usa (3) de [356] en esa entrada.
* [304, (1)] proporciona el flujo, el retiro de $B$ y las masas en la ley de fondo sin inserciones. En la fuente N059 la retirada al pasado se hace para cada lista finita fija, antes de estimar los errores del límite. En el flujo la cota por cada par procede de integrar $m_i I_{ak}$ y en la unidad se pagan $2m_i^2$ en el contacto y los pesos por coordenada. La uniformidad hacia el eje es la de [304, §1] por [275, (2)]. Así las constantes resultantes no dependen de la cantidad de filas.

## 2. Factorización en dos costos

Se ordenan las dos filas de (3) sólo para aplicar la ley de contacto y se traslada la menor a cero. Es válido por la simetrización de [304], la estacionariedad de gradientes y la invariancia del test. Abrevio $\Lambda=\sum_i L_i$ y $A=\|\Phi\|_\infty$. Sea $Z_*=B_{0d}/(2I_{0d})\in[0,1]$ en la ley $\nu_d$, $G$ el dato exterior de [322, §1] al índice $j_0=\lfloor 2\log_2 d/5\rfloor$ con el radio fijo de [354]. Por [354, (4)] y la fórmula de capas para el test de la etiqueta con valores en $[0,1]$,
$$
 \mathbb E_{\nu_d}\big|\mathbb E_{\nu_d}(Z_*\mid G)
                             -\mathbb E_{\nu_d}Z_*\big|\le C d^{-e}.
$$
Por tanto toda $\widehat\Phi$ medible en $G$ y de módulo $\le A$ satisface
$$
 |\operatorname{Cov}_{\nu_d}(Z_*,\Phi)|
 \le C d^{-e} A+\mathbb E_{\nu_d}|\Phi-\widehat\Phi|.
$$
No se pide control uniforme para cada exterior, ni independencia de las dos variables bajo $\nu_d$.

Rehice la aproximación de [324, §2] sin normalizar por el paréntesis de [324, (1)].

1. Por [353, §3] la lista de las celdas que tocan $d\le -u_*\le d^2$, $|i-u_*|\le d^{3/2}$ cubre la marca salvo costo $C d^{-\kappa}$. Son a lo sumo $C d^4$ celdas por las dimensiones de esa zona y los dos pasos de [318, §1] mayores o iguales a uno. En cada celda de la lista $S=2^{j_0}\asymp d^{2/5}$, $t_+-t_-=4S$ y $d/2\le-t_+\le2d^2$ para $d$ grande.
2. Se ancla el perfil inferior a cero en una fila fija y se sustituye el superior por el inferior más $4jM_r^2 S$. Se mantienen los relojes posteriores. La entrada artificial tiene los mismos gradientes que la inferior y está determinada por el exterior, por causalidad de [306]. Para tests enteros la extensión de [324] por un desplazamiento uniforme común antes de tomar pisos preserva los costos por coordenada, la cota $A$ y la invariancia por constantes reales. Se pone el test artificial a cero fuera de la lista.
3. A celda determinista en ley ordinaria, ambos perfiles del corte superior tienen gradientes de equilibrio y son conjuntamente independientes de los relojes posteriores. En [282, (4)] se usa $T=-t_+$, paso $h=1/(2B_T)$ en las unidades de $M_r$. Vale $T w_h\le4B_T^2=h^{-2}$ por monotonía y definición del reloj. El radio $4R_T\le C d^{4\Theta}$ y la característica $y+t_+$ para $|y|\le d^2$ permiten restringir los orígenes a $|z|\le d^4$ salvo fallo de cualquier orden inverso. En esas filas la diferencia de las entradas es un incremento centrado físico de duración $4M_r^2 S$, de norma $q$ a lo sumo $C_q M_r d^{1/5}$ por [278, (1)].
4. El nuevo umbral $M_r d^{1/4}/2$ deja un factor $d^{1/20}$ antes de Markov. Para las entradas basta pagar $C_q d^{8-q/20}$ por todas las celdas y filas. Para los orígenes se pagan $O(d^6)$ consultas con cola arbitraria. Aumentando el orden **fijo** se logra fallo conjunto $\le C d^{-2}$, por ejemplo con $q=300$. Los máximos restringidos comparten los mismos premios futuros, luego el error terminal en todas las filas de destino es a lo sumo ese umbral. En esta unión se cobran las filas posibles una sola vez, independientemente de las repeticiones del test.
5. Se traslada el fallo de altura sobre la lista por [306, (3)] a $l=\lceil\log_2 d\rceil$. Las operaciones están entre los cortes y conservan el perfil inferior y los relojes posteriores al superior. La contracción mantiene el estado antes de insertar y las dos inserciones alteran las alturas reales en a lo sumo $l$, cota mantenida por la evolución posterior. Como $l<M_r d^{1/4}/2$, un error marcado mayor que $M_r d^{1/4}$ fuerza el fallo ordinario anterior en alguna celda de la lista. Se usa un único evento de llegada. El costo es $\le C(l^3 d^{-2}+e^{-c_1l})\le C d^{-\kappa'}$ por [306, (1)]. Una renovación de tres filas sin control del cambio de alturas no justificaría este paso.

Se concluye $\mathbb E_{\nu_d}|\Phi-\widehat\Phi|\le C(d^{-\kappa}+d^{-\kappa'})A+M_r d^{1/4}\Lambda$. Por [304, (1)] y [306, (1)],
$$
 \begin{aligned}
 2\mathfrak m_d\,\mathbb E_{\nu_d}(Z_*\Phi)
     &=j\mathbb E\Phi+O(\Lambda),\qquad
 2\mathfrak m_d\,\mathbb E_{\nu_d}Z_*=j,\\
 \mathbb E[\mathcal I_{0d}\Phi]-\mathfrak m_d\mathbb E\Phi
     &=-\frac{2\mathfrak m_d^2}{j}
                  \operatorname{Cov}_{\nu_d}(Z_*,\Phi)+O(\Lambda).
 \end{aligned}
$$
El signo menos y el factor dos salen al despejar la diferencia de medias. Se usa $j\ge1$, $\mathfrak m_d\le C$ y $|\mathfrak m_d-\mathfrak m_\infty|\le C d^{-e}$ de [354, §4]. Esto da (3) con $b=\min(e,\kappa,\kappa',1/20)>0$. Para $d$ acotado basta la masa acotada. No se ha multiplicado $M\sqrt d\,\Lambda$ por la potencia lenta del fallo.

## 3. Transporte y flujo para $m$ arbitrario

Con $A_i=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z$, $s_i=\operatorname{sgn}(x_i)$ y $u_{ia}=-s_i{\bf1}_{A_i}(a)$, el telescopado de $\eta$ da exactamente $W_i=-s_i Y(A_i)/(M\sqrt n)$ en ambos semiejes. La fila anclada da $W_i=0$ y $A_i$ vacío. Para cada $i$ escribo $\Phi_i(h)=\phi_i(W)$ y uso una lista de **filas distintas** que incluye la fila ensayada $a$, el ancla y todas las posiciones consultadas. Con
$$
 d_{lk}={\bf1}_{x_k=l}-{\bf1}_{0=l},\qquad \sum_l |d_{lk}|\le2,
$$
se tiene
$$
 \partial_{h_l}\Phi_i=\frac{1}{M\sqrt n}\sum_k d_{lk}\partial_k\phi_i(W),
 \quad \sum_l L_l(\Phi_i)\le\frac{2 C_1(\phi_i)}{M\sqrt n},
 \quad \sum_{l,z}\|\partial_{h_lh_z}\Phi_i\|_\infty
                      \le\frac{4 C_2(\phi_i)}{M^2 n}.
$$
Se anulan directamente las dos contribuciones de cada $x_k=0$. Repetir $x_k$ sólo repite los términos que ya están en las sumas de derivadas. El test es invariante aunque $\phi_i$ no lo sea en sus propios argumentos.

Por [355, (2)] el error de sustituir $\mathbb E W_i\phi_i(W)$ por $-s_i\mathbb E X(A_i)\Phi_i/(cM\sqrt n)$ es a lo sumo
$$
 \frac{C_D}{c'}\left(
       n^{\Theta-1/2}\|\phi_i(W)\|_2+
       n^{\Theta-1/2+\epsilon} C_1(\phi_i)\right).
$$
Con $\epsilon=1/50$ la segunda potencia es $-13/100$, con margen $1/200$ frente a $-1/8$. Las potencias de $M$ se cancelan en los dos términos. El resto de flujo por fila cuesta $4C C_2(\phi_i)/(M^2 n)$ por [304, (1)]. Su suma en $A_i$ dividida por $cM\sqrt n$ cuesta $C_D C_2(\phi_i)/(M\sqrt n)$. El error de la integral terminal frente a $f_a\Phi_i$ es a lo sumo
$$
 \frac{\mathbb E f_0^2}{2M\sqrt n}\sum_k |d_{ak}|\,
                                     \|\partial_k\phi_i\|_\infty .
$$
Aquí se suma primero en $a$ usando $\sum_a|d_{ak}|\le2$. Tras dividir, la cota es $C C_1(\phi_i)/n$. Estos costos suman $O_D(n^{-1/8}V(\phi))$.

Queda la contribución de primer orden. La orientación del flujo es $\operatorname{sgn}(a-l)$ con la fila del salto en primer lugar. Con $J_{al}(F)=\operatorname{sgn}(a-l)\mathbb E[\mathcal I_{al}F]$ y diagonal nula, la linealidad da
$$
 \frac1{c'n}\sum_{a,k}
        [J_{a,x_k}(F_{ak}(W))-J_{a,0}(F_{ak}(W))],
 \qquad F_{ak}=\sum_i u_{ia}\partial_k\phi_i.
$$
El factor resulta de $1/(cM\sqrt n)$ por $1/(M\sqrt n)$. El mismo $F_{ak}$ reúne los índices $i$ antes de estimar el error. En particular se suman sobre $a$ sólo los sitios de la unión de los intervalos, contenidos en $[-Dn,Dn]$.

## 4. Distancias, orientación y fronteras

Para cada $k$ y cada $l=x_k,0$ hay a lo sumo dos sitios $a$ por distancia $d>0$. Para $d<n^{2/3}$ basta $\mathfrak m_d+\mathfrak m_\infty\le C$. El error total después de dividir es $\le C n^{-1/3}U(\phi)$. La diagonal no aporta nada.

Para $d\ge n^{2/3}$, toda fila del test dista de la menor del par a lo sumo $2Dn\le d^2$ a $n$ grande, y $d\le2Dn$. La suma de los costos Lipschitz de $F_{ak}(W)$ en alturas físicas es a lo sumo
$$
 \frac2{M\sqrt n}\sum_{i,j}|u_{ia}|\,\|\partial_{kj}\phi_i\|_\infty .
$$
Al aplicar (3) y sumar los dos tipos de error usamos por separado
$$
 \sum_{a:\,a\ne l} d^{-b}\le C_D n^{1-b},
 \qquad
 \frac1n\sum_{a:\,a\ne l}\frac{d^{1/4}}{\sqrt n}
                   \le C_D n^{-1/4}
$$
sobre la unión de los intervalos. En el primero se conserva $\sup_a\|F_{ak}\|_\infty$, en el segundo se usa $|u_{ia}|\le1$. El precio es $C_D(n^{-b}U+n^{-1/4}V)$, sin multiplicar por $m$ la primera suma. En particular no se usa una comparación para listas de diámetro arbitrario a distancia $d$ pequeña.

Para $t\in\mathbb Z$, $\operatorname{sgn}(t)=|t|-|t-1|+{\bf1}_{t=0}$. La parte de diferencias al sumar en el intervalo orientado desde cero hasta $x_i$ es la diferencia de $|t-x_k|-|t|$ entre sus extremos, con el signo de $u_{ia}$. Resulta
$$
 \sum_a u_{ia}[\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)]
 =|x_i|+|x_k|-|x_i-x_k|
       -s_i({\bf1}_{A_i}(x_k)-{\bf1}_{A_i}(0)).
$$
El borde es a lo sumo uno en módulo. Si $x_i<0<x_k$ vale $-1$, mientras para $x_i>0>x_k$ vale cero. Para $x_i=x_k\ne0$ el total es $2|x_i|-1$ en ambos signos. Comprobé además la identidad por suma directa en los 40401 pares de $[-100,100]^2$ enteros. Hubo 20100 correcciones $-1$ y 20301 nulas. Es un control finito complementario al telescopado.

Tras pagar $C n^{-1}V$ por el borde queda la matriz $\Sigma$ de la nota, ya que $\mathfrak m_\infty/c'=\Gamma^2/2$. Es la covarianza bilateral de dos ramas brownianas independientes en las posiciones $x_i/n$. Se obtiene (4), incluidas repeticiones, signos opuestos y posiciones ancladas.

## 5. Varianza y Hölder en el precio reducido

Para $m=1,\ x_1=n$ y $\phi(w)=U\psi(w/U)$, $U\ge1$, las dos normas de derivadas son acotadas uniformemente y $|\phi(w)|\le C|w|$. Por [282, (2)] el término de segunda norma de $V$ es uniforme. Al retirar el corte por dominación queda $\mathbb E W_1^2=\Gamma^2+O(n^{-b})$. El centro es cero por la media del gradiente y $b<1/8$.

Como comprobación independiente del signo, tomo $Y=h_0-h_n-rn$ en [355, (2)] para $A=(0,n]$, con suma de costos dos y $\|Y\|_2\le C M\sqrt n$. En [304, (1)] para el test $Y$ se pueden usar los mismos recortes suaves y pasar al límite con lista fija. La segunda derivada es $O(U^{-1})$ y el término terminal está dominado por $C f_a(|Y|+f_a)$, integrable. En $1\le a<n$ se obtiene $\mathbb E[(f_a-j)Y]=\mathfrak m_a+\mathfrak m_{n-a}$. En $a=n$ la integral terminal vale $f_nY-f_n^2/2$, por lo que al despejar se **suma** $\mathbb E f_0^2/2$. De ahí
$$
 c'n\,\mathbb E W_1^2=c\operatorname{Var}Y
 =2\sum_{a=1}^{n-1}\mathfrak m_a+\mathfrak m_n
     +\tfrac12\mathbb E f_0^2+O(n^{\Theta+1/2+1/50}).
$$
Por [354, §4], con el mismo $b$ o uno menor, $|\mathfrak m_a-\mathfrak m_\infty|\le C a^{-b}$. Dividir por $c'n$ recupera el coeficiente y la tasa incluso partiendo sólo del límite de masas. Así se puede identificar $\chi$ haciendo crecer $n$ a precio fijo sin presuponer el nuevo error del perfil.

Para $p,z$ a la misma unidad $M$, el orden de los gradientes y sus medias dan costo $n M|p-z|$ en primera norma para la diferencia de las sumas sin centrar, más el mismo costo por los centros. La división por $M\sqrt n$ da $2\sqrt n |p-z|$. El cuadrado truncado en $n^{2\xi}$ tiene constante $2n^\xi$. El error de truncar cada cuadrado es $\le C_q n^{-\xi(q-2)}$ eligiendo $q>2+b/\xi$ fijo en [282, (2)]. Por el piso de $\Gamma$,
$$
 |\Gamma_M(p)-\Gamma_M(z)|
       \le C_\xi(n^{-b}+n^{1/2+\xi}|p-z|).
$$
Para $0<\Delta=|p-z|$ pequeño se toma $n=\lceil\Delta^{-1/(b+1/2+\xi)}\rceil$. Se obtiene $b/(b+1/2+\xi)$ y por elección de $\xi>0$ cualquier $\lambda<2b/(1+2b)$. Para precios separados basta la cota superior uniforme, y en igualdad no hay error. Los umbrales según el orden solicitado se fijan antes de variar los precios.

## 6. Interpolación gaussiana y norma uniforme

Tomo $Z$ independiente de $W$ con la covarianza $\Sigma$. Para $V_t=\sqrt t\,W+\sqrt{1-t}\,Z$ la derivada de $\mathbb E G(V_t)$ en $0<t<1$ es
$$
 \frac1{2\sqrt t}\sum_i\mathbb E[W_i\partial_iG(V_t)]
 -\frac1{2\sqrt{1-t}}\sum_i\mathbb E[Z_i\partial_iG(V_t)] .
$$
La segunda suma con su factor es $-\frac12\sum_{ik}\Sigma_{ik}\mathbb E\partial_{ik}G(V_t)$ por integración gaussiana por partes. Basta una raíz de la matriz de covarianza, también cuando es singular. En el primer término se fija $Z$ y se aplica (4) con los tests de §5 de la nota. La independencia conserva la ley ordinaria de $W$. El término principal cancela exactamente la segunda suma por la derivada $\sqrt t\,\partial_{ki}G$. Los errores se controlan por
$$
 U(\phi)\le\sqrt t\sum_k\sup_a
         \left\|\partial_k\sum_i u_{ia}\partial_iG\right\|_\infty,
 \qquad V(\phi)\le C_1(G)+\sqrt t C_2(G)+t C_3(G).
$$
Se dividen por $2\sqrt t$. Todos los coeficientes son integrables, incluidos los de la derivada antes de cancelar por las primeras normas finitas a cada $m$. Esto verifica (5).

Sea $P=\lceil n^\rho\rceil$ con $0<\rho<1$. Una malla admisible usa cero y los sitios $\pm\lceil kn/P\rceil$ para $1\le k\le\lceil DP\rceil$. Sus coordenadas divididas por $n$ cubren $[-D,D]$ desde fuera y el paso es $\le1/P+1/n$. Se aplica (5) con $D+1$. En el perfil de [282], [279, §3] con $M_r\asymp M$ da a orden $q$ fijo
$$
 \left\|\frac{S_p(nx,0)-S_p(ny,0)}{\sqrt n}\right\|_q
             \le C_q |x-y|^{1/2}.
$$
La traslación y la lectura hacia la izquierda dan la misma cota en ambos sentidos. Por debajo del paso $1/n$ se parte en a lo sumo dos tramos lineales, cada uno con costo $O_q(\sqrt n\,|x-y|)$. Para el browniano se usa la cota superior de $\Gamma$. El máximo a paso diádico $2^{-k}$ en el compacto ampliado cuesta $C_{D,q}2^{-k(1/2-1/q)}$ en primera norma. La suma con peso $2^{k\gamma}$ converge para $1/q<1/2-\gamma$, suficiente para el costo $C_{D,\gamma}P^{-\gamma}$ de interpolar.

El test 1-Lipschitz en supremo se corta por valores y se compone con la interpolación de todas las ordenadas, aun las que no valen cero en el ancla. Esta composición es 1-Lipschitz en supremo porque cada valor interpolado es una combinación convexa. Con una densidad producto de soporte en el cubo de radio $\delta=P^{-1/2}$ el costo de suavizar es $\le\delta$ sin dependencia adicional de $m$. Para $j=1,2,3$, una diferencia incremental de la función compuesta y las otras $j-1$ derivadas sobre la densidad dan $C_j(G)\le C_j' m^j\delta^{1-j}$. Si se repiten índices se usa la derivada del orden correspondiente de un solo factor.

El punto nuevo para la primera suma de (5) es fijar la **dirección completa** $u_a=(u_{ia})_i$. Su norma suprema es a lo sumo uno. El cociente incremental del test en dirección $u_a$ está acotado por uno a cada paso. Aplicándole tras convolución una derivada en $k$ se obtiene cota $\|\partial_k \varrho_\delta\|_1\le C/\delta$ para la densidad producto $\varrho_\delta$. El límite del cociente existe para la convolución suave. Así la primera suma lleva $m/\delta$, en lugar de cobrar cada par de índices por separado. Esta justificación no precisa derivabilidad del test original, ni un supremo condicionado en $W$.

Al pasar el corte de valores a infinito, los tests se dominan en ambas leyes por la norma del camino al imponer valor cero en el camino nulo. Las cotas del suavizado son independientes del corte. Con $m\le C_D P$ el costo total por dualidad de Wasserstein es
$$
 C_{D,\gamma}\left(P^{-\gamma}+P^{-1/2}
              +n^{-b}P^{3/2}+n^{-1/8}P^4\right).
$$
Los márgenes para un exponente $e_2>0$ son $2e_2<2(b-e_2)/3$ y $2e_2<(1/8-e_2)/4$, equivalentes a $4e_2<b$ y $9e_2<1/8$. La segunda deja incluso margen $1/80$ en $1/8-9e_2$ al poner $e_2=1/80$, extremo superior permitido por $b/4\le1/80$. La primera exige la desigualdad estricta de la nota. Elegidos $\rho$ entre esas fronteras y $e_2/\rho<\gamma<1/2$ se obtiene la tasa pedida a $p$.

Para $|z-p|\le n^{-1/4}$ aplico lo anterior en el compacto ampliado a $z$, con su propio centro $Mz$. Usando el mismo browniano para las dos amplitudes, la diferencia cuesta $C_{D,\lambda}n^{-\lambda/4}$. Se puede elegir $4e_2<\lambda<2b/(1+2b)$ pues $4e_2<b<2b/(1+2b)$. Resulta (2) en norma uniforme. El supremo de (2) es sobre distancias entre leyes para parámetros deterministas. No se afirmó un acoplamiento simultáneo de todos los precios elegidos después de observar el ambiente. Tampoco se fuerza el exponente extremo $e_2=b/4$.

## 7. Fuentes y versiones

Los prefijos siguientes son SHA-256. Se cotejaron los alcances usados en la demostración, sin repetir las pruebas completas de los insumos con dictámenes previos.

* **Equilibrio y escala**. [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md) `87629ecc0263d104`, [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md) `c7842253db8d9aeb`, [275, (2)](275_contacto_exponencial_uniforme_a_todas_las_edades.md) `8cf7e13da53c7a22`, [278, (1)](278_corriente_browniana_en_toda_duracion_divergente.md) `5fa9c61ca189ef26`, [279, §§1, 3](279_viaje_uniforme_y_perfil_browniano_sin_grado.md) `4f5f067faf61517a`, [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md) `3d1fa026e6cc9e0e`, [285, §§1–2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) `4357eff51d482a00`, [286, §2](286_cotas_simultaneas_de_tramos_con_reloj_variable.md) `e6572efdd3fd8256`.
* **Flujo y trayecto de identificación previo**. [304, §§1–2](304_transporte_de_ventanas_a_precios_reducidos.md) `570a3d53be911229`, [305, §§1–4](305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md) `b475554bbd3bd301`, [323, (1)](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md) `55afe5052117095f`, [324, §§1–3](324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md) `2673da7a335c1002`, [325, §§1–3](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) `9c3bed007210d13f`.
* **Celdas y cambio de ley**. [306, §§1–2](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md) `0694ac8c487c7e4c`, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md) `06e004084e229077`, [318, §§1, 5](318_las_celdas_y_sus_datos_exteriores.md) `32f6ab8406b10f66`, [322, §1](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md) `3e976362cd99989f`.
* **Entradas recientes**. [353, §§3–4](353_tres_filas_para_transferir_la_frecuencia_de_los_exteriores.md) `7d1b081c41fe09dd`, [354, §§1, 4](354_prolongar_el_empalme_y_comparar_areas_a_tasa_de_potencia.md) `726899f860164c9b`, [355, §§1–4](355_actividad_integrada_y_transporte_puntual_en_todas_las_escalas.md) `1f1f389a1cc91c12`.
* **Dictámenes favorables correspondientes**. [rev353, dictamen](revision_353.md) `44668ba03678e770`, [rev354, dictamen](revision_354.md) `328a3f0e5084ce15`, [rev355, dictamen](revision_355.md) `91eba79580df3e69`.
* **Densidad fija en sólo lectura**. [N059, Flujo, Unidad y Masas](../../avances/auditoria_kpz/prueba/17_contactos.md) `054ba929901b8b99`, [N060, §§3–4](../../avances/auditoria_kpz/lecturas/flujo.md) `9e7821466d55b431`, [N219, §§6.2–6.3, 7.1](../../avances/auditoria_kpz/lecturas/potencia.md) `b6560cef93dbce3f`, [N235, §§2–3, 6, 7.1](../../avances/auditoria_kpz/lecturas/transporte_puntual.md) `a8d33bae0861f05e`.

N060 verifica N059 y N235 verifica los pasos de N219. Como precisión bibliográfica, los §§2–3 de N235 citados en [356] comprueban la ruta puntual y gaussiana con la tasa anterior. Su §6 trata expresamente la variante de potencia de N219 y su §7.1 el recorte de cuadrados para el precio. Puede añadirse esa referencia. Los costos uniformes en el eje y la mejora por la dirección completa se justifican en [356] con sus propios insumos. El uso de las notas de densidad fija no extrapola al eje constantes uniformes sólo en compactos interiores de precios físicos.
