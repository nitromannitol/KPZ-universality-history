# Segunda lectura de II.31–32 · OSBD interior y consecuencias

14 de diciembre de 2026, Santiago de Chile. Lectura interna independiente desde las fuentes de la sección 8. Uso O para el original `osbd.md` y C para `consecuencias.md`, ambos en `avances/objetivo_2/paisaje/`. Los otros archivos de avances, salvo indicación, son de `avances/objetivo_2/`. Las líneas se cuentan desde 1.

## 1. Dictamen y alcance

**Verifiqué la implicación de II.31 con los insumos de abajo.** Tanto (Par) como (Est) y (Tubos) se obtienen antes de identificar la ley del límite. La hipótesis adicional (Adj) corresponde sólo a la referencia. Si se concede el criterio abstracto y su aplicación a la referencia, sigue (Paisaje) para cada sucesión determinista de pendientes en un compacto interior. Concedidos los mismos insumos, **II.32 da GUE con el centro exacto** y sus otros corolarios con los alcances indicados abajo. No detecté una primera línea falsa en las inferencias de O o C. Explicito dos precauciones de interpolación y varios caminos para reducir las dependencias.

Esta lectura no decide por sí sola que se verifiquen los insumos, que (CU) rija incondicionalmente ni que el campo de referencia satisfaga el criterio. Tampoco constituye validación externa. En particular (CU) por sí misma, como desigualdad de secantes, no da una derivada segunda continua. Se necesita el resultado ulterior de curvatura o una prueba sustitutiva.

### Insumos y uso mínimo

