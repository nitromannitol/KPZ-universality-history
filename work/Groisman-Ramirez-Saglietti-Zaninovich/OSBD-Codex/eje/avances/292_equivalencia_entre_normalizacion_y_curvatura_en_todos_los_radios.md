# Equivalencia entre normalización y curvatura en todos los radios

**14 de diciembre de 2026. Objetivo B.** La ley a escala de radio finito permite una reducción en las dos direcciones. La parte necesaria usa sólo la semilla puntual y funciona incluso si se ignora la existencia de una segunda derivada clásica. Escribimos $V_M,C_M,D_h,B_p$ como en [284]–[285] y $p_M=r(M^{-2})/M$.

## 1. Equivalencias

Las siguientes afirmaciones son equivalentes.

1. Para toda sucesión determinista de enteros $k\to\infty$ y de $\ell=t/k\to\infty$, la semilla de [59] satisface
$$
       \frac{h_S(t,k)-k g(\ell)}{\sqrt\ell\, k^{1/3}}
                  \ \Longrightarrow\ {\rm TW}_{\rm GUE}.           \tag{1}
$$
2. Se cumple [291, (5)–(6)] con $B=K^{1/3}$ para todas las sucesiones allí consideradas.
3. Para $M,K\to\infty$ sin restricción se tiene $B_{p_M}(K)/K^{1/3}\to1$.
4. Para $M\to\infty$, $h\downarrow0$ sin restricción se tiene $D_h(p_M)\to2$.
5. Para esos mismos límites,
$$
           D_h(p)=2/|p|^3+o(1),\qquad
           \frac{C_M(p+h)-C_M(p)}h=2/|p|^3+o(1)                   \tag{2}
$$
localmente uniformemente en $p<0$.
6. En algún semieje de precios $r<-r_0$, $v'$ es localmente absolutamente continua y
$$
        \lim_{m\to\infty}\operatorname*{ess\,sup}_{r<-m}
                   \left|\,|r|^3 v''(r)/2-1\right|=0.              \tag{3}
$$
Aquí $v''$ en (3) es la derivada casi por doquier. En particular si se sabe por otra prueba que $v\in C^2$ en ese semieje, (3) equivale al equivalente puntual ordinario $v''(r)\sim 2/|r|^3$. Bajo cualquiera de las seis condiciones, donde exista la segunda derivada clásica al acercarse al eje se tiene ese equivalente.

**Demostración.** La segunda implica la primera. Para la recíproca hacia la tercera sea $K=k$ entero. La variable en (1) es la de [291, (6)] multiplicada por $\lambda=B_{p_M}(k)/k^{1/3}$. Se puede usar piso pues el acceso falla con probabilidad tendiente a cero. La ley límite real $W$ en [291, (6)] no es la masa en cero. Si sobre una subsucesión $\lambda\to0$, por ajuste se obtendría esa masa. Si $\lambda\to\infty$, tomando $\delta>0$ con $\Pr(|W|>\delta)>0$ y usando Portmanteau se perdería el ajuste. Para un límite finito positivo $\lambda_*$ se tendría $\lambda_*W\stackrel{\rm ley}=W$, que por iteración hacia cero exige $\lambda_*=1$. Esto prueba la tercera para enteros, y la monotonía de $B$ entre enteros consecutivos la da para $K$ real.

La tercera implica la segunda por la sustitución de escalas de [291, §3], cuyo único requisito para ese paso es el cociente tendiente a uno.

La tercera equivale a la cuarta por [285, (7)]. En una dirección basta $h=1/B_{p_M}(K)$. En la otra, para cualquier $h\downarrow0$ tomamos $K=4h^{-2}/w_h(p_M)\to\infty$, pues $w_h$ está acotado y es positivo, y el reloj da exactamente $B=1/h$.

Para pasar de la cuarta a la quinta ponemos
$$
 \bar M=M/\sqrt{C_M(p)},\qquad
           \bar p=Mp/\bar M,\qquad \bar h=Mh/\bar M.
$$
La relación $v'(Mp)=\bar M^{-2}$ y la inversa única de [271] dan $\bar p=p_{\bar M}$. Además $\bar M/M\to|p|$ localmente uniformemente en el sentido de diferencia tendiente a cero. Denotando con superíndice el parámetro de la diferencia simétrica, por cambio de unidades
$$
          D_{\bar h}^{\bar M}(\bar p)
                   =(\bar M/M)^3 D_h^M(p).
$$
La cuarta prueba la primera parte de (2) para cualquier sucesión de precios en un compacto negativo. La segunda se deduce por [284, (2)] con desplazamiento uno. El regreso a la cuarta se obtiene con $p=p_M\to-1$.

La segunda parte de (2) en un entorno de $-1$ asegura que para todo $\varepsilon>0$, $M$ suficientemente grande y $0<h\le h_0(\varepsilon)$, el cociente correspondiente en $p=-1$ está entre $2-\varepsilon$ y $2+\varepsilon$. Si fallara la uniformidad se elegiría una sucesión con $M\to\infty,h\to0$. Es decir, para $r=-M$ y $s=M h$,
$$
    2-\varepsilon\le
       |r|^3\frac{v'(r+s)-v'(r)}s
                                      \le2+\varepsilon .           \tag{4}
