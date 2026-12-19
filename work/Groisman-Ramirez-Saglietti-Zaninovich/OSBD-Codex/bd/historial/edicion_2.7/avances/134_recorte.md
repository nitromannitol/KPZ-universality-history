# 134 · Estimación espacial a edad finita antes de la activación

15 de diciembre de 2026, versión 1. BD bilateral clásico con relojes ordinarios de tasa uno sobre la recta y adhesión lateral, $h_x(0)=-rx$. De [085] v1 se usan sólo §§1–2 y el argumento de (556) con una prueba convexa diferente. También usamos el cono de [001] v2 §1, (72) de [013] v2 §1 y [081] v1 §3, (510). Esos ingredientes se prevén de nuevo en los capítulos 05 y 06 de la reconstrucción. No necesitamos (506), (515), (525), contactos ni una cota previa para el módulo de $v'$.

Escribimos $\ell(t)=\log(2+t)$. En compactos de precios interiores y a todo tiempo determinista $T\ge0$, para $X_n=h_{a+n}(T)-h_a(T)+rn$, $n\ge1$, $y\ge1$,
$$
         \mathbb P\{|X_n|\ge C\sqrt{ny}(\ell(T)+y)\}\le C e^{-d y}.
 \tag{975}
$$
En particular para todo $p\ge1$,
$$
            \|X_n\|_p\le C\sqrt{np}(\ell(T)+p).
 \tag{976}
$$
Este control es anterior al de [129]. Sirve para concentrar simultáneamente las diferencias en familias polinómicas, con fallos de cualquier orden de potencia a coste logarítmico.

## 1. Truncar el parámetro y el gradiente por separado

Fijados $N\ge1$ y $1\le y\le N$, sea
$$
     B=K(\ell(T)+y),\qquad \theta=\alpha(y/N)^{1/2}/B .
$$
La constante $K$ se elegirá grande y $0<\alpha\le1$ pequeño. Sea $f(x)=\cosh(\theta x)$ hasta $|\theta x|\le y$, prolongada por sus tangentes, y $\psi(x)=\cosh(\min(|\theta x|,y))$. Se tiene $1\le\psi\le\min(f,e^y)$, $\psi(x+z)\le\psi(x)e^{\theta |z|}$ y $0\le f''\le\theta^2\psi$ casi en todas partes. La derivada de $f$ es absolutamente continua.

Usamos de [085] v1 §§1–2 el cambio de separación de $n$ a $n+1$ a tiempo $T$ con el mismo precio $r$. La deriva $\mathcal D R$ de (554) es no negativa. Se reclama
$$
 \int_0^T\!\!\int_{\mathbb R}\psi(z+r)\mathbb E\mathcal D R\,dz\,du
                      \le C B^2\mathbb E f(X_n).
 \tag{977}
$$
A corte fijo $u$ distinguimos las dos orientaciones de pago del §2 de esa nota. El perfil ordinario al corte es $\bar h_i=h_{i+1}$ en la primera y $\bar h_i=h_i$ en la segunda. En la primera orientación el perfil completo se puede generar desde la recta trasladando los relojes previos una columna, salvo constante aditiva, independientemente del futuro. Para cada uno por separado sea $V$ dos más el máximo de los módulos de sus gradientes en las filas con acceso a los dos destinos o a uno de ellos y sus vecinas a distancia a lo sumo cinco. Entonces
$$
                       \mathbb P(V>b)\le C(1+T)e^{-c b}.
$$
En efecto el número esperado de filas es $O(1+T)$ aun con sitios finales muy separados y se usa (72) en independencia de los accesos.

Si una de las dos contribuciones de la orientación es positiva, (555) asegura que $\mathcal D R\le C V$ y que $|z-\bar X_n|\le C V$, siendo $\bar X_n$ la lectura en el correspondiente ambiente de pago sin marca añadida. En efecto la sustitución en todas las ofertas cuesta a lo sumo $V$, y las dos ofertas centrales están a distancia $C V$ del máximo, luego también los dos máximos separados. Así para $V>B$ basta integrar en un intervalo de longitud $C V$ con peso $\le e^y$. El coste total no supera
$$
              C e^y T(1+T)(1+B)^2e^{-c B}\le C
$$
al elegir $K$ grande.

Si $V\le B$, por los cuatro pagos de [085] v1 §2 se inserta una marca y se cobra un salto de uno de los máximos de clase. La marca cambia las alturas ordinarias en a lo sumo $C B$. En la imagen, llamando $X$ a la diferencia compensada, se tiene $|z-X|\le C B$ y el salto necesario está contenido en la banda de largo $C B$ bajo el máximo terminal común de las ofertas, con el precio $rn-z$ en el segundo destino. Al aplicar Mecke para cada caso, la marca identifica sin multiplicidad la arista del corte. Sólo retenemos la condición en $z$ y la longitud del salto dentro de la banda. En la imagen ordinaria, sumando en las marcas a $z$ fijo, ésta cuesta a lo sumo $C B$ por monotonía del máximo de clase. Además $\psi(z+r)\le C\psi(X)$ en el intervalo permitido pues $\theta B\le1$. El coste, incluida la integral en $z$, es $\le C B^2\mathbb E\psi(X_n)$. Esto termina (977).

## 2. Sumar en distancias

Por (510), la comparación de los extremos de la separación de [085] v1 §1 y el centrado, se tiene
$$
 \mathbb E f(X_{n+1})-\mathbb E f(X_n)
    \le\int_0^T\!\!\int_{\mathbb R} f''(z+r)\mathbb E\mathcal D R\,dz\,du .
$$
En efecto $f$ es, salvo una función afín, la integral de $(x-s)^+$ contra $f''(s)\,ds$ de soporte compacto y se usa $s=z+r$. Así para $n\le N-1$,
$$
                 \mathbb E f(X_{n+1})
        \le(1+C\theta^2 B^2)\mathbb E f(X_n).
$$
En distancia uno el lado inicial es acotado por (72) y $\theta\le1/K$. Resulta $\mathbb E f(X_N)\le C\exp(C\alpha^2 y)\le C e^{y/2}$ eligiendo $\alpha$ después de $K$. En $|X_N|\ge y/\theta$ tenemos $f(X_N)\ge e^y/2$. Para $y>N$ basta la suma de $N$ gradientes y (72), que da directamente $\mathbb P\{|X_N|\ge C(N+y)\}\le C e^{-dy}$. Esto prueba (975) y (976) sigue integrando la cola, o por dominación con la misma función de una exponencial trasladada.

