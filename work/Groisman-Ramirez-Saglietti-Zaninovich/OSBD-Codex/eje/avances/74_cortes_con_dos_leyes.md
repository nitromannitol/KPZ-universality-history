# Localización de cortes en una composición de dos leyes

**13 de diciembre de 2026.** Se estudia el máximo de la suma de un prefijo de Poisson y una franja final browniana, con una tangente propia para cada ley. Queremos localizar el corte en la escala de la franja corta aunque la razón de alturas sea grande. Usaremos estimaciones simultáneas antes de elegir cortes según los procesos.

## 1. Tangentes y pendientes efectivas

Fijemos $\nu\ge1$. Consideremos bandas de $1\le j\le\ell^\nu$ filas en una ventana de tiempos e índices de grado polinómico fijo en $\ell$. Se puede trasladar la ventana por un origen determinista y ampliarla en un grado fijo. Una banda pura usa una de las siguientes leyes crudas $D_j(u,v)$.

* Visitas completas de Poisson $K_j^{\rm raw}(u,v)$ de [44, §2], con puntas cerradas y $-\infty$ en inviabilidad. La forma es $g_D=g$ y el apoyo es $b_D(\theta)=b_\theta\in\partial^+g(\theta)$.
* Libre de Poisson $L_j(u,v)$ de [67, §1] o referencia browniana con deriva uno $v-u+L_j^B(u,v)$ de [28, §1]. Se usa $g_D=a$, $b_D=b$ con $a(\theta)=\theta+2\sqrt\theta$, $b(\theta)=1+\theta^{-1/2}$.

Para $V=v-u\ge0$, $\theta\asymp\ell$ pongamos
$$
 D_{j,\theta}(u,v)=D_j(u,v)-j g_D(\theta)-b_D(\theta)(V-j\theta),
 \qquad s_j(\theta)=\sqrt\theta\,j^{1/3},\qquad w_j(\theta)=2\theta j^{2/3}.
$$
Una vez fijado $\theta$ y el apoyo, las cantidades centradas se componen por maximización en las bandas de un mismo tipo por [44, (2)] y [67, §3] o por la definición browniana. Usaremos también sumas de cantidades centradas de distinto tipo en bandas sucesivas. En éstas la dependencia de los centros respecto del corte se conserva.

Fijemos $\eta>0$. Con probabilidad $1-O_A(\ell^{-A})$ para cualquier $A>0$, simultáneamente en las bandas, puntas y $\theta$ en el rango fijado, con $x=V/(j\theta)$, se tiene
$$
 D_{j,\theta}(u,v)\le C\ell^\eta s_j(\theta)
                             -c j\sqrt\theta (\sqrt x-1)^2,        \tag{1}
$$
y para $x\asymp1$,
$$
 D_{j,\theta}(u,v)\ge -C\ell^\eta s_j(\theta)
                             -C j\sqrt\theta (\sqrt x-1)^2 .       \tag{2}
$$
Las comparabilidades son con constantes positivas finitas prefijadas y se permite dependencia de los parámetros fijos en las cotas. Las afirmaciones abarcan todas las elecciones de apoyos.

**Duraciones comparables.** Primero, para $\mu=V/j\asymp\ell$,
$$
                 |D_j(u,v)-j g_D(\mu)|\le C\ell^\eta s_j(\mu).
                                                                    \tag{3}
$$
Para las dos leyes de Poisson y puntas enteras usamos [55, §1], en particular [45, (2)] a radio uno, y [60, (1)] o [67, (4)]. Se toma $\mu$ como parámetro de tamaño y como pendiente, aumentando el grado de altura en uno si hace falta, más el aumento para [60]. Así en ese único punto el error dividido por $s_j(\mu)$ tiene momentos de todos los órdenes fijos uniformemente, inicialmente con piso en las visitas. Se retira el piso por viabilidad simultánea de [44, §2]. Bajo el umbral $m_0$ correspondiente usamos [44, (6a)–(6b)] y [60, (1)] con centro de base. Por Markov de orden suficientemente alto y unión polinómica obtenemos (3) en los pares enteros. Se redondea por ambos lados y se usa monotonía en inclusión de intervalos. Los apoyos de las formas son acotados por [57, (2)], por lo cual el costo determinista es $O(1)$. Esto da (3) para tiempos reales. Restando la tangente, [64, (2)] con $H>\nu+1$ da (1) y (2) para estas dos leyes, pues $j\sqrt\ell\,\ell^{-2H}=o(s_j(\theta))$. Para $a$ la identidad del defecto es exacta.

