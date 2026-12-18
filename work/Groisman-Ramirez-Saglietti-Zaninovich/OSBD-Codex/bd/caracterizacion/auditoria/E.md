# Revisión E · Del horizonte estacionario a los picos

15 de diciembre de 2026, Santiago. Revisión independiente de la construcción de §47, líneas 133–163 de `47_horizon.tex`, y del paso desde la identidad conjunta de §48, líneas 5–26, hasta las líneas 215–302 de `48_joint.tex`, en `bd/prueba_kpz/desarrollo/sections/`.

**Dictamen.** El paso es válido tanto con las rampas de §48 como con los picos truncados propuestos, si $D>\max_j |x_j|$. En la segunda construcción puede haber muchas listas que anulan la penalización. El valor óptimo sobre esas listas es común a los dos problemas salvo el sumando $P(x_i,y_i)$. En la prueba publicada en arXiv por Dauvergne y Zhang, §3.4, hay dos errores en la deducción de (30). Doy contraejemplos y una reparación directa al final.

## 1. Qué se transporta por el cambio de medida

Fijo $k<\infty$, ordeno los pares por $x_1\le\cdots\le x_k$ y conservo cada $y_i$ junto a su origen. No ordeno los destinos. Tomo brownianos bilaterales independientes $B_j$, anclados en cero, de varianza $2$ por unidad y derivas estrictamente crecientes $a_j$. Para cada hoja $P=A_1,R_1$ uso la ley producto de $B$ y $P$. Para $p\in S_i=\{p_i\le\cdots\le p_1\}$ escribo

$$
F_b(p)=b_1(p_1)+\sum_{j=2}^i(b_j-b_{j-1})(p_j),\qquad
M_i(b,x)=\sup_{S_i,\ p_1=x} F_b(p),\qquad
U_i(b,x)=M_i(b,x)-M_i(b,0).
$$

El término $F_b$ coincide por telescopado con $|p|_b$ de §47. Se puede tomar $p_j=x+q_j$ con $q_i\le\cdots\le q_2\le q_1=0$ racionales para calcular $M_i$. Esto prueba medibilidad conjunta en $b,x$ por continuidad de las filas. El mismo argumento vale para la acción de la hoja sobre el perfil continuo. En el conjunto excepcional donde los supremos necesarios no son finitos se fijan valores arbitrarios. La finitud y la continuidad casi seguras se justifican abajo.

La premisa de este tramo es la igualdad en ley de

$$
\left(B,\big((P U_i(B,\cdot))(y_i)\big)_{1\le i\le k}\right)
\tag{1}
$$

para ambas hojas. La comparación de los intervalos que establece (1) es anterior al paso auditado. Los tests producto de §48 determinan esta ley, pues se permiten indicadores borelianos de $B$ y las partes real e imaginaria de cada exponencial característica escaladas por una constante positiva. La ley de las salidas por sí sola no permitiría ponderar por una función de $B$.

Sea $h_j$ continua, afín a trozos, anclada en cero y constante en ambos extremos de la recta. En una partición finita que incluya cero y todos los puntos de quiebre, sean $c_{jI}$ las pendientes y $\Delta_I B_j$ los incrementos tomados de izquierda a derecha. La densidad de la ley de $B+h$ respecto de la de $B$, evaluada en $B$, es

$$
L_h(B)=\exp\left\{
\frac12\sum_{j,I} c_{jI}(\Delta_I B_j-a_j|I|)
-\frac14\sum_{j,I} c_{jI}^2|I|
\right\}.
$$

