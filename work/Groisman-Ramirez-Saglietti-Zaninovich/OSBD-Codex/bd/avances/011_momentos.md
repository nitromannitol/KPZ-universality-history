# 011 · Concentración exponencial en la escala mejorada

14 de diciembre de 2026, versión 1. En el BD lateral de 001 v2 con ley ordinaria, fijemos una de las dos clases siguientes de lecturas $F$ a tiempo $T\ge2$.

**Rectas.** El premio $W_T(r;y)$ de 002 v2, con $r$ en un compacto de $(-r_*,r_*)$ y destino entero determinista. Incluye $B_T$.

**Semillas.** El premio $H^+_{0,T}(x,y)$ de 010 v1 con extremos enteros deterministas y $(y-x)/T$ en un compacto de $\mathcal I$.

Usamos 004 v1, 005 v2, 009 v2 y 010 v1, con sus dependencias. Para $S_T=\sqrt{T/\log(2+T)}$ existen constantes positivas $c,C$ uniformes en cada uno de esos compactos tales que
$$
                 \mathbb E \exp(c|F-\mathbb E F|/S_T)\le C .
 \tag{62}
$$
El centro sigue siendo la media exacta. En particular en todo orden $p\ge1$ la norma del error es a lo sumo $C p S_T$. La estimación no implica una cola gaussiana a esta escala.

## 1. Datos de la codificación

Sea $G$ el promedio sobre $L=\lfloor T^{1/4}\rfloor$ traslaciones espaciales de $F$ en los mismos relojes, como en 005 §2 o 010 §4. Para una recta la traslación incluye la corrección del término afín en el destino, para que todas las medias coincidan. Escribimos $Y=G-\mathbb E G$, $d_e=(\Delta_e G)^+$ y $Z_l=\sum_e d_e^l$ para los bits de 005. Hay un evento $\mathcal A$ tal que para todo $m$ fijo
$$
 \begin{aligned}
 &\mathbb P(\mathcal A^c)\le C_m T^{-m},\qquad
        Z_1+Z_2+Z_4\le C T\ \text{en }\mathcal A,\\
 &\sup_e\mathbb E d_e\le C T^{-1/8},\qquad
   \|G-F\|_p\le C_p T^{1/4} \quad (1\le p<\infty).
 \end{aligned}
 \tag{63}
$$
En efecto en (26) de 005 el argumento anterior al paso a la esperanza da el control con este tipo de error a cada exponente fijo. La prueba de (58) en 010, en el buen evento de (55)–(56) para las dos orientaciones del tiempo, está dominada por una suma finita de los mismos costos, con duración comparable a $T$. En la inversión se puede integrar el error uniforme dado el instante de la última marca. Para las rectas basta la prueba de (28) de 005, usando (25) para esas pendientes como en 010 §2. Los factores deterministas de la recta no cambian al invertir un bit. Se hace unión sobre las $L$ traslaciones, se usa convexidad y se obtienen las tres cotas simultáneas.

La segunda línea de (63) es (57), (61) para las semillas. En rectas, (24) da la última cota por telescopía y la estimación de un bit se prueba como en (60)–(61). Una disminución exige una marca de una ruta óptima original en la celda. La comparación por las amplitudes originales y (26) dan la suma de potencias de orden 16 de los borrados con esperanza $O(T)$, y la cuenta de celdas por banda de (60) depende sólo del cono. Esto evita usar una identidad de masa para el perfil inclinado.

Para el control del error necesitaremos además
$$
             \big\|\#\{e:\Delta_e G\ne0\}\big\|_q\le C_q(1+T)^C
             \quad(1\le q<\infty).
 \tag{64}
$$
Aun para un aumento por inversión del bit debe haber en algún óptimo modificado una marca de la celda modificada. Tras la última de ellas, la lista posterior usada está en el ambiente original. En particular la distancia desde la celda al destino no excede la longitud máxima original de listas que terminan en el destino, pues en cada paso posterior se avanza a lo sumo una unidad. Para una pérdida se tiene el mismo límite directamente. En cada celda hay a lo sumo $K_z$ bits posibles, calculados antes de la inversión. La suma sobre los recintos de 005 §1, ahora sin restricción a una ruta, tiene normas polinómicas por Minkowski y el corte según el cono. Sumar sobre los $L$ destinos da (64).

Finalmente, uniformemente para $|\theta|\le 4/S_T$,
$$
       \mathbb E e^{\theta Y}+\mathbb E e^{\theta (F-\mathbb E F)}
          \le C(1+T)^C,\qquad
       \mathbb E|Y|^4\le C(T\log(2+T))^2 .
 \tag{65}
$$
En las rectas basta (8) con constantes del compacto y Jensen, agrandando constantes para tiempos acotados por el cono. En semilla, (10) da para $|F-Tg((y-x)/T)|$ una cola $C(1+T)^C e^{-d\min(u^2/T,u)}$ hasta $u=T$. Se prolonga hasta $C_0T$ por monotonía y ajuste de $d$, y después por el cono si $C_0$ es grande. Se integra con truncación por uno para obtener el control de norma cuarta y un desplazamiento de la media de orden $\sqrt{T\log(2+T)}$. Para el exponencial se completa el cuadrado en el primer régimen y se usa $4/S_T<d/2$ para $T$ grande en el segundo. Recentrar y pasar al promedio por Jensen conserva un prefactor polinómico. A tiempo acotado la cola factorial basta.

