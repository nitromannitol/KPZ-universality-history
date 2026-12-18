# Dictamen sobre las ventanas físicas y el soporte de contacto

15 de diciembre de 2026, Santiago de Chile (UTC−3). Segunda lectura de [N205 §9](masa_local.md), [N195 §9](integral_factorizar.md) y [N249](../alternativas/soporte.md). AK designa el número de capítulo de [prueba](../prueba/). Tras el punto indico líneas físicas. Contrasté N249 con [N248](../revisadas/soporte_v1.md) una vez revisada la primera versión.

**Resultado.** Apruebo JM1–4 en los alcances indicados en la tabla, los dos átomos de N195 y (Soporte) con la cuota mejorada de N249. Los cuatro pasos de entorno y los dos átomos se pueden probar antes de (CU). La demostración de la cuota general usa (CU) ya establecida. Ninguna de estas deducciones requiere identificación del paisaje. En el §5 dejo dos refuerzos separados para revisión.

Las constantes son uniformes en un compacto interior de precios $r$, con $j=v(r)$ y $c=v'(r)$ separado de cero y uno. El premio crudo sin acceso es $-\infty$. Los ensayos se hacen a tiempo y fila deterministas antes de integrar en $d\lambda=dP\,du\,d\#$, con $P$ el equilibrio ordinario y $u<0$. Distingo la marca de área $d\nu_n=I\,d\lambda/M_n$ de la separación única de las trayectorias ordinarias. La medida en una celda, antes de normalizar y dado el exterior, se calcula sorteando con ley ordinaria sus relojes interiores.

## 1. Los cuatro pasos de N205

### 1.1. Recintos, rellenos comunes y respuestas

En [N201.90–137](../alternativas/continuar.md) se retiene el testigo de (Empalme) al realizar el primer éxito. El exterior de la primera hija $D_K$ se conserva en toda la continuación. En cada proyección se olvida el interior de la hija siguiente, pero los dos intervalos de $L_{D_l}\setminus L_{D_{l+1}}$ están por entero fuera de la losa siguiente. Sus ensayos de subintervalos quedan fijados. No se exige que la separación de la configuración final siga en la misma hija.

Al volver a unir los intervalos, el error del techo es $\le2\sum_{l\ge K}2^{-l\theta/3}$ y el de oscilación del enlace es $\le2\sum_{l\ge K}2^{-l\theta}$. El primero acota también la pérdida de premio del enlace. Se toma $K$ fijo tan grande que las dos sumas sean respectivamente menores que $q_K^{\theta/4}/10$ y $q_K^{\theta/2}/10$, con $q_K=2^{-K}$. Se retiene el descuento $k_2 q_K^{-\theta}$ al sumar las oscilaciones. Para los enlaces, cada corte intermedio a partir de una salida en radio medio sigue en radio uno.

En N205.258–271, al insertar dos grupos en ventanas limpias, cualquier camino del test de techo usa a lo sumo tres trozos originales y dos modificados. Se paga a lo sumo tres veces la tolerancia del fondo más
$$
 C\left((M'+1)/B+q_K^{-\theta}(M'+1)/R\right).
$$
Aquí $B,R$ son las escalas de la madre y $M'=o(B)$ es la longitud total. La cuenta vale también para caminos que comienzan o terminan en una ventana. Los enlaces anteriores siguen disponibles y no pierden premio. Las ventanas deben estar limpias en radio tres de la madre y las inserciones confinadas al recinto común de la primera hija. En la aplicación todas están incluso en la última descendiente. Para cada grupo hay un intervalo de longitud positiva por finitud local. No se utiliza una cota inferior de esa longitud.

Se cumplen así las dos pruebas de AK45.26–42 en **cada versión**. Por AK45.84–98 y AK47.29–77 todos los ganadores hacia un destino dado emplean la misma hilera y superan el umbral para cobrar en común en las dos losas adyacentes. En AK48.8–17 se lleva con cada trozo toda su versión del medio. Las posiciones de empalme son las mismas y los segmentos están en la zona compartida. Por optimalidad desde ambas diagonales,
$$
 e_1(V')-e_1(V)=e_2(V')-e_2(V).
$$
El ancla para comparar versiones dentro de una copia se coloca antes de toda modificación. La altura original $h_i(u)$ sirve de referencia para estimaciones y para el registro final. Este cálculo recupera la afirmación requerida de [N193.236–242](integral_empalme.md). No bastaría conocer la coincidencia de $I$ y $B_{0n}$.

