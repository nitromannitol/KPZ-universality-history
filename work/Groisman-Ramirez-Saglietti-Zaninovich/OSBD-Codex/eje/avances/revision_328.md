# Revisión de [328] · Potencias en la curvatura, la varianza y las escalas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [328](328_tasas_de_potencia_para_las_escalas_fisicas.md), SHA-256 231b949b922d7e46cca9594f1945ac1b25677bb252b8b3dd68bc77ab37a2554d. Se sostienen (1)–(4), el reemplazo del módulo en [325] y la precisión para [326, (6)]. En la suma final queda $M^{-\alpha/1600}$ en la curvatura, suficiente para el exponente declarado $\delta=\alpha/2000$. No encontré una pérdida adicional de potencia ni una hipótesis de crecimiento relativa entre los dos tamaños. Las tasas conciernen a las escalas deterministas y a las aproximaciones de equilibrio indicadas. La tasa de convergencia en ley del campo al paisaje queda fuera de este argumento.

## 1. Entradas y alcance de [327]

Tomé [327, (1)](327_reemplazo_en_cuatro_filas_y_exceso_de_contacto_de_potencia.md), 5f2058952b8c71c4, con su [revisión](revision_327.md), aec3237aafb255ec. Comprobé la implicación desde ese enunciado, sin volver a auditar la prueba del recambio. Los restantes identificadores abreviados son prefijos SHA-256.

| Notas y uso | Versiones en el mismo orden |
|---|---|
| [208, §§1–2], [211, §1], [269, (2)], [271, §1], flujo, ley ordinaria, momentos y precios | e6d08132f68154dd, 87629ecc0263d104, cbc8c04d04311e8d, c7842253db8d9aeb |
| [276, §§1–3], [277, §§2–4], [278, §§3–4], [279, §3], contactos y transporte al perfil | 98a3861602aec07f, 7a8765dc3f5fc850, 5fa9c61ca189ef26, 4f5f067faf61517a |
| [282, (1)–(4)], [283, (2)], [284, §§2–5], [285, §§1–2], [286, (3)], escalas y curvatura | 3d1fa026e6cc9e0e, 194247a162f267fe, c4a94a736373f5e1, 4357eff51d482a00, e6572efdd3fd8256 |
| [304, §1], [305, §§2–4], [325, §§1–5], [326, §§1–3], normalización y campo | 570a3d53be911229, b475554bbd3bd301, 9c3bed007210d13f, 4381f4a96a32cd89 |

En [277] la última lectura $a=(x,t)$ se compara por separado con cada $b=(y,s)$, $s\le t$, $x\le y$, $b\ne a$. Tras trasladar el tiempo por $-s$ se obtiene la orientación exacta de [327]. Incluye $x=y$ para $s<t$ y $s=t$ para $x<y$. La integral en el fondo ordinario sin inserciones utiliza todas las filas y épocas físicas $u<s$. La suma de las variaciones de los tramos de [277, (3)] está dominada en módulo por
$$
 \sum_b L_b \int_{u<s}\sum_i\mathbb E D_{ab}(i,u)\,du
 \le C M^{-\alpha}\sum_b L_b .
$$
En efecto, con $r_0=(d_b-d_a)^+$ la suma sobre niveles negativos produce $\sum_{q<r_0,\ q\ge0}\min(X_a,X_b+q)$. En el otro orden de los $d$ la contribución se anula por $X_b=0$. Los tramos anteriores a $s$ particionan el intervalo de integración para ese $b$. No se multiplica su costo por el número de las demás épocas.

Al pasar una lectura anterior $s<t$ se **retira** su respuesta. Sólo cambia la prueba de la fila $y$ en ese borde. Si $y>x$, la marca no puede llegar a $a$. Si $y=x$, la suma de discrepancias cuesta a lo sumo
$$
 L_b\,\mathbb E\sum_{w=1}^{A_y^a}(f_b-w)^+
 \le \tfrac12 L_b (\mathbb E f_b^4)^{1/2}\Pr(f_b>1)^{1/2}
 \le C L_b M^{-1/2}.
$$
Usé la exponencial uniforme de [269, (2)] y $\Pr(f_b>1)\le\mathbb E(f_b-1)=v(r)-1=O(M^{-1})$ por integralidad y [208, (4)]. Si varias lecturas se retiran en la misma época se suman las cotas por coordenada. En la época final las otras filas tienen respuesta nula para la marca de $x$ en el límite por la izquierda. La retirada al pasado remoto de [277, (2)] se demuestra con la lista y el precio fijos antes de esta estimación, así que su velocidad de convergencia no entra. Como $\alpha\le1/2$, los bordes quedan cubiertos incluso en el extremo $\alpha=1/2$.

