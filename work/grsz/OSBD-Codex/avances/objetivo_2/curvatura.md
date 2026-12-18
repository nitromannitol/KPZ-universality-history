# La segunda derivada de la velocidad en todas las pendientes interiores

Suponemos (CU) en un intervalo abierto $I$, con $\rho$ en un compacto interior $K$ y las ampliaciones necesarias contenidas en $I$. Sean $\kappa,\Gamma$ constantes positiva inferior y finita superior para las secantes de $v'$ en una ampliación. Usamos las estimaciones **cuantitativas** (Continuidad) de [browniano §1](browniano.md) e (IBcuantitativo) de [tasa](tasa.md). El resultado es
$$
 \boxed{\begin{gathered}
 v\in C^2(I),\qquad \kappa\le v''(\rho)\le\Gamma,\\
 |v''(r)-v''(s)|\le C_{K,p}(\log(2+|r-s|^{-1}))^{-p}\\
 (r,s\in K,\ r\ne s,\ p>0).
 \end{gathered}}
 \tag{Curvatura}
$$
La prueba usa sólo la media exacta de una altura de equilibrio y suavizado por una entrada auxiliar gaussiana. No usa una expansión de la presión ni presupone que los límites de la forma reescalada sean cuadráticos.

## 1. Variar la pendiente manteniendo fijos el tiempo y la salida

Sean $n$ entero grande, $t=n^{3/2}$, $m=\lfloor ct\rfloor$, $c=v'(\rho)$ y $r=\rho+z/\sqrt n$ con $|z|\le1$. Ponemos
$$
 q_{\rho,n}(z)=n[v(r)-v(\rho)-cz/\sqrt n],\qquad
 A_i=\frac{A_{0,t}(i,m)+\rho(m-i)-t v(\rho)}{\sqrt n}.
$$
El premio $A_{0,t}(i,m)$ es $-\infty$ sin acceso. Sólo depende de los relojes futuros, independientes del perfil de equilibrio $\mu_r$ anclado en cero. Entonces
$$
 X(z)=\max_i\left\{A_i+B_n^r(i/n)-z i/n\right\}
     =\frac{h_m^r(t)+\rho m-t v(\rho)}{\sqrt n},\qquad
 q_{\rho,n}(z)=\mathbb E X(z)+\frac{z(m-ct)}{n}.
 \tag{Media}
$$
En efecto $\mathbb E h_m^r(t)=tv(r)-rm$. La altura de la derecha se mide desde $h_0^r(0)$. No es necesario construir las entradas de todas las pendientes en un mismo ambiente.

Se tiene $\sup_{|z|\le1}\|X(z)\|_a\le C_{K,a}$ para todo $a\ge1$. Por (CU), $q_{\rho,n}(z)$ está acotado y $m$ se aparta de $\lfloor v'(r)t\rfloor$ en $O_K(n)$. Se aplica (Transporte) de [varianza §5.2](varianza.md) a la altura característica a pendiente $r$ y (EspP) al desplazamiento adicional centrado en el mismo tiempo.

## 2. Una aproximación uniforme y suave

Sea $L=\lceil\log(2+n)\rceil$. Para entradas $Z$ definimos
$$
 F(Z)=\max\{-L,\ \max_{|i|\le nL}(A_i+Z(i/n))\}.
$$
Esta función aleatoria es 1-Lipschitz en el perfil de entrada para la norma uniforme en $[-L,L]$, incluso si la restricción deja la lista de accesos vacía. Afirmamos que con $B$ un browniano bilateral estándar independiente de los relojes,
$$
 f_{\rho,n}(z)=\mathbb E F\big(\sqrt{\chi(\rho)} B(\cdot)-z\,\cdot\big)
