# El soporte en el costo individual de visita

**15 de diciembre de 2026. Objetivo A.** Usamos el umbral de [371] para la inversión de los dos perfiles RSK en un radio temporal variable. El mayor radio se elige según la probabilidad del test antes de leer los relojes.

## 1. Una fila

En la ley de [371] fijamos $i$ y dos índices $l,g$ con $l+r\le i\le g-r$, $\ell^{c_1}\le r\le\ell$, $c_1>0$ fijo. Sea $Y$ un test de módulo $\le1$ medible en los relojes de las filas $\le l$ y $\ge g$. Sean $P=\Pr(Y\ne0)$, $s_r=\sqrt\ell r^{1/3}$, $D=\sqrt\lambda$ y $X_i=c_i-\kappa_D{\bf1}_{O_i}$ como en [151, (3)]. Vale
$$
   \boxed{\displaystyle
     |\mathbb E Y X_i|\le
       \frac{C_\epsilon\ell^\epsilon}{\ell s_r}
          \left[P^{3/4}+\min(1,\ell^{1/4}/r)\right] .}             \tag{1}
$$
La potencia que controla el tamaño de la raíz es fija y distinta del símbolo $P$ de aquí. Usamos la canónica de últimos cruces en toda la prueba. La convención de cero en inviabilidad común sólo altera las medias en un error de potencia arbitraria. Si $r\le\ell^{1/4}$ basta [151, (3)] por su prueba por fila, con el alcance explícito de [134, §1]. Supondremos $r>\ell^{1/4}$.

Sea $m=\lfloor r/4\rfloor$. Sean $\rho>0$ suficientemente pequeño, $\rho<1/40$, y
$$
    \vartheta=\ell^{-\rho}\max(P,\ell^{-1})^{1/4},\qquad
     \sqrt{H_{\max}}=s_m\vartheta,\qquad
     \sqrt{H_{\min}}=\ell^\rho .
$$
Se tiene $\sqrt{H_{\max}}\ge c\ell^{1/4-\rho}$ y $\sqrt{H_{\max}}/s_m\le\ell^{-\rho}$. Como en [20, §2], tomamos entre estos extremos una lista creciente de radios temporales con cocientes de raíces consecutivas $\le\ell^{2\rho}$ y longitud acotada según $\rho$. La lista es determinista.

## 2. Qué se exige en la ventana

Aplicamos [04, §§2–3] en $O_i$. En cada radio $H$ se toma $\mathcal D_H$ con los terminales, expulsiones, perfiles fuera de la ventana de radio $H$ y a ambos lados de $s$, y las demás lecturas allí especificadas, incluidos ambos $I(H)$. Se elige el mayor radio que cumple el test (F) de [04] en las dos caras con las últimas $m$ filas, con las mismas interpolaciones en las semiventanas que en [151, §3]. Se exige además la separación entre cuerdas y pisos y las condiciones de los extremos de puente de [20, §2]. Los polilogaritmos se toman suficientemente grandes para [03, §3]. Los fallos de las condiciones de los extremos de [04, (T)] cuestan una excepción de potencia arbitraria.

En la regularidad simultánea hay dos implicaciones.

* Si se acepta $H$, las brechas de [371] son positivas en la ventana. En efecto el valor de la brecha al cambiar de la primera línea real a las cuerdas varía a lo sumo el doble del desvío de cuerda, menor que el margen de (F). Esto da $\mathcal G(\sqrt H)$ de [371, (3)].
* Si se rechaza $W$, se tiene $\mathcal B(\sqrt W)$ de [371] para un polilogaritmo fijo suficientemente grande. Para el fallo de (F) es la misma comparación. Para un fallo de piso, en algún instante la brecha entre las dos primeras longitudes ordinarias de una cara es $\le K\sqrt W$ por el desvío de cuerda. Allí la brecha duplicada es menor o igual. En efecto la segunda longitud ordinaria es el libre de la palabra expulsada. Su perfil a la entrada de las últimas $m$ filas está dominado por la primera longitud a esa entrada. Concatenando las expulsiones restantes se obtiene la comparación con el segundo término de la definición de $G^-$ en [371], y lo mismo en la otra orientación.

