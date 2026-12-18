# Revisión adversarial independiente de [392] · Tres correcciones hasta orden 23/10

**15 de diciembre de 2026. Dictamen favorable.** Cotejé [392, §§1–5](392_tres_correcciones_hasta_orden_23_sobre_10.md) `46c01dac929dad189421df6290f409e22f753ab6b0d01bcc6c80d6463d7e45e3` y [balance_392.py](balance_392.py) `867b2f2854cc6747c4c76905c3535ca12f48c3737caaac689ebbe2b06bc912dc`. No encuentro una brecha que requiera modificar la prueba. Obtengo (2) con pérdidas arbitrarias y, tras sumar el árbol, (1) y el rango estricto de §5. Tomé [391, (1)] como lema auditado por separado. La versión usada coincide con la que recibió [dictamen favorable](revision_391.md).

La estimación intermedia controla el módulo de la media de una interacción en la ley ordinaria de una raíz determinista de filas independientes de Poisson de tasa uno. Las exigencias, los recortes en filas y los pasos se fijan antes de leer los relojes. Los selectores sí son aleatorios. La uniformidad de la cota para $T$ es en los intervalos **deterministas** de [265, (1)]. La demostración no suma módulos de las interacciones aleatorias de los grupos separados.

## 1. Raíz, hojas y esquina

Con $M=\lceil\ell^{120}\rceil$, duración $M\ell$, cabe el bloque de $R_*$ filas en cualquier intervalo $U$ de $\lceil\ell^{60}\rceil$ con márgenes $\ge M/5$. Esos márgenes se conservan en todos los descendientes. Se tiene $H_0\mid R_{\rm alto}\mid R_*$ por la elección diádica y $R_{\rm alto}\asymp\ell^{12/5}$ cumple [340, (3)], por ejemplo con $c_2=1$. Esta calibración trabaja en la misma raíz y permite medias distintas en cada bloque. Por [370, (4)] y [265, §2], las potencias por fila, en orden de calibración, error interior de hojas y parejas faltantes, son
$$
 -1-\tfrac12-\tfrac{12}{15}
 =-\tfrac52+\tfrac23\cdot\tfrac3{10}
 =-2-\tfrac3{10}=-\tfrac{23}{10}.
$$
En efecto, de las $R_*$ parejas que daría un término medio por fila faltan $R_*/H_0$, contando también la última. La cota para completarlas en la media usa la acotación de $j(\ell)$ de [160]. Las diferencias de convenio en inviabilidad cuestan una potencia arbitraria por [265, §§1–2] y el número polinómico de problemas. Para las identidades se pueden anular conjuntamente todos los costos en inviabilidad.

En cada padre $H\ge 2H_0>\ell^{3/10}$ se tiene $y=3x/5-7/25\le x$ y $1+y\ge3/10$. Luego $1\le l\le H/16$ para $\ell$ grande. Al enumerar la izquierda en orden creciente y la derecha en orden decreciente, la doble diferencia [117, (2)] da exactamente los tres pares separados de [129, (3)] con signos $+,+,-$ y la esquina con signo $+$. Para $i<j$ en la esquina, lo previamente exigido queda en dos intervalos exteriores deterministas. Hay a lo sumo $h$ parejas de distancia $h$ y $h\le 2l$. Por ello [370, (1)] para $H\le\ell$ cobra una sola vecina y $O(\ell^{-5/2+\epsilon}l^{5/3})$ por el resto. Las mismas exigencias permiten [252, (2)] hasta $H=\ell^{199/100}$ y [344, (2)] después.

El precio largo dividido por $P_H=\ell^{x-13/10}$ tiene exponente $5y/3-x+7/15=0$. En las cuatro zonas, los supremos de los exponentes relativos de los precios cortos son
$$
 0,\qquad -349/500,\qquad -7/1500,\qquad -11/750.
