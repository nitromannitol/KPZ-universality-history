# Primer problema · ¿Cuánto puede durar la coincidencia de dos corrientes?

**Meta de la sesión.** Bajo (CU), acotar la probabilidad de que dos equilibrios acoplados de pendientes $\rho$ y $\rho+\delta$ den exactamente los mismos aumentos de altura en una fila durante un tiempo $A/\delta^2$, con $A$ grande fijo. Por [I] (TiempoV) y (Vacio), el ajuste uniforme correspondiente bastaría para la cota superior cúbica.

**Estado.** [I] §§10 y 13 son el punto de partida. Esta ficha añade deducciones breves para verificar al comenzar. La cota crítica al final de la ficha sigue sin demostración. Las letras y los rótulos entre paréntesis remiten a las copias de las notas. Las expresiones de esta ficha no se agregaron a los originales.

## 1. La primera transmisión

Escribamos $r_0=\rho$, $r_1=\rho+\delta$ y usemos los superíndices $0,1$ para distinguir los perfiles bajo y alto por pendiente. Sean

$$
\begin{aligned}
 L_i&=\eta_i^1(0)-\eta_i^0(0),\\
 C_i(t)&=\big(h_i^1(t)-h_i^1(0)\big)-\big(h_i^0(t)-h_i^0(0)\big),\\
 T_i&=\inf\{t>0:C_i(t)>0\}.
\end{aligned}
$$

En particular $T_0=\mathcal T_\delta$. Aquí $T_i$ indexa filas. En [A] (Lind) se usa una letra similar para las épocas de un único reloj.

Por orden, cada $C_i$ es no decreciente. La conservación implica

$$
 \eta_i^1(s-)-\eta_i^0(s-)=L_i+C_{i-1}(s-)-C_i(s-).
$$

En una marca de $i$, la diferencia de los dos aumentos es $(\eta_i^1(s-))^+-(\eta_i^0(s-))^+$. Es estrictamente positiva si y sólo si $\eta_i^1(s-)>0$ y los dos gradientes difieren. Hasta la primera transmisión, $C_i(s-)=0$.

Llamemos $\mathcal B_i$ al conjunto de marcas de $i$ en que la altura del perfil alto aumenta en más de uno. Con $B_i(u)=\inf\{s\in\mathcal B_i:s>u\}$, y el ínfimo vacío igual a infinito, se deduce

$$
 T_i=
 \begin{cases}
 B_i(0), & L_i>0,\\
 B_i(T_{i-1}), & L_i=0.
 \end{cases}
$$

Usamos $B_i(\infty)=\infty$ y que casi seguramente no hay marcas simultáneas en filas distintas. Si $j_*=1-J^-$, el sitio ocupado más próximo por la izquierda, contando cero, la identidad se itera desde $j_*$ hasta cero. En particular, si $L_0>0$ aparece sólo $B_0(0)$.

**La dependencia que importa.** $\mathcal B_i$ se selecciona con el perfil alto, que recuerda la entrada y el reloj local. El suceso $j_*=j$ sesga el perfil inicial. Incluso con los futuros de los relojes independientes, los incrementos $B_i(u)-u$ a las épocas aleatorias pertinentes no forman automáticamente una muestra independiente. [I] (PrimV) ya controla la propagación dada la escala de la distancia. Volver a acotar únicamente la velocidad de propagación dejaría abierta la distribución de los huecos iniciales.

## 2. Un punto fijo temporal para dos entradas

En [A] §5, (Cola), cada corriente de entrada bilateral anclada en cero es transformada por un reloj local $N$. Para $s\le t$ escribimos $N(s,t]$ para su conteo y ponemos

$$
 U_N A(t)=\sup_{s\in N,\ s\le t}\{A(s)+1+N(s,t]\},
 \qquad \mathcal Q_N A(t)=U_N A(t)-U_N A(0).
$$

Con las condiciones de [A], el par de entradas estacionarias $(A^0,A^1)$ tiene la misma ley conjunta que $(\mathcal Q_N A^0,\mathcal Q_N A^1)$. Se usa el **mismo** $N$ independiente de todo el par de entradas, por causalidad unilateral y traslación espacial. La memoria al inicio depende del pasado de las entradas.

En la ley de Palm de todas las marcas del reloj local, sean $\tau_j$ sus épocas, $X_j^a=A^a(\tau_j)-A^a(\tau_{j-1})$ y $W_j^a=U_N A^a(\tau_j)-A^a(\tau_j)$. Si $Y_j^a$ es el aumento de altura de salida, [A] (Lind) da

$$
 W_j^a=1+(W_{j-1}^a-X_j^a)^+,\qquad
 Y_j^a=1+(X_j^a-W_{j-1}^a)^+ .
$$

Un desacuerdo corresponde a $Y_j^1>Y_j^0$. Conviene estudiar cómo se transforman los intervalos sin desacuerdos al aplicar conjuntamente las dos recursiones. La igualdad en distribución entre entrada y salida, por sí sola, no da una mejora del exponente.

