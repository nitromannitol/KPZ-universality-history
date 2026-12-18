# Tasa de potencia para el perfil y la varianza

**15 de diciembre de 2026. Objetivo B.** Agrupamos las derivadas en direcciones de norma uno antes de quitar el sesgo de cada contacto. Así, el error de potencia más lenta no lleva el número completo de pares de argumentos del test.

## 1. Ley y estimaciones

En las unidades de [282, (1)] y [325, (1)] usamos el equilibrio ordinario bilateral a $r=Mp$, $c=v'(r)$, $c'=M^2 c=C_M(p)$, $j=v(r)$, con $p$ en un compacto negativo y las ampliaciones habituales. Sea $\Gamma=\Gamma_M(p)=\sqrt{\chi(r)}/M$. Se usan alturas físicas $h$ en la época cero y el perfil reducido centrado $S_p(i,0)=(h_i-h_0+ri)/M$ con interpolación lineal. Para algún $0<b\le 1/20$ se tiene
$$
 \boxed{\begin{aligned}
  \left|n^{-1}\operatorname{Var}(S_p(n,0))-\Gamma^2\right|
      &\le C n^{-b},\\
  |\Gamma_M(p)-\Gamma_M(z)|
      &\le C_\lambda |p-z|^\lambda,\qquad
                0<\lambda<2b/(1+2b).
 \end{aligned}}                                                    \tag{1}
$$
Para $\mathcal B$ browniano bilateral estándar, $D>0$ fijo y norma uniforme en $[-D,D]$, a todo $0<e_2<b/4$ se cumple
$$
 \boxed{\displaystyle
  \sup_{|z-p|\le n^{-1/4}} W_1\!\left(
   \mathcal L(S_z(n\,\cdot,0)/\sqrt n),
   \mathcal L(\Gamma_M(p)\mathcal B)\right)\le C_{D,e_2}n^{-e_2}.}      \tag{2}
$$
Los dos tamaños $n$ entero y $M$ se toman suficientemente grandes con umbrales separados que pueden depender de los exponentes fijos.

En la línea de densidad fija se consultaron en sólo lectura el 15 de diciembre las propuestas de `../avances/auditoria_kpz/lecturas/potencia.md`, b6560cef93dbce3f §§6.2–6.3, y la verificación en `lecturas/transporte_puntual.md`, a8d33bae0861f05e §§2–3, 6 y 7.1, dentro del mismo directorio. Rehacemos el transporte y la comparación con las unidades del eje, separando dos precios de la factorización y agrupando las derivadas direccionales en la interpolación. No se usa una tasa en la identificación del paisaje.

## 2. Dos costos en la comparación de contactos

Para dos filas distintas $a,l$ a distancia $d$ y cualquier función acotada $\Phi$ invariante por adición común de alturas físicas en filas a distancia a lo sumo $d^2$ de la menor de las dos, con costos Lipschitz por coordenada $L_i$, se tiene
$$
 \left|\mathbb E[\mathcal I_{al}\Phi]-
                    \mathfrak m_\infty\mathbb E\Phi\right|
      \le C\left(d^{-b}\|\Phi\|_\infty
                         + M d^{1/4}\sum_i L_i\right).              \tag{3}
$$
Aquí $\mathfrak m_\infty=c'\Gamma^2/2$ por [325, (1)] y se permiten listas finitas de cualquier longitud. Se usa [354, (4)] tras el cambio a $M_r=c^{-1/2}\asymp M$ como en [325, §2]. En el producto marcado con $Z_*$ de [324, §3] esto da un costo $C d^{-e}\|\Phi\|_\infty$ contra el aproximante exterior de [324, §2]. El mismo orden basta para cambiar $\mathfrak m_d$ a $\mathfrak m_\infty$ por [354, §4].

