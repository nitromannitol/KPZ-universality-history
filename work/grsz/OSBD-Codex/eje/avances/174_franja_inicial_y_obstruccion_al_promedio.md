# Una franja inicial que sesga a la vez todas las alturas

**13 de diciembre de 2026.** Una desviación positiva en una banda inicial puede elevar un promedio sobre muchas columnas. Demostramos una cota inferior de su probabilidad. La optimización de la longitud de la banda tiene en cuenta las diferencias de centros entre todas las direcciones de la muestra.

## 1. Resultado

Fijemos $0<a<b<1$, $n\le T\le n+1$ y $n^a\le j\le 2n^b$. Tomemos desde un mismo origen determinista las $k$ columnas iniciales, $j\le k<j+L$, en los mismos relojes, con $1\le L\le j$ y
$$
                       D=L/j^{2/3}.
$$
Escribamos $X_k$ para la altura normalizada de visitas completas de [170, (1)] tomando el tiempo $T$ en vez de $n$. En esta nota en inviabilidad se conserva $-\infty$. Ponemos $f(x)=\tanh x$ con $f(-\infty)=-1$ y $\pi$ la ley de Tracy–Widom GUE.

Hay constantes $c,C,\epsilon_0>0$ según $a,b$ tales que para $0<\epsilon<\epsilon_0$ fijo, si
$$
                      \epsilon(1+D)\le c\log n ,
$$
para todo $n$ suficientemente grande según $\epsilon$ se tiene
$$
      \Pr\left\{\frac1L\sum_{k=j}^{j+L-1} f(X_k)
                              \ge\pi f+c\epsilon\right\}
                       \ge c\epsilon\exp[-C\epsilon(1+D)] .        \tag{1}
$$
Se pueden reducir $c$ y aumentar $C$ en las distintas apariciones para usar una sola pareja. Se trata de una probabilidad para cada muestra determinista. La afirmación se extiende, ajustando constantes, a las alturas reiniciadas con los perfiles y perturbaciones de [170], aun exigiéndola simultáneamente para todos ellos.

## 2. La banda común y el costo de cambiar de dirección

Por traslación tomamos tiempo inicial cero, $\lambda=T/j$, $\theta_k=T/k$ y
$$
                  m=\left\lfloor\frac{\epsilon j}{(1+D)^2}
                                                        \right\rfloor.
$$
Para $n$ grande es $\ge\epsilon j/(2(1+D)^2)$ por las hipótesis. Pedimos $\epsilon_0<1/4$. En las $m$ primeras filas usamos el intervalo de tiempo $[0,m\lambda]$. Sean $W$ su valor de visitas menos $m g(\lambda)$ dividido por $s_m(\lambda)=\sqrt\lambda\,m^{1/3}$ y $Z_k$ el análogo en las siguientes $k-m$ filas, en $[m\lambda,T]$ con su propia pendiente $\mu_k=(T-m\lambda)/(k-m)$. Son cajas deterministas y $W$ es independiente del vector de todos los $Z_k$.

Pongamos
$$
   H_k=k g(\theta_k)-m g(\lambda)-(k-m)g(\mu_k).
$$
Se cumple para alguna constante $C_1$ independiente de $\epsilon$,
$$
                 0\le H_k\le C_1\epsilon s_k(\theta_k).           \tag{2}
$$
En efecto, $\theta_k$ es la media ponderada de las dos pendientes, y
$$
          \lambda/\theta_k-1=(k-j)/j\le D j^{-1/3},\qquad
         \mu_k-\theta_k=-\frac m{k-m}(\lambda-\theta_k).
$$
Usamos concavidad y [64, (2)] en $\theta_k$ hacia ambas pendientes con $H$ de esa fórmula suficientemente grande según $a,b$. Los términos lineales se cancelan y el lado superior en crudo es a lo sumo
$$
           C\sqrt{\theta_k}\left(
             (m+m^2/(k-m))D^2 j^{-2/3}+k\theta_k^{-2H}\right).