En efecto, cada incremento gaussiano de varianza $2|I|$ cambia su media en $c_{jI}|I|$. Los puentes centrados y los incrementos exteriores conservan su ley y su independencia de estos incrementos. Incluir cero en la partición permite reconstruir los niveles de ambas semirrectas. La fórmula da esperanza uno. Ponderar (1) por $L_h(B)\wedge m$ y enviar $m$ a infinito da (1) con $B+h$ en todos los lugares, por independencia de la hoja. Se hace para cada perturbación **después** de la igualdad exacta. No se necesita uniformidad de la densidad ni se vuelve a invocar la estacionariedad para los perfiles trasladados. También bastaría retener el vector $U(B)$ en (1), pues la continuidad absoluta se conserva al aplicar una función medible.

## 2. Picos truncados y concentración simultánea

Fijo $D>\max_j|x_j|$, $T(z)=\max(-D,\min(D,z))$ y

$$
\phi_j(z)=|x_j|-|T(z)-x_j|,\qquad h_j=n\phi_j,\qquad n=1,2,\ldots.
$$

Cada $\phi_j(0)=0$. Para $j\ge2$, la diferencia $\Delta_j=\phi_j-\phi_{j-1}$ es absolutamente continua y tiene derivada $2\mathbf{1}_{(x_{j-1},x_j)}$ casi en todas partes. Por tanto es no decreciente. En particular, para $p\in S_i$,

$$
J_i(p)=|x_i|-F_\phi(p)
=|T(p_1)-x_i|+\sum_{j=2}^i[\Delta_j(p_1)-\Delta_j(p_j)]
\ \ge\ |T(p_1)-x_i|.
\tag{2}
$$

El conjunto $Z_i=\{p\in S_i:J_i(p)=0\}$ contiene la lista constante en $x_i$ y está incluido en $S_i^*=\{p\in S_i:p_1=x_i\}$. La segunda inclusión usa la desigualdad estricta en la elección de $D$.

**Compacidad.** Casi seguramente $B_j(z)=a_j z+o(|z|)$ en ambos extremos. Así $g_j=B_j-B_{j-1}$ tiende a $-\infty$ hacia la izquierda y satisface $g_j(z)\le C(1+z_+)$ para una constante finita aleatoria común. De aquí $F_B(p)\le C'(1+|p_1|)$, y la lista constante da $M_i(B,x)\ge B_i(x)$. Con $p_1$ en un compacto, cada $g_j(p_j)$ está acotado por arriba y cualquier cota inferior para $F_B$ acota cada $p_j$ por debajo. Esto prueba la localización uniforme de los máximos de $M_i$ para $x$ en compactos. Su continuidad sigue por extracción de una subsucesión de optimizadores para el límite superior y por traslación de una lista óptima para el límite inferior. Todo ello se mantiene al sumar perturbaciones acotadas fijas.

Para cada $y_i$ fijo basta que $P(\cdot,y_i)$ sea continua y satisfaga $P(x,y_i)\le C-cx^2$ con $c>0$, como se obtiene de la cota parabólica de §47. En consecuencia

$$
F_B(p)+P(p_1,y_i)\quad\text{en } S_i,\qquad
F_B(p)\quad\text{en } S_i^*
$$

tienen superniveles compactos. En el primer caso la parábola acota primero $p_1$, y luego se aplica el argumento anterior. El segundo caso tiene $p_1$ fijo. Este control se refiere a las ofertas sin penalizar. Los conjuntos de ceros de $J_i$ pueden ser no acotados.

**Límite de las penalizaciones.** Si $F$ es continua con superniveles compactos en un dominio cerrado y $J$ es continua, no negativa y con algún cero $p^0$ en él, entonces

$$
\max(F-nJ)\ \downarrow\ \max_{J=0} F.
$$

En efecto, todos los máximos penalizados se alcanzan en el compacto $\{F\ge F(p^0)\}$. En los optimizadores $p^n$ se tiene $nJ(p^n)\le\max F-F(p^0)$. Cualquier subsucesión convergente de optimizadores tiene límite en $\{J=0\}$. Descartar el término no positivo da la cota superior y probar en los ceros da la inferior.

