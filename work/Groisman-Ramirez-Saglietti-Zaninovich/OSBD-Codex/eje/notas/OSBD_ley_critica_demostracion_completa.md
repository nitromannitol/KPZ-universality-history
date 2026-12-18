# La ley límite de OSBD en la ventana crítica

El defecto de Poisson LPP y su efecto sobre la altura y el campo

KPZ UNIVERSALITY · 9 DE DICIEMBRE DE 2026

[Índice de las notas](00_Indice_OSBD.md)

---

En el acoplamiento de relojes de Poisson de tasa uno, sea $L=L(t,k)$ el máximo libre de una cadena en $k$ filas hasta el tiempo $t$, y sea $h_G(t,k)$ la altura de la deposición balística unilateral con perfil inicial $G$. Denotamos por $F$ el perfil plano y por $S$ el de semilla. Definimos

$$
E_k=L-h_F,\qquad \ell=t/k,\qquad Q=k/\ell,\qquad
 g=t+2\sqrt{tk},\qquad \sigma=\sqrt\ell\,k^{1/3}.
$$

**Teorema.** Bajo los resultados del proyecto identificados en las referencias, para $k=t^{a+o(1)}$ y $2/3<a<1$ se tiene

$$
\tag{I}
  E_k/Q\xrightarrow{\,L^1\,}\kappa_\infty,\qquad
  \kappa_\infty=\frac{1}{\varphi+s_*}=0.4562340729\ldots,\qquad
  \varphi=\frac{1+\sqrt5}{2},\qquad s_*=\frac{9\sqrt3}{4\pi}-\frac23 .
$$

En particular, si $k/t^{9/13}\to\beta\in(0,\infty)$ y $S\le G_t\le F$, la ley puntual es

$$
\tag{II}
 \frac{h_{G_t}(t,k)-g}{\sigma}\ \Rightarrow\
     W-\kappa_\infty\beta^{13/6},\qquad W\sim{\mathrm{TW}}_{\mathrm{GUE}}.
$$

Sean $B_n^G$ los campos reiniciados en las coordenadas y con el centrado afín de [M, (14.5)–(14.6)]. Si $K_n/T_n^{9/13}\to\beta$, en el acoplamiento del campo libre con el paisaje dirigido $\mathcal{L}$ de [M, Prop. 14.14], para todo compacto $\mathcal{C}\subset\{(x,u;y,v)\in\mathbb{R}^4:u<v\}$ vale

$$
\tag{III}
 \sup_{\substack{(x,u;y,v)\in\mathcal{C}\\S\le G\le F}}
 \left|B_n^G(x,u;y,v)-\mathcal{L}(x,u;y,v)
       +\kappa_\infty\beta^{13/6}(v-u)\right|\xrightarrow{\mathbb{P}}0 .
$$

La potencia de $\beta$ viene de la identidad $Q/\sigma=(k/t^{9/13})^{13/6}$. La pérdida tiene signo negativo en la altura porque imponer las visitas reduce el máximo. En el campo, la pérdida es proporcional a la duración $v-u$ de cada rectángulo.

**El paso decisivo.**

La ley de Palm determina cuánto cuesta a la cadena libre visitar una sola fila que había omitido. La dificultad es que visitar varias filas en un mismo desvío puede costar menos que la suma de las reparaciones. Para obtener la cota inferior, en una caja de $m\asymp M\ell$ filas localizamos todas las visitas relevantes de un competidor de déficit acotado. Entre dos obligaciones retenidas hay una marca que el competidor y la geodésica libre comparten. Cortar en esas marcas hace aditivos los déficits de los arcos que las contienen. El orden de los límites permite que la cota de déficit crezca con $M$.

## Índice

