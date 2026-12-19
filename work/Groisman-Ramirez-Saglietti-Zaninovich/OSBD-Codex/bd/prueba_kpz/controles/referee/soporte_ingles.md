# Revisión ciega de las secciones 38–40 de BD_KPZ

15 de diciembre de 2026, Santiago de Chile. Revisé el manuscrito inglés indicado al pie. Tomé como insumos los enunciados previos y comprobé sus hipótesis al usarlos. Mi dictamen se refiere a estas tres secciones. La revisión de las demostraciones que producen los insumos queda fuera de este encargo.

**Dictamen.** No encontré una implicación matemática sin justificar en el tramo revisado. En particular, la segunda diferencia a escala fija se convierte en una cota puntual positiva mediante la proyección gaussiana recortada y una desigualdad de máximos. La cota de soporte alcanza simultáneamente a todas las rutas de déficit acotado para cada función determinista prescrita. Esa cota funciona ya en las unidades de la sección 18. La conversión a potencias de la duración usa luego la curvatura. La normalización de la sección 39 por sí sola deja abierta la identificación de la ley del límite.

## 1. Curvatura, sección 38

### Ley, signos y error uniforme

Fijé un compacto de precios y uno mayor aún interior. Por las secciones 3, 4 y 9 se dispone de $v'=c$, de $g'=-R$, de las biyecciones inversas crecientes y de la ley de equilibrio de precio $p=q+Hz$ en el intervalo mayor. Tomé el perfil independiente de los relojes futuros. Al multiplicar el máximo de la línea 43 por $B$, se cancelan $pi-qi$ y $Bzy_i$. Su esperanza es $T[v(p)-v(q)]-Hzm$. El signo de la corrección de redondeo en la fórmula para $Q_H$ es por tanto positivo. El mismo cálculo sin perfil con $q+sH$ da el signo opuesto en la línea 64. La identidad de esperanza a cada precio basta y no requiere un acoplamiento simultáneo de todos los perfiles.

Los tres precios auxiliares $q,q\pm4H$ están en el compacto mayor. Las ecuaciones de las líneas 167–172, 201–208 y 224–230 de la sección 14 dan los momentos requeridos a la misma escala $B$. Para $J$, en el anillo de radio $2^j$ la contribución al momento de orden $l$ se acota por $C_b 2^{j(l-b/2)}$ tomando el momento maximal de orden $b>2l$ de la sección 13. La misma estimación vale para el browniano. Así el valor completo y el radio de todos sus ganadores tienen momentos de cualquier orden fijo, también para deriva recortada. Al truncar, la oferta auxiliar en cero acota el error por $|M|+L$ en el evento excepcional. Hölder y los momentos de orden arbitrario dan cualquier potencia inversa de $L$.

La lista en la ventana es medible en la franja, finita por los conos y no vacía gracias a la oferta auxiliar. Condicionada la franja, sus recompensas son reales y el teorema de la sección 37 es uniforme en ellas. Con $L=n^\tau/2$, los sitios cumplen $|i|\le n^{1+\tau}/2$ incluso si $n$ no es entero. Usar $\lceil n\rceil$ en el teorema mantiene el costo $O(n^{-\tau/4})$ al dividir por $B$. El cambio de amplitud browniana cuesta $O(\sqrt L H^{d_0})=O(n^{-\tau})$ porque $\tau=d_0/3$ y $\chi$ está separada de cero. El redondeo cuesta $O(1/n)$. Esto prueba el error en valores $O(H^\eta)$ con $\eta=\tau/2$, uniforme en el compacto y en $|z|\le1$.

### De la segunda diferencia a la derivada puntual

El signo de la inclinación gaussiana de la línea 103 es correcto en ambas semirrectas. En los radios $L,2L$ se puede usar el mismo $W_{2L}$. La norma segunda del multiplicador derivado $j$ veces en cero es $\sqrt{j!}(4L/\gamma^2)^{j/2}$. Por Cauchy–Schwarz y el error de truncación, las diferencias de derivadas son sumables en radios diádicos. Esto proporciona en particular las cotas uniformes hasta orden cuatro que se usan después.

