# Ley límite alrededor de una unidad a escala de un sitio

## 1. Estimación en variación total

Con (CU), tomamos dos intervalos de pendientes $I_1,I_2$, ambos de longitud positiva y contenidos en un tramo de longitud $\varepsilon$ dentro de un compacto interior. Usamos [muestreo §1](muestreo.md). Hay $C<\infty$ y $\gamma>0$ locales uniformes tales que para todo entero $n\ge1$,
$$
  \boxed{\displaystyle
      d_{\rm TV}(\Pi_{I_1}^n,\Pi_{I_2}^n)
                  \le C\min(1,(\varepsilon\sqrt n)^\gamma).
        }
 \tag{UnidadTV}
$$
Se usa el supremo de las diferencias absolutas sobre sucesos. La observación incluye todos los gradientes de las dos configuraciones en $[-n,n]$ y el número dentro del sitio de la unidad marcada. En particular (UnidadTV) incluye bloques crecientes y separaciones de pendientes sin cota inferior.

Tomemos $b$ como en (Admisibles) de [hijas](hijas.md) y $h$ fijado en [intento](intento.md). Elegimos
$$
       m=\left\lfloor\frac{\log_b(1/(\varepsilon\sqrt n))}{25}
                                                     \right\rfloor .
$$
Basta el caso de $m$ suficientemente grande. Entonces $\varepsilon\sqrt{R_0}\le1$ con $R_0=n b^{50m}$, y $R_m=n b^{49m}$ supera todos los umbrales. Se fija el mismo $r_0$ para las dos muestras.

## 2. Reinicios y preservación de las leyes

En cada muestra tomamos como madre inicial $(0,R_0]$, y sorteamos independientemente sus dos datos iniciales con las leyes sesgadas respectivas. Mientras el nivel global sea menor que $m/2$ usamos la siguiente regla siempre que no haya habido éxito.

* Si alguno de los dos datos actuales no es admisible, descendemos un nivel con las dos transiciones verdaderas independientes.
* Si ambos son admisibles iniciamos el intento de [intento §§1–2](intento.md), incluyendo el relleno final si se llega a él. Las profundidades usadas en ese intento se cuentan desde las celdas actuales. Si fracasa antes de completar se reinicia con los dos datos alcanzados.

Al alcanzar o sobrepasar el nivel $m/2$ sin éxito fuera de un intento, se completan las dos muestras con sus verdaderas leyes desde sus datos actuales si aún no se han completado. Un intento ya iniciado puede continuar hasta el final.

Para justificar cada ley marginal, tomemos una función medible acotada de la lista y su elección final. La esperanza de la función dada cada dato bajo la ley verdadera se conserva en esperanza a cada paso conjunto **antes** de revelar el resultado del sorteo y sus indicadores. Esto se sigue de (TransicionUnidad) y las dos completaciones por residuos en [intento](intento.md). El salto inicial de un intento baja exactamente $h$ niveles, éxito o fracaso de ese primer sorteo. Las transiciones posteriores bajan de uno en uno hasta fracasar o completar, según lo ya observado. El dato más fino determina los anteriores porque incluye los relojes pasados y la descendiente. La martingala así obtenida llega al valor de la función en un número acotado de pasos. En particular también se conservan las probabilidades de (Admisibles) sobre los niveles saltados.

Con fallo $\le C b^{-\beta m}$, cada muestra tiene a lo sumo $m/5$ niveles no admisibles por (Admisibles). De no haber éxito, salvo ese fallo, el total de las longitudes de los intentos fracasados debe ser al menos $m/2-2m/5=m/10$, pues a lo sumo $2m/5$ pasos independientes por falta de admisibilidad se pueden usar antes de llegar al límite de inicio. El producto de $e^{\lambda_* L_*}\mathbf1_{\{\text{fracaso}\}}$ sobre los intentos tiene esperanza a lo sumo uno, por (DuracionUnidad) y la torre, usando factores uno para los pasos sin intento y completando con unos hasta $m+1$ sorteos de intentos o pasos individuales. Se trata aquí cada intento entero como un sorteo. Por ello la probabilidad total sin éxito es $\le C b^{-\beta m}+e^{-\lambda_* m/10}$. En éxito coinciden las observaciones trasladadas al sitio de la unidad. La desigualdad de acoplamiento y la elección de $m$ dan (UnidadTV).

## 3. La ley a pendiente única

Por completitud en variación total de las probabilidades sobre las observaciones finitas de alfabeto numerable se tiene para toda pendiente interior $\rho$
$$
        \Pi_\rho^n=\lim_{I\to\rho}\Pi_I^n ,
$$
donde ambos extremos de $I$ tienden a $\rho$, desde cualquier lado. Los límites son compatibles por proyección y determinan una probabilidad $\Pi_\rho$ en dos configuraciones enteras sobre toda la recta con una unidad numerada en el sitio cero. Por cierre en cada cilindro son configuraciones ordenadas y $1\le k\le\omega_0$. Para esta ley y las anteriores se sigue cumpliendo (UnidadTV), admitiendo que cualquiera de los dos intervalos se reduzca a la pendiente correspondiente. Para todo bloque fijo esto da continuidad Hölder en variación total.

La unidad elegida sigue siendo uniforme en su sitio dada la configuración, por la identidad de promediar en $k$ contra tests cilíndricos y el paso al límite. En una lista fija de sitios todos los momentos de cada masa son uniformes para intervalos suficientemente cortos. En efecto para $j$ cualquiera y $p\ge1$,
$$
    \delta^{-1}\mathbb E[\omega_0\omega_j^p]
       \le\delta^{-1}(\mathbb E\omega_0^2)^{1/2}
                        (\mathbb E\omega_j^{2p})^{1/2}\le C_p
$$
por (MasaCorta) a longitud uno. Se conserva el mayorante en $\Pi_\rho$ por truncamiento. El paso a $\rho$ selecciona una ley de pares en presencia de la unidad. No basta tomar dos equilibrios ordinarios simultáneos con la misma pendiente, que serían idénticos.