### 1.2. Ventana, acceso y recuperación exacta

En N205.275–291, $T=\lfloor n^{\theta/12}\rfloor$, $M=\lceil T^3\rceil$. El centro marcado puede estar en el borde de su celda de nivel $j_1$. Hasta el borde del recinto quedan al menos $3S_{j_1}/2$ en tiempo y $(W-1/2)R_{S_{j_1}}$ en transversal, por AK44.3–32. Las dos distancias dominan $3T$ y $203T$ porque $S_{j_1}\gtrsim n^{1/4}$ y $R_{S_{j_1}}\gtrsim n^{\theta/2}$. Se cubre la ventana física, incluido el corrimiento $c(t-u)$. Además $B\gtrsim n^{\theta/3}$ en toda madre de intento, de modo que $3M+O(T)=o(B)$.

Por [N192.124–136](../alternativas/tres_filas.md) se puede exigir $-u>3T$ dentro de un volumen polinómico con error de potencia inversa. Allí un fallo a punto fijo de probabilidad $p$ aporta a la integral sobre el ambiente a lo sumo $C\sqrt p$ por $I\le f_i^2$ y AK07.88–92. Las uniones polinómicas de fallos menores que toda potencia inversa son admisibles. La cuenta se aplica a las marginales completas.

* AK01.9–20 da para el exceso de $48T$ cobros en $3T$ la cota $(6T)^{48T}/(48T)!$. Los orígenes hacia radio $20T$ quedan en radio $68T$ en el éxito. Controlar los gradientes al inicio en radio $100T$ y usar permanencia da la cota $CT^2$ en toda la franja. El cono al retroceder desde $u+b$ a $t_e=u-T$ incluye los de las fechas anteriores consultadas por prolongación vertical. El intervalo $[i-10T,i+3\delta_0 T]$ cubre también los orígenes de la vecina izquierda para calcular las actividades.
* En $I>0$, AK15.179–186 e integralidad dan $\Delta_F(i,u)\le f_i$ y $\Delta_G(i+1,u)\le f_i+|\eta_{i+1}|$. El déficit de un prefijo hasta $t_*=u+T$ de una continuación óptima está acotado por el total, y lo mismo ocurre con el déficit de la fila alcanzada hacia el destino. AK07.103–124 se aplica a cada destino intermedio determinista posible, con tolerancia $T^{3/4}$ y $\delta_0$ fija, tras limitar el alcance por $3T$. Esto da las filas $k_e$ de N205.281–286. Desde cualquier fila de la caja en $u+b$, los avances hacia ellas divididos por $T-b$ están entre $c-4\delta_0$ y $(c+4\delta_0)/(1-\delta_0)$. Hay margen interior. Se paga una unión de fallos de acceso de Poisson. Pasando por $k_e$, los dos déficits en la caja son $\le CT^2$.
* Para $A_x=h_x(t_e)$ se coloca el primer grupo después del último anillo de $x$ en $(u-2T,t_e)$. En su cara posterior $x$ supera estrictamente a $x-1$. El aumento inicial vale exactamente $M$ y no afecta $x-1$. La dominación sobre $x-1$ hasta el segundo grupo se sigue de $M\gg T^2$. Al inicio del segundo grupo la altura es $A_x+M+N_x(t_e,t_*]$. Hacer allí otras $M$ repeticiones supera a todos los valores intermedios, que crecieron a lo sumo $M$ respecto del fondo. La cadena termina en $k=k_F>x$, fijado en la primera copia para todos los $x$. Las dos variantes dejan en $k$ los niveles de N205.301 y en las demás filas un aumento $\le2M+CT^2$.
* El ganador de la primera copia pasa por $k$ en ambas variantes. Una unidad de diferencia terminal en la segunda copia obliga a que $k$ sea viable y ganador con la unidad extra, incluso si inicialmente se desconocía su acceso. Comparando con el fondo se cancela el conteo común y queda N205.307–309. La constante que acompaña a $A_x$ es independiente de $x$. Por el cono y los relojes compartidos se recuperan todas las alturas relativas.
* Para los déficits se calcula otra versión desde el fondo por cada fila y fecha racional relativa, incluyendo los extremos y el cero. En una ventana limpia antes del corte $M$ repeticiones aportan $f_y+M-1$. Sólo cambia esa fila en el corte. Al superar ambos déficits la respuesta vale $f_y+M-1-\Delta_e(y,t)$. El cálculo anterior fija $f_y$ en ambas copias. Por Tonelli las fechas deterministas relativas no son marcas casi seguramente. La continuidad por derecha y los conos finitos determinan el registro. El mismo suceso de control sirve para todos estos ensayos deterministas, sin costo de probabilidad por el número de palabras.