$$
Usé los extremos izquierdos, con $-2+2/1000+10\rho/3+13/10-x$ en las dos zonas de [344]. Los márgenes de altura $2+2\rho/3-1/1000-(1+x)$ en los extremos derechos son $17/3000$ y $1/600$. En efecto hay $O((r\ell^\gamma)^2)$ pares cortos y cada uno cuesta $r^{4/3}\ell^{-2}$ antes de pérdidas. Así aparece $10\rho/3$. Los techos de los radios cuestan factores acotados.

## 2. Geometría de las restas y de las mallas

La aplicación de [374, (2)] usa su identidad de telescopado. Los márgenes probabilísticos en la zona ampliada se deben verificar de nuevo. Para $-7/25\le x\le9/20$ se tiene
$$
  1+y\ge69/125,\qquad Y_*-y\ge1/200,\qquad Y_*\le x-1/200,\quad Y_*\le-1/200 .
$$
Así la progresión empieza, tiene $O(\log\ell)$ pasos y su último término está entre $\ell^{1+Y_*}/32$ y $\ell^{1+Y_*}/16$. La suma de longitudes retiradas es menor que el doble de ese término y es $o(H)$ uniformemente. Antes del paso $j$ se han retirado $R_j-l$ filas. El hueco es $R_j$ o $R_j+l$ y su centro redondeado da tanto los dos márgenes $\lfloor R_j/4\rfloor$ como $f-\max A_j\le2R_j$. Se mantiene la frontera de cada diferencia. La interacción final permite el margen de un cuarto del último término con una nueva frontera. En las dos interacciones de una resta por etapas y en la final quedan tamaños en $[H/4,H]$. No hace falta coordinar las mallas de dos pasos diferentes. En la regla alta $x\ge79/100$, $y\ge97/500$ y $x-y-3/20\ge223/500$. Por ello $R\ge\ell$, $R=o(H)$ y también cabe el margen final.

Para los pasos llamo $\sigma=1/2+(1+Y)/3$ y $s=1/2+(1+x)/3$ a los exponentes de $s_m,s_H$. Antes de pérdidas y redondeos, al comprobar los vértices del §5 de este dictamen obtuve
$$
 \min\Delta=\min a_d=0,\quad \min(D-1/2)=1/10,\quad
 \min(D-p)=11/36,\quad \max z=-1/90 .
$$
El mínimo de $3(1+Y)-(1+x)$ para $x\le0$ es $3/5$. Por tanto $m^3/H\ge\ell^{1/2}$ para $\ell$ grande aun con prefactores, suficiente para [339, §2] y [348, §5]. Sirve $m\ge\ell^{1/4}$ en todas las aplicaciones. En la zona de dos mallas hasta $x=9/20$ el margen de $\min(D,\sigma-a_e)$ sobre $\max(1/2,2p)$ es al menos $19/400$ y $1/5-Y\ge41/200$. En el tramo directo siguiente las tres diferencias son
$$
 D-2p=\tfrac34(4/5-x),\quad
 \sigma-a_e-2p=\tfrac45(4/5-x),\quad
 1/5-Y=\tfrac35(4/5-x).
$$
En este tramo $D,\sigma-a_e>1/2$ con margen fijo. El retiro de la banda final de ancho $\delta_0$ es necesario para obtener los márgenes estrictos con esas elecciones de pasos. De aquí salen las hipótesis de [152, §1], [336, §1] y [391, §1] en (3), en las dos orientaciones. Se tiene $H\le\ell^{2-1/5}$ y $m\le\ell^{6/5}$. Para las alturas menores que (3) sólo se necesita $d$.