Una segunda diferencia macroscópica positiva no da por sí sola curvatura en el centro. Para el coeficiente recortado, la covarianza del numerador browniano con $N$ es $-\rho^2 d_L(y)$ incluso fuera del intervalo. El residuo y la franja son conjuntamente independientes de $N$. El máximo esperado residual es convexo y $L$-Lipschitz, y su segunda derivada como medida tiene masa a lo sumo $2L$. En la desigualdad de las líneas 164–169 se usa exactamente

$$
\frac{\varphi_\rho(z-s)^2}{\varphi_\rho(-s)}
=\frac{1}{\sqrt{2\pi}\rho}
 \exp\!\left(\frac{z^2-(s-2z)^2/2}{\rho^2}\right).
$$

La cota es uniforme para $|z|\le1$ una vez fijado $L$. Se elige $L$ por la segunda diferencia de $Q_H$ y la localización, después $H$ pequeño. Cauchy–Schwarz e integración con peso triangular dan $F_L''(0)\ge d_L'>0$.

Comprobé aparte el regreso a $f_H$. Si $i,j$ ganan en $D(z,0),D(0,z)$, para $z>0$ el menor de los dos sitios mejora o conserva ambas contribuciones de deriva al asignarlo a $D(z,z)$, y el otro conserva la suma de ofertas al colocarlo en $D(0,0)$. Para $z<0$ se elige el mayor. Al sumar los dos signos queda además una segunda diferencia no negativa de $D(0,\cdot)$. De ahí $f_H''(0)\ge F_L''(0)$ sin comparar errores de derivadas dependientes del radio. Es esencial que el radio quede fijo en este paso.

### Recuperación de la magnitud

Con $\lambda=h^{\eta/(4+\eta)}$ y $H=h/\lambda$ se tiene $H^\eta=\lambda^4$. Por convexidad, los dos cocientes laterales a distancia $\lambda^2$ acotan $Q_H'$. Sustituir los valores por los de $f_H$ cuesta $O(\lambda^2)$ en cada cociente y sustituir el cociente de $f_H$ por su derivada cuesta lo mismo. Por tanto

$$
 Q_H'(\lambda z)-Q_H'(0)=\lambda z f_H''(0)+O_D(\lambda^2),
 \qquad Q_H'(\lambda)-Q_H'(-\lambda)
 =2\lambda f_H''(0)+O(\lambda^2)=U(q,h)/U(q,H).
$$

La división es estable y da $Q_h'(z)=z/2+O_D(\lambda)$. La dualidad de la sección 1 da $G_h=Q_h^*$ con los signos impresos. Las derivadas en $\pm(2D+1)$ encierran todo $[-D,D]$, de modo que la maximización global se resuelve en ese intervalo de precios reescalados. La estricta monotonía local da unicidad. Integrar y usar el valor cero en el origen da las dos tangentes.

Para $1/2\le l\le1$ la expansión simétrica con cuarta derivada acotada y el error $O(\lambda^4)$ en valores dan un error $O(\lambda^2)$ en la línea 234. El factor común $H/U(q,H)$ se cancela al comparar logaritmos. La suma entre dos radios cualesquiera $h'\le h$ se acota por $C h^\alpha$ mediante mitades y un último cociente en $[1/2,1]$. La cota inferior a radio inicial fijo usa compacidad y convexidad estricta. Resulta un límite continuo uniforme $a$ separado de cero. El promedio $P_h$ cumple $P_h'=A_h$ exactamente y $P_h\to c$ uniformemente, de donde $c'=a$. Sólo después se usa $\|A_h'\|_\infty\le C/h$. Equilibrar $h^\alpha$ y $|p-q|/h$ da $\beta=\alpha/(1+\alpha)$ y la inversión da $g''(c(q))=-1/a(q)$.

