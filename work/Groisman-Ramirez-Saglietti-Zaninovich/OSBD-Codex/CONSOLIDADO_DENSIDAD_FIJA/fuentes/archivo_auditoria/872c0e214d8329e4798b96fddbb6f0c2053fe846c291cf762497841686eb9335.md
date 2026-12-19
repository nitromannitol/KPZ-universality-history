# Del déficit a las masas de contacto. Lectura integral de 14–17

14 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión matemática independiente por el agente de lectura integral de aristas. Las referencias 15.69–74, por ejemplo, indican el archivo 15 y sus líneas contando desde uno, incluidos los blancos.

**Dictamen.** Verifico las implicaciones de los cuatro capítulos en las versiones de la tabla, concediendo los enunciados previos del §9 sólo en los dominios allí indicados. La cadena da (Aristas) y (Contacto) para dos épocas terminales deterministas arbitrarias, las cotas difusivas de todo orden fijo y las identidades y desigualdades contra las funciones de prueba de 17. No encontré un paso que exija (CU), equilibrio browniano, presión cúbica o resultados posteriores. Se obtiene el piso de varianza de 13 y una cota superior lineal. La existencia de un límite de la varianza por unidad queda fuera de esta lectura.

**Refutación adicional.** Si en 17.22–42 se hace uniforme la retirada en todas las separaciones al mandar el plazo al infinito, fallan los dos límites a la vez. Bastan dos filas y una misma función suave de su diferencia. También falla el agotamiento uniforme del pasado por horizontes finitos para ambas masas, aun contra la función uno. El §1 da fórmulas exactas para verlo. En 17 se envía el plazo al infinito a filas fijas. Las constantes de las identidades resultantes son comunes a todas las listas finitas. El §8 propone aparte una cota cuantitativa para diámetros móviles.

| Capítulo y versión | Líneas | Hora de modificación local del 14-XII-2026 | SHA-256 |
|---|---:|---:|---|
| [14 · N053](../prueba/14_testigos.md) | 3–107 | 19:27:32 | 32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31 |
| [15 · N058](../prueba/15_aristas.md) | 3–186 | 19:32:24 | 83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676 |
| [16 · N055](../prueba/16_difusivo.md) | 3–68 | 19:30:53 | 035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149 |
| [17 · N059](../prueba/17_contactos.md) | 3–133 | 20:30:07 | 054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6 |

El equilibrio es el de gradientes enteros $\eta_i=h_{i-1}-h_i$ construido con los relojes del pasado, con $f_i=1+\eta_i^+$, $j=v(r)$ y $c=v'(r)$. Fijo un compacto interior de pendientes con ampliaciones también interiores. Las constantes son uniformes en ese compacto, incluidas sucesiones deterministas. La ley ordinaria lee a tiempo determinista, con futuro independiente. La medida $\mu$ de 14 incluye la elección por el futuro y el corte en el déficit se impone por intersección. El fondo de la integral $d\lambda$ de 17 se lee antes de las dos inserciones. Los premios $H$ de las composiciones valen $-\infty$ si falta acceso. En la consulta de 05.3–10 se usa la afirmación que incluye el fallo de acceso, sin sustituir $H$ por $H^+$ en el empalme.

## 1. Un límite falso incluso para dos observaciones y un mismo test

Este apartado usa el cálculo a plazo finito de 09 y la identidad de masa de 17, verificados para este uso en los §§5–7. Ninguno de esos pasos necesita las conclusiones de aquí.

Póngase $n=b-a>0$, con ambas lecturas en cero, y sea $T>0$. Escribo $A_i=A_i^a$, $C_i=A_i^b$ para las respuestas terminales a una única inserción en $(i,-T)$. Denoto por $\mathcal B_n(T)$ e $\mathcal I_n(T)$ las integrales de $B_{ab}$ e $I_{ab}$ sobre $u<-T$ en la notación de 17. Por (Rutas) con test uno y por la resta de longitudes de 17.83–96,
$$
  j-\mathbb E\sum_i(C_i-A_i)^+
       =\int_{-T}^0 B_{ab}\,d\lambda .
$$
La integral total de $B_{ab}$ vale $j$. Dado el futuro de $-T$, cada una de las sumas de respuestas tiene esperanza $j$ por (Masa). Luego
$$
  \mathcal B_n(T)=\mathbb E\sum_i(C_i-A_i)^+
    =\mathbb E\sum_i(A_i-C_i)^+
    =\tfrac12\mathbb E\sum_i|C_i-A_i| .
   \tag{1}
$$
Con esta identidad se ve exactamente lo que puede costar el límite remoto. Tomemos en toda pareja
$$
     \phi(h)=\tfrac12\big[1+\cos(2\pi(h_a-h_b))\big].
$$
Es invariante por constantes reales, suave, entre cero y uno, de derivadas acotadas independientemente de $n$ y vale uno en las alturas ordinarias. En una capa común de longitud $\min(A_i,C_i)$ el argumento de la diferencia permanece entero. En la capa restante de cada respuesta positiva sin pareja, la diferencia recorre un número entero de períodos a velocidad uno. La media de la función en ese tramo es $1/2$. En consecuencia
$$
 K_{\mathcal P_a}(-T)=j-\tfrac12\mathcal B_n(T),\qquad
 K_{\mathcal P_{b\setminus a}}(-T)=\tfrac12\mathcal B_n(T).
 \tag{2}
$$

El soporte de $A$ está en las filas $\le a$. Si el alcance hacia atrás desde $b$ es menor que $n$, el de $C$ está en las filas $>a$. El éxito es medible por el futuro y la esperanza de $\sum_i C_i$ dada esa información es exactamente $j$. Por (1), (Mitad) y la ley del cono,
$$
 j\,\mathbb P(\operatorname{Pois}(T)<n)
 \le \mathcal B_n(T)\le j,\qquad
 \mathcal I_n(T)\ge\tfrac12\mathcal B_n(T).
 \tag{3}
$$
Por tanto, **para cada plazo finito** $\sup_n \mathcal B_n(T)=j$ y $\sup_n\mathcal I_n(T)\ge j/2$. Si $n=\lceil 2T\rceil$ y $T\to\infty$, ambas expresiones de (2) convergen a $j/2$. Las metas de (Retirada) son $j$ y cero. Falla la extensión aun manteniendo fijo el número de observaciones, la función y sus normas.

En sentido contrario, para cada $n$ fijo (Respuesta) da $\mathcal B_n(T)\le Cn(1+T)^{-1/4}$. El límite con ese orden de cuantificadores, probado más abajo para todos los tests de 17, basta para pasar a (Flujo) y (Unidad). Las cotas de (Aristas), (Contacto) y (Dos-pesos) se refieren al valor de las integrales y permiten plazos arbitrarios. No dan una aproximación uniforme por su restricción a una duración finita.

## 2. Consultar el pasado con un déficit elegido por el futuro

### 2.1. Retroceso y absorción, 14.7–64

Fijo $i,u$ y condiciono en la reunión de los relojes posteriores a $u$ y la historia hasta $u-L$. $J_i$ y $b_{i,k}$ quedan fijos. Las alturas entran por diferencias, que pertenecen al pasado en el corte correspondiente. La losa intermedia conserva sus relojes independientes. El evento $E$ puede usar también auxiliares independientes y se supone su cota condicional $\delta\le1$ en $J_i$. Defino $D^-$ con los mismos precios y el perfil de $u-L$.

Si $P$ es el máximo número de cobros hacia $i$ y $P\le a$, un origen está a distancia $m\le a$ hacia la izquierda. Con $Y=\max_{0\le q<a}|\eta_{i-q}(u-L)|$ se cumple
$$
 h_i(u)-h_i(u-L)
 \le a+\max_{0\le m\le a}\sum_{q=0}^{m-1}\eta_{i-q}(u-L)
 \le a(1+Y).
$$
El máximo de todos los puntajes con precios congelados es no decreciente. Así, en $D_i\le z$ y esa clase de cobros, $D^-\le z+a(1+Y)$. Esta condición es medible en la información condicionada. Para $a_0=\lceil16 L\rceil$ tomo la clase $P\le a_0$ y luego $a/2<P\le a$ con $a=2^m a_0$. El costo condicional de $E$ intersectado con la primera es a lo sumo $\delta$. En las otras, por (Palabras) y $a/2\ge16L$, es a lo sumo
$$
 \min\{\delta,(4\mathrm eL/a)^{a/2}\}\le C\sqrt\delta\,e^{-d a}.
$$
Esta cuenta permite correlación total de $E$ con el número de cobros.

