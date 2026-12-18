# Errores de punta con un test exterior separado

**15 de diciembre de 2026. Objetivo A.** En [249, (5)] se cobran las omisiones de los extremos sin usar el soporte del test. Para $H$ próximo a $\sqrt\ell$ esto pierde tanto como la precisión de la expansión. Basta dejar a la derecha de $J$ un segundo margen de filas sin leer. La reducción de la raíz admite ese margen.

## 1. Un solo intervalo con retardo

Sea la raíz de [249, §1] y sea $J$ de $h\le\ell$ filas con los mismos márgenes. Usamos $D=\sqrt\lambda$, $p=(1+D)^{-2}$, $q_v=v/\ell$, $s_v=\sqrt\ell\,v^{1/3}$ y $K$ para polilogaritmos. Supongamos que el test $Y$ de módulo $\le1$ lee sólo hasta $l$ y desde $g$ inclusive, con
$$
       l+r\le\min J,\qquad g-r\ge\max J,\qquad
       \ell^{c_1}\le r\le h,\qquad r\le c_0M/20
$$
para márgenes fijos positivos como en [151, §2]. Para $P=\Pr(Y\ne0)$ en la ley original, se cumple, con el convenio de [249] y para todo $\epsilon>0$,
$$
 \begin{split}
  \left|\mathbb E Y\{D_J-\kappa_D ph
               -\kappa_D p'(\lambda)(V_J-\lambda h)\}\right|
     \le C_\epsilon\ell^\epsilon q_h
      \left(r^{-2/3}\sqrt P+r^{-4/3}+P/h+1/s_r\right).
 \end{split}                                                       \tag{1}
$$
Vale también la versión con $D_J,V_J$ centrados por sus medias y sin la constante $ph$.

En efecto, se usa [249, (4)] para $I=J$ con ese retardo a ambos lados. Las marcas de vuelta de Mecke siguen dentro de las filas no leídas. Al pasar a [249, (5)] examinemos los errores de [133, §4]. Fuera de una excepción de potencia arbitraria la diferencia entre el conteo de omisiones y la suma de $(j-1)_+$ de los saltos ensayados está acotada por las omisiones a distancia $\le n_0+1$ de las puntas, donde $n_0$ es polilogarítmico. Para cada una de esas filas $i$ sea $O_i$ la omisión por la canónica. Entonces para todo $A_*>0$,
$$
         \Pr(O_i,\ Y\ne0)
           \le C_\epsilon\ell^{-1+\epsilon}P
                                     +O_{A_*}(\ell^{-A_*}).        \tag{2}
$$
En efecto en [136, (3)] tomamos el radio $\lfloor r/30\rfloor$ y $u=1$. Su banda privada de nueve radios está estrictamente entre $l$ y $g$ y con márgenes de proporción fija en la raíz. El radio sobre $M$ pierde una potencia por el tamaño de $J$. Por herencia de la canónica en esa banda, $O_i$ implica el ensayo de [136, §2]. Como $Q$ conservamos solamente $\{Y\ne0\}$, que lee el exterior y carece de presupuesto. Si se incluye una testigo de $Q$, basta pedir una cadena de déficit $\le u$ sin otra condición. Siempre existe, tomando un óptimo. El remuestreo de la banda preserva ese test, lo cual da (2).

Los errores de la suma de los tamaños de salto y de la cuenta de las marcas recogidas son $\le K/\ell$ una vez multiplicados por sus factores $O(p)$ y $O(p^2)$, respectivamente. En su producto con $Y$ cuestan $\le KP/\ell$ en primera media, más la excepción. La aproximación afín del libre entre cortes tiene precio $Kp^2 s_h$, absorbido ya por $K q_h/s_h$ pues $s_h^2=\ell h^{2/3}$. Las excepciones de regularidad se pagan por momentos polinómicos. Con (2) queda así [249, (5)] con $C_\epsilon\ell^{-1+\epsilon}P$ en lugar del error $K/\ell$.

Finalmente [151, (3)] cuesta $C_\epsilon\ell^\epsilon q_h/s_r$ al sumar y [128, (3)] cuesta $C_\epsilon\ell^\epsilon q_h\ell^{-5/6}$ en primera media, absorbible por el anterior. Esto da (1). Para la versión centrada se resta el producto de la media correspondiente al test uno por $\mathbb E Y$ y se usa $|\mathbb E Y|\le P\le\sqrt P$.

## 2. Ampliar el grupo retirado

En los datos de [152, §1] con $H\le\ell$, $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$, y cargos nulos, supongamos
$$
           m^3\ge H\ell^\omega
$$
para $\omega>0$ fijo. No se pide $m\ge\sqrt\ell$. Sean $T_d=b s_H/d^2$ y $L_H=b^2 q_H^2/s_m$. Entonces
$$
 \boxed{\begin{split}
  |\mathbb E\delta(A,J)|\le C_\epsilon\ell^\epsilon\big[
     &T_d q_H\big(m^{-2/3}\sqrt{q_H}+m^{-4/3}
                                         +\ell^{-1}+s_m^{-1}\big)\\
     &+L_H\big((d/s_m)^4+T_d\big)
                         +q_H^2 H^{-1/3} b/s_m\big].
 \end{split}}                                                      \tag{3}
$$

En [152, §2] retiramos ahora $p_0=\max J-f+m$ filas inmediatamente posteriores a $f$. Quedan márgenes de proporción fija y $H/4\le p_0\le(C_0+1)H$. No se cambia $F$ en la lectura de los premios. Sólo la lista se calcula con la raíz de $M-p_0$ filas y la traslación $p_0\lambda$. En particular [152, (2)] vale con esa raíz por el mismo argumento de duración de las $p_0$ filas, módulo del perfil exterior y comparación de los dos máximos. Las propiedades 1–3 de [152, §2] usan sólo $p_0\asymp H$, los márgenes y el hecho de que las filas retiradas sean posteriores a $f$. La suma $\widehat S_N$ de [152, §3] conserva su tope $C_\alpha\ell^\alpha T_d$, su media de potencia arbitraria y ahora lee sólo hasta $f$ y desde $\max J+m+1$.

Se tiene todavía
$$
           \Pr(\widehat S_N\ne0)\le C_\alpha\ell^\alpha q_H        \tag{4}
$$
para todo $\alpha>0$. En efecto en la raíz reducida [250, §3] usa sólo las propiedades de la lista, que el prefijo usa los relojes originales y que la pendiente sigue siendo $\lambda$. Algún nodo seleccionado con $W_j\ne0$ requiere una omisión en la canónica del prefijo a déficit global $\le K_0 s_H$. Para la fila $i$ omitida, el radio $r_i=\lfloor\min(H,f-i)/20\rfloor$ está entre $m/30$ y $H/20$. La única cota de [250, §2] que exigía $r_i\ge\sqrt\ell/50$ era
$$
                H^{1/6}/\sqrt{r_i}\le C\ell^{-\omega/6}.
$$
Aquí se obtiene de la nueva hipótesis. En detalle, se conserva la comparabilidad de pendientes dentro de cada par de celdas de entrada y salida, porque el error relativo es a lo sumo $K H^{1/6}/\sqrt{r_i}$. Los radios crecen como potencia y las listas a ancho $w_H\ell^\delta$ siguen cabiendo en $w_{M-p_0}$. Al remuestrear se necesitan $\le K\ell^{2\delta}(H/r_i)^{5/6}$ pares y la cota de [08, (6)] cuesta $K/\ell$ en cada uno. Esto da [250, (3)] para estos radios. La suma sobre las posibles filas omitidas es la misma de [250, §3] y prueba (4).

Se repite [152, §§3–4]. Las pérdidas por los nodos malos y por el reemplazo de lecturas usan [136, (4)] y conservan $L_H((d/s_m)^4+T_d)$. En la prueba de [152, (4)] el indicador sigue fijo en la fibra del nodo ensayado y sólo se acota por uno al pagar la detección del cambio de duración. Por tanto se conserva también $q_H^2 H^{-1/3}b/s_m$. Para la parte restante truncamos $\widehat S_N$ al tope anterior y normalizamos. Usamos (1) con $h=|J|\asymp H$, $l=f$, $g=\max J+m+1$ y $r=m$. La probabilidad de soporte se acota por (4), en particular $P/h\le C_\alpha\ell^\alpha/\ell$. Las excepciones se retiran con momentos antes de elegir las pérdidas menores. Esto prueba (3). $\square$

## 3. Comprobación en la escala límite anterior

En la notación de [253], con $H\asymp\ell^{1/2}$, $m\asymp H$, $d\asymp s_m\ell^{-\theta}$ y $\Gamma=1/3$, el precio permitido es $P_H\asymp\ell^{-5/3}$. Al dividir por él, las cuatro potencias de la primera línea de (3), sin $\xi$ ni pérdidas arbitrarias, son respectivamente
$$
            -1/12+2\theta,\qquad -1/6+2\theta,\qquad
            -1/2+2\theta,\qquad -1/6+2\theta .
$$
Las de la segunda línea son $-4\theta,-2/3+2\theta,-1/6$. Todas son estrictamente negativas con $0<\theta<1/24$. Se admiten $\xi$ y pérdidas suficientemente pequeñas según $\theta$. Por continuidad esto da margen también para alturas y exponentes próximos, sujeto a las condiciones de §2. La esquina retirada se paga por separado. Esta cuenta por sí sola no modifica el exponente global de [253].