## 2. Exponentes y constantes, sección 39

Integrando $v''$ se obtiene $U(r,h)=2ah+O(h^{1+\beta})$. La identidad $B_T^3/T=U(r,h_T)/h_T$ da primero comparabilidad y luego el error relativo $O(T^{-\beta/3})$ tanto para $B_T$ como para $R_T=B_T^2$. Los compactos de direcciones y de precios se corresponden por las biyecciones anteriores.

* Las secciones 15 y 17 se aplican al margen $A T^{2/3}$ con una constante ampliada fija. El sesgo de la línea concierne a la línea de edad cero. La media de equilibrio es exacta por el flujo. La cota inferior condicional integrada y la cota fuera de un conjunto de entradas de probabilidad pequeña son las dos afirmaciones distintas de la sección 17. Para tiempos acotados la comparación de copias independientes en el sitio cero da $e^{-T}(1-e^{-T})$.
* La ley de la semilla es ordinaria. El piso $H^+$ se aplica antes de la corrección lineal. El núcleo crudo y el observable con piso difieren sólo cuando falla el acceso, con probabilidad exponencialmente pequeña en el margen considerado. La convergencia de momentos corresponde al observable con piso. En cualquier subsecuencia convergente, los órdenes superiores dan integrabilidad uniforme y la cota de varianza evita degeneración tras los dos centrados indicados.
* Para los orígenes se conserva la elección extrema consistente de la sección 21. El control de masa de un intervalo de longitud reescalada $w$ es $C(w+T^{-2/3})$ y pasa al límite en intervalos abiertos. La cota de edad se refiere a equilibrio. Para $n$ fijo la cola de orden $nT^{-2/3}$ da media infinita.
* En duración $dS$ con $d>0$ fijo, la parábola reescalada tiene coeficiente $-\ell^2/(2a\sigma d)$ y la varianza espacial por unidad de longitud es $\ell\chi/\sigma^2$. Imponer $-1/d$ y $2$ da $\sigma^3=a\chi^2/2$ y $\ell^3=2a^2\chi$. La positividad y las cotas locales de $a,\chi$ garantizan las comparaciones de unidades de las secciones 19 y 20.

Como precisión editorial menor, en las líneas 13–14 quitaría «with the same quadratic coefficients» o escribiría los dos coeficientes en cero. Son $a(0)/2$ y $-1/(2a(0))$ respectivamente. La fórmula precedente ya los distingue.

## 3. Soporte y transversalidad, sección 40

### Uniformidad de los conectores

Se fija el compacto, $A,\epsilon,d,H_*$ y un $0<\xi<\theta/8$. Elijo un umbral determinista $V_0$ usando la sección 21 con ancla en $i_0$ y la sección 18 con referencia $T$ en toda la franja. La desigualdad $|i-i_0|/R_T\le |x(i,0)|+A+1$ permite el cambio de ancla. El evento impuesto retiene únicamente las desigualdades superiores en los conectores y el control de la entrada. Es medible sin leer los relojes de las puertas. La franja completa sólo sirve para acotar la probabilidad de fallo. Así $V_0$ se elige antes que $k,\sigma$.

Para un conector entre los centros $f(j/k),f((j+1)/k)$ sean $t_0$ el comienzo físico y $u$ su duración. Se tiene $3T/(4k)\le u\le T/k$. Trasladar el origen espacial al entero $m$ más próximo a $b+ct_0+R_T f(j/k)$ permite trabajar con la sección 19 a tiempos $0,1$ y referencia $u$. Para todos los pares exigidos, incluidos extremos exteriores redondeados,

