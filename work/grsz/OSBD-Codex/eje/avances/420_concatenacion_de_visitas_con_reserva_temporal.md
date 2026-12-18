# Concatenación de visitas con reserva temporal

**15 de diciembre de 2026. Objetivo B.** El error cuadrático de la ley de una altura permite una cola inferior exponencial a desviaciones grandes. Cuando se divide una banda muy larga, los bloques individuales pueden fallar en el acceso. Usamos un tiempo adicional para esos bloques y hacemos arrancar cada bloque en un tiempo determinado por las filas anteriores.

## 1. Resultado

Sea $K_d(t)$ el máximo crudo del número de marcas de una cadena que visita cada una de $d\ge1$ columnas consecutivas en orden, en un intervalo abierto de duración $t$. El valor es $-\infty$ si es inviable. Se usan las columnas ordinarias independientes de Poisson de tasa uno. El intervalo y las columnas iniciales son deterministas. Hay constantes $C,\lambda_0$ absolutas tales que para $\lambda\ge\lambda_0$ y $1\le x\le d$,
$$
 \boxed{\displaystyle
  \Pr\{K_d(d\lambda)<d g(\lambda)-C\sqrt\lambda\,d(x/d)^{2/5}\}
                                                       \le e^{-x}.} \tag{1}
$$
No hay tope para $d$. Se usa $g$ para la forma física de [56] y no se pone piso en (1). Las opciones de inclusión de extremos sólo pueden mejorar la cota.

## 2. Un bloque

Sea $M=\sqrt\lambda$, $\mu\in[\lambda/2,\lambda]$, $s=k\mu$ para $k\ge1$ entero. Ponemos $U=\max(K_k(s),0)$ y $D=(k g(\mu)-U)_+$. Por [407, (1)] con $p=2$ y referencia $\ell=\mu$, aplicada a la lectura de visitas sin perturbaciones,
$$
                       \|D\|_2\le C M k^{1/3}.                       \tag{2}
$$
Aquí sólo se necesita un momento y la constante se puede tomar común para todo $M$ suficientemente grande. En particular usamos [407] ya obtenido mediante [247] y el acoplamiento con los factores de escala físicos. No se presupone una extensión del control de [61, (2)] sin grado.

Para todo $q>0$ fijo y $M$ suficientemente grande según $q$,
$$
                  \mathbb E e^{qD/(Mk)}\le C_q.                     \tag{3}
$$
En efecto $k g(\mu)\le s+C M k$ por (2) para una sola columna, pues entonces $U$ es Poisson de media $\mu$ y $g(\mu)\le \mathbb EU+\mathbb E(g(\mu)-U)_+$. Para ver una cota inferior de $U$ avanzamos por la primera marca disponible de cada una de las primeras $k-1$ filas y llamamos $S$ al tiempo de llegada así obtenido, cero para $k=1$. Se permite prolongar los relojes después del intervalo. Tenemos $S$ suma de $k-1$ exponenciales independientes de tasa uno. Condicionalmente a $S$, la cuenta $N$ en la última columna en el tiempo restante tiene ley de Poisson de media $(s-S)_+$. Siempre $U\ge N$. Si $N=0$ esta desigualdad usa sólo el piso. Con $t=q/(M k)$,
$$
 \begin{aligned}
   \mathbb E e^{tD}
    &\le 1+e^{t(s+C M k)}
                     \mathbb E\exp\{(s-S)_+(e^{-t}-1)\}\\
    &\le 1+\exp\{C q+s t^2/2\}\,\mathbb E e^{tS}
       \le 1+\exp\{C q+q^2/2\}(1-t)^{1-k}.
 \end{aligned}
$$
La última potencia es $\le e^{2q/M}$ si $t\le1/2$. Esto prueba (3).

Sea $F$ la falta de acceso en el bloque. Por el mismo avance aplicado a las $k$ filas y Chernoff,
$$
             \Pr(F)\le 2^k e^{-s/2}\le e^{-c M^2 k}.
$$
En $F$ empezamos de nuevo desde la primera fila de ese bloque después de $s$, tomando en orden la primera marca de cada columna. Escribimos $W$ para la duración de esta operación, con $W=0$ en $F^c$. La duración condicional en $F$ es suma de $k$ exponenciales independientes de tasa uno porque usamos sólo los tiempos posteriores a $s$. Por tanto
$$
             \|W\|_2\le C k e^{-c'M^2 k},\qquad
                 \mathbb E e^{q W/(Mk)}\le C_q .
$$
Al combinar (2) y (3) para $q=4$ con estas dos cotas, por Cauchy–Schwarz y $e^z-1\le z e^z$ para $z\ge0$,
$$
          \mathbb E\exp\{(D+W)/(M k)\}
                       \le 1+C k^{-2/3}\le\exp(C k^{-2/3}).        \tag{4}
$$
En ambos casos se ha construido una cadena de visitas con premio al menos $U$, dentro de una duración $s+W$, con permiso de incluir la marca final del tiempo adicional.

## 3. Duración para toda la banda

Sea $h=\lfloor(d/x)^{3/5}\rfloor\ge1$. Partimos la banda en intervalos deterministas consecutivos de alturas $k_i$ entre $h$ y $2h$, añadiendo el sobrante a la última pieza. Para una constante $L$ que fijamos a continuación usamos en todos los bloques
$$
                            \mu=\lambda-L M h^{-2/3}.
$$
Después de elegir $L$ aumentamos $\lambda_0$ de modo que $\mu\ge\lambda/2$ para todo $h\ge1$. Las constantes de §2 se tomaron en ese rango sin depender de $L$.

El primer bloque comienza al abrir el intervalo y cada uno de los siguientes al terminar el anterior, con su eventual tiempo adicional. Este tiempo de inicio es función de las filas precedentes. Podemos construir la concatenación en relojes prolongados y examinar al final si cabe en el intervalo dado. Condicionalmente a todas las filas de los bloques anteriores, los relojes de las nuevas filas desde ese inicio tienen la ley ordinaria. Por tanto se multiplica (4) con $1/(2 M h)\le1/(M k_i)$ y se obtiene
$$
          \mathbb E \exp\left\{\frac{\sum_i(D_i+W_i)}{2 M h}\right\}
                    \le \exp\{C d h^{-5/3}\}.
$$
Para $L/4\ge C+1$, salvo fallo de probabilidad $\le e^{-d h^{-5/3}}\le e^{-x}$ se tiene
$$
                     \sum_i(D_i+W_i)\le (L/2) M d h^{-2/3}.
$$
Entonces la duración total es estrictamente menor que $d\lambda$ y las cadenas se pueden concatenar en el intervalo abierto. La eventual marca de término de cada bloque es anterior a la primera del siguiente. La suma de premios es al menos $d g(\mu)-(L/2) M d h^{-2/3}$. Por [115, (2)] y concavidad, $g(\lambda)-g(\mu)\le C(\lambda-\mu)$ uniformemente en el rango usado. Como $h\ge(d/x)^{3/5}/2$, el premio da (1). $\square$