Para $x\le0$ rigen los cargos nulos. En la raíz de la nota, redondear según [126, §4] también da cero pues las longitudes son $\le H/2$ y $\kappa<1$ por [114]. Para $0<x\le4/5-\delta_0$ rige [138, §1], con pérdida menor que $\xi$. En la resta se redondea $|A^-|v_2(\ell)$ para las dos izquierdas. La diferencia de ese cargo con el propio cuesta $O(1)$ por $R_j\le\ell$. Esto preserva [126, (2)] y la cota inferior tras la banda en ambas orientaciones. En altura mayor se redondea cada longitud por $v(\ell)$ y se aplica [340, §4] con [248], o [373] para la resta. Aquí $B=o(s_M)$ y la inversión ve el tope de entrada $2b$. Exigir $B\ll d$ también en este último rango invalidaría la comprobación. Las referencias empleadas eliminan esa exigencia y el techo de $m$ de [152]. Los cargos de altura grande usan las cotas previas de $v$ en [340, §1], por lo que no hay circularidad con el desarrollo de [392].

## 3. La extensión de [389] y el soporte

En las restas con $0<x\le2/5$ se tiene $1+y\ge18/25$ y $H\le\ell^{7/5}$, con margen para $m,R_j\ge\ell^{3/5}$ en [389]. Para $2/5<x\le9/20$ se tiene $1+y\ge24/25$, $H\le\ell^{29/20}$ y se aplica [379, (1)] con holgura sobre $\ell^{18/25}$. En esa zona $x+2y\ge8/25$, por lo que basta acotar el soporte por uno. La razón de amplitudes $b_0/b$ tiene orden $\ell^{-p}$ incluso cuando $x>0$ tiende a cero.

Verifiqué la extensión de [389] para $\ell^{7/10}\le H\le\ell$, $\ell^{1/2}\le m\le\min(R,H/4)$ conservando las demás condiciones. Cubre todas las etapas no positivas, incluidos los prefactores cerca de $x=-1/5$.

* El precio simultáneo [138, (1)] en el prefijo a cada extremo del corredor es $\le\ell^{9/20}$ para $C_f-C^\pm$, con pérdidas menores y $q_H\le1$. A partir de $h=\ell^{1/30}$ el cociente por $s_h$ es $\le\ell^{-11/180}$. Por [08, (2)] subsiste [389, (3)] hasta $C'H$. Para extremos seleccionados se completa la cadena en la raíz de $M-p_0$ filas, $p_0=\max J-f+m\asymp H$, a déficit $\le K s_H$ por [152, §2] y [367, §2]. Esa última cota se usa al listar las entradas. En estas verificaciones $K$ admite polilogaritmos.
* Sea $l_-=\max A^-$. Para $i-l_->\ell^{1/20}$, el radio $\lfloor\min(i-l_-,f-i)/20\rfloor$ es $\ge\ell^{1/30}$ y la banda de nueve radios está en el sufijo libre canónico. Para $i-l_-\le\ell^{1/20}$ el radio $\lfloor R/40\rfloor$ cabe porque $f-i\ge R+m-\ell^{1/20}$. Por la cota de duración, imponer todas las visitas dentro de esa banda entre sus propios cortes cuesta $\le\ell^{1/10}$ por [138, (1)]. Una pérdida libre local mayor contradiría la optimalidad con $A^-$. Así se cubren los requisitos que pueda cortar la banda. En el tramo retirado completo, de longitud $R\le\ell$, el mismo argumento da $C^--C^+\le\ell^\xi$ con pérdida previa menor.
* En la comparación con la copia de [367, §3], [113, (1)] mantiene el costo $\le Ks_r$ tanto en los cortes originales como en los del nuevo óptimo, por las duraciones comparables y los redondeos simultáneos. [119, (3)] admite $w_H\ell^\zeta$ pues cabe en la raíz reducida y el cociente del presupuesto por su raíz cuadrada es $\le K\ell^{-\zeta/2}$. La lista recortada a $CK\ell^{2\zeta}(H/r)^{2/3}$ pares sólo lee la caja nueva. Retiradas las regularidades, [08, (6)] en la primera banda y [341, (2)] a déficit $\ell^{1/10}$ en la segunda se aplican a la banda original independiente. La distancia en filas entre la entrada y $f$ está entre $m$ y $C'R$. Por [389, (3)] un par sólo justifica nodos en $O(K)$ ventanas de ancho $w_R$. Las distancias a potencia $-2/3$ suman $O(R^{1/3})$ y la segunda prueba paga a lo sumo el factor adicional $C\ell^{1/20+4/10}/R\le C\ell^{-1/20}$. Resulta $\mathbb E N_R\lesssim_\alpha\ell^\alpha q_H(R/H)^{1/3}$, sin unir sobre los nodos de la malla.
* Para la suma simple $U$ de [368, §3], la igualdad de los cargos y los pesos de [125] dan cancelación donde no hay cambio de perfil. En cada partición las restricciones de [156, §2] dejan $O_n(1)$ segmentos por ventana $w_R$. [346, (6)] a longitud $R\ge m$ bajo [338, §1] y el error cuadrático de [338, (3)] cuestan por ventana
$$
 C_\alpha\ell^\alpha\big[F(R/H)^{1/3}+T_d^2(R/H)^{2/3}\big],
 \qquad F=(b_0/b)T_d(d/s_m).
