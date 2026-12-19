# Iteración de la comparación bilateral hasta todo exponente de altura menor que seis

**13 de diciembre de 2026.** Se itera el cambio de centro de [23] y la cota de incrementos de [22]. El enunciado que se pasa entre etapas exige las visitas de **todas** las filas. Las visitas de un intervalo dentro de una caja se controlan al restar una función afín de su duración efectiva. La referencia se mantiene fija al cambiar los extremos de la caja en una prueba de primera media.

## 1. Una etapa

Se usan los relojes, los dos lados en los tiempos de corte y los cuantificadores simultáneos de [08, §1]. Escribimos
$$
 q_h=h/\ell,\quad B_h=1+\sqrt{q_h},\quad s_h=\sqrt\ell h^{1/3},\quad
 w_h=s_h^2,\quad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.
$$
Sean $3\le P<6$ y
$$
                  P<Y<2+2P/3 .                                   \tag{1}
$$
En particular $Y<6$. Usamos $R=2^{\lfloor P\log_2\ell\rfloor}$. Bajo las hipótesis de [23, §1], incluido su caso de arranque para $P=3$, se tiene con el centro $v=v_R$ dado por [15, (1)]
$$
     \boxed{\quad |D_{\rm total}-H v(\lambda)|
                    \le C_\epsilon\ell^\epsilon B_H ,
                  \qquad 1\le H\le\ell^Y .\quad}                   \tag{2}
$$
Aquí $\lambda$ es la duración por fila. Para cada compacto de $\lambda/\ell$ en $(0,\infty)$, cada $\epsilon>0$, cada grado de ventana polinómica y cada $A>0$ fijos, la excepción simultánea en todas las cajas tiene probabilidad $\le C_A\ell^{-A}$. El centro es boreliano, pues se toma la esperanza de un funcional acotado de la palabra y los tiempos de una caja determinista. Satisface [22, (A)] por [23, (3)] con $d(\lambda)=\kappa p'(\lambda)$, $p(\lambda)=(1+\sqrt\lambda)^{-2}$.

Por [23, (4)–(5)] se dispone de (2) hasta $R$, del signo alto hasta $\ell^6$ y de la estimación de tiras en los cruces canónicos, todo ello con pérdida arbitraria. Fijemos
$$
 0<\eta<\min\left(\epsilon/2,\ 1/100,\
         (1-Y/6)/100,\ (1+P/3-Y/2)/100\right) .
$$
Supongamos (2) con pérdida $\ell^\eta$ hasta $R\le H_0\le\ell^Y$. Así está disponible [22, (D)] con $\theta=\eta$ hasta $H_0$. Las hipótesis de ventana y ampliaciones de compactos se preservan pidiendo la afirmación para todo compacto y toda ventana a cada paso, en número finito.

## 2. Recuperación de una primera media sin la pérdida fija

Sea una raíz determinista de $M\le H_0$ filas de pendiente $\lambda$, $J$ un intervalo determinista de sus filas y $\tau$ una referencia determinista tal que $|\tau-\lambda|/\ell\le K M^{-1/3}$, siempre en compactos comparables. El factor $K$ permite cualquier potencia fija del logaritmo. Para $T_J^\tau$ de [22, (1)] se tiene para cada $\alpha>0$
$$
             \mathbb E(-T_J^\tau)_+\le C_\alpha\ell^\alpha B_M .
                                                                    \tag{3}
$$
En inviabilidad se usa cero para la parte positiva. En efecto $d<0$ implica $(-T_J^\tau)_+\le C q_M$ sin restricciones del ambiente. Para $M\le R$ se usa [22, (2)] con pérdida arbitraria, disponible a esa altura, junto con [22, (3)].

Para $M>R$ usamos el árbol de [16, §2]. Dejamos bloques sucesivos de $R$ filas, juntando un eventual resto al bloque previo y repartiendo el grupo final en dos hojas de tamaños en $[R/3,R]$. En cada división del árbol partimos el número de hojas por mitades redondeadas. La profundidad es $O(\log M)$, las proporciones de las dos ramas son $\ge 1/9$ y las alturas de los padres son $\gtrsim R$. Usamos como extremos los cruces de la canónica de la raíz. Intersecamos $J$ con las filas de cada nodo, siempre con la referencia $\tau$.

Sea $U$ la suma de los $T^\tau$ de las hojas. Entonces para $\alpha'>0$ arbitrariamente pequeño se tiene salvo fallo de potencia arbitraria
$$
                         |U|\le C_{\alpha'}\ell^{\alpha'} B_M .    \tag{4}