Para retirar el aproximante usamos la prueba de [324, (2)] con dos precisiones. La probabilidad marcada de quedar fuera de la lista inicial es $\le C d^{-\kappa}$ con $\kappa>0$ por [353, §§3–4]. En la lista, el umbral de error en las alturas puede reducirse de $M_r d^{9/20}$ a $M_r d^{1/4}$, pues $1/4>1/5$. La cota de orden arbitrario por celda y fila tiene escala $M_r d^{1/5}$ antes de la unión polinómica, y el costo en alturas de las inserciones a nivel $\lceil\log_2 d\rceil$ es despreciable frente a la mitad del nuevo umbral. El resto del fallo dentro de la lista tiene precio $\le C d^{-\kappa'}$ por [306, (3)] como en [324]. En los fallos se usa $2\|\Phi\|_\infty$, en el acierto $M_r d^{1/4}\sum_i L_i$. La última comparación con la ley ordinaria por [304, (1)] cuesta $C\sum_i L_i$. Con $b=\min(e,\kappa,\kappa',1/20)$ queda (3), incluyendo distancias acotadas por la cota de las masas.

## 3. Identidad aproximada para una lista

Sean $|x_i|\le Dn$, $1\le i\le m$, filas deterministas con posibles repeticiones. Definimos
$$
 \begin{gathered}
       W_i=\frac{S_p(x_i,0)}{\sqrt n},\qquad
       s_i=\operatorname{sgn}(x_i),\qquad
       A_i=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z,\qquad
       u_{ia}=-s_i\mathbf1_{a\in A_i},\\
       \Sigma_{ik}=\frac{\Gamma^2}{2n}
                 (|x_i|+|x_k|-|x_i-x_k|).
 \end{gathered}
$$
Para $\phi_i\in C_b^2(\mathbb R^m)$ usamos
$$
 \begin{aligned}
     C_j(F)&=\sum_{i_1,\ldots,i_j=1}^m
                         \|\partial_{i_1\ldots i_j} F\|_\infty,\\
     U(\phi)&=\sum_{k=1}^m\sup_a
                       \left\|\sum_i u_{ia}\partial_k\phi_i\right\|_\infty,
       \qquad
     V(\phi)=\sum_i\left(\|\phi_i(W)\|_2+
                               C_1(\phi_i)+C_2(\phi_i)\right).
 \end{aligned}
$$
Entonces
$$
 \left|\sum_i\mathbb E W_i\phi_i(W)
      -\sum_{i,k}\Sigma_{ik}\,\mathbb E\partial_k\phi_i(W)\right|
        \le C_D(n^{-b}U(\phi)+n^{-1/8} V(\phi)).                   \tag{4}
$$

Para probarlo, $W_i=-s_i Y(A_i)/(M\sqrt n)$ en las variables de [355]. El test $\phi_i(W)$ tiene suma de costos por alturas físicas a lo sumo $2C_1(\phi_i)/(M\sqrt n)$. Por [355, (2)] con $\epsilon=1/50$ sustituimos $W_i$ bajo la esperanza por $-s_i X(A_i)/(cM\sqrt n)$ al costo total
$$
                 C_D n^{\Theta-1/2+\epsilon} V(\phi),
                 \qquad \Theta=7/20 .
$$
Esto usa $c M^2=c'$ separado de cero. Aplicamos [304, (1)] para el sitio $a$ en la lista de filas distintas que incluye $a,0$ y los $x_k$. Cada derivada en la altura de la fila $l$ se escribe a través de
$$
      \partial_{h_l}W_k=
                 \frac{\mathbf1_{x_k=l}-\mathbf1_{0=l}}{M\sqrt n}.
$$
Reemplazar la integral del último salto por $f_a\phi_i(W)$ cuesta en media $\le C\sum_k|\partial_{h_a}W_k|\|\partial_k\phi_i\|_\infty$ por el segundo momento de $f_a$. Sumando sobre $a\in A_i$ y dividiendo por $cM\sqrt n$ se paga $\le C C_1(\phi_i)/n$. El resto de la fórmula de flujo tiene cota por sitio $C C_2(\phi_i)/(M^2 n)$, por la regla de la cadena también con índices repetidos. Sumado y dividido cuesta $\le C_D C_2(\phi_i)/(M\sqrt n)$.

