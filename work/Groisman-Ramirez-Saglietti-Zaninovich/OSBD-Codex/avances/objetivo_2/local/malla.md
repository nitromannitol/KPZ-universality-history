# Una cota integrable en la red espacial

## 1. El toro de las alturas relativas

Bajo (CU) fijamos la ley ordinaria $\mu_\rho$ de los gradientes en la recta y $0<d<C$ constantes. Tomamos $m\ge1$ fijo y $m+1$ sitios $i_0<\cdots<i_m$ con
$$
              i_j-i_{j-1}=l_j\in[d n,C n].
$$
Escribimos $S_j=h_{i_{j-1}}-h_{i_j}$ para la suma en el bloque $j$. Se admiten $i_0=0$ por traslación. Para $\boldsymbol\theta\in[-\pi,\pi]^m$ definimos en el toro
$$
       \lambda_0=\theta_1,\qquad
       \lambda_j=\theta_{j+1}-\theta_j\ (0<j<m),\qquad
       \lambda_m=-\theta_m .
$$
Usamos los representantes en $[-\pi,\pi)$, $q_j=\sqrt n\,|\lambda_j|$ y $q=\max_{0\le j\le m} q_j$. La fase $e^{i\boldsymbol\theta\cdot S}$ se puede evaluar sobre las $m+1$ alturas con estos coeficientes, anclando antes la altura a un entero y usando la evolución entera de [A](../../../notas/A/OSBD_integrabilidad_bulk.md). No se redondean los centramientos deterministas, que salen del módulo.

Sean $a<1$ suficientemente próximo a uno, $\beta>0$ suficientemente pequeño y $\xi\in(0,\beta)$, con
$$
             m-a(m+1)+\beta m+\xi a(m+1)<0 .
$$
Usaremos $q$ grande. Sea $R_0$ entre $2$ y $q$, también grande, y
$$
                   T^{1/3}=\sqrt n\,R_0^{-\xi}.
$$
Realizamos las alturas a tiempo cero desde el equilibrio en $-T$ anclado en una fila determinista, usando relojes frescos de duración $T$. Para cualquier variable $F$ medible hasta el inicio de esa evolución con $|F|\le1$, para todo $p$,
$$
 \left|\mathbb E F e^{i\boldsymbol\theta\cdot S}\right|
      \le C_p R_0^{-p}
               + C\prod_{j:\,q_j> q^\beta} (q_j R_0^{-\xi})^{-a}.
 \tag{Torus}
$$
Las normas y todos los exponentes en esta nota son uniformes en compactos interiores de pendientes.

## 2. Evoluciones independientes en ventanas finales

Para probar (Torus), tomamos $\zeta>0$ tan pequeño que
$$
         \zeta<\min(2\xi,1-\xi,(\beta-\xi)\alpha),
$$
con $\alpha$ de (Fourier) de [renovar](renovar.md) para $a$. Alrededor de las rectas de velocidad $c=v'(\rho)$ que llegan a cada sitio tomamos tubos de radio $C_0 R_0^\zeta T^{2/3}$. Son disjuntos si $R_0$ es suficientemente grande pues el radio es $C_0 n R_0^{\zeta-2\xi}$. Por (TuboLosa) de [losa](../tasas/losa.md), con parámetro $y=R_0^{2\zeta}$, en cada destino todos los ganadores están dentro de su tubo salvo probabilidad $\le C e^{-d' R_0^{3\zeta}}$. Aquí $T^{1/3}\ge R_0^{1-\xi}/\pi$, suficiente para esa aplicación.

Para cada destino completamos los relojes de su tubo con relojes nuevos independientes fuera. En el ambiente completado se usa la misma entrada y se pide también el éxito de (TuboLosa). En ese éxito conjunto el valor original coincide con el del ambiente completado con entradas recortadas al tubo en el inicio. Basta comparar con el máximo restringido a permanecer en el tubo. Ahora las evoluciones recortadas sólo en el inicio, con destino prescrito, son condicionalmente independientes dado el pasado. Cada una se escribe en la forma de [valor](valor.md) desplazando por el centrado determinista y usando los precios de la entrada. La prueba de (Fourier) se aplica cuando $q_j>q^\beta$, pues
$$
        |\lambda_j|T^{1/3}=q_j R_0^{-\xi}\ge q^{\beta-\xi},\qquad
          C_0 R_0^\zeta\le(q_j R_0^{-\xi})^\alpha .
$$
Para los otros destinos basta uno como cota, y en falta de acceso del problema recortado se puede poner la fase cero. Se multiplica antes de promediar sobre el pasado, pagando el fallo de los tubos incondicionalmente. Resulta (Torus).

## 3. Integración de frecuencias altas

Usamos la medida $d\boldsymbol u=n^{m/2}d\boldsymbol\theta$ en el toro, $\boldsymbol u=\sqrt n\,\boldsymbol\theta$. Para $L$ suficientemente grande y $q\ge L$ se puede usar $R_0=L$ si el mismo pasado es necesario en todas las frecuencias, o $R_0=q$ si sólo se necesitan las sumas. Cuando $F=1$ la distribución de las sumas es la misma en todas las realizaciones por estacionariedad.

En una corona $U\le q<2U$ omitimos la coordenada $\lambda_j$ donde se alcanza el máximo, sumando sobre las $m+1$ posibilidades. Las otras $m$ son coordenadas de Haar, pues la transformación entera en el toro tiene inversa entera tomando sumas parciales y usando $\sum\lambda_j=0$ módulo $2\pi$. En las variables multiplicadas por $\sqrt n$ la medida es la de Lebesgue. Extraemos $C U^{-a(1-\xi)}$ de la coordenada omitida. En cada una de las restantes la integral sobre un intervalo de módulo $\le2U$ se acota por
$$
           C\left(U^\beta+U^{\xi a}
                         \int_0^{2U}x^{-a}\,dx\right)
                  \le C U^{\beta+1-a+\xi a}.
$$
Por la elección de parámetros la integral del segundo término de (Torus) sobre $q\ge L$ queda acotada por $C L^{-\kappa}$ con $\kappa>0$, sumando coronas diádicas. La integral del primer término se acota por $C_p L^{m-p}$ con $R_0=q$, y por $C_p n^{m/2} L^{-p}$ con $R_0=L$. Por tanto con la elección fija de $R_0=L$,
$$
  \boxed{\displaystyle
      \int_{q\ge L}\left|\mathbb E F e^{i\boldsymbol\theta\cdot S}\right|
                       \,d\boldsymbol u
               \le C L^{-\kappa}+C_p n^{m/2} L^{-p}.}
 \tag{IntegralAlta}
$$
En la elección móvil con $F=1$ basta el primer término al tomar $p$ grande. La ganancia en la potencia integrable procede de la fase de altura que se omitió al escoger las coordenadas libres.