Es crucial distinguir este costo de la respuesta $R$ de [276, (2)]. Para épocas diferentes, la masa de $B$ puede ser $v-\mathbb E R$. La identidad de masa $v$ se utilizará sólo para los dos sitios distintos simultáneos. [327] no da una estimación condicional dados los ganadores ni un evento único sobre puntos aleatorios. Ninguna de las aplicaciones la requiere.

## 2. Corriente y amplitud del perfil

En la interpolación temporal de [278, §3] los cortes y el tiempo de prueba se fijan antes de tomar esperanzas. El test de una diferencia unitaria es invariante por traslación y cada altura pasada modifica a lo sumo dos incrementos. Por ello $\sum_b L_b\le 2mH_2/D^2$ durante toda la sustitución. Las longitudes de los intervalos suman $T$. Se obtiene $C M^{-\alpha}mTD^{-2}H_2$ sin factor adicional de dimensión ni condicionamiento en el pasado. Los momentos de [278, (1)] se conservan como entrada ya establecida. No se ha aplicado la cota de masa de [327] a un integrando no acotado bajo esa misma masa.

Para $D=\sqrt T$, $b=M^{-\alpha}+T^{-1/2}\le1$, $m=\lceil b^{-1/2}\rceil$ y $\sigma=b^{3/8}$, los tres costos de [278, (6)] dan respectivamente
$$
 \sigma\sqrt m\le Cb^{1/8},\qquad
 M^{-\alpha}m/\sigma\le Cb^{1/8},\qquad
 T^{-1/2}/\sigma^2\le b^{1/4}.
$$
El máximo de las oscilaciones cuesta $O(m^{-1/4})$, la sustitución por la interpolación física $O(T^{-1/4})$ y el factor $\sqrt j$ aporta $O(M^{-1})$. Todos caben en $O(b^{1/8})$. Para $b>1$ basta el momento del supremo. Esta comparación vale en distancia de Wasserstein para la norma uniforme de la corriente interpolada en ley.

Para $n\ge1$, al tiempo común de los destinos $0,n$, [276, (2)] y [304, (1)] dan $2\mathfrak m_n-v(r)=2\int D_{0n}\,d\lambda$. Por uniformidad de [327] y el límite de [325, (1)] a cada precio fijo queda
$$
 0\le c\chi-v(r)\le C M_r^{-\alpha},
 \qquad M_r=c^{-1/2},\quad c=v'(r).
$$
Así resulta (2). En $r=Mp$, $c'=C_M(p)$ está acotado y separado de cero, $M_r=M/\sqrt{c'}\asymp M$. Como $\Gamma_M(p)^2=c\chi/c'$ y $v(r)=1+O(M^{-1})$, tomar la raíz cuesta $O(M^{-\alpha})$ en la comparación con $1/\sqrt{c'}$.

En el puente de [325, §3], [286, (3)] a precio $r/M_r$ y velocidad reducida uno cuesta $O(M_r(1+u)^{7/20})$ a cada $0\le u\le2n$ en cuarta norma física. El máximo en $O(n^{1/5})$ nodos tras la división por $M_r\sqrt n$ cuesta $O(n^{-3/20+1/20})$. El de las oscilaciones entre nodos cuesta $O(n^{-1/10+1/20})$ por las cuartas normas de incrementos de [278] y [279]. A duración física $2M_r^2n$ el costo browniano es $O(M^{-\alpha/8}+n^{-1/16})$. La inversión del intervalo desde su punta derecha y la resta del valor en el centro sólo introducen factores constantes. El factor browniano al pasar a $M$ es $M_r/M$. Reemplazarlo por $\Gamma_M(p)$ da (3) con $n^{-1/20}$, conservando el exponente de la malla.

## 3. Dos errores simultáneos y elección del radio

Para $n\ge M^{80}$ persiste la comparación de [325, (6)]. Para $n<M^{80}$ se tiene $M^{-\alpha/8}\le n^{-\alpha/640}$. Por tanto (3) da también el error $C e^{-d(\log n)^{1/5}}$ en ese rango. Las dos cotas valen a cada precio en la ampliación.

Para $m=\lfloor n^{1/4}\rfloor$, el test de valor absoluto en el extremo uno controla la diferencia de amplitudes multiplicada por $\mathbb E|\mathcal N|>0$. El orden de gradientes en los dos precios y el cambio de centro aportan $2\sqrt m |z-p|\le 2 n^{-1/8}$. Se comparan las dos amplitudes con las dos leyes a tamaño $m$ y luego el perfil de $z$ a tamaño $n$ con su propia amplitud. Como $m\ge n^{1/4}/2$ para $n$ grande, quedan, uniformes en $|z-p|\le n^{-1/4}$,
$$
 C e^{-d_1(\log n)^{1/5}},\qquad C(M^{-\alpha/8}+n^{-1/80}).
