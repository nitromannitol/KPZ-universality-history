# Revisión adversarial de [56] · forma de las visitas obligatorias

**13 de diciembre de 2026. Dictamen favorable** a [56, (1)–(3)](56_forma_de_visitas.md), SHA-256 b2acab0764a0a0cf8fb59b699dd1481e17619b548d68ef2d54324ecba0de1854. No encontré una implicación inválida. La ley de partida es la de filas de Poisson independientes de tasa uno vistas desde un origen determinista. La duración optimizada puede depender de la franja completa. La prueba vuelve a una duración determinista bajo la ley original, sin ponderar por la duración del bloque ni condicionar en la viabilidad.

La única entrada específica del modelo que uso es [44, §2 y (2)](44_base_de_la_induccion.md). No se necesita [55]. Entiendo la última frase de [56, §1] sobre sucesiones de pendientes en su sentido determinista. En §5 demuestro un refuerzo local que sí permite selección por los relojes, y doy el límite de una lectura más amplia. Los §§4–5 son deducciones adicionales.

## 1. Muestreo y concatenación sin tiempos de parada

Sea $\mathbb P_r$ la ley de las $r$ medidas puntuales en la recta, y $\theta_s$ la traslación que resta $s$ de todos sus tiempos. Se puede realizar cada regla en la forma $T=F(\Pi,U)$ con $\Pi\sim\mathbb P_r$ y $U$ uniforme independiente. En efecto, las configuraciones localmente finitas con la estructura usual de medidas puntuales forman un espacio boreliano estándar. Basta tomar el cuantil condicional de la duración dada la configuración. Esto reproduce la ley conjunta de la configuración, la duración y el peso, pues $K_r(0,T)$ es medible en los dos primeros datos. Para verlo, en cada $[0,n]$ se enumeran las marcas y se ensayan las subcadenas admisibles por sus filas y tiempos. Se usa la unión en $n$ ya que $T$ es finita casi seguramente por el presupuesto.

Sea $\mathcal F$ la información completa de los bloques ya utilizados y sus auxiliares. Su duración acumulada $S$ es $\mathcal F$-medible. Si las $r$ filas nuevas y su uniforme son independientes de $\mathcal F$, para toda función boreliana acotada $\psi$ vale
$$
 \mathbb E\!\left[\psi(\theta_S\Pi,U)\mid\mathcal F\right]
      =\int_0^1\!\int\psi(\pi,u)\,\mathbb P_r(d\pi)\,du.
$$
Se condiciona primero en el valor de $S$ y se usa estacionariedad para ese desplazamiento fijo. La traslación es conjuntamente medible. Aplicando la igualdad a la regla y al peso se obtienen parejas independientes con las leyes prescritas. Es esencial utilizar filas nuevas. La estacionariedad por sí sola no permitiría trasladar las filas que determinaron $S$ y tratarlas después como independientes de $S$.

Las puntas cerradas importan si la duración misma es el tiempo de una marca. En un evento de probabilidad uno no hay coincidencias de tiempos entre distintas filas en toda la recta. Se puede intersectar este evento para las filas de todos los bloques numerables. Una cadena que sale del primer bloque en el corte y otra que entra al segundo en el mismo corte no pueden usar ambas una marca en él. Por tanto la concatenación conserva la desigualdad estricta de los tiempos y todas las visitas. [44, (2)] vale en ese evento para todos los cortes, también los elegidos con las filas. Se utiliza sólo con bloques viables. En particular no hace falta superaditividad de $K^0$.

## 2. Regla mínima, integrabilidad y concavidad

Pongamos $S_0=0$ y $S_i$ igual a la primera marca de la fila $i$ posterior a $S_{i-1}$. No hay marca en el origen fijo casi seguramente. Por inducción, la primera visita a la fila $i$ en cualquier cadena completa ocurre en $S_i$ o después. Así $T_r=S_r$ es la duración mínima, incluida la igualdad. Al fijar las filas anteriores, $S_{i-1}$ es un origen independiente de la fila $i$. Resultan incrementos independientes exponenciales de media uno. La parte del último proceso posterior a su primera llegada desde $S_{r-1}$ tiene ley de Poisson nueva, por la independencia de los tiempos entre llegadas. Esto justifica la prolongación por $r(\lambda-1)$ y el valor medio al menos $r\lambda$ de [56, §2]. Esta independencia posterior sólo se usa aquí para la regla de primeras llegadas.