Al restar las alturas se cancelan el anclaje $M_i(B+n\phi,0)$ y el término $n|x_i|$. Escribiendo $U_i^n=U_i(B+n\phi,\cdot)$ queda

$$
\begin{aligned}
(P U_i^n)(y_i)-U_i^n(x_i)
&=\max_{S_i}\{F_B(p)+P(p_1,y_i)-nJ_i(p)\}\\
&\quad-\max_{S_i^*}\{F_B(p)-nJ_i(p)\}.
\end{aligned}
$$

Por (2) ambas restricciones al nivel cero dan exactamente $Z_i$. Con $C_i=\max_{Z_i}F_B$, los límites son $C_i+P(x_i,y_i)$ y $C_i$. La diferencia converge casi seguramente a $P(x_i,y_i)$, a la vez para la lista finita, con una sola perturbación vectorial y en la misma realización para todos los enteros $n$. Por (1) trasladada, el vector de diferencias tiene igual ley para $A_1$ y $R_1$ en cada $n$. Se obtiene la igualdad de las leyes de las dos listas de evaluaciones al tomar límites. Basta convergencia puntual para destinos deterministas fijos. Si se cuenta con la envolvente parabólica común sobre compactos de destinos, el primer máximo es continuo en el destino por localización uniforme y decrece al límite continuo, de modo que Dini da también convergencia localmente uniforme para los orígenes fijados.

**Intentos de refutación.**

- Si $x_1=x_2=0$, los ceros para $i=2$ son todas las listas con $p_1=0$ y $p_2\le0$. Con probabilidad positiva $g_2(-1)>0$, por lo que $C_2>B_2(0)$. Sería falso sustituir sistemáticamente $C_i$ por $B_i(x_i)$ o afirmar que todos los puntos se concentran en $x_i$. La resta anterior sobrevive a esta degeneración.
- Si se permitiera $D=x_1>0$ con $k=1$, la penalización se anularía en $[D,\infty)$. La oferta en $D+1$ supera la de $D$ con probabilidad positiva condicional en la hoja por la cola gaussiana del incremento independiente de $B_1$. Esto impide el límite pretendido. Conviene escribir $D=1+\max_j|x_j|$.
- La condición estricta en las **derivas** se mantiene aunque los orígenes coincidan. A igualdad de dos derivas consecutivas el supremo de su diferencia browniana sobre una semirrecta sería infinito casi seguramente. La coincidencia de destinos no afecta ningún paso.

## 3. Las rampas originales de §48 y la prueba de Dauvergne y Zhang

