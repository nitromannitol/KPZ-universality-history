# Revisión independiente de [148] · Tercer coeficiente y campo

**Dictamen favorable.** Tomando [147] como entrada, obtengo el coeficiente $c_{\rm ind}-J_*$, el resto de (2), los alcances $753/200$ y $753/953$, la tasa de §2 y los desplazamientos de §3. En §5 de este informe preciso cómo leer la convergencia de la ventana crítica, para distinguir el campo del supremo de error en (4).

Revisé [148](148_tercer_coeficiente_fisico_y_campo.md), SHA-256 d826ea26ebd03072e3353eea987f6dea847fd17f30b8c90c41d01b92cdb89bcc. Cotejé la deducción con [142, (3)], [143, (1)], [147, (1)–(2)], [115, (2)], [59, §§1–2 y 6] y [87, §1]. El dictamen sobre [148] presupone esos resultados y no sustituye la revisión interna de [147].

## 1. Signo, normalización y uniformidad

En [142] se puede especializar $\ell=\lambda$, con raíz determinista de $M=\lceil\lambda^{1.54}\rceil$ filas y duración $M\lambda$. Es exactamente la altura base de [147, (2)]. En este apartado llamo $R_0=2^{\lfloor1.53\log_2\lambda\rfloor}$ al número de filas de $U$ para distinguirlo del radio del dominio en (5). Como $R_0/M\le\lambda^{-1/100}$, para $\lambda$ grande existen intervalos con los dos márgenes $\ge M/5$. Cada pareja de $U$ tiene márgenes de proporción fija y la ley de relojes independientes de tasa uno de [147]. El funcional en [142] es la diferencia mixta con los dos signos y sin exigencias previas, con la misma convención en inviabilidad.

Con $U$ determinista hay $R_0-1$ sumandos, cada uno con constante uniforme. Por [147, (2)],
$$
 J_M(U)=\left(1-\frac1{R_0}\right)\lambda^{-2}J_*
      +O_\epsilon(\lambda^{-2-1/100+\epsilon}).
$$
Basta sumar esperanzas. No se requiere independencia entre parejas y no se están seleccionando posiciones según los relojes. En particular al usar $R_0$ en lugar de $R_0-1$ el costo es $O(\lambda^{-2}/R_0)$, pues se puede aplicar [147] con una pérdida fija menor que $1/100$.

La contribución individual en [142] es exactamente la de [143], dado que $D=\sqrt\lambda$ y $p(\lambda)=(1+D)^{-2}$. Su resto $O(\lambda^{-5/2}\log\lambda)$ y $\lambda^{-2}/R_0$ son ambos $o(\lambda^{-2-1/100})$. El signo se ve ya en $D_{\{i,i+1\}}=c_i+c_{i+1}-Z_i$. [142, (3)] resta $J_M(U)$, por lo que resulta
$$
 v(\lambda)=v_2(\lambda)+\lambda^{-2}(c_{\rm ind}-J_*)
                       +O_\epsilon(\lambda^{-2-1/100+\epsilon}).
$$
El coeficiente emplea $J_*=J_*^+-J_*^-$, con las partes definidas en [147]. No hay un segundo factor dos por la orientación de la pareja.

La cota escalar se probó para todo $\lambda$ suficientemente grande con constantes comunes al fijar $\ell=\lambda$. Por ello, para $\lambda\in[c\ell,C\ell]$ basta cambiar la constante al comparar potencias. Esto da uniformidad de la estimación determinista de la forma, sin enunciar un evento aleatorio simultáneo sobre todas las cajas de esa familia.

## 2. Comparación de centros

El centro de [59] toma cualquier apoyo superior determinista $b_\ell$ de $g$. La cota independiente de [115, (2)] admite todos esos apoyos y, con pérdida menor que $1/2$, implica $|b_\ell-\beta|\le C\ell^{-2}$. No se necesita derivar (2) de [148].

En una altura, cuando el valor es finito, la diferencia entre el cociente de [148, (3)] y el de [59, (3)] es exactamente
$$
 \frac{k(v_3(\ell)-v(\ell))}{\sqrt\ell\,k^{1/3}} ,
$$
pues $k\ell=t$ y $\sqrt t\,k^{-1/6}=\sqrt\ell\,k^{1/3}$. La inclusión de las dos columnas extremas ya se ha tratado en [59, §6]. No hay un término de pendiente adicional en este cálculo.

Para el campo se conserva $\Phi(x,s)=(Ts+\tau x,\lfloor Ks\rfloor)$. Las columnas son todas desde $\lfloor Ks\rfloor$ hasta $\lfloor Kt\rfloor$, inclusive, y los tiempos en la caja nominal son $[Ts+\tau x,Tt+\tau y)$. En las evaluaciones finitas, la diferencia entre los campos normalizados con el centro nuevo y el de [59] es
$$
 \frac{\chi(z)-\chi_3(z)}{\sigma}
 =\frac{K(v_3(\ell)-v(\ell))(t-s)
                    +(b_\ell-\beta)\tau(y-x)}{\sigma}.
$$
El numerador es determinista y común a todos los perfiles y redondeos. En $\mathcal D_R$ se tiene $|t-s|,|y-x|\le2R$, y $\tau/\sigma\sim 2\sqrt\ell K^{1/3}$. Sale (5) con $251/100=2+1/100+1/2$. Se conserva el $\tau$ realmente usado en la caja nominal.