$$
satisface
$$
 \sup_{|z|\le1}|f_{\rho,n}(z)-q_{\rho,n}(z)|
       \le C_{K,p}L^{-p}\quad(p>0),\qquad
 \sup_{|z|\le1}|f_{\rho,n}'''(z)|\le C_K L^{5/2}.
 \tag{Suave}
$$

**Recorte.** Reemplazamos $X(z)$ por $F(B_n^r-z\,\cdot)$. Para todo $i$ se tiene
$$
 A_i\le \max_{\pm}
       \frac{W_t^m(\rho\pm 5/\sqrt n)-t v(\rho\pm5/\sqrt n)}{\sqrt n}
                    +C_K-5|i|/n .
$$
Se toma el signo opuesto al de $i$, usando $|m-ct|\le1$ y (CU). Aquí $W_t^m(s)=\max_i(A_{0,t}(i,m)+s(m-i))$. La parte positiva del máximo centrado y normalizado de la derecha tiene cola exponencial uniforme por (PresionFinal) y supermultiplicatividad al parámetro $1/\sqrt n$. Además
$$
 \mathbb P\{\exists |i|>nL:\ |B_n^r(i/n)|>|i|/n\}\le C_{K,p}L^{-p}
$$
para todo $p>0$, por la cota maximal de (EspP) en radios $2^j nL$ con momentos de orden arbitrario, sumando las coronas. Así, salvo errores de esa magnitud, todo candidato exterior es inferior a $-L$. También $X(z)\ge -L$ salvo errores del mismo orden por §1. En el fallo, la diferencia absoluta es a lo sumo $|X(z)|+L$ porque el máximo restringido y recortado está entre $-L$ y $\max(-L,X(z))$. Cauchy–Schwarz a orden de error suficientemente grande prueba el recorte en media con resto $O_{K,p}(L^{-p})$.

**Cambiar la ley de entrada.** En $[-L,L]$ el proceso $B_n^r(y)$ es exactamente $\sqrt L\, B_{nL}^r(y/L)$ con la misma entrada. Para los perfiles auxiliares gaussianos la misma identidad vale en ley. Con los relojes fijados, la diferencia
$$
 F\big(\sqrt L\,U(\cdot/L)-z\,\cdot\big)-F(-z\,\cdot)
$$
es $\sqrt L$-Lipschitz en $U$ sobre $[-1,1]$, acotada en módulo por $\sqrt L\|U\|_\infty$. Truncándola entre $-L^2$ y $L^2$, se usa (IBcuantitativo) a tamaño $nL$, pendiente $r$ y radio uno, pagando a lo sumo $C_{K,a} L^2(\log(nL))^{-a}$ para cada $a>0$. El costo de truncación es $O_{K,p}(L^{-p})$ por los momentos de orden arbitrario de los supremos del perfil y del browniano. Las cotas no dependen de los relojes fijados. Para sustituir $\sqrt{\chi(r)}$ por $\sqrt{\chi(\rho)}$ se usa el mismo browniano, con costo en media $\le C_K\sqrt L\,|\chi(r)-\chi(\rho)|=O_{K,p}(L^{-p})$ por (Continuidad) y la cota inferior de $\chi$. Con (Media) resulta la primera mitad de (Suave). Sólo se ha aplicado el principio de invariancia cuantitativo en un compacto espacial fijo.

**Derivar.** Fijamos $\chi=\chi(\rho)$ y $Z=\sqrt\chi B$. Por traslado de los incrementos gaussianos en la malla desde $-L$ hasta $L$, la ley de $Z(y)-zy$ en los nodos es la de $Z$ con densidad
$$
       D_z=\exp\{z S-z^2 V/2\},\qquad
       S=\frac{Z(-L)-Z(L)}{\chi},\qquad V=\frac{2L}{\chi}.
$$
En efecto cada incremento orientado de izquierda a derecha tiene media trasladada $-z/n$ y varianza $\chi/n$, y el perfil se reconstruye fijando el cero. Por tanto
$$
 f_{\rho,n}'''(z)=
        \mathbb E\left[D_z F(Z)
                 \left((S-zV)^3-3V(S-zV)\right)\right].
$$
A $n$ fijo se puede derivar bajo la integral en cada compacto por integrabilidad gaussiana del factor de densidad y la cota de $F$ por el recorte inferior, el máximo inclinado a $\rho$ y el supremo del perfil. Bajo la densidad $D_z$, $S-zV$ es normal centrada de varianza $V$ y la norma dos de $F(Z)$ es $\le C_K L$ para $|z|\le1$ por esas mismas cotas. Cauchy–Schwarz da $C_K L V^{3/2}\le C_K L^{5/2}$. Esto concluye (Suave).

## 3. Comparar dos pasos de diferencias finitas

Para $h>0$ sea $D_h^2v(\rho)=[v(\rho+h)+v(\rho-h)-2v(\rho)]/h^2$. Por (Suave), para $s>0$ y $0<z=s\sqrt n\le1$,
$$
 |D_s^2v(\rho)-f_{\rho,n}''(0)|
    \le C_{K,p}L^{-p} z^{-2}+C_K L^{5/2}z .
$$
En efecto $D_s^2v(\rho)$ es la diferencia segunda de $q_{\rho,n}$ con paso $z$, y se usa Taylor para $f_{\rho,n}$.

Fijamos $a>0$, $\ell=\log(1/h)$ y elegimos, para $h$ pequeño,
$$
 M>a+3,\qquad n=\lfloor h^{-2}\ell^{-2M}\rfloor,\qquad p>2M+a.
$$
Para todo $h/2\le s\le h$ tenemos $z\asymp\ell^{-M}$ y $L\asymp\ell$, uniformemente en $s$. **La misma función** $f_{\rho,n}$ sirve para todos esos pasos. Así
$$
 \sup_{\rho\in K,\ h/2\le s\le h}|D_s^2v(\rho)-D_h^2v(\rho)|
                \le C_{K,a}(\log(1/h))^{-a}.
 \tag{DosPasos}
$$
Con $a>1$ la cota es sumable en escalas diádicas. Por telescopio, uniformemente en cada compacto, $D_h^2v$ converge a una función continua $\lambda$ con error $O_{K,p}((\log(1/h))^{-p})$ para cada $p>0$. En distribuciones estas diferencias tienden a $v''$, pues contra un test suave de soporte compacto se traslada la diferencia al test. Así $v''=\lambda$ clásicamente, integrando dos veces en cada intervalo compacto. Las cotas $\kappa,\Gamma$ se heredan de (CU).

Finalmente, el teorema fundamental del cálculo y la cota Lipschitz de $v'$ dan
$|D_h^2v(r)-D_h^2v(s)|\le 2\Gamma |r-s|/h$ para $r,s$ suficientemente próximos en $K$. Tomar $h=\sqrt{|r-s|}$ en la comparación con $\lambda$ da (Curvatura). En particular el desarrollo cuadrático con resto $o(h^2)$ es uniforme en compactos interiores. Por $g(c)=v(\rho)-\rho c$ e inversión de $v'$, también $g\in C^2(v'(I))$ y
$$
     g'(c)=-\rho,\qquad g''(c)=-1/v''(\rho).
$$
Se mantiene (CU) como hipótesis en todo el argumento.
