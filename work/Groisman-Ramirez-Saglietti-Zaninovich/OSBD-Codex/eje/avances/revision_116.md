# Revisión de los campos conjuntos y del umbral de pendiente

**13 de diciembre de 2026. Dictamen favorable bajo [115, (2), (5)–(6)].** Revisé [116](116_campos_conjuntos_y_umbral_de_la_pendiente.md) con prefijo SHA256 4788ae8acca9 y los alcances de los insumos invocados. La versión de [115](115_arranque_directo_y_pendiente_de_apoyo.md) tiene prefijo 46c6907530d1. No encontré una implicación inválida en (1)–(5). El parámetro implícito en las perturbaciones $O(\log(2+\ell))$ de §1 se fija de antemano, como $B_0$ en §2. El supremo se toma dentro de esa clase. La afirmación sobre la necesidad de $\xi\to0$ se refiere al campo completo o a un dominio que contenga algún $x\ne y$.

## 1. Tangentes y perfiles de prueba

Uso $v_{\rm def}=a_0-g$ y $v'_*=\beta-b_\ell$ en $\ell$. La diferencia centrada en las puntas nominales se escribe
$$
 X-Y=\big[L_m-K_m^0-m v_{\rm def}(\lambda)\big]
  +m\big[v_{\rm def}(\lambda)-v_{\rm def}(\ell)
                    -v'_*(\ell)(\lambda-\ell)\big],
 \qquad \lambda=\ell+(y-x)/m .
$$
Se tiene $|\lambda-\ell|\le4R_0\ell m^{-1/3}\le\ell/2$, con diferencia cero en el caso especial de puntas $(0,0)$. Las ventanas y filas están en una caja polinómica determinista, ampliando el grado respecto de $\nu$. En el acierto de [115, (6)] el primer corchete cuesta $C_{\epsilon,A}\ell^\epsilon\min(B_m,s_m)$, también para las versiones de OSBD. Se puede usar la ley cruda pues hay visitas completas en el interior común por [61, (1)] y el valor de todo perfil permitido las domina. [115, §4] incluye perturbaciones distintas de las dos observaciones con la duración nominal en el centro. Así la misma descomposición se usa con los valores perturbados en el primer corchete. Una aplicación que modificara también $\lambda$ y mantuviera las dos tangentes sin revisar el centro requeriría un ajuste.

Hasta $m=\ell^6$, [115, (5)] acota el segundo término por
$$
 C_\epsilon\ell^\epsilon
        (m^{1/3}/\ell+m^{2/3}/\ell^{3/2}).
$$
La primera cantidad dividida por $\sqrt{m/\ell}$ es $m^{-1/6}\ell^{-1/2}$ y la segunda es $m^{1/6}/\ell\le1$. Además $B_m/s_m=\ell^{-1/2}m^{-1/3}+m^{1/6}/\ell\le2$. Esto justifica el mínimo hasta la igualdad inclusive.

Para $m>\ell^6$ dicho cociente supera uno. La identidad
$$
 a_0(\ell)+\beta(\lambda-\ell)-a_0(\lambda)
       =(\sqrt\lambda-\sqrt\ell)^2/\sqrt\ell
$$
hace que el corchete determinista sea exactamente el error de [64, (2)], con su signo positivo para el término de $g$ en forma de pérdida de tangente. Para cualquier $\gamma$ permitido allí y $H=\nu+1$ se obtiene después de multiplicar por $m$ una cota
$$
 C\ell^{-\gamma}
  \left(m|\lambda-\ell|^2/\ell^{3/2}+m\ell^{1/2-2H}\right)
 \le C'\ell^{-\gamma}s_m(1+m^{2/3}\ell^{-2H}).
$$
El último factor es acotado. [64] admite cualquier apoyo en el punto de referencia y comparaciones en todo el compacto requerido.

En el fallo, con piso en las visitas u OSBD, los valores antes del centro están entre cero y el total de marcas de la ventana. Cada centro tiene tamaño polinómico, por [103, (3)] y [115, (2)]. El mayorante resultante tiene norma $L^{2p}$ polinómica. Cauchy–Schwarz aplicado a su potencia $p$ permite absorber el fallo eligiendo su exponente según $p,\nu,R_0$ y la ventana. La cota con piso es entonces una norma del supremo. Sin piso se conserva el enunciado de probabilidad, pues la inviabilidad puede hacer infinita la diferencia fuera del acierto. La reducción del supremo sobre $G$ a los perfiles extremos y las convenciones de [58, §5] permiten usar un mayorante simultáneo medible.

Para los perfiles de prueba de [109, §1] los desplazamientos y pesos están en unidades físicas, como en [108, §1]. Dados cualesquiera $f,g_0$ de máximos reales, el error entre los dos supremos de $f(x)+X(x,y)+g_0(y)$ y $f(x)+Y(x,y)+g_0(y)$ está acotado por el mismo supremo de $|X-Y|$, por mayoración en los dos sentidos sobre el dominio común de valores finitos de los perfiles. En el caso de puntas únicas se restringe al par permitido. Se usan los mismos perfiles en las dos expresiones, incluso si son elegidos después de observar los dos campos. No se necesita la estimación condicional de [109]. Para (2) se toma $p=2$ en (1) con pérdida $\epsilon/2$ y se usa
$$
 B_m^2/s_m^2\le 2/(\ell m^{2/3})+2m^{1/3}/\ell^2.
$$

## 2. Centros de las dos convenciones

Para $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$, $N=K(t-s)$, distingo los siguientes datos.

| Filas | $M$ | Duración nominal $V$ | Diferencia de centros, libre menos físico |
|---|---|---|---|
| $(i,j]$ | $j-i$ | $M\ell+w_K(y-x)$ | $M v_{\rm def}(\ell)+v'_*(\ell)w_K(y-x)$ |
| $i,\ldots,j$ | $j-i+1$ | $N\ell+\tau(y-x)$ | $N v_{\rm def}(\ell)+v'_*(\ell)\tau(y-x)$ |

La primera fila usa $c_\ell=g(\ell)-\ell b_\ell$ de [58, (1)]. La segunda corresponde a [59, (1)] y las convenciones de [106, §1], reteniendo el centro antes de las perturbaciones. Poniendo $\Delta=V-M\ell$, en la segunda la diferencia entre $M v_{\rm def}(\ell)+v'_*(\ell)\Delta$ y el centro de la tabla es
$$
   (M-N)\big(v_{\rm def}(\ell)-\ell v'_*(\ell)\big).
$$
Cuesta $O(1/\ell)$ por $|M-N|\le2$, [103, (3)] y [115, (2)] con una pérdida menor que $1/2$. En particular no se paga aquí el tamaño de una fila física antes de restar las dos leyes.

Para $R=K^\eta$, en $\mathcal D_R$ se tiene $K/(2R)\le M\le3KR$ y $|\Delta|\le C\ell R K^{2/3}$ con las escalas de [87]. Así $|\Delta|/(M\ell)\le C R^2 K^{-1/3}=o(1)$ para $\eta<1/12$. El dominio cabe en filas y tiempos de tamaño $O(\ell K R)$ y basta aumentar el grado de ventana en [115]. Si $\nu(1+\eta)<6$, incluso $3KR\le\ell^6$ finalmente. Esto vale también para $K$ subpolinómico en $\ell$.

Por [115, (5)] el error determinista respecto del defecto centrado en $M v_{\rm def}(V/M)$ queda acotado, salvo el redondeo anterior, por
$$
 C_\epsilon\ell^\epsilon
       \left(\frac{\Delta^2}{M\ell^3}+\frac{|\Delta|}{\ell^{5/2}}\right).
$$
Tras dividir por $s_K$ o $\sigma\asymp s_K$ queda
$$
 C_\epsilon\ell^\epsilon
       (R^3\ell^{-3/2}+R K^{1/3}/\ell^2).
$$
Por su parte, el error de [115, (6)] dividido por la escala cuesta a lo sumo
$$
 C_{\epsilon,A}\ell^\epsilon
       (\ell^{-1/2}K^{-1/3}+R^{1/2}K^{1/6}/\ell).
$$
Como $\ell^{-3/2}\le K^{1/6}/\ell\le1$, el segundo término determinista es proporcional a $R(K^{1/6}/\ell)^2$ y se absorbe junto al primero. El término de redondeo es todavía menor. Resulta (4) simultáneamente para las dos filas de la tabla y todas las versiones, en la ley original de los relojes. La restricción de [106] sobre $K^{2/3}\ell^{-3/2}$ no interviene porque se usan allí sólo las definiciones.

## 3. Un único acoplamiento y el exponente

Sea $\eta_0$ el exponente de [87, (1)] para $\nu$. Con $0<\epsilon<\min(1/4,(1-\nu/6)/2)$,
$$
 \ell^\epsilon\ell^{-1/2}K^{-1/3}\le K^{-1/3},\qquad
 \ell^{\epsilon-1}K^{1/6}
       \le K^{-((1-\epsilon)/\nu-1/6)}.
$$
El mínimo $c$ de los dos exponentes positivos es estrictamente positivo. Se puede tomar
$$
 0<\eta<\min(1/12,6/\nu-1,c/7,\eta_0).
$$
El error de (4) es $O(K^{3\eta-c})=o(R^{-4})$. El de [87] es $K^{-4\eta_0}=o(R^{-4})$ sobre un dominio que contiene $\mathcal D_R$. Sumarlos en el acoplamiento físico da (3) con constante uno ante $R^{-4}$ para $K$ grande. La probabilidad de fallo es $\le C K^{-100\eta_0}+C_A\ell^{-A}$, absorbida con $A>100\nu\eta$. Sólo se usó la marginal original de los relojes en el segundo término. Por ello el mismo paisaje de [87] sirve también a lo largo de una sucesión, con las probabilidades por índice, sin independencia entre índices. No se necesitan una segunda copia del paisaje ni una unión sobre puntos aleatorios.

Para escalas equivalentes, en las columnas inclusivas se evalúan los campos exactos en $(\tau x/w_K,s;\tau y/w_K,t)$ y se multiplican por $s_K/\sigma$. El argumento preserva las puntas físicas y las partes afines del centro. En compactos fijos la continuidad del paisaje en un compacto ampliado da el resultado cualitativo. El rango $K=T^{a+o(1)}$, $0<a<6/7$, permite elegir $\nu\ge1$ estrictamente mayor que $a/(1-a)$ y menor que seis. En la escala crítica $K\asymp\ell^6$, $K^{1/6}/\ell$ no decrece y este argumento no afirma coincidencia de los límites. [26, §2] enunciaba el rango cualitativo con el centro auxiliar, sin utilizarse como insumo de (3).

## 4. Umbral al conservar el valor exacto

[59, (2)] da el campo con pendiente $b_\ell$ para cualquier grado polinómico fijo. [61, (1), §6] absorbe todas las perturbaciones e inclusiones en la convención de columnas inclusivas en cada compacto, pues el costo $O_A(\log(2+\ell))$ dividido por $s_K$ tiende a cero. En esta parte no se usa (3) ni se pide $\nu<6$ para el límite de la altura con el apoyo físico.

Al sustraer el centro de pendiente $\beta$ se agrega exactamente $(b_\ell-\beta)\tau(y-x)/\sigma$. Son $b_\ell-\beta=\kappa\ell^{-2}+O_\epsilon(\ell^{-5/2+\epsilon})$ y $\tau/\sigma=2\sqrt\ell\,K^{1/3}(1+o(1))$. Así el signo es positivo y el factor principal es $2\kappa\xi$, con
$$
 \xi=K^{1/3}\ell^{-3/2}
      =(K/T^{9/11})^{11/6}.
$$
El resto del cambio de pendiente es $o(\xi)$ tomando $\epsilon<1/2$. Junto a la aproximación física da el error $o_{\mathbb P}(1+\xi)$ de (5). Si $\xi$ no tiende a cero hay una subsucesión con límite en $(0,\infty]$. En una caja con $x\ne y$ el límite finito positivo traduce por una constante no nula una variable real, que no puede conservar su ley. El infinito quita tensión en esa caja por la convergencia después de dividir por $\xi$. Para $x=y$ la diferencia determinista es idénticamente cero.

Al sustituir $\beta+\kappa/\ell^2$ el costo es $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$ en compactos, que tiende a cero para $\nu<6$ y $\epsilon<2-\nu/3$. Este cálculo requiere mantener $K g(\ell)(t-s)$ exacto durante el cambio de pendiente. La revisión queda supeditada a [115] en el alcance indicado al principio, en particular a la cota simultánea de defecto con los relojes comunes.