$$
Tomando primero $\varepsilon=1$, se obtiene Lipschitz local en un semieje, y volviendo a todo $\varepsilon$ y haciendo $s\downarrow0$, se deduce (3). Esto incluye el control en todos los puntos de existencia de la derivada, incluso los excepcionales para la medida de Lebesgue. Por último, desde (3) con la continuidad absoluta, para $p$ en un compacto negativo y $|u|\le h$ se integra $M^3v''(M(p+u))$ contra el promedio uniforme en $[0,h]$ o el núcleo triangular $(h-|u|)_+/h^2$. Resultan los dos cocientes de (2) con los errores afirmados. $\square$

No basta un equivalente casi por doquier de una densidad si la medida de curvatura admite además una parte singular. En la condición sexta se descarta ésta explícitamente.

## 2. Consecuencias de una cota sumable y empalme condicional

Si se obtiene [285, (9)] en un compacto que contenga a $-1$ en el interior, se prueba la condición cuarta por [285, §3] y por tanto todo el objetivo B. Además $v\in C^2$ en un semieje por la suma uniforme a $M$ fijo. Con $M=c^{-1/2}$,
$$
             G''(c)\sim -M^3/2,\qquad
       \chi(r(c))\sim M^2,\qquad
       \sigma(c)\sim M^{1/3},\qquad \tau(c)\sim 2M^{-4/3}.             \tag{5}
$$
Aquí $\chi$ es la varianza espacial por sitio de los gradientes sumados, y $\sigma^3=v''\chi^2/2,\ \tau=2\sigma^2/\chi$. Para la existencia de $\chi$ a cada precio fijo suficientemente negativo usamos [la revisión de 285, §6](revision_285.md) y su [segunda revisión](revision_285_variante.md). La hipótesis (9) compara las amplitudes en dos longitudes de razón entre uno y dos evaluando en la misma subventana. El error es sumable diádicamente. Se pasa a la varianza por (1) de [279] con un orden mayor que dos y se identifica el equivalente por [279, (3)]. Las demás fórmulas se deducen de [285, §3].

**Empalme.** Supongamos el objetivo B y las siguientes afirmaciones de la línea interior, con las definiciones de 74 y 76 en la auditoría indicada en [290].

- Hay curvatura clásica $v''>0$ continua y $\chi$ existe, positiva y continua en el interior.
- Para cada sucesión de precios en un compacto interior se tiene el teorema de semilla para el campo con sus escalas y centro exacto, en la formulación (Campo-OSBD) de 74 con (Paisaje) y la aproximación uniforme en probabilidad de 76, línea 9.

Entonces para toda sucesión determinista de tiempos físicos $T$ y de enteros $k\to\infty$ con $\limsup (k-1)/T<1$, sea $c=(k-1)/T$ para cada elemento de la sucesión. A lo largo de ella
$$
         \frac{H^+(T,k-1)-T G(c)}{\sigma(c) T^{1/3}}
                               \ \Rightarrow\ {\rm TW}_{\rm GUE}.  \tag{6}
$$
Hay además convergencia del campo de semilla al paisaje en las coordenadas
$$
  i=\lfloor cTs+\tau(c)T^{2/3}x\rfloor,\qquad
  j=\lfloor cTt+\tau(c)T^{2/3}y\rfloor
$$
con centro $T(t-s)v(r(c))-r(c)(j-i)$ y divisor $\sigma(c)T^{1/3}$, por aproximación en probabilidad en compactos con campos continuos convergentes en ley.

En efecto en cada subsucesión se puede extraer otra en que $c$ tiende a un punto de $[0,1)$. En un límite positivo se aplica la hipótesis interior, con precios en un compacto por continuidad de la inversa. Para $c\to0$ las hipótesis y §1 dan (5), pues la primera hipótesis interior permite pasar del esencial al puntual en el resultado de §1 y asegura la existencia de $\chi$ en [279]. Tomamos $K=k-1$, $\ell=1/c$ en la segunda condición de §1. La razón de anchos $\tau(c)T^{2/3}/(2K^{2/3})$ y la de divisores $\sigma(c)T^{1/3}/(M K^{1/3})$ tienden a uno. Se aplica [291, (2)] a las coordenadas espaciales multiplicadas por la primera razón. El centro usa el avance verdadero en ambos casos. La continuidad y el acceso simultáneo justifican el paso. La identidad $T v(r(c))-r(c)(k-1)=T G(c)$ prueba (6). El argumento por subsucesiones puede formularse en distancia acotada Lipschitz de las leyes de aproximantes continuos, usando extracción dentro de cada compacto y aproximación en probabilidad. Se puede fijar una misma interpolación multilineal de malla tendiente a cero. En cada subsucesión extraída, la distancia al aproximante continuo sobre un compacto es a lo sumo el error de los crudos en un compacto mayor más el módulo de continuidad del aproximante al diámetro de celda. Ambos tienden a cero en probabilidad por la proximidad uniforme y el ajuste. No se afirma aquí la extensión de los perfiles del eje en la parte interior.

Las fuentes de este empalme son `../avances/auditoria_kpz/prueba/74_osbd.md`, 408431ab65a73087, líneas 5–26, y `76_conclusion.md`, 831245e42aff7668, líneas 1–23, con la [segunda lectura](../../avances/auditoria_kpz/lecturas/osbd.md), 78ce06ab8ee387bf, el 14 de diciembre. La aplicación de aquellos teoremas se enuncia como hipótesis. Las equivalencias de §1 no la requieren y siguen dejando abierta la condición cuarta para $\log(1/h)>R(M)$.
