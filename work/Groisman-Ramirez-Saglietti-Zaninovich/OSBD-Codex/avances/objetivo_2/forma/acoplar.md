# Olvido en tiempo y separación espacial a una tasa de potencia

**Sin (CU).** Todos los parámetros de pendiente $r$ pertenecen a un compacto de $(-\infty,r_*)$. La ley es la estacionaria ordinaria, las filas de observación son deterministas. Las tasas aquí sirven para comparar con un test situado a distancia de una potencia arbitrariamente grande del tamaño de la ventana.

## 1. Olvido de un perfil independiente

Tomamos dos perfiles a tiempo cero de ley $\mu_r$, independientes entre sí e independientes de los relojes posteriores que usamos en común. Para $s\ge1$ se tiene
$$
          \mathbb P\{\eta_0^1(s)\ne\eta_0^2(s)\}
          \le\mathbb E|\eta_0^1(s)-\eta_0^2(s)|\le C s^{-1/60}.
 \tag{OlvidoLibre}
$$
La primera desigualdad es por integralidad. Por traslación la media del módulo es la de $m^{-1}\sum_{i=1}^m|\eta_i^1(s)-\eta_i^2(s)|$. Sea $m=\lceil s^{1/12}\rceil$. Por [DensidadLibre](densidad.md), salvo probabilidad $\le C m s^{-1/9}$ todos los destinos $0,\ldots,m$ tienen, para cada una de las dos entradas, el mismo antepasado en el desempate mínimo. Sean $u_1,u_2$ estos dos antepasados. En la ventana los perfiles finales son sendas constantes más las filas de la matriz de premios desde $u_1,u_2$. Por Monge, su diferencia es monótona en la ventana. En efecto, si $u_1\le u_2$ la resta del primer premio menos el segundo es no creciente en el destino, y todos los accesos necesarios están presentes. Por ello todos los gradientes de la discrepancia de alturas tienen un mismo signo y el promedio de módulos es el módulo de la diferencia de las dos sumas de gradientes dividido por $m$.

Pagamos este último en media por [BloquesLibres](dos_bloques.md) y el fallo en segunda o mayor norma con [GradExp](encaje.md). Usando la cuarta norma en el fallo, el total es a lo sumo
$$
      C m^{-1/4}\log^{3/4}(2+m) + C(m s^{-1/9})^{3/4}
                \le C' s^{-1/60}.
$$
La conclusión también vale para entradas dependientes entre sí, con las mismas marginales y con independencia conjunta de los relojes posteriores. Puesto que la ley conjunta podría carecer de invariancia espacial, introducimos una tercera entrada independiente de ambas con los mismos relojes. Aplicamos la desigualdad triangular entre la primera y la tercera y entre la tercera y la segunda, dos pares con ley inicial producto.

## 2. Separar una fila del pasado a la izquierda

Sea $D$ un entero positivo grande, $0\le t\le D/10$. Anclamos a tiempo $-D/10$ y tomamos una copia independiente del perfil a ese tiempo. Usamos para ella los mismos relojes **sólo** en las filas estrictamente positivas y relojes frescos en las restantes, todo independiente de las entradas. Llamamos $\widehat f_D(t)$ a la actividad $1+\eta_D^+$ de esa copia. Es independiente del campo de alturas relativas en las filas no positivas durante $[0,t]$, porque en el primer proceso ese campo sólo usa su entrada y relojes en las filas no positivas. Además
$$
   \mathbb E\widehat f_D(t)=v(r),\qquad
   \mathbb P\{ f_D(t)\ne\widehat f_D(t)\}\le C D^{-1/60}.
 \tag{FilaLejana}
$$
En efecto se interpone la trayectoria con segunda entrada y todos los relojes comunes, usando (OlvidoLibre) a duración $t+D/10$ para la primera comparación. Para la segunda basta el cono de influencia desde $D,D-1$ hacia atrás, que llega a las filas no positivas con probabilidad exponencialmente pequeña por el costo de $D-1$ avances antes de $D/5$.

El mismo argumento con $t=0$ y unión da para un bloque de $m$ gradientes a distancia $D$ del semieje izquierdo una distancia en variación total $\le C m D^{-1/60}$ entre la ley conjunta y el producto. Es una estimación para el bloque discreto y no controla por sí sola dos intervalos de longitudes comparables a su separación.