### 1.3. Torre y ley límite

N201.119–151 y N205.209–228 requieren dos usos distintos del condicionamiento. En el dato actual la medida común buena con punto tiene igual masa $g=m'_i(1-r_i(l))$ en las dos marginales. Dividir por $\max_i m'_i$ da masa $1-\max_i r_i(l)$ y domina cada proyección por su transición verdadera. Se completa con los restos incluso en la última elección del interior y del punto. Una transición observada tras revelar el indicador de éxito puede tener otra ley.

Para una función acotada del dato final, sus esperanzas condicionales en los niveles visitados son martingalas en la historia conjunta porque la longitud de cada transición se fija antes de sortearla. Se completa hasta $j_1$ aun tras un fracaso. El dato final reconstruye los índices saltados por restricción. Desde la historia previa de una tentativa, quitando el evento de haber llegado en pareja y evaluando en las listas completadas, la torre paga $\mathbb E r_i(l)\le Ce^{-d_1 l}$ por N201.61–87. El momento de la longitud fallida queda acotado por
$$
 (1-p)e^{\alpha K}+C\sum_{l\ge K}e^{-d_1l+\alpha(l+1)}<1 .
$$
La minoración de $p$ en N201.92–98 no empeora al aumentar $K$. Primero se escoge $K$ también para las holguras del §1.1, después $\alpha$. El costo de no lograr un intento exitoso es de potencia inversa porque $2/5-1/3>4\eta$. El del fallo de coincidencia en el último relleno se suma como $\sum_{j\ge j_b}Ce^{-d_1(j-j_1)}$. La frecuencia de las listas se usa por separado del producto de intentos.

Desde los datos iniciales independientes las dos leyes condicionales correctas se recuperan al promediar toda la continuación. Se obtiene N205.320–327 por la desigualdad de acoplamiento. El supremo de variación total se puede medir con un álgebra generadora numerable del registro boreliano estándar. Con $n'=n$ se promedia una sola muestra para comparar con la marginal. Para $n\le n'\le2n$ se promedian ambas, sin requerir que el índice superior común sea el índice natural de $n'$. La suma diádica usa la misma caja en todos los tamaños y los límites son compatibles por restricción. La cota es media sobre el **exterior marcado**.

### 1.4. Cambio de precio y test macroscópico