$$
Aquí $w_R/d^2\ge1$. Se usa la regla completa en el corredor, constante en brecha grande e invariante en las fibras buenas según [124, §5]. El control simultáneo de segmentos precede a la selección. Con la estimación a longitud $H$ y la cuenta anterior se mantienen [389, (4)–(5)]. Para los demás términos rigen las detecciones de [136, §3], los márgenes de [348, §5] y la sustitución de duración del apartado siguiente.

Para precisar cómo conviven las mejoras, recorto $U$ al tope global $C_\alpha\ell^\alpha(F+T_d^2)$, sin imponer la regularidad ni $N_R$ en el test. Cada test de nivel $\operatorname{sgn}(U)\mathbf1_{\{|U|>t\}}$ lee sólo hasta $f$ y desde $\max J+m+1$ por la retirada de $p_0$ filas. Su probabilidad de soporte $P_t$ es $\le C_\alpha\ell^\alpha q_H$ en las etapas negativas por [389, (2)]. Al integrar [372, (3)], el primer término usa $\int P_t\,dt=\mathbb E|U|$ para el recorte. El segundo permite $Z_H(P_t)\le C_\alpha\ell^\alpha Z_H(q_H)$ en todo el intervalo de integración. Se recuperan así
$$
 q_H H^{-2/3}(F P_R^*+T_d^2 Q_H),\qquad
 (q_H/s_H)\big(F Z_H(q_H)+O(T_d^2)\big)
$$
a pérdidas arbitrarias, pues $Z_H(q_H)\le4$ para $H\le\ell$. La retirada del recorte cuesta una potencia arbitraria por momentos. La primera cantidad usa $P_R^*=\min(1,q_H(R/H)^{2/3})$ de [389, (5)], una ganancia de primera media que sería injustificado atribuir a $P_t$. Al multiplicarla por $b_0/b$ resulta el cambio (6) porque $x+2(Y-x)/3=(x+2Y)/3$. Para la segunda basta el factor de soporte hasta $x=-1/10$. En las alturas $x\le-1/2$ no hay restas y se aplica directamente [390, §2] con [348, §5]. Con $H\gg\ell^{1/4}$, [372] usa $3x/4,-1/2-2x/3,-1/6+x/3,x$. En cambio la alternativa de [390] usa $1/4+3x/4,-1/6+x/3,x$. En ambos quedan los dos costos de pasar de individuales a grupo.

## 4. Duración, residuo y malla

En [156, (3)–(6)] se puede centrar por la media real y retirar las constantes. Como $2\Psi_0=D_J-e_J$ en la regularidad, la suma principal se descompone en el residuo de [155, (1)] y $+\kappa_{\sqrt\ell}p'(\ell)(V_J-\mathbb E V_J)$, con $p(\lambda)=(1+\sqrt\lambda)^{-2}$. El factor dos se cancela con el de [126, (4)]. El truncamiento de $V_J-\ell|J|$ a $K_0 w_H$ sólo cambia la media de los productos por fallos arbitrarios. Se tiene
$$
 |\kappa_{\sqrt\ell}p'(\ell)|w_H\lesssim \ell^{-2}s_H^2
       =q_H H^{-1/3}.