## 3. Intervalos temporales vistos desde una transmisión

Fijemos la fila cero. En tiempo bilateral definamos $\mathcal D$ como el conjunto de sus marcas con diferencia de aumentos estrictamente positiva. Cada marca cuenta una vez, incluso si transmite varias unidades. Es un proceso puntual simple y estacionario. Bajo las hipótesis de [I], la finitud de $T_0$ y la estacionariedad dan puntos a ambos lados de cualquier instante casi seguramente.

Por compensación del reloj de tasa uno, la intensidad es

$$
 a_\delta=\mathbb P\{\eta_0^1(0)>0,\ L_0>0\}.
$$

La intensidad **ponderada por masa** es $v(\rho+\delta)-v(\rho)$, comparable a $\delta$ bajo (CU). En particular $a_\delta\le v(\rho+\delta)-v(\rho)$. Identificar ambas intensidades requeriría controlar las multiplicidades.

Denotemos por $\mathbb E_{\mathcal D}^*$ la media de Palm por eventos de $\mathcal D$ y por $G$ el tiempo desde el evento de origen hasta el siguiente. Para toda función no negativa $\varphi$ del hueco, la convención es

$$
 a_\delta\mathbb E_{\mathcal D}^* \varphi(G)
 =\mathbb E\!\sum_{s\in\mathcal D\cap(0,1]}\varphi(s_{\rm sig}-s).
$$

El intervalo entre dos eventos sucesivos de longitud $G$ contiene una longitud $(G-t)^+$ de instantes con espera residual mayor que $t$. Integrando por traslación en los intervalos consecutivos se obtiene

$$
 \mathbb P(T_0>t)=a_\delta\mathbb E_{\mathcal D}^*(G-t)^+,
 \qquad
 a_\delta\mathbb E_{\mathcal D}^*G=1,\qquad
 \mathbb E T_0=\frac{\mathbb E_{\mathcal D}^*G^2}{2\mathbb E_{\mathcal D}^*G}.
$$

Esta es la versión continua del conteo de [I] (Retorno). En tiempo discreto espacial aparece $g_+(g_++1)$, mientras que integrar el tiempo residual sobre un intervalo de longitud $G$ da exactamente $G^2/2$. No se usa renovación.

### Comparación disponible antes de probar la potencia tres

Bajo (CU), sea $p_0$ la potencia local de [G] (Pol) y $(p_0+1)/(2p_0)<\nu<1$. Por [I] (PrimV) y Hölder, con $c=v'(\rho)$ y $M_\delta=\mathbb E J^-=\mathbb E J_\delta$,

$$
 |c\mathbb E T_0-M_\delta|
 \le \left\|\frac{cT_0-J^-}{(J^-)^\nu}\right\|_{1/(1-\nu)}
      \|(J^-)^\nu\|_{1/\nu}
 \le C M_\delta^\nu.
$$

$M_\delta$ es finita por el sentido directo de (Vacio) con $p_0$. Por $\mathbb P(J^-\le n)\le n\delta$, $M_\delta\ge c_0/\delta$ para $\delta$ pequeño. Así $c\mathbb E T_0/M_\delta=1+O(\delta^{1-\nu})$. Esta deducción usa el control ponderado de (PrimV). Una convergencia en probabilidad del cociente de dos variables aleatorias, aislada, no la justificaría.

## 4. Qué probar ahora

La pregunta más débil que alcanza para la vía temporal es si para cada compacto interior $K$ se tiene

$$
 \lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{\rho\in K}
 \frac{\mathbb E_{\mathcal D}^*(G-A/\delta^2)^+}
      {\mathbb E_{\mathcal D}^*G}=0 .
$$

Por ejemplo, bastaría mostrar $\mathbb E_{\mathcal D}^*G^2\le C\delta^{-2}\mathbb E_{\mathcal D}^*G$. Partir de la recursión conjunta de la sección 2 y tratar por separado los intervalos que entran largos y los que se alargan por espera en la fila. En cualquier intento con un momento truncado, escribir primero el término de borde bajo la ley de Palm correspondiente. Si se usa compensación, identificar la filtración y comprobar que el integrando sea predecible.

Un avance parcial cuantificable sería una cota del mismo tipo con exponente $\gamma<\gamma_0$ controlado en función del exponente disponible. Para $2\le\gamma<\gamma_0$, la potencia de presión resultante sería $p=(\gamma+1)/(\gamma-1)$ según [I]. Si se itera una mejora, controlar las constantes al acercarse a dos. Obtener todas las potencias estrictamente menores que tres con constantes divergentes no da la potencia tres.

## 5. Criterio de revisión

Dejar el nuevo argumento en un archivo aparte. Explicitar la ley de muestreo, la dependencia entre filas, el compacto ampliado y el orden de límites. Si el argumento sólo recupera el exponente de partida, identificar en qué desigualdad se pierde la posible ganancia y proponer una estimación falsable para ese paso. La sección 10.3 de [I], (TestV), ofrece otra ruta a través de la separación estadística de las dos leyes marginales en una ventana finita.