$$
Al dividir por $s_k(\theta_k)$ se obtiene (2), absorbiendo un $o(1)$ uniforme para $n$ grande según $\epsilon$.

Por concatenación y (2),
$$
     X_k\ge
       \frac{s_m(\lambda)}{s_k(\theta_k)}W
                    -C_1\epsilon+r_k Z_k,\qquad
           r_k=\frac{\sqrt{1-m/j}}{(1-m/k)^{1/6}}.
$$
Interpretamos la cota como trivial si una pieza es inviable. Se tiene $1-\epsilon\le r_k\le1$ y
$$
      \frac{s_m(\lambda)}{s_k(\theta_k)}
         =(k/j)^{1/6}(m/j)^{1/3}
            \ge 2^{-1/3}\epsilon^{1/3}(1+D)^{-2/3}.
$$
Por tanto, fijada una constante $M>0$, si
$$
                 W\ge 2^{1/3}(M+C_1)
                             \epsilon^{2/3}(1+D)^{2/3},           \tag{3}
$$
entonces simultáneamente $X_k\ge M\epsilon+r_k Z_k$.

## 3. Probabilidades

Escribamos $Z\sim\pi$. Para $M\epsilon\le1$ hay un $c_0>0$ independiente de $M,\epsilon$ tal que
$$
 \begin{split}
        \mathbb E f(M\epsilon+r_k Z)
           &\ge\mathbb E f(M\epsilon+Z)-\epsilon\mathbb E |Z|\\
           &\ge\pi f+(c_0 M-\mathbb E |Z|)\epsilon .
 \end{split}                                                       \tag{4}
$$
En efecto $c_0$ se puede tomar como la esperanza del mínimo de $f'(Z+u)$ en $0\le u\le1$. Es estrictamente positiva y $\mathbb E|Z|<\infty$ por [87, §6]. Fijamos $M$ para que $c_0 M-\mathbb E|Z|\ge4$ y reducimos $\epsilon_0$ para garantizar $M\epsilon_0\le1$.

Las leyes de $Z_k$ y $W$ distan de $\pi$ en Kolmogorov a lo sumo $C_\epsilon n^{-\delta}$ con $\delta>0$ según $a,b$. En efecto las alturas son al menos $n^{a/2}$ para $n$ grande y las pendientes al menos $n^{(1-b)/2}$. Basta [75, (1)] y [61, (1)] con [63, (1)] puntual, como en [171, (4)] para cada caja, permitiendo la inviabilidad con su valor crudo. Por integración de la prueba creciente de variación dos, (4) implica $\mathbb E f(M\epsilon+r_k Z_k)\ge\pi f+3\epsilon$ uniformemente para $n$ grande. La media de esas pruebas sobre $k$ es a lo sumo uno y al menos $-1$. En consecuencia supera $\pi f+\epsilon$ con probabilidad al menos $\epsilon$. Esto no requiere independencia entre sufijos.

Por [173, (2)] y por monotonía cuando el nivel es menor que uno, la probabilidad de (3) es al menos
$$
       c'\exp(-C'\epsilon(1+D))-C_\epsilon n^{-\delta}.
$$
Tomamos la constante de la hipótesis en §1 menor que $\delta/(2C')$ para conservar al menos la mitad del primer término. Por independencia del prefijo con todos los sufijos y monotonía de $f$ obtenemos (1).

Para la versión de OSBD, por [61, (1)] la variación en todas las alturas crudas a la vez es $O_A(\log n)$ salvo excepción de orden arbitrario, respecto de las visitas con las puntas nominales. Se usa aquí una ventana trasladada al origen elegido y la viabilidad simultánea. Tras normalizar el error es $o(1)$, y como $f$ es de Lipschitz se absorbe en la mitad del margen de (1). La excepción se resta de la probabilidad sin alterar el orden de la cota inferior.
