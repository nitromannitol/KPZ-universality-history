# Una medida invariante para los pares que difieren en un salto

## 1. Construcción espacial

Suponemos (CU) y escribimos $\mathcal X$ para las parejas ordenadas de configuraciones enteras en la recta, en el orden $(\eta^+,\eta^-)$, que difieren en algún sitio. Usamos $\omega_j=\eta^+_j-\eta^-_j$, $Z_A=\sum_{j\in A}\omega_j$. Para cada $\rho$ interior existe una medida $\sigma$-finita $\nu_\rho$ en $\mathcal X$ invariante por traslación tal que
$$
     (\eta|_A)_*\big(\mathbf1_{\{Z_A>0\}}\nu_\rho\big)=\nu_\rho^A
$$
para toda lista finita no vacía $A$, donde la proyección se hace en las dos configuraciones. Es única con estas propiedades. Su intensidad por unidad es uno,
$$
        \int \omega_i\,d\nu_\rho=1,\qquad
        \int\sum_{k=1}^{\omega_0} F(\eta^+,\eta^-,k)\,d\nu_\rho
                    =\mathbb E_{\Pi_\rho} F .
 \tag{MedidaSalto}
$$
Aquí y en las construcciones de medidas se pueden usar tests medibles no negativos.

En efecto las medidas de [respuesta](respuesta.md) son compatibles si para pasar de $A'$ a $A\subset A'$ se restringe a $Z_A>0$ antes de proyectar. Se verifica para $I$ por la pareja ordinaria dividida por $|I|$, y pasa a $\rho$ por (RespuestaTV). Fijando $A$, las medidas en los $A'$ mayores así restringidas forman un sistema proyectivo ordinario de masa finita. Se extienden a la recta y coinciden al volver a restringir en un bloque menor. Agotar por intervalos crecientes construye y determina $\nu_\rho$. La traslación se conserva por unicidad y (MedidaSalto) se comprobó en cilindros al final de (CampbellUnidad). Es también la versión por unidad de pendiente en (CampbellPendiente) para el salto completo, en el sentido de medidas sobre $J\times\mathcal X$, por agotamiento.

Se tiene el mismo enunciado espacial para $I$ usando la ley original dividida por $|I|$ y restringida a $\mathcal X$ como $\nu_I$. Las medidas $\nu_\rho$ tienen masa infinita pues $\nu_\rho(Z_{(0,n]}>0)\asymp\sqrt n$ por (Corto) al llevar un extremo de $I$ al otro a tamaño fijo.


Casi toda pareja bajo $\nu_\rho$ tiene infinitas unidades en cada semieje. Si hubiera un primer sitio de masa positiva, la medida de que ese sitio pertenezca a $(0,n]$ sería $n$ veces la medida correspondiente al sitio uno por traslación y unicidad del primero. La cota superior $C\sqrt n$ la obliga a ser cero. Lo mismo vale para el último, y se agota por traslación. Vale también en $\Pi_\rho$ por (MedidaSalto). Además las masas de intervalos largos desde cero divididas por su longitud tienden a cero casi seguramente en $\Pi_\rho$. En efecto,
$$
 \mathbb E_{\Pi_\rho} Z_{[-n,n]}
     \le \frac1{n+1}\int Z_{[-2n,2n]}^2\,d\nu_\rho\le C\sqrt n .
$$
Para la primera desigualdad se promedia la ubicación de la unidad marcada en $[0,n]$ y se usa traslación. Para la segunda se usa (MasaCorta) y truncamiento en el límite de $\nu_I$ a tamaño fijo. Markov y suma diádica bastan. Por traslación y (MedidaSalto) vale también en $\nu_\rho$.

## 2. Invariancia temporal

Usamos la dinámica básica de [A, §3](../../../notas/A/OSBD_integrabilidad_bulk.md) en cada configuración, con los mismos relojes futuros. En cada marca en $i$ se envían a $i+1$ cantidades $f(\eta_i^\pm)$ con $f(x)=1+\max(x,0)$. Las funciones de envío y retención son crecientes en sentido amplio. El orden se conserva y se trasladan exactamente
$$
            A_i=f(\eta_i^+)-f(\eta_i^-)\in[0,\omega_i]