$$
Para el primer orden en (3), [391, (1)] se aplica al $S_1$ original de [156], por signo en una resta, tal como [350, §3] aplica [349]. No se altera el desempate de último cruce en tiempo físico. La selección con margen ampliado para el residuo se hace **después de separar los productos en esperanza**. Por [156, (7)], la duración desde orden dos cuesta $W_H\sum_{r=2}^{64}T_d^{r-1}\le63 W_H T_d$. Esto da (5) con $Q_H$ sólo ante $(d/s_m)^4$ dentro de las llaves, sin factor de amplitud de la resta ni mejora indebida de $T'_e$ en la segunda parte del corchete. Fuera de (3) se usa directamente $W_H$.

Para los pares sin resta la mejora de [346, (6)] afecta a la suma simple seleccionada y truncada. Con [156, (2)] en órdenes superiores, $T_d^r\le T_d^2$ para $r\ge2$. El residuo usa [348, (7)] a altura pequeña, [155, (1)] a la intermedia y [340, §3] a la alta. El precio de malla incluye nodo malo, vecino y resto de orden 64 por separado. En las restas de las etapas, [389, (1)] y [379, (1)] conservan el factor $b_0/b$ en los tres. En la resta alta se usa [373, (1)] en lugar de estimar los dos sumandos por separado. Como $R\asymp\ell^{1+y+3/20}$, $b_0/b\asymp\ell^{-(x-y-3/20)/2}$. Su precio de residuo lleva esa razón y $T_d$ en vez de $T_d(d/s_m+T_d)$. La duración se paga completa.

## 5. Comprobación racional del programa y de la tabla

Ejecuté `python3 -B avances/balance_392.py` sin fallos. Aparte calculé en memoria con fracciones desde los productos de §§3–4, sin importar el programa. A cada monomio le asigné el exponente de $\ell$, sumando al multiplicar y restando al dividir. Para $h=1+x$ y $\pi=h-23/10$, los exponentes básicos fueron
$$
 [s_H]=s,\quad [s_m]=\sigma,\quad [b]=p,\quad [P_H]=\pi,\quad
 z=p+s-2D,\quad z_e=s-2(\sigma-a_e).
$$
En particular $2p+2u-\sigma-\pi=\Delta$. Con $a=a_d$ y $g=g_*$, las listas siguientes ya descuentan $\pi$. La suma de un escalar y una lista se lee componente a componente.

* Las tres potencias de malla son $\Delta-g+(-4a,p-D,64z)$.
* El término simple con $H^{-2/3}$ tiene potencia $z-a+x-\pi-2h/3$ más $u$ en uso directo y más $-p+\min(0,(x+2Y)/3)$ en etapas. Con $1/s_H$ queda $z-a+x-\pi-s$ más cada potencia de soporte cuando se usa. Para el término cuadrático queda $2z+x-\pi+(u-2h/3,-s)$. La resta alta sustituye estas potencias de residuo por $z+x-\pi-g+(-2h/3,-s)$.
* Para la duración directa obtuve $w=x+u-h/3+p-s-\pi$. En la zona recíproca queda $w+z$ y, con $A=x-h/3-\pi$, los nueve precios
$$
 \begin{aligned}
 &A+p-\sigma+(u-4a,-4a_e,z-a,2z,z_e-a_e,2z_e),\\
 &A+z_e+x+(-2h/3,-s),\qquad A+x-h/3-s .
 \end{aligned}
$$