$$
 \frac{|i-m|+|i'-m-cu|}{R_u}
 \le C_A\left(\frac{R_T}{kR_u}+\frac{1}{R_u}\right)
 \le C_A'\left(k^{2\Theta-1}+\frac1{R_u}\right).
$$

Esto da un único compacto independiente de $k,\sigma$ porque $2\Theta<1$. La cota maximal con piso del campo crudo de la sección 19 y el acceso simultáneo acotan el fallo por conector por $C_p(B_u/B_T)^p+Ce^{-d' u}$. Se utiliza el supremo sobre todos los pares y se evita pagar por cada sitio. Sumando se obtiene $C'_p k^{1-p\theta}+Ck e^{-3d'T/(4k)}$. Se puede tomar $p\theta>1$, luego $k$ grande y $T$ grande a $k$ fijo. Es la misma estimación para cualquier elección posterior de los extremos dentro de las puertas.

### Exclusión de toda ruta que salga del tubo

Tomo $k>10$, con radio $1/k$ y eje $\bar c=c$. La sección 26 permite un único centro por puerta y un mismo nivel $H\ge H_0$ fijado antes de $\sigma$. La concatenación de piezas altas y conectores da $(k-1)(H-1/10)-k$ incluso con entrada libre al comenzar en $i_0$. Para cualquier otra ruta, la suma de los diámetros que pagan descuento cubre al menos

$$
 [Z_*-A-1-2(k-1)/k]^+.
$$

En efecto, se sigue la ruta desde un extremo de máximo valor absoluto hasta la llegada y se resta a lo sumo $2/k$ por puerta activa. Las dos caras de cada salto están incluidas. Los demás términos positivos fuera de las puertas activas son a lo sumo $C_k(1+Z_*)^{3/4}$. El descuento lineal tiene coeficiente separado de cero independientemente de $H,\sigma$. El supremo de la diferencia es finito. Con $k$ fijo se elige $H$ para superar por más de $d$ toda ruta con a lo sumo $k-2$ puertas activas y alcanzar $H_*$.

En una ruta de déficit a lo sumo $d$ quedan activas todas las puertas. Sustituir un conector por una conexión de recompensa al menos $-1$ obliga a que su aporte sea al menos $-1-d$. En el primer conector libre se incluye la entrada original en ese aporte y el reemplazo parte de $i_0$ con entrada cero. Es decisivo que la última posición de cada conector esté ahora en $[-A-1,A+1]$. La sección 18 desde esa posición y el crecimiento de la entrada en el primero dan

$$
 -1-d\le C+C D^{3/4}-\kappa\Delta^{-\theta}D
 \le C'-\tfrac12\kappa\Delta^{-\theta}D.
$$

Aquí $C,C',\kappa$ son independientes de $k,H,\sigma$. Como $\Delta\le3/k$ para $T$ grande, resulta $D\le C''(1+d)k^{-\theta}$. Por tanto $k$ se puede elegir inicialmente para la tolerancia prescrita, sumando la variación de $f$, el radio y el redondeo. Una vez fijado $H$ se toma $\sigma$ pequeño y finalmente $T$ grande. Los intervalos de tiempo son deterministas y disjuntos salvo sus bordes, casi seguramente sin marcas. La probabilidad conjunta es al menos $\tfrac12(p_\sigma/2)^{k-1}$. No se usa independencia espacial al regresar a un reloj.

La uniformidad significa una cota para cada $f$ determinista. El evento depende de $f$ y sirve a la vez para todas las rutas de déficit acotado y para la semilla, línea nueva y una entrada aleatoria independiente de la franja. En esta parte no intervienen la curvatura ni las constantes de la sección 39.

### Selección, varianza y soporte en el límite

Sobre acceso se prueba la oferta desde $i_0$ con la sección 15. En el fallo de acceso de la semilla se adopta el convenio del segmento redondeado. En el problema libre la oferta vertical desde $i_1$ cuesta a lo sumo un término de momentos polinomiales, absorbido por Cauchy–Schwarz en ese evento exponencialmente raro. El descuento desde la llegada y la absorción del crecimiento sublineal controlan el diámetro de todas las rutas admitidas. Para $s\in[\rho,1-\rho]$ los dos polígonos por $-1,1$ tienen constantes de Lipschitz uniformes. Las dos bolas de radio $1/4$ separan las posiciones al menos $3R_T/2$ en unidades físicas. Comparar copias independientes da la cota de varianza para toda selección medible.

El control de prefijo y sufijo deja un límite inferior en probabilidad simultáneo para cada subsegmento. La sección 18 da el módulo de la sección 20 con una constante ajustada en probabilidad. La interpolación altera la trayectoria en $O_{\mathbb P}(T^{-\theta})$. En inicio libre cambiar $i_0$ traslada por una constante todos los valores, preservando el conjunto de rutas admisibles. Para cualquier bola abierta se puede inscribir una bola cerrada de radio menor alrededor de un polígono, corregir los extremos por una perturbación afín que tiende a cero y aplicar la probabilidad uniforme en toda subsucesión. La desigualdad de conjunto cerrado da masa positiva en el límite. El paso a geodésicas de la sección 20 requiere déficit normalizado tendiendo a cero, distinción mantenida al final del texto.

## Huellas SHA-256

Rutas relativas a la carpeta de BD_KPZ. Incluyo el archivo principal y las secciones de las que consulté enunciados o convenciones, además de los tres textos arbitrados.

```text
7c370a0a92cb1669bbd8e830d84acaa3f15c62541a33d9530a0e0c4aa2281dae  BD_KPZ.tex
4f77fde512fa32f9753c7c04fbc610aab74d3a684105dada803d0d6fd58dfc75  sections/01_clocks.tex
92d90682b78a45c9a8d48252dc658dcb082864899d364210bad0791e7a66bc39  sections/03_stationarity.tex
7386d9f04ae86bc1f5fbe13281a64a5fc27ebb3978755aad4f26a9a61f2b34ed  sections/04_strips.tex
127c127c8b827351d942fea82e1d4889fb6e0ac67a2224f9643fd49e0e1d4755  sections/09_facets.tex
43c458478da665c67c6c013f71ea330beb325fc432612de5881e166b184dce4f  sections/13_spatial.tex
cf63b20ac53572a4e5a7cfdcc3fbba20f0d259a582d9ca0dd90915aa05294e10  sections/14_scales.tex
4dd46a2d4b6e22e6f25a3f0c48f419984613b38ad75bd12c83e3e4fc5bfea382  sections/15_seeds.tex
c4d5d5ac24876327c86ce30fab5590302541476f0fb207c5c6e7c61f7573abe1  sections/17_variance.tex
be8e81b82094e74198456af977f68d9a947631f1483b1a5c74f8807c7fafc6c2  sections/18_segments.tex
ef5d73d3029833c60fdf74ed32daad5051229d28b66b31df1798ce83a152563d  sections/19_compactness.tex
0d06196240c6969a64898304238ff9c09e36e50ef167527cd24dbd727b47e8fd  sections/20_geodesics.tex
beeebc3d55b716dde8da94e540d3e8e856993961e24a9354b6a4b9c22c37450e  sections/21_branches.tex
0032123cbd8aa79e72918cd262f7fa73d75c5ea0a2cd863c3b6f6ff072437a79  sections/25_rewards.tex
089d4b798cd8427e6d932c3a8762aa83895d4698c7828a746a847e16cc1b92ce  sections/26_gates.tex
39c56f81fe3422f06306059067e4a5365af56335bb9d114c2c771173192eb0ba  sections/36_compressibility.tex
d5564a179e57ab02b297312ee97720bee9abbd3fc2f827f88772e2602a2ba001  sections/37_brownian.tex
39a03791d753a9d6b59b107ec6d833cc56d890471f757eed9377ad64b52b1d19  sections/38_curvature.tex
4a1f554064c81d6a838840e0eeee33cb3fcc4bfb91ef8132dd6d2124875e2ef7  sections/39_exponents.tex
e86faa9863e12a1f4766c3e1bb53f0a5619b6ed5fb06b8bcdc70043e07374661  sections/40_transversal.tex
```