$$
El uso de una amplitud común para las entradas de [284] es aquí legítimo. Puesto que $\alpha/40\le1/80$, el segundo mayorante es $\le C'\exp[-(\alpha/40)\min(\log n,\log M)]$. Tomar la media geométrica de los dos mayorantes da (4) con $d_2=d_1/2$. Se comparan distancias entre leyes, sin exigir un mismo acoplamiento de todos los precios.

Con $l=\log(1/h)$ y la elección de $\rho$ de [328, §3], se tiene $\rho\to0$ uniformemente al crecer $l$ por el término $d_3l^{1/5}$. También $\rho\ge h^{1/8}$ para $l$ grande porque $d_3 l^{-4/5}+\alpha/800\le1/8$ finalmente. Si ahora $m=\lfloor\rho^2/h^2\rfloor$, $L=\lceil\rho^{-1/4}\rceil$, $H=m^{-1/2}$, se cumple
$$
 m\ge \tfrac12 h^{-7/4},\quad L\le2h^{-1/32},\quad
 H\le(mL)^{-1/4},\quad m^{-1}\le 2\rho^{13/2},
 \quad \rho/2\le h/H\le\rho.
$$
En particular $L\le m$ y $\log(mL)\ge l$. [285, (3)] admite $\beta=3/2$ en el criterio de [284, §§2–5]. Con $n=mL$, se cubre toda la caja de precios $p+Hz$, $|z|\le1/4$, y el error (4) es $O(\rho^{19/2})$ por
$$
 (19/2)d_3<d_2,\qquad (19/2)(\alpha/800)\le\alpha/80 .
$$
La dilatación al intervalo de radio $L$ cuesta $\sqrt L=O(\rho^{-1/8})$, ya cubierta por el margen entre $19/2$ y $13/2$. Los recortes en [284] requieren sólo órdenes constantes. De ahí el costo $C\rho^{1/2}$ en las dos líneas de [325, (8)].

## 4. Suma e inversión

Para $a=d_3/2$ y $b_0=\alpha/1600$ el costo en los radios sucesivos verifica
$$
 \sum_{k\ge0} e^{-a(l+k\log 2)^{1/5}-b_0\min(l+k\log 2,\log M)}
 \le C_a e^{-(a/2)l^{1/5}-b_0\min(l,\log M)} .
$$
En efecto el mínimo sólo crece y $(l+u)^{1/5}\ge(l^{1/5}+u^{1/5})/2$. Se reduce únicamente el coeficiente del término sumable. El de la potencia queda íntegro, incluso para $l\ge\log M$. Las estimaciones uniformes previas de [325, (3)] acotan $D_h$ por arriba y lejos de cero para radios pequeños. El telescopio de logaritmos hasta el límite clásico de [325] da así la cota para $D_h-V_M''$. Para el módulo se estima la secante de $C_M$ desde $p+s$ a $p+s+h$ en $p+s$ y en $p$ para $|s|\le h$. Las dos puntas están a distancia a lo sumo $2h$ de $p$ y el factor $h$ en [325, (8)] cancela la división. Se conserva la misma cota.

A $h=M^{-1}$ queda $O(M^{-\alpha/1600})$. [285, §1] añade $O(h^2+M^{-3}/h)=O(M^{-2})$. La elección $\delta=\alpha/2000$ mantiene holgura. Para $K$ suficientemente grande, $B=B_p(K)$ excede el umbral del reloj exacto uniformemente por [285, (5)]. Con $h=1/B$ se tiene
$$
 \frac{B^3}{K}=\frac1{4h}\int_{-h}^h V_M''(p+s)\,ds
    =|p|^{-3}+O(B^{-2}+M^{-\delta}).
$$
El costo cuadrático usa el promedio simétrico de la función regular $2/|p|^3$. Primero se deduce $B\asymp K^{1/3}$ y luego la segunda línea de (1) por regularidad de la raíz cúbica en un compacto positivo.

Finalmente $p_M=-1+O(M^{-3})$ por [208, (4)]. En [325, (9)] los factores $M^{-3}$, la inversión con signo negativo para $G''$, la multiplicación por $c^3$ para $g''$ y las potencias de factores positivos para $\sigma,\tau$ conservan el error relativo $O(c^{\delta/2})$. Para $\chi$ se dispone de (2) y $v-1=O(\sqrt c)$. En [326, (6)] queda $O(K^{-2/3}+\ell^{-\delta/2})$, con centro efectivo y sin restricción de grado. La prueba de [325] previa a esta mejora y la identificación adaptada de [290] no requieren [328]. No hay circularidad en conservar [325, (1)] y [325, (6)] como insumos.