La elección de $H$ se lee en $\mathcal D_H$ por el anidamiento de [04, §3]. Por inversión desde las dos caras, los relojes que determinan $Y$ quedan fijos en la parte regular de la fibra aceptada. Usamos allí el representante de [04, §3] de módulo a lo sumo uno, incluyendo el indicador de elección. En la parte regular, su soporte implica $Y\ne0$. Los errores al pasar de uno a otro en la ley original se pagan con las excepciones de potencia arbitraria, incluso al multiplicar por los costos por sus momentos polinómicos. No se exige regularidad interior al integrar puentes en la fibra. Si no se acepta ningún radio, $O_i$ y el rechazo de $H_{\min}$ cuestan por [371, (1)], para todo $\alpha>0$,
$$
   \frac{C_\alpha \ell^{\alpha+\rho}}{\ell s_m}
                  (\vartheta^3+\ell^{1/4}/m)
$$
más excepción arbitraria. El costo $c_i$ es polilogarítmico salvo fallo arbitrario por [01, §5] y se anula fuera de $O_i$.

## 3. Costo por radio

Para un $H$ elegido pongamos
$$
  B_H=
    \begin{cases}
      P/\ell,&H=H_{\max},\\
      U(\sqrt W),&H<H_{\max},\quad W\text{ radio siguiente},
    \end{cases}
$$
con $U$ de [371, (1)]. Para cualquier $\alpha>0$, a excepción de potencia arbitraria, el costo de $O_i$ con representante no nulo es $\le C_\alpha\ell^\alpha B_H$. Con la condición adicional de retorno $\mathcal R(a,v)$ de [371], $\ell^\rho\le a\le H$, cuesta a lo sumo
$$
           C_\alpha\ell^\alpha B_H \min(1,(v+1)/\sqrt a).
                                                                    \tag{2}
$$
Para el radio máximo aplicamos [371, (3)] al suceso $\{Y\ne0\}$ con $b=\sqrt H$. En los demás se suelta el test y se aplica [371, (1)–(2)] por el rechazo de $W$, con $b=\sqrt W$. Así se usa sólo la consecuencia de la elección en la ley original.

Detallamos la aplicación de [04, §5, (E1)–(E2)] con (2). Para cada umbral entero $R\ge1$ hasta un corte polilogarítmico, aplicamos [03, (8)] en el pasado a nivel $R$ y en el futuro a $R-1$, conforme a [04, (V)]. El nivel cero tiene factor uno. Por [03, §3] la separación de pisos permite quitarlos y reponerlos a precio de potencia arbitraria. Se usa en cada semiventana $I(H)\le K\min(D,\sqrt H)$ por [04, (T)] y no se fija el total de puntos de $i$ en ella. Los errores se suman al multiplicar las probabilidades de las dos semiventanas que son condicionalmente independientes.

1. El término $K/\sqrt H$ se multiplica por el precio del soporte del representante en $O_i$.
2. El término $K/(1+j)$, $j=J(H)$ en una de las orientaciones de [03], se ensaya en niveles diádicos hasta $\sqrt H$. Si $j\le v$ se requiere $\mathcal R(H/2,v+1)$ salvo fallo arbitrario como en [04, §5]. En efecto si $I(H)=0$ hay un cruce privado a esa distancia o mayor. Si $I(H)>0$ se usa la última marca de la fila privada en la semiventana, que pertenece al tramo maximizador y que está en su segunda mitad salvo excepción exponencial antes de exigir la omisión. Para esa excepción se usa que $s$ se obtiene de las otras filas. Con (2) se paga por nivel a lo sumo $C_\alpha K\ell^\alpha B_H/\sqrt H$. Por encima de $\sqrt H$ basta el punto anterior. Esto cubre también $j<R$.
3. La retirada de un prefijo largo en [03, (4)] o el cambio del mínimo de la ventana al de la duración física requieren, en la ley original, un retorno de tolerancia $\le R+1$ a distancia al menos $H/(K_1)$ para algún polilogaritmo $K_1$, salvo fallo arbitrario. Es la última subida con $I=0$ y $P_{\rm puente}-Q_{\rm puente}$ igual al umbral de la semiventana en la primera situación ($R$ en el pasado, $R-1$ en el futuro si $R>1$, sin prefijo que retirar a nivel cero), o una visita lejana en la segunda, según [04, §5]. Se repusieron los pisos antes de usar esta condición. Se tiene $H/K_1\ge\ell^\rho$ para $\ell$ grande. Por (2) se obtiene el mismo precio a polilogaritmos.

