# Segunda revisión de [285] · Existencia de la varianza por sitio bajo (9)

**15 de diciembre de 2026 UTC. Dictamen favorable para la implicación condicional.** Revisé el [§6 del dictamen de 285](revision_285.md), SHA-256 abreviado cdb98b50d53b849c, frente a [285, §3, (9)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00. A $M$ suficientemente grande fijo se deduce la existencia de $\chi(Mp)$ en cada precio reducido cubierto. Para esta deducción basta la estimación de (9) en $z=p$ con $A>1$. Se puede retirar la hipótesis adicional de existencia de $\chi$ del último párrafo de [285] manteniendo (9) tal como está para la deducción de curvatura. No se prueba aquí (9).

## 1. Ley, hipótesis y orden de límites

Usé [282, (1)–(2)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, y [279, (1)–(3)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, con sus [dictámenes de 282](revision_282.md) y [279](revision_279.md). El perfil de [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, se lee en el corte determinista cero bajo la ley ordinaria de equilibrio a precio físico $Mp$. La media de cada $\eta_i=h_{i-1}-h_i$ es $Mp$. El mismo perfil de la recta define los bloques para todo $N$. En particular la ley del prefijo de longitud $N$ no varía al ampliar la ventana a $N'\ge N$.

El espacio de (9) es el de caminos interpolados en $[-1,1]$ con norma uniforme, como en [284, §3, (4)](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), c4a94a736373f5e1. Se emplea la distancia de transporte de orden uno. La amplitud se toma positiva, entre dos constantes fijas, como en esa fuente y en el §4 del dictamen de [285]. Si la expresión «separada de cero» admitiera escalares con signo, basta reemplazarlos por sus módulos por simetría del browniano. La ley no controla el signo de un representante arbitrario.

Se fija un compacto de precios reducidos negativos. Se aumenta el umbral de $M$ para que valgan (9) y [282, (2)] a orden cuatro. Después de fijar $M,p$, se dispone de (9) para **todo** entero $N$ desde $\lceil e^{R(M)}\rceil$ en adelante. El umbral puede ser enorme, pero es finito. Una estimación que sólo valiera en un intervalo finito de tamaños por cada $M$ no permitiría el paso siguiente. El error de [279, (2)] a $M$ fijo tampoco suministra por sí solo (9).

## 2. Comparación de dos tamaños

Sean $U_N(u)=S_p(Nu,0)/\sqrt N$ y $\gamma_N=\gamma_{M,p,N}$. Para $N\le N'\le2N$ escribo $a=N/N'\in[1/2,1]$. En el mismo perfil
$$
 |U_N(1)|=a^{-1/2}|U_{N'}(a)|.
$$
La interpolación no introduce error pues $N'a=N$ es entero. Para la ley browniana estándar, $\mathcal B(a)/\sqrt a$ es normal estándar. Los tests de los dos miembros son Lipschitz de constantes $1$ y $a^{-1/2}$ y tienen primeras medias finitas. Se pueden usar directamente en cualquier acoplamiento en (9) y tomar el ínfimo, aunque no sean acotados. Se obtiene
$$
 \sqrt{2/\pi}\,|\gamma_N-\gamma_{N'}|
 \le C(\log N)^{-A}+\sqrt2 C(\log N')^{-A}.
$$
Son comparaciones de medias separadas. No se exige compatibilidad de los acoplamientos brownianos de tamaños distintos, ni una elección medible en el precio para obtener la desigualdad determinista.

Para $N'\ge N$ arbitrario se elige $k$ con $2^kN\le N'<2^{k+1}N$ y se añade tras los dobles el paso de $2^kN$ a $N'$. Con $l=\log N\ge1$ la suma de errores, salvo un factor común, es a lo sumo
$$
 \sum_{i\ge0}(l+i\log2)^{-A}
 \le l^{-A}+\frac{l^{1-A}}{(A-1)\log2}.
$$
Se prueba Cauchy en todos los enteros y el límite $\gamma_\infty(M,p)$ queda entre las mismas cotas positivas. Es independiente de la elección de amplitudes admisibles pues cada $\gamma_N$ dista de $\sqrt{\pi/2}\,\mathbb E|U_N(1)|$ a lo sumo $C'(\log N)^{-A}$. Las constantes son comunes en el dominio $\log N\ge R(M)$ de (9). No se requiere un tamaño inicial común a todos los $M$.

## 3. Segundo momento y unidades físicas

Evaluando en uno y comparando las dos amplitudes sobre una misma normal estándar $Z$ se obtiene
$$
 W_1\big(\mathcal L(U_N(1)),\mathcal L(\gamma_\infty Z)\big)
 \le C(\log N)^{-A}+\sqrt{2/\pi}\,|\gamma_N-\gamma_\infty|\longrightarrow0 .
$$
Por [282, (2)], $\|U_N(1)\|_4\le C_4$ para todos los $N$. Para explicitar el paso a cuadrados se puede aplicar el último transporte a $x\mapsto\min(x^2,L^2)$, de constante $2L$. Las dos colas descartadas cuestan en total $\le(C_4^4+3\gamma_\infty^4)/L^2$. Enviando $N$ a infinito y luego $L$ a infinito se obtiene la convergencia de los segundos momentos. La cota de cuarto momento proviene de [279, (1)] sin presuponer la existencia de la varianza límite.

En las unidades de [282] se tiene exactamente
$$
 S_p(N,0)=\frac{h_N(0)-h_0(0)}{M}+pN
  =-\frac1M\sum_{i=1}^N(\eta_i-Mp).
$$
Así $\mathbb E U_N(1)=0$ y por traslación de las sumas de gradientes y cambio de signo se recupera la varianza de [279, (3)]. Se concluye
$$
 \chi(Mp)=\lim_{N\to\infty}\frac1N
                 \operatorname{Var}\!\left(\sum_{i=1}^N\eta_i\right)
          = M^2\gamma_\infty(M,p)^2 .
$$
Para aplicar [279] a un $p$ general, su parámetro es $M_p=v'(Mp)^{-1/2}=M/\sqrt{C_M(p)}\asymp M$ por [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb. En particular para $p_M=r(M^{-2})/M\to-1$, $M_{p_M}=M$ exactamente. La hipótesis de (9) en una ampliación de $-1$ cubre este precio para cada $M$ grande. Primero se obtiene el límite en $N$ a ese precio. Luego [279, (3)] da
$$
 v(r(M^{-2}))\le\chi(r(M^{-2}))/M^2
           \le v(r(M^{-2}))+C\epsilon_M .
$$
Por [208, (4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, el miembro izquierdo tiende a uno. Esto justifica $\chi(r(c))\sim1/c$ bajo (9). Para el último párrafo de [285] basta sustituir ese equivalente junto con la curvatura deducida allí en las [definiciones de 74, líneas 5–10](../../avances/auditoria_kpz/prueba/74_osbd.md), 408431ab65a73087. Se mantienen $\sigma^3\sim M$ y $\tau\sim2M^{-4/3}$. La variante no usa la identificación interior de contactos ni traslada una tasa de convergencia de densidad fija. No encontré una brecha bajo las hipótesis indicadas.