En N205.336–340 se acopla en orden a tiempo $u-b$ para cada punto de integración. Los gradientes iguales en el intervalo de radio $20D$ dan una sola constante aditiva. Quedan cubiertos los conos de ambos destinos y los locales prolongando hasta $u+b$. Para $I,B_{0n}$ basta incluir las filas $i-1,i,i+1$ en $u$ pues las respuestas simples y dobles se leen con los premios futuros crudos y el máximo original, por AK09.19–33. La discrepancia total cuesta $C n^{-d}+CD^2(\sqrt{D\Delta}+e^{-d'D})$, donde $\Delta=|r-s|$. Al elegir $D\asymp\Delta^{-1/10}$ el término algebraico es $O(\Delta^{1/4})$. El piso de $M_n$ controla las normalizaciones. Para N205.342–348 se omite la losa entera como en AK51.12–27 y se paga el fallo en volumen polinómico con Y31. Sólo el test macroscópico vuelve a la ley ordinaria por J85.

## 2. Las dos palabras de N195

En [N195.328–342](integral_factorizar.md), por AK34.17–19, AK37.3–35 y Mecke, $\int S\,d\lambda=1$. Se agota el intervalo de épocas de la única separación con el mismo desempate inferior. Al borrar la marca, $P_i\ge1+P_l$ y $Q_l\ge Q_i$ para $l=i+1$, con $P_i,Q_l$ finitos. La segunda desigualdad usa la integralidad y que el empate habría elegido la fila inferior. Se cumple el evento estricto de AK15.7 y su déficit es $\le1$. El costo del recorte de los cuatro gradientes y del vacío previo de seis filas es $\le C_K(e^{-d_K C/3}+\sqrt{12\tau})$ por AK14.19–30 y AK15.13–19. El vacío se estima condicionalmente fuera de la última unidad antes de insertar. Se obtiene masa al menos $1/2$ fijando primero $C$ y luego $\tau$.

Con ese vacío el testigo se reconoce desde el exterior. No queda la marca virtual de $S$. En las dos mitades los símplices temporales de las palabras de largos $f,g$ cuestan respecto del vacío $\tau^{f+g}/(f!g!)$. Las guardas preservan las demás opciones. En el orden de las tres versiones, restando $L$, recalculé los pares finales de las columnas $i,l$.

* Para N195.344–357 son $(Z+1,Z+1),(Z+2,Z+2),(Z+2,Z+3)$. Las filas competidoras están dominadas por (10) y $L=C+1$. De ahí $(X_0,X_n,d_0,d_n)=(1,1,0,1)$.
* Para N195.359–378 son $(b+1,b+2),(a+1,a+1),(a+2,a+3)$. A $h=1$ se permite el empate antes del sufijo. El margen $L+b=a+C+5$ domina las otras filas y resulta $(h,h-1,1,2)$.

Las dos columnas dan los ganadores terminales al sumar $P_i,Q_l$ respectivamente, incluso si los accesos cruzados faltan. Las traslaciones $(i,u)\mapsto(i,u-\tau)$ y $(i,u)\mapsto(i-1,u-\tau)$ son inyectivas y preservan conteo por Lebesgue. Ponderar por las áreas respectivas $1,h-1/2$ y dividir por $M_n\le C_K$ da las cuotas uniformes de N195.319–326. Las masas en cero y uno de $Z_*$ impiden reemplazarlo puntualmente por su media y el evento $(I,B)=(1,0)$ distingue las leyes con punto de densidades $I/M_n$ y $B/j$. En $2M_n-j=2\int D\,d\lambda$ ese evento solo aporta al menos $\gamma(L,2L+2)$ porque allí $D=1$.

## 3. N249 §§1–2. Todos los átomos y el costo de cada palabra

Para $I>0$ las entradas de AK09.19–33,55 y AK17.3–15 dan $q=d_n-d_0>0$, $x=X_0>0$, $y=X_n\ge0$. El integrando $\min(x,y+s)$ en $[0,q]$ vale $p-(b-s)^+$ con $p=\min(x,y+q)$ y $b=\min(q,(x-y)^+)$. Por casos $x\le y$, $y<x<y+q$ y $x\ge y+q$ resulta $1\le p$, $0\le b\le\min(p,q)$, $I=pq-b^2/2$, $B=b$. Queda ver la suficiencia. Para $W\ge p+q$ uso $W$ como el radio de N249 §2.

**Intervalo de diferencias.** Las diferencias entre las dos ternas objetivo son $0,b,b-q$. Por tanto el primer destino admite las tres versiones si la base derecha menos la izquierda no supera $P_k-P_m+b-q$. El segundo requiere al menos $Q_k-Q_m+b$. El salto garantiza la intersección. Si falta algún acceso cruzado sólo se quita una restricción. Las dos diferencias con sentido desfavorable se acotan por las alturas y los déficits de N249.41–47, de ahí una elección entera de módulo $\le(2C_0+2)W$ aun con empates.

**Verificación constructiva.** Escribo $C=\lceil C_0\rceil$, $A=(4C+10)W$, $d=p+q-b+1$, $j'=2W+2$, $T_0=A+2+j'$. Resto el ancla original $h_k(t)$ y pongo $x_0=\max(h_{a-1}(t-2),h_{a-2}(t-2))$ con esa resta. La primera palabra cuesta exactamente $f=A-x_0+d$ letras. El primer bloque tiene longitud positiva porque $x_0\le CW$. Tras las tres opciones $k,ka,ak$, los niveles de $a,k$ son $A+(0,d,d)$ y $A+1+(0,0,d)$.

Al hacer $(k+1)^{q+1} k (k+1)$ quedan
$$
 h_k=A+2+(0,d-1,d),\qquad h_{k+1}=A+q+3+(0,p-b,d).
$$
Para la segunda componente se usa $d-q-1=p-b\ge0$. Para la tercera, $q\ge1$. La fila $k+1$ supera a $k$ en las tres versiones, incluida una diferencia de exactamente uno en la central. Tras $k+2,\ldots,m$ la base de $m$ es $A+q+3+(m-k-1)$. La subida a $A_R$ cuesta en total, desde el comienzo de la segunda unidad,
$$
 q+3+(m-k-1)+A_R-[A+q+3+(m-k-1)]=A_R-A
$$
letras. Esto incluye $m=k+1$, con camino intermedio vacío. Se termina $m$ antes de volver a tocar $k$. Aunque $k$ pueda luego sobrepasarla, la fila $m$ no cambia sin un anillo propio.

Las $j'$ repeticiones de $k$ dan $T_0+(0,d-1,d)$, las $j'+2-p>0$ de $a$ dejan $T_0+q-b+(0,1,1)$, y el anillo siguiente de $k$ da $T_0+q-b+1+(0,p,p+1)$. La comparación central permite igualdad si $p=1$. Restan sólo repeticiones en $k$ hasta $A_L$. La segunda palabra completa tiene longitud
$$
 g=A_R+A_L-2A+j'-p-q+b .
$$
Se puede fijar $A_L=(12C+40)W$ y $A_R$ por el desplazamiento elegido. Todas las repeticiones son no negativas. Las otras alturas de $J$ quedan $\le(4C+17)W$ por las mismas fórmulas. Fuera de $J$ nada puede aumentar respecto del fondo original, por la guarda derecha congelada y la orientación de los avances. Cada opción competidora gana a lo sumo $(5C+17)W$ sobre su valor inicial y las dos bases dominan ese exceso incluso descontando las alturas originales y los déficits. Las variaciones terminales son $(p,p-b,1,q+1)$ en el orden $X_0,X_n,d_0,d_n$, como se pedía.

**Desintegración.** Para cada $k,m,t$ fijos, al condicionar fuera de $J\times(t-2,t]$ los dos símplices específicos tienen probabilidad $e^{-2\#J}/(f!g!)$. Se paga el vacío de las guardas y de las demás filas en ambas unidades. No se divide otra vez por el volumen de cada símplice ni se carga una potencia de $\#J$ por cada marca. A exterior fijo con probabilidad positiva de $E_{k,m,t}$ se toma un testigo interior para demostrar existencia. La conclusión en el nuevo relleno depende sólo de la palabra, con una ancla anterior común. Se puede evitar elegir mediblemente el testigo tomando el máximo de las probabilidades de las palabras que producen $D$ a exterior fijo, en una lista finita. El factor de la unión sobre $m$ es a lo sumo $W$. Como $f+g\le C' W$ y $\#J\le W+5$, el costo total cabe en $\exp[-C''W\log(2+W)]$.

Como comprobación adicional a la prueba, apliqué la actualización entera en las tres versiones para $1\le p,q\le8$, $0\le b\le\min(p,q)$, $W=p+q$, $C=2$, $m-k\in\{1,2,W\}$, las dos elecciones de signo de altura extrema en las demás filas y tres diferencias de bases. Verifiqué los niveles finales y las dos longitudes en 4 812 configuraciones, 1 608 de ellas de filas contiguas. La uniformidad se sigue de las cuentas anteriores.

## 4. N249 §§3–5. Preparación ordinaria, borrado y traslado

### 4.1. Escalas y banda para J23

La simetría de la etiqueta permite $q\le p$. Fijo $\delta\in(0,\min(1/4,\varepsilon))$, luego $\gamma>0$ que ya sirva en JM3 y un exponente $A_*>2+\delta$ con $A_*\gamma>3+\delta$. Esta $A_*$ es la $A$ de N249.100, distinta de la altura de la palabra. Las constantes de la banda, las uniones sobre el volumen y los umbrales de JM3 se fijan antes del mínimo $K_0$. Pongo $K=\max(K_0,q)$, $S=\lceil K^{3+\delta}\rceil$, $w=\lceil K^{2+\delta}\rceil$, $W=\max(w,p+q)$. La preparación sólo requiere $w$ y el salto de tamaño $q$. El parámetro $p$ puede ser arbitrariamente grande a $K$ fijo.

Para $n\le K^{2+\delta}$ se usan $k=0,m=n$. En cada $-1<t<0$ se congela $[0,n]$ hasta cero, independientemente del pasado a $t$. Esto garantiza los dos déficits cero y los dos accesos cruzados imposibles. AK61.13–27 con cualquier orden $l>2$ da un fallo $O(w^{1-l/2})$ para la condición de alturas, ampliando $C_0$ para absorber el plano. La integral del costo del vacío es $(1-e^{-(n+1)})/(n+1)$. El ensayo en $t=0$ por sí solo habría tenido medida cero.

Para $K^{2+\delta}<n\le K^{A_*}$ escribo $\rho=\log n/\log K$. En AK42.20–45 y AK43.82–111, (Cambio-destino) sólo requiere una banda fija $0<a_1<a_2<1/(2\Theta)$ y el presupuesto de fallos. En particular, AK41.3–35 admite cualquier rango de exponentes positivos fijos y una cantidad polinómica de centros. La pérdida de preparación se elige menor que los tres márgenes de AK43.86. En el paso de AK42.94–98 basta $2^{-l}B\ge1$ y $B\le C S^\Theta$ para que $m_l\le c_* C^{1/\Theta}S$ y el subtramo tenga duración mínima al reducir $c_*$. El exponente $(1/2-\Theta)/\Theta$ de AK43.24 sigue positivo. La suma de costos de los cambios previos usa la potencia inferior $\theta>0$ en AK43.46. Estos pasos no restringen la banda a las escalas utilizadas después para las hijas.

Por (CU) se tiene $w_h\asymp h$ y AK61.5–11 permite el exponente superior $\Theta=1/3+\delta/20$ en los cocientes del reloj. Se reaplican las estimaciones anteriores con ese exponente. Para cada centro $\rho_0\in[2+\delta,A_*]$, la elección de N249.116 verifica
$$
 2\Theta(3+2\delta/3)=2+(4/9+3/10)\delta+\delta^2/15<2+\delta .
$$
Se reducen los intervalos conservando, por ejemplo, $3+\delta/6<a_1\rho<a_2\rho<3+5\delta/6$, y se extrae un recubrimiento finito. Se toman los mínimos de los márgenes y tasas positivas en esa lista. Con $\eta<(a_2-a_1)/2$ queda un índice bueno pese a los redondeos, de altura $\gtrsim K^{1+\delta/18}$. La separación tiene edad mayor que $S$ porque en (Volumen) se puede tomar la pérdida $\epsilon$ también menor que $\delta/(2A_*)$. Por monotonía de $D$, $D(u+S)\ge q$ con probabilidad ordinaria $1-o(1)$ uniforme. No se ha inferido una estimación para un índice individual a partir de una frecuencia sin usar esa monotonía.

### 4.2. Usar el corte aleatorio y borrar

Se recorta primero el volumen polinómico en $K$ de los posibles $(i,u)$ de la separación. Se imponen los alcances de un intervalo de duración $S+2$ y de los dos fragmentos unitarios en posiciones y fechas enteras. En el intervalo central $[\lceil u\rceil,\lfloor u+S\rfloor]$ cada segmento es óptimo para la entrada de equilibrio en su propio extremo final. AK61.29–35 se aplica simultáneamente a todos esos extremos deterministas y a todas las fechas candidatas por unión. El fallo por consulta es $\le C_l K^{-l\delta/3}$ puesto que $S^{2/3}/w\le C K^{-\delta/3}$. Se sube $l$ después de fijar el polinomio. Esto deja $|X(t)-i-cS|,|Y(t)-i-cS|\le w/3$, con $t=u+S$. Las alturas de N249.125 se controlan entre fechas enteras vecinas por monotonía, con AK61.23–27 para cada par a distancia espacial $\le w+5$ y temporal $\le4$. El recorte de $f_{i+1}(u-)$ se paga en todas las marcas del volumen por Mecke y la cola de gradiente. Aplicar esas estimaciones directamente en la separación seleccionada habría sido injustificado.

Los dos elegidos no vuelven a encontrarse, de modo que $k=X(t)<m=Y(t)$ y $m-k\le w$. Como en sus propios destinos ambos déficits son nulos, el salto es $\Delta_F(m)+\Delta_G(k)\ge D(t)$ en el ambiente ordinario. Si falta un acceso cruzado, el salto es infinito. Al borrar el anillo de $i+1$ en $u$ cada altura posterior baja entre cero y $w$ por contracción de los máximos. Los dos déficits propios quedan entre cero y $w$ y se amplía $C_0$ en el requisito de alturas. El salto **se conserva exactamente** porque sus cuatro premios comienzan en $t>u$. La desigualdad $\Delta_F(m)\ge q$ no se necesita en la realización borrada.

Por AK37.10–35, la arista en el fondo borrado tiene $B_{0n}\ge1$ e $I\ge1/2$. El ensayo de AK37.26 es la indicadora de $E(i,u)$ evaluada en ese fondo. Se integra por Mecke, agotando horizontes. Hay una sola separación ordinaria y su éxito tiene probabilidad $1-o(1)$, de donde $2M_n\nu_n(E)\ge1-o(1)$. Esto justifica N249.132–136 sin suponer que la separación subsista en el fondo.

### 4.3. Paso por JM3 y costo final

La consulta estricta $t<0$ se lee por la finitud de los dos déficits propios porque el registro de N205.245 extiende ambos por infinito desde la época terminal inclusive. Los cuatro déficits dan el salto por N249.142. Se restan únicamente términos finitos. Las dos fechas y todas las filas de $J$ quedan dentro de $\Xi_{5S}$ por $|k-i|\le3S$, $m-k\le w$ y $w=o(S)$. Sólo se usan posiciones y fechas relativas, sin pedir que la marca sea una separación. La definición trasladada del evento es idéntica para todos los tamaños.

Con $n_0=\lfloor K^{A_*}\rfloor$ se tiene $5S\le n_0^\gamma$ para $K$ grande. JM3 promediado en los exteriores marcados pierde $\le C n_0^{-\epsilon'}$ al comparar $n_0$ con cualquier tamaño mayor por la misma ley límite. Se transfiere una probabilidad separada de cero **antes** de pagar la palabra. Un error de potencia posterior al costo de la palabra no bastaría.

AK15.173–187 y $I\le m_i^2$ dan la cola uniforme de $I$ bajo $\nu_n$, de modo que se conserva una fracción positiva con $I\le C_*$. Allí $\lambda(E)\ge c M_n/C_*$ y $M_n\ge1/2$. La unión de $6S+1$ desplazamientos de $k$ y la traslación temporal preservan conteo por Lebesgue. Se obtiene N249.150. Para usar (Palabra) basta $E_{k,t}(w)\subseteq E_{k,t}(W)$ porque la condición sobre el salto es la misma y, para cada $k,m$, el conjunto de filas de guarda tampoco cambia. Finalmente $(k,t)\mapsto(k-1,t-1)$ es inyectiva en el dominio de integración. Tonelli y el área prescrita $\ge1/2$ dan N249.155.

En particular, el único costo donde entra el mayor de los dos factores es $CW\log(2+W)$. La suma con $\log(6S+1)$ es a lo sumo
$$
 C_\varepsilon\big((p+q)\log(2+p+q)+\min(p,q)^{2+\varepsilon}\big)
$$
por $\delta<\varepsilon$ y simetría. Esto verifica la mejora de N249 frente a N248 incluso si $p$ crece con $q$ fijo. El soporte discreto es cerrado, y para $b>0$ el cociente es $\le1/b$. Con $b$ acotado sólo puede acumular en cero al crecer $pq$. Es correcta la distinción añadida en N249.166 entre la media condicional de J47 y la ley condicional de J84.

## 5. Dos mejoras propuestas para revisión separada

No son insumos de los dictámenes anteriores.

### 5.1. Ventanas de radio menor que una potencia $\theta/3$

En la banda original de N201 se puede tomar cualquier $0<\gamma<\theta/3$ en JM3. Elijo $\gamma<\lambda_0<\theta/3$, $T=\lfloor n^{\lambda_0}\rfloor$ y $M=\lceil T(\log n)^3\rceil$. Se conservan $T=o(R_{S_{j_1}})$, $T=o(S_{j_1})$, $M=o(B)$ en todas las madres de intento y $n^\gamma\le\delta_0T$. En el control inicial de N205.279 exijo gradientes de módulo $\le(\log n)^2$. Por AK07.88–92 su fallo es menor que toda potencia inversa incluso tras Cauchy–Schwarz e integración en el volumen polinómico. El mismo límite de $48T$ cobros muestra que todas las alturas y los déficits antes acotados por $CT^2$ están dentro de $CT(\log n)^2=o(M)$, usando de nuevo los accesos de N205.287. El ensayo de la fila intermedia mantiene la tolerancia $T^{3/4}$. Se sustituyen los errores $CT^2$ por $CT(\log n)^2$ en las comparaciones de N205.295–318. Las dos palabras deben tener sólo $3M+O(T)$ letras en total. Nada cambia en la torre ni en la ley límite.

### 5.2. Test conjunto con el perfil sobre un compacto

Para $A$ fijo, $b$ en el rango de JM3 y toda función medible $|\Psi|\le1$ del entorno y de un perfil sobre $[-A,A]$, de constante Lipschitz uno en el perfil para la norma uniforme, se obtiene, con algún $d>0$,
$$
 \left|\mathbb E_{\nu_n}\Psi(\Xi_b,B_n^r)
 -\int\mathcal Q_{r,b}(dx)\,\mathbb E_P\Psi(x,B_n^r)\right|\le C_A n^{-d}.
$$
Es una comparación con el perfil actual ordinario. La norma de los tests en la componente de entorno admite cualquier función medible acotada, mientras que la de perfiles exige Lipschitz.

En efecto, la omisión de AK51.12–27 controla simultáneamente todas las filas del compacto ampliado. Se une sobre $O_A(n)$ sitios adicionales en la prueba de los conos, de costo menor que toda potencia inversa. La cota del cambio en el intervalo entre cortes ya se exigía para todas las filas del cono ampliado. Por Y31 y la segunda norma puntual del peso, el error de sustituir por el perfil exterior, truncado a dos en norma uniforme, es de potencia inversa en media marcada. Condicionar en $G_{j_0}$, aplicar JM3 y restaurar el perfil da la comparación con $\int\mathcal Q_{r,b}(dx)\,\mathbb E_{\nu_n}\Psi(x,B_n^r)$.

Queda volver a la ley ordinaria para $F(g)=\int\mathcal Q_{r,b}(dx)\Psi(x,g)$. Aplicando lo recién probado a $Z_* F(g)$, puesto que $Z_*$ es función acotada de $\Xi_b$, y también a $Z_*$ solo, se tiene
$$
 \left|\int B_{0n}F(B_n^r)\,d\lambda-j\,\mathbb E_{\nu_n}F(B_n^r)\right|
             \le C_A n^{-d'} .
$$
Se usó $2I Z_*=B_{0n}$ y $\mathbb E_{\nu_n} Z_*=j/(2M_n)$. Para usar (Unidad), interpolo el perfil en una malla de $O_A(n^{1/4})$ sitios de paso $O(n^{-1/4})$ con cero y extremos cubiertos por fuera. El test $F_m$ que resulta tiene suma de costos en alturas $\le C_A n^{-1/4}$ incluyendo el ancla. La media ordinaria de $|F-F_m|$ cuesta $O_A(n^{-1/16})$ por el control Hölder de orden $1/4$ de AK16.60–68. Para la media marcada aplico AK17.117–122 a $|F-F_m|/2$ con $l=\lceil\log n\rceil$. El test tiene costo Lipschitz acotado según $A$ en la métrica de AK17 porque depende sólo de la restricción a $[-A-1,A+1]$ y es acotado. El costo es $O_A(l^3(n^{-1/16}+l n^{-1/2})+e^{-dl})$, de potencia inversa. El mismo control vale con peso $B_{0n}\le2I$. Aplicar (Unidad) al test interpolado y retirar la malla prueba la afirmación. Si además se usa la tasa de potencia para el perfil ordinario de [N245 §4](../alternativas/potencia.md), se lo puede sustituir por el browniano bilateral de varianza $\chi(r)$ con una pérdida de exponente.

## 6. Versiones cotejadas

Las fechas son de Chile continental, con UTC−3. Las huellas directas de los textos principales son las siguientes.

~~~text
N195  2026-12-15 00:02:59  0868097f2fb702d4b7ba3d719c50dd310e7715c40f90496c58a693d6d640ce6c
N205  2026-12-15 00:29:53  6ddede33644b23764e6bc0f243015cac907d8957f15e7a68c7481d799172e83b
N248  2026-12-15 01:24:09  628926905d2b042e84131b739652077896af6faf18f439eb006de96534c419c1
N249  2026-12-15 01:29:02  6f049e30f8296d14602b4550fd8f9fd11289797c80b469769d4ab9a6e28a14da
~~~

La huella SHA-256 de las filas siguientes de [VERSIONES.tsv](../VERSIONES.tsv), cuatro columnas con tabuladores, UTF-8 y un LF por fila en el orden listado, es b25d8e2ee87a3fd73fa4031dd9e7e14e9bfb4b27dd9571a5b90efe0305cdaf2b. Comprobé las huellas de los archivos contra esas filas.

~~~text
N017 N019 N031 N036 N053 N055 N058 N059 N068 N071 N107
N111 N116 N122 N126 N128 N129 N131 N133 N134 N135 N143
N148 N168 N192 N193 N195 N199 N201 N205 N245 N248 N249
~~~
