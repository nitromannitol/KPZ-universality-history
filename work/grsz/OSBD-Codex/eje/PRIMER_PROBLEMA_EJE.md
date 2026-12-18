# El ahorro colectivo en la banda que empieza en 13/17

**Primera sesión propuesta.** Leer [E15](notas/OSBD_hacia_15_19.md) §§15–16, §12 (UnP), §5 (Ind) y la identidad de §10. Después volver a §§11–14. Las reducciones elementales siguientes distinguen el objetivo de los insumos utilizados. El ensayo de la sección 4 queda abierto.

## 1. Una reducción a la media física

Trabajar con $13/4\le\nu<27/8$, es decir $13/17\le a<27/35$. Poner $d_k=\kappa Q-b_P R$ y $J_k=E_k-S_k$. Bajo (B) y (UnP) se tiene

$$
\mathbb E|S_k-d_k|=o(\sigma),\qquad \mathbb E(J_k)_+=o(\sigma).
$$

En este intervalo basta demostrar una sola desigualdad sobre cantidades deterministas,

$$
\boxed{\liminf_{t\to\infty}\frac{\mathbb E E_k-d_k}{\sigma}\ge0.}
\tag{Media}
$$

**Prueba de la reducción.** Por integrabilidad y $x=x_+-(-x)_+$,

$$
\mathbb E(S_k-E_k)_+
=\mathbb E(E_k-S_k)_++\mathbb E S_k-\mathbb E E_k.
$$

Dividir por $\sigma$ y tomar límite superior. El lado izquierdo es no negativo. Así (Media) implica $\mathbb E|J_k|=o(\sigma)$ y luego $\mathbb E|E_k-d_k|=o(\sigma)$. Recíprocamente, cada una de estas últimas conclusiones implica (Media) bajo (B). La equivalencia es en primera media. Para el límite en ley puede bastar menos.

Como $E_k=L-h_F$, otra forma de (Media) es $\mathbb E h_F\le\mathbb E L-d_k+o(\sigma)$. Conservar $\mathbb E L$ o su corrección de tamaño finito a precisión $o(\sigma)$. Reemplazarla por $g$ con un error de orden $\sigma$ no alcanza. La existencia de $\gamma$ sola tampoco alcanza.

**Dos rutas.** Al sumar los incrementos $\Delta_i$ del híbrido de §14.2, intentar conservar la media con signo antes de pasar a supremos o partes positivas. Especificar el evento en que $E_k\ge\sum_i\Delta_i$, la contribución de su complemento y el costo de las reservas. Si ese paso pierde las cancelaciones, volver al control de (Glob+) por franjas de mayor altura. También queda la alternativa de las marginales de la semilla descrita en [E15] §15.

## 2. Un contraejemplo que debe pasar cualquier argumento por pares

Con seis filas, leer en orden temporal las marcas

$$
(2,2,1,2,4,1,4,3,4,4,4,6,6,1,1,2,2,3,4,6,5,6).
$$

La programación dinámica da $L=12$, $(c_1,\ldots,c_6)=(1,0,1,0,1,0)$ y $D_{\rm tot}=2$. El perfil plano físico termina en altura 10, también con el orden reflejado. Por tanto $S_k-E_k=1$. Sin embargo,

$$
\sum_{r<s}(c_r+c_s-D_{\{r,s\}})_+=0.
$$

Esto descarta una dominación determinista del ahorro por esa suma aun multiplicada por una constante. No excluye una cota probabilística, ni una descomposición que incorpore costos condicionados a otras visitas. Ejecutar `python3 -B codigo/ejemplo_seis.py` para verificarlo.

## 3. Qué estimación cambiar

En una franja de altura $m$ y duración $m\lambda$, $\lambda\asymp\ell$, escribir $q_m=m/\lambda$, $s_m=\sqrt\lambda\,m^{1/3}$ y $w_m=s_m^2$. Pagar $\sqrt{q_m}$ por cada una de las $k/m$ franjas produce un error relativo a $Q$ de orden $\sqrt{\ell/m}$. Para ganar $\ell^{-\xi}$, el tamaño natural es $m\asymp\ell^{1+2\xi}$. La razón $q_m/s_m$ tiene exponente $2(1+2\xi)/3-3/2$ en $\ell$.

En (Sub2) de [E15] §16 se mejora el déficit conservando cortes bajo condiciones adicionales. Ampliar sólo ese paso deja intacto el costo de sumar franjas. Hay que conseguir a la vez (Hip+), (Caja+) y (Glob+) a la altura nueva, o evitar el pago absoluto franja por franja.

## 4. Ensayo cuantitativo para una mejora estricta

**Hipótesis de trabajo, sin demostración global.** Intentar $\xi=67/100$ para $13/4\le\nu<651/200$. Daría $a<651/851$, una mejora de $4/14467$ sobre $13/17$. Este paso sirve para probar el método antes de optimizar. No sustituir el objetivo $27/35$ por esta meta auxiliar.

Tomar $m\sim\ell^{117/50}$, $n_0=\lceil k\ell^{-67/100+\delta}\rceil$, con $\delta>0$ suficientemente pequeño. En el tramo nuevo, $m/n_0\le\ell^{-0.24-\delta+o(1)}$ y $\ell^{-3/4}\sqrt{k/n_0}\le\ell^{-0.415}$. No extrapolar esa reserva a $\nu=3$.

### 4.1. El problema al copiar literalmente §11

En la altura nueva, $\sqrt{q_m}\ell^{-2/3}$ puede crecer como $\ell^{1/300}$. Separar los usos de (Conc1) en subbloques de los de (Conc) en cajas grandes. En los primeros verificar que basta el rango anterior. Para los segundos, probar la siguiente sustitución.