**Fuera del rango comparable para Poisson.** Basta considerar $x\notin[1/2,2]$. En [44, (8)] se puede usar directamente como centro $j g_D(\theta)+b_D(\theta)(V-j\theta)$. Para $g$ se verifica [44, (7)] por [60, (1)] a la altura $m_0$ de la pendiente $\theta$, dado que los coeficientes de base son los de la referencia y $m_0^{-1/3}=O(\ell^{-1/150})$. Para $a$ la diferencia de coeficientes es cero. La prueba de [44, (8)] usa [44, (6a)] simultánea en $\theta$ y vale también para el libre. Por tanto se puede absorber el error $C\ell^{-1/200}j\sqrt\ell$ en una fracción del cuadrado por estar $x$ separado de uno. El término polilogarítmico cabe en (1).

**Ley browniana.** En puntas enteras a distancia $V$, la desviación de $V+2\sqrt{jV}$ es a lo sumo $C_A\log^C\ell\,\sqrt V\,j^{-1/6}$ salvo fallo de potencia arbitraria por el mismo argumento de un punto que en [44, (6c)], incluido $V=0$ por igualdad. Al redondear hacia afuera para una cota superior, se prolonga la trayectoria por la primera y la última fila en intervalos de longitud a lo sumo uno. Para la inferior en duración comparable se prolonga desde el intervalo interior. Las oscilaciones de los procesos en esos intervalos son a lo sumo polilogarítmicas por reflexión y unión. La variación de la forma es $O(1)$ si $x\in[1/2,2]$ y $O(1+\sqrt j)$ en general. En $x\notin[1/2,2]$ este último costo es $o(j\sqrt\theta(\sqrt x-1)^2)$ uniformemente. El error estocástico se acota por $C_A\log^C\ell\,s_j(\theta)(1+|\sqrt x-1|)$, del que se absorbe la parte lineal por medio cuadrado y $C'_A\log^{2C}\ell\,s_j(\theta)$. Esto da (1)–(3).
## 2. Corte desde un extremo de una banda pura

Fijemos $0<\kappa<1$ y $0<\eta<\kappa/100$. En el evento anterior, para una trayectoria óptima pura de altura $n$ y pendiente efectiva $\theta=V/n\asymp\ell$, sea $V_L$ la duración asignada a las últimas $L$ filas. Para todas las trayectorias y todos sus cortes admisibles, si $\ell^\kappa\le L\le n$,
$$
               |V_L-\theta L|\le C\ell^{\eta/2}w_L(\theta).
                                                                    \tag{4}
$$
También vale para las primeras $L$ filas.

En efecto todo subtramo de filas con las puntas heredadas es óptimo entre ellas. Las visitas son viables en la banda original por (2). Partimos del tramo de altura $n$ y bajamos desde el extremo final de altura $j$ a su parte final de altura $i=\max(L,\lceil j/2\rceil)$ mientras $j>L$. Denotemos por $\theta_j$ la pendiente efectiva del tramo actual y supongamos $\theta/2\le\theta_j\le2\theta$. Aplicando (2) al todo en $\theta_j$ y (1) a las dos partes en la misma tangente, se obtiene
$$
        c i\sqrt{\theta_j}(\sqrt{\theta_i/\theta_j}-1)^2
                         \le C\ell^\eta s_j(\theta_j).
$$
Se usó que los centros se suman y se descartó la otra penalización, incluso si $j-i$ es muy chico. Como $i\ge j/2$, resulta $|\theta_i/\theta_j-1|\le C\ell^{\eta/2}i^{-1/3}$. La suma de los lados derechos hasta $L$ es a lo sumo $C'\ell^{\eta/2}L^{-1/3}=o(1)$ por progresión geométrica, con a lo sumo un paso final adicional. Multiplicando las razones se verifica la hipótesis en todo paso y se deduce (4). El argumento desde el extremo inicial intercambia las partes que se conservan.

## 3. Incrementos del prefijo largo

Fijemos $0.95\ell\le\lambda\le1.05\ell$, abreviando $s_i=s_i(\lambda)$ y $w_i=w_i(\lambda)$. Sean $m=n+d\le\ell^\nu$, $d\ge\ell^\kappa$ y $n\ge d/2$. Supongamos $|u|\le R_0 w_m$ para $R_0$ fijo. Escribamos
$$
              t_0=n\lambda,\qquad t=t_0+w_d z,\qquad u\le t .
$$
Para una banda pura se tiene, simultáneamente en estos datos en la ventana,
$$
      D_{n,\lambda}(u,t)-D_{n,\lambda}(u,t_0)
                     \le C\ell^{2\eta} s_d(1+|z|)^{1/2}.          \tag{5}
$$
Se permite inviabilidad del primer valor. El segundo es finito por (2) ya que $|u|\le C w_n$.

Para probar (5) tomemos $L=\lceil d(1+|z|)^{3/2}\rceil$. Si $L\ge n/10$, (1) para $t$ y (2) para $t_0$ dan la cota $C\ell^\eta s_n$, suficiente por la elección de $L$. Si $L<n/10$ se tiene $|t-t_0|\le w_L$, de modo que $\theta=(t-u)/n=\lambda+O(w_n/n)$ es comparable. Tomemos una trayectoria óptima hacia $t$ y sea $p$ su corte antes de las últimas $L$ filas. Por (4),
$$
 \begin{split}
        |t-p-\lambda L|
          &\le C\ell^{\eta/2}w_L+(|u|+|t-t_0|)L/n
           \le C'\ell^{\eta/2}w_L,\\
        |t_0-p-\lambda L|&\le C''\ell^{\eta/2}w_L .
 \end{split}