$$
Las hojas no tocadas por $J$ cuestan cero. Las parciales, las irregulares finales y las que no tienen márgenes de $R$ filas en la raíz son en número acotado. Cada una se controla por [22, (2)] con altura máxima $R$ y pérdida arbitraria. En efecto por [08, (2)] su pendiente verdadera dista de $\tau$ en a lo sumo $K\ell R^{-1/3}$. Queda una tira, posiblemente vacía, de longitud $u$ múltiplo de $R$ y con todas sus visitas exigidas. Sus $T^\tau$ se suman como la suma de los defectos completos menos $C_\tau$ de [22, (1)] para la duración $V$ de la tira. Por [23, (4)] basta pasar en esa sustracción de $\lambda$ a $\tau$. Por (A), $|d'|\le C\ell^{-3}$ y $|V-\lambda u|\le K w_u$, el cambio en módulo es a lo sumo, para $\Delta=|\lambda-\tau|/\ell$,
$$
 C_\beta\ell^\beta q_u\rho(\Delta)
       +C K q_u\Delta u^{-1/3}\le C_\beta'K\ell^\beta B_u .
$$
Se usó $\Delta\le K u^{-1/3}$ y [22, (3)]. Tomar $\beta$ y las pérdidas anteriores suficientemente pequeñas da (4).

Se tiene $U-T_J^\tau=\sum X^\tau$ en el evento de viabilidad de todos los nodos por [22, (5)]. La viabilidad es simultánea salvo fallo arbitrario por la del costo completo y la regularidad de las pendientes. Por [22, (7)] aplicado a los padres de altura $H\gtrsim R$, con $q_H/s_H\gtrsim\ell^{1/2}$ y las convenciones de truncamiento en inviabilidad de esa nota,
$$
 \sum \mathbb E X^\tau\le
       C_\eta K\ell^{3\eta}\frac{q_M}{s_R}
       \le C_\eta' K\ell^{3\eta+Y/2-1-P/3} B_M=o(B_M).             \tag{5}
$$
En cada generación $\sum q_H\le q_M$. El signo de la potencia final usa (1). En la excepción se paga $Cq_M$ para la variable original. Esto prueba (3) con $\alpha$ arbitrariamente pequeño aunque la hipótesis simultánea use $\eta$ fija.

**Extremos en celdas.** Sea $v_b=2^{-8}$ y $J$ el centro de $M$ filas tras dejar $\lfloor v_bM\rfloor$ filas en cada extremo. Para $\ell^2\le M\le H_0$ y un par de celdas deterministas de longitud $\le w_M$ con diferencia de centros $M\tau+O_{\log}(w_M)$ se tiene
$$
     \mathbb E\sup_{x,y}(-T_J^\tau(x,y))_+
                 \le C_\alpha\ell^\alpha B_M .                    \tag{6}
$$
Se mantienen fijos $J$ y $\tau$. Se verifica la segunda recursión de [02, §2, (C)] con [07, (B3)]. Liberar los bordes exteriores de la testigo entre sus mismos cruces con el interior conserva la duración en $J$. Cuando hay encuentros en ambos bordes con los flancos, el argumento de la esquina de [02] conserva entre encuentros **todos los tiempos de cruce** que delimitan $J$, sus visitas y su duración. El déficit no aumenta al trasladar la testigo a los extremos de la geodésica de vértices. Si falta un encuentro se retira el borde ensayado, con los mismos datos de $J$ en la restricción, y de nuevo el déficit no aumenta. Por hallarse los bordes fuera de $J$ no se usa cota de variación de una duración escogida por el entorno.

En cada recorte la altura está en $[M/2,M]$ y la pendiente verdadera dista de $\tau$ en $O_{\log}(\ell M^{-1/3})$. Se aplica (3) para los vértices deterministas, con pérdida menor que $\alpha/2$. Los supremos son medibles por la partición finita en lados de marcas de [22, §1], incluyendo las fronteras de las celdas. El ensayo ampliado de tres caminos del borde retirado es independiente de los relojes en que se evalúa el supremo residual. Así los coeficientes y la iteración de [02, §2] no cambian, con tope $C q_M$ y costo polilogarítmico en (3), lo que da (6).
## 3. Subida de altura y localización de los cortes

Sea $0<\delta<\eta/100$, $0<\alpha<\delta/10$. Consideremos una caja de altura
$$
               H_0<H\le\min(\ell^Y,\ell^\delta H_0).