Sustituí ambas reglas en los extremos de cada tramo y ambas elecciones de $a_e$ en cero. Para las etapas probé ambos extremos de $Y$ y el pliegue $Y=-x/2$ cuando cae en el intervalo. Incluí $x=1/100$, donde el pliegue toca $Y_*$, además de $14/55$, donde toca $y$. El primero no hace falta en el programa porque la pendiente en $Y$ de la potencia afectada es $-3/4$ o $-1/12$. Las restantes son no positivas por sustitución en las listas, incluidas las dos filas con $-4a$ de pendiente cero. Por tanto basta $y$ para los costos, y ambos extremos para los márgenes. Los exponentes efectivos $Y_j$ pueden exceder $Y_*$ en $O(1/\log\ell)$ por el piso de $l$. Todas estas fórmulas son Lipschitz por rama, con constantes uniformes, así que se absorbe en un factor acotado sin perder márgenes.

Comparé las 25 filas con la última columna leída del texto. En el orden allí usado, mis máximos sin pérdidas son los siguientes.

| Filas de la tabla | Máximos relativos |
|---|---|
| 1 a 3 | $0,\ 0,\ -1397/1800$ |
| 4 a 8 | $-3/50,\ -1/1200,\ -3/50,\ -11/2400,\ -17/80$ |
| 9 a 12 | $-13/200,\ 0,\ -1/10,\ 0$ |
| 13 a 16 | $-121/360,\ -17/72,\ 0,\ -1/10$ |
| 17 a 22 | $-1/30,\ -1/100,\ 0,\ 0,\ -27/400,\ -7/20$ |
| 23 a 25 | $-19/200,\ -1/10,\ -1/5$ |

En $x=4/5$ formal, para la malla recíproca directa se agotan las filas 1, 2, 10, 12, 19 y 20. La fila 15 corresponde a las ramas sin la segunda malla. Para prolongar la regla alta a $x=79/100$ los exponentes de $T_d$ son $-137/600$ en la alejada y $-193/900$ en la resta. Todos los precios salvo $w$ siguen no positivos. En la franja $4/5-\delta_0<x\le4/5$ se paga a lo sumo $w=(4/5-x)/6<\delta_0/6$.

El programa comprueba los máximos de las ramas y los signos de las esquinas. Las cotas exactas impresas se leen de su salida, pues sus aserciones sólo exigen los signos en varias filas. La verificación independiente anterior confirma también los valores. Elegidos $\delta_0,\theta,\xi$ en ese orden, con $\xi<1/100$, se preservan los márgenes y $z+\xi+2\theta<0$. Por ejemplo el incremento de potencia en el resto de malla es $66\xi+128\theta$, de grado fijo. Se puede hacer menor que cualquier pérdida prefijada y reservar espacio para las pérdidas auxiliares y la suma de etapas. El número de particiones de [156] sólo depende del orden fijo. Las uniones y excepciones siguen siendo polinómicas para los órdenes de fallo que se elijan antes de integrar.

## 6. Signos, centros y alcance

La relación $D_P=D_{A_1}+D_{A_2}-\delta(A_1,A_2)$ da costo de medias por fila $\le C_\alpha\ell^\alpha P_H/H$ por generación, pues hay $R_*/H$ padres. Con las pérdidas elegidas menores se absorben las etapas y las generaciones. La hoja da $\sum c_i-\sum Z_i$ y las medias de [265, §2] en la misma raíz dan
$$
 v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-23/10+\epsilon}).
$$
En [143, (1)] el individual aporta $+c_{\rm ind}$ a orden dos en la pérdida y [160, (1)] deja $-J_*$ de las vecinas. La positividad de $c_{\rm ind}-J_*$ consta en [161, §1] y [163, (1)]. En la forma $g$ se invierten los signos. Para recuperar $T$ de [265, (2)] se tiene $g-g_3=\ell^{-2}(j-J_*)-T$ más términos $O_\epsilon(\ell^{-5/2+\epsilon})$. La cota uniforme de $T$ es por tanto la de [392, (1)]. No se identifica aún el término total a orden cinco medios.