Verifiqué directamente [Dauvergne y Zhang, arXiv:2412.13032v3, §3.4, pp. 23–24](https://arxiv.org/pdf/2412.13032v3#page=23), junto con [la fórmula (16)](https://arxiv.org/html/2412.13032v3#S2.SS3) y [las últimas desigualdades de §3.4 en HTML](https://arxiv.org/html/2412.13032v3#S3.SS4). En este apartado tomo como premisa local la identidad (22) que allí se intenta utilizar. No presupongo su demostración ni las caracterizaciones del artículo.

El cambio de medida de §3.4 funciona para sus perturbaciones, que son continuas y afines a trozos. En la frase general sobre Cameron–Martin se debe entender derivada débil en $L^2$ con el representante absolutamente continuo y anclado. La mera existencia de una derivada clásica casi en todas partes con integral cuadrática finita no es el criterio.

La primera desigualdad problemática para las perturbaciones usadas aparece al final de p. 24, en la deducción de (30).

1. La cota del incremento hacia $y>x_i$ usa $f_j(z)-f_j(z')$ para $z<z'$. Con $i=1$ y $f_1(z)=z$, el lado izquierdo es $y-x_1>0$ y el supremo del lado derecho vale cero. El signo correcto es $f_j(z')-f_j(z)$, por truncación en $x_i$ de cada tramo de la lista.
2. Aun corrigiendo ese signo, para $j<i$ y $0<\epsilon<x_i-x_j$ la pendiente de $\phi_{\epsilon,j}$ en $(x_i-\epsilon,x_i)$ es $-2j\epsilon^{-2}$. La monotonía invocada hacia la izquierda es falsa. La cota con la primera fila en esa dirección es válida, pero su lado derecho puede crecer como $2/\epsilon$ al tomar $x=x_i-\epsilon$ e $i>1$.

**Reparación directa.** Sirve una estimación común a §48 y a las rampas de Dauvergne y Zhang. Escojo el representante $\psi_j$ nulo a la izquierda de $x_j-\delta$, de pendiente $jW$ hasta $x_j$, de pendiente a lo sumo $-2W$ hasta $x_k+1$ y constante después. Tomo $0<\delta\le1$. Restar la constante $\psi_j(0)$ para el cambio de medida sólo modifica $F_\psi$ en la constante de fila $i$, que desaparece en las diferencias. Para el representante nulo a la izquierda,

$$
iW\delta-F_\psi(p)
\ \ge\ W\min((x_i-p_i)_+,\delta)
+2W\min((p_1-x_i)_+,1).
\tag{3}
$$

Al recorrer de izquierda a derecha desde $-\infty$ hasta $p_i$ en fila $i$ y luego hasta $p_1$ en filas decrecientes, si el primer tramo positivo está en fila $j$, todos los tramos positivos están en $[x_j-\delta,x_j]$. Sus interiores son disjuntos. La longitud positiva total es a lo sumo $\delta$ y la de fila $i$ es a lo sumo $\delta-\min((x_i-p_i)_+,\delta)$. El resto cobra a lo sumo $(i-1)W$ por unidad. El tramo recorrido en $[x_i,x_i+1]$ cobra a lo sumo $-2W$ por unidad en todas las filas. Esto prueba (3), incluso si no se recorre ningún tramo positivo.

Para §48 se toma $\delta=1$. La lista constante da $iW$ y (3) excluye, en ambos supremos y para todo $W$ suficientemente grande en cada realización, cualquier lista con algún punto fuera de una vecindad fija de $x_i$. Basta la finitud de los supremos sin penalizar. La continuidad da el límite de §48, ahora sí con $C_i=B_i(x_i)$.

Para las rampas de Dauvergne y Zhang se toma $\delta=\epsilon$ y $W=\epsilon^{-2}$. Pongo $K_i=\sup_{S_i}(F_B(p)-2k|p_1|)<\infty$ casi seguramente. En sus unidades $a_j=j$, por lo que $B_1(z)$ y cada $g_j(z)$ son a lo sumo $C+(1+\eta)z_+$ con cualquier $0<\eta<1$. Esto da la finitud de $K_i$ directamente. Para $|p_1-x_i|>\epsilon$ la pérdida en (3) es al menos $\epsilon^{-1}$. Evaluar la lista constante para acotar por debajo la altura que se resta en (29) da la cota superior $K_i-B_i(x_i)-\epsilon^{-1}$ para su expresión.

Para $|p_1-x_i|\le\epsilon$ las listas con $p_i<x_i-\epsilon$ también pierden al menos $\epsilon^{-1}$, contra una oferta browniana a lo sumo $K_i+2k(|x_i|+1)$. En las listas restantes todos los puntos están a distancia a lo sumo $\epsilon$ de $x_i$. En ellas

$$
F_B(p)-B_i(x_i)
\le (2i-1)\max_{j\le i}\ \sup_{|z-x_i|\le\epsilon}|B_j(z)-B_j(x_i)|
\longrightarrow 0.
$$

La contribución determinista relativa es no positiva por (3) y el supremo de (30) es al menos cero al tomar $x=x_i$. Así se recuperan (29) y (30) casi seguramente sobre una misma realización. Los errores señalados son locales y reparables. Esta verificación no decide la validez de las premisas anteriores de Dauvergne y Zhang.
