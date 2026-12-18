# Exceso de contacto hasta edades exponenciales en una potencia de la pendiente

**14 de diciembre de 2026. Objetivo B.** Primer cierre del método de [254]–[257]. No exige que las distancias de los destinos estén acotadas por una potencia ni por una exponencial. La restricción nueva es de edad del contacto.

## 1. Resultados

Consideramos $\rho=r(c)$, $M=c^{-1/2}$, la ley estacionaria ordinaria y los ensayos $D,B,E,f_i,k_i$ de [254] en los sitios $0,n$ en tiempo cero. Se usan los insumos interiores puntuales de [254, §1] y [255, §3] según sus revisiones. En particular no se pide a priori una cota uniforme sobre $\chi$ o $v''$. Escribimos $d\lambda_N$ para la restricción de $d\lambda$ a $-N<u<0$. Hay $\kappa,b,C>0$ fijos tales que para $M$ suficientemente grande,
$$
 \sup_{\substack{n\ge1\\0<N\le\exp(M^\kappa)}}
         \int {\bf1}_{\{D>0\}}e^{b(f_i+k_i(u))}\,d\lambda_N
                 \le C .                                           \tag{1}
$$
En particular, para los mismos $n,N$, y cambiando las constantes,
$$
 \boxed{\displaystyle
        \int D\,d\lambda_N
               \le C\exp\left(-\frac{b\log M}{\log\log M}\right).}   \tag{2}
$$
El integrando de (1) se puede extender al evento $X_a>0,\ d_b>d_a$ en la notación de [254]. Esto incluye también el término $B$ de esa nota.

## 2. Cierre del supremo de [255]

Tomamos $d=210$, $0<\beta<\min(\beta_0,1/10000)$ y $\lambda_0=1$ en [255, (3)], de modo que
$$
               w(z)=(1+z)^{210} e^{z^\beta}.
$$
Fijamos $\kappa=\beta/100$. Cuando $z>M^{1/20}$, la cota del cono da
$$
       \frac{\mu_z(1)}{w(z)}
       \le (1+N)^2 e^{-M^{\beta/20}}\le 1                           \tag{3}
$$
para $M$ grande, uniformemente en $n,N$ del enunciado. Para $0\le z\le M^{1/20}$ elegimos
$$
          r=r_0(1+z),\qquad K=r,\quad S=r^{200},\quad\epsilon=1/r
$$
con $r_0$ entero grande fijo a elegir. Entonces $r\le M^{1/10}$ para $M$ suficientemente grande tras elegir $r_0$. Aplicamos [256, (1)] y [255, (6)] para el cono, y [257, (1)] con $q=H=1$ para el tiempo admisible. Obtenemos
$$
 \mu_z(1)\le C r^{203}
       + (C e^{-b r}+C r^{-1}) w(z) A + C(1+N)^2 e^{-M}.
$$
En efecto la razón de [256] elevada a $4(z+1)$ es acotada por la elección de $S,\epsilon$. Los coeficientes de $A$ son independientes de $r_0$. Lo fijamos para que su suma sin $w(z)$ sea $\le1/2$ para todo $r\ge r_0$. Ahora $r^{203}\le r_0^{203} w(z)$ y el último costo es acotado. Tomando el supremo junto con (3) obtenemos
$$
                            A\le C'+A/2 .
$$
Era finito para cada $N$ desde el principio. Por consiguiente $\mu_z(1)\le C w(z)$ sin dependencia de los parámetros del supremo de (1).

## 3. Las dos colas

Sobre $X_a>0,\ d_b>d_a$ la cuenta de [254, (4)] vale aun cuando $D=0$. Así tenemos $C_i(f_i)$ en [255, (1)–(2)]. Para $L\ge4$ entero, en la clase $f_i+k_i(u)=L$ basta exigir $C_i(L)$ y que $\eta_i^+(u)>L/2-2$ o $k_i(u)>L/2-1$. Por [255, (5)–(6)] y §2 se paga
$$
                         C w(L)e^{-b' L}.
$$
Para las clases menores basta la misma cota ampliando $C$, por §2. Como $\log w(L)=o(L)$ se sigue (1), incluso con el evento ampliado. La suma sobre clases sólo usa aristas y cortes de la medida ordinaria, sin suponer la ley de un gradiente típico en el punto seleccionado.

Por $D\le f_i^2$ y [254, (3)], simultáneamente para $L\ge2$ entero,
$$
                \int D\,d\lambda_N
              \le (C L)^{C L}(v(\rho)-1)+C e^{-b' L}.
$$
El primer sumando usa la masa total no negativa de $B-E$ en todo horizonte. Como $v(\rho)-1\sim1/M$ por [208, (4)], elegimos $L=\lfloor a\log M/\log\log M\rfloor$ con $a>0$ fijo suficientemente pequeño. El costo de la palabra en el primer sumando es $\le M^{1/2}$ para $M$ grande, y se deduce (2). $\square$

## 4. Alcance exacto

Por [254, (1)] resulta también
$$
   0\le 2\int I\,d\lambda_N-\int E\,d\lambda_N
       \le C\exp(-b\log M/\log\log M).
$$
La integral de $E$ es la probabilidad de origen común en $-N$ para los dos destinos, con el desempate de [254]. Puede ser pequeña si $n$ es muy grande. En particular no se deduce $\lim_{c\downarrow0}c\chi(r(c))=1$. Bajo las identidades de [254], el paso faltante para ese equivalente se reduce ahora a
$$
  \limsup_{c\downarrow0}\limsup_{n\to\infty}
        \int_{\{u<-\exp(M^\kappa)\}}D\,d\lambda=0 .                  \tag{4}
$$
No se puede intercambiar aquí la restricción de edad con el límite en $n$. Para el método del §2 haría falta reemplazar el uso del volumen del horizonte en (3) y en el último fallo de [257]. Según [la revisión, §§4–5](revision_258.md), para $N\le\exp(M^H)$ se admite cualquier $H<\beta/10$ fijando primero $r_0$ y dividiendo en $z_*=M^{1/10}/(2r_0)$. En (3) el costo para $z>z_*$ es entonces $\le 4\exp(2M^H-(2r_0)^{-\beta}M^{\beta/10})$. Para $H$ arbitrariamente grande se resuelve sólo la segunda dificultad escogiendo en [257] un exponente mayor. Además, a $c$ fijo en cualquier $N(c)<\infty$ el acceso simultáneo exige $i\le0$ e $i+1\ge n-Z_u$ con $Z_u$ de ley $\mathrm{Pois}(-u)$. Hay a lo sumo $(Z_u-n+2)^+$ aristas. Por independencia de los gradientes y el futuro, la cota $D\le f_i^2$ da $\int D\,d\lambda_{N(c)}\to0$ al crecer $n$. Por tanto toda la masa límite queda en la cola y (4) es equivalente a $c\chi(r(c))\to1$. La ley de semilla con centro exacto y su versión conjunta son problemas adicionales.