La cola de los factores de [03, (7)] decae exponencialmente y $c_i$ admite el mismo recorte polilogarítmico de §2 fuera de fallo arbitrario. Sumando en los umbrales queda $\kappa_D$ en el término principal. El precio total del error por radio es
$$
 \frac{C_\alpha K\ell^\alpha B_H}{\sqrt H}
 \le \frac{C_\alpha K\ell^\alpha}{\ell s_m}
         \begin{cases}
            P/\vartheta,&H=H_{\max},\\
            \ell^{2\rho}(\vartheta^3+\ell^{1/4}/m),&H<H_{\max}.
         \end{cases}
$$
En efecto se usa la última línea de [371, (1)] con $\sqrt{W/H}\le\ell^{2\rho}$. Se tiene $P/\vartheta\le\ell^\rho P^{3/4}$ y $\vartheta^3\le P^{3/4}+\ell^{-3/4}\le P^{3/4}+\ell^{1/4}/m$. Al sumar los radios, incluir el rechazo de todos y elegir $\rho,\alpha$ suficientemente pequeños se obtiene (1).

## 4. Un grupo corto

Para $J$ de $H\le\ell$ filas con los restantes supuestos de [348, §1], con $Y,P$ de esa nota, $q_H=H/\ell$, $p=(1+D)^{-2}$ y $V_J$ la duración canónica, se obtiene
$$
 \begin{aligned}
  Z_H(P)&=P^{3/4}+\min\{1,(\ell^{1/4}/H)^{2/3}\}
                              +s_H/\ell+H/\ell ,\\
 \left|\mathbb E Y\{D_J-\mathbb E D_J
                 -\kappa_D p'(\lambda)(V_J-\mathbb E V_J)\}\right|
    &\le C_\epsilon\ell^\epsilon q_H
                         \big(PH^{-2/3}+ Z_H(P)/s_H\big).
 \end{aligned}                                                     \tag{3}
$$
Se aplica [348, (6)] en sus piezas de [348, §4] con $r=\lfloor h/8\rfloor$ para cada longitud $h$. Allí la suma de $q_h r^{-2/3}$ cuesta $C q_H H^{-2/3}$. Para pasar de las omisiones a los individuales se usa (1). El precio es el de sumar
$$
      C_\alpha\ell^\alpha \ell^{-3/2}
                       h^{2/3}\left(P^{3/4}+\min(1,\ell^{1/4}/h)\right).
$$
La suma geométrica del término con el mínimo cuesta, sin el factor exterior, $C\min(H,\ell^{1/4})^{2/3}$, separando en $\ell^{1/4}$. El centrado se obtiene también con el test uno y $|\mathbb E Y|\le P\le P^{3/4}$. Por [370, (4)] y la primera línea de [370, (1)] el precio de $D_J-\sum c_i$ en primera media es a lo sumo $C_\alpha\ell^\alpha(H\ell^{-2}+H^{5/3}\ell^{-5/2})$. Al dividir por $q_H/s_H$ da las dos últimas cantidades de $Z_H$ a la misma pérdida de potencia. Se puede pagar dos veces esta cota para el residuo centrado. Así queda (3).

En [348, (7)], con todos los supuestos de ese enunciado, se puede por tanto reemplazar el primer renglón del corchete por
$$
       T_d(d/s_m+T_d) q_H
                       \left(q_H H^{-2/3}+Z_H(q_H)/s_H\right).
                                                                    \tag{4}
$$
En efecto la selección de ese cálculo conserva en cada orden, tras truncar la suma y normalizarla, los dos exteriores con márgenes de potencia y soporte de probabilidad $\le C_\alpha\ell^\alpha q_H$. El largo de $J$ es comparable a $H$, por lo que cambiarlo por $H$ en los factores cuesta sólo constantes. En (3) se aplica la cota de soporte con $\alpha$ pequeño frente a la pérdida permitida en (4). No se cambia la parte de duración ni los errores de la malla. $\square$