$$
Se usan partes enteras al tomar alturas de fila. Para el signo inferior basta una cadena $\gamma$ que visita todas sus filas, de déficit $b<H v(\lambda)\le Cq_H$. Se divide en $N=\lceil2\ell^\delta\rceil$ bloques de alturas equilibradas, y cada bloque se separa en su centro de márgenes $\lfloor v_b M\rfloor$ y los dos bordes, donde $M$ es su altura. Se itera en los bordes hasta la generación
$$
                  J_*=\left\lceil\frac{4\delta\log\ell}
                                      {\log(1/v_b)}\right\rceil,
$$
que se deja como hojas enteras. La generación $j$ tiene $N2^j$ nodos de alturas $\asymp H\ell^{-\delta}v_b^j$. Así $2^{J_*}\lesssim\ell^{\delta/2}$ y la partición fina de centros y hojas tiene $O(\ell^{3\delta/2})$ piezas de alturas en $[L,H_0]$, $L=cH\ell^{-5\delta}\ge\ell^2$ con una constante $c>0$. Todo corte que se usará es frontera de esas piezas.

Se fijan **todos** esos cortes de $\gamma$ y se optimizan libremente los interiores de las piezas. Sean $b'$ el déficit del resultado en la raíz y $\Delta$ el máximo de las distancias de las pendientes de las piezas a $\lambda$ dividido por $\ell$. Primero por [08, (2)] y $b\le C q_H$,
$$
 \Delta\le K L^{-1/3}+C\sqrt{b/(\sqrt\ell L)}
           \le K L^{-1/3}+C'\ell^{-3/4+5\delta/2}=o(1).
$$
Esto justifica usar (2) a la altura anterior en las cajas entre los cortes efectivos. En cada pieza de altura $u$ y pendiente $\mu$ el déficit ahorrado al liberar es al menos $u v(\mu)-C\ell^\eta B_u$. Al sumar, los términos lineales de (A) centrados en $\lambda$ se cancelan porque las duraciones se suman exactamente. Resulta
$$
 0\le b'\le C\ell^{\eta+3\delta/2}B_H+
             C_\alpha\ell^\alpha q_H\rho(\Delta),\qquad
 \Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell L)}.                   \tag{7}
$$
La segunda desigualdad usa [08, (2)] para la cadena ya liberada, con $b'\le b$.