Para (3), incluso si el camino libre salta filas, se pueden elegir cortes no decrecientes colocando cortes iguales en las filas vacías cuando haga falta. Al redondearlos por defecto, las marcas de la fila $i$ están contenidas en $[n_{i-1},n_i+1]$. Para un vector **determinista** de cortes enteros el total en esos intervalos es Poisson de media $N+r$ por independencia de filas. La coincidencia de extremos de algunos intervalos no afecta a la cuenta. Hay $\binom{N+r-1}{r-1}\le 2^{N+r}$ vectores, incluidos los casos $N=0$ y $r=1$. Si en alguna duración de $[N,N+1)$ se supera $C(r+V)+z$, alguno de esos totales supera $C(r+N)+z$. La suma de las cotas exponenciales es a lo sumo
$$
    e^{-z}\sum_{N\ge0}
       \exp\!\big(-(C-(\exp(1)-1)-\log2)(N+r)\big).
$$
Basta $C\ge\exp(1)+\log 2$. El supremo es medible, por ejemplo por continuidad por la derecha en la duración del libre con origen fijo. La elección aleatoria del vector queda cubierta por la unión. Condicionar en el vector ganador y usar la ley de Poisson para su cuenta sería incorrecto.

Al integrar (3) se obtiene para toda regla admisible
$$
     r\le \mathbb E K_r(0,T)
          \le C(r+\mathbb E T)+C'e^{-r}.
$$
En particular basta el primer momento de la duración. No se ha supuesto una identidad de compensación para tiempos anticipativos.

Para dos reglas de $r,s$ filas con presupuestos por fila $\lambda_1,\lambda_2$, las $as$ copias de la primera y $br$ de la segunda ocupan $(a+b)rs$ filas. El presupuesto medio por fila queda acotado por $\theta\lambda_1+(1-\theta)\lambda_2$ con $\theta=a/(a+b)$, y el peso medio por fila queda minorado por la combinación correspondiente. El §1 de esta revisión permite tomar las copias en una única regla admisible. Aproximar los dos supremos independientemente da la desigualdad de concavidad para $\theta$ racional. Para extenderla basta aproximar el peso real por racionales desde el lado que deja el presupuesto por debajo del deseado y usar monotonía. Si las pendientes coinciden es inmediato. La continuidad interior se deduce después de la concavidad y finitud, sin circularidad.

## 3. Intervalo determinista y convergencia en media

En la cota inferior se escoge primero $\mu<\lambda$ y luego una sola regla de altura $r$ como en [56, §3]. Sean $(D_i,W_i)$ las duraciones y pesos de las copias. Con $d=kr+j$, $0\le j<r$, la terminación por primeras llegadas dura $R_j$, de media $j$ y valor cero si $j=0$. Por la ley de los grandes números y $r$ fijo,
$$
 \frac{\sum_{i=1}^k D_i+R_j}{d}
       \ \longrightarrow\ \frac{\mathbb E D_1}{r}\le \mu,
 \qquad
 \frac{\sum_{i=1}^k W_i+j}{d}
       \ \longrightarrow\ \frac{\mathbb E W_1}{r}
                 \ge g(\lambda)-2\varepsilon
$$
en probabilidad. La posible dependencia entre duración y peso del mismo bloque no afecta la convergencia conjunta. La holgura $\lambda-\mu>0$ hace que quepan todos los bloques con probabilidad tendiente a uno. En ese evento el máximo en $[0,d\lambda]$ domina el peso concatenado. El evento de éxito de la construcción en el espacio ampliado implica la cota del máximo, que es un evento de las filas solas. Su probabilidad marginal es por tanto al menos la del éxito. No se toma una ley de filas condicionada en el presupuesto.

Para la otra dirección escribamos $X_d=K_d^0(0,d\lambda)/d$ y
$$
    \delta_d=d^{-1}\mathbb E(T_d-d\lambda)_+.
$$
La regla de duración $\max(d\lambda,T_d)$ es viable, tiene media $d(\lambda+\delta_d)$ y su peso domina $dX_d$ también si la prueba determinista fue inviable. Luego $\mathbb E X_d\le g(\lambda+\delta_d)$. Se tiene $\delta_d\le d^{-1}\mathbb E|T_d-d|\le d^{-1/2}$. Por continuidad, $\limsup_d\mathbb E X_d\le g(\lambda)$. La cota inferior implica $\mathbb E(g(\lambda)-X_d)_+\to0$ porque $X_d\ge0$. La identidad
$$
   \mathbb E|X_d-g(\lambda)|
       =\mathbb E X_d-g(\lambda)+2\mathbb E(g(\lambda)-X_d)_+
$$
prueba (2). Para pendientes deterministas convergentes a un punto de $(1,\infty)$ sirve el encierro indicado en [56]. En particular se puede tomar cualquier subsucesión de alturas a pendiente fija.

## 4. Dos consecuencias cuantitativas elementales

**Cota unilateral para la media finita.** Para $\lambda\ge4$, monotonía y concavidad dan para todo $v>0$
$$
 0\le g(\lambda+v)-g(\lambda)
     \le \frac{g(\lambda)-g(\lambda/2)}{\lambda/2}\,v
     \le C_1 v
