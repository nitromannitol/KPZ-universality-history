# Concentración con cota unilateral del gradiente

**15 de diciembre de 2026. Objetivo B.** En la recta con precio $r<0$ el tamaño de $|r|$ puede ser arbitrariamente grande cerca del eje. Conservamos la escala física del reloj al hacer la interpolación exponencial. Esto incluye entradas deterministas sin invariancia por traslaciones.

## 1. Ley y enunciado

En relojes independientes de Poisson de tasa uno, $h^P(t)$ evoluciona desde $P$ por la regla $h_i\gets1+\max(h_i,h_{i-1})$. Fijemos $a\ge0$ finito. El dominio $I$ es la recta de enteros o una semirrecta entera $[i_*,\infty)$. Tomamos $P$ determinista real en $I$, con $P_i=-\infty$ fuera y
$$
                 P_{i-1}-P_i\le a\qquad (i-1,i\in I).
$$
Sean $j\in I$, $X_t=h^P_j(t)$ y $m(t)=\mathbb E X_t$. Existe $B_a<\infty$, común para todos esos datos, tal que para $t\ge0$ y $\theta\in\mathbb R$,
$$
 \boxed{\displaystyle
 \log\mathbb E\exp\{\theta(X_t-m(t))\}
          \le t(e^{B_a\theta}-1-B_a\theta).}                        \tag{1}
$$
En particular $\operatorname{Var} X_t\le B_a^2t$ y para $t>0$ y $z\ge0$,
$$
 \Pr\{|X_t-m(t)|>z\}
       \le 2\exp\{-d_a\min(z^2/t,z)\},\qquad d_a>0 .                 \tag{2}
$$
Son cotas puntuales en el sitio y en el tiempo. En [208, (1)], $W_t(r)$ satisface para $r\le a$
$$
       \Pr\{W_t(r)>tv(r)+z\}
              \le \exp\{-d_a\min(z^2/t,z)\}.                         \tag{3}
$$
En particular en todo el semieje $r\le0$ se pueden tomar las mismas constantes absolutas.

Adaptamos la interpolación de `../notas/C/OSBD_covarianzas_KPZ.md`, §2 (980be04acc11db79) y `../avances/objetivo_2/manuscrito_forma.md`, cap. 61 (1c082de9ff1a19bb), consultados en lectura el 15 de diciembre. Véase el dictamen favorable en `../avances/objetivo_2/forma/revision.md`, §9 (02cb90f8783215c3), sin (CU). La estimación allí con $1+|r|$ para entradas lineales perdería el factor $\asymp\sqrt\ell$ en las direcciones del eje. Rehacemos el argumento con una envolvente de los saltos que sólo usa $a$. De equilibrio se precisa una ley estacionaria de primer momento, disponible por [211, §2]. La dirección elegida para esa ley queda fija.

## 2. Dominación del salto medio

Empecemos con $I=\mathbb Z$. Sea $M_{i,T}$ la máxima longitud de una cadena de marcas que puede contribuir al premio en $i$ antes de $T$, con la inicialización a tiempo cero. Por la exploración hacia atrás hay
$$
        \Pr\{M_{i,T}\ge k\}\le (2T)^k/k! .
$$
En efecto en cada marca se puede permanecer o ir a la izquierda. Para cada palabra de decisiones de longitud $k$ el número esperado de tuplas ordenadas con esas filas es $T^k/k!$, también con repeticiones por los momentos factoriales de Poisson. Una cadena de $k$ marcas usa a lo sumo $k$ avances. Así para $0\le u\le T$,
$$
                0\le h_i^P(u)-P_i\le (1+a)M_{i,T}.
$$
La cota tiene momentos exponenciales de todo orden. Esto da la construcción local por conos finitos y la continuidad en media de las consultas en listas finitas a tiempos deterministas, pues no hay marcas en un instante fijo.

Para $\eta_i=h_{i-1}-h_i$, el reloj $i$ envía $f(\eta_i)=1+\eta_i^+$ a $i+1$ y retiene $b(\eta_i)=\min(\eta_i,0)-1$. Ambas funciones son no decrecientes. Por comparación con los mismos relojes, $\eta_i^P(u)\le\eta_i^a(u)$, donde el superíndice $a$ indica los gradientes desde la recta $-ai$. La comparación vale en cualquier cono finito de la construcción.

Sea $\xi$ una versión estacionaria de los gradientes, invariante por traslaciones, con $\mathbb E|\xi_0|<\infty$ e independiente al inicio de los relojes que comparten las dos evoluciones. La ley conjunta de $\eta^a$ y $\xi$ es invariante por traslaciones espaciales. En el sitio $i$ la distancia absoluta entre ambas decrece en el reloj propio en $|f(\eta_i^a)-f(\xi_i)|$, por la identidad
$$
            |b(u)-b(v)|+|f(u)-f(v)|=|u-v|.