Queda, poniendo $J_{al}(\Psi)=\operatorname{sgn}(a-l)\mathbb E\mathcal I_{al}\Psi$ y $J_{aa}=0$,
$$
    \frac1{c'n}\sum_{a,k}
        \left[J_{a,x_k}(F_{ak}(W))-J_{a,0}(F_{ak}(W))\right],
            \qquad F_{ak}=\sum_i u_{ia}\partial_k\phi_i .
$$
En esta cuenta se agrupan los argumentos $i$ **antes** de estimar las integrales. Para $l=x_k,0$ reemplazamos $J_{al}$ por $\operatorname{sgn}(a-l)\mathfrak m_\infty\mathbb E$. Con $0<d=|a-l|<n^{2/3}$ pagamos $C\|F_{ak}\|_\infty$ por pareja, $\le C n^{-1/3}U(\phi)$ en total tras dividir por $c'n$. Con $d\ge n^{2/3}$ las consultas están dentro del alcance $d^2$ para $n$ grande. Por (3) se paga
$$
       C d^{-b}\|F_{ak}\|_\infty+
              C_D n^{-1/4}\sum_{i,j}\|\partial_{kj}\phi_i\|_\infty,
$$
pues $d\le2Dn$ y el costo por coordenadas al pasar a alturas físicas se divide por $M\sqrt n$ con un factor a lo sumo dos. Para cada $k,l$ la suma de $d^{-b}$ sobre las $a$ que intervienen es $\le C_D n^{1-b}$. El total de errores lejanos queda así acotado por $C_D(n^{-b}U(\phi)+n^{-1/4}V(\phi))$.

Finalmente, $\operatorname{sgn}(t)=|t|-|t-1|+\mathbf1_{t=0}$ para enteros. Luego
$$
 \sum_a u_{ia}[\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)]
      = |x_i|+|x_k|-|x_i-x_k|
            -s_i(\mathbf1_{A_i}(x_k)-\mathbf1_{A_i}(0)).
$$
El término de borde cuesta $\le C n^{-1} V(\phi)$ y el resto da $\Sigma$ por (3) y su identificación de $\mathfrak m_\infty$. Esto prueba (4), también para $x_i=0$ con $A_i$ vacío.

## 4. Varianza y cambio de precio

Aplicamos (4) con un solo argumento, $x_1=n$, y test $U\psi(w/U)$ con $\psi$ suave de soporte compacto, igual a la identidad en $[-1,1]$. Al enviar $U\to\infty$, las derivadas de órdenes uno y dos están uniformemente acotadas y los valores se dominan por $C|W_1|$, de segunda norma acotada por [282, (2)]. Como $W_1$ está centrada, resulta la primera cota de (1).

Para precios $p,z$, el acoplamiento ordenado usado en [325, §3] da $\mathbb E|W_1^p-W_1^z|\le 2\sqrt n\,|p-z|$, cambiando el centro con el precio. Cortemos los cuadrados a $n^{2\xi}$ con $\xi>0$ fijo. Los dos errores de corte cuestan $C_\xi n^{-b}$ en media por [282, (2)] a orden suficientemente alto. La función recortada es $2n^\xi$-Lipschitz. Como $\Gamma$ está uniformemente separada de cero,
$$
        |\Gamma_M(p)-\Gamma_M(z)|
          \le C_\xi (n^{-b}+n^{1/2+\xi}|p-z|).
$$
Tomando $n=\lceil |p-z|^{-1/(1/2+\xi+b)}\rceil$ para precios cercanos y $\xi$ suficientemente pequeño se obtiene (1).

## 5. Interpolación en el espacio de caminos

Sea $Z$ independiente de $W$ con la ley de $(\Gamma\mathcal B(x_i/n))_i$, de covarianza $\Sigma$. Para $G\in C_b^3$ y $V_t=\sqrt t\,W+\sqrt{1-t}\,Z$, al derivar $\mathbb E G(V_t)$ en $0<t<1$ usamos (4) condicionalmente en $Z$ con
$$
              \phi_i(w)=\partial_iG(\sqrt t\, w+\sqrt{1-t}\,Z).