Por [22, (3)], $q_H\rho(K L^{-1/3})\le C K'\ell^{10\delta/3}B_H$. El cuadrado del segundo término de la última cota de (7), multiplicado por $C_\alpha\ell^\alpha q_H$, es $\le C_\alpha'\ell^{\alpha-3/2+5\delta} b'$. El término lineal cumple
$$
 C_\alpha\ell^{\alpha-1/2}q_H\sqrt{b'/(\sqrt\ell L)}
 \le b'/4+C_\alpha'\ell^{2\alpha+5\delta}q_H\ell^{-5/2}.
$$
Como $H\le\ell^6$, el último sumando es $\le C_\alpha'\ell^{2\alpha+5\delta}B_H$. De ahí
$$
               b'\le C'\ell^{\eta+8\delta} B_H,\qquad
               b'/s_L\le \ell^{-\chi}                            \tag{8}
$$
para algún $\chi>0$ fijo. En efecto $B_H/s_H\le C H^{1/6}/\ell$ en este rango y $s_H/s_L\le C\ell^{5\delta/3}$.

Por [08, (2)] aplicado a la nueva cadena, las duraciones de nodos, centros y hojas de altura $M$ difieren de $\lambda M$ en a lo sumo $K w_M$, y los cortes de cada prefijo no vacío quedan a distancia $\le K w_H$ de las posiciones lineales. Los prefijos considerados tienen al menos $L$ filas. Son los tiempos de la testigo original. La prueba de (8) precede a la selección de las celdas de (6).

## 4. Amplificación simultánea

Se redondean ambos tiempos de la raíz a enteros, con error $\le1$, y se toma como $\tau$ la pendiente de esos datos. Por (A) y [22, (3)]
$$
        |C_\tau({\rm total},\lambda H)-H v(\lambda)|
                       \le C_\alpha K\ell^\alpha B_H.             \tag{9}
$$
En un nodo $U$ con los cortes de la testigo, centro $J_U$ y dos bordes $U_1,U_2$, sea $V_U$ su duración. Se tiene
$$
 \operatorname{def}(\gamma|_U)-C_\tau(U,V_U)
    \ge T_{J_U}^{\tau,U}
       +\sum_{i=1}^2\left(\operatorname{def}(\gamma|_{U_i})
                                 -C_\tau(U_i,V_{U_i})\right).     \tag{10}
$$
Aquí cada déficit se refiere al libre entre los extremos de la propia restricción. Al liberar los bordes en $U$ el déficit baja en la suma de los déficits de los bordes, se conservan las visitas y la duración del centro, y los términos afines son aditivos. Análogamente la suma de déficits en los $N$ bloques iniciales no supera el déficit total.

En una hoja de altura $M$ el término final de la iteración está acotado inferiormente por $-C\ell^\eta B_M$ por (2) a altura $H_0$, (A), [22, (3)] y la proximidad de su pendiente a $\tau$ en $K\ell M^{-1/3}$. El mismo tope en módulo para el $T$ del centro de un nodo interno es consecuencia de [22, (2)] en su altura. En ambos usos la proximidad se acaba de obtener en §3. Como $M\ge L\gg\ell$, se tiene $B_M/B_H\lesssim\sqrt{M/H}$. Las hojas sólo cuestan en total
$$
  C N 2^{J_*}\ell^\eta \ell^{-5\delta/2} B_H
                       =o(\ell^\eta B_H).
$$

Fijados los tiempos enteros extremos, las filas y la altura de la raíz, se cubren los posibles extremos de cada nodo interno de altura $M$ por
$$
          K(H/M)^{2/3}\le K'\ell^{10\delta/3}
$$
pares de celdas de tamaño $w_M$. La entrada está en un intervalo de radio $K w_H$ y luego la salida en uno de radio $K w_M$ por (8) y la regularidad de duración. El máximo de los supremos de (6) en esos pares, truncado en $C_1\ell^\eta B_M$, se denota por $X_U$. Domina $(-T_{J_U}^{\tau,U})_+$ en los tiempos efectivos en el evento anterior. Su definición sólo usa los datos deterministas y los relojes de $U$. Por (6),
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le C_\alpha K\ell^{\alpha+10\delta/3+\delta/2}B_H
         \sum_{j\ge0}(2\sqrt{v_b})^j
                     =o(\ell^\eta B_H/J_*).
$$
En cada generación las variables son independientes por filas, y el tope común es $C_2\ell^{\eta-\delta/2}B_H$. Por la estimación exponencial de [13, §3], cada suma por generación excede $\ell^\eta B_H/(3J_*)$ con probabilidad $\le\exp(-c'\ell^{\delta/2}/J_*)$. Esto admite la unión sobre todos los datos redondeados, las franjas y las generaciones. Se agregan los fallos arbitrarios comunes de las cotas previas. En (9)–(10) se obtiene
$$
                    b\ge H v(\lambda)-\ell^\eta B_H
$$
simultáneamente para los tamaños nuevos. No se condicionó a la cadena que elige los tiempos. El signo alto ya estaba disponible. Esto prueba (2) hasta la nueva altura con la misma pérdida fija.

## 5. Iteraciones y alcance

Se comienza en $H_0=R$ y se itera §§2–4 hasta $\ell^Y$ en número acotado de pasos, por ejemplo aumentando al menos por $\ell^{\delta/2}$ excepto al final. Eligiendo primero $\eta$ como en §1 se obtiene la pérdida arbitraria de (2). Se completa la etapa para toda ventana polinómica y toda pérdida antes de volver a [23].

Tomemos $P_0=3$ y $P_{i+1}=P_i+(6-P_i)/6$. Entonces $P_i<P_{i+1}<2+2P_i/3$, y $P_i\uparrow6$. La primera etapa usa el arranque de [23, §1] a partir de [16]. Para cada etapa siguiente, (2) de la precedente cubre el tamaño de bloque nuevo con el centro anterior, que ya satisface (A). Se aplica [23] en ese tamaño y se repite. Así para **todo $3\le P<6$ fijo** se dispone de [23] en $R_P$ y de (2) hasta todo $Y$ que cumpla (1). En efecto se puede detener la sucesión en cuanto su altura final cubre $R_P$, y usar el centro de esa etapa como previo para $P$. No se requiere un límite de las constantes al variar el número de pasos.

La prueba exige $Y<6$ en (8), en la separación de [22] y en la recuperación de la media (5). En $H\asymp\ell^6$ la razón $\sqrt{q_H}/s_H$ es de orden uno. Para estimar el defecto a mayor altura sin asegurar proximidad al libre en escala de fluctuaciones se estudiará por separado la curvatura global.