## 3. Crecimiento, perfiles e interpolación

Si $K\le\ell^\nu$, el primer término de (5) para $R$ fijo tiende a cero eligiendo $0<\epsilon<251/100-2\nu/3$, posible para $\nu<753/200$. El margen del segundo es $3/2-\nu/3>49/200$. El mismo cálculo con el primer término basta para $k$. Para $K=T^{a+o(1)}$ con $0<a<1$, se tiene $\log K/\log\ell=a/(1-a)+o(1)$. Eligiendo un grado fijo al menos uno y estrictamente entre esa razón límite y $753/200$ se obtiene todo $0<a<753/953$. Idénticamente en una altura. La desigualdad estricta importa por la pérdida en (2).

La convergencia en probabilidad en el acoplamiento para el campo crudo conserva el supremo en todos los perfiles, ambos redondeos y la convención de error infinito para valores no finitos. Cada compacto de $s<t$ cabe en alguna $\mathcal D_R$ fija. En un compacto ampliado todavía interior, [59] da con probabilidad tendiente a uno la finitud simultánea de los valores de los vértices involucrados. Allí el error de una interpolación multilineal se domina por el máximo de los errores de sus vértices más el módulo de continuidad del paisaje en la celda. El reemplazo por cero en vértices inválidos o no finitos no interviene en ese evento. Se obtiene la convergencia en ley en $C(\{s<t\})$ por agotamiento. La selección de perfiles puede leer los relojes por el encierro entre semilla y plano de [59]. En una altura, los dos perfiles extremos tienen diferencia normalizada que tiende a cero en probabilidad.

## 4. Tasa para el dominio creciente

Sean $\epsilon_{87}>0$ el exponente de [87, (1)], $R_{87}=K^{\epsilon_{87}}$, y $\epsilon$ como en §3. Es suficiente elegir
$$
 d=\min\left\{\frac{251/100-\epsilon}{\nu}-\frac23,\,
                \frac{3}{2\nu}-\frac13\right\}>0,
 \qquad 0<\rho<\min\{\epsilon_{87},d/5\},\qquad R=K^\rho.
$$
Por $\ell\ge K^{1/\nu}$, (5) cuesta $O(RK^{-d})=o(R^{-4})$, incluso con crecimiento de $K$ muy lento respecto de $\ell$. Se usa el acoplamiento ya construido en el dominio mayor $\mathcal D_{R_{87}}$, que contiene a $\mathcal D_R$. En su acierto el error previo es $\le R_{87}^{-4}=o(R^{-4})$. La suma queda por debajo de $R^{-4}$ para $K$ grande, y el fallo es $\le C R_{87}^{-100}\le C R^{-100}$.

Esta tasa utiliza las hipótesis específicas de [87, §1]. La suma de los errores relativos de las escalas es $\le B_0\ell^{-1/2}$, los tiempos físicos pueden variar hasta $B_0\log(2+\ell)$ con las inclusiones de marcas permitidas allí y se mantiene el centro nominal. Para incluir los redondeos de [59] se puede aumentar $B_0$ a uno si es menor. La diferencia de centros sigue siendo la de §2 porque ambos se calculan en las coordenadas nominales. Los meros equivalentes de $\tau,\sigma$ bastan para la afirmación cualitativa.

## 5. Ventana crítica con $v_2$

En el mismo cociente normalizado, al sustituir $v_3$ por $v_2$ se agrega
$$
 -c_{\rm fis} k^{2/3}\ell^{-5/2}
 \quad\text{en una altura},\qquad
 -c_{\rm fis}(t-s)K^{2/3}\ell^{-5/2}
                        \frac{\sqrt\ell K^{1/3}}{\sigma}
 \quad\text{en el campo}.
$$
La identidad $K^{2/3}\ell^{-5/2}=K^{19/6}T^{-5/2}=(K/T^{15/19})^{19/6}$ es exacta. Si este cociente permanece acotado, $K\le C\ell^{15/4}$, y se puede fijar $\nu$ estrictamente entre $15/4$ y $753/200$. Esto justifica usar §2 incluso para un cociente límite positivo. La corrección converge uniformemente en cada compacto si el cociente tiende a $r<\infty$. En una altura se obtiene ${\rm TW}_{\rm GUE}-c_{\rm fis}r$. Tampoco aquí se demuestra que $c_{\rm fis}\ne0$.

**Precisión de lectura.** En [148, §3] conviene conservar expresamente $k,\ell\to\infty$ o $K,\ell\to\infty$ de §2. Con $r=0$ la sola condición sobre el cociente admitiría por ejemplo $k=1$, para el cual se tiene un único reloj y la normalización de (3) con $v_2$ daría el límite gaussiano trasladado $N(-2,1)$. Además, (4) exhibe el supremo de un error, que es escalar. Para evitar la ambigüedad de «el límite de (4) con ese centro» puede escribirse «En (4) se sustituye $\chi_3$ por $\chi_2$ y $\mathcal L(z)$ por $\mathcal L(z)-c_{\rm fis}r(t-s)$», con $\chi_2$ definido usando $v_2$ y la misma pendiente $\beta$. Ésta es la lectura bajo la que el supremo continúa convergiendo a cero. No hay que cambiar la prueba.