- [1. Núcleo de los tres relojes y comienzo de un puente largo](#apartado-1)
- [2. Condicionar al verdadero suceso de omisión](#apartado-2)
- [3. El corte seleccionado y la continuación de la supervivencia](#apartado-3)
- [4. Control del costo de insertar una fila](#apartado-4)
- [5. Un pegado que da la cota superior con la constante de Palm](#apartado-5)
- [6. Concentración de los costos en la cadena canónica](#apartado-6)
- [7. Retornos en las cajas de altura proporcional a la pendiente](#apartado-7)
- [8. Costo inferior de las obligaciones centrales en una caja](#apartado-8)
- [9. Del rectángulo determinista a los extremos elegidos por el camino](#apartado-9)
- [10. Ley de la altura y convergencia del campo crítico](#apartado-10)
- [Manuscritos y referencias](#apartado-11)

**Resultados de partida.**

Se utilizan la representación gráfica, las comparaciones estacionarias y el remuestreo de puentes de [M], las identidades de inserción y del proceso de tres relojes de [P], las cotas ponderadas de [C], el conteo de saltos de dos sin pérdida logarítmica de [U], y la convergencia conjunta del LPP de uno y dos caminos de [D], incluidos los extremos coincidentes. Los conectores del campo emplean [E,N]. Estos resultados se invocan con su referencia en el paso correspondiente.

**Convenciones para la prueba.**

Fijamos la cadena canónica por la regla de desempate de [M,2]. Para una fila $r$ que ella omite, $c_r$ es la diferencia entre el máximo libre y el mejor peso que puede lograrse visitando $r$. Si $r$ está vacía fijamos $c_r=0$ en los enunciados de medias. La probabilidad de alguna fila vacía está acotada por $ke^{-t}$ en el rectángulo global. En las sumas marcadas escribimos también $\mu=Q$. Las referencias a la numeración de la nota del 9 de diciembre corresponden a [V].

**Los tres relojes en un corte.**

Borrada $r$, sea $\sigma_r$ el último maximizador de la suma de los perfiles de prefijo y sufijo según [P, §1]. Desde ese corte se lee cada lado hacia su extremo. $P,Q$ son los dos contadores de perfil de ese lado y $N$ es el reloj de la fila borrada. El uso de $Q$ como contador queda restringido a las fórmulas locales. Ponemos

$$
T_NQ(u)=\sup_{0\le v\le u}\{Q(v)+N(u)-N(v)\},\qquad
 I=T_NQ-Q,\quad J=P-T_NQ,\quad W=I+J=P-Q.
$$

La supervivencia hasta $u$ exige $J\ge0$ en $[0,u]$. La marca del corte que hace descender el sufijo se excluye de los dos procesos laterales. Por [P, Lemas 1 y 6] esto produce la unidad adicional en el costo futuro. Denotamos por $\mathcal{S}(N)$ los tiempos de las marcas de $N$.

<a id="apartado-1"></a>

## 1. Núcleo de los tres relojes y comienzo de un puente largo

Usamos la identidad (B1) de [V, Lema 3.1]. Se obtiene en [P, Teorema 14, pp. 9–10] multiplicando por el cambio de tasas de los relojes $P,Q$ y extrayendo el coeficiente de $\lambda_P^{m_1}\lambda_Q^{m_2}$. En el primer término, el número de saltos del tercer paseo es $Y_3(t)$ y el factor $1+\lambda_Q+\cdots+\lambda_Q^{Y_2(t)-Y_3(t)}$ selecciona exactamente $Y_3(t)\le m_2\le Y_2(t)$. El segundo término lleva un factor $\lambda_Q$ adicional y el origen de los dos primeros paseos se reduce en uno.

**Proposición.**

Sean $H\to\infty$, $n\ge n'$, $n/H,n'/H\to1$. Dados $P_H=n$, $Q_H=n'$ y la supervivencia hasta $H$, la ley de los tres relojes hasta cualquier $T$ fijo converge en variación total a la transformada por $h(i,j)=(j+1)(j+2i+2)$ desde el origen. Se permite $n=n'$. La supervivencia implica el orden de $P,Q$, de modo que partir de los puentes ordenados da la misma ley condicional.

**Prueba.**

Sea $p_H(v)=e^{-H}H^v/v!$ y $\Delta(z)=\prod_{i<j}(z_i-z_j)$. Desde $o=(0,0)$ el segundo término de (B1) desaparece. Al pasar al orden estricto mediante $(2,1,0)$, Karlin–McGregor da para el denominador $K_H(o;n,n')$ la suma de

$$
B_H(z)=H^{-3}\Delta(z)\prod_{b=1}^3 p_H(z_b)
$$

sobre $z_1=n+2$, $n'+1\le z_2\le n+1$, $0\le z_3\le n'$. En particular, esta suma es al menos $\exp[-o(H)]$ por el solo punto $(n+2,n'+1,n')$ y la fórmula de Stirling.

Fijemos una trayectoria viva hasta $T$ con $x=P_T$, $y=Q_T$ y estado $(i,j)$. La identidad $i+j=x-y$ vale trayectoria por trayectoria. Por eso el primer término de $K_{H-T}((i,j);n-x,n'-y)$ se suma sobre *el mismo dominio* en las variables $z$, con posición final $z-y(1,1,1)$; en el segundo término la posición es $z-(y+1)(1,1,1)$. Se omiten los puntos con última coordenada trasladada negativa. Los orígenes respectivos en orden estricto son $u^+=(i+j+2,i+1,0)$ y $u^-=(i+j+1,i,0)$; si $i=0$ el segundo determinante es cero.

Para cualquiera de estos orígenes $u$ con coordenadas distintas y $c=y$ o $y+1$, el peso del punto final $v=z-c(1,1,1)$ es

$$
(H-T)^{-|u|}\,\Delta(z)Q_u(v)\prod_{b=1}^3 p_{H-T}(z_b-c),
 \qquad
 \det[(v_b)_{u_a}]=\Delta(v)Q_u(v).
$$

Aquí $(v)_d$ es el factorial descendente. El polinomio simétrico $Q_u$ tiene grado $|u|-3$ y su parte homogénea superior vale $\Delta(u)/2$ en $(1,1,1)$ por la fórmula de Weyl [P, p. 7]. Para cualquier sucesión de puntos con $z_b/H\to1$, el cociente de este peso por $B_H(z)$ tiende a $\Delta(u)/2$. En particular $p_{H-T}(z_b-c)/p_H(z_b)\to1$. Para justificar la suma basta restringir primero a $z_3\ge(1-\eta)H$ con $\eta>0$ fijo. En este conjunto los cocientes factoriales y el polinomio reescalado difieren de sus límites en $O_{u,c,T}(\eta)+o(1)$, pues $z_1/H,z_2/H\to1$. Fuera de él cada suma está acotada por un polinomio en $H$ multiplicado por $e^{-c_\eta H}$, usando la cola de Poisson de la tercera coordenada. Es despreciable frente al denominador anterior. Se envía $\eta\downarrow0$. Este argumento conserva el intervalo de suma de $z_2$ incluso cuando contiene un único entero.

Al restar resulta el cociente $[\Delta(u^+)-\Delta(u^-)]/2=h(i,j)/2$. La densidad de la trayectoria inicial es el cociente de núcleos multiplicado por el indicador de supervivencia hasta $T$. El límite integra uno por armonicidad de $h$ y $h(o)=2$, así que el lema de Scheffé da la convergencia en variación total.

**Denominador para retirar las paredes.**

Si además $n'\ge H-A\sqrt H$ para algún $A$ fijo, el término $z_2=n'+1$, sumado en $z_3$, da

$$
\frac{K_H(o;n,n')}{p_H(n)p_H(n')}
 \ \ge\ c H^{-3}\,\mathbb{P}\{\operatorname{Poi}(H)\le n'\}
 \ \ge\ c_A H^{-3}.
$$

Se usó $\Delta\ge 2$ y los cocientes $p_H(n+2)/p_H(n)$ y $p_H(n'+1)/p_H(n')$ son de orden uno. Condicionar además al orden sólo aumenta esta probabilidad de supervivencia. La hipótesis adicional debe verificarse en los datos retenidos, por ejemplo mediante una dominación inferior de los dos perfiles en los intervalos completos. Las pendientes $n/H,n'/H\to1$ por sí solas admiten $n=n'=\lfloor H-H^{3/4}\rfloor$; allí la supervivencia implica $N_H\le n$ y su probabilidad condicionada a los puentes cae como máximo $e^{-c\sqrt H}$.

**Oscilación de los dos puentes.**

Para el control de oscilación de [V, Lema 3.2] se trata separadamente la palabra de saltos y sus tiempos, que son los *estadísticos de orden* de una muestra uniforme y son independientes de la palabra. Para un puente simple con $u+1$ signos positivos y $v$ negativos, $u\ge v$, hay exactamente $u+1-v$ posiciones de rotación estrictamente positivas, contadas con multiplicidad. Una rotación buena uniforme de una palabra uniforme tiene ley uniforme en las palabras positivas; al retirar el primer signo positivo queda el puente débilmente positivo con $u,v$ signos. Restar la cuerda hace al puente periódico y cualquier rotación aumenta su norma suprema a lo sumo por dos. La oscilación respecto de la cuerda en la palabra libre se acota mediante dos funciones de distribución empíricas independientes para los dos grupos de signos y DKW. El retiro del primer signo cuesta una constante absoluta. Finalmente, DKW para la muestra temporal de tamaño $u+v$ restituye el parámetro físico con la cola gaussiana indicada, pues $u+v\le 4H$.

<a id="apartado-2"></a>

## 2. Condicionar al verdadero suceso de omisión

Hay una versión del núcleo que permite conservar toda la condición de omisión posterior a las ventanas. En particular, para identificar el límite de Palm de los relojes en un compacto no se necesita una estimación de la probabilidad de continuación ni una cota inferior uniforme de la supervivencia de cada puente.

**Lema de punto terminal.**

Sea $K_H^{b}((i,j);n,n')$ la probabilidad de sobrevivir hasta $H$ con $P_H=n$, $Q_H=n'$ e $I_H=b$ cuando el estado inicial es $(i,j)$. Del origen sólo son posibles $0\le b\le n-n'$; el otro estado terminal es entonces $J_H=n-n'-b$. Para todo $T$ fijo la ley de los tres relojes en $[0,T]$ dados esos datos converge en variación total a la transformada por $h$ si $n/H,n'/H\to1$, uniformemente sobre $0\le b\le n-n'$.

**Prueba.**

En la prueba de [P, Teorema 14] se toma el dato terminal $F(i',j')=\mathbf{1}_{\{i'=b\}}$ en vez de $F=1$. En el primer determinante del semigrupo queda un único peso $\lambda_Q^{Y_2-Y_3-b}\mathbf{1}_{\{Y_2-Y_3\ge b\}}$ (el tercer reloj sigue a tasa $\lambda_Q$ y se deja $\lambda_N=1$). Por extracción, $Y_2=n'+b$ y $Y_3\le n'$. En el segundo, el factor adicional $\lambda_Q$ da $Y_2=n'+b-1$, $Y_3\le n'-1$. Así, al pasar a orden estricto, el único cambio en la demostración precedente desde el origen es fijar $z_2=n'+b+1$. Desde la trayectoria viva a tiempo $T$, $y=Q_T$, las dos traslaciones siguen siendo $z-y\mathbf{1}$ y $z-(y+1)\mathbf{1}$. El punto $(n+2,n'+b+1,n')$ es estrictamente ordenado, incluso para $b=0$ o $b=n-n'$, y contribuye al menos $\exp[-o(H)]$ uniformemente en $b$ por Stirling. Todos los argumentos de cola y las razones de Vandermonde ya demostrados se aplican a cada sucesión admisible de $b$. Por Scheffé y el criterio secuencial queda probada la afirmación.

**Aplicación física a los dos lados.**

Reténgase primero $r/k\in[\delta,1-\delta]$ y tómese $H=\lceil\Lambda^2\rceil$. Condiciónese en los exteriores de los perfiles de [M, Prop. 8.2] en el último maximizador, y en los incrementos de los dos relojes de la fila ausente *fuera* de las dos ventanas. Dentro quedan dos pares independientes de puentes ordenados condicionados por las líneas inferiores ($V_-,V_+$) y dos Poisson ordinarios independientes. Los incrementos de estos dos últimos después de $H$ se midieron desde $H$; sus totales hasta $H$ se dejan libres. En consecuencia, la condición completa de omisión es la supervivencia a ambos lados hasta $H$, multiplicada por un indicador de los estados terminales y de los exteriores: la evolución tras $H$ se reinicia exactamente con esos estados. No se está presuponiendo independencia entre los eventos de continuación y esos estados.

Se retienen los datos con cortes localizados, $|n-H|+|n'-H|\le C(\sqrt{H\Lambda}+\Lambda)$ a cada lado y con cada pared inferior bajo el mínimo de los extremos de la línea superior en su propia semiventana. Son datos exteriores mensurables. La monotonía de los contadores hace que $V_-=V_+=1$ para todos los puentes en esos datos. La suma *incondicional* sobre filas interiores de las probabilidades de fallo es $o(k/\ell)$, como en la prueba del primer reloj en la nota del 8 de diciembre. Para verificarlo se usa [M, Lemas 9.2 y 10.3]: con excepción $O((kt)^{-30})$ por fila el corte está en una ventana determinista de semiancho $u_r\le C_\delta\ell k^{3/4}\sqrt\Lambda$ y cada incremento en una semiventana es a lo sumo $2H+1$. Si alguna pared excede el mínimo de los dos extremos, la línea superior realizada dista de ella a lo sumo $d=4H+4$ en algún punto de esa ventana ampliada por $H$. En [M, Lema 5.10] el tiempo inicial es comparable a $q\ell$ con $q$ el número de filas del perfil, comparable a $k$. Por tanto la probabilidad por fila es

$$
C_\delta\frac{d^3+d^2(u_r+H)}{k\ell^{3/2}}+O((kt)^{-30}).
$$

Sumando sobre los dos perfiles y las filas se obtiene $O_\delta(\Lambda^C(k^{3/4}/\sqrt\ell+1))=o(k/\ell)$ para $a>2/3$. Aquí $d$ está muy por debajo del umbral $c\sqrt{q\ell}\,q^{-1/6}$ de ese lema. La regularidad de extremos da $n/H,n'/H\to1$ en ambas semiventanas, como se necesita.

Sin las paredes y con los exteriores así retenidos, desintegrar además por $(I^-_H,I^+_H)$ y por las dos supervivencias hasta $H$ da el producto de las dos leyes del lema de punto terminal. En efecto $J_H^\pm=n_\pm-n'_\pm-I_H^\pm$, por lo que los pesos de continuación sólo seleccionan términos de la mezcla. El error uniforme en variación total de cada término respecto del producto de dos transformadas independientes por $h$ es $o(1)$. Finalmente la cota inferior de [U] para las omisiones en el intervalo considerado da una normalización de orden al menos $k/\ell$. Queda probado el límite de Palm en cada ventana fija para $O_r$ completo, aun cuando una probabilidad individual de continuación o de supervivencia sea muy pequeña.

<a id="apartado-3"></a>

## 3. El corte seleccionado y la continuación de la supervivencia

Escribimos $D=\sqrt\ell$, $\Lambda=\log(2+kt)$, $H_1=K_1\ell\Lambda$, $H_0=2H_1$. Las estimaciones siguientes son uniformes si $r/k\in[\delta,1-\delta]$, bajo $k=t^{a+o(1)}$, $2/3<a<1$. Se pueden probar a lo largo de cada subsucesión donde $r/k$ converge. En un lado del último maximizador $\sigma_r$ escribimos $P,Q,N$, $W=P-Q$, $J=P-T_N Q$. Tanto $P$ como $Q$ son crecientes al leerlos desde el corte y $N$ es independiente del entorno privado. $S_b$ significa supervivencia hasta $b$. El tiempo terminal de un lado se denota por $b_*$.

**El problema con el condicionamiento.**

Que $P$ domine los incrementos de un Poisson estacionario independiente de $N$ no da una estimación de ruina para dos Poisson independientes después de condicionar en todo el entorno privado. La trayectoria de servicio puede haber quedado determinada. Además el origen físico del intervalo es el maximizador de ese entorno. Sustituimos ese paso del Lema 3.4 por una desigualdad sobre los incrementos de servicio que es medible en los datos exteriores de $H_1$.

**Regla para la masa de Palm.**

Sea $\mathcal{D}_b$ la información de [M, Def. 8.1], incluyendo el corte. Para un evento $A\in\mathcal{D}_{H_1}$,

$$
\mathbb{P}(A,S^-_{H_1},S^+_{H_1})\le C\ell^{-1}\mathbb{P}(A)+o(\ell^{-1}).
 \tag{P1}
$$

En la separación y regularidad terminales se obtiene por [M, Prop. 8.2] y [C, Prop. 4 y (10)] con costo de orden cero. Para descartar el resto se aplican los mismos eventos diádicos de [C, p. 6] hasta $H_1$, sustituyendo $O_r$ por $S^-_{H_1}\cap S^+_{H_1}$, que implica la supervivencia en las dos ventanas cortas que se usan en cada nivel. Los dos extremos del intervalo de localización están a distancia $O(\ell k^{3/4}\sqrt\Lambda)$ del tiempo característico. El error por fila es $O_\delta(\Lambda^B k^{-1/4}/D)=o(\ell^{-1})$, pues $D=o(k^{1/4-c})$ para algún $c>0$. El mismo argumento vale para $H_0$ o cualquier múltiplo fijo de $H_1$. El control se aplica a la masa con supervivencia. El fallo incondicional de la separación terminal por sí solo no viene estimado a ese orden.

**Una estimación elemental de Poisson.**

Si $Z$ tiene tasa $1+4b/D$ o mayor, con las tasas acotadas y $b>0$ fijo, para $A=A_b$ suficientemente grande se tiene con probabilidad $1-o(1)$

$$
Z(v,u]\ge(1+3b/D)(u-v)-AD\log(2+v/\ell)
 \quad(H_1\le v\le u).
 \tag{P2}
$$

Para un Poisson de tasa uno vale la cota superior con pendiente $1+b/D$ y el mismo error positivo. En efecto, se divide el eje en bloques de longitud $D^2$. En el bloque $j$ el máximo de la oscilación compensada supera $AD\log(2+j)/4$ con probabilidad $O((2+j)^{-3})$ por la martingala exponencial a parámetro de orden $1/D$. Para el incremento desde el final de ese bloque hasta cualquier tiempo posterior se usa la misma martingala, ahora para el paseo compensado por la pendiente con margen $b/D$. La probabilidad es de nuevo $O((2+j)^{-3})$. Se suman los bloques desde $j\asymp H_1/\ell\to\infty$. Permitir todos los inicios de un intervalo físico de longitud $O(t)$ con error uniforme $AD\Lambda$ tiene probabilidad de fallo $O((kt)^{-B})$, aumentando $A$ en función de $B$.

**Servicios en una ventana macroscópica corta.**

Fijemos un error $\eta>0$ y tomemos $T=\varepsilon\ell k^{2/3}$, con $\varepsilon$ pequeño fijo. Fuera de una probabilidad a lo sumo $O(\eta)+o(1)$ se cumplen las siguientes desigualdades, con $A,b>0$ absolutos, $b$ suficientemente pequeño:

$$
P(v,u] \ge(1+3b/D)(u-v)-AD\log(2+v/\ell)
                 \qquad (H_1\le v\le u\le T/2),\tag{P3}
$$

$$
P(v,u] \ge(1+3b/D)(u-v)-AD\Lambda
                 \qquad (T/4\le v\le u\le b_*),\tag{P4}
$$

$$
W(v) \ge 4AD\log(2+v/\ell)
                 \qquad (H_1\le v\le T/2),\tag{P5}
$$

$$
W(v) \ge 4AD\Lambda \qquad (T/4\le v\le b_*).\tag{P6}
$$

Todos los eventos escritos son $\mathcal{D}_{H_1}$-medibles. Damos los detalles que permiten usar (P1).

Para (P4) se usa la comparación estacionaria inferior de la primera nota (Lema 3.1 de la versión 1). Para $q$ filas el perfil desde cero domina en incrementos a una salida de tasa $1+1/(4D)$ hasta tiempo $2q\ell$, salvo $O((kt)^{-B})$ en el interior. En efecto, en la fórmula variacional estacionaria se comparan las entradas positivas $z$ con una entrada $-4q\ell$. Para $z\le s\le 2q\ell$ la diferencia de formas a favor de esta última es al menos $cqD$, pues $\sqrt6+\sqrt2<4$. Las cotas uniformes de forma de [M, Lema 13.3] y las de Poisson dan la comparación (el error $O((D\sqrt q+q)\Lambda)$ es $o(qD)$, pues $\sqrt q,D\gg\Lambda$). La desigualdad cuadrangular transfiere la comparación a los incrementos del perfil con origen fijo. Por reflexión, toda la parte futura del servicio $P$ está en el dominio de esta dominación, dado que $t-\sigma_r\le2(k-r)\ell$ con probabilidad $1-o(1)$. Se usa la versión física uniforme de (P2), y se formula el evento final en términos de $P$. En la ventana centrada de longitud $T$, ambos perfiles dominan análogamente una tasa $1+1/(4D)$; sus cocientes de conteos por $T$ son $\ge1+4b/D$ eligiendo $b$ pequeño. La unión sobre los orígenes físicos se paga por $T/\ell\gg\Lambda$. La misma comparación en $H_0$ da ambos conteos $\ge H_0$ fuera de probabilidad $O((kt)^{-B})$ si $K_1$ es suficientemente grande.

En $T$, los extremos $n,n'$ cumplen $0\le n-n'\le C_\eta\sqrt T$ fuera de un error $O(\eta)$, por convergencia del perfil centrado y localización del maximizador en la escala KPZ. Por [M, E4], en un compacto que lo contiene las brechas entre las dos líneas de cada perfil son $\ge c_\eta\sigma_{t,k}$ con excepción $O(\eta)$. La tensión del módulo de continuidad de las primeras líneas tras sustraer su tangente permite escoger $\varepsilon$ para que la cuerda diste de estas líneas menos de $c_\eta\sigma_{t,k}/4$ en esa ventana. Quedan así unas paredes exteriores distantes de las cuerdas. El Lema 3.2 de la nueva nota da una probabilidad de aceptación de al menos $1/2$ al imponerlas en la desintegración. Estos últimos requisitos pueden imponerse sobre las cuerdas y las paredes, que sí pertenecen a $\mathcal{D}_T$.

Sea $\rho=(n+n')/(2T)$. En $[0,T/2]$, [M, Lema 7.1] domina el puente por la ley del par de Poisson de tasa común $\rho$ condicionado por la transformada de Doob $h_2(W)=W+1$, con un factor de densidad $C\exp(C_\eta W_{T/2}/\sqrt T)$, salvo una masa $O(Te^{-cT})$. En el término de excepción se corta, por ejemplo, en $P(T/2)>3n/4$ para acotar el denominador $n-P(T/2)+1$. La densidad proviene de inclinar las dos tasas en sentidos opuestos; los términos cuadráticos del logaritmo de la densidad tienen signo favorable. El factor mostrado tiene segundo momento acotado uniformemente: por reflexión, la masa de $W_u=d$ bajo $h_2$ es $(d+1)(p_u(d)-p_u(d+2))$, donde $p_u$ es el núcleo del paseo simétrico continuo. Equivalentemente, condicionado en el número de saltos, la diferencia de las dos masas binomiales aporta un factor $O((d+1)/(1+\#\mathrm{saltos}))$, dando colas gaussianas en escala $\sqrt u$ hasta $d$ de orden $u$ y colas de Poisson después. El proceso superior $P$ tiene intensidad de salto $\rho(W+2)/(W+1)\ge\rho$. Puede, por tanto, acoplarse con un Poisson inferior de tasa $\rho\ge 1+4b/D$. (P2) y Cauchy–Schwarz dan (P3), uniformemente en los extremos retenidos.

Para (P5), bajo la misma transformada, $1/(W+1)$ es superarmónica (armónica fuera de cero) y su media a tiempo $v$ es la probabilidad de supervivencia hasta $v$ del paseo simétrico, a lo sumo $C/\sqrt v$. El muestreo opcional da

$$
\mathbb{P}^{h_2}\{\inf_{u\ge v} W_u\le z\}\le C(z+1)/\sqrt v.
$$

Tomando $v=2^jH_1$, $z=4AD\log(2+2v/\ell)$ y sumando, se obtiene $O(\log\Lambda/\sqrt\Lambda)=o(1)$, antes de Cauchy–Schwarz. También se obtiene $W(H_0)>2D\Lambda^{1/4}$ con probabilidad $1-o(1)$ en los datos retenidos. La transferencia y luego $\eta\downarrow0$ permiten usar este último dato para separar los extremos en la aplicación del Lema 3.1.

Por último (P6) se deduce de la estabilidad de los caminos con déficit $o(\sigma_{t,k})$ en [M, Lema 14.11 y Prop. 14.14], aplicada al rectángulo sin la fila $r$. Si $W(v)\le4AD\Lambda$ para $v\ge T/4$, concatenando los dos máximos en el corte $\sigma_r+v$ se construye una cadena de déficit $O(D\Lambda)=o(\sigma_{t,k})$ que cruza la misma fila a distancia al menos $\varepsilon\ell k^{2/3}/4$ de un cruce maximizador. Tras extraer subsucesión, ambos grafos completos convergerían a la única geodésica entre los extremos deterministas. Sus cruces de ese nivel interior coincidirían en la escala transversal. Esta justificación controla también los puntos fuera de cualquier compacto transversal prefijado. Los saltos de borde en la identidad entre $W(v)$ y el déficit alteran la comparación a lo sumo en una unidad.

**Continuación del proceso reflejado.**

En $S_{H_1}$, la identidad de reflexión, válida para $u\ge H_1$, es

$$
J(u)=\min\left\{ J(H_1)+P(H_1,u]-N(H_1,u],   \inf_{H_1\le v\le u}\big[W(v)+P(v,u]-N(v,u]\big]\right\}.
 \tag{P7}
$$

Consideremos el evento superior para $N$ de (P2) después de $H_1$. Tiene probabilidad condicional $1-o(1)$ dado el entorno privado y ambos trozos de $N$ hasta $H_1$. Si $H_0\le u\le T/2$, el primer término es al menos $2bH_1/D-2AD\log(2+H_1/\ell)$ y el segundo supera $2AD\log(2+H_1/\ell)$ por (P3),(P5). Para $u>T/2$, los términos con $v\ge T/4$ se controlan por (P4),(P6), pues $\log(2+v/\ell)\le\Lambda$. Para $v<T/4$ se parte el incremento en $T/2$. El margen de deriva de la primera parte es al menos $bT/(2D)$, que domina $AD\Lambda$ y los errores de la segunda parte. Se trata del mismo modo el término originado en $H_1$. En consecuencia, todos esos términos exceden cualquier $R$ fijo para $t$ grande. Aplicando (P1) al fallo de los datos exteriores y usando la independencia sólo para el Poisson $N$ posterior a $H_1$, se obtiene, para cada lado,

$$
\ell\,\mathbb{P}\big(S^-_{H_0},S^+_{H_0},                 \inf_{H_0\le u\le b_*} J(u)\le R\big)\longrightarrow0 .
 \tag{P8}
$$

Esto demuestra el Lema 3.4 y también la parte posterior a $H_0$ de la Proposición 4.1.

**La desintegración de Palm.**

En $H_0$ se imponen las cuerdas y la separación con constante fija suficientemente grande. La masa terminal perdida con supervivencia es $o(1/\ell)$ por la prueba de (P1). Los dos conteos de extremos en cada lado cumplen $n/H_0,n'/H_0\to1$, $n'\ge H_0$ y $n-n'\to\infty$ en esta masa, usando (P1) en $H_1$ para el dato $W(H_0)$. Con extremos así, en (B1) desde cero se puede fijar $z_2=n'+1$ y sumar $z_3\le \lfloor H_0\rfloor$; el determinante contiene el factor $H_0^{-3}\Delta$, con $\Delta\ge1$. Las razones de masas Poisson a distancia a lo sumo dos están acotadas por abajo. Después de dividir por las masas de los extremos y condicionar al orden se obtiene una cota inferior $cH_0^{-3}$ para la supervivencia de un lado. El error de evitar las líneas inferiores, de orden $(kt)^{-B}$ antes de condicionar, sigue siendo $o(1)$ tras dividir. Dados los exteriores, las leyes de ambos lados son producto. El límite de los puentes del Lema 3.1 es el mismo para toda sucesión de extremos en el conjunto retenido; por contradicción subsecuencial su error en variación total desaparece también bajo la mezcla. Como $\sum_{r\in I}\mathbb{P}(O_r)\ge c_\delta k/\ell$ por el conteo de saltos de dos filas de [U], (P8) permite cambiar la supervivencia finita por la omisión canónica en la normalización y en el numerador para todo funcional acotado. Se obtiene el Teorema 2 con la corrección de la continuación anterior.

<a id="apartado-4"></a>

## 4. Control del costo de insertar una fila

Escribimos $S_u=\{\zeta>u\}$, $W=I+J$, $F(i,j)=i+j+1$ y $h(i,j)=(j+1)(j+2i+2)$. Bajo la ley $\mathbb{P}^{h_2}$ los dos relojes exteriores de igual tasa están condicionados al orden; el tercer reloj sigue siendo independiente. En $S_u$ la densidad con respecto a los relojes independientes desde el origen es $F(I_u,J_u)$. Aquí $h_2(w)=w+1$.

**Identidad de Poisson.**

Con tasas exteriores $a,b>0$ y tasa interior $1$, sean $Z_1,Z_2,Z_3$ independientes con distribuciones de Poisson de medias $au,bu,u$, respectivamente. Escribamos $A=Z_1-Z_2$, $B=Z_2-Z_3$. Desde el origen $o$, para $i,j\ge0$ y $u>0$,

$$
\mathbb{P}_o^{(a,1,b)}(I_u=i,J_u=j,S_u)
 =\frac{a^{-2}b^{-1-i}}{u^3}\,
 \mathbb{E}\big[A B(A+B)\mathbf{1}_{\{A=j+1,\,B\ge i+1\}}\big]. \tag{1}
$$

En efecto, la fórmula hacia adelante de [P, Teorema 14] suma el núcleo de tres paseos muertos de tasas $(a,1,b)$ en los estados de brechas $(j,g)$, con peso $b^{g-i}$, $g\ge i$. Tras el desplazamiento inicial $(2,1,0)$, Karlin–McGregor da el determinante factorial $u^{-3}\Delta(z)$ multiplicado por las tres masas de Poisson y $a^{-2}$. Las brechas estrictas son $z_1-z_2=j+1$ y $z_2-z_3=g+1$. El factor $b^{z_2-z_3}$ intercambia las tasas de las dos últimas masas, lo que da (1).

**Retornos antes del tiempo de orden $\ell$.**

Para $u\ge1$ se tiene

$$
\mathbb{E}_o^h[(J_u+1)^{-3/2}]\le C u^{-3/4}.
$$

En (1) con $a=b=1$, la densidad adicional de Doob es $A(A+2i+1)/2$. Sumando $0\le i<B$ se obtiene una cota $C u^{-3}\mathbb{E}[ A^{1/2}B^2(A+B)(A+2B+1);\ A,B>0]$. Todos los momentos de $|A|/\sqrt u$ y $|B|/\sqrt u$ están acotados. Si $R_u$ es el cambio de tasas exteriores de $(1,1)$ a $(a,b)$, con $|a-1|\sqrt u+|b-1|\sqrt u\le K$, entonces $\mathbb{E}_o^h[R_u^6]\le C_K$ para $u$ grande. En efecto, elevar la densidad de los relojes a la sexta potencia equivale a cambiar las dos tasas a $a^6,b^6$ y multiplicar por $\exp\{u[a^6-1-6(a-1)+b^6-1-6(b-1)]\}\le C_K$. En (1), el factor $(b^6)^{-i}$ queda acotado por $\exp(C_K B/\sqrt u)$ al sumar sobre $0\le i<B$. El resto es un polinomio de grado a lo sumo seis en $1+A+B$, con el factor $u^{-3}$. Las diferencias de los relojes divididas por $\sqrt u$ tienen momentos exponenciales uniformes porque sus diferencias de medias son $O_K(\sqrt u)$.

Como $F/h\le (j+1)^{-1}$, Hölder con exponentes $(6,3/2,6)$ acota

$$
\mathbb{E}_o^{(a,1,b)}[F(I_u,J_u);S_u,\inf_{[T,u]}J\le R]
 \le C_K u^{-1/2}
 \mathbb{P}_o^h(\inf_{s\ge T}J_s\le R)^{1/6}.
$$

El último factor tiende a cero por [P, Teorema 12]. Esto da el paso local en $u=c_0\ell$ después de aplicar la dominación por puentes de [M, Lema 7.1] sobre los datos regulares.

**Retornos entre $c_0\ell$ y $H_0$.**

Tomemos $a=b=\mu\in(1,2]$, $r_0=1/\mu$ y $e=1-r_0$. Para $e^2 u\ge c>0$, la identidad (1) da

$$
\mathbb{P}_o(S_u)\le C_c\frac{e}{\sqrt u},\qquad
 \mathbb{E}_o[I_u r_0^{J_u+1};S_u]\le\frac{C_c}{eu}.
$$

En la primera desigualdad la suma geométrica sobre $i$ cuesta $e^{-1}$ y $\mathbb{E}[|A B(A+B)|]\le C\sqrt u\,(u+e^2u^2)$. En la segunda cuesta $e^{-2}$, $A r_0^A\le C/e$ en $A\ge1$ y $\mathbb{E}[|B(A+B)|]\le C(u+e^2u^2)$. Se usó que $A$ es centrada y que $B$ tiene media $(\mu-1)u$. La identidad armónica de [P, Teorema 15(b)] implica entonces

<a id="eq-2"></a>

$$
\mathbb{P}_o^{h_2}(u<\zeta<\infty)
 \le e^{-1}\mathbb{P}_o(S_u)+\mathbb{E}_o[I_u r_0^{J_u+1};S_u]
 \le C_c\left(u^{-1/2}+(eu)^{-1}\right). \tag{2}
$$

En particular es $o(e)$ cuando $e\sqrt u\to\infty$. Para cada $\theta>0$ fijo y $e\sqrt u\ge\max(1,2\theta)$, también

$$
\mathbb{E}_o^{h_2}[\exp(\theta W_u/\sqrt u);S_u]\le C_\theta e.
$$

Para verlo se suma en (1) el peso $(i+A)r_0^i\exp(\theta i/\sqrt u)$, que sobre $0\le i<B$ tiene suma $\le C(e^{-2}+Ae^{-1})$. Las variables $A/\sqrt u$ y $(B-(\mu-1)u)/\sqrt u$ tienen momentos exponenciales uniformes. Sustituir en la esperanza restante da $C_\theta(e+u^{-1/2})$. Esta estimación justifica el recorte de la densidad por tasas distintas cuando la diferencia de los dos extremos del puente es $O(\sqrt H)$.

Bajo la ley condicionada a $S_\infty$, de función armónica $\phi_\mu$ de [P, Teorema 15], para $d=R+1$ se tiene

$$
\mathbb{P}_{(i,j)}^\phi(\inf_{s\ge0}J_s\le R)
 \le 1-\frac{\phi_\mu(i,j-d)}{\phi_\mu(i,j)}\le \frac{2d}{j+1},\qquad j\ge d.
$$

En efecto, la función trasladada es armónica al matar en $j<d$, y queda dominada por $\phi_\mu$; aplicar la transformada hasta un tiempo finito y luego hacerlo crecer da la primera cota. Para la segunda se escribe $\phi_\mu/e=i(1-r_0^{m})+\sum_{s=1}^m(1-r_0^s)$ con $m=j+1$. La concavidad y el valor cero en el origen muestran que retirar $d$ términos cuesta a lo sumo la fracción $d/m$ del primer sumando y $2d/(m+1)$ del segundo, pues $\sum_{s=1}^m(1-r_0^s)\ge(m+1)(1-r_0^m)/2$. Para $j<d$ basta la cota trivial. Usando $\phi_\mu/\phi_\mu(o)\le h/2$, la probabilidad de volver a $J\le R$ después de $v=c_0\ell$ queda acotada por

$$
2d\,\mathbb{E}_o^\phi[(J_v+1)^{-1}]
 \le 2d\,\mathbb{P}_o^{h_2}(S_v)\le C d\ell^{-1/2}
$$

si $e\asymp\ell^{-1/2}$, por (2) y $\mathbb{P}^{h_2}(S_\infty)=e$. Para $u=H_0\asymp\ell\Lambda$, se descompone $S_u$ según $\zeta<\infty$ o $\zeta=\infty$. Por (2), la masa de $S_u\cap\{\inf_{[v,u]}J\le R\}$ bajo $\mathbb{P}^{h_2}$ es $o(e)+O_R(e/\sqrt\ell)$. Quedan así justificadas las cotas del proceso auxiliar a tasa común; la transferencia al puente físico exige además controlar la masa Palm de los datos exteriores descartados.

**Transferencia al puente físico.**

Pongamos $D=\sqrt\ell$, $B_0=2H_0=4K_1D^2\Lambda$. Desintegramos en $B_0$, para inspeccionar las trayectorias hasta $H_0$. Podemos descartar datos de masa $o(1)/\ell+O(\eta)/\ell$ en $S^-_{H_0}\cap S^+_{H_0}$ de modo que, en ambos lados, se tenga aceptación de las paredes al menos $1/2$, y

$$
1+c/D\le n'/B_0\le n/B_0\le1+C/D,\qquad n-n'\le M_\eta\sqrt{B_0}.
$$

En efecto, la aceptación sólo exige $\mathrm{Sep}_{B_0}\cap\mathrm{Inc}_{B_0}^*$, con complementos de probabilidad $o(1)$ por [C, pp. 5–6] en el interior ($Dk^{-1/4}\Lambda^C\to0$). Los cocientes se controlan por las comparaciones estacionarias usadas para (P3),(P4), una unión sobre los orígenes físicos y Chernoff en longitud $B_0$, con $K_1$ grande fijo. Para la diferencia se usa el puente de duración $T=\varepsilon\ell k^{2/3}$ en la prueba de (P5). Como $B_0=o(T)$, la dominación en $[0,T/2]$ y el segundo momento de su densidad reducen la tensión de $W(B_0)/\sqrt{B_0}$ a la del paseo transformado por $h_2$. Esta última se sigue de $\mathbb{E}^{h_2}_0[(W(s)+1)^2]=1+6\mu s$. Los requisitos finales se han expresado con los datos en $B_0$, medibles también en $\mathcal{D}_{H_1}$, por lo que (P1) convierte su probabilidad de fallo $O(\eta)+o(1)$ en la masa afirmada.

Para tales datos, en el tramo $[0,H_0]$ el puente ordenado con las paredes está dominado, en expectativas de funcionales positivos, por $C\exp(C_{M_\eta} W(H_0)/\sqrt{H_0})$ respecto de $\mathbb{P}^{h_2}$ de tasa común $\mu=(n+n')/(2B_0)$, con error aditivo $O(B_0^2e^{-cB_0})$ para indicadores. Esto es [M, Lema 7.1]: si $P(H_0)\le3n/4$ el cociente de conteos está acotado, y su complemento se acota por Chernoff bajo las dos tasas originales, conservando el factor polinómico de dicho lema. Por Cauchy–Schwarz, el costo de $S_{H_0}$ y una visita a $J\le R$ en $[c_0\ell,H_0]$ en un lado es $o(1/D)$, pues el momento exponencial ponderado con parámetro $2C_{M_\eta}$ es $O(1/D)$ y la masa de esas visitas bajo $\mathbb{P}^{h_2}$ es $o(1/D)$. El otro lado aporta $O(1/D)$ por la misma estimación exponencial. Se aplica independencia condicional de los puentes y luego se envía $\eta\downarrow0$. Esto prueba la Proposición 4.2 incluso para todas las visitas, sin exigir una marca de $N$.

Para el tramo temprano se aplica [M, Lema 7.1] a las mismas tasas originales en tiempo $v=c_0 D^2$. El lado que contiene la visita se domina por el momento temprano ya estimado, pues $|n/B_0-1|\sqrt v+|n'/B_0-1|\sqrt v=O(1)$. El lado opuesto cuesta $O(1/D)$. Primero $t\to\infty$, después $T_{\mathrm{loc}}\to\infty$ en la visita $[T_{\mathrm{loc}},v]$, y por último $\eta\downarrow0$ dan la parte inicial de la Proposición 4.1. La parte final es (P8).

**Qué implica el límite local.**

Para un horizonte fijo, los costos definidos usando las marcas hasta ese horizonte son funcionales de las trayectorias locales. Bajo convergencia Palm en variación total sobre intervalos fijos, se obtiene, para $R\ge1$, $\limsup\mathbb{P}_{\mathrm{Palm}}(c_r\ge R)\le q_Rq_{R-1}$ pasando después al horizonte infinito en el modelo libre. Las dos estimaciones anteriores y (P8), aplicadas en ambos lados, muestran que la pérdida por reemplazar el mínimo físico por el mínimo truncado tiende a cero al crecer el horizonte. Se obtiene así la cota en sentido inverso y la ley completa del costo en las filas interiores. El modelo libre da $q_R=(F_{2R+1}+sF_{2R})^{-1}$, $s=9\sqrt3/(4\pi)-2/3$, $q_0=1$ y media $1/(\varphi+s)=0.456234\ldots$ [P, Teorema 12]. La constante $2+\sqrt5$ del Corolario 3 corresponde al observable auxiliar $Z$. En la reparación aislada de [P] la pérdida es $X-1$, y en el modelo libre tiene media $1+\sqrt5$. Su identificación física requiere la relación con $X$ y el control del condicionamiento por aislamiento.

Con la convención $\min\varnothing=+\infty$ de [R], una fila vacía tiene costo infinito y es omitida con probabilidad uno condicionalmente a estar vacía. Como tiene probabilidad $e^{-t}>0$, las medias puntuales y la suma de costos de las partes 2 y 3 del Teorema 4 son infinitas a cada $t$ finito. Para un enunciado de media se puede tomar el promedio sólo sobre filas con alguna marca, o fijar $c_r=0$ en las filas vacías. Para eventos de costo acotado el cambio es a lo sumo $e^{-t}$ por fila. En la ventana interior puede truncarse análogamente la búsqueda de la primera marca futura en el extremo del entorno temporal; si $\sigma_r$ es macroscópicamente interior, la probabilidad de que falte es exponencialmente pequeña por independencia de la fila. La integrabilidad uniforme de [C] permite pasar a la media una vez precisada la definición finita y controladas esas excepciones.

**Cálculo de la constante.**

Si $F_0=0$, $F_1=1$ son los valores iniciales de Fibonacci y $D_R=F_{2R+1}+s_*F_{2R}$, la ley bilateral es $\mathbb{P}(c_\infty\ge R)=(D_RD_{R-1})^{-1}$ para $R\ge1$. Por la identidad de Cassini,

$$
\frac1{D_RD_{R-1}}
  =\frac{F_{2R}}{D_R}-\frac{F_{2R-2}}{D_{R-1}}.
$$

Sumar en $R$ y usar $F_{2R+1}/F_{2R}\to\varphi$ da $\mathbb{E} c_\infty=(\varphi+s_*)^{-1}$. Esta media cuenta la pérdida entera de marcas. La fracción de omisiones que cuestan al menos una marca es $\mathbb{P}(c_\infty\ge1)=1/(2+s_*)$.

**Integrabilidad uniforme y suma hasta los bordes.**

Damos el detalle para el costo finito $c_r^*=c_r$ en las filas no vacías y $c_r^*=0$ en las demás. Sea $Z_r=1+P^+(\rho\wedge b_*)$. Con probabilidad $1-O((kt)^{-10})$, simultáneamente para todas las filas omitidas, $c_r^*+Z_r\le C\Lambda$. Para probarlo tomemos $w=C_0\Lambda$ y $c_*$ fijo grande. Por [M, Proposición 12.4], con $b$ suficientemente grande a exponente $a<1$ fijo, con esa probabilidad todo bloque de $c_*$ filas tiene ganancia estrictamente positiva al reinsertarlo. Por tanto, cada geodésica completa visita al menos una fila de cada bloque de $c_*$ filas. También imponemos $G_w$ de [M, Lema 12.1]. En un segmento de duración $w$ de cualquier geodésica, si se cuentan $n$ marcas, las filas entre la primera y la última son a lo sumo $c_*(n+1)$. Con probabilidad $1-O((kt)^{-10})$, ningún segmento de esas características tiene $n\ge n_0=\lceil Cw\rceil$. En efecto, en caso contrario sus primeras $n_0$ marcas están en un rectángulo de anchura temporal a lo sumo $2w$ y altura a lo sumo $c_*(n_0+1)$. En un rectángulo de duración $v$ y $m$ filas la esperanza del número de cadenas de $n$ marcas es

$$
\binom{m+n-1}{n}\frac{v^n}{n!} \le \left(\frac{e^2(m+n)v}{n^2}\right)^n.
$$

La unión sobre las filas iniciales y las ventanas de una malla de paso $w$ cuesta $O(k(t+1))$, absorbido tomando $C$ grande.

En $O_r$ se pueden concatenar dos máximos en el corte $\sigma_r$ y obtener una geodésica completa. Una fila con alguna marca tiene una marca a distancia $\le w$ del corte en $G_w$. Insertarla y suprimir las marcas incompatibles de la geodésica en ese segmento cuesta a lo sumo $n_0$. La misma cuenta acota $P^+(\rho\wedge b_*)$ por el número de marcas en un segmento de tal geodésica: basta prolongar al lado izquierdo un sufijo que alcance $B(\sigma_r)$ y truncar dicho sufijo en la primera marca futura (o el extremo). El tiempo transcurrido es $\le w$ por $G_w$. Fuera del evento regular usamos $c_r^*+Z_r\le 2+2\mathcal{N}$, donde $\mathcal{N}$ es el número total de marcas. Cauchy–Schwarz y los momentos de Poisson vuelven despreciables los errores para las potencias uno y dos.

En los eventos buenos de [C, pp. 5–6] con $m_r=\min(r-1,k-r)\ge R_0=C\sqrt k\,\Lambda$, hay ventana física en ambos lados. En $G_w$ la primera marca cae antes de la menor escala $A\Lambda^2$, por lo que se usa $\widehat X_{T_j}=Z_r$ en cada nivel y $c_r^*\le Z_r$. El argumento diádico de [C] con su Proposición 4 y exponente $q=1,2$ da para todo subconjunto $E$ de índices

$$
\sum_{r\in E}\mathbb{E}[(1+c_r^*+Z_r)^q;O_r]
 \le C_q\frac{|E|}{\ell}
 +C\Lambda^{C_q}\left(\sqrt k+\frac{k^{3/4}}{D}+1\right)+o(1).
$$

En la última escala regular se suma $C_q/\ell$ sólo sobre $E$. Para los fallos intermedios se conserva la suma total de [C, pp. 5–6]; en la primera escala fallida y en las $O(R_0)$ filas extremas se usa la cota $O(\Lambda^q)$ anterior. El error es $o(k/\ell)$ para $2/3<a<1$, pues $Dk^{-1/4}\to0$ con margen de potencia. Así se obtiene la integrabilidad uniforme en la masa Palm interior y, tomando $|E|\le2\delta k+O(1)$, una contribución de bordes $O(\delta k/\ell)+o(k/\ell)$. El conteo interior de saltos de dos filas y la estimación para pares adyacentes de la sección siguiente, junto con esta cota en los bordes, dan las dos conclusiones de la parte 3 para $2/3<a<1$, la primera para $c_r^*$. El mismo argumento confirma la convergencia de la media de $Z_r$ del Corolario 3.

<a id="apartado-5"></a>

## 5. Un pegado que da la cota superior con la constante de Palm

En esta sección basta el límite de Palm ya probado en cada ventana fija, para omisiones promediadas en $I=[\delta k,(1-\delta)k]$. No se usa la localización de los mínimos después de esa ventana. Ponemos $\mu=k/\ell$ y $E_k=L-h_F$.

**Proposición.**

Bajo dicha convergencia local y los resultados de conteo [2], [U, §1] y de costo ponderado [C], si $k=t^{a+o(1)}$ con $2/3<a<1$ fijo, entonces

$$
\limsup_{t\to\infty}\frac{\mathbb{E} E_k}{\mu}\le\kappa_\infty. \tag{3}
$$

Por la identificación de la media del costo individual en el interior, con $C^{(1)}=\sum_{r\in\mathcal{O}(\pi)}c_r$ y la convención $c_r=0$ para una fila vacía,

$$
\frac{\mathbb{E}[(E_k-C^{(1)})_+]}{\mu}\longrightarrow0 . \tag{4}
$$

La convención afecta un evento de probabilidad a lo sumo $ke^{-t}$.

**Dos anclas alrededor de una omisión.**

Escribamos $H=\lceil\log^2(2+kt)\rceil$. En un salto canónico de $h$ a $h+2$ a tiempo $s$, la fila $r=h+1$ está omitida y $s=\sigma_r$ por [P, Lema 1, pasos 1 y 2]. Usemos $A_j$ para el máximo en el prefijo de filas hasta $j$ y $C_j$ para el máximo en el sufijo a partir de $j$, con tiempos finales e iniciales respectivamente. Salvo $o(\mu)$ saltos interiores en esperanza se verifica

$$
A_h(s-)-A_{h-1}(s-)>2H,\qquad C_{h+2}(s)-C_{h+3}(s)>2H.
$$

La primera desigualdad está en [U, §1]. Para la segunda, en la fibra buena derecha de esa prueba los primeros dos pares de partes de las composiciones del pasado y del futuro son cero. El incremento $C_{h+2}-C_{h+3}$ es la primera parte de la composición futura residual de largo $n-2$, con total comparable a $n\sqrt\ell$. Su probabilidad de ser $\le2H$ es $O(H/\sqrt\ell)$ antes de imponer el orden. La rotación cíclica cuesta a lo sumo $n$ y las paredes dan el mismo error despreciable de [U]. Como $n$ es polilogarítmico, al integrar las fibras buenas el error es $o(\mu)$. Las fibras malas y los tiempos fuera del corredor ya se descartan en [U]. Cada uno de estos dos huecos implica que la canónica recoge más de $2H$ marcas en la fila externa respectiva, antes de $s$ en $h$ y después de $s$ en $h+2$. En efecto, retirar esas marcas del prefijo o sufijo óptimo deja una cadena para $A_{h-1}(s-)$ o $C_{h+3}(s)$.

Fijemos $T<\infty$ y pongamos $a=s-T$, $b=s+T$. En el dominio interior, [M, Lema 9.2] acota simultáneamente por $O_T(\log(2+kt))$ todos los incrementos de $A_h,A_{h-1},C_{h+2},C_{h+3}$ en $[a,b]$, con excepción de probabilidad polinómicamente despreciable. Así, $A_h(a)>A_{h-1}(b)$ y $C_{h+2}(b)>C_{h+3}(a)$. Por la recurrencia de último paso, dentro de $[a,b]$ el perfil $A_h$ aumenta sólo por el reloj de $h$, y $C_{h+2}$ disminuye sólo por el reloj de $h+2$, contando el decremento en $s$ según la convención de [P]. Por ejemplo, entrar a $h$ después de $a$ no mejora el camino que ya está en $h$ a tiempo $a$, puesto que incluso $A_{h-1}(b)<A_h(a)$. La misma prueba invertida vale en el sufijo. Se puede elegir el prefijo y el sufijo de la canónica hasta $a$ y desde $b$, respectivamente. Esta última pasa por $h$ a tiempo $a$ y por $h+2$ a tiempo $b$, pues [M, (12.1)] acota por $O_T(\log(2+kt))$ las marcas de ambas filas en $[a,b]$ y hay más de $2H$ antes y después del salto.

**Costo y compatibilidad de las modificaciones.**

En los procesos de [P, Lema 6] definimos

$$
d_{r,T}=\min\!\left\{
   \min_{v\in\mathcal{S}(N^-)\cap[0,T]} J^-(v),\quad
   1+\min_{u\in\mathcal{S}(N^+)\cap[0,T]}J^+(u)
 \right\},\qquad \min\varnothing=+\infty.
$$

En el suceso anterior cada candidato finito se realiza reemplazando sólo el tramo de $[a,b]$ mediante las filas $h,r,h+2$. En efecto, la representación variacional de [P, Lema 6] elige los dos tiempos de entrada y salida en esa misma ventana, y las identidades de perfiles permiten utilizar las marcas de las dos filas externas desde y hasta los cortes $a,b$. Los intervalos de uso de $r$ que cruzan $s$ no mejoran el mínimo unilateral, por la última desigualdad de la prueba de aquel lema. Hay marcas de $h$ y $h+2$ reservadas fuera de la ventana, lo que garantiza la cobertura de esas dos filas aun si el nuevo arco no recoge ninguna de ellas.

Partimos de la reparación de salto temprano [M, (12.2)] y retenemos los saltos interiores anteriores con primera marca posterior de $r$ antes de $b$. Sobre $G_w\cap\{\max e_j<c_*\}$ todo atraso de dicha reparación respecto del corte canónico es $\le c_* w$, por inducción en la racha mala, con $w=C\log(2+kt)$. Por [M, (12.1)], cuando se entra con ese atraso a $h$ se pierden a lo sumo $O(c_*w)$ marcas iniciales de esa fila. Queda alguna de sus más de $2H$ marcas antes de $a$. La reparación sale de $h$ en su última marca canónica, espera la primera marca posterior de $r$ y recupera $h+2$ antes de $b$. En $h+2$ conserva alguna marca posterior a $b$ y sale en la última marca canónica. Se trata, pues, de una racha aislada cuya pérdida asignada es $Y_r=Z_r-1$, exactamente el déficit de su arco en $[a,b]$ frente al de la canónica. En esta comparación se representan los caminos mediante sus marcas recogidas, de modo que se puede permanecer en $h$ hasta $a$ incluso si su última marca antes del salto precede a $a$. El nuevo tramo sustituye ese costo por $d_{r,T}\le Z_r-1$.

Dos modificaciones que comparten fila tienen centros $r,r+2$. Todas las marcas canónicas de su fila común están entre los dos saltos, y son más de $2H$. Las partes a distancia $T$ de los dos saltos contienen en total $O_T(w)$ de ellas. Queda una marca común protegida entre las ventanas. Si los centros están más lejos, los soportes en filas son disjuntos y las ventanas están ordenadas por las marcas exteriores reservadas. Por tanto pueden hacerse todos los reemplazos en un solo camino físico. Se mantienen el inicio y el final de la reparación, incluidos los casos en que ésta termina antes de la fila $k$.

**Suma de las cotas.**

Denotemos por $\mathcal{G}$ las omisiones retenidas. El costo de las rachas de largo al menos dos y de los eventos excepcionales suma $o(\mu)$ en esperanza por [C, §§3–4] con la elección de longitud máxima de racha de [N, N2]. En efecto, al dividir por $\mu$ los errores, salvo potencias de $\log(2+kt)$, quedan $\ell/\sqrt k$, $\sqrt\ell/k^{1/4}$ y $1/\sqrt\ell$, que tienden a cero con margen de potencia para $a>2/3$. Las aisladas en las $2\delta k+O(1)$ filas extremas cuestan $O(\delta\mu)+o(\mu)$ por [C, §2], pues allí el término de última escala por fila interior al corte técnico es $C/\ell$ y la suma de todos los errores es $o(\mu)$. Para toda fila interior omitida $r$ que no corresponde a un salto de $r-1$ a $r+1$, al menos una de las filas $r-1,r+1$ está también omitida. Una pareja consecutiva omitida por la canónica tiene $\Delta_{\{j,j+1\}}=0$, pues esa cadena sigue disponible al retirar la pareja. Por tanto el número de tales $r$ está acotado por $2\sum_j\mathbf{1}_{\{\Delta_{\{j,j+1\}}=0\}}$. La estimación en tándem de [C, §3] para el número de parejas con $\Delta_{\{j,j+1\}}\le 3C_{\mathrm{sc}} w$ da $o(\mu)$ en media por las mismas potencias anteriores. Para las $r\in I$ con salto exactamente de dos, las posibles excepciones a la ventana temporal interior ensanchada de [U] tienen probabilidad polinómicamente pequeña por la localización macroscópica de [2] (un salto utilizaría esa fila a un tiempo separado en una fracción positiva de $t$ del corredor). Por el conteo de [U], $\sum_{r\in I}\mathbb{P}(O_r)\sim (1-2\delta)\mu$. El segundo momento ponderado de [C, Prop. 4 y §2] y Cauchy–Schwarz permiten descartar $o(\mu)$ omisiones en media con un costo $o(\mu)$, para $\delta$ fijo. Las omisiones con $\rho^+>T$ cuestan, normalizadas por $\mu$, a lo sumo $C_\delta\mathbb{P}_h(\rho^+>T)^{1/2}+o(1)$, por el mismo argumento y el límite de Palm. Aquí $\rho^+$ es el tiempo de espera desde el cruce.

Bajo Palm, $d_{r,T}\mathbf{1}_{\{\rho^+\le T\}}$ (valor cero en el complemento) depende sólo de la ventana y está dominado en ese evento por $Z_r$ gracias al candidato de la primera marca futura. Su media converge por truncación usando el segundo momento anterior. Bajo la ley límite, al enviar $T$ al infinito esta variable converge al costo bilateral, con dominador integrable $1+P^+(\rho^+)$. Su media límite es $\kappa_\infty$ por [P, Teo. 12]. El pegado y los límites sucesivos $t\to\infty$, $T\to\infty$, $\delta\downarrow0$ prueban (3).

Para (4), en cada omisión retenida $d_{r,T}\ge c_r$. La parte positiva del exceso físico está acotada por la suma de $d_{r,T}-c_r$ sobre las retenidas más los costos de reparación ya estimados en el complemento. En $I$, los $c_r$ de las descartadas cuestan $o_T(1)\mu+o(\mu)$ por $c_r\le Z_r$ y el mismo segundo momento. Al restar la media de $\sum_{r\in I}c_r$ del Teorema 4 de [V], los dos límites dan $\kappa_\infty(1-2\delta)$ y se cancelan. Se concluye enviando $\delta$ a cero.

<a id="apartado-6"></a>

## 6. Concentración de los costos en la cadena canónica

Hay una segunda aplicación del lema de punto terminal. En la fórmula de Mecke conserva la configuración de las otras omisiones, lo que permite promediar las marcas observadas en una sola realización. Sea $J\Subset(0,1)$ un intervalo fijo y $\mu=k/\ell$. En un salto canónico de $h$ a $h+2$ a tiempo $s$, ponemos $r=h+1$. A partir de los *relojes físicos* de $h,r,h+2$, leídos en los dos sentidos desde $s$, definimos un puntaje $f_{r,s}$ dado por cualquier función medible fija $f$ de los seis relojes hasta $T<\infty$, con $|f|\le B$. En el pasado el orden $(P,N,Q)$ corresponde a $(h,r,h+2)$ y en el futuro a $(h+2,r,h)$. Se excluye la marca central. Escribimos $\bar f=\mathbb{E}_{h\otimes h} f$ para dos transformadas independientes por la función armónica del lema. Entonces, siempre que $k,\ell$ crezcan como potencias positivas de $t$ y $\mu\to\infty$, se cumple

<a id="eq-5"></a>

$$
\frac1\mu\sum_{(r,s):\ r/k\in J,\;B(r,s)=2} f_{r,s}
     \longrightarrow |J|\bar f\qquad\text{en }L^1. \tag{5}
$$

Se cuentan los saltos en la ventana temporal interior ensanchada de [U], que por localización incluye los correspondientes a $J$ salvo probabilidad polinómicamente pequeña. La versión sin pérdida logarítmica de [U] permite $\mu$ tendiendo a infinito arbitrariamente despacio si $k,\ell$ son potencias de $t$ con factores $t^{o(1)}$. En particular, para los puntajes acotados y extremos deterministas, vale la misma conclusión en el límite iterado de las franjas $M\ell\le m\le2M\ell$, primero $\ell\to\infty$ y luego $M\to\infty$, con $m$ en lugar de $k$. Si fallara, se elegirían $M_j\to\infty$, $\ell_j\ge M_j^j$ y franjas testigo, a las que aplica (5) con $m_j=\ell_j^{1+o(1)}$ y $m_j/\ell_j\to\infty$. Esta aplicación concierne a observables de ventana fija en los saltos de dos filas.

**Datos a tiempo determinista.**

En Mecke se inserta la marca $(h+2,s)$, con $h,s$ fijos. Tomamos $H=\lceil\log^2(2+kt)\rceil$, $a=s-H$, $b=s+H$. Revelamos todos los relojes salvo los de $h,r,h+2$ en $(a,b)$ y además los cuatro totales de las filas $h,h+2$ en los dos semilados de $s$, sin la marca insertada. En estos datos son medibles las condiciones

$$
A_h(a)>A_{h-1}(b),\qquad C_{h+2}(b)>C_{h+3}(a).
$$

Salvo $o(\mu)$ saltos en esperanza, se cumplen ambas y los cuatro totales divididos por $H$ tienden uniformemente a uno. En efecto, en la prueba de los dos huecos de la sección de pegado se puede usar $10H$ en vez de $2H$. En la ventana característica [M, Lema 9.2] da en cada semiventana incrementos de perfil $\le H+O(\sqrt{H\log(2+kt)}+\log(2+kt))$. Estas regularidades tienen probabilidades de fallo arbitrariamente pequeñas en potencia, aumentando las constantes. Para los conteos físicos se puede aplicar directamente Chernoff a una malla temporal de paso uno, redondeando ambos extremos hacia afuera y hacia adentro. La cota de error $O(\sqrt{H\log(2+kt)}+\log(2+kt))=o(H)$ vale simultáneamente en todas las filas y tiempos salvo probabilidad polinómicamente pequeña, y la marca de Mecke cambia el conteo a lo sumo en uno. En lo que sigue se retiene sólo el evento, exterior medible, de los dos blindajes y los cuatro totales típicos.

**Caracterización de la selección.**

En estos datos $A=A_h$ crece exactamente según el reloj de $h$ en $[a,b]$ y $B'=C_{h+2}$ decrece según el de $h+2$. Sus valores *fuera* de $[a,b]$ son fijos. Para $A$ esto es inmediato antes de $a$. Después de $b$ se conoce $A(b)$ por el total fijado y se evoluciona escalarmente con el perfil $A_{h-1}$ y el reloj en $h$ después de $b$, ambos fijados. Para $B'$ se lee la misma recurrencia hacia atrás. En particular $A(s)+B'(s-)=M_s$ es fijo y $B'(s-)-B'(s)=1$ por la marca de Mecke. El criterio de que $s$ sea el último maximizador del corte sin $r$ pide $A+B'\le M_s$ antes de $s$ y $A+B'\le M_s-1$ después. Fuera de la ventana este test está fijado. Dentro equivale a $P^-\ge Q^-$ y $P^+\ge Q^+$ con las convenciones de [P, §1]. Las dos supervivencias de inserción implican esas desigualdades.

Más precisamente, en presencia de los blindajes el salto seleccionado de $h$ a $h+2$ equivale a $\sigma_r=s$ y $O_r$. Una dirección es [P, Lema 1, pasos 1–2]. Para la recíproca la canónica omite $r$, es máxima en el entorno borrado, pasa por filas $\le h$ antes de $s$ y su primera marca en filas $\ge h+2$ es la de $s$. Su prefijo anterior es óptimo para $A(s-)$ y su sufijo posterior es óptimo para $B'(s)$. El primer blindaje obliga a ese prefijo a tener una marca en $h$ a más tardar en $a$. De otro modo pesaría a lo sumo $A_{h-1}(b)$ más las marcas de $h$ en $(a,s)$, estrictamente menos que el prefijo que ya estaba en $h$ en $a$. De la misma forma el sufijo recoge una marca de $h+2$ después de $b$. Por consiguiente sí ocurre el salto indicado.

Antes de seleccionar, los cuatro relojes extremos de los semilados son puentes independientes con los cuatro totales dados y los dos centrales son Poisson independientes. La condición restante de omisión de [P, Lema 1] es la supervivencia hasta $H$ en ambos lados y un indicador de continuación dependiente sólo de $I_H^-,I_H^+$ y del exterior. En efecto, los dos $J_H$ quedan fijados una vez conocidos esos estados y los totales, y la evolución posterior de los incrementos de $P,Q,N$ es conocida desde $H$ en cada lado. La marca central está excluida de $P^+,Q^-$ y es responsable del $+1$ en el déficit futuro. Por desintegración en los estados terminales y por el lema de punto terminal se obtiene, uniformemente sobre todos los datos exteriores retenidos de masa seleccionada positiva,

$$
\left|\mathbb{E}(f_{r,s}\mid \text{exterior},\; B(r,s)=2)-\bar f\right|=o_T(1)
 \qquad(t\to\infty,\ T\text{ fijo}).
$$

La notación $o_T(1)$ aquí permite que la tasa dependa de $f,T,B$. No se divide por una cota inferior de la probabilidad de continuación.

**Un test que ve las otras omisiones.**

En toda realización retenida con salto seleccionado, las marcas de la canónica hasta $a$ son exactamente las de la canónica desde el origen hasta $(a,h)$. Del mismo modo, después de $b$ son las de la canónica desde $(b,h+2)$ hasta el final. Los dos anclajes se acaban de verificar. Todo prefijo óptimo hasta el primer anclaje y todo sufijo óptimo desde el segundo pueden concatenarse con el tramo central seleccionado. La regla de la menor etiqueta obliga pues a usar, dentro del prefijo y del sufijo, sus respectivas canónicas. Entre los dos anclajes la canónica permanece en $h$ antes del salto y en $h+2$ después, al completar sus tramos con posiciones virtuales. En particular, entre los anclajes no hay otro salto de dos. Se sigue que las posiciones y tiempos de todos los otros saltos con $|r'-r|>2$ son fijos en la fibra seleccionada. Los puntajes correspondientes dependen de ternas de relojes físicos disjuntas de la que se remuestrea. Por tanto, incluso si alguna ventana de observación cruza $a$ o $b$, la suma de esos puntajes centrados es un test exterior en la fibra. Este argumento no requiere que un test sobre la trayectoria pasada sea medible en un tableau a tiempo $s$.

Sea $S=\sum (f_{r,s}-\bar f)$ sobre los saltos del enunciado. Al suprimir los términos $|r'-r|\le2$ se obtiene $S_{\mathrm{ext}}$ con $|S-S_{\mathrm{ext}}|\le10B$, pues cada fila puede ser saltada una sola vez. En las fibras seleccionadas buenas, $\tanh(S_{\mathrm{ext}}/\mu)$ es un test exterior de módulo a lo sumo uno. En la identidad de Mecke para $\mathbb{E}[S\tanh(S/\mu)]$ lo sustituimos en cada sumando, con error total $O(B^2\mathbb{E} C_J/\mu)=O_B(1)$. Las fibras malas pesan $o(\mu)$ y en las buenas la estimación condicional da $o(\mu)$ por $\mathbb{E}C_J=O(\mu)$. Así $\mathbb{E}[(S/\mu)\tanh(S/\mu)]\to0$. El integrando es no negativo. Para todo $\alpha>0$ se tiene $|x|\le\alpha+x\tanh(x)/\tanh(\alpha)$, y resulta $S/\mu\to0$ en $L^1$. Sumar el conteo sin marcas de [U] demuestra (5).

**Consecuencias en la escala de la caja global.**

Tomemos $k=t^{a+o(1)}$, $2/3<a<1$. Para $T,B$ fijos se aplica (5) a $f=(d_T\wedge B)\mathbf{1}_{\{\rho^+\le T\}}$ (y se trunca por abajo en cero al evaluar los relojes en una fibra que carezca de blindajes). Los $d_T$ coinciden con los de perfiles en las fibras buenas. El segundo momento ponderado de [C] quita el corte en $B$, a costo $O_\delta(1/B)$ después de dividir por $\mu$. El error de las reparaciones complementarias del pegado tiende a cero en $L^1$ al mandar $T$ a infinito y $\delta$ a cero. En consecuencia

<a id="eq-6"></a>

$$
\mathbb{E}\big[(E_k/\mu-\kappa_\infty)_+\big]\longrightarrow0. \tag{6}
$$

Esta conclusión usa sólo el núcleo de ventana fija, el pegado y los insumos de conteo y costo ya indicados. Junto con el cálculo de la media para los costos en $J$, por el mismo argumento de diferencia de medias positivas se obtiene $\mu^{-1}\sum_{r/k\in J}c_r\to |J|\kappa_\infty$ en $L^1$. Con el control de los bordes para $C^{(1)}$ se obtiene también la concentración de su suma total. Para la cota inferior del defecto físico, las dos secciones siguientes controlan las visitas que una cadena puede realizar en una misma excursión.

**La distribución empírica completa.**

Con $\mathcal{O}$ las filas omitidas, para cada intervalo fijo $J\subset[0,1]$ y entero $R\ge1$ se obtiene también

$$
\frac{1}{\mu}\sum_{r\in\mathcal{O}:\ r/k\in J}\mathbf{1}_{\{c_r\ge R\}}
    \xrightarrow{L^1}|J|q_Rq_{R-1},\qquad
 \frac{1}{\mu}\sum_{r\in\mathcal{O}:\ r/k\in J}c_r
    \xrightarrow{L^1}|J|\kappa_\infty.
$$

Para la primera, en las fibras buenas el indicador con mínimo restringido a $[0,T]$ domina al indicador físico. Es un puntaje acotado del teorema. Las dos medias en las filas interiores difieren en una cantidad que tiende a cero al tomar primero $t\to\infty$ y luego $T\to\infty$, por la ley de colas de la sección de costos. La diferencia, positiva, tiende por ello a cero en $L^1$ tras dividir por $\mu$. Las omisiones interiores de otro tipo se descartan por pares adyacentes; las filas extremas por el control ponderado de bordes. El caso $R=0$ es el conteo total. Así la fracción de omisiones forzosas entre las omisiones de una sola realización converge en probabilidad a $1/(2+s)$, interpretando el cociente como cero si no hubo omisiones. En esta última expresión $s=9\sqrt3/(4\pi)-2/3$.

<a id="apartado-7"></a>

## 7. Retornos en las cajas de altura proporcional a la pendiente

Sea una caja determinista de $m$ filas y duración $m\ell$. Ponemos $D=\sqrt\ell$, $\nu=m/\ell$, $s_m=Dm^{1/3}$, $w_m=\ell m^{2/3}$ y $\Lambda=\log(2+m^2\ell)$. Primero hacemos $\ell\to\infty$ con $M\le\nu\le2M$ y después $M\to\infty$. Se permiten otros múltiplos fijos en los dos extremos del rango de $\nu$ y una pendiente efectiva $\ell(1+o(1))$. Para un intervalo fijo $J\Subset(0,1)$ sea $C_J$ el conteo de saltos de dos filas en $J$ de la canónica, en la ventana temporal interior ampliada de [U]. Sea $D_{b,T}(J)$ el número de esos saltos para los cuales al menos una de las dos coordenadas $J^-,J^+$ visita $[0,b]$ después de $T$ y antes de su extremo. El entero $b=b(M)$ puede ser arbitrario, finito durante el límite interior.

**Lema de retornos.**

Para $M,b$ fijos vale

$$
\tag{TR}
 \lim_{T\to\infty}\limsup_{\ell\to\infty}
   \sup_{M\ell\le m\le2M\ell}\mathbb{P}\{D_{b,T}(J)\ge1\}=0 .
$$

La elección de $T$ sigue a la de $M,b(M)$ y precede al límite en $\ell$. La probabilidad controla incluso un retorno que ocurra después de haber alcanzado el mínimo por primera vez.

**Separación simultánea de las paredes.**

En las coordenadas de [D] existe casi seguramente una única geodésica $\Gamma$ entre los extremos deterministas de la caja. Sea $z_u=(\Gamma(u),u)$. Para cada $u\in\overline J$ la diferencia entre el doble de la métrica escalar y la métrica doble con los extremos repetidos es positiva desde el origen a $z_u$ y desde $z_u$ al final. La igualdad y la existencia de un optimizador disjunto darían dos geodésicas escalares. Completar ambas con el otro tramo de $\Gamma$ violaría su unicidad. La semicontinuidad superior del campo doble y la continuidad del escalar dan un margen positivo uniforme en $u$ y en un tubo transversal alrededor de ese segmento. Elegimos margen $c_\eta>0$ y radio del tubo deterministas perdiendo probabilidad $\le\eta$.

Por [D], fuera de probabilidad $O(\eta)+o(1)$, en todos los cruces canónicos de $J$ y en sus vecindades de radio $\varepsilon w_m$ las dos brechas discretas son $\ge c_\eta s_m$, disminuyendo las constantes. Se usan la estabilidad de la canónica y la cota superior del campo doble para extremos móviles, incluidos los repetidos. El prefijo y el sufijo se cortan inmediatamente antes y después de la fila ensayada, que desplaza la coordenada del paisaje en $O(1/m)$. Por Greene, en cada perfil la brecha entre la primera y la segunda línea es el doble del máximo libre menos el máximo de dos cadenas disjuntas. La uniformidad se comprueba por contradicción extrayendo un cruce subsecuencial en el compacto. Se incluyen todas las semiventanas $H_1=K_1\ell\Lambda$, $H_0=2H_1$, $B_0=2H_0$, pues $B_0=o(w_m)$.

La regularidad a tiempo corto de [M, Lema 9.2], con la comparación estacionaria extendida de [C, sección 2], es simultánea en las filas interiores para los incrementos hasta $B_0$. En las semiventanas completas las comparaciones superior e inferior, de tasas $1+C/D$ y $1+c/D$, dan $1+c'/D\le n'/B_0\le n/B_0\le1+C'/D$ en el corte seleccionado. Se aumenta $K_1$ y se usa Chernoff sobre una malla unitaria para todos los orígenes físicos. Lo mismo vale en las otras semiventanas comparables. La oscilación de la primera línea respecto de su cuerda es $O(D\Lambda)$ por esas cotas de incrementos. Es $o(s_m)$, de modo que los datos en las tres escalas cumplen los eventos exteriores de separación y regularidad de [C], con cualquier constante fija en el margen de las paredes. Las excepciones polinómicas se integran con el número total de marcas. Llamemos $G$ a la propiedad global obtenida. Se tiene $\limsup_{\ell\to\infty}\sup_m\mathbb{P}(G^c)\le C\eta$. Esta probabilidad se paga una sola vez para toda la caja. En $G$, cada salto seleccionado satisface la separación y la regularidad de los datos exteriores en $H_1,H_0,B_0$. Estas consecuencias locales sí se pueden usar dentro de la desintegración por una fila determinista.

**Transferencia en las tres escalas.**

Sea $G_r^1$ el evento exterior de separación y regularidad terminales en $H_1$, con localización macroscópica. Para $A\in\mathcal{D}_{H_1}$ la última escala de [C, (10)] da

$$
\mathbb{P}(A,G_r^1,S^-_{H_1},S^+_{H_1})\le (C/\ell)\mathbb{P}(A). \tag{M2}
$$

Los puentes tienen aceptación acotada inferiormente y los dos factores de supervivencia cuestan $O(1/D)$ por [M, Prop. 8.2] y [C]. En efecto, la aceptación es al menos $1/2$ y [C, Prop. 4, (6)] da por lado $C(1+\Theta)/\sqrt{H_1}\le C/D$ en esos datos; [M, Prop. 8.2] permite multiplicar ambas cotas. En el sumando asociado a $r$ usamos la inclusión

$$
\{G,\ r\text{ omitida en un salto de dos},\ A\}
  \subseteq G_r^1\cap S^-_{H_1}\cap S^+_{H_1}\cap A.
$$

Igualmente, al desintegrar en $B_0$ usamos la consecuencia exterior correspondiente del evento $G$. No se condicionan los puentes al evento global.

Para cada fila determinista $r/m\in\overline J$ se toma $T_{\mathrm{mac}}=\varepsilon\ell m^{2/3}$. En el rectángulo sin esa fila, la localización, la convergencia escalar y doble, y el módulo escalar centrado muestran que, fuera de probabilidad $O(\eta')+o(1)$, las paredes en el cruce maximizador están a distancia $c_\eta s_m$, la aceptación en $T_{\mathrm{mac}}$ es $\ge1/2$ y $W(T_{\mathrm{mac}})\le C_{\eta',\varepsilon}\sqrt{T_{\mathrm{mac}}}$. Se elige $\varepsilon$ mediante el módulo. La uniformidad en $r$ sigue extrayendo $r/m\to u$ interior. Las comparaciones de (P3)–(P5) valen pues $D,m$ dominan potencias de $\Lambda$ y $T_{\mathrm{mac}}/\ell\gg\Lambda$. El puente sin paredes en $[0,T_{\mathrm{mac}}/2]$, su comparación con la transformada $h_2$ y el momento del factor exponencial en $W(T_{\mathrm{mac}}/2)/\sqrt{T_{\mathrm{mac}}}$ dan la tensión de $W(B_0)/\sqrt{B_0}$ y (P3)–(P5) por la prueba anterior. Los requisitos finales son datos de $\mathcal{D}_{H_1}$. Para (P6), si dos cruces de la misma fila separados por una fracción fija de $w_m$ tuvieran déficit $O(D\Lambda)=o(s_m)$ en el rectángulo sin esa fila, se violaría la unicidad límite por compacidad de los caminos casi óptimos. Por (M2) se pagan los descartes de estos datos, de probabilidad incondicional $O(\eta')+o(1)$, por $O(\eta')\nu+o(\nu)$ al sumar en $r$. El precio del evento global sigue siendo $O(\eta)$ en probabilidad.

Para tiempos posteriores a $H_0$, (P7) y los servicios retenidos (P3)–(P6) hacen que el mínimo supere $b$ fuera de una masa $o(1/\ell)$ por fila en los eventos buenos. Para usar independencia del Poisson posterior a $H_1$ se mayora primero el selector por ${\bf1}_{G_r^1\cap S^-_{H_1}\cap S^+_{H_1}}$ y los eventos exteriores retenidos. En $[c_0\ell,H_0]$ se desintegra en $B_0$, reteniendo $W(B_0)\le C_\eta\sqrt{B_0}$ en ambos lados. Por (2) y el retorno bajo $\phi_\mu$ con umbral $b$ se obtiene $o_{b,\eta}(1/D)$ en la cara del retorno y $O(1/D)$ en la opuesta. En $[T,c_0\ell]$ la estimación temprana de la sección de costo acota la masa por fila por

$$
C_\eta\ell^{-1}\mathbb{P}_o^h\{\inf_{v\ge T}J_v\le b\}^{1/6}+o_{b,T,\eta}(\ell^{-1}).
$$

Se mayoró el selector por la supervivencia de ambos lados en la ventana pertinente. Ninguna de estas estimaciones sobre datos buenos necesita $D m^{-1/4}\to0$. El requisito $D m^{-1/4}\to0$ sólo intervenía al sumar fallos de separación fila por fila en el rectángulo global. Aquí, por la cota de unión en $G$ y el descarte único de $G^c$, se obtiene, con $M,b$ fijos,

$$
\begin{aligned}
 \limsup_{\ell\to\infty}\sup_m \mathbb{P}\{D_{b,T}(J)\ge1\}
 &\le C\eta+C_\eta M\eta'\\
 &\quad{}+C_{J,\eta,\eta'}M
 \big[\mathbb{P}^h_o\{\inf_{u\ge T}J(u)\le b\}\big]^{1/6}.
\end{aligned}
$$

Primero hacemos $T\to\infty$ por la transiencia de $J$ bajo $h$ [P, Teo. 12], después $\eta'\downarrow0$ y finalmente $\eta\downarrow0$. Esto prueba (TR).

<a id="apartado-8"></a>

## 8. Costo inferior de las obligaciones centrales en una caja

Sean $V=m\ell$, $q=m/\ell\in[M,2M]$, $d\in(0,1/2)$ y $J=[d,1-d]$. El máximo $P=P(0,V)$ es libre. El máximo $K^{[d]}$ obliga a visitar las filas $r$ con $r/m\in J$; si ninguna cadena cumple las obligaciones, ponemos $K^{[d]}=-\infty$. Demostraremos que, para todo $\varepsilon>0$,

$$
\tag{D1}
 \lim_{M\to\infty}\limsup_{\ell\to\infty}
 \sup_{M\ell\le m\le2M\ell}
 \mathbb{P}\{P-K^{[d]}<[(1-2d)\kappa_\infty-\varepsilon]q\}=0.
$$

Esta es (D1) con $b_d=(1-2d)\kappa_\infty$. Todos los límites con $M$ fijo se entienden uniformemente en los enteros $m$ del rango indicado.

**Los puntajes que se suman.**

En cada salto de dos filas de la canónica, de $h$ a $h+2$ en $s$, sea $r=h+1$. Fijemos una truncación $B\ge1$ y un tiempo $T$. Usamos el puntaje $f_{r,T,B}$ definido por el mínimo, truncado en $[0,B]$, de

$$
\inf_{v\in{\cal S}(N^-)\cap[0,T]}J^-(v),\qquad
 1+\inf_{v\in{\cal S}(N^+)\cap[0,T]}J^+(v).
$$

Se interpreta $\inf\varnothing=+\infty$. Para aplicar el resultado de concentración, se calcula siempre con los tres relojes físicos de $h,r,h+2$; en los saltos con los dos blindajes coincide con la fórmula de los perfiles. Su media $\bar f_{T,B}$ bajo las dos transformadas independientes por $h(i,j)$ es al menos $\mathbb{E}(c_\infty\wedge B)$, porque ampliar la búsqueda de las marcas hasta el horizonte infinito sólo puede reducir el mínimo.

Para todo $B$ fijo y cualquier elección *finita* $T=T(M)$ se tiene en el límite doble, para $\alpha>0$,

$$
\mathbb{P}\!\left\{q^{-1}\sum_{\substack{r/m\in J\\ \text{salto de dos}}} f_{r,T(M),B}
          <(1-2d)\mathbb{E}(c_\infty\wedge B)-\alpha\right\}\to0. \tag{D4}
$$

En efecto, [U, sec. 2] acota el error medio del conteo en una ventana fija por $C_d\sqrt{q}$ en el límite superior cuando $q$ converge a una constante. Se traslada a filas por la localización y el encaje de ventanas de [U, sec. 1]. Al dividir por $q$ y hacer crecer $M$ se obtiene el factor $1-2d$. Para la suma centrada $S=\sum(f_{r,T,B}-\bar f_{T,B})$, el argumento de las cinco filas con el test $\tanh$ da un error $O_d(B^2/M)$ en $\mathbb{E}[(S/q)\tanh(S/q)]$ tras enviar $\ell\to\infty$ para cada $M$. Este error es independiente de $T$, pues el límite del núcleo de la ventana se tomó antes para $T(M)$ fijo. La función $x\tanh x$ tiene un mínimo positivo en $|x|\ge\alpha$. Esto prueba (D4), sin exigir concentración del conteo cuando $M$ permanece fijo.

**Retornos y filas que hay que descartar.**

Fijemos $M$ y el entero $b=\lceil 2(1+\kappa_\infty)M\rceil$. Por (TR), elegimos $T=T(M,b,B)$ para que, en el límite superior en $\ell$, la probabilidad de un solo retorno a $J^\pm\le b$ después de $T$ sea a lo sumo $1/M$. Trabajamos en el complemento de ese evento.

En los saltos restantes pedimos además

$$
A_h(s-2T)> A_{h-1}(s+2T)+b,\qquad
 C_{h+2}(s+2T)>C_{h+3}(s-2T)+b, \tag{D5}
$$

y una marca de $h$ en $(s-2T,s-T)$ y de $h+2$ en $(s+T,s+2T)$. Los dos huecos de tamaño $10\log^2(2+mV)$ en el corte y [M, Lema 9.2] implican (D5) para $M,T,b$ fijos y $\ell$ grande, pues los incrementos en esas ventanas son $O_T(\log(2+mV))$. Los fallos de huecos suman $o_M(1)$ en media por [U] y la estimación de los blindajes de los saltos. Las excepciones en los bordes temporales son despreciables por la localización interior. En la ley límite la intensidad de salto de $P$ es $h(i,j+1)/h(i,j)\ge1$. La probabilidad de que falte alguna de las dos marcas exteriores es a lo sumo $2e^{-T}$. La versión de primer momento de la convergencia marcada en $[0,2T]$ da para las excepciones divididas por $q$ una media $O_d(e^{-T})+o_M(1)$ cuando $\ell\to\infty$. Podemos aumentar $T(M)$ para que su contribución, multiplicada por $B$, desaparezca al crecer $M$. Cada salto descartado cuesta a lo sumo $B$ en (D4).

**Cobro dentro de un único arco.**

Sea $\gamma$ un óptimo de $K^{[d]}$ con déficit a lo sumo $b$. Si el máximo es inviable o su déficit excede $b$, la cota requerida ya se cumple. En un salto retenido, $\gamma$ visita $r$ por la obligación central. Todas sus visitas en esa fila están en $[s-T,s+T]$. Si todas las marcas son futuras, su déficit es al menos $1+J^+(v)$ para la última marca según [P, Lema 6]; si son pasadas, es al menos $J^-(u)$ para la primera. Si la primera es $s-u<s$ y la última $s+v>s$, el prefijo antes de la primera marca, las marcas de $r$ entre ambas y el sufijo después de la última acotan su peso. Así su déficit es al menos

$$
P^-(u)-N^-(u)+1+P^+(v)-N^+(v)\ \ge\ J^-(u)+1+J^+(v).
$$

Se usa $T_{N^\pm}Q^\pm\ge N^\pm$ y $J^\pm\ge0$ en la omisión canónica. En las tres alternativas la exclusión de retornos da la afirmación.

La cadena $\gamma$ tuvo que recoger una marca de $h$ antes de $s-2T$. De lo contrario, antes de su primera marca en $r$ su peso estaría acotado por $A_{h-1}(s+2T)$ más las marcas de $h$ desde $s-2T$ hasta esa primera marca. Tomar en su lugar un prefijo libre de peso $A_h(s-2T)$ y después esas mismas marcas aumentaría el peso en más de $b$ por (D5), contradiciendo el máximo *libre* $P$. Por inversión temporal debió recoger una marca de $h+2$ después de $s+2T$. El mismo argumento vale para las dos partes de la canónica que llegan al salto y salen de él. La maximalidad de cada cadena hace que recoja las marcas compatibles de las dos filas exteriores. Por lo tanto tienen una marca común en cada uno de los dos intervalos exteriores de (D5). Añadir una marca compatible conserva las obligaciones centrales.

Cortamos ambos caminos en todas sus marcas comunes y en sus extremos. Las visitas de $\gamma$ a $r$ están en un solo arco entre marcas comunes consecutivas: entre la primera y la última de esas visitas su etiqueta sólo puede ser $r$, que la canónica omite. Dos centros retenidos se asignan a arcos distintos. Aun para centros $r,r+2$, la marca común de la fila $r+1$ que sigue a las visitas a $r$ precede a las visitas a $r+2$. Para centros más alejados vale lo mismo por orden de filas. Sustituir sólo el arco de la canónica por el de $\gamma$ produce una cadena libre cuyo déficit es exactamente el del arco. Sus visitas a $r$ siguen estando en $[s-T,s+T]$. Las tres cotas variacionales anteriores muestran que ese déficit es al menos $f_{r,T,B}$: en el caso cruzado se usa la no negatividad de las dos colas. Los demás arcos tienen déficit no negativo por maximalidad libre de la canónica. En estas comparaciones los injertos no están sujetos a las obligaciones de $K^{[d]}$; se comparan con $P$. Obtenemos simultáneamente

$$
P-K^{[d]}\ \ge\ \sum_{r\ {\mathrm{retenido}}} f_{r,T,B}.
$$

Por (D4) y el control de las excepciones, el coeficiente inferior es al menos $(1-2d)\mathbb{E}(c_\infty\wedge B)$ para todo $B$. La convergencia monótona y [P, Teo. 12] dan $\mathbb{E}(c_\infty\wedge B)\uparrow\kappa_\infty$. Queda demostrada (D1).

<a id="apartado-9"></a>

## 9. Del rectángulo determinista a los extremos elegidos por el camino

En una franja de $m$ filas y relojes bilaterales, sean $P(x,y)$ el máximo libre en $(x,y]$ y $K(x,y)$ el máximo entre las cadenas que visitan cada una de las filas $2,\ldots,m-1$. Ponemos $K=-\infty$ si la restricción es inviable. Escribimos $V=m\ell$, $w_m=\ell m^{2/3}$ y $s_m=\sqrt\ell\,m^{1/3}$. La estimación (D1) para los extremos $0,V$ y la visita obligada de las filas centrales da la siguiente cota uniforme para todo $R<\infty$ y $\epsilon>0$:

$$
\lim_{M\to\infty}\limsup_{\ell\to\infty}
\sup_{M\ell\le m\le2M\ell}
\mathbb{P}\!\left\{
\inf_{\substack{|x|\le Rw_m,\ |y-V|\le Rw_m\\x\le y}}
       \frac{P(x,y)-K(x,y)}{m/\ell}<\kappa_\infty-\epsilon
\right\}=0 . \tag{L}
$$

La ley de este evento es invariante por traslación simultánea de ambas ventanas en tiempo físico.

**Prueba de (L).**

Supongamos que la probabilidad permanece separada de cero a lo largo de $M_j\to\infty$. Para cada $M_j$ disponemos de testigos para $\ell_j$ arbitrariamente grande y algún $m_j\in[M_j\ell_j,2M_j\ell_j]$. Podemos exigir $\ell_j\ge M_j^j$. La cadena que realiza el evento tiene déficit menor que $(\kappa_\infty-\epsilon)q_j=o(s_{m_j})$, donde $q_j=m_j/\ell_j$. En las coordenadas del paisaje local sus extremos se mantienen en un compacto, a tiempos que tienden a $0$ y $1$.

Fijemos $0<d<1/2$ pequeño, pongamos $v=d/8$ y elijamos $e>0$ de manera que

$$
(1-2v)\big[(1-2d)\kappa_\infty-e\big]>\kappa_\infty-\epsilon.
$$

Para dos puntos racionales deterministas entre tiempos $0<u_0<u_1<1$, de duración $c=u_1-u_0$, su rectángulo discreto tiene $m'_j=cm_j+O(1)$ filas y tiempo físico $V'_j=cm_j\ell_j+O(\ell_jm_j^{2/3})$, con constante dependiente del par. Por tanto $\ell'_j=V'_j/m'_j\sim\ell_j$ y $m'_j/\ell'_j=(c+o(1))q_j$. En esa caja se puede aplicar (D1) a su propia pendiente. Para que esto sea válido también al elegir el par racional al observar el límite, enumeramos todos los pares. Para cada par de duración $c$, los cocientes que hay que cubrir para $M_j$ fijo y $\ell_j$ suficientemente grande están en $[0.9cM_j,2.1cM_j]$. Este rango queda cubierto por dos intervalos de la forma $[M',2M']$. En la extracción $j$ elegimos primero $M_j$ en la sucesión de fallo con suma de las cotas límite de (D1) para los primeros $j$ pares menor que $2^{-j-1}$, y después $\ell_j$ entre los testigos suficientemente grande para que la suma efectiva sea menor que $2^{-j}$. La invariancia por traslación permite aplicar las mismas cotas en todas esas cajas.

Por [D] acoplamos, tras extracción, los campos libres de uno y dos caminos con convergencia casi segura en compactos, incluyendo los extremos repetidos. Los entornos discretos se incorporan con sus leyes condicionales dados los campos. Borel–Cantelli asegura que para cada par racional fijo se cumple eventualmente el piso $[(1-2d)\kappa_\infty-e]m'_j/\ell'_j$ para el defecto con visita obligada de su fracción central. Con probabilidad positiva existen infinitos testigos del fallo de (L). En esa realización, la compacidad de los caminos casi óptimos [D] da una subsucesión que converge como grafos completos a una geodésica $\xi$ entre sus extremos límite. Estos extremos pueden ser aleatorios.

Aplicamos [Da, Lema 3.3(1)] a la restricción de $\xi$ a $[v/2,1-v/2]$. Hay una geodésica $\gamma$ de extremos racionales con $0<u_0<v$, $1-v<u_1<1$ que coincide con $\xi$ en $[v,1-v]$. Los óptimos discretos de ese par convergen a $\gamma$ por unicidad simultánea para los pares racionales. En cada uno de los intervalos $[v,2v]$ y $[1-2v,1-v]$ el óptimo discreto y la cadena testigo deben compartir una marca para $j$ grande. En caso contrario, acotamos en esa franja sus dos tramos por el óptimo doble. Cada tramo tiene déficit $o(s_{m_j})$ respecto del libre entre sus propios cortes, por reemplazo del tramo en su cadena global. Los pares de extremos convergen a los mismos dos puntos $z,z'$ de $\gamma$, y los centros afines se suman exactamente. La cota superior de [D] con extremos móviles daría

$$
2\mathcal{L}(z;z')\le \mathcal{L}_2(z^2;(z')^2),
$$

donde $z^2$ denota dos copias de la coordenada espacial al tiempo de $z$. Un optimizador disjunto [DZ, Teo. 1.7] daría entonces dos geodésicas escalares diferentes entre puntos interiores de $\gamma$, contra [Da, Lema 3.3(3)].

Injertamos en el óptimo racional el tramo de la testigo comprendido entre las dos marcas comunes. Toda fila obligada por (D1) en la caja racional queda entre las marcas: $c>1-2v$ implica $dc>2v$. El déficit del injerto es a lo sumo el déficit total de la testigo, porque el óptimo libre entre las marcas también se puede injertar en ésta. Esto contradice el piso racional, pues $c[(1-2d)\kappa_\infty-e]>\kappa_\infty-\epsilon$. Queda probado (L).

<a id="apartado-10"></a>

## 10. Ley de la altura y convergencia del campo crítico

**La pérdida en la caja global.**

Escribimos $E_k=L(t,k)-h_F(t,k)$, $Q=k/\ell$ y $g(t,k)=t+2\sqrt{tk}$, con $\ell=t/k$. El argumento inferior requiere $k,\ell\to\infty$ y $Q\to\infty$, además del límite escalar libre y de las estimaciones de itinerarios de [U]. Dividimos las filas en $N=\lfloor k/\lceil M\ell\rceil\rfloor$ franjas de tamaños equilibrados $m_i\in[M\ell,2M\ell]$ para parámetros grandes. Con $m=k/N$ y $M$ fijo se tiene

$$
Q/(Ns_m)=O_M(s_m^{-1}),\qquad
 \sigma/(Ns_m)=N^{-2/3},\qquad \sigma=\sqrt\ell\,k^{1/3}.
$$

Como $L-g=O_{\mathbb{P}}(\sigma)$, cualquier óptimo plano con $E_k\le(\kappa_\infty+1)Q$ tiene peso $\ge g-Ns_m$ salvo probabilidad que tiende a cero.

En cada corte entre franjas dividimos el tiempo físico en celdas de ancho $w_m$ alrededor de la característica. Por [U, (S1)–(S2)], salvo probabilidad $O(e^{-cN})$, los itinerarios de todo camino de ese peso tienen variación total a lo sumo $DN$ en índices de celda. Hay a lo sumo $e^{c_DN}$ itinerarios de esa variación para una celda inicial fija. Dado $\eta>0$, se elige $R$ con $D/R<\eta/2$. A lo sumo $\eta N/2$ pasos de cada itinerario tienen desplazamiento mayor que $R$. En los demás pasos aplicamos (L) a la pareja entera de celdas, ampliando $R$ por una constante para cubrir sus extremos y los redondeos. En un itinerario determinista los sucesos de fallo de distintas franjas son independientes por disjunción de filas. Si $p$ acota sus probabilidades, la probabilidad de que algún itinerario tenga al menos $\eta N/2$ de estos fallos está acotada por

$$
e^{c_DN}2^N p^{\lfloor\eta N/2\rfloor}.
$$

Por (L) se puede fijar $M$ y después tomar $\ell$ grande para que esta expresión sea $O(e^{-c_\eta N})$.

En una franja completamente atravesada, la cadena física debe visitar todas las filas interiores. En la representación plana, la prolongación virtual de duración cero tiene desplazamiento al menos $m^{1/3}-O(1)$ y está entre los pasos largos. Puede haber además una franja parcialmente atravesada en el extremo libre. Por consiguiente al menos $(1-\eta)N-O(1)$ franjas realmente cruzadas pierden $(\kappa_\infty-\eta)m_i/\ell$ o más. Al reemplazar simultáneamente sus tramos por óptimos libres entre los mismos cortes se obtiene una cadena libre global. Las pérdidas se suman. Haciendo $\eta\downarrow0$ llegamos a

$$
\mathbb{P}\{E_k/Q<\kappa_\infty-\epsilon\}\longrightarrow0
       \qquad(\epsilon>0). \tag{G1}
$$

Para $k=t^{a+o(1)}$, $2/3<a<1$ fijo, la cota superior de la reparación y la concentración de los puntajes ya demostradas dan $\mathbb{E}(E_k/Q-\kappa_\infty)_+\to0$. La parte negativa converge a cero en media por (G1) y está acotada por $\kappa_\infty$. Así,

<a id="eq-g2"></a>

$$
E_k/Q\longrightarrow\kappa_\infty
                 \quad\text{en }L^1. \tag{G2}
$$

En ese régimen, si $C_k$ es la suma de costos individuales con la convención finita de esta nota, la convergencia $C_k/Q\to\kappa_\infty$ en $L^1$ da asimismo $\mathbb{E}|C_k-E_k|=o(Q)$.

**Distribución puntual.**

Si $k/t^{9/13}\to\beta\in(0,\infty)$, entonces $Q/\sigma=(k/t^{9/13})^{13/6}\to b_\beta=\beta^{13/6}$. El límite escalar de Poisson, (G2) y la comparación semilla–plano de [M, Teo. 3.3] dan, para todo $S\le G\le F$,

$$
\frac{h_G(t,k)-g(t,k)}{\sigma}
   \ \Longrightarrow\ \chi_{\mathrm{GUE}}-\kappa_\infty b_\beta .
 \tag{G3}
$$

En efecto, en el acoplamiento monótono la diferencia entre los extremos de la familia, dividida por $\sigma$, tiende a cero en probabilidad. La convergencia del defecto en (G2) se enuncia para el dato plano.

**Campo reiniciado.**

Sean $K_n/T_n^{9/13}\to\beta$, $\ell_n=T_n/K_n$, y sean $P_n,B_n^G$ los campos libre y de OSBD reiniciado en los mismos relojes, con coordenadas, escala vertical $\sigma_n$ y centrado afín de [M, (14.5)–(14.6)]. Para todo compacto $C\subset\{(x,s;y,t)\in\mathbb{R}^4:s<t\}$,

$$
\sup_{(x,s;y,t)\in C}\sup_{S\le G\le F}
 \left|P_n(x,s;y,t)-B_n^G(x,s;y,t)
               -\kappa_\infty b_\beta(t-s)\right|
          \xrightarrow{\mathbb{P}}0. \tag{G4}
$$

Por tanto, en el acoplamiento libre de [M, Prop. 14.14], los campos físicos convergen en probabilidad, localmente de modo uniforme, a $\mathcal{L}(x,s;y,t)-\kappa_\infty b_\beta(t-s)$, uniformemente en los perfiles indicados. En el entorno original la identificación del campo límite se entiende en ley en esa topología. La linealidad en $t-s$ usa la misma normalización vertical global en todos los subrectángulos.

Para el piso de $P_n-B_n^F$ se fija la partición absoluta en franjas de $m=\lceil M\ell_n\rceil$ filas para todos los rectángulos de $C$. Un rectángulo de duración macroscópica $t-s$ contiene $N=(t-s)K_n/m+O(1)$ franjas completas. Los dos trozos parciales tienen exceso sobre la tangente a lo sumo $C'(\sqrt{T_n}+m)\log(2+K_nT_n)$ salvo probabilidad que tiende a cero, simultáneamente por [M, Lema 13.3]. Al ser $\inf_C(t-s)>0$, ese error es $o(Ns_m)$: en la escala crítica $Ns_m$ es de orden $T_n^{25/39}$ para $M$ fijo. El libre dista del centrado tangente en $O_{\mathbb{P}}(\sigma_n)$ en todo $C$ por su convergencia uniforme. Todo camino cuyo defecto bruto sea a lo sumo $(\kappa_\infty+1)Nm/\ell_n$ satisface entonces el umbral de peso de las franjas completas. La probabilidad exponencial de fallo del conteo de itinerarios absorbe el número polinómico de elecciones de franjas y celdas extremas. El argumento de (G1) da, simultáneamente, una pérdida de al menos $(1-\eta)(\kappa_\infty-\eta)Nm/\ell_n-o(Q_n)$, donde $Q_n=K_n/\ell_n$. Usando $Q_n/\sigma_n\to b_\beta$ y haciendo $\eta\downarrow0$ obtenemos el piso requerido.

Para el techo de $P_n-B_n^S$ se redondean ambos extremos hacia el interior a la malla finita de nivel $j_0$ de [E, §3]. En cada par de esa malla los parámetros físicos $k',t'$ satisfacen $(k'/\ell')/\sigma_n\to b_\beta\Delta$, con $\ell'=t'/k'$ y $\Delta$ la duración macroscópica del par. Por (G2) y [M, Teo. 3.3] vale allí la cota puntual para la semilla. Para interpolar, los conectores diádicos de [N, N3] llevan, además de su fluctuación de forma, el presupuesto $A k'/\ell'=O(Q_n2^{-j})$ en el nivel $j$. La suma de estos términos, en unidades $\sigma_n$, es $O_\beta(2^{-j_0})$. Las fluctuaciones se suman mediante el encadenamiento inferior de [E, §3]; el último conector se controla por [N, N1, paso 3], que admite $K_n=O(T_n^{9/13})$. La superaditividad del núcleo semilla suma el valor en la malla y los dos conectores. La continuidad del término lineal y el módulo de continuidad tenso de $P_n$ en un compacto ligeramente mayor permiten enviar $j_0\to\infty$ después de $n\to\infty$. Las dos desigualdades y el orden $B_n^S\le B_n^G\le B_n^F$ prueban (G4).

**Primera corrección de la forma plana.**

Sea $\gamma(\ell)=\lim_{n\to\infty}n^{-1}\mathbb{E} h_F(\ell n,n+1)$ la forma de [S, (S1)]. Tomamos $k=\lfloor\ell^{7/3}\rfloor$, $t=\ell k$, que da $a=7/10$. En esta familia, [S, (S3)] implica

$$
\left\|E_k/Q-\ell\,[\ell+2\sqrt\ell-\gamma(\ell)]\right\|_2
     =O\!\left(\ell^{-1/24}\log^{3/2}(2+kt)\right)=o(1).
$$

Por (G2), a lo largo de toda sucesión $\ell\to\infty$ se obtiene

$$
\gamma(\ell)=\ell+2\sqrt\ell-\frac{\kappa_\infty}{\ell}
                                      +o(\ell^{-1}).
$$

Para $a>9/13$ fijo, $Q/\sigma\to\infty$. Queda abierta la distribución de las fluctuaciones en escala $\sigma$ por encima de la ventana con el centrado corregido: el error $o(Q)$ de (G2) aún puede superar esa escala.

<a id="apartado-11"></a>

## Manuscritos y referencias

- **[V]** *Umbral exacto de campos, equilibrio local de Palm y costo local exacto en OSBD*, nota revisada en este informe, 9 de diciembre de 2026, §§1–5.

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*, revisión interna del 31 de octubre de 2026. Acoplamiento §2.4, Teo. 3.3, Lemas 5.10 y 7.1, Prop. 8.2, §§9–14.

- **[\[2\]](OSBD_conteo_geodesico_3_4.md)** *Las filas omitidas por la geodésica canónica de Poisson LPP*, 31 de octubre de 2026. Flujos y localización, pp. 2–4, y fibras espaciales, pp. 5–11.

- **[\[P\]](palm_fila_omitida.md)** *La ley de Palm de una fila omitida*, versión 3, 9 de noviembre de 2026. Lemas 1, 3 y 6, Teoremas 8, 10, 12, 14 y 15.

- **[R]** *Revisión de la ley de Palm*, 9 de noviembre de 2026, Teo. 1 y §2.3.

- **[\[C\]](OSBD_cierre_Palm_sin_logaritmo.md)** *OSBD: cierre de la estimación de Palm*, 9 de noviembre de 2026. En particular la estimación ponderada (10), Prop. 4 y el control en tándem de dos filas.

- **[E]** *OSBD en la escala crítica y convergencia uniforme al directed landscape*, 5 de noviembre de 2026, §3.

- **[N]** *Nota de trabajo OSBD*, versión 2, 8 de diciembre de 2026, N1–N4; para la comparación estacionaria inferior, Lema 3.1 de la primera versión.

- **[\[U\]](OSBD_umbral_critico_y_omisiones.md)** *El umbral del centrado de Poisson en OSBD*. Conteo de saltos de dos filas, §§1–2, compactos e itinerarios, §§4–6.

- **[D]** *Dos caminos disjuntos en Poisson LPP cerca del eje*, 8 de diciembre de 2026. Convergencia de dos caminos disjuntos y compacidad de caminos de peso casi óptimo.

- **[T]** *Inserción en tándem, borde terminal y ahorro colectivo*, 10 de noviembre de 2026, Prop. 5 y comparación por marcas comunes, pp. 8–9.

- **[S]** *OSBD: fijación y selección*, sección sobre la forma termodinámica, (S1)–(S7).

- **[Da]** D. Dauvergne, *The 27 geodesic networks in the directed landscape*, Lema 3.3. [arXiv:2302.07802](https://arxiv.org/abs/2302.07802).

- **[DZ]** D. Dauvergne y L. Zhang, *Disjoint optimizers and the directed landscape*, Teo. 1.7. [arXiv:2102.00954](https://arxiv.org/abs/2102.00954).