$$
unidades. Se envían las últimas $A_i$ de la fila y llegan antes de las que ya estaban en $i+1$, en el orden de izquierda a derecha. Así se conserva el orden de las etiquetas. Cada unidad viaja finitas filas en tiempo acotado casi seguramente, pues avanzar $k$ filas requiere una marca sucesiva en cada una en orden, con probabilidad $\le t^k/k!$ en duración $t$. Se puede exigir esto para todo origen entero. Los conjuntos de dependencia hacia atrás son finitos por la misma cota. En particular el sistema no pierde todas las discrepancias.

Entonces $\nu_\rho$ es invariante bajo la evolución conjunta. Para un test acotado de un bloque $A$ que se anula si $Z_A=0$, la identidad de invariancia vale para $\nu_I$ por estacionariedad del acoplamiento ordinario y porque la diagonal permanece en la diagonal. Para pasar a $\rho$ fijamos primero los relojes en el horizonte $[0,t]$. La salida de la lista se lee en una lista inicial aleatoria finita $A'$ que contiene a $A$, con diámetro de todos los momentos respecto de los relojes. En efecto para traer información de la izquierda de un sitio son necesarios anillos sucesivos de filas vecinas, y se puede unir sobre los destinos de $A$. Si la pareja inicial coincide en $A'$ la salida coincide en $A$. Por tanto se puede integrar el test de la salida en $\nu_I^{A'}$ o $\nu_\rho^{A'}$. Se aplica (RespuestaTV) para el límite con relojes fijos y para dominar la integral por $C\sqrt{1+\operatorname{diam}A'}$ por la norma del test. La invariancia en $\nu_\rho$ sigue por convergencia dominada y determinación por estos tests. La prueba vale para cada $\rho$.


## 3. Ver la configuración desde la unidad

Bajo $\Pi_\rho$ seguimos la unidad de número $k$ en cero con la convención de §2 y escribimos $X(t)$ para su fila a tiempo $t$. La pareja a tiempo $t$ trasladada al nuevo sitio de la unidad, con el número que ésta ocupa allí, tiene ley $\Pi_\rho$. En efecto para cada test no negativo acotado enviamos su valor desde el sitio de partida de cada unidad al sitio donde termina, calculándolo desde ese último sitio. Bajo $\nu_\rho$ con los relojes ordinarios las integrales de la suma enviada por el sitio cero y de la suma recibida allí son iguales, por Tonelli y traslación término a término. La primera da el test con la unidad seguida y la segunda su integral inicial por invariancia temporal y (MedidaSalto). El mismo transporte, asociando cada unidad con la siguiente a su derecha en el orden de unidades en vez de seguirla en tiempo, da la invariancia bajo ese desplazamiento de numeración, ya que no hay primera ni última unidad.

En particular
$$
    \mathbb E_{\Pi_\rho} X(t)
      = t\int A_0\,d\nu_\rho = c t,\qquad c=v'(\rho).
 \tag{VelocidadUnidad}
$$
Para la primera igualdad se compensa el reloj en el sitio actual. Salta la etiqueta si $k>\omega_0-A_0$ en el estado relativo justo antes del anillo. La tasa está acotada por uno y la ley relativa es estacionaria. Para la segunda, en $\nu_I$ la integral de $A_0$ vale $(v(\rho_+)-v(\rho_-))/\delta$ por la corriente media de [A]. La función se anula sin discrepancia y está acotada por $\omega_0$, cuyos segundos momentos son uniformes en las medidas restringidas al sitio por (MasaCorta). Se pasa por (RespuestaTV) y truncamiento. En un intervalo $I$ no degenerado los mismos argumentos de invariancia de la unidad dan velocidad media igual a esa secante.