Una vez extraído ese costo, el perfil de $u-L$ conjuntamente con el futuro posterior a $u$ tiene la misma ley que el de $u$ con ese futuro. Para volver a los supremos integrados de 14 conviene conservar los mismos índices $i,u$, listas y eventos. Con $\Phi(x)=\exp[(\log(2+x))^{2B}]$,
$$
 A\le A_*\le \frac{\mu(1)}{w(0)}\mathbb E_{\mu_r}\Phi(|\eta_0|)<\infty .
$$
Esto usa la selección de la fila sólo por el futuro y (Gradiente). Si $d_0=a(1+y)\le\sqrt z$, el incremento de $\log w$ es acotado, pues $\sqrt z\sup_{v\in[z,z+\sqrt z]}|(\log w)'(v)|$ es acotado. En el otro caso $2+z+d_0\le C(2+a)^2(2+y)^2$. Resulta 14.42–44. El aporte de $Y\le1$ cuesta $Aw(z+2a)$. Sobre $2^{k-1}<Y\le2^k$ alguna de las $a$ filas supera $2^{k-1}$. La suma de los aportes de esas clases es a lo sumo
$$
 C A_* w(z) a\, e^{C(\log(2+a))^B}
    \sum_{k\ge1}\exp(C k^B-d k^{2B}).
$$
El factor $a$ se absorbe en la exponencial. La suma sobre $a>a_0$ converge por el costo $e^{-da}$, con constante absoluta para $B$ y compacto fijos. Da (Consulta) con $A_*$.

Para $|\eta_k(u-\ell)|>x$ uso (Testigo) de 07.93–98 con umbral reducido en su constante aditiva. En cada bloque diádico de duraciones $R\asymp 2^m x$ hay un número acotado de pruebas, cada una de relojes de las últimas $\ell+R$ unidades. Sus filas se fijan dado el futuro. Después de (Consulta), aparte de $C A_*w(z)e^{C(\log(2+\ell))^B}$, queda
$$
 \sum_{m\ge0}\exp\left(C(1+\log x+m)^B-dx\,2^{2m/9}\right)
 \le C'e^{-d'x}.
$$
La absorción es uniforme en $m$ porque $(1+\log x)^B=o(x)$ y $(1+m)^B2^{-2m/9}$ está acotado. Para $x$ acotado basta $Aw(z)$. A $\ell=0$ integro este resultado contra $\Phi'$ a partir de $x_0$. El producto de la constante y $\int_{x_0}^\infty e^{-d'x}\Phi'(x)\,dx$ puede hacerse menor que $1/2$. Hasta $x_0$ pago $\Phi(x_0)A$ tras dividir por $w(z)$. Tomar supremos da $A_*\le2\Phi(x_0)A$ porque era finito. Se obtienen las dos conclusiones de 14.19–30 sin postular cola alguna bajo el sesgo.

**Prueba de la restricción a una integral.** En $0<u<1$ tomo como único índice activo $i=0$, con el evento común $J_0=\{N_0(2,2+\rho]=0\}$ y único precio $b_{0,0}=0$. Entonces $D_0=0$, $A=e^{-\rho}/w(0)$. Si se pretendiera condicionar el primer miembro de (Consulta) en el futuro después de uno conservando ese mismo $A$, con $E$ seguro, $L=1$, $z=0$, valdría uno en $J_0$ frente a $C_B e^{-\rho}$ a la derecha. La versión desintegrada con la misma constante de masa es falsa. En 14.107 se mantiene la integral.

### 2.2. Dos encajes y listas elegidas, 14.66–107

Para $1\le n\le C_1 s$ uso $\delta=s^{-4}$ y el mismo $T=\exp(C_0\log^2(C_0/\delta))$ en tres encajes. Las velocidades $c\pm3\delta$ caben en una ampliación, $n\le\delta T/10$ para $s$ grande. Por continuidad de $R$ y luego por 12.80–85 con logaritmos, $r_\pm=R(c\pm2\delta)$ cumplen $n|r_\pm-r|\le C s^{-1/3}$. Con $z_\pm=R(c\pm\delta)$ el encaje central da $Y_T^{z_-}\le Y\le Y_T^{z_+}$ fuera de los ensayos de (Local).

Para estimar la probabilidad ordinaria de las colas peligrosas de esas rectas, el encaje a $c+2\delta$ tiene como precio inferior $z_+$ y el de $c-2\delta$ tiene como superior $z_-$. Por tanto $S_n^{r_-}\le Y_T^{z_-}$ y $Y_T^{z_+}\le S_n^{r_+}$ salvo los dos fallos auxiliares. La unión de $Y_T^{z_-}<rn-\sqrt n(\log s)^{C_2}$ y $Y_T^{z_+}>rn+\sqrt n(\log s)^{C_2}$ tiene probabilidad $\le C e^{-(\log s)^{b_1}}$ por (Lista) y (Local), haciendo $C_2$ grande a $b_1$ fijo. Se consulta sólo ese evento de los relojes de la recta, que dura $T$, y los fallos del primer encaje. Las comparaciones con los otros equilibrios se usaron para estimar su probabilidad ordinaria. En ningún punto se condiciona una ley marginal de equilibrio en la búsqueda de la arista.

Con $T_m=T^{(3/2)^m}$ queda, tras separar el factor de antigüedad de 14.72, la pérdida
$$
 \exp(C(\log s)^{2B}-\tfrac12(\log s)^{b_1})
   + C\sum_{m\ge0}\exp(C(\log(2+T_{m+1}))^B-dT_m^{5/12}).