$$
Aquí $w_n L/n\le w_L$ y $\ell^{\eta/2}L^{-1/3}=o(1)$. Podemos conservar el prefijo hasta $p$ y completar hacia $t_0$ por (2). Al restar cancelamos exactamente el prefijo en la tangente de $\lambda$. El valor centrado de las últimas $L$ filas hacia $t$ es a lo sumo $C\ell^\eta s_L$ por (1) y hacia $t_0$ al menos $-C\ell^\eta s_L$ por (2), pues el cuadrado de la desviación en unidades $w_L$ es $O(\ell^\eta)$. Esto da (5), incluso con $\ell^\eta$ en lugar de $\ell^{2\eta}$.
## 4. El corte entre dos leyes y el corte interior

Con los mismos $m,n,d,u$ y la misma $\lambda$, tomemos una banda pura $D$ seguida por otra pura $\widehat D$, de cualquiera de los tipos de §1, cada una con su propio centrado en $\lambda$. En la aplicación las bandas son independientes. En el máximo
$$
       \max_{u\le t\le m\lambda}
        \{D_{n,\lambda}(u,t)+\widehat D_{d,\lambda}(t,m\lambda)\}
                                                                    \tag{6}
$$
todo corte óptimo cumple
$$
                         |t-n\lambda|\le w_d\ell^{6\eta}.        \tag{7}
$$
En efecto el valor en $t_0=n\lambda$ es finito. Al comparar con éste, el aumento del prefijo se acota por (5). Para la segunda banda el aumento dividido por $s_d$ es, por (1)–(2), a lo sumo
$$
        C\ell^\eta-c d^{2/3}\big(\sqrt{1-2z d^{-1/3}}-1\big)^2
                   \le C\ell^\eta-c'\frac{z^2}{1+|z|}.
$$
Se racionaliza el cuadrado en el dominio $1-2z d^{-1/3}\ge0$. Para $|z|\ge\ell^{6\eta}$ esta pérdida domina $C\ell^{2\eta}(1+|z|)^{1/2}$, lo que da (7). El máximo existe por semicontinuidad en el compacto. La misma conclusión vale si se suma cualquier función semicontinua superior de $u$ con máximo real en su intervalo compacto y se maximiza también en $u$, pues la comparación conserva $u$.

Precisemos el uso con tres bandas de alturas $n,q,d$ y $m=n+q+d\le\ell^\nu$, con
$$
       \ell^\kappa\le d\le q\le2d,\qquad
                       n=0\ \text{o}\ n\ge q+d .
$$
En un caso las dos últimas bandas son del mismo tipo y se componen como banda pura, y en el otro son las dos primeras las que se componen como banda pura. Se considera una sola realización de las bandas puras por tipo, de modo que (1)–(5) valen también para las uniones puras utilizadas. Entonces en **cada** caso, para todo $|u|\le R_0 w_m$ y toda trayectoria óptima con salida $m\lambda$, los cortes $t_1,t_2$ en los niveles $n,n+q$ verifican
$$
           |t_1-n\lambda|\le w_q\ell^{8\eta},\qquad
           |t_2-(n+q)\lambda|\le w_q\ell^{8\eta}.                \tag{8}
$$
Para $n=0$ se lee $t_1=u$. Si las dos últimas se componen, (7) da la primera cota para $n>0$ con error $C w_q\ell^{6\eta}$ y para $n=0$ basta el tamaño de $u$. La pendiente de la unión final es comparable porque $\ell^{6\eta}q^{-1/3}=o(1)$. Se aplica (4) para las últimas $d$ filas y se suma el error de interpolación, a lo sumo el de la primera punta. Si las dos primeras se componen, (7) da la cota en $t_2$ con error $w_d\ell^{6\eta}$ y la pendiente de la unión inicial es comparable. En el corte $t_1$ usamos (4) para las últimas $q$ filas de esta unión y sumamos como error de la interpolación a lo sumo
$$
                |t_2-(n+q)\lambda|+\frac{q}{n+q}|u|
                              \le C w_q\ell^{6\eta}
$$
por $m\le2(n+q)$ y $q\le n+q$. Esto termina (8).

Todas las cotas se dedujeron del mismo evento de §1 con rangos de comparabilidad ensanchados por factores fijos. No se condiciona la ley de una pieza en que sus cortes óptimos hayan caído en las ventanas. Se puede comparar primero con máximos restringidos a las ventanas deterministas y pagar el fallo fuera del cálculo con leyes independientes.