$$
por la cota lineal de §2. Como $\mathbb E\exp(T_d/2)=2^d$, integrar la cola sobre $[d\lambda,\infty)$ da
$$
 \delta_d\le \frac{2}{d}
             \exp\!\left(-d\left(\lambda/2-\log2\right)\right).
$$
Por ello, para todo $d\ge1$,
$$
       \mathbb E K_d^0(0,d\lambda)\le d\,g(\lambda)+C_2 e^{-c d\lambda}
                        \qquad(\lambda\ge4).
$$
Esta desigualdad controla el exceso de la media determinista sobre la forma. La desigualdad opuesta a la escala de fluctuaciones exige otros argumentos.

**Cota inferior de la forma.** La misma regla $T=T_r+r(\lambda-1)$ permite recoger, además, todas las marcas de la fila $i$ en $(S_i,S_{i+1})$ para $1\le i<r$. El tiempo $S_{i+1}-S_i$ queda determinado por $S_i$ y la fila siguiente. Dados los procesos anteriores hasta la fila $i-1$, la primera llegada $S_i$ y la fila siguiente completa, los incrementos posteriores a $S_i$ de la fila $i$ siguen siendo los de un Poisson nuevo. El número medio de marcas adicionales en ese intervalo es así $\mathbb E(S_{i+1}-S_i)=1$. Las inserciones preservan las visitas en $S_i$ y los tiempos estrictamente crecientes. El peso medio es al menos $r\lambda+r-1$. Haciendo crecer $r$ resulta $g(\lambda)\ge\lambda+1$ para $\lambda>1$.

## 5. Alcance uniforme y elección aleatoria de pendientes

Sea $D$ un compacto fijo no vacío de $\{(x,y):y-x>1\}$ y usemos para cada $d$ las mismas $d$ filas en todos los intervalos. Se deduce de [56] que para $1\le p<\infty$,
$$
 \left\|\sup_{(x,y)\in D}
     \left|d^{-1} K_d^0(d\,x,d\,y)-g(y-x)\right|\right\|_{L^p}
                  \longrightarrow0.
$$
En esta fórmula $d\,x,d\,y$ son los productos de $d$ por las dos coordenadas. Para cada par determinista, la convergencia en media se obtiene por estacionariedad aplicada a (2). La cota (3) para el intervalo trasladado da momentos uniformes de todo orden fijo del cociente, por lo que hay convergencia en $L^p$.

Para la uniformidad se elige una malla determinista de paso $h$ tan pequeño que los intervalos obtenidos al redondear las dos puntas hacia dentro mantengan duración por fila mayor que uno. Para cada par se encierra el valor entre los de los redondeos hacia dentro y hacia fuera por monotonía, válida con el cero en inviabilidad. Los extremos redondeados forman una lista finita para cada $h$. La norma del máximo de sus errores tiende a cero al crecer $d$. Queda el módulo de continuidad de $g$ a distancia $2h$ en un compacto interior común, que tiende a cero con $h$. El supremo es medible. Para la desviación superior se enumeran las subcadenas en el intervalo abarcador y se maximiza la función continua del centro con las condiciones cerradas de inclusión de sus marcas extremas. Cada uno de esos máximos es semicontinuo superior en los dos tiempos extremos por compacidad de $D$, con valor $-\infty$ en vacío. Se incluye la opción cero del piso. Para la desviación inferior basta una parte densa numerable por semicontinuidad inferior.

Así se pueden elegir las dos puntas con los relojes dentro de ese compacto, sin modificar la ley de las filas. En particular si $\Lambda_d$ permanece en un compacto fijo de $(1,\infty)$ y converge en probabilidad a $\lambda$ se obtiene (2) con $\Lambda_d$ en el argumento, aun con dependencia. Esta conclusión es a escala de ley de grandes números y sin tasa.

Si se permitieran pendientes aleatorias sin control uniforme, incluso la convergencia casi segura de las pendientes sería insuficiente para (2) en media. Por ejemplo, sea $\Lambda_d=\lambda+d^2$ en un evento independiente de las filas de probabilidad $d^{-2}$ y $\lambda$ en su complemento. Casi seguramente sólo ocurren finitos eventos. A pendiente fija $L>1$, recoger las marcas en la última fila después de $T_d$ hasta $dL$ cuando $T_d\le dL$ da
$$
 d^{-1}\mathbb E K_d^0(0,dL)
             \ge d^{-1}\mathbb E(dL-T_d)_+\ge L-1 .
$$
El evento raro aporta por sí solo al menos $d^{-2}(\lambda+d^2-1-g(\lambda))$ al error absoluto medio a pendiente $\Lambda_d$. Esta observación delimita el alcance del enunciado y no afecta a las pendientes deterministas de [56].