$$
La serie es $O(e^{-d'T^{5/12}})$ por $T_{m+1}=T_m^{3/2}$. Basta $b_1>b_0+2B+2$. Las inclusiones salvo nulo de 07 valen a cada elección determinista. Al fijar el futuro, las elecciones son deterministas frente al pasado independiente. Con medibilidad conjunta, Tonelli conserva los nulos al reintegrar.

Para las listas de 14.102–107 pongo $q=\log h$, $M=e^{q^C}$ y completo con consultas vacías. Se amplía el corte a $D_i\le M$. Para la consulta ordinaria de losa, la de rectas y la de índice $m$ bastan respectivamente los horizontes deterministas $2M$, $2M+T(M)$ y $2M+T_{m+1}(M)$. Así cada costo es una aplicación de (Consulta) con el mismo $A$. Se conservan dentro de la prueba los umbrales originales. Aun con $M^{O(1)}$ pruebas hay a lo sumo $O(q^{2BC})$ de pérdida logarítmica, incluido $w(M)$, frente a $d q^{b_1/C}$ en las primeras. Para una meta $e^{-q^b}$ se toma $b_1/C>\max(2BC,b)+1$. Para las otras basta sumar en $m$ el exponencial de
$$
 C'(3/2)^{(m+1)B}q^{2BC}
   -d\exp\big(d'(3/2)^m q^{2/C}\big).
$$
El término negativo domina uniformemente a partir de $q$ grande. La suma es menor que $e^{-q^b}$ para cada $b$ prefijado.

Para reconstruir 13.30–40 se incluyen $v=s$ real y todos los enteros de $[\sqrt s,s]$. La semilla en $m_v=\lfloor cv\rfloor$ está en el compacto de 05 tras trasladar las filas, y cuesta $O(1)$ de centrado. En las longitudes $\le3v$ los errores de perfil son $O(\sqrt v(\log s)^{C_2})=o(v^{2/3})$. Por optimalidad y la comparación con los dos precios $r\pm v^{-1/8}$, el desvío es a lo sumo $Cs^{19/24}+Cs e^{-d\sqrt{\log s}}=o(R_s)$ con $\kappa$ de 13 suficientemente pequeño. La monotonía de la fila cubre los intervalos entre cortes y los últimos $O(\sqrt s)$ de tiempo. En el corte inicial, para las longitudes $\le2R_s+2$, el error es $o(a_s)$ pues $\sqrt{R_s}=\sqrt s L_s^{-4}$. Las pruebas ordinarias de $V_y,W_y$ ya son de relojes. $V_y=js+O(a_s)>0$ permite usar un ganador real del restringido. Su comparación con el equilibrio y la inversa para cada óptimo de éste dan $|X_y+js-V_y|\le a_s$ y premio afín de esos óptimos a distancia $O(a_s)$ de $js$. La suma de errores cabe en $\sqrt s/L_s^2$. Se obtiene la transferencia sobre listas fijadas por el futuro con el costo integrado afirmado.

## 3. Dos destinos, dos modificaciones de Poisson y una lista de cobros

### 3.1. Geometría del nivel, 15.3–39

Traslademos la primera época a cero y usemos $-N\le u<0$. $P_k,Q_k$ se leen después de $u$ y $J_i$ exige acceso de $i$ a $F$ y de $i+1$ a $G$ con desigualdad estricta cruzada. En $J_i$ los precios de 15.8 son finitos en un soporte finito, con $b_{i,i},b_{i,i+1}\ge0$. El número de filas candidatas es a lo sumo el tamaño del cono de acceso a $F$. Su esperanza es a lo sumo $1+N$ más la separación temporal de los destinos. Basta su finitud para empezar. Ninguna cota final usa ese tamaño.

En cada corte se separan los orígenes por $Q\le P+l$ y $Q>P+l$. En el primer grupo, sobre una continuación óptima hacia $F$ se descompone $P$ con igualdad y $Q$ por una cota inferior con el mismo prefijo. Si cambiara de clase el punto intermedio, se violaría $Q\le P+l$ en el origen. En el segundo se usa la igualdad para $Q$ y la cota inferior para $P$. Las alturas intermedias pueden mejorar el puntaje, por lo cual los máximos $M_l^F,M_l^G$ son no decrecientes. Se consideran los estados anteriores y posteriores de cada marca.

Si $F$ es anterior en la fila $x$, cada alternativa para $G$ pasa a esa época por algún $y$. Para $y\le x$ y $k'<k$ con acceso a $x$, cuando $k$ tiene acceso a $y$ el cruce da acceso desde $k'$ y
$$
 H(k',y)-H(k',x)\ \ge\ H(k,y)-H(k,x).
$$
Por tanto la condición estricta favorable a la alternativa en $y$ recorta un segmento inicial entre los orígenes con acceso a $x$. Para $y\ge x$ recorta uno final. El acceso a $x$ forma un intervalo, y fuera de él todo origen viable es del segundo grupo. Queda un intervalo del primero. La prueba comprende tiempos iguales tomando el tramo posterior de longitud cero. Para $G$ anterior se permutan los destinos y se toma $-l-1$, por integralidad. Queda un intervalo del segundo grupo original. En ambos casos hay a lo sumo una transición adyacente del primero al segundo a nivel fijo, incluso si los accesos cruzados faltan. El argumento no exige que $Q-P$ sea monótona.

### 3.2. Primer cambio de tasa, 15.43–74

Tomo la jerarquía de 15.46–51 con $q=\log h$. Se tiene $\log P,\log Z=O(q^4)$, $\log L=O(q^{16})$, $\log S=O(q^{64})$ y $\log w(Z)=O(q^{400})$. Además $\log L_P\asymp q^2$, $\log L_L\asymp(\log Z)^2$ y $\log L_a\asymp(\log L)^2$. Cada costo de la forma $C_b A e^{-q^b}$ para todo $b$ fijo admite multiplicación por cualquier potencia fija de $S$ o de $w(Z)$ pidiendo primero un exponente mayor. Las pruebas de relojes confinadas a las últimas $S$ unidades tienen pérdida en el logaritmo de orden a lo sumo $q^{6400}$ por 14 con $B=100$. La libertad de exponentes en 13–14 es esencial aquí.

Sobre $D_i\le z$, salvo ese tipo de error, hay un óptimo a $(i,u)$ en su banda de duración $P$. Lo elijo en el ambiente original. Añado allí un Poisson independiente de tasa $\lambda_1=12h/P$. Condicionalmente al camino se puede mantener cada avance y cobrar todas las marcas nuevas en la fila ocupada, con media $12h$. La probabilidad de ganar al menos $6h$ es $\ge3/4$ para $h$ grande. Las listas del futuro se conservan.

Con volumen $V\le CP R_P$, la densidad evaluada en el conteo **aumentado** $m$ es $\mathcal D=e^{-\lambda_1V}(1+\lambda_1)^m$. Bajo la ley aumentada
$$
 \mathbb E_+\log\mathcal D
 =V[(1+\lambda_1)\log(1+\lambda_1)-\lambda_1]
 \le C h^2 L_P^{-8}=o(1).
$$
Superar $\log 2$ requiere un exceso de conteo $\ge d/\lambda_1$. Chernoff da probabilidad $\le C\exp[-d\min(L_P^8/h^2,P/h)]$. Bajo la realización conjunta original más auxiliar esto es un suceso de relojes de duración $P$ y se descuenta por (Consulta) con el déficit **original**. La cota sobre el propio camino se usó antes del cambio de medida.

La banda queda entre $i-2P$ e $i+2P$. Un aumento más a la izquierda que $i-W$ es imposible. Para mejorar más a la derecha que $i+W$ debe haber alcance superior a $8P$ desde $i+2P$ en tiempo $P$ por la posibilidad de esperar. Dominando por tasa dos se paga exponencial en $P$. También por (Palabras) con duración efectiva $2P$ se obtienen a lo sumo $40P$ cobros hacia cada destino de radio $W$ salvo fallo exponencial. En el radio $60P$, en los cortes inicial y final, se imponen $|\eta_k|\le P$ en el ambiente previo por (Sitio). Todas las filas iniciales de los nuevos óptimos interiores están en el radio $50P$. Compararlas con la permanencia da incremento de altura $\le CP^2$. En ese interior las alturas previas diferían de $Y=h_i(u)$ en $\le CP^2$, luego $b_{i,k}\le z+CP^2$. Las tres cotas interiores de $E$ siguen de $Z=W^4$. En el exterior $Y+z\le Y_{\rm nuevo}-5h$. Tras quitar las restricciones de partida, la masa de $E$ con $\mathcal D\le2$ en la llegada es a lo sumo $2\mu(E)$. Es por lo menos $3\mu(D_i\le z)/4$ menos errores. Esto prueba (Aumentar).

### 3.3. Mecke y regularidad de la elección, 15.76–85

Fijo la entrada al comienzo de las $S$ unidades y el futuro posterior a $u$. En el centro queda un fondo de Poisson ordinario. Anclo antes del comienzo para evitar que la elección lea una altura absoluta que dependa del interior. Un certificado da los cobros especificados y las decisiones de avance o permanencia. Su punto final determina el inicial con esas decisiones. Puede omitir permanencias. Esto conserva todos los certificados previos con su valor al añadir marcas. Un ganador no omite una permanencia disponible porque insertarla en la lista mejoraría el valor. El cono finito y la prioridad determinista de las listas dan elección única, incluida la vacía.

Para una lista fija $\pi$ de puntos insertados en el fondo, con tiempos estrictamente ordenados, $Y_\pi$ es fijo. El evento de que sea la elegida y se cumpla $E$ es decreciente en los puntos restantes. Basta excluir certificados preferibles y aplicar los techos de $E$ sustituyendo $Y$ por $Y_\pi$. Todas las otras alturas son crecientes en el fondo. Por Mecke múltiple se suman las longitudes, filas y decisiones e integran los tiempos en orden, sin factorial adicional. Para una condición adicional sobre la realización completa y el ganador se evalúa esa condición en el fondo **más** $\pi$, multiplicando por $\mathbf1_{E_\pi}$ y el factor de futuro $\mathbf1_{J_i}$. La unicidad deja exactamente la integral original. La misma igualdad vale para indicadores de fallo, sin exigir por lista lo que sólo se ha probado tras reintegrar.

La región $\mathcal B$ se fija antes de ver el fondo, con volumen $\le CS R_S$ porque $R_L=o(R_S)$. El retiro por contacto de cierres incluye las dos filas de cada avance y ambos lados de los cortes. En $\mathcal R_\pi$ no queda punto de $\pi$. Por (Ahorro) transferido en duración $S$, el óptimo elegido tiene extremos de tramo en radio $3S$ de $i$ salvo error. Cada prefijo hacia un extremo realiza la altura ordinaria. Se puede pedir (Ahorro) a duración $L$ hacia todas las filas de ese radio en cada uno de los $S/L$ cortes predeterminados. El desplazamiento lateral local difiere del global por una constante. La oscilación es $\le2R_L+2$ por tramo. Se retiran a lo sumo $C_0$ cajas por tramo incluso al tocar paredes y a cada tiempo $O(R_L)$ filas. La falta de regularidad junto con $E$ se paga así en la medida original sobre $D_i\le Z$.

### 3.4. Segundo cambio de tasa, 15.87–113

A lista fija aumentamos la intensidad del fondo en $\mathcal R_\pi$ en $\lambda_2=40Z/S$. Si ocurre el competidor de $Q_\pi$, elegimos su certificado antes del aumento. Ocupa esa región al menos $S/4$, por lo que gana una Poisson de media al menos $10Z$. Ganar más de $3Z$ desde un valor $\ge Y_\pi-2Z$ viola uno de los techos de $E_\pi$. Y si $E_\pi$ ya faltaba, añadir puntos no lo crea. Por consiguiente
$$
 \mathbb P_+(E_\pi)\le
 \mathbb P(E_\pi,Q_\pi^c)+Ce^{-dZ}\mathbb P(E_\pi).
$$
La última contribución cuesta $\le Ce^{-dZ}Aw(Z)$ tras reintegrar.

Para la cota inferior se evalúa la densidad de la ley aumentada en el **fondo ordinario** sobre $E_\pi$. Pido en la realización total el conteo de $\mathcal B$ y de cada caja por separado a distancia a lo sumo $(1+\sqrt V)(\log S)^{B_2}$ del volumen correspondiente. Se usa Chernoff sobre las cajas deterministas, en número polinómico en $S$. Elijo $B_2$ para superar el costo logarítmico de (Consulta), de $w(Z)$ y el exponente de error solicitado, antes de tomar $h$ grande. Los fallos se pagan al reintegrar por Mecke exactamente como fallos originales sobre $E$.

En $\mathcal R_\pi$ el conteo de fondo coincide con el total. De la unión se descuentan a lo sumo $C S/L$ cajas de volumen $\le C L R_L$ cada una para listas regulares. Escribiendo $m_R,V_R$ para conteo y volumen restantes,
$$
 \begin{aligned}
 |\log\mathcal D_\pi|
 &\le C\lambda_2^2 V_R+\lambda_2|m_R-V_R|\\
 &\le C Z^2 L_S^{-8}
     +C Z(\log S)^{B_2}(L_S^{-4}+L_L^{-4})=o(1).
 \end{aligned}
$$
En efecto $\sqrt{S R_S}=S/L_S^4$, $(S/L)\sqrt{L R_L}=S/L_L^4$ y $\log L_L$ domina $\log Z+B_2\log\log S$. Se han restado los desvíos de las cajas retiradas del conteo global. Sumar los errores de todas las cajas restantes no daría este cálculo. La integral del miembro izquierdo de la desigualdad de probabilidades es entonces $\ge\mu(E)/2$ menos errores. Se obtiene (Lejos) con el factor cuatro indicado.

### 3.5. La trayectoria próxima en el fondo, 15.115–131

Un camino que no cobra las marcas de $\pi$ en la mitad considerada tampoco las usa para sus avances. Al retirarlas se conservan su premio y su ocupación. Esto prueba $Q'_\pi\subseteq\widetilde Q_\pi$. Al reinsertarlas una permanencia puede pasar a cobrar una marca de $\pi$, lo que impide justificar la inclusión opuesta mediante el mismo camino. Para la prueba basta la primera.

La región $\mathcal U_\pi$ es determinista a lista fija, de sección $\le CR_L\le L_a$ para $\pi$ regular, con $O(S)=O(a)$ destinos. En cada mitad (Delgada) se usa con origen libre y ocupación $a/2$. La probabilidad de $\widetilde Q_\pi$ es pequeña a escala $a$ con constantes comunes a todas las listas regulares. Este evento es creciente en el fondo porque se puede conservar una trayectoria y cobrar las nuevas permanencias. Por asociación,
$$
 \mathbb P(E_\pi,Q'_\pi)\le
       \mathbb P(E_\pi)\mathbb P(\widetilde Q_\pi).
$$
Para pasar de particiones finitas a todos los relojes, las proyecciones de los indicadores dada la lista de conteos son monótonas en sus respectivos sentidos, por acoplamiento de puntos uniformes por inclusión. Se usa asociación de los conteos independientes y convergencia en segunda media para una sucesión generadora de particiones en recintos crecientes. Esta operación se hace una vez fijados la entrada, la lista y el futuro, antes de pedir el éxito de la elección o de los conteos del §3.4. La reintegración cuesta $\mu(E)\le A w(Z)$ por el primer factor. Se añade el fallo de regularidad. Así resulta (Cerca).

## 4. El conteo simultáneo y el contacto exponencial

### 4.1. Una mejora en la losa, 15.133–158

En $E$ se imponen, salvo errores, $|h_{i+1}-Y|\le h$, localización de todos los óptimos hacia el radio $W$ en las últimas $S$ unidades, y la segunda cota de (Ahorro) para ambas mitades de longitud $a$. Se consideran previamente todas las filas de radio $3S$ al final de la primera mitad y las terminales indicadas en la segunda. Cada tramo usa la entrada ordinaria de su corte por optimalidad. Como $W=o(R_S)$ todos los caminos completos quedan en $\mathcal B$.

El nivel permitido satisface $\alpha\le l<\beta$, con $\alpha=Q_i-P_i$, $\beta=Q_{i+1}-P_{i+1}$, admitiendo los infinitos. $J_i$ da $\alpha<\beta$. Para $b_*=Q_{i+1}-P_i$ las cotas de precios dan $\alpha-b_*\le Z$, $b_*-\beta\le Z$. El nivel entero más próximo cumple $|l-b_*|\le Z+1$, con la unidad debida al extremo abierto. De las opciones en $i,i+1$ se tiene $F-Y-P_i\in[0,Z]$ y $G-Y-Q_{i+1}\in[-h,Z]$. De ahí
$$
 |l-(G-F)|\le5Z,\qquad M_l^F\ge F-Z,\qquad M_l^G\ge G-2Z .
$$
Fuera del radio $W$ los puntajes corregidos tienen techo $Y-3h$, estrictamente inferior al de las dos opciones dentro de sus clases. En el interior cada ganador tiene altura ordinaria al menos $Y-h-Z\ge Y-2Z$.

Supongamos constantes ambos máximos en $[u-S,u]$. Sigo desde $u-S$ una continuación ganadora de cada lado. Cada una conserva su clase y en todo corte lleva exactamente la altura ordinaria, pues cualquier mejora allí superaría el máximo de su clase. El óptimo $\chi$ tiene la misma propiedad de sus prefijos. Los encuentros con $\chi$ permiten por ello empalmes a igualdad de valor, registrando en cada marca los estados anterior y posterior en ese orden.

Un paso de la trayectoria de $F$ a la de $G$ por $\chi$ da, desde el origen $k$ de la primera,
$$
 M_l^G\le h_k(u-S)+Q_k(u-S)\le M_l^F+l.
$$
Un paso en sentido inverso da $M_l^G>M_l^F+l$ por la clasificación estricta del otro origen. Si ambas trayectorias encontrasen a $\chi$ en ambas mitades se lograrían los dos órdenes, incluso si los encuentros se reducen al corte medio sin marca. Una marca en ese tiempo determinista tiene probabilidad cero para cada $u$, y el conjunto de cortes excepcionales tiene medida nula por Tonelli. Por tanto una de las trayectorias evita a $\chi$ en toda una mitad. Compartir una marca implica compartir la fila posterior, así que tampoco cobra marcas de la lista en ella.

El camino completo termina cerca y vale al menos $Y-2Z$. En ausencia de $Q_\chi$ ocupa $\mathcal R_\chi$ durante menos de $S/4$. Al estar en $\mathcal B$, en la mitad disjunta ocupa $\mathcal U_\chi$ al menos $a-S/4=a/2$. El premio y el destino cumplen las condiciones restantes de $Q'_\chi$. Esto contradice la ausencia de los dos eventos. La conclusión de un aumento utiliza únicamente empalmes previos a ambos destinos.

### 4.2. Una misma realización, 15.160–169

Fijo $N,z$ y un ancla anterior a $-N-S$. Los conos de los dos destinos en el horizonte extendido son finitos, con un número finito de marcas pertinentes. Las dos funciones de máximos tienen valores enteros o $-\infty$ y son escalonadas no decrecientes. En esa realización hay a lo sumo $10Z+1$ niveles candidatos alrededor de la misma diferencia $G-F$. En cada nivel y cada corte hay a lo sumo una arista por el §3.1. Para uno de los dos máximos el último aumento en la losa tiene valor posterior en su ventana terminal de $2Z+1$ enteros. Cada entero se alcanza por aumento a lo sumo una vez, incluido un salto desde $-\infty$. Un aumento en época $v$ cubre cortes $u\in[v,v+S]$, de medida $\le S$. El costo simultáneo total queda acotado por
$$
 2(10Z+1)(2Z+1)S .
$$
No se exige que todas las estimaciones probabilísticas se cumplan a todo corte real. Las excepciones se integraron y el conteo vale para los cortes restantes cualesquiera en una realización.

(Aumentar), (Lejos), (Cerca) y el conteo implican
$$
 \mu(D_i\le z)\le C S Z^2+C'A/h .
$$
Se usó al final el exponente uno de error y $z\le h$. Las constantes y el umbral de $h$ en el error son independientes de $r_0$. Elijo $r_0$ por encima de ese umbral y de $2C'$. Entonces $\sup_z S Z^2/w(z)<\infty$ porque $\log(S Z^2)\le C_{r_0}(1+\log(2+z))^{64}$ y $64<100$. El segundo término dividido por $w(z)$ cuesta $\le A/2$. La finitud inicial de $A$ a $N$ fijo legitima absorberlo. El resultado es independiente de $N$, de las filas y de la distancia entre épocas.

### 4.3. De la arista a (Contacto), 15.171–186

En el fondo previo, $X_F>0$ implica $H_F=b'_i+P_i>F$ en la notación de 09.19–33, con $b'_i=h_i+f_i$. Por ello $d_F=(1+P_{i+1}-P_i)^+$. Si $d_G>d_F$, entonces
$$
 1+b'_i+Q_{i+1}>H_G\ge\max(G,b'_i+Q_i),\qquad
 d_G\le(1+Q_{i+1}-Q_i)^+ .
$$
Esto da ambos accesos requeridos y el cruce estricto de $J_i$, también si falta un acceso cruzado. La integralidad da $G-Q_{i+1}\le b'_i$ y $F-P_i<b'_i$, luego $D_i\le f_i$.

En la clase $m_i+K_i=l>8$ una de $|\eta_i|,|\eta_{i+1}|,K_i$ es al menos $l/4$. Se usa el corte $D_i\le l$, (Sitio) a antigüedad cero con $x=l/4-1$, y (Consulta) a duración uno para el conteo de antecesoras de 09.98. Se paga $\le C w(l)e^{-d'l}$ tras (Aristas). Para las clases acotadas basta esa última cota de aristas. Como $(\log(2+l))^{100}=o(l)$, la serie ponderada por $e^{dl}$ converge para $0<d<d'$. Monotonía retira $N$ sobre el mismo equilibrio bilateral. La cota uniforme alcanza ambos órdenes de tiempos y ambos órdenes de filas.

## 5. Del peso de área a las cotas difusivas

### 5.1. Los cortes del peso, 16.14–43

A $p$ par fijo, $t>0$, $Y_t=J_0(t)-jt$, uso $F=(0,t)$, $G=(0,0)$, $R=(0,z)$ con $-D\le z<0$ y los $D,T$ de 11.16–19. Del cálculo de (Pasado) hace falta la cota del extremo $-T$ de 11.29–33. Su parte truncada es a lo sumo
$$
 [C(1+t)b^2]^{p-1}CD(1+T-D)^{-1/4},
 \qquad b=\lceil C_*p\log T\rceil ,
$$
acotada porque $T=D^{100}$ y $D\ge(2+t+p)^{1000(p+1)}$. La segunda norma $\le(Cp^2 T)^p$ y la raíz del fallo $\le C T^{-25p}$ pagan el resto. Se promedia en $z$ con peso $1/D$. El error de reemplazar la actividad media por $j$ cuesta
$$
 C D^{-1/2}\log^{3/2}(2+D)\,[Cp^2(1+t)]^{p-1}
$$
por 10.38–47, 08.51–55 y 11.52–57. Es acotado también para $t$ pequeño. En los bordes $t,z,0$ se usa la cota de 11.36–40. En $z$ se permite que cambien ambas coordenadas del test. Hölder con (Gradiente) da por borde $\le C_p(1+\|Y_t\|_p^{p-2})$.

En el potencial de $F$ el único par de área es el de $G$ antes de cero. Después sólo está activa la coordenada que paga. En el potencial de $R$ intervienen los pares con $F,G$ antes de $z$. Contando ambas orientaciones hay a lo sumo seis áreas. Por tanto **cada operación termina antes de las dos lecturas de $Y_t$**, también si $z$ está muy próximo a cero. Esto permite (Niveles-peso) de 09.113–122 sin extenderlo a lecturas anteriores a la contracción.

Pongo $\nu=I_{ak}d\lambda$ restringida al tramo correspondiente y $B_i=m_i+K_i$. En el fondo,
$$
 I_{ak}\le m_i^2\mathbf1_{\{X_a>0,\ d_k>d_a\}},\qquad
 \nu(B_i\ge l)\le C e^{-dl}
$$
por (Contacto), reduciendo la tasa para absorber $m_i^2$. Se traslada la época anterior de cada pareja al origen. En cambio, para $B_i\le l$ los dos cortes $m_i,K_i\le l$ permiten (Niveles-peso) al orden $p+2$. Su mayorante es $\mathrm e\,l(l+1)(2l+1)\mathbb E(|Y_t|+4l)^p$, con la esperanza de la realización ordinaria de llegada. No se multiplicó la masa de área por un momento de la misma muestra.

Para $p>2$, Hölder en la clase $l-1<B_i\le l$ con exponentes $p/2,p/(p-2)$ da como cota total
$$
 C\sum_{l\ge1}
    e^{-2d(l-1)/p}l^{3(1-2/p)}(\|Y_t\|_p+4l)^{p-2}
 \le C_p(1+\|Y_t\|_p^{p-2}).
$$
Para $p=2$ basta la masa de $\nu$. El factor $p-1$ de (Peso-áreas) se absorbe a orden fijo. Con los bordes se obtiene (Actividad). El argumento tiene constantes locales para cada orden fijo, sin promesa de crecimiento polinómico uniforme en $p$ en esta etapa.

### 5.2. Generador, máximo y consecuencias, 16.45–68

La compensación integrada de 11.60 da, casi en todas partes,
$$
 m_p'(t)=p\,\mathbb E[(f_0(t)-j)Y_t^{p-1}]
        +\sum_{k=2}^p\binom pk\mathbb E[f_0(t)^kY_t^{p-k}].
$$
La segunda suma en módulo se acota por $\sum_{k=2}^p\binom pk\|f_0(t)\|_p^k\|Y_t\|_p^{p-k}$. Por (Actividad), $(1+m_p)^{2/p}$ tiene derivada acotada por arriba casi en todas partes. La continuidad absoluta local y $m_p(0)=0$ dan $\|Y_t\|_p\le C_p\sqrt{1+t}$. En $t=n/c$, $c$ separado de cero, 13.57–63 compara con $S_n-rn$ en ley por traslado y con error de norma $o(\sqrt n)$. Los incrementos espaciales tienen la misma cota por traslación. El encadenamiento de 11.79–83 a orden par $q\ge\max(4,p)$ suma $C_q\sqrt n\sum_{k\ge0}2^{-k(1/2-1/q)}$. La monotonía de normas da el resto de los órdenes pedidos.

Ahora 12.55–86 admite $L=1$, en particular
$$
 \lambda_m(t)\le C(m^2/(1+t))^{1/3},\qquad
 u_b-u_a\ge d\min(\alpha,\beta)^2.
$$
Si las dos separaciones son al menos uno, la brecha positiva de secantes en las ternas de ese compacto tiene mínimo positivo por convexidad estricta y continuidad. Se divide por el diámetro al cuadrado si es necesario. Con $r_1=R(x)<r_3=R(y)$ y el punto medio, $y-x\ge u_b-u_a\ge d(r_3-r_1)^2/4$. Esto da exactamente la regularidad de 16.57, más débil que (CU).

Para el perfil $B_n^r$ interpolado y anclado en cero, entre nodos la norma $p$ de cada incremento está acotada por $C_p\sqrt{|x-y|}$. En una celda se usa $|x-y|\sqrt n\le\sqrt{|x-y|}$ y en el caso general bastan tres tramos. En un compacto el máximo de incrementos vecinos de malla $2^{-k}$ tiene norma ocho $\le C 2^{k/8-k/2}$. La serie con factor $2^{k/4}$ converge. El encadenamiento de los dos puntos desde la primera malla de tamaño comparable a su distancia acota la seminorma de Hölder de orden $1/4$ en primera media. Junto al ancla se obtiene ajuste local, incluso para sucesiones de pendientes.

## 6. Las capas hasta tiempo cero

### 6.1. La retirada correcta, 17.22–42

Se fija la lista finita de filas. En el potencial de $a$, si todas las respuestas son iguales, la invariancia por añadir una constante **real** conserva el test en toda la capa. De lo contrario existe una diferencia de respuestas con módulo $\ge1$ por integralidad. Con amplitudes $\le b_0=C_0\log(2+T)$ el costo de sustituir el test por $\phi(h)$ es entonces
$$
 \le 2\|\phi\|_\infty b_0
      \mathbb E\sum_i\sum_k|A_i^a-A_i^k|
 \le C\|\phi\|_\infty b_0 (1+T)^{-1/4}\sum_k|a-k|.
$$
Para el resto basta la cola de las amplitudes $f_i$ en el cono de $a$, independiente de los gradientes de entrada. El costo es a lo sumo $2\|\phi\|_\infty(1+T)\mathbb E[f_0\mathbf1_{f_0>b_0}]$, que tiende a cero por 07.88–92 haciendo $C_0$ grande. También sirve el segundo momento de (Masa-cruda) con probabilidad de fallo $O(T^{-6})$. Para el segundo potencial se usa directamente $\|\phi\|_\infty\mathbb E\sum_i|A_i^b-A_i^a|$.

Queda $\mathbb E L_a\phi(h)$, $L_a=\sum_i A_i^a$. A $-T$ tomo un par ordenado de comparadores a $r\pm\epsilon$ con ley conjunta independiente de la entrada original y de los relojes posteriores. Los tres perfiles se propagan con los mismos relojes. Si $\mathcal G$ reúne las dos entradas de comparación y los relojes posteriores al corte, por 04.9–18
$$
 \mathbb E(L_a\mid\mathcal G)=j .
$$
En efecto la lista de premios futuros es fija al condicionar y la entrada original conserva su ley. Esta afirmación no requiere que el peso y el estado terminal original sean independientes.

Para $\epsilon>0$ fijo pequeño el hueco mínimo $\Delta$ entre velocidades consecutivas es positivo en el compacto por 06.198–204. Elijo $\delta<\Delta/5$ en 07.103–108. Hacia la fila $x$, el origen óptimo del precio mayor menos el original hacia $x-1$ es $\le1-(\Delta-4\delta)T<0$ salvo fallo de costo $O_\epsilon(e^{-d_\epsilon T^{1/3}})$. Para el comparador superior el cruce da $h_x^{\rm sup}+h_{x-1}\le h_{x-1}^{\rm sup}+h_x$, es decir $\eta_x\le\eta_x^{\rm sup}$. Para el otro lado se cruzan el original hacia $x$ y el inferior hacia $x-1$. Pido esos órdenes en el intervalo entre las filas extremas. Si $A_0$ es el fallo de algún orden, $\mathbb E[L_a\mathbf1_{A_0}]\le C(1+T)\sqrt{\mathbb P(A_0)}=o_T(1)$ para lista y $\epsilon$ fijos.

La discrepancia $A_1$ entre los dos comparadores en ese intervalo es $\mathcal G$-medible. Con $D$ el diámetro de la lista, $\mathbb P(A_1)\le 2D\epsilon$ por orden, medias e integralidad. Así $\mathbb E[L_a\mathbf1_{A_1}]=j\mathbb P(A_1)$. Fuera de $A_0\cup A_1$ el test original coincide con el del comparador inferior. Como este último es $\mathcal G$-medible,
$$
 |\mathbb E[(L_a-j)\phi(h)]|
 \le 2\|\phi\|_\infty
 \left(\mathbb E[L_a\mathbf1_{A_0}]+j\mathbb P(A_0)+2j\mathbb P(A_1)\right).
$$
Se manda primero $T\to\infty$ y luego $\epsilon\downarrow0$. El control es común a todos los tests invariantes acotados por uno para la lista fijada, sin regularidad adicional. (Rutas) se usa después con tests continuos.

### 6.2. Signos e integración contra todas las coordenadas, 17.44–71

En cero sólo puede afectar al destino que paga la inserción en su propia fila. El límite desde la izquierda de $K_{\mathcal P_a}$ da $\mathbb E\int_0^{f_a}\phi(h+w e_a)\,dw$ por cambio de variable. Para las épocas anteriores se aplica (Rutas) de 09.36–48. Con $a<k$, si $d_a>0$ y $X_k>0$ hay accesos de $i+1$ a $a$ y de $i$ a $k$. El cruce da los accesos faltantes y $R_a-L_a\le R_k-L_k$ en la notación de (Datos-arista). Además $X_k>0$ implica $H_k=L_k$. Así
$$
 d_a\le(R_a-L_a)^+\le(R_k-L_k)^+=d_k .
$$
En particular $d_a>d_k$ obliga a $X_k=0$, anulando el área en la orientación inversa. Para $k<a$ se permutan los índices. Con $C_k(z),A_k(z)$ de 09.58–64, partido y único respectivamente, resulta
$$
 \int(C_k-A_k)\,dz=\operatorname{sgn}(a-k)I_{ak}^{\circ},
 \qquad \int|C_k-A_k|\,dz= I_{ak}^{\circ}.
$$
La propia coordenada de pago coincide en ambas rutas. Por tanto la cota para una función Lipschitz por coordenada es $C\sum_{k\ne a}L_k$ y la variación integrada es absolutamente convergente por (Contacto).

Para $\phi$ de clase $C^2$ con primeras y segundas derivadas acotadas se integra su gradiente en el segmento entre los dos estados de la capa. Cada punto está en $h+[0,m_i]^{\#\mathrm{lista}}$. Sustituir el gradiente por su valor en $h$ cuesta a lo sumo
$$
   m_i\sum_{k\ne a}I_{ak}^{\circ}\sum_l\|\partial_{kl}\phi\|_\infty .
$$
La integral de $m_i I_{ak}^{\circ}$ es acotada por una constante común por par. Da (Flujo) con el signo y el resto escritos. Para quitar la acotación de $\phi$ uso el corte escalar suave de 17.71. Las primeras derivadas no crecen y los costos adicionales de las segundas son $\le C\|\partial_k\phi\|_\infty\|\partial_l\phi\|_\infty/M$. Tienden a cero al fijar la lista y mandar $M$ a infinito. La parte terminal está dominada por (Gradiente) y crecimiento lineal en diferencias de alturas tras anclar una coordenada. Para el caso Lipschitz se usa el corte simple de valores. Así las constantes finales dependen del compacto y de las sumas de normas que se muestran, sin dependencia residual de $D$ o del número de filas.

### 6.3. La coordenada excluida, 17.3–18 y 73–112

Sea $x=X_a$, $y=X_b$, $s=d_b-d_a$ para $a<b$. El potencial de $b$ cuando $a$ queda quieta vale cero en el pasado remoto y en cero cobra lo mismo que $\mathcal P_b$. En $-y<z<d_b$ el indicador partido es $\mathbf1_{\{z\le-x\}}$ para $z<0$ y $\mathbf1_{\{z\le s\}}$ para $z>0$. El único es $\mathbf1_{\{z\le s-x\}}$. La integral de la diferencia es
$$
 (y-x)^++s^+-(y-x+s)^+ .
$$
Cuando $s<0$ se tiene $y=0$ por el cruce y ambos indicadores se anulan. Si $s\ge0$ la expresión es $\min(s,(x-y)^+)=B_{ab}$. Para $s=0$ o $x=0$ los indicadores coinciden. Por tanto sólo pueden diferir con $X_a>0,d_b>d_a$, en longitud total $\le y+d_b\le2m_i$.

En la intersección de los tramos activos la diferencia de las pruebas integradas cuesta $\sum_{k\ne b} L_k I_{bk}^{\circ}$. Donde los indicadores difieren se reemplaza por $\phi(h)$ y se paga $2m_i^2\mathbf1_{\{X_a>0,d_b>d_a\}}\sum_k L_k$. Es necesario pagar la longitud absoluta. Por ejemplo para $x=y=s=1,d_a=0$ hay diferencia $-1$ en $(-1,0)$ y $+1$ en $(0,1)$ con $B_{ab}=0$. Estas cifras se verifican con los datos de la segunda lectura N060. Con las alturas $(1,0,0,0)$ en $-1,0,1,2$, operaciones futuras en $1,2,0,0,1$ e inserciones en $0,1$, las lecturas en $1,2$ son $(4,2),(5,4),(4,3),(5,5)$ para fondo, izquierda, derecha y doble en orden creciente. La cuenta del signo se comprueba sólo con (Datos-arista), sin necesidad de una hipótesis de soporte sobre la entrada.

Las dos cotas absolutas se integran por (Contacto) y la cota Lipschitz de (Flujo) en $b$ da (Unidad). Para $\phi$ sin cota se aplica primero a $|\phi|\wedge M$. El límite monótono da integrabilidad bajo $B_{ab}d\lambda$ y permite el paso por dominación en los cortes de $\phi$.

La función $z\mapsto\min(X_a,X_b+z)$ es afín por tramos unitarios por integralidad. La diferencia entre integral y suma izquierda es la mitad del incremento total $B_{ab}$. También en el caso de tramo vacío $I_{ab}=D_{ab}+B_{ab}/2$. Tomando uno en (Unidad) se obtiene $\int B_{ab}\,d\lambda=j$ y $j/2\le M_n\le C$. Finalmente con $\phi=h_a-h_b-rn$ el resto de (Flujo) se anula y $\operatorname{sgn}(a-b)\partial_b\phi=1$. El borde agrega $+\mathbb E f_a^2/2$, luego $\operatorname{Cov}(f_0,S_n)+\mathbb E f_0^2/2=M_n$ por traslación. Se justifican así los usos de (Mitad) y (Masas) en el §1.

## 7. Pruebas del perfil y de relojes exteriores, 17.115–133

Fijo un horizonte $N$ y un ancla común anterior a $-N-1$. El aporte en $m_i+K_i>l$ contra cualquier peso entre cero y uno es $\le Ce^{-dl}$ por (Contacto) y $I_{ab}\le m_i^2$ tras reducir la tasa. En el resto empleo la transformación de 09.98–104. Importa mantener los cortes de partida hasta comparar los pesos.

**Contracción.** Con $K_i\le l$ todos los antecesores están en la unidad anterior y a distancia $\le l$ de $i$. La contracción desde el comienzo de esa unidad por $1-\varepsilon$, $\varepsilon=1/(l+1)$, conserva el orden de toda pareja de filas iguales o contiguas. Un punto anterior vecino de otro movido dentro de la unidad también era antecesor. Se recupera la lista por las mismas relaciones. Las otras permutaciones sólo conmutan operadores. El estado en el corte se conserva, simultáneamente en todas las filas por numerabilidad y los conos finitos. En cada pieza de orden la densidad de la imagen restringida cuesta $\le(1-\varepsilon)^{-l}\le\mathrm e$ por inyectividad. Queda el hueco anterior a $u$ en $i-1,i,i+1$. La primera inserción en $i$ se coloca uniformemente en él con costo $l+1$ y la segunda en $i+1$ en $u$. Se lee el mismo efecto que para las dos operaciones seguidas, por conmutación en el hueco.

**Mayorante común.** Cada altura terminal cambia en $\le 2l$ usando $m_i\le l$ y la contracción en supremo de la regla del máximo. Tras restar la altura en cero y dividir por $\sqrt n$ el costo entre perfiles en todos los nodos es $\le4l/\sqrt n$. La interpolación lo preserva en toda la recta y la suma de los pesos $2^{-m}$ de la distancia vale uno. Para el perfil se puede usar en la llegada
$$
  F(B_n^{r,\mathrm{llegada}})+4l\operatorname{Lip}(F)/\sqrt n .
$$
Para la partición determinista numerable, la celda de $(i,u)$ no cambia, y el evento $E_Q$ sólo lee el exterior de una región que cubre las modificaciones, incluidas las dos épocas de inserción. Se usa $\mathbf1_{\cup_Q E_Q}$ en la llegada. Ambos mayorantes son comunes a todas las opciones de pares de marcas en una misma realización, con $a,b,n,l$ fijos. No se ha descartado el corte antes de establecer la comparación.

**Multiplicidad.** Tras Mecke para pares, cada segunda marca tiene a lo sumo una primera posible, la última anterior de $i$. Por 09.77–93, en la segunda marca salta el máximo estricto hacia $a$ con nivel de comparación dado por la misma diferencia terminal de llegada. En todo par que contribuye, ese salto atraviesa al menos $X_a$ enteros de la ventana de $2l+1$ niveles y $I_{ab}\le l X_a$. Los niveles son disjuntos entre saltos porque el máximo es no decreciente sobre el horizonte común. La suma de contribuciones en una realización se acota por $l(2l+1)$ veces el mayorante, sin contar una nueva ventana por celda. El costo total con las densidades es $\mathrm e\,l(l+1)(2l+1)$ veces la esperanza ordinaria de aquel mayorante. El horizonte se retira por monotonía de los integrandos originales positivos. Resultan (Perfil-directo) y (Exterior-directo) con constantes locales independientes de las filas. Las estimaciones sirven para cualquier elección determinista de las funciones de prueba o las celdas en cada tamaño. Una prueba elegida inspeccionando las inserciones requeriría otra justificación.

## 8. Complemento candidato. Un intervalo de diámetros donde sí se puede retirar simultáneamente

Este apartado es una deducción adicional para revisión independiente. Se separa del dictamen de los cuatro capítulos. Ningún paso previo usa las estimaciones que siguen.

Sea $0<\theta<1/6$. Para $T>0$ propongo
$$
 \begin{aligned}
 \sup_{\|\phi\|_\infty\le1}
 |K_{\mathcal P_a}(-T)-j\mathbb E\phi(h)|
  &\le C_\theta\min\{1,D(1+T)^{-\theta}\},\\
 \sup_{\|\phi\|_\infty\le1}|K_{\mathcal P_{b\setminus a}}(-T)|
  &\le C\min\{1,n(1+T)^{-1/4}\},\\
 \mathcal I_n(T)&\le C_\theta\min\{1,n(1+T)^{-\theta}\}.
 \end{aligned}
 \tag{4}
$$
Los supremos son sobre tests medibles invariantes por traslación común de las alturas para una lista finita de diámetro $D$ que contiene las coordenadas consultadas. $n=b-a$ para la pareja. Se permiten listas y pendientes deterministas móviles. Para $D=0$ la primera diferencia es exactamente cero por (Masa). La segunda desigualdad es inmediata de (1) y (Respuesta). Los casos acotados de $T$ y los diámetros mayores que $T$ en las cotas que les corresponden se absorben por (Masa) y (Contacto). Estimo los demás a continuación.

### 8.1. Separar los orígenes con secantes en vez de un módulo inverso

En el acoplamiento del §6.1 elijo ahora $\epsilon=T^{-\theta}$. Para cada par consecutivo de pendientes $\alpha<\beta$ entre $r-\epsilon,r,r+\epsilon$, tomo $z=(\alpha+\beta)/2$ y las secantes $u_-$ de $[\alpha,z]$ y $u_+$ de $[z,\beta]$. Basta 12.71–79 con los logaritmos del primer argumento,
$$
 u_+-u_-\ge d\,\epsilon^2/\log^6(2+1/\epsilon).
$$
En todas las filas $x$ del intervalo de interés, de diámetro $\le T$, impongo los conos $\le3T$, las desviaciones de los máximos afines a $\alpha,z,\beta$ respecto de sus centros $Tv(\cdot)$ y los errores de las entradas de pendiente $\rho=\alpha,\beta$,
$$
 \max_{0\le m\le3T}|h_{x-m}^{\rho}(-T)-h_x^\rho(-T)-\rho m|
       \le U,\qquad U=\sqrt T(\log T)^A ,
$$
con la misma tolerancia $U$ en los máximos afines. Para un $A$ grande fijo, por la cola del alcance de ley $\operatorname{Pois}(T)$ en 01.9, (Afín), (Lista) y la unión en $O(T^2)$ consultas el fallo tiene probabilidad $O(T^{-p})$ para todo $p$ fijo. En (Lista) basta exponente de fallo dos y en (Afín) $2A>1$. Se imponen los eventos marginalmente con cada entrada estacionaria, sin requerir que las tres estén ordenadas al inicio.

Para todo óptimo a precio $\alpha$ con desplazamiento $m_\alpha$ hacia $x-1$, al quitar la entrada su valor afín es al menos $T v(\alpha)-3U$. El mismo camino con precio $z$ vale a lo sumo $T v(z)+U$. Para el precio $\beta$ hacia $x$ se hace la resta en el sentido inverso. Se deduce
$$
 m_\alpha\le T u_-+8U/\epsilon,\qquad
 m_\beta\ge T u_+-8U/\epsilon .
$$
La diferencia es mayor que uno a $T$ grande, pues
$$
 \frac{T\epsilon^3}{U\log^6(2+1/\epsilon)}
 \ \ge\ c_\theta\,\frac{T^{1/2-3\theta}}{(\log T)^{A+6}}
 \ \longrightarrow\infty .
$$
En la aplicación se toma $x$ desde la fila siguiente a la menor de la lista hasta la mayor. Se fuerzan los dos cruces del §6.1, y el fallo de orden $A_0$ tiene costo menor que cualquier potencia inversa. No se han hecho variar las constantes del (Origen) a velocidad fija.

### 8.2. Todos los tests acotados y la masa de área

En la retirada para una lista de diámetro $D$, si hay respuestas diferentes, entre las filas extremas hay una pareja vecina con respuestas diferentes. En el costo de la capa truncada del §6.1 se sustituye la suma de distancias por
$$
 b_0\sum_{x=\min\mathrm{lista}+1}^{\max\mathrm{lista}}
     \mathbb E\sum_i|A_i^x-A_i^{x-1}|
 \le C b_0 D(1+T)^{-1/4},
$$
aparte de la constante de la oscilación de la función. Con $b_0=C_0\log(2+T)$ grande, el resto de la capa es $O(T^{-3})$. Por el §8.1, el costo del fallo $A_0$ es también $O(T^{-3})$ aun con el peso $L_a$. Por la identidad condicional para $A_1$ queda $O(D\epsilon)$, lo que prueba la primera cota de (4).

Para la tercera uso el test lineal $\psi=h_a-h_b-rn$. Por la igualdad a horizonte finito de (Rutas) con el signo del §6.2 y el valor total de (Mixta),
$$
 \mathcal I_n(T)=K_{\mathcal P_a}^{\psi}(-T)
 =\mathbb E[L_a\psi(h)]+\tfrac12\mathbb E\sum_i((C_i-A_i)^+)^2 .
 \tag{5}
$$
En efecto, en la capa de cada $i$ la corrección al test lineal es
$$
 \int_0^{A_i}\big(A_i-w-(C_i-w)^+\big)\,dw
 =\tfrac12\left(A_i^2-C_i^2+((C_i-A_i)^+)^2\right).
$$
Las medias de las sumas de los dos cuadrados iniciales se cancelan por traslación y son finitas por el cono y (Gradiente). La última suma se acota en media por $b_0\mathcal B_n(T)+C(1+T)\mathbb E[f_0^2\mathbf1_{f_0>b_0}]$ porque $C_i\le f_i$ en las filas del cono hacia $b$. Es $O_\theta(nT^{-\theta})$ por (1) cuando $T$ es grande.

Para el primer término de (5) no se aplica la cota de tests acotados al test lineal. En el orden logrado, $\psi(h)\le\psi(h^{\rm sup})$, donde $h^{\rm sup}$ designa el comparador de pendiente $r+\epsilon$. Como $\mathbb E(L_a\mid\mathcal G)=j$ y la media de ese comparador centrado en $rn$ es $n\epsilon$,
$$
 \mathbb E[L_a\psi(h)]
 \le jn\epsilon+\|L_a\|_2\,\|\psi(h)-\psi(h^{\rm sup})\|_4\,\mathbb P(A_0)^{1/4}
 \le jn\epsilon + C(1+T)n\mathbb P(A_0)^{1/4}.
$$
La última desigualdad usa sólo (Masa-cruda) y (Gradiente). El §8.1 da la tercera cota de (4). En particular, para $0\le F\le1$, el error absoluto de recortar al plazo $T$ la integral de $I_{ab}F$ está acotado por el mismo lado derecho, simultáneamente para todos esos tests. Se obtiene un régimen suficiente de retiro uniforme $n=o(T^\theta)$. El §1 impide suponerlo para todos los $n$ sin restricción y no se afirma que $1/6$ sea crítico.

## 9. Dependencias y contraste posterior

El orden lógico suficiente es 14 sobre la versión con logaritmos de 11 y 12 y las bandas de 13, luego 15, luego 16 con el cálculo de 09 y los extremos de 11, y 17 con 15 y la definición de perfil de 16. En particular la prueba de 14 no usa la mejora de 16 en (Apoyo-medio). Para 17.22–42 basta (Origen) a precios separados fijos. Los §§1 y 8 de este informe son comprobaciones adicionales que pueden retirarse sin cambiar la cadena.

Los archivos previos se citan por sus enunciados y cálculos en los tramos indicados. Fechas de modificación del 14-XII-2026 en Santiago de Chile. En 04 se usa la vía de listas.

| Fuente | Líneas y uso | Hora | SHA-256 |
|---|---|---:|---|
| [N017 · 01_modelo](../prueba/01_modelo.md) | 5–22, 93–99, 111–134. Conos, premios, afín, Mecke, asociación | 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| [N019 · 03_equilibrio](../prueba/03_equilibrio.md) | 5–28, 67–69. Ley ordinaria, corriente y acoplamiento | 18:43:54 | cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03 |
| [N029 · 04_listas](../prueba/04_listas.md) | 5–18. Masa media con lista fija | 18:50:29 | 8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812 |
| [N025 · 05_semilla](../prueba/05_semilla.md) | 3–10. Semilla en el compacto de velocidades | 18:47:41 | 97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c |
| [N173 · 06_velocidad](../prueba/06_velocidad.md) | 3–9, 198–204. Módulo superior e inversas | 23:10:56 | 965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9 |
| [N031 · 07_encaje](../prueba/07_encaje.md) | 46–65, 88–108. Encaje, gradiente, testigos, origen | 18:56:41 | 2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854 |
| [N033 · 08_umbral](../prueba/08_umbral.md) | 49–76. Cruda, respuesta, masa cruda | 19:01:49 | 9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359 |
| [N036 · 09_intercambio](../prueba/09_intercambio.md) | 7–72, 77–122. Dos inserciones, áreas, niveles y contracción | 19:04:10 | e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb |
| [N037 · 10_ruido](../prueba/10_ruido.md) | 38–47. Varianza temporal con logaritmos | 19:05:08 | b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba |
| [N039 · 11_momentos](../prueba/11_momentos.md) | 16–60, 79–83, 100–106. Bordes, compensación, encadenamiento y listas | 19:09:52 | 0f729054bc455110c8613ef7893c4c0394b6c72ec5e51ad4f34eb17ac961e081 |
| [N042 · 12_secantes](../prueba/12_secantes.md) | 55–86. Secantes y separación en los dos regímenes | 19:12:29 | e412e98c7777514d430e1542f05a4691df061e0d2649c51cc628879414a65566 |
| [N048 · 13_bandas](../prueba/13_bandas.md) | 3–75. Ahorro, región delgada, viaje y piso | 19:23:27 | 26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69 |

Tras reconstruir la cadena contrasté las lecturas siguientes y las objeciones O34–41. Ninguna conclusión anterior se tomó como premisa.

| Lectura | Líneas de contraste | Hora | SHA-256 |
|---|---|---:|---|
| [N052 · testigos](../lecturas/testigos.md) | 51–98. Testigos y duraciones reales | 19:26:28 | a86d95eda01fbb7d793510e5446c6e3b0d11df18dd44b1c9b160d606d2299275 |
| [N056 · arista_nueva](../lecturas/arista_nueva.md) | 19–88. N053 y primera versión de aristas | 19:31:24 | 860f8c6e090241d2094babb250e77fb90d6e1f96a6881f5e1bdb4c3f86387f5f |
| [N060 · flujo](../lecturas/flujo.md) | 7–90. N058, N055 y N059 | 20:33:23 | 9e7821466d55b4310da2233090000f79b128b5217f24cd771b0f53a65ea4c2ec |
| [N028 · aristas](../lecturas/aristas.md) | 117, 194–202. Cruce, suma de pesos y difusivo en los originales | 18:48:03 | 30d3204cad4aee73d1f4096bbfd78f264ef1da82c0cb8737c219abfadd338efb |
| [N034 · contactos](../lecturas/contactos.md) | 76, 108. Retirada y cuenta global de niveles en los originales | 18:58:04 | 41d25b68041488c989f2aec49fe0db6d4ed037bb222dcb36483cfb086654181c |
| [V003 · forma](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) | 95–109. Antecedentes de los capítulos en el consolidado | 17:19:15 | ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d |

Los dos ajustes anteriores de versión están incorporados. Frente a N052, 14.104 y 107 ya incluyen $v=s$ aunque no sea entero y los horizontes deterministas que dominan duraciones elegidas. Frente a N056, 15.124 usa sólo la inclusión que persiste con cobros verticales obligatorios. La verificación independiente de las dos leyes de Poisson, los dos órdenes de encuentro, los signos de área y la función de prueba común en la llegada coincide con el alcance de O34–41. El §1 precisa otra limitación del límite de O40, incluso con dos filas y derivadas uniformemente acotadas. Este informe es una revisión interna, sin arbitraje humano.
