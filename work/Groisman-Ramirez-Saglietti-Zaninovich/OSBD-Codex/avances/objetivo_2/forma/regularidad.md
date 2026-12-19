# Regularidad en las dos puntas y los dos tiempos en escala local

**Sin (CU).** Se usa $B=B_T(r)$, $R=B^2$ y la referencia transversal de [escalas](escalas.md). Escribimos $U$ para el premio óptimo centrado dividido por $B$ a tiempos $s T,t T$ y posiciones transversales $xR,yR$, con la convención habitual de filas enteras. Admitimos tiempos en un compacto fijo, $t-s\ge a>0$, posiciones en un compacto fijo y ambas caras de las marcas. En toda esa familia se tiene con probabilidad que tiende a uno el acceso simultáneo. Para el supremo del módulo de $U$ se tiene ajuste, y el módulo de continuidad a distancia $\lambda$ en las cuatro coordenadas tiende a cero en probabilidad al crecer $T$ y después hacer $\lambda\downarrow0$. Las traslaciones deterministas y las pendientes en compactos interiores se admiten uniformemente.

## 1. Costo del módulo espacial

Para dos tiempos deterministas fijos y todo $p>0$ el límite superior de la probabilidad de fallo de acceso o de que el módulo espacial en una de las dos puntas a distancia $\lambda$ supere $\lambda^{1/4}$ es $\le C_p\lambda^p$ para $\lambda$ pequeño. Vale uniformemente en los dos tiempos en el dominio ampliado a duraciones $\ge a/2$. Basta [puentes §2](puentes.md) tomando el parámetro de inclinación $a'$ de esa prueba igual a $\lambda^{-1/4}$ y $T$ suficientemente grande según $\lambda$. La contribución de la deriva es $O(\lambda^{3/4})$, el costo de los dos comparadores $\le C_q\lambda^{q/4}$ y el de la oscilación de los perfiles de salida $\le C_q\lambda^{q/4-1}$ a orden $q$ arbitrario. En la punta de entrada la reflexión requiere también el módulo a una fila en la salida, absorbido en la misma tolerancia para $T$ grande. Se pueden multiplicar las tolerancias por cualquier constante fija positiva.

## 2. Una malla interior común

Tomemos dos consultas a distancia $\le\lambda$ en las cuatro coordenadas. Redondeamos el tiempo inicial mayor hacia arriba a la malla de paso $\lambda$, y el final menor hacia abajo. Dejamos un paso adicional por cada lado hacia adentro para evitar cortes coincidentes con las puntas. Queda un intervalo de malla común de longitud $\ge a/2$, y cuatro huecos de longitud $\le3\lambda$ en las unidades reescaladas. Usaremos (Tramos) y (TramosInf) de [premio superior](premio_superior.md) en toda la caja, de duración múltiplo fijo de $T$, lo que por (Reloj) sólo cambia las constantes.

Con probabilidad de fallo de límite superior $\le C_p\lambda^p$ para cada $p>0$, se puede pedir lo siguiente.

* La variable $V$ de (Tramos) y (TramosInf) es $\le\lambda^{-\theta/8}$.
* En todas las parejas de fechas de malla separadas por $a/2$ hay acceso, premio $U$ de módulo $\le\lambda^{-\theta/8}$ y módulo espacial a radio $\lambda^{\theta/2}$ de costo $\le\lambda^{\theta/8}$ en cada punta. Las posiciones se toman en el compacto original ampliado dos unidades.

En efecto se usa (PuentesLibres), la cota de §1 y la unión en $O(\lambda^{-2})$ pares de tiempos, subiendo el orden del momento.

Para cada consulta se construyen las dos conexiones de borde por (TramosInf), sumando luego (Tramos) y (TramosInf) en cada una para su desplazamiento, desde la punta inicial y hacia la punta final. En unidades de la caja pierden a lo sumo $C\lambda^{5\theta/8}$ y las nuevas posiciones en los tiempos de malla distan $\le C\lambda^{13\theta/8}$ de las originales, para $T$ bastante grande según $\lambda$. Se pueden unir por la malla. El óptimo completo tiene por tanto acceso y valor al menos $-C\lambda^{-\theta/8}$. Por (Tramos) su oscilación es $\le C\lambda^{-\theta/8}$. En cada trozo complementario al hueco inicial o al final el precio tiene un mayorante $C\lambda^{-\theta/8}$ usando la punta original del otro lado. De aquí que ambos trozos de borde de ese óptimo tengan precio $\ge-C'\lambda^{-\theta/8}$ y por (Tramos) oscilación $\le C''\lambda^{7\theta/8}$. También tienen precio $\le C\lambda^{5\theta/8}$. Son cotas simultáneas, sin unir sobre ubicaciones aleatorias.

Para ambas consultas las nuevas puntas de malla, tanto en los caminos construidos como en los óptimos, distan por lado a lo sumo $\lambda+O(\lambda^{7\theta/8})<\lambda^{\theta/2}$ entre sí. El premio en una de las consultas se mayora con el tramo interior de su óptimo y se minora en la otra con las conexiones construidas. Por el módulo en la malla se concluye
$$
       \limsup_{T\to\infty}\mathbb P\{
        \text{falta algún acceso o }
          \operatorname{osc}_{\lambda} U>C\lambda^{\theta/8}\}
                          \le C_p\lambda^p .
 \tag{CuatroLibre}
$$
El ajuste del supremo se obtiene del mismo cálculo o de una malla fija y §1. El argumento no exige que un camino se pueda prolongar verticalmente a una fecha con la misma coordenada transversal. Se aplican directamente (Tramos) y (TramosInf) a las dos caras de las marcas. Cambiar de cara con el sitio fijo podría cambiar mucho el premio óptimo.