$$
El término con $\Sigma$ dividido por $2\sqrt t$ cancela la contribución de $Z$ por integración gaussiana por partes, pues esta última es $-\sum_{i,k}\Sigma_{ik}\mathbb E\partial_{ik}G(V_t)/2$. Se puede escribir $Z$ como imagen lineal de normales independientes aun en el caso singular. Se justifica derivar e integrar por las primeras normas de $W_i,Z_i$ y los factores integrables $t^{-1/2},(1-t)^{-1/2}$. Así,
$$
 \begin{split}
 |\mathbb EG(W)-\mathbb EG(Z)|
  &\le C_D n^{-b}\sum_k\sup_a\left\|
                  \partial_k\sum_i u_{ia}\partial_iG\right\|_\infty\\
  &\quad+C_D n^{-1/8}\big(C_1(G)+C_2(G)+C_3(G)\big).
 \end{split}                                                        \tag{5}
$$

Para $P=\lceil n^\rho\rceil$ con $0<\rho<1$ se escoge una malla de $m\le C_D P$ puntos $x_i/n$ que cubra $[-D,D]$ desde fuera, con cero, paso a lo sumo $2/P$ y dentro de $[-D-1,D+1]$. Se usa esa ampliación en (5). El costo en media de interpolar en la malla para ambas leyes es $\le C_{D,\gamma} P^{-\gamma}$ para todo $0<\gamma<1/2$. En efecto por [279, §3] los incrementos normalizados sobre el intervalo fijo tienen norma $q$ acotada por $C_q$ veces la raíz de la distancia, también por interpolación en distancias menores que $1/n$. Vale lo mismo para el browniano. Basta $1/q<1/2-\gamma$ en la suma de los máximos de incrementos a pasos diádicos, ponderados por el paso a la potencia $-\gamma$, como en [305, §3].

Sea un test 1-Lipschitz en norma uniforme que vale cero en el camino nulo. Acotamos sus valores a módulo $R$ y lo componemos con la interpolación y restricción al intervalo. El resultado es 1-Lipschitz en supremo para todas las ordenadas en $\mathbb R^m$. Convolucionamos con un producto de densidades suaves idénticas de soporte $[-\delta,\delta]$ por coordenada, reescaladas desde una fija, con $\delta=P^{-1/2}$. El costo uniforme es $\le\delta$. Para el resultado $G$ se tiene
$$
  C_j(G)\le C_j' m^j\delta^{1-j}\quad(1\le j\le3),\qquad
      \left\|\partial_k\sum_i u_{ia}\partial_iG\right\|_\infty
                                       \le C/\delta .
$$
Para la primera cota tomamos la primera derivada por cocientes del test, acotados por uno, y las demás sobre la densidad, de normas integrales $\le C_j'\delta^{1-j}$ incluso con índices repetidos. Para la segunda tomamos los cocientes en la dirección $(u_{ia})_i$ de norma suprema a lo sumo uno y sólo una derivada sobre la densidad.

Enviamos $R\to\infty$ en la comparación de los tests recortados por integrabilidad del supremo. El costo final por (5) es
$$
         C_{D,\gamma}\left(P^{-\gamma}+P^{-1/2}+
                       n^{-b}P^{3/2}+n^{-1/8}P^4\right).
$$
Dado $0<e_2<b/4$ podemos tomar
$$
         2e_2<\rho<\min\{2(b-e_2)/3,\ (1/8-e_2)/4\},
                  \qquad e_2/\rho<\gamma<1/2 ,
$$
por $b\le1/20$. Esto demuestra (2) para $z=p$ por dualidad de Wasserstein. Si $|z-p|\le n^{-1/4}$, primero aplicamos esta conclusión a $z$ y luego (1) con $4e_2<\lambda<2b/(1+2b)$ para acoplar las amplitudes con el mismo browniano. Se conserva (2). $\square$