**Cálculo condicional a extremos deterministas.** Sea $M'$ la altura tras un recorte determinista, $\ell^{11/5}\le M'\le C\ell^{117/50}$, $J$ determinista con márgenes de proporción fija, $q=M'/\lambda$, $p=(1+\sqrt\lambda)^{-2}$ y $D=\sqrt\lambda$. Supongamos (ColaM) de §5 y la descomposición del final de §4 con parámetros locales,

$$
X_J=S_J-\kappa_DN_J,\quad N_J-p|J|=Z+R_0,\qquad
\mathbb E Z^2\lesssim_{\log}q,\quad
\mathbb E|R_0|\lesssim_{\log}1+q(M')^{-1/3}.
$$

Entonces, usando que $\kappa_D$ es acotada,

$$
\begin{aligned}
\mathbb P\!\left\{\left|S_J-\theta(\lambda)\,\#J\right|>u q\right\}
&\le C_\epsilon\ell^\epsilon\left[
\frac1{q u^2}
+\frac{\ell^{-1}+\ell^{-1/4}(M')^{-5/18}+q^{-1}+(M')^{-1/3}}u
\right]\\
&\le C'_\epsilon\ell^\epsilon
\left[\frac1{q u^2}+\frac{\ell^{-67/100}+(M')^{-1/3}}u\right].
\end{aligned}
$$

Aquí $\#J$ es la cardinalidad de $J$. Para la primera línea, descomponer esa diferencia en $X_J+\kappa_D Z+\kappa_D R_0$, aplicar unión a umbrales $u q/3$, (ColaM), Chebyshev y Markov. Se usa $q^{-1}=O(\ell^{-6/5})$ y $\ell^{-1/4}(M')^{-5/18}\le\ell^{-31/36}$. Ningún paso exige independencia entre los tres sumandos.

Si además se prueba $\mathbb E(S_J-D_J)_+\le C_\epsilon q\ell^{-67/100+\epsilon}$, la unión con el evento $S_J-D_J>u q/2$ da el análogo determinista de (Int+). **Pendiente** verificar la descomposición del conteo usando [D, (C3)] y [2] en el rango nuevo, $M'^{1/3}\ll\ell$, incluidas las pendientes de cada recorte. La primera media de (C3) por sí sola no proporciona la cola cuadrática. Rehacer después los empalmes y el paso de extremos fijos a móviles de [E15] §7. No aplicar la cota a un intervalo escogido por el propio entorno mediante un condicionamiento que cambie su ley.

### 4.2. Márgenes de potencia por auditar

En este cuadro $y=\log_\ell h$. Verificar todos los factores auxiliares y de unión antes de usar cada renglón. Los números son balances de exponentes sin esas pérdidas.

| Paso | Ensayo y cuenta | Verificación pendiente |
|---|---|---|
| §12 y §13, escalas cortas | Mantener (ChP) hasta $2\ell$. Usar (Ch) entre $\ell$ y $\ell^{31/25}$. El peor exponente lineal es $-3/2+(2/3)(31/25)=-101/150$. | Comprobar la subdivisión en el corte nuevo. |
| §13, (Sub) y (Cel) | Mantener $l=\lceil h\ell^{-21/100}\rceil$ y $B_h=q_h\ell^{-1/5}$. En $y=2.34$, $c(y)=0.33$. El margen $(y-0.21-1)/2-c(y)$ vale $0.235$ y en $1.95$ vale $0.23$. | Revisar las ampliaciones, el uso de (Caja) original, la estimación de pendiente y la independencia para las cuatro clases. |
| §13, (Prom) y (Hip+) | Mantener el umbral $247/200$ y $0<\delta_0<10^{-3}$. En los dos tramos aparecen $-27/40+\delta_0/2$ y $-203/300+\delta_0/2$. Los restos dan a lo sumo $-41/60+\delta_0$. | Los bloques descendentes llegan al exponente $2.14$. Verificar cada uso de (AC1), (AC2), (R3) y (R4). |
| §14.1, (Caja+) | Las tres potencias en la suma por generaciones son $0,-1/600,-1/100$. Para $m^{-1/3}\sqrt{q_m}$ se obtiene $-11/100$. | En el término de potencia cero absorber las pérdidas dentro de $\epsilon$. Revisar las escalas de transición y la recursión de bordes. |
| §14.2, (Glob+) | Las dos aplicaciones de (Dur+) involucran $m^{-1/3}(1+q_m/s_m)$ y $B_m/s_m$, con exponentes $-0.72$ y $-0.14$. | Reconstruir el corredor, la lista exterior, la suma en pendiente media y las reservas. |

Si se verifica (Glob+) con la potencia nueva, usar (UnP), (B) y la identidad de §10 para obtener la comparación bilateral en la banda nueva. Para el campo volver a [D, (Am)] y [K]. Si falla un renglón, registrar la primera desigualdad inválida y su pérdida precisa. Se puede probar otro $\xi>2/3$, cambiar de partición o volver a (Media).

## 5. Siguiente frontera

Para llegar a $27/35$ con la misma suma absoluta haría falta tratar $m$ de orden $\ell^{5/2}$. Para $15/19$, el orden sería $\ell^3$ y $q_m/s_m$ crece como $\ell^{1/2}$. Explorar una reoptimización en varias escalas, una descomposición jerárquica de las visitas o la cancelación entre ramas de §16. El ejemplo de Poisson compuesto de esa sección sirve de motivación. Haría falta probar control conjunto de las ramas y del desnivel en OSBD.