En altura, el cambio de centro normalizado es $O_\epsilon(k^{2/3}\ell^{-14/5+\epsilon})$. [63, (1)] en la hoja límite con puntas fijas en cero acota el costo en Kolmogórov de desplazar la ley de Tracy–Widom y [75, (1)] da los otros dos términos. Para el campo el error de pendiente proviene de [115, (2)] por separado, sin derivar el resto. En la carta de cortes físicos el centro se escribe
$$
 (j-i)g(\ell)+b_\ell\{T(t-s)-\ell(j-i)\}.
$$
Con los índices efectivos, el factor de $b_\ell$ es $O_{\mathcal C}(\ell K^{2/3})$ incluso con los errores permitidos en columnas. En las otras dos cartas se tienen las mismas cotas de órdenes para ambos coeficientes. Al dividir por una escala equivalente a $s_K$ salen los dos precios de §5. La consulta de [87, (1)] a escalas exactas en un compacto ampliado admite la transferencia de [375, §5]. En particular en tiempo físico $(i/K,(Ts+\delta-\ell i)/w_K)$ tiende uniformemente a $(s,-x)$ por $E_K=o(W)$ y $|\delta|\le D_K=o(s_K)$. En visitas las inclusiones se encierran por intervalos retraídos y ampliados. En perfiles el cambio horizontal usa $\widehat w/w_K\to1$. Así se conserva el mismo paisaje en las tres observaciones con la reflexión indicada.

Tomando $\epsilon$ suficientemente pequeño, el primer precio se anula para $\nu<(3/2)(14/5)=21/5$ y el segundo admite $\nu<6$. El grado $a/(1-a)$ queda estrictamente dentro del primero si $0<a<21/26$. La conclusión para los centros aproximados es uniforme en probabilidad sobre compactos, para sucesiones de parámetros deterministas. No se deducen en [392] ni el caso de igualdad ni una tasa del campo en dominios crecientes para esas libertades de escala.

## 7. Versiones de las entradas

Las huellas de cabecera son SHA-256 completas. Las siguientes son prefijos de 16 cifras de los textos cotejados.

* Árbol, esquina y centros en [56](56_forma_de_visitas.md) `86a13225ca7f4fb1`, [114](114_segundo_termino_de_la_forma_y_centrados.md) `6b4723de1a1b8ab8`, [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`, [143](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`, [160](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [161](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84`, [163](163_signo_estricto_de_la_interaccion_vecina.md) `8ba876194373670d`, [252](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1`, [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`, [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [344](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) `41b429163c066cef`, [370](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) `cf0dcf710ba14ce9`.
* Geometría y recortes en [08](08_geometria_minima.md) `e290b22afb1755c4`, [113](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [339](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`, [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`, [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135`.
* Perfiles, productos y pruebas exteriores en [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [151](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [155](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`, [372](372_el_soporte_en_el_costo_individual_de_visita.md) `0963c1ccd68ea2c2`.
* Duración y restas en [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`, [350](350_tres_correcciones_hasta_orden_227_sobre_102.md) `8d4c35545cb0d157`, [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`, [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`, [374](374_retirar_por_etapas_las_visitas_proximas_al_corte.md) `80959e04ce394865`, [379](379_retirada_con_cargo_directo_y_doble_malla.md) `f5f547d59f98df06`, [389](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85`, [390](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) `13287c3256d100cb`, [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`.
* Balance anterior y transferencia en [63](63_densidad_uniforme.md) `e0da2775f98d7d15`, [75](75_tasa_puntual.md) `4bee087ffeedde6f`, [87](87_tasa_del_campo_en_un_dominio_creciente.md) `05b957ece069efd0`, [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [209](209_campo_en_tiempos_fisicos.md) `a5a137f18955c4ec`, [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`, [375](375_tres_correcciones_hasta_orden_359_sobre_158.md) `78cb60f0ec2ad04e`, [380](380_tres_correcciones_hasta_orden_41_sobre_18.md) `0adaa42b9acc7300`.