1. **Forma y equilibrio.** A, §§2.1–2.2, líneas 79–116 y 126–133, da el cono, la forma convexa $v$, $v(r)\ge1+r^+$ y la dualidad $g(c)=\min_r(v(r)-cr)$. A, §3.1, 182–200, da un equilibrio a densidad determinista en un minimizador único, su flujo y la compensación. A, §3.2, 202–216, identifica su ley. Tomo $\mu_r$ ordinaria de gradientes $h_{i-1}-h_i$ en tiempo y fila deterministas, invariante en tiempo y espacio, con $h_0(0)=0$, independiente de los relojes de tasa uno futuros. Así $\mathbb E h_j(S)=Sv(r)-rj$. No se muestrea una marca ni un contacto.
2. **Parámetros.** F, 99–107, fija (CU) en $I$ abierto. Trabajo con $K\Subset I$ y un intervalo compacto ampliado $K'\Subset I$ que contenga $K$ en su interior. `browniano.md`, 18–38, 54–59 y 95–103, da $\chi$ continua positiva, varianza límite y (IB) en $C_{\rm loc}$ para pendientes móviles y ambos semiejes. `curvatura.md`, 3–12 y 100–107, da $v\in C^2(I)$, $v''$ acotada entre positivas en $K'$ y $g''=-1/v''$ en las coordenadas duales. Estas afirmaciones se toman como insumos. El módulo logarítmico y la tasa de (IB) no intervienen directamente una vez disponible $C^2$.
3. **Colas.** `avances/prueba_objetivo.md`, 1187–1194, (PresionFinal), y F, 81–88, implican para cada extremo fijo $j$ y $S$ grande
   $$
   \mathbb E\exp\{(W_S^j(r)-Sv(r))/S^{1/3}\}\le e^{C_{K'}},
   \quad W_S^j(r)=\max_i\{H_{0,S}(i,j)+r(j-i)\}.
   $$
   En efecto se prolonga el óptimo de la losa final con una losa independiente y se itera, sin prefactor en $S$. F, 168–205, da (Pu) con $M\ge1$ fijo grande y $b=\epsilon S^{-1/3}$, $M\epsilon^3\le1$. El margen de las velocidades se mantiene positivo usando una ampliación adicional si hace falta. La cota (ParPu) cuesta $O(S^{1/3})$ a desplazamientos $cS+O(S^{2/3})$. F, 667–693, da (EspP) a $p=3$, de donde cada suma espacial centrada de longitud $n$ tiene norma $q$ a lo sumo $C_q\sqrt n$. Todos los órdenes finitos son admisibles. El coeficiente exacto de las presiones (`coeficiente.md`, 38–53) coincide algebraicamente con $\sigma^3/12$ en O, 9. Ese cálculo de presión no es insumo de la identificación.
4. **Compacidad.** G, 2650–2682, 2686, 2713–2750, y `consecuencias.md` del directorio superior, 34–41. Con $B=T^{1/3}$ y $R=T^{2/3}$ se requieren ajuste de las interpolaciones en los compactos de $s<t$, momentos arbitrarios de sus supremos, aproximación uniforme en probabilidad de los crudos y acceso simultáneo, composición simultánea en el límite e independencia de losas de interiores disjuntos. (EscL) tiene $B^3/T=1$. La hipótesis extra de la línea 2682 para descartar un límite determinista queda fuera. La estacionariedad temporal en el marco móvil se obtiene trasladando a la vez las filas en $\lfloor cTh\rfloor$ para traslación $h$ y los relojes en $Th$. El error es de a lo sumo una fila en cada extremo, absorbible por ajuste y aproximación. Igual argumento para la traslación espacial.
5. **Criterio.** `paisaje/identificacion.md`, 7–37, 41–59, 137–139, y `paisaje/interfaces.md`, 7–20. Verifico las hipótesis del candidato. Para la conclusión de O, 114, tomo como insumos separados el resto del criterio, la comprobación de la referencia y la caracterización externa. Uso sólo la formulación de (Copias) de `paisaje/referencia.md`, 44–51.

El resultado bajo (CU) cubre $c\in v'(I)$, uniformemente sobre compactos interiores de esas direcciones, porque $(v')^{-1}$ es continua. Para extender a todo $(0,1)$ basta obtener las hipótesis en todas las pendientes y la sobreyectividad. Si $I=\mathbb R$ y (CU) vale allí, $v'$ creciente tiene límites 0 y 1 en los extremos por $0<v'<1$ y $v(r)\ge1+r^+$. Cualquier otro límite violaría esa cota al integrar. También basta cubrir todos los minimizadores interiores de la dualidad por intervalos admisibles. Esta reducción no prueba (CU).

## 2. Las unidades, las duraciones y la parábola de II.31

O, 3–33. Escribo $r=\rho_T$, $c=v'(r)$, $\sigma^3=v''(r)\chi(r)^2/2$, $\tau=2\sigma^2/\chi(r)$. Entonces $\chi\tau/\sigma^2=2$ y $\tau^2=2\sigma v''$. Los factores y sus inversos están acotados. Las traslaciones, la composición y la independencia se conservan al multiplicar la altura por $1/\sigma$ y las coordenadas espaciales por $\tau$. Se puede extraer $r\to r_0$. Para cada $t>0$ fijo el núcleo $t^{-1/3}A(t^{2/3}x,0;t^{2/3}y,t)$ es límite de la losa unitaria de duración física $S=Tt$, incluso con los pisos exactos. A nivel de valores crudos la igualdad es literal y la aproximación de ambas interpolaciones basta. Sólo se toma $S\to\infty$ después de fijar $t$. Las estimaciones para **toda** ley límite unitaria tienen constantes comunes, por lo que se aplican a cada $t$ sin exigir autosimilitud ni un supremo aleatorio en $t$.

O, 35–52. Sea $P$ cualquier límite unitario. Escribo $B=S^{1/3}$, $R=B^2$, $m=b-a$, $z=y_0-x_0$, $x=a+x_0$, $y=b+y_0$ en el cuadrado de lado uno. Para $a,b$ fijos,
$$
 j-i=cS+\tau R(m+z)+O(1),\qquad
 d=(v')^{-1}(c+\tau m/B)-r=\frac{\tau m}{Bv''(r)}+o(B^{-1}).
$$
El denominador sigue usando $\sigma(r)$. Al recuperar el centro original se agrega
$$
 \frac{\tfrac12 S v''(r)d^2-\tau R(m+z)d+o(B)+O(|d|)}{\sigma B}
 =-m^2-2mz+o(1).
$$
Sumar $(x-y)^2$ deja $z^2+o(1)$. Tras restar $l=\lfloor\tau Ra\rfloor$ a ambas filas, las coordenadas espaciales en unidades de G, con pendiente $r+d$, son exactamente $\tau x_0+e/R,\tau y_0+e/R$ antes de los pisos, $e=\tau Ra-l$. Pertenecen a una caja independiente de $a,b$. Se puede extraer conjuntamente el campo original y el trasladado en la nueva pendiente. Los momentos uniformes de las interpolaciones **en la caja nueva** pasan al límite. El error entre crudo e interpolado se usa únicamente en probabilidad. Se obtiene (Par) para $P$ a todo orden con constante independiente de $a,b$. Hacer crecer $m$ ya durante el límite exigiría un control diferente.

## 3. (Est) con nivel global y recorte de la entrada

O, 54–95. Sea $|u|\le1$ determinista, $r'=r-2u\sigma/(\tau B)$ y $x_i=i/(\tau R)$. En la entrada
$$
 F_S(x_i)=U_S(x_i)+2ux_i,\qquad U_S(x_i)=\frac{h_i(0)+r'i}{\sigma B}.
$$
Con $n=\lfloor\tau R\rfloor$, $U_S(x)=(\sqrt n/(\sigma B))B_n^{r'}(\tau Rx/n)$ por interpolación lineal. (IB) y continuidad de $\chi$ dan el browniano bilateral anclado $\beta$ de varianza 2 por unidad, independiente de $P$. Para preservar la independencia al interpolar, uso la malla diádica de G, 2715, en **tiempos normalizados 0 y 1**, ambos vértices. También se puede comprobar primero independencia en evaluaciones crudas y pasar por aproximación. No hay que suponer independencia de un interpolante arbitrario que haya usado el pasado.

Fijo una lista finita de destinos $j=\lfloor cS+\tau Ry\rfloor$, $|y|\le A$. Para el centro original de O, 69–72, y cada $i$ uso $\lambda=-a\,\mathrm{sgn}(i)/B$ (cualquiera de los signos en cero), con $a$ grande fijo. La corrección
$$
 \frac{S[v(r+\lambda)-v(r)]-\lambda(j-i)}{\sigma B}
 \le C_{K,A,a}-\frac{a\tau}{\sigma}|x_i|
$$
es $\le C_{K,A,a}-6|x_i|$. El premio con el otro centro lo domina $W_S^j(r+\lambda)-Sv(r+\lambda)$, dividido por $\sigma B$. Las partes positivas de esos dos máximos tienen colas exponenciales uniformes por §1. El supremo para $V_S$ usa $H=-\infty$ si el par es inaccesible.

Detallo la suma de errores. Para $q>2$ la norma del máximo de las sumas centradas hasta $N$ es $\le C_q\sqrt N$. En una malla hasta la potencia de dos inmediata, los bloques del nivel $j$ dan a lo sumo $C_q\sqrt{2N}\,2^{-j(1/2-1/q)}$ en norma del máximo, y una suma parcial usa a lo sumo uno por nivel. Se hace en ambos lados. Para $L\ge1$,
$$
 \mathbb P\{\exists |x_i|>L:\ |U_S(x_i)|>|x_i|\}
 \le C_q\sum_{j\ge0}(2^jL)^{-q/2}.
$$
Por tanto fuera del radio $L$ el máximo queda por debajo de $-L$ salvo $O_p(L^{-p})$ para todo $p$, donde el subíndice denota un orden fijo del error determinista. También $\sup_i(|U_S(x_i)|-|x_i|)$ tiene todos los momentos uniformes, por la misma suma fuera de $L$ y la cota maximal dentro.

Para la otra cola de $V_S$ y su integrabilidad, `varianza.md`, 118–122 y 205–216, da (Transporte) en $i=\lfloor Sv'(r')\rfloor$ con ancla exacta cero. La diferencia de sitio final es $O_{K,A}(R)$ y (EspP) se aplica en el instante final. La parte determinista es $[S(v(r')-v(r))-(r'-r)j]/(\sigma B)=O_{K,A}(1)$. Esto basta. **Otra prueba sin invocar (Transporte)** usa la cota anterior para el supremo de la entrada y los dos máximos libres para la parte positiva. Para la negativa se prueba $i=0$ con (Pu) en acceso, y en fallo, de probabilidad exponencial, se toma $i=j$ con premio vertical no negativo y momentos a lo sumo polinómicos por (EspP). Hölder absorbe el fallo.

Con recorte fijo se pasa al máximo por convergencia conjunta, acceso compacto y densidad de la malla. Al crecer el radio se quita el recorte también en el límite por (Par) y (Global), líneas 41–54 de identificación. La cota de momentos permite pasar las medias. Los incrementos a tiempo final reanclados en $j_0=\lfloor cS\rfloor$ tienen la ley de los de la entrada en desplazamientos $(j-j_0)/(\tau R)=y+O(R^{-1})$. Por (IB) y continuidad se obtiene la ley de incrementos de $\beta+2u\,\mathrm{id}$. Por compensación,
$$
 \mathbb E V_S(0)
 =\frac{S[v(r')-v(r)-c(r'-r)]+(cS-j_0)(r'-r)}{\sigma B}
 =\frac{2\sigma v''(r)}{\tau^2}u^2+o(1)=u^2+o(1).
$$
El valor inicial en cero es cero. Así queda la media de la corriente, que no se deduce de la sola ley de incrementos. No se afirma independencia entre valor final e incrementos.

## 4. (Tubos), cola de salida y simultaneidad

O, 97–110. El lema de `anticoncentracion.md`, 28–35, se aplica a **cada uno** de los pares extremos en su propia característica. Para $i_\pm=\lfloor\tau R(y\pm D/4)\rfloor$, $j=\lfloor cS+\tau Ry\rfloor$, la velocidad $(j-i_\pm)/S$ difiere de $c$ en $\mp \tau D/(4B)+O(S^{-1})$. Con $D$ fijo primero, las pendientes duales entran en $K'$. Tras traslación, el origen es cero y el destino está a distancia cero de la característica. Se puede fijar una vez para siempre el ancho de la ventana de extremos del lema. El radio adimensional $A=D\tau/3$ satisface $1\ll A\le k_0 B$ para $D$ grande y después $S$ grande. La recta difiere del centro del tubo conservado a lo sumo $D\tau R/4+1$. La suma con el radio deja margen. Usar el lema sin cambiar de dirección permitiría constantes dependientes de $D$ y no justificaría el resultado.

**Verificación independiente del caso necesario de (Tubo).** Sea $\Gamma$ una cota superior de $v''$ en la ampliación elegida. Tras la traslación escribo $c_*=v'(r_*)$, $j_*=c_*S\in\mathbb Z$. Por (Pu), el premio centrado óptimo es $\ge-eA^2B$ salvo $O_q(A^{-q})$ y fallo de acceso exponencial. Si un camino sale del tubo, en algún tiempo racional $w$ su posición es $i=c_*w+\epsilon AR+O(1)$ con $\epsilon=\pm1$, por saltos unitarios y movimiento continuo del centro. Para el tramo final usar $\lambda=-\epsilon\theta A/B$. La corrección determinista vale a lo sumo
$$
 \tfrac12\Gamma S\lambda^2-\theta A^2B+O(|\lambda|)\le-4eA^2B
$$
con $\theta>0$ suficientemente pequeña y luego $e>0$ pequeño. El premio final con la pendiente nueva lo domina el libre centrado a destino $j_*$. Si éste es $\le2eA^2B$ y el tramo inicial centrado es $< eA^2B$, la suma es $<-eA^2B$. Basta controlar las dos excepciones.

* Sobre un conjunto finito de tiempos se examina hacia atrás el primer exceso del libre centrado. Se prolonga desde el origen ganador hacia $-S$, con desplazamiento característico a la pendiente nueva redondeado. La duración está entre $S$ y $2S$, el tramo ya descubierto queda fuera y (Pu) da costo $\le C B$ con probabilidad condicional $\ge1/2$. El libre centrado de duración $2S$ a destino $j_*$ domina la suma.
* Hacia adelante se detiene en el primer tiempo de la lista con exceso del tramo inicial hacia alguna de las filas de cruce. Se elige una testigo medible entonces y se prolonga hasta la fila fija $\lfloor 2Sc_*\rfloor+\epsilon\lceil AR\rceil$ en tiempo $2S$. El error de desplazamiento es acotado y se aplica la misma probabilidad condicional. El libre a destino fijo en pendiente $r_*$ domina la suma.

En ambos casos la cota de §1 para el libre en $2S$ da $C e^{-kA^2}$, independiente de la lista. Los dos signos se tratan por separado. Las paradas sólo usan información de su lado del corte. Se agotan los racionales y se obtiene la cola requerida para cualquier óptimo. No interviene la anticoncentración vertical.

**Segunda vía sólo con la compacidad cuantitativa.** Para la conclusión basta un límite superior a $D$ fijo. Trasladar y cambiar la característica como antes. En unidades de G, a pendiente $r_*$, prolongar una óptima de $(0,0)$ a $(0,1)$ con puentes óptimos desde $(0,-1)$ y hasta $(0,2)$. Si sale de $|z|\le A$, cruza en un $u\in[0,1]$ con $A-1\le |z|\le A+1$. La suma de los tres premios centrados está acotada por
$$
 \sup_{0\le u\le1,\ A-1\le |z|\le A+1}
 \big\{\mathcal L_S(0,-1;z,u)+\mathcal L_S(z,u;0,2)\big\}.
$$
En los puentes y los tramos se usa acceso y centrado aditivo. Para $A$ fijo todo esto vive en compactos internos y se pasa la desigualdad cerrada por Portmanteau a cualquier límite, con aproximación de los crudos. En el límite la suma de los tres valores centrales tiene momentos uniformes. Por G, 2725–2748, cada uno de los dos términos del supremo es $\le-kA^2$ salvo $C_p A^{-p}$ a todo orden. En efecto, para cada una de las pocas bandas enteras se suman las $O(A^2)$ celdas con probabilidad de excepción $C_q A^{-2q}$, con $2q>p+2$. Esto da la probabilidad requerida de salida. Si $A=D\tau/3$ varía con $S$ se puede usar en su lugar $D\inf_K\tau/3$. Esta vía sólo requiere el control cuantitativo en la prueba de (ColL), sin la ley del paisaje identificado.

**Copias y simultaneidad.** Para cada destino se conserva la restricción determinista de los Poisson al tubo y se remuestrea el complemento con una fuente privada. Los tubos de grupos separados por $>2D$ no comparten marcas. La independencia conjunta se sigue de la independencia de restricciones disjuntas y fuentes privadas. No se condiciona en la permanencia de los óptimos. Para un destino se unen sólo los cuatro fallos anteriores, dos extremos en dos ambientes.

Si hay acceso desde el origen menor hasta $j$, hay acceso desde cada origen intermedio hasta $j$, esperando a la trayectoria en la fila correspondiente. A las dos óptimas extremas se agrega una óptima de un origen intermedio. Al ordenar las tres posiciones después de cada marca en la fila $i$ sólo algunas entradas de valor $i-1$ pueden pasar a $i$. La lista ordenada es admisible y el total cobrado es la multiplicidad posterior de $i$. Los extremos prescritos se conservan y ningún premio individual puede crecer por optimalidad inicial. Como la suma se conserva, todos los premios quedan iguales. Aunque los caminos extremos se crucen, la mediana queda entre **sus dos posiciones originales** en cada tiempo. Por convexidad de cada sección del tubo, se obtiene simultáneamente para todos los orígenes intermedios una óptima restringida. Los dos problemas restringidos dependen sólo de las mismas marcas, incluidas las de llegada.

Se extraen conjuntamente el núcleo original y las copias para la lista finita. Para no introducir dependencia por interpolación fuera de la losa sirven los nodos 0 y 1 de la malla normalizada o el argumento por evaluaciones crudas. La independencia por subfamilias pasa a la ley límite. Por destino, para cada $\eta>0$ la probabilidad de que la diferencia suprema de las secciones interpoladas en $|x-y|\le D/4$ exceda $\eta$ tiene límite superior $\le C_pD^{-p}$. Portmanteau aplicado a ese abierto y luego $\eta\downarrow0$ dan (Copias). El error es **por destino**. Ni se afirma una probabilidad de éxito conjunto independiente de la longitud de la lista ni se necesita consistencia entre listas distintas.

Se añade el browniano independiente del acoplamiento entero. Tomo como $\xi_y$ la copia completa y como $\widehat X(y)$ la corriente calculada con incrementos $\beta(x)-\beta(y)$ en $|x-y|\le D/4$, truncada a $\pm D$. Por (Par) y (Global), $-z^2+2|z|+Z(1+|z|)^{3/4}$ domina los competidores a distancia $|z|$ y en el centro hay cota inferior $-Z$ con todos los momentos. Esto da (Recorte) para toda deriva determinista 2-Lipschitz, uniformemente en el destino por traslación. A radio $D/4$ ese recorte usa truncamiento **menor**. Hay que excluir también $|X(y)|\ge D/4$ para deducir igualdad con el truncamiento elegido. O, 110, lo hace. Para $D$ acotado basta $\widehat X=0$ y agrandar las constantes. Queda exactamente la hipótesis de interfaces, 15–20.

## 5. Centro de la semilla, errores de acceso y uniformidad

O, 112–114, y C, 3–32. Aplicado el criterio y verificada aparte la referencia, cada límite coincide con el paisaje dirigido. Si la distancia de leyes no tendiera a cero uniformemente en $K$ en una métrica de convergencia débil de $C_{\rm loc}$, una sucesión determinista testigo admitiría una extracción con la misma identificación, contradicción. Ésta es uniformidad de leyes. No se deduce una aproximación acoplada simultánea en todas las pendientes ni se cubren pendientes escogidas usando los relojes.

El enunciado en $C_{\rm loc}$ es para **interpolaciones**. Los crudos de $H^+$ tienen distancia uniforme local a ellas tendiente a cero en probabilidad. Para los de $H$ vale la misma aproximación tomando la distancia infinita ante fallo en el compacto, pues tal fallo tiene probabilidad tendiente a cero. De hecho en una caja compacta de tiempos con $t-s\ge d>0$ los desplazamientos divididos por el tiempo físico pertenecen a un compacto de $(0,1)$ eventualmente, aun acortando a tiempos físicos enteros por dentro. Cada par entero falla con probabilidad $\le Ce^{-k_dT}$ por el cono de Poisson. Se unen $O(T^4)$ elecciones y se extiende verticalmente. Los valores con $-\infty$ no son variables reales para tomar momentos sin condicionar.

Para $n=\lfloor cT+\tau T^{2/3}y\rfloor$ sea $\epsilon=n/T-c$. La corrección al pasar del centro tangente al exacto es
$$
 \frac{T[v(r)-r(n/T)-g(n/T)]}{\sigma T^{1/3}}
 =\frac{T^{2/3}\epsilon^2}{2\sigma v''(r)}+o(1)=y^2+o(1),
$$
uniforme en $K$ y $y$ acotado. Compensa exactamente la parábola de la sección de destino variable. Para $c=(k-1)/T$ y $r=(v')^{-1}(c)$ se toma $y=0$. El piso arroja $k-1$ y el centro es literalmente $Tg((k-1)/T)$. Para $c$ fijo, $n=\lfloor cT\rfloor$, cambiar $Tg(n/T)$ por $Tg(c)$ cuesta $O_K(1)$. La marginal y su continuidad se verifican en §7. De la convergencia para cada sucesión de direcciones y la continuidad se sigue uniformidad también en el umbral, por una malla finita de cuantiles y monotonicidad.

**Refutación de una ampliación tentadora.** Si sólo $n/T\to c$, no cabe congelar el centro en $Tg(c)$. Con $n=\lfloor cT+T^\alpha\rfloor$, $2/3<\alpha<1$, la diferencia en unidades $T^{1/3}$ diverge por el término lineal si $r\ne0$ y por el cuadrático si $r=0$. Las direcciones exactas siguen estando en una misma ampliación compacta.

(Pu) controla el déficit en el centro exacto. El libre a la pendiente dual controla el exceso en acceso. En el fallo, $H^+=0$ y el costo normalizado es $O(T^{2/3})$ con probabilidad exponencialmente pequeña. Quedan acotados todos los momentos absolutos fijos. Hölder a orden mayor da integrabilidad uniforme para productos de listas finitas. Se obtienen las dos expansiones de C, 28–29, con restos uniformes por la misma extracción. Condicionar en el acceso de una lista fija cambia las leyes en variación total por una cantidad a lo sumo del orden del fallo y conserva esos límites de momentos.

## 6. Consecuencias adicionales de II.32

### Perfiles y leyes a un punto

C, 34–76. El dato continuo reescalado puede ser una lista finita con convergencia conjunta en $C_{\rm loc}$, independiente del futuro y con envolvente superior $C|x_i|+Z_T$ de constantes aleatorias ajustadas. Si la lista se construye con el pasado original, no se presume independencia respecto de ese pasado. Para el campo futuro la independencia exacta de la lista vale a nivel de evaluaciones crudas. Se puede usar también una malla con frontera 0. Los datos de soporte finito se maximizan sobre su propia lista con $H=-\infty$ sin acceso.

La versión de (Trayecto) en `coronas.md`, 3–15, es suficiente para (Libre). Permite un subintervalo arbitrario de duración $Tt$ en una losa de tamaño $DT$, con extremo final a distancia $O_{A,D,a,K}(T^{2/3})$ de la característica modificada y sin cota sobre el origen. Se suprime la penalización y se usa el cálculo de §3 con $a\tau/\sigma\ge C+1$.

**Prueba alternativa de (Libre) sin (Trayecto).** Para $r_*=r\pm aT^{-1/3}$ y $c_*=v'(r_*)$ controlo el supremo de
$$
 W_w^j(r_*)-wv(r_*),\qquad
 0\le w\le DT,\quad |j-c_*w|\le M T^{2/3}
$$
para $M$ fijo grande. En una lista finita de tiempos paro en el primer exceso de $zT^{1/3}$ y elijo una fila testigo. Prolongo hasta $J=\lfloor c_*(D+1)T\rfloor$ en $(D+1)T$. La duración restante es al menos $T$, el desplazamiento es característico salvo $O_M(T^{2/3})$ y (Pu), (ParPu) y acceso garantizan costo $\le C_{M,D}T^{1/3}$ con probabilidad condicional $\ge1/2$. El libre a $J$ domina la suma. §1 da probabilidad de exceso $\le C_{M,D}e^{-k_D z}$. Se agotan tiempos racionales y el final $DT$ con $M$ ampliado en uno, usando continuidad por derecha a fila fija. La unión de ambos signos y la corrección del centro dan (Libre) con todos los momentos.

La comparación con el origen cero en compactos de $t>0$ recorta los orígenes bajo (Lineal). Para el límite se extrae conjuntamente $Z_T$, se pasa la envolvente en racionales y se usa continuidad. DOV 10.6 o 10.7 (§7) hace despreciable el exterior aun con supremo sobre el compacto de destinos y tiempos. En el compacto recortado basta continuidad de la maximización y densidad de las mallas. Para la entrada afín, la cota superior es (Libre) y la inferior puntual usa (Pu) desde cero y el vertical en fallo. Para el equilibrio se aplica §3, con escalas físicas $S=Tt$ y destino ajustado por $t^{-2/3}$. La prueba maximal del mismo apartado da (Lineal) con todos los momentos. Así se justifican los momentos de listas en ambos ejemplos. No se infieren momentos para toda entrada sujeta sólo a ajuste de $Z_T$.

### Origen, variograma y covarianza

C, 78–103. El máximo de $\beta(x)+\mathcal L(x,0;0,1)$ existe por la parábola. Dados dos compactos intervalares disjuntos con hueco positivo, al fijar la sección y los incrementos interiores la diferencia de máximos contiene el incremento independiente del hueco con coeficiente de módulo uno. El ancla se cancela incluso si el hueco atraviesa cero. Una colección numerable separa cualquier par de máximos distintos. Esto da unicidad. La simetría y la ley de la sección se verifican en §7. La cota de §3, aplicada al premio de un origen ganador, domina su distancia reescalada por una variable con momentos uniformes. Por recorte y unicidad se obtiene convergencia de cualquier selección medible, con momentos. A $(t,y)$ fijo el límite del origen es $y+t^{2/3}\mathcal Z$ en ley por traslación y escala.

En `corrientes.md`, 28–34 y 76–85, (OrigenVar) tiene el rango necesario. Con $n=\lceil(Tt)^{2/3}\rceil$ y $j$ como en C, 88, se tiene $j/n\to\tau y/t^{2/3}$ tras extraer parámetros y $O_0\Rightarrow \tau\mathcal Z$. Al multiplicar por $n/(\sigma^2 T^{2/3})$ queda $2\mathbb E|y+t^{2/3}\mathcal Z|$. No hace falta tomar (OrigenVar) como hipótesis adicional.

**Deducción autónoma del variograma.** A duración uno pongo $Y_a=(P\beta)(a)$, $X_a=Y_a-\beta(a)$ y $Z_a$ el punto máximo. Entonces $Z_a\overset d=a+\mathcal Z$. Sea $k_b(x)=\operatorname{Cov}(\beta(b),\beta(x))=|b|+|x|-|b-x|$. Inclinar por $\exp(\theta\beta(b)-\theta^2|b|)$ desplaza $\beta$ por $\theta k_b$, como se verifica en cada lista de puntos. Derivar la media de $X_a$ en cero da
$$
 \operatorname{Cov}(\beta(b),X_a)=\mathbb E k_b(Z_a)-k_b(a).
$$
En la ley inclinada basta Hölder y la integrabilidad gaussiana local. En la función trasladada se usa unicidad, localización por la parábola y $|k_b|\le2|b|$ para dominar los cocientes. Al crecer $a>0$, (Tubos) con $D=a/4$ y (Recorte) permiten reemplazar $X_a,X_0$ en $L^2$ con error $o(1)$ por variables independientes. Por ello $\operatorname{Cov}(X_a,X_0)\to0$. Por (Est),
$$
 0=\operatorname{Var}(Y_a-Y_0)-2a
 =2\operatorname{Var}X_0-2\operatorname{Cov}(X_a,X_0)
 +2\mathbb E\big[|a+\mathcal Z|+|a-\mathcal Z|-2a-2|\mathcal Z|\big].
$$
El corchete converge en $L^1$ a $-2|\mathcal Z|$. Resulta $\operatorname{Var}X_0=2\mathbb E|\mathcal Z|$. Aplicando la covarianza gaussiana con $a=b=y$ se obtiene $\operatorname{Var}Y_y=2\mathbb E|y+\mathcal Z|$ y el cambio de escala da C, 90–93. Esta prueba sólo usa propiedades de la losa límite y luego la escala de la referencia identificada.

Al restar la altura en $(s,x)$, la entrada reanclada es browniana e independiente de la losa futura. Basta esto para la varianza de la diferencia, sin independencia de la altura restada. Polarización da C, 98–103, incluso para $t=s$ por los incrementos y $s=0$ por el dato inicial. Los momentos conjuntos ya controlados justifican el límite de covarianzas de OSBD.

### Caminos

C, 105–125. Si se toma (Trayecto) tal como está enunciado, el premio total centrado inferior ajustado da una cota ajustada de la oscilación total. En cada intervalo, los dos complementos tienen premios superiores ajustados uniformes por el término positivo y el control de posiciones. La penalización del intervalo devuelve el módulo $(v-u+1/T)^{1/3}$ con factor ajustado. La suma exacta de centros en particiones y la pérdida $o_{\mathbb P}(1)$ en unidades reescaladas dan las igualdades de geodésica. La unicidad que se precisa es para cada pareja determinista de la lista.

**Vía alternativa por compactos, sin (Trayecto).** Completar los saltos de cada gráfico por segmentos verticales de tamaño $1/(\tau T^{2/3})$ y verlos como compactos conexos en $[s,t]\times[-\infty,+\infty]$ con métrica compactificada. Se extrae conjuntamente en Hausdorff con el paisaje interpolado, la pérdida normalizada y los errores de aproximación en una sucesión numerable de cajas interiores. Se puede realizar la convergencia casi segura de esa extracción en el producto de espacios polacos, truncando errores a uno. Los gráficos límite aún son conexos y se proyectan sobre todo el intervalo. Para cualquier lista de puntos **finitos** del gráfico límite en tiempos estrictamente ordenados interiores, la suma de premios óptimos de la partición con los extremos originales es el óptimo total. En efecto se aproximan por puntos de los gráficos, se quitan los segmentos verticales a costo espacial $o(1)$ y se aplica la desigualdad de la partición discreta en cajas fijas, con error acotado por la pérdida más el error de interpolación. Tales desigualdades se transportan al acoplamiento usando el módulo espacial del interpolante sobre cajas ampliadas para absorber el salto vertical.

Un punto finito $(s,z)$ del gráfico límite en el tiempo inicial debe ser $(s,x)$. Para verlo se prolonga la partición por detrás desde $(s-\delta,x)$ a $(s,x)$ con el puente óptimo, para $\delta>0$ fijo. Al aproximar $(s,z)$ y pasar al límite se obtiene
$$
 \mathcal L(x,s-\delta;x,s)+\mathcal L(x,s;y,t)
 \le \mathcal L(x,s-\delta;z,s)+\mathcal L(z,s;y,t).
$$
Si $z\ne x$, tomando $\delta\downarrow0$ racional la parábola contradice la desigualdad por DOV 10.6. Se procede igual al final. Para tiempos interiores la igualdad de partición con un punto y DOV 10.7 acotan todos los puntos finitos por un radio aleatorio uniforme. En efecto los dos restos parabólicos son $O(1+\log^2(2+|z|))$ uniformemente en el tiempo intermedio y la penalización es al menos cuadrática al crecer $|z|$. Al haber extremos finitos y conexidad, no caben puntos infinitos. Para dos puntos con $u<v$ la igualdad de partición y la cota de los restos en ese compacto dan $|z_v-z_u|^2\le C(v-u)$. Cada fibra tiene un único punto, pues se pueden comparar dos de sus puntos con una misma sucesión de tiempos vecinos. El gráfico es el de una función continua y la convergencia de gráficos implica convergencia uniforme, también para una interpolación de malla tendiente a cero. Las particiones prueban que es la geodésica. La argumentación funciona para listas finitas, con la misma realización del paisaje y sin suponer unicidad simultánea para extremos aleatorios.

## 7. Comprobaciones externas de II.32

Leí las versiones arXiv que devolvieron los enlaces de los originales el 14 de diciembre de 2026. Se verificaron enunciados, normalizaciones y aplicabilidad. Las demostraciones externas completas quedan como resultados citados.

* [Matetski, Quastel y Remenik, v3 del 11-10-2020](https://arxiv.org/pdf/1701.00018v3#page=26), p. 26, (4.14) y (4.15), dan la sección desde la cuña y el perfil plano $2^{1/3}\mathcal A_1(2^{-2/3}y)$. El teorema 4.5(v), p. 23, da reflexión y el ejemplo 4.17, pp. 27–28, menciona ambas secciones. Para evitar depender de la argumentación de simetría de la hoja completa en ese ejemplo uso la inversión de DOV, que es de campos, y luego reflexión de la sección desde la cuña. El uso de MQR para el paisaje presupone la representación variacional concedida al criterio.
* [Dauvergne, Ortmann y Virág, v7 del 12-10-2022](https://arxiv.org/pdf/1812.00309v7#page=15), definición 1.2(ii), p. 3, teorema 2.3, p. 15, y definición 10.1(I), pp. 53–54, dan GUE con la parábola retirada. La primera curva de DOV lleva incorporada la parábola y no es la Airy$_1$ de la entrada plana. [Lema 10.2, pp. 54–55](https://arxiv.org/pdf/1812.00309v7#page=54), ítems 1, 2, 3 y 5, da estacionariedades, inversión con cambio de signo espacial y escala. [Proposición 10.6, p. 58, y corolario 10.7, p. 59](https://arxiv.org/pdf/1812.00309v7#page=58) controlan el resto parabólico incluso a tiempos variables. En cajas de tamaño $l$ la excepción con umbral $l^{1/4}$ para la constante es $\le C l^{12}e^{-k l^{3/8}}$, sumable, y queda el factor logarítmico de la proposición. [Definición por particiones y teorema 12.1, pp. 63–64](https://arxiv.org/pdf/1812.00309v7#page=63), también teorema 1.7, p. 8, dan unicidad para cada par fijo. Para evitar la fórmula de parametrización impresa en 1.7 basta 12.1.
* [Tracy y Widom, v2 del 25-11-2000](https://arxiv.org/pdf/solv-int/9901004v2#page=7), (24), p. 7, da continuidad de la distribución GUE.
* [Quastel y Remenik, v3 del 06-09-2012](https://arxiv.org/pdf/1111.2565v3#page=2), (1.1), p. 2, da el factor $4^{1/3}$ en la función de distribución GOE del supremo sobre toda la recta. La identidad citada es la de la introducción, aunque el título del artículo trate la semirrecta.
* [Chhita, Ferrari y Spohn, v3 del 07-04-2017](https://arxiv.org/pdf/1611.06690v3#page=6), corolario 2.3, (2.9), p. 6, identifica Baik–Rains para $\sqrt2 B$ más Airy$_2$ menos parábola, con independencia de los procesos, explicitada también en p. 2 y en la prueba del teorema 2.2. No se aplica su teorema de TASEP a OSBD.

## 8. Versiones locales

Rutas respecto de la raíz, modificación en America/Santiago y SHA-256 de los originales leídos.

~~~text
avances/objetivo_2/paisaje/osbd.md 2026-12-13 19:39:59 92861a41734da09948beb118d640d1a336ac294f84bd6d05f0b85a6458c01789
avances/objetivo_2/paisaje/consecuencias.md 2026-12-13 21:14:46 75e925175f94d20005dd43ad8160bb9174692acdfb6a5b15545bde225f2922f3
avances/objetivo_2/paisaje/interfaces.md 2026-12-13 21:08:04 a061de3661ad33578c871cb2520bf16d143ff3d8ce042e70414cd0dba9313df0
avances/objetivo_2/paisaje/identificacion.md 2026-12-13 21:14:46 f3d9238ae5c7adb11bbbb6c574fbed48878ef47993f5ae6e11e91717e2b3e129
avances/objetivo_2/paisaje/referencia.md 2026-12-13 19:39:59 7ac03f4db94275374229991c7f0622f8cef9f1f98caa95d51de2a929352a324e
avances/objetivo_2/varianza.md 2026-12-13 16:41:47 58c822c68ea19fe469ca784dbf17554ddb04b48bc911ccc5740b5b271f16bead
avances/objetivo_2/browniano.md 2026-12-13 21:10:03 3cb7f390c5d9f2dedd17420553a305a978d9fe22592f8773484789ccb7497aa0
avances/objetivo_2/curvatura.md 2026-12-13 21:08:04 a3ad1e510175ad815cac2f95692ded1a0c87db4b33b9cf3826af0232aee40e6a
avances/objetivo_2/anticoncentracion.md 2026-12-13 21:08:04 58f2933b423c6d1c17bf0eeb16e83f94405b75bcd56a36d20a6903e904711ba6
avances/objetivo_2/coronas.md 2026-12-13 18:20:18 02375be77a99a038a9b26691e664e4e3d8ee8c1970316acfe8ab010435e0d1e3
avances/objetivo_2/corrientes.md 2026-12-13 19:15:19 134383742cee1f5e960a2661840a750ed114d522f56204cbfb087affcdd9e6e0
avances/objetivo_2/consecuencias.md 2026-12-13 16:45:56 e446e9b6bb401f6b9555982e3757732d98c35f52c349a19e4e38155991ef64da
avances/objetivo_2/coeficiente.md 2026-12-13 19:03:44 3903108a253703b4ca21a4501f26f4431192377c2934869818e2c95e3718b222
avances/prueba_objetivo.md 2026-12-13 16:11:21 7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991
notas/A/OSBD_integrabilidad_bulk.md 2026-12-12 18:36:08 0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197
notas/F/OSBD_Bernstein_apertura.md 2026-12-12 18:36:08 f9f0033dcfd40ca4e2480600b81e59afe80a9ef5c6e2cd7884f4a2cb77160ecb
notas/G/OSBD_RepQ_mejora_polinomica.md 2026-12-12 18:36:08 4c3522746b7ad563c730bf0e3bb303b169d20a1a81d6444fb2e99cd5bd708079
~~~