## 2. Aplicación al exponencial con ambos signos

Sean $M(\theta)=\mathbb E e^{\theta Y}$, $f=e^{\theta Y/2}$ y $|\theta|\le1/S_T$. En la parte donde $d_e>0$ y $\mathcal A$ ocurre, $d_e\le(CT)^{1/4}$, por lo que
$$
              |\Delta_e f|\le C|\theta|e^{\theta Y/2} d_e.
$$
Esto vale también para $\theta<0$, pues $|\theta|d_e$ está uniformemente acotado. La contribución a la suma de segundas potencias esperadas, en esta mitad de las inversiones y con $\mathcal A$, es a lo sumo $C\theta^2T M(\theta)$ por (63). Para los cuadrados de primeras normas usamos Cauchy con peso $d_e$ y obtenemos
$$
 \begin{aligned}
 \sum_e\big(\mathbb E[\mathbf1_{\mathcal A}\mathbf1_{\{d_e>0\}}
                                      |\Delta_e f|]\big)^2
 &\le C\theta^2(\sup_e\mathbb E d_e)
             \mathbb E[\mathbf1_{\mathcal A}e^{\theta Y}Z_1]\\
 &\le C\theta^2 T^{1-1/8} M(\theta).
 \end{aligned}
$$

En el resto de esa mitad la suma de segundos momentos es $O_m(T^{-m})$ para cada $m$. En efecto Cauchy en la medida de probabilidad por conteo la acota por
$$
 \big(\mathbb E[\mathbf1_{\mathcal A^c}\#\{e:d_e>0\}]\big)^{1/2}
 \left(\sum_e\mathbb E[\mathbf1_{\{d_e>0\}}|\Delta_e f|^4]\right)^{1/2}.
$$
El primer factor decrece más rápido que toda potencia por (63)–(64). En el segundo usamos $|\Delta_e f|^4\le8(f(\omega)^4+f(\omega^e)^4)$. Al invertir el bit en el segundo sumando se cambia el signo de $\Delta_eG$. Así basta la media de $8e^{2\theta Y}$ por el conteo de (64), polinómica por (65) y Cauchy. La misma cota de error para los cuadrados de primeras normas se deduce por Jensen. No se afirma que $\mathcal A$ se conserve al invertir el bit.

Por simetría de cada inversión las normas a primera o segunda potencia sin restricción al evento se recuperan duplicando sus respectivos integrales sobre $d_e>0$. Si $\Delta_e G=0$ tampoco cambia $f$. Por tanto, poniendo $A_i=\sum_e\|\partial_e f\|_i^2$ con las semidiferencias de 005 v2 §3,
$$
      A_2\le C\theta^2 T M(\theta)+C T^{-10},\qquad
      A_1\le C\theta^2 T^{1-1/8}M(\theta)+C T^{-10}.
$$
Tomemos $Q=C\theta^2 T M(\theta)+C T^{-9}$ con $C$ grande. Entonces $A_2\le Q$ y $A_1\le T^{-1/8}Q$. La interpolación de Walsh de 005 v2 §3 da
$$
       M(\theta)-M(\theta/2)^2=\operatorname{Var}f
           \le C\theta^2 S_T^2 M(\theta)+C T^{-9}.
 \tag{66}
$$
La estimación usa $L^2$ del exponencial, disponible por (65).

## 3. Iteración y retirada del promedio

Como $M(\theta/2)\ge1$, eligiendo $c>0$ suficientemente pequeño, para $|\theta|\le c/S_T$ obtenemos
$$
          \log M(\theta)\le 2\log M(\theta/2)
                         +C\theta^2 S_T^2+C T^{-9}.
$$
Iteramos hasta el primer entero $k$ con $N=2^k\ge T^2$. Los errores se suman a lo sumo a $C\theta^2 S_T^2+C NT^{-9}$. Para el término final, por centrado, Taylor y Cauchy,
$$
 N\log M(\theta/N)
    \le C\frac{\theta^2}{N}(\mathbb E Y^4)^{1/2}
                        (\mathbb E e^{2|\theta||Y|/N})^{1/2}\le C.
$$
En efecto la segunda esperanza es acotada por Jensen con exponente $1/N$ y (65), y la primera usa (65) directamente. Así $M(\theta)\le C$ en el intervalo indicado.

Para devolvernos a $F$ restringimos a $|G-F|\le T^{1/3}$. Allí el cambio en el exponente a la escala propuesta tiene módulo acotado. El complemento tiene probabilidad menor que cualquier potencia de $T^{-1}$ por (63), eligiendo el orden de momento suficientemente grande. Por Cauchy y (65) el aporte de ese complemento al exponencial de $F-\mathbb EF$ está uniformemente acotado para ambos signos. Esto demuestra (62).
