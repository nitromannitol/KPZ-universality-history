# Revisión adversarial de [229] · Eventos en intervalos físicos cortos

**14 de diciembre de 2026. Dictamen favorable.** Revisé [229](229_intervalos_temporales_cortos.md), SHA-256 de prefijo 427fcfe431c6c163, tomando [228, (1)–(2) y §4](228_momentos_relativos.md), e43b28b87d36042f, como lema con [revisión favorable aparte](revision_228.md). Se sostienen (1)–(9). No encontré una brecha en el argumento de reinicio, el cambio de ley ni el conteo de intervalos. Las constantes son uniformes en las duraciones deterministas enunciadas para cada $\nu$ fijo.

## 1. Ley de los eventos y costos iniciales

En la ley bilateral ordinaria de [219, §1](219_soportes_y_cuatro_esperas.md), 60afbb69e4a05e5a, los gradientes están ordenados sobre los mismos relojes por [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51. En cada marca de cero, si $\eta$ es el gradiente de $r+\delta$ y $\omega$ la masa, ambos previos, por [211, §2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104,
$$
 d=\eta^+-(\eta-\omega)^+=\min(\omega,\eta^+),\qquad
 \eta_{\rm posterior}=\min(0,\eta)-1.
$$
Así $d>0$ reinicia exactamente en $-1$ el gradiente de la pendiente mayor. La equivalencia de positividad ya vale por orden para valores reales. La integralidad asegura $d\ge1$ en cada evento y se usa también para la diagonal de (9). La compensación de [225, §1](225_intensidades_y_brechas_por_punto.md), 67c32f8ad8ef2079, da $p_t=\Pr(\omega>0,\eta>0)\le\Delta v\le C/\sqrt H$ en un corte ordinario. Es la intensidad contando una vez cada marca de transferencia positiva. El mayorante precede a todo el argumento nuevo.

Para (2) se toman en [228, (1)] $m=1$, ventana de constante dos y consultas $(i,0),(i,2\ell)$ de la pendiente mayor. Al restarlas queda la corriente centrada. Se tiene $2\ell|v(r+\delta)-1|\le CM$ por [208, (4)](208_forma_dual_y_curvatura_media.md) y [218, (3)](218_transporte_en_la_escala_de_euler.md), con índice $-\sqrt{\lfloor N\rfloor/N}$. El costo de este término se multiplica por $\Pr(V)\le C/\sqrt N$.

En [226, (2)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, sirven $m_0=D=1$, $K=4096$ y grado uno para $\ell$ grande. Así $W=K/8$, $2\ell\le \ell K/10$, $L=O(1)$ y $A_0\le C_\nu$ por [227, (1)](227_bloque_corto_en_el_eje.md), cf15b28e0d68f1c8. El conteo $P_i(0,2\ell]$ es independiente del pasado hasta $-\ell K$. Su cuarto momento centrado es $12\ell^2+2\ell$. La tercera línea de [226, (2)] con $q=2$ acota la intersección del fallo a nivel $zM$ con $V$ por $C(z^{-2}+N^{-2})/\sqrt N$ para $1\le z\le N$. Para $z>N$ la integral de la cola ordinaria $Cz^{-4}$ cuesta $O(N^{-3})$. De aquí (2), sin separar por independencia el conteo y $V$.

Para (3), simultáneamente en $a\in[0,\ell]$, la presencia en cero implica
$$
 Z_0(0)\ge Z_0(a)>Z_{-1}(a)\ge Z_{-1}(\ell).
$$
Se puede sustituir su indicador por el de este último suceso entre extremos fijos antes de integrar. Cada pago en $(0,2\ell]$ contribuye a lo sumo $\theta\ell$ al integrar las ventanas $(a,a+\theta\ell]$. Por Tonelli y estacionariedad sale el factor $\theta$ tras dividir por $\ell$. Esta ganancia no requiere ninguna hipótesis de independencia espacial.

## 2. Reinicio y tiempos de parada

La filtración para el futuro de cero contiene la entrada y los relojes revelados hasta cada instante. La evolución es adaptada. Tras una parada finita los incrementos futuros de los dos relojes son Poisson independientes, también en esta filtración por la independencia inicial y los incrementos independientes del conjunto de relojes. Sea $\sigma$ un tiempo de parada finito en el que hubo transferencia y $\tau$ la primera marca de cero posterior a $\sigma+u/2$. Si $\tau\le\sigma+u$, la conservación da
$$
 -1\ge\eta_0(\tau)=-1+P_{-1}(\sigma,\tau]+R_{-1}(\sigma,\tau]
                          -P_0(\sigma,\tau]-R_0(\sigma,\tau].
$$
Entre la mitad y $\tau$ se añade exactamente una marca de cero. Esto da la parte positiva de §3 con la resta de uno. La existencia de esa marca en la segunda mitad es independiente de las cuentas iniciales tras $\sigma$. La diferencia de las dos cuentas iniciales dividida por $\sqrt u$ converge a una normal estándar. Para el minorante basta la probabilidad de exceder $\sqrt u+1$ antes de dividir. En cualquier compacto de $u\ge1$ se puede pedir dos marcas de $-1$ y ninguna de cero en la primera mitad. Queda (4) con constante uniforme.

Para cada intervalo $(ju,(j+1)u]$ puede tomarse la primera transferencia después de $ju$ truncada en $(j+1)u$. El indicador de que hubo transferencia está en la sigma-álgebra de esa parada. Se aplica (4) sólo en el éxito. La ventana posterior queda en $(ju,(j+2)u]$, de modo que un pago entra a lo sumo dos veces, incluidos los extremos. Su presencia en la suma implica $Z_0(0)>Z_0(\ell)$ por la transferencia que la habilitó. Por (2) y $\lfloor\ell/u\rfloor\ge\ell/(2u)$ resulta $q(u)\le C\sqrt{u/H}$ para $1\le u\le\ell$.

## 3. Condicionamiento y cambio de tasa

El minorante de [228, §4] para un sitio se traslada a $\omega_0(0)$ por estacionariedad. Para la cola negativa se usa $R^{r+\delta}(-1,0)=\eta_0(0)-(r+\delta)$ de [228] sobre $E=\{Z_0(0)>Z_{-1}(0)\}$. Su costo para $\eta_0(0)<-C_0M$ es $\le C_p(C_0-C)^{-p}/\sqrt N$. La parte con $\eta_0(0)>0$ cuesta a lo sumo $p_t=O(1/(M\sqrt N))$. Se fija $b$ pequeño y luego $C_0$ grande. Esto prueba (5) sin usar el minorante de intensidad buscado.

En la ley condicionada en $E_0$, dado el estado inicial, $a$ y $\lambda$ son fijos. Con $T=\theta M^2$ y $M$ suficientemente grande según $C_0,b,\theta$, $\lambda\in[1/2,1]$. En esa ley el cociente de (6) tiene media condicional uno y segundo momento condicional
$$
 \exp\{T(1-\lambda)^2\}
   =\exp\{(a+bM/3)^2/T\}\le\exp\{(C_0+b/3)^2/\theta\}.
$$
La ley inicial condicionada se mantiene intacta. Las filas de gradientes $\le-1$ sólo reciben pagos de su izquierda. Sus incrementos se determinan con su entrada y los relojes de ese semieje, por el cono finito. Así se conserva la ley de $R_{-1}$ bajo la inclinación y
$$
 \widehat{\mathbb E}R_{-1}(0,T]
     =\mathbb E[R_{-1}(0,T]\mid E_0]
     \le \mathbb E[\mathbf1_E R_{-1}(0,T]]/\Pr(E_0)\le C\theta M.
$$
Esta última cota es promediada en la entrada condicionada. No se exige uniformidad para cada configuración inicial ni independencia de $R_{-1}$ y $P$.

Los máximos de los conteos centrados se pueden controlar dada la entrada, a nivel $bM/200$ cada uno, con fallo total $\le 8\cdot200^2\theta/b^2$ por Doob. El costo de la condición de $R_{-1}$ es $\le C\theta/b$ por la cota promediada. La ausencia de marca final cuesta $\le e^{-\zeta T/2}$. Se elige primero $\theta\in(0,1]$ pequeño y luego $\ell$ grande, lo que da (7). El costo de (6) puede ser grande pero queda fijo.

## 4. Comparación de los pagos en cada marca

Para cada salto $s$ de $Q$ pongamos $X_s=-a+P(s)-Q(s-)$ y $B_s=R_{-1}(0,s]$. No hay marcas simultáneas casi seguramente bajo ninguna de las dos leyes. Denotamos por $R_0(0,s)$ el exceso hasta justo antes de $s$. El gradiente previo real es $X_s+B_s-R_0(0,s)$. La actualización sustituye el exceso acumulado por su máximo con $X_s+B_s$. Esto prueba (8), incluyendo el valor inicial cero. Para comparar **los saltos en la misma marca**, la monotonía de $B$ da
$$
 R_0(0,s)\le A(s-)+B_s,\qquad
 \Delta R_0(s)=(X_s+B_s-R_0(0,s))^+\ge(X_s-A(s-))^+=\Delta A(s).
$$
La sola comparación de los dos niveles acumulados no bastaría.

En una marca $Q(s-)=Q(s)-1$, de donde en (7) se obtiene $X_s+B_s\le bM/3+2bM/100+1<bM/2$. Para una marca del último tramo $X_s\ge bM/3-\zeta(a+bM/3)-bM/100\ge bM/4$. Por tanto $A(T)\ge bM/4$. Al seguir la masa de discrepancia, las llegadas son no negativas y la salida por cada marca está acotada por $\Delta R_0$. Así $\omega_0(t)\ge bM-R_0(0,t]>bM/2$ incluso después de cada actualización en esa ventana. Cada salto positivo de $A$ tiene entonces transferencia real positiva.

## 5. El segundo momento del número de unidades pagadas por intervalo

El cálculo de (9) se hace en la ley inclinada, dado el estado inicial, **antes** de imponer (7). De (8) y Doob sale $\widehat{\mathbb E}A(T)\le1+(1-\lambda)T+4\sqrt T\le CM$. Si una marca $\sigma$ aporta un salto positivo de $A$, el gradiente auxiliar queda en $-1$. Hasta el borde derecho $t_i$ de su celda queda una duración conocida en $\sigma$ y a lo sumo $u$. La media condicional del aumento posterior es $\le1+(1-\lambda)u+4\sqrt u\le C_\theta\sqrt u$ porque $(1-\lambda)\sqrt u\le(C_0+b/3)/\sqrt\theta$ y $u\ge1$. La suma de los términos cruzados es
$$
 2\sum_i\sum_{\sigma\ \text{en la celda }i}
             \Delta A(\sigma)\,[A(t_i)-A(\sigma)].
$$
Condicionando marca por marca y sumando por Tonelli su media es $\le 2C_\theta\sqrt u\,\widehat{\mathbb E}A(T)$.

Para la diagonal se pueden añadir incrementos auxiliares de tasas $1,\lambda$ después de $T$ dados los parámetros. Esto no modifica los relojes observados hasta $T$. Tomemos $\tau_0=0$ y sean $\tau_j$ las sucesivas marcas de $Q$ para $j\ge1$. Sea $J$ el número de llegadas de $P$ entre $\tau_{j-1}$ y $\tau_j$. Dado el pasado en $\tau_{j-1}$ y el gradiente auxiliar $-k$, el pago $D_j=(J-k)^+$ tiene, con $\rho=(1+\lambda)^{-1}\le2/3$,
$$
 \widehat{\mathbb E}_{j-1}D_j=\frac{\rho^{k+1}}{1-\rho},\qquad
 \widehat{\mathbb E}_{j-1}D_j^2
  =\frac{1+\rho}{1-\rho}\widehat{\mathbb E}_{j-1}D_j
  \le 5\widehat{\mathbb E}_{j-1}D_j .
$$
El índice se incluye con $\tau_{j-1}<T$, condición conocida en ese corte. Así se suma hasta la primera marca posterior a $T$. El pago adicional se acota por el número de llegadas en el intervalo entre la última marca previa y la primera posterior, empezando en cero si hace falta. La duración media es $(1-e^{-\lambda T})/\lambda+1/\lambda\le4$ y el intervalo sólo depende de $Q$, independiente de $P$ dada la entrada. La diagonal original cuesta a lo sumo $5(\widehat{\mathbb E}A(T)+4)$, suficiente para (9). El argumento no condiciona el pago geométrico a que la siguiente marca caiga antes de $T$.

## 6. Regreso a la ley ordinaria y fuentes

Al intersectar (7) con el acierto de Markov en (9) queda probabilidad al menos $1/2$ para cada $1\le u\le T$. La suma de $Y_i$ es $A(T)$ también si la última celda es más corta. Cauchy–Schwarz da al menos $c_4 M/\sqrt u$ celdas con transferencia real. Para ese evento $F$, por (6),
$$
 \Pr(F\mid E_0)\ge \widehat P(F)^2/\mathbb E[L^2\mid E_0]
         \ge \tfrac14\exp\{-(C_0+b/3)^2/\theta\}.
$$
La cota inferior ordinaria para la media del conteo de celdas es $\ge c M/\sqrt{uN}$ por (5). Ahora se usa estacionariedad para acotarla por $\lceil T/u\rceil q(u)\le(2T/u)q(u)$. Sale $q(u)\ge c'\sqrt{u/H}$. La monotonía da el resto hasta $\ell$ perdiendo a lo sumo el factor fijo $\sqrt\theta$. Para $u<1$ la cobertura de la unidad y $q(u)\le up_t$ dan ambos lados, con $q(0)=0$ y $p_t\ge q(1)$. Para $u\ge\ell$ basta [228, (2)] hasta $H$ y monotonía después.

Cotejé el 14 de diciembre el [tomo VIII, cap. 187 §3](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, con [revisión §§13–14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111, y el [tomo X, cap. 216 §1](../../avances/objetivo_2/manuscrito_microscopico.md), c5bb61e3e006d257, con [revisión §§9–10](../../avances/objetivo_2/microscopico/revision.md), b68d26607ab163f3. Son favorables en compactos interiores. El cono con [227] da $C\mathbb E\sqrt{\operatorname{Pois}(u)}/\sqrt N\le C\min(u,\sqrt u)/\sqrt N$, todavía con pérdida $\sqrt\ell$ en el tramo corto. La secante $\Delta v/\delta$ es aquí de orden $1/\ell$. No se requiere ninguna cota interior uniforme al acercarse al eje ni un supuesto previo sobre las brechas bajo Palm.