$$
En el reloj izquierdo aumenta a lo sumo en $|f(\eta_{i-1}^a)-f(\xi_{i-1})|$. Por compensación y traslación se sigue que
$$
 \mathbb E|\eta_i^a(s)-\xi_i(s)|\le\mathbb E|a-\xi_0(0)|.
$$
Los cambios absolutos se integran en cualquier intervalo acotado por la cota de cono para la recta y la estacionariedad para $\xi$. Por tanto
$$
                  \mathbb E f(\eta_i^P(s))\le
                 B_a:=1+a+2\mathbb E|\xi_0(0)|.                      \tag{4}
$$
En particular $0\le m'(s)\le B_a$ por compensación y continuidad.

## 3. Cambio de tiempo y semirrecta

En un vector $A$ de soporte finito no vacío, real en su soporte y $-\infty$ fuera, pongamos $U(A)=\max_i(A_i+P_i)$. En la evolución inversa de generador $\mathcal L$ el reloj $i$ aplica $R_i$,
$$
 (R_i A)_i=A_i+1,\qquad
 (R_i A)_{i-1}=\max(A_{i-1},A_i+1),
$$
dejando quieto el resto. Únicamente cambian el estado los relojes del soporte. Denotemos por $A_u$ su estado a tiempo $u$. Es una evolución sin explosión por la misma cota de los conos aplicada a cada sitio inicial. El valor
$$
 V_s(A)=\mathbb E_A U(A_s)=\mathbb E\max_i(A_i+h^P_i(s))
$$
admite la segunda representación por inversión del orden temporal en $[0,s]$. En efecto, actuar por $R_i$ en el primer vector dentro del máximo equivale exactamente a actualizar la altura $i$ en el segundo. El cambio de $V_s$ bajo $R_i$ es así el cambio esperado de un máximo al actualizar sólo la fila $i$. Por (4),
$$
 0\le p_i:=V_s(R_i A)-V_s(A)\le B_a,\qquad
                         \sum_i p_i=\partial_s V_s(A).
$$
La igualdad resulta por compensación en el perfil directo, con la suma restringida al soporte de $A$. Los sumandos son continuos por la dominación en intervalos acotados del §2.

Para $\theta\ne0$, tomemos $c_\theta=(e^{\theta B_a}-1)/(\theta B_a)>0$. La cuerda entre $0$ y $B_a$ para la exponencial da en ambos signos
$$
 \mathcal L e^{\theta V_s}(A)
  = e^{\theta V_s(A)}\sum_i(e^{\theta p_i}-1)
  \le e^{\theta V_s(A)}\theta c_\theta\partial_s V_s(A)
   =c_\theta\partial_s e^{\theta V_s(A)}.
$$
Iniciemos $A_u$ con el único valor finito cero en $j$. Entonces $e^{\theta V_{c_\theta(t-u)}(A_u)}$ tiene deriva no positiva para $0\le u\le t$. Se detiene tras $N$ cambios, lo que deja una lista finita de posibles estados para el cálculo de la esperanza, y se aplica Fatou al quitar la parada. Como $U(A_t)$ tiene la ley de $X_t$,
$$
 \log\mathbb E e^{\theta(X_t-m(t))}
        \le\theta\{m(c_\theta t)-m(t)\}
        \le\theta B_a(c_\theta-1)t .
$$
La última desigualdad usa $0\le m'\le B_a$ y el signo común de $c_\theta-1$ y $\theta$. Resulta (1).

Para la semirrecta extendemos con $P_{i_*-k}=P_{i_*}-Lk$ para $k\ge1$, $L>0$, lo que conserva la cota unilateral. Las alturas en $j$ bajan a las solicitadas al crecer $L$ por finitud del cono y existencia del camino vertical. La dominación exponencial del §2 es común a todas las extensiones y permite tomar el límite en (1). Comparar en segundo orden en cero da la varianza. Aplicar Chernoff con $|\theta|$ una constante pequeña por $\min(z/t,1)$ da (2), con el factor uno para cada signo.

Finalmente, para la recta de precio $r$, $\mathbb E W_t(r)$ es superaditiva en $t$. Se elige un origen óptimo en el último intervalo, usando la recta al comienzo de ese intervalo. En tiempos anteriores e independientes se obtiene en ese origen una ganancia esperada sobre la recta igual a la de cero por traslación. Eligiendo un desempate medible y repitiendo en múltiplos de $t$, [208, (2)] implica $\mathbb E W_t(r)\le tv(r)$ para cada $t,r$. Con (2) a un solo lado queda (3).
