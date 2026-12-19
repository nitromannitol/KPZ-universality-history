# Auditoría integral de ganancias, ramas y contacto marcado

Revisión interna independiente de 31–34. Santiago de Chile, 14 de diciembre de 2026. Primero reconstruí la cadena con los resultados anteriores del núcleo. Después contrasté los dictámenes, las versiones anteriores y los puntos de uso indicados en §6. El inventario de §9 fija las versiones y las líneas. Las referencias de tipo 31 L13 apuntan al capítulo de la carpeta de prueba.

**Dictamen.** Verifico las implicaciones de N090, N092, N107 y N111. No hallé una brecha en el conteo de ramas ni en el transporte desde el contacto a la separación. El exponente del reloj sólo se usa mediante los márgenes estrictos de 22. La última especialización de 32 L77 a potencias exactas presupone (CU). El argumento para (CU) en el resto del núcleo queda fuera de este dictamen.

| Líneas | Alcance comprobado | Qué podía fallar |
|---|---|---|
| 31 L3–60 | Losa límite independiente del perfil, simetría, asociación, invariancia | Usar una simetría discreta falsa o consultar el pasado al interpolar |
| 31 L64–105 | Ganancia puntual en algún desplazamiento determinista con constantes uniformes | Una reposición de la pérdida por los dos semiejes exteriores |
| 32 L3–55 | Tasa y minorante en toda la ventana | Omitir el desplazamiento del destino o comparar centros a un tiempo demasiado largo |
| 32 L59–77 | Mayorante con extremos libres, fin del prefactor para cada pareja y varianza con piso | Asignar momentos ordinarios al crudo sin acceso |
| 33 L7–44 | Brecha finita de media, (Paso-negativo) y (Grupo) | Multiplicar ensayos de caminos elegidos dependientemente |
| 33 L48–79 | Consistencia en ambos sentidos, (Ramas), (Orígenes) y supervivencia | Contar sólo los saltos, perder la cara de cobro, pagar una unión sobre las filas de salida |
| 34 L3–33 | Ley sesgada, separación única y lista que la realiza | Empate a la izquierda, accesos cruzados ausentes, cambio de horizonte |
| 34 L38–71 | (Palabra) y (Zona) | Sesgo del vacío, multiplicidad del borrado, edades menores que uno |

Los §§7–8 dan **candidatas para otra revisión**. El §7 calcula directamente la masa de contactos muy recientes. El §8 propone una cota simultánea del déficit de los puentes y momentos exponenciales del número de ramas y del número de orígenes. Las pruebas de los §§1–6 son independientes de esas mejoras.

## 1. Hipótesis y convenciones

Fijo $K\Subset I$ y una ampliación compacta interior antes de elegir las constantes. Las pendientes y las posiciones de las ventanas son deterministas. Los resultados uniformes valen para cualquier sucesión de esos parámetros. El ambiente de una losa consta de relojes de Poisson independientes de tasa uno. Cuando se usa equilibrio ordinario, su entrada de ley $\mu_r$ es independiente de la losa futura. En §5 introduzco la ley sesgada $\nu_n$ y especifico los auxiliares frescos. Los §§7 y 8.4 retoman esa misma ley.

Por 01 L5–39, 03 L5–28, 67 y 06 L198–204,
$$
 r=-G'(c),\qquad c=v'(r)\in(0,1),\qquad j=v(r),\qquad G(c)=j-cr\ge1.
$$
El perfil ordinario satisface $\mathbb E(h_i-h_0)=-ri$ para ambos signos de $r$. Escribo $\mathcal H=H+r\Delta i-jt$ para el premio óptimo en duración $t$ y $Z_r$ para la expresión de una trayectoria. El premio de un camino suma los cobros verticales y los avances, siempre por la fila posterior en tiempo físico. Los intervalos ordinarios cuentan $(a,b]$. Si se corta en una marca, su cobro se asigna a un solo tramo. Sin acceso $H=-\infty$. En momentos ordinarios $\mathcal H^+=H^++r\Delta i-jt$ significa aplicar el piso al premio antes de centrarlo. Para la parte positiva de una variable $V$ uso $(V)^+$.

De 22 L5–52 se dispone de $w_h=v'(r+h)-v'(r-h)$, $t_r(b)=b^2/w_{1/b}$, $B_t=t_r^{-1}(t)$ a tiempos grandes, $R_t=B_t^2$ y
$$
 d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta
 \quad(1\le s\le t),\qquad 0<\theta<1/3<\Theta<1/2.
$$
Para $t$ pequeño se conserva la extensión de 22. En particular $R_t=o(t)$ uniformemente. Los dos incrementos unilaterales de $v'$ en radio $h$ son comparables con $w_h$. La comparación $B_s(z)\asymp_D B_s(r)$ se usa con $|z-r|\le D/B_s(r)$. No se presupone que $w_h/h$ sea acotado.

## 2. Ganancia a una pareja determinista

### 2.1. Extracción, simetrías y techo de 31 L3–35

La negación uniforme permite elegir $T_a\ge a$, $r_a\in K$ tales que, para cada entero $m$ a distancia $\le aR_{T_a}$ de $cT_a$, la probabilidad de premio centrado $\ge B_{T_a}/a$ es menor que $1/a$. Tomo una subsucesión de pendientes convergentes. En ella escribo $c_*,j_*$ para los límites y $B,R$ para las unidades variables.

Para el perfil linealmente interpolado, con $n=\lfloor R\rfloor$, cambiar a la unidad real $R$ equivale a leer (Perfil) en $Rx/n$ y multiplicar por $\sqrt{n/R}$. Por 16 L63–68 se conserva el ajuste local. Para los premios uso 26 L3–27, 54–72. Las fechas cero y uno son nodos de la malla diádica indicada. La sección espacial interpolada emplea sólo los relojes de $(0,T]$. También bastaría la aproximación de listas finitas por los crudos a fechas exactas. Por tanto al extraer conjuntamente $X,L$ se conserva la independencia. La falta de acceso sobre cada compacto se elimina antes de identificar los crudos.

En un par racional $x,y$ el avance es $\lfloor cT+Ry\rfloor-\lfloor Rx\rfloor$, dentro de la ventana para $a$ grande. Por traslación y Portmanteau en $(\epsilon,\infty)$, para cada $\epsilon>0$ la probabilidad límite allí se anula. La continuidad proporciona el techo $L\le0$ simultáneo. La elección del entero de (Subir) se efectúa fuera del muestreo de relojes.

Para una lista finita reflejo **una sola** configuración. Por 23 L89–100 la identidad discreta iguala máximos de dos vecinos. El avance es $cT+O(R+1)>1$ eventualmente. Si las filas son $i,j'$, las reflejadas y trasladadas son $\lfloor cT\rfloor-j',\lfloor cT\rfloor-i$, a distancia acotada de las pedidas en $(-y,-x)$. En ambos campos el reemplazo del máximo por la primera coordenada cuesta el módulo a radio $C/R$ y $|r|/B$ de precio. Este radio es admisible en (Cuatro) ya que $R=o(T)$. Luego la ley de $L$ es invariante bajo $(x,y)\mapsto(-y,-x)$, además de la traslación común de 26 L72.

Los premios con piso son crecientes al añadir marcas. Las funciones acotadas crecientes admiten asociación por integración de niveles y 01 L121–134. Se pasa al límite con funciones continuas acotadas. Para sucesos decrecientes de supremo $\le h$, sobre conjuntos finitos se aproxima la indicadora por funciones continuas que valen uno hasta $h$ y descienden a cero en $h+1/a$. Así se respetan los átomos. Una sucesión densa y convergencia acotada extienden el resultado a conjuntos no acotados e intersecciones finitas.

A distancia $a=|k-i|$ entre celdas, los redondeos dejan a lo sumo tres celdas de inicio y una oscilación transversal en unidades $R$ de al menos $a-3$. Con $\rho$ el descuento de 25 L3–9, superar $-\rho a/4$ exige un exceso total $\ge \rho a/4$ para $a$ grande. Primero se fija la pareja de celdas, luego se pasa al límite en la condición abierta del supremo, usando acceso e interpolación. Así resulta (Losa-lineal) con constantes independientes de los índices. Se pueden sumar los fallos en el límite sin convergencia uniforme de los campos en todo el plano.

### 2.2. Perfil ordinario de entrada y salida en 31 L39–60

Trasladar y reanclar en una fila de la malla, y controlar la fracción restante por ajuste, da incrementos estacionarios. El máximo en $[-D,D]$ tiene norma $q$ acotada por $C_q\sqrt D$ en el límite por 16 L3–9, restando el extremo en los sufijos. Esto permite pasar las medias.

Para $x\ne0$ y $l=\lfloor |x|R\rfloor$ se usa la ley de $-\operatorname{sgn}(x)(S_l-rl)/B$ hasta una fila. En un test convexo Lipschitz se reemplaza $S_l-rl$ por la corriente centrada a $l/c$, a costo $o(B)$ en primera norma por 13 L55–63. El cambio de signo preserva convexidad. Se aplica 03 L133–138 sólo a la corriente, con ambas observaciones en la misma fila y fecha inicial $0$ en la comparación convexa. La Poisson centrada dividida por $B$ tiene varianza tendiente a $j_*|x|/c_*$ y segunda norma acotada. Su límite normal da el orden convexo de (Piso-límite). En particular cada test $(u-b)^+$ tiene media estrictamente positiva para $X(1)$, por alto que sea $b$. También $\mathbb E[(X(\pm D))^+]\ge d\sqrt D$.

Sobre anillos espaciales de radio $2^m$, Markov con el límite de 16 da un costo $C_{\epsilon,q}2^{-mq/2}$ para que el módulo del perfil supere $\epsilon 2^m$. Junto a (Losa-lineal), por suma de fallos en las celdas, se obtiene $X(x)+L(x,y)\to-\infty$ al crecer $|x|$, localmente uniforme en $y$. El máximo $Y(y)=\max_x\{X(x)+L(x,y)\}$ se alcanza y es continuo.

Para $k=\lfloor cT+Ry\rfloor$ el máximo finito se identifica exactamente por 01 L17–22,
$$
 \frac{h_k(T)-h_0(0)+rk-jT}{B}
 =\max_i\left\{\frac{h_i(0)-h_0(0)+ri}{B}
                   +\frac{\mathcal H_T(i,k)}{B}\right\}.
$$
El recorte $|i|\le DR$ cuesta una probabilidad que tiende a cero al crecer $D$, para cada lista finita de llegadas, por 19 L100–109 y 22 L47–52. A $D$ fijo se pasa por continuidad del máximo, acceso y malla densa. En cero se obtiene media nula por el tránsito de 18 L3–12 con segunda norma acotada tras la división por $B$. Restando ese valor se observan incrementos del perfil final, con error de redondeo de una fila. Por equilibrio y continuidad $Y-Y(0)$ tiene la ley del proceso $X$. Esta identidad y el control del infinito valen aun sin el techo supuesto.

### 2.3. Pérdida interior y reposición desde el borde en 31 L64–105

Si $\sup_y L(0,y)=0$ casi seguramente, por reflexión el máximo entrante en cero es cero. Su menor maximizador $x_*$ es medible por restricción a compactos, con cola exponencial por suma de (Losa-lineal) al nivel cero. Dado $L$, $X(x_*)$ está centrada y su primera norma condicional es $\le C\sqrt{|x_*|}$. La diferencia $Y(0)-X(x_*)$ es no negativa de media nula. La igualdad forzada implicaría
$$
 X(x_*+1)-X(x_*)\le-L(x_*+1,0).
$$
El lado izquierdo dado $L$ tiene ley $X(1)$, el derecho es una constante finita. Es imposible. La coercividad en el otro extremo, uniforme en inicios compactos, hace continua la función $\sup_y L(x,y)$. Eligiendo por unión numerable un radio y un nivel de pérdida, cubriendo después la unidad por un número finito de intervalos trasladados y usando asociación decreciente, se obtiene (Perder) con $h,\varepsilon>0$ fijos para la ley límite.

Para $D\ge2$ entero tomo $M_D=\max_{[0,D]} X$. Por 30 L3–13 y 120–122 con $N=D-1$, la cantidad de celdas unitarias enteras que tocan $\{x\in[0,D]:X(x)\ge M_D-h\}$ es $\le k_h$ con probabilidad al menos $1/12$. Dado el perfil, el conjunto seleccionado es fijo. Por independencia y asociación la probabilidad de perder en todas es $\ge\varepsilon^{k_h}$. Para las restantes basta el techo. Así el déficit esperado del máximo restringido es $\ge h\varepsilon^{k_h}/12$, independiente de $D$.

Verifiqué el paso que impide recuperar esta cantidad desde el exterior. Para tests cilíndricos Lipschitz acotados sobre ventanas de radio $A$ con reanclaje en $0,m$, tomo $n=\lfloor R\rfloor$ y $l=\lfloor mn/2\rfloor$. Si $m>12(A+1)$, el primer soporte está en $[-l/4,l/4]$, usa $O_A(n)$ gradientes y cuesta $O(n^{-1/2})$ en distancia de suma. El segundo soporte queda en $|i|\ge l$ porque se reancla localmente. Por 28 L27–33 la covarianza es $O_A(m^{-1/2})$, también tras tomar el límite primero a $m$ fijo. Densidad en segunda norma e invariancia de la ley por reanclaje dan mezcla. La finitud del supremo en cada semieje es invariante y no puede tener probabilidad uno, pues Cauchy–Schwarz y el piso positivo de la media dan $\inf_D\mathbb P(X(\pm D)>d\sqrt D/2)>0$. En consecuencia $M_D-X(0)\to\infty$ casi seguramente y $M_D-X(D)\to\infty$ en probabilidad por traslación al intervalo $[-D,0]$.

Para el borde izquierdo enumero $[-i-1,-i]\times[k,k+1]$, $i,k\ge0$. Hay $a$ pares a distancia de índices $a=i+k+1$. El supremo $A_i$ del módulo del incremento desde el borde tiene norma $q$ a lo sumo $C_q\sqrt a$. En el éxito de (Losa-lineal) se paga
$$
 \mathbb E[(A_i-d_0a)^+]\le (d_0a)^{1-q}\mathbb E A_i^q\le C_q a^{1-q/2}.
$$
En el fallo el techo y Cauchy–Schwarz dan $C\sqrt a\,e^{-d_1a/2}$. Con multiplicidad $a$ hay suma finita si $q>6$. Lo mismo vale desde la derecha con ancla $D$. Los supremos exteriores relativos $U$ de 31 L91–98 tienen partes positivas integrables y leyes fijas por traslación e independencia del perfil y la losa. Si $G$ es la distancia correspondiente al máximo,
$$
 \mathbb E[(U+h-G)^+]
 \le\mathbb E[(U+h)^+\mathbf1_{\{U+h>M\}}]+M\mathbb P(G<M).
$$
Hacer crecer primero $D$ y luego $M$ basta, sin independencia de $G,U$. La igualdad de las medias $\mathbb E\max_{[0,D]}Y=\mathbb E M_D$ contradice la pérdida estricta al crecer $D$. Esto descarta la sucesión adversa y da (Subir) uniforme.

## 3. La tasa de la cola derecha y la masa a ambos lados de cero en 32

**L3–21.** Para $B_T\le x\le a_0T$, con $a_0$ menor que el mínimo de $h_0 w_{h_0}$ en el compacto, la ecuación $x=T w_{1/b}/b$ tiene una única solución en $[1/h_0,B_T]$. El lado derecho decrece estrictamente hasta $B_T$. Así $N=N_T(x)=x/b=T/t_r(b)\ge1$. Si $b'$ corresponde a $\lambda x$ con $\lambda\ge1$ en el dominio, por 22 L5–11
$$
 d(b/b')^{1+\alpha}\le\lambda\le C(b/b')^{1+\beta},
 \qquad \frac{N_T(\lambda x)}{N_T(x)}=\lambda b/b'.
$$
Las potencias extremas son $1+1/(1+\beta)$ y $2-\alpha/(1+\alpha)$. Vale la elección común de $\omega$ en L21.

**L25–49.** El avance $m$ de (Subir) es fijo en las primeras $q$ losas de longitud $s$. En $t=Lqs$ resta $k=n-qm$. Primero elijo $\epsilon(A+1)\le\zeta/4$, después $L$ tal que $(A+1)/L\le d_3\epsilon^\beta$. Sólo entonces aumento $q_0$ hasta que $DC(1+L)^{2\Theta}q^{2\Theta-1}\le1$. En particular
$$
 |k-ct|=|(n-cT)-q(m-cs)|\le(A+1)qR_s .
$$
La cota vale aunque ambos desvíos sumen. Dividir por $t$ y usar $R_s/s=w_{1/B_s}$ da una velocidad cubierta por la ventana $r\pm\epsilon/B_s$, por 22 L5–21. Si $v'(z)=k/t$, la identidad para el cambio de precio es
$$
 Z_r=Z_z-(z-r)(k-ct)+t[v(z)-j-c(z-r)]\ge Z_z-\epsilon(A+1)qB_s .
$$
El último corchete es no negativo por convexidad. En la última losa (Puentes) a precio $z$ y Markov dan un error de probabilidad $\le C L^\Theta q^{\Theta-1}/\zeta+C e^{-d Lqs}$ para el crudo al umbral $-(\zeta/4)qB_s$. Se compara $B_t(z)$ con $B_s(z)$ por el reloj y sólo entonces con $B_s(r)$ por los centros a escala $s$. Se aumenta $q_0$ y luego $s_0$ para obtener probabilidad de éxito $\ge1/2$. Cortes, posiciones y precios son deterministas. La independencia de las losas y la aditividad dan $p^q/2$ para alcanzar $(\zeta/2)q B_s$.

**L51–55.** Para $q=\lceil C_*N\rceil$ y $C_*\ge q_0\ge1$,
$$
 \frac{t_r(b)}{2(1+L)C_*}\le s=\frac{t_r(b)N}{(1+L)q}\le t_r(b),\qquad
 q B_s\ge d(1+L)^{-\Theta}(q/N)^{1-\Theta}x .
$$
Fijo $C_*$ grande para cubrir $x$. Luego escojo $b_0$ con $\inf_K t_r(b_0)\ge2(1+L)C_*s_0$ y reduzco $a_0$ por debajo de $\min_K w_{1/b_0}/b_0$. Esto asegura $s\ge s_0$ incluso en el extremo superior del rango y da el minorante exponencial.

**L59–77.** En 25 L57–63 uso $b'=C'b$, $C'\ge\max(1,2C_0)$. Si $b'\le B_T$, entonces $C_0T/t_r(b')\le C_0N/(C')^2\le N/(2C')$ y elijo $u=N/(2C')$. Si $b'>B_T$, $N\le C(C')^{2+\beta}$ y basta el prefactor. El toque puede ser en un tiempo aleatorio. La celda se prescribe antes de revelar los relojes.

Para una pareja fija llamo $F$ al fallo de acceso. En la ley ordinaria
$$
 Y=H^+_{0,T}(0,n)+rn-jT\le W_T^{\,n}(r)-jT+(rn)^+\mathbf1_F .
$$
En $F$ se usa la opción vertical del máximo libre con destino $n$. Así $\mathbb E Y\le C_D T e^{-d_DT}$ por 01 L26–31 y 23 L53–60. Como $\|Y\|_2\le C_D B_T$ y $\mathbb P(Y\ge B_T,F^c)\ge a=e^{-C}$,
$$
 aB_T/2\le\mathbb E[(Y)^-]\le aB_T/4+C_D B_T\sqrt{\mathbb P(Y\le-aB_T/4)}
$$
a $T$ grande. Aun restando el error de acceso queda una probabilidad $\eta>0$ de signo negativo con acceso. Para $1\le N\le M$ se usa $1-\eta\le\exp[-(-\log(1-\eta))N/M]$. Para $N\ge M$ se absorbe el prefactor en el exponente con $M$ grande. Este mayorante sin prefactor es puntual uniforme. En dos copias independientes de $Y$ los eventos opuestos, en ambos órdenes, dan $\operatorname{Var}H^+\ge a\eta(1+a/4)^2B_T^2$. La segunda norma da el otro sentido.

## 4. Ramas desde datos finitos y desde equilibrio

### 4.1. El signo estricto es anterior a 31–32

En 33 L7–28 tomo $D$ como distancia transversal de centros en unidades $R_s$, con diámetros $\le\delta R_s$, $\delta\le1$. Si $U$ es el máximo crudo dividido por $B_s$, en todas las conexiones la oscilación es $\ge D-1$. Integrando 25 L3–9 desde las celdas de partida, para algún $\lambda_0>0$ pequeño y el coeficiente $\rho$ de descuento,
$$
 \mathbb E e^{\lambda_0 U}\le C e^{-\lambda_0\rho(D-1)} .
$$
Un máximo vacío contribuye cero. Fijo $D_0$ para hacer la cota $\le e^{-1}$ si $D>D_0$. A $\lambda\le\lambda_0$ Jensen mantiene $e^{-\lambda/\lambda_0}$.

Para $D\le D_0$ e intervalos no vacíos traslado una fila de $I$ a cero y fijo $y\in J$. Pongo $M=\max_{I\times J}\mathcal H_s^+/B_s$. En una pareja sin acceso su valor antes de dividir es $-sG(c)+O_{D_0}(R_s)<0$ para $s$ grande. Por 23 L53–60 y 25 L3–9 se controlan $\|M\|_2$ y $\mathbb E\exp(\lambda_0(M)^+)$, reduciendo $\lambda_0$ si hace falta. Para el equilibrio auxiliar pongo
$$
 X_i=h_i(0)-h_0(0)+ri,\qquad Y_k=h_k(s)-h_0(0)+rk-js .
$$
Se tiene $\mathbb E Y_y=0$, $\|Y_y\|_2\le C_{D_0}B_s$ por tránsito y oscilación final desde $\lfloor cs\rfloor$. En acceso total,
$$
 MB_s\le Y_y+O,\qquad
 O=\sup_{i\in I}|X_i|+\sup_{k\in J}|Y_k-Y_y|,\qquad
 \mathbb E O\le C\sqrt\delta\, B_s .
$$
Esto usa máximos de 16 en ambas direcciones. El costo de redondear un diámetro en una fila, si se usa esa convención, es $O(1)$ adicional antes de dividir.

Con $a=\lfloor R_s\rfloor$, (Puentes) y acceso dan, con probabilidad $\ge1/2$, todos los premios crudos de $(I\cup\{a\})\times J$ en $\pm K_0 B_s$ para $K_0$ fijo. Independientemente, $\mathbb P(X_a>(2K_0+1)B_s)\ge p_{K_0}>0$ para $s$ grande. Para verlo se prueba directamente con $(x-2K_0-1)^+$ sobre $X_a/B_s$, como en §2.2 usando sólo 03, 13 y 16. En toda extracción convergente la media límite inferior domina el test de la normal de varianza $j_*/c_*>0$. La segunda norma acotada y Cauchy–Schwarz dan el minorante uniforme por compacidad. Ninguna conclusión de 31 es necesaria.

En la intersección, la opción por $a$ da $Y_y-M B_s\ge B_s$. Fuera de ella y con acceso basta $O$. En la excepción de acceso se usan las segundas normas con Cauchy–Schwarz. Resulta
$$
 \mathbb E M\le-p_{K_0}/2+C\sqrt\delta+C_{D_0}e^{-ds}.
$$
Fijo $K_0$, después $\delta$ y finalmente $s_0$. El término $\mathbb E[M^2 e^{\lambda(M)^+}]$ queda acotado para $\lambda\le\lambda_0/2$. Taylor y $U\le M$ dan (Paso-negativo) con un mismo $\kappa>0$ en ambos rangos de $D$.

### 4.2. Los itinerarios, los certificados y los empates

**33 L32–44.** En cada uno de $m+1$ cortes deterministas del tubo particiono su sección en intervalos ordenados de diámetro $\le\delta R_s$. Hay a lo sumo $N_m=\lceil C(1+D m^{2\Theta})\rceil$ por 22, con $s=T/m\ge s_0$. Para las listas de etiquetas no decrecientes de $k$ caminos hay $\binom{k+N_m-1}{N_m-1}$ posibilidades como máximo. Una lista por corte fija los itinerarios por rango, aun cuando se repitan.

Para un itinerario fijo pido que la suma de los $m$ máximos crudos llegue a $-AB_T$. Un paso puede usar una fila de su celda distinta de la del paso adyacente. Esto amplía el evento y mantiene la independencia entre losas. Markov a $\lambda/B_s$ da $\exp(\lambda A B_T/B_s-\kappa m)$. Es creciente y el conjunto de **todos** los cobros del camino, incluidos los saltos y permanencias, lo certifica. Al eliminar otras marcas el mismo recorrido sigue siendo admisible. La lista vacía vale si ya certifica la condición. Basta un recinto de medida finita por la monotonía de las filas físicas entre extremos. En 01 L121–134 se admite (BK) para pruebas repetidas y certificados disjuntos. Primero se aplica a los $k$ itinerarios fijos, luego se suman sus posibilidades. Así sale exactamente (Grupo). La independencia temporal en un itinerario y la ocurrencia disjunta entre itinerarios son dos pasos distintos.

Con $m=\lceil\sqrt k\rceil$, $A,D\le C_0 k^{1/4}$, los dos términos positivos en el logaritmo son a lo sumo
$$
 C k^{3/4+\Theta}\log(k+2),\qquad C k^{5/4+\Theta/2},
$$
ambos $o(km)$ porque $\Theta<1/2$. Si $k\le C_1(1+R_T)$, $T/m\ge d k^{1/(2\Theta)-1/2}$ para $k$ grande. La misma cuenta vale en una duración comparable a $T$.

**33 L48–50.** En una marca de $a$ los pares de filas antes y después son $(i,i)$ o $(a-1,a)$. Dos pares estrictamente ordenados antes del salto no pueden invertir el orden estricto. Ordenar las dos caras por separado conserva admisibilidad y multiplicidad de $a$ en la cara posterior. Por ejemplo $(a-1,a),(a,a)$ cobran ambos la misma marca, aunque sus filas anteriores difieran. Al tomar mínimo y máximo se conservan la suma de cobros, la de precios de entrada y el avance total. Para salidas ordenadas ambos nuevos valores están acotados por los óptimos respectivos y la igualdad de suma obliga a optimalidad. Por finitud se obtienen extremos puntuales, monótonos en la salida.

Una sustitución de prefijo se hace en la misma fila y **misma cara** del corte. En la lectura inversa el prefijo es el tramo físico derecho. El valor se sigue calculando en tiempo físico. Un prefijo mejor o un óptimo más extremo contradiría la elección. Dos elegidos con posición distinta en un corte no pueden encontrarse después en el sentido de lectura. Entre el corte y la salida tienen cobros disjuntos, también en lectura inversa. Esta propiedad exige el mismo desempate extremo para todas las salidas.

### 4.3. Del conteo a los momentos y a la intensidad

**33 L52–64.** Resto el máximo de $f$. Con acceso para todas las parejas, al comparar desde una fila de precio cero, (Puentes) da a cada elegido $Z_r\ge-LB_T$ salvo $C_{D,q} L^{-q}+C_D e^{-d_DT}$. El suceso se puede pedir antes de elegir una fila. Por (Exceso-total) usando las celdas de ambas puntas se obtienen el tubo de radio $C_D L R_T$ y techos de todos los prefijos y sufijos. Restarlos deja el piso $-C_D L B_T$ en **cada** subintervalo. En 24 L3–19 pongo $\delta_s=(1+s)/T\le2$, $V\le L$, con la posición inicial del subtramo acotada por $C_D L$ en las unidades de $R_T$. Para su oscilación normalizada $D_s$ queda
$$
 k_0\delta_s^{-\theta}D_s\le C_D L+C_D L^{1+\xi}\delta_s^{3\theta/4}\le C_D' L^2 .
$$
El piso y el módulo son simultáneos. Se puede condicionar en $f$ cuando es independiente de los relojes de la losa.

A fracción $\beta$ de lectura, si hay $k$ posiciones distintas elijo una salida por posición. Para $L=k^{1/4}$ los tramos finales sirven en (Grupo) con duración $(1-\beta)T$ y $A,D'\le C_{D,\beta}k^{1/4}$. El reloj da constantes comunes en compactos de $0<\beta<1$. Por tanto para $k$ grande y $k\le C_D(1+R_T)$,
$$
 \mathbb P(N\ge k)\le C_{D,q} k^{-q/4}+C_D e^{-d_DT}+e^{-d k^{3/2}} .
$$
Para $k$ mayor que el número de salidas, la probabilidad es cero. Al sumar con peso $k^{p-1}$ basta $q>4p$. El término intermedio cuesta $C_D(1+R_T)^p e^{-d_DT}$. Con una restricción previa y representantes finales ya buenos sólo se necesita la tercera probabilidad y la consistencia de prefijos. La estimación se hace en la ley original de la losa, sin dividir por la probabilidad de cumplir la restricción.

**33 L68–79.** En equilibrio con entrada infinita, el cono hacia cada destino es finito y la consistencia vale simultáneamente en los destinos enteros. Para $l\le 1+R_T$ basta confinar los dos elegidos extremos por 22 L47–52 y usar orden. Desde una fila fija próxima al eje inicial, 23 L53–60 da el piso de comparación en toda la ventana. La oscilación del perfil inicial en radio $C L R_T+2$ tiene norma $2q$ a lo sumo $C_q\sqrt L B_T$ por 16. Una pérdida superior a $C L B_T$ cuesta $C_qL^{-q}$. Los elegidos con distinto origen son disjuntos en toda la losa. La cuenta anterior con $k\le l$ da los momentos de $K_l(T)$.

Escribo $p(n)=\mathbb P(I_0(T)\ne I_n(T))$. Por monotonía y traslación $\mathbb E K_l=1+(l-1)p(1)$. Para $l=1+\lfloor R_T\rfloor$ resulta $p(1)\le C/R_T$, absorbiendo radios acotados, y por unión $p(n)\le\min(1,Cn/R_T)$. Para $l'=\lceil C_0R_T\rceil$ con $C_0$ suficientemente grande dos tubos hacia los destinos extremos tienen secciones iniciales disjuntas y contienen a ambos elegidos con probabilidad $\ge1/2$. Como $p$ es no decreciente,
$$
 1/2\le p(l')\le \lceil l'/n\rceil p(n),
$$
lo cual cubre también $n\ge l'$.

Cada fila inicial utilizada tiene un intervalo de destinos acotado inferiormente por la propia fila. Si $M(i,z)$ indica que $z$ es su primer destino, traslación y Tonelli dan
$$
 \mathbb P(0\text{ es utilizado})=\sum_z\mathbb E M(0,z)
 =\sum_i\mathbb E M(i,0)=p(1).
$$
Esta es supervivencia de un origen prescrito bajo la regla común de desempate.

## 5. De la ley de contacto a la separación

### 5.1. Construcción y marcado de 34 L3–19

Sea $\lambda$ el producto de la ley ordinaria, el conteo de filas y $du$ en $u<0$. En la notación de 09 L19–33, 53–58 y 17 L3–18, 100–105, la integral del contacto es $M_n=\int I_{0n}\,d\lambda$. Como $I_{0n}=D_{0n}+B_{0n}/2$, $B_{0n}$ se anula donde el área es cero. Luego
$$
 d\nu_n=\frac{I_{0n}}{M_n}\,d\lambda,\qquad
 0\le Z_*=\frac{B_{0n}}{2I_{0n}}\le1\quad \nu_n\text{-c.s.},
 \qquad \mathbb E_{\nu_n}Z_*=\frac{j}{2M_n}.
$$
El cociente de normalización $1/M_n\le2/j\le2$ es uniforme. El fondo de esta medida se evalúa antes de insertar las marcas. La coordenada $(i,u)$ se muestrea respecto de conteo y Lebesgue con peso de área.

Para el indicador $V$ de un valor entero del gradiente a tiempo racional $q$, dos entradas independientes $\mu_r$ propagadas desde $q-T$ por los mismos relojes dan dos muestras condicionalmente independientes de la ley del indicador dado el segmento de relojes. Dos veces la esperanza de la varianza condicional es la probabilidad de que los indicadores difieran. Por 10 L63–76 tiende a cero. Las proyecciones en esos relojes convergen a $V$ en segunda norma. Las elecciones simultáneas en filas, valores enteros y fechas racionales dan versiones compatibles. Evolucionarlas hacia adelante en cada ventana finita determina perfiles relativos para todos los tiempos y ambas caras de las marcas. El anclaje para una modificación finita se hace antes de ella. La construcción es para cada pendiente, sin prescribir un nulo común a todas.

Al ampliar el horizonte hacia el pasado, la parte posterior a un corte fijo se conserva. Por (Caminos), todo ganador desde las alturas del corte admite una extensión óptima al horizonte anterior. La proyección del mínimo puntual es entonces el mínimo entre aquellos ganadores. Esto justifica la consistencia de los sufijos al extender el horizonte, además de la consistencia de los prefijos hasta un encuentro. A edad entera $T$, la probabilidad de no haberse encontrado es $\le C\min(1,n/R_T)$, que tiende a cero para $n$ fijo. Los sucesos decrecen en el horizonte y no se requiere sumabilidad. En una ventana finita desde un encuentro hay sólo finitas marcas relevantes. En la última cara común ambos están en $b$ y se separan en la marca de $b+1$ a tiempo $s<0$ con avance del elegido hacia $n$. Un encuentro posterior contradiría los prefijos comunes.

### 5.2. La segunda letra de 34 L23–33

Pongo $a=i+1$, $f_j=1+(b_{j-1}-b_j)^+$, $m_i=f_i+f_a$, y tomo $I_{0n}>0$, equivalente a $X_0>0$ y $d_n>d_0$ por la integral de 09. Sean $b_i,b_a$ las alturas del fondo en el corte. La primera inserción produce $b_i'=1+\max(b_{i-1},b_i)$, y el valor de la marca simple de $a$ habría sido $b_a'=1+\max(b_i,b_a)$. Como $d_n>0$ obliga a $1+b_i'>b_a'$, al aplicar la segunda letra se usa $i$ estrictamente. La primera dejó $b_i'>b_{i-1}$ y las $d_0$ letras restantes en $i$ leen la propia fila. Las cuatro filas vacías impiden interferencias con estas actualizaciones. Las demás operaciones conmutan con la lista. Tras ella sólo cambian las dos alturas en $u$, a $b_i'+d_0$ y $1+b_i'$.

Para $z=0,n$ las dos opciones son $L_z+d_0,R_z$ con $L_z=b_i'+P_i^z$, $R_z=1+b_i'+P_a^z$. Las opciones de otras filas son a lo sumo $h_z^a\le H_z$ en la notación local de 09, donde $H_z$ es el máximo de las dos alturas tras las respectivas inserciones simples.

* Hacia cero, $L_0=H_0>h_0^a$ y $R_0\le H_0+d_0$. La menor fila ganadora en el corte es $i$. Si $d_0>0$ hay empate exacto. Si $d_0=0$ la segunda opción puede inclusive valer $-\infty$.
* Hacia $n$, $R_n=H_n+d_n>H_n+d_0\ge L_n+d_0$, también si $P_i^n=-\infty$. Gana $a$ estrictamente.

El elegido inferior pasa por la menor fila ganadora de cada corte, por extensión y mínimo puntual. Al retroceder desde $u$, la primera trayectoria se mantiene en $i$ a través de las repeticiones finales, la segunda está en $a$ y en la segunda letra vuelve a $i$. Esto determina $b=i$ y $s$ igual al tiempo de esa letra, incluso si la primera letra tenía empate de predecesor. Usar el desempate superior en la conclusión de este párrafo sería injustificado.

### 5.3. Invertir la operación de 34 L38–51

Especifico la extensión por auxiliares como producto $\nu_n\otimes\mathcal L(\xi)$ y, en la llegada, $\mathbb P\otimes\mathcal L(\xi)$. El evento $A$ de llegada es el mismo para todos los $i,u$. Las posiciones temporales se sortean de nuevo dados el fondo, $i,u$, el largo y $\xi$. Se permite conservar un auxiliar dándole valores mediante una semilla independiente, siempre que se compruebe la implicación hacia el mismo $A$ en la llegada.

Para $m_i>l$, $I_{0n}\le m_i^2$ y 15 L171–186 cuestan $Ce^{-dl}$ tras reducir el exponente. En el resto, $I_{0n}>0$ exige el evento futuro $J_i$ y el déficit $D_i\le f_i\le l$ de 15 L3–19, 179–186. Antes de imponer el déficit, dados los relojes posteriores a $u$ y la historia hasta $u-1$, el fallo del vacío en $(u-\tau,u)$ cuesta $1-e^{-4\tau}\le\min(1,4\tau)$. Por (Consulta), 14 L7–30, a duración uno y con (Aristas) se paga
$$
 C l^2\sqrt\tau\,\exp[(\log(2+l))^{100}] .
$$
La constante de (Aristas) es independiente del horizonte y de los destinos. No se condiciona directamente un vacío ordinario en la presencia del contacto.

Para $h=d_0+2\in[2,l+2]$ queda, dado el fondo admitido, la densidad $h!/\tau^h$ sobre el símplex de tiempos ordenados en $(u-\tau,u)$. La identidad de 01 L113–119 para tuplas distintas incluye repeticiones de fila. El orden temporal determina la enumeración de cada sublista. En una realización de llegada admisible la separación ya determina $i=b$ y obliga a $s<u<s+\tau$. A $u$ dado la lista debe contener todas las marcas de esas cuatro filas en dicho intervalo. Por tanto a lo sumo una lista contribuye después de sumar en $i$, incluso antes de fijar el largo. Con $I_{0n}/M_n\le 2l^2$ basta el mayorante más holgado
$$
 2l^2 \sum_{h=2}^{l+2}\frac{h!}{\tau^h}
 \min(t,\tau)\,\mathbb P(A),
$$
donde $t=\infty$ si $E$ no exige $-u<t$. Al mayorar cada factorial por $(l+2)^{l+2}$ se obtiene (Palabra), incluido el factor adicional en su versión restringida.

Se puede comenzar con $-N\le u<0$, filas acotadas y ancla en $-N-2$. La entrada depende sólo del pasado no modificado. La evolución necesaria en el ambiente aumentado coincide casi seguramente con la ordinaria allí evaluada, porque por Mecke el costo de un nulo ordinario sumado sobre sus tuplas es cero. Los cortes se retiran por monotonía de las integrales no negativas. No hay una pérdida que crezca con $N$.

### 5.4. Los cuatro regímenes de 34 L55–71

Con $T_n=t_r(\sqrt n)$ para $n$ grande y $1$ en el resto, $R_{T_n}\asymp n$, $T_n\ge1$, $n\ge dT_n^{2\theta}$ uniformemente. En cada caso se toma un solo evento ordinario de llegada.

1. Si $-u>LT_n$, entonces $-s>LT_n$ y a edad $LT_n$ los orígenes son distintos. Por (Orígenes) la probabilidad es $\le C n/R_{LT_n}\le C L^{-2\theta}$.
2. Si $-u\le LT_n$ y $|i-cu|>Ln$, entonces $-s<2LT_n$ y $|b-cs|>Ln/2$. A horizonte $2LT_n$ el elegido hacia cero tiene ese desvío. Su cociente con el radio propio es al menos $dL^{1-2\Theta}$, por lo que 22 L52 permite cualquier potencia inversa de $L$.
3. Si $t=T_n/L\ge1$ y $-u<t$, a edad $2t$ ambos orígenes coinciden. Al menos uno se desvió $\ge n/2$ y $R_{2t}\le C n L^{-2\theta}$. Se obtiene cualquier potencia inversa de $L$ aumentando primero el orden del momento.
4. Si $t<1$ y $-u<t$, hay origen común a edad $t+\tau$. Está a la izquierda de cero o en cero, así que se necesita alcance $\ge n$ desde el segundo destino. Éste tiene ley $\mathrm{Pois}(t+\tau)$ por 01 L9. El costo después de integrar el corte y antes de pagar la densidad es
$$
 \frac{(t+\tau)\min(t,\tau)}{n}\le \frac{2t}n
 \le C\,T_n^{1-2\theta}/L\le C L^{-2\theta}.
$$
Este último cálculo conserva el ahorro en $L$ aun con $n=1$. Sin la longitud de integración quedaría el sumando $\tau/n$.

Pongo $l=\lceil a\sqrt{\log L}\rceil$, $\tau=e^{-l}$, $a^2<2\theta$, para $L$ grande. La densidad cuesta $\exp(l^2+O(l\log(2+l)))$. Contra el costo ordinario $O(L^{-2\theta})$ sobra una potencia de $L$. El fallo del vacío cuesta a lo sumo $C e^{-l/4}$ porque $\log^{100}(2+l)=o(l)$. Esto da (Zona) con $C e^{-d\sqrt{\log L}}$ uniformemente en $n$. El umbral a partir del cual se absorbe la potencia cien del logaritmo puede ser muy grande. Para $L=n^\epsilon$ con $\epsilon>0$ fijo, el fallo es menor que toda potencia inversa de $\log n$.

## 6. Contraste posterior y alcance de las conexiones

Los cálculos coinciden con N094 L5–101 para 31–32. V160 L3–66 usa las mismas escalas y un prefactor en el mayorante. El retiro de ese prefactor en N092 está justificado para parejas fijas. En N107 la prueba finita de la media estricta coincide con la variante de N105 L27–45, mientras que V186 L7–26 emplea una extracción. Al retirar el techo de la contradicción de 31 se conservan las premisas de esa variante por §2.2. Los conteos y las dos orientaciones concuerdan con N105 L47–95 y V186 L28–53.

N109 L67–69 detectó el peligro de retener los uniformes de inserción. N111 L29 y 38 lo excluyen expresamente. Por ejemplo, si se conservaran esos uniformes, la diferencia entre las dos primeras marcas ordenadas, a un largo de la lista admitido, sería observable en el auxiliar. El evento de que los relojes tengan un par con la diferencia exacta es ordinariamente nulo y en la llegada sería seguro. La restricción a tiempos frescos es sustantiva. La reconstrucción independiente del transporte da el mismo costo que N109 L24–55 y extiende el uso de V186 L56–74 a todo $L\ge2$.

Comprobé también la opción de vaciar por contracción. N113 L7–30 ya contiene esa mejora. Hace falta mover la unión de las antecesoras de $i,i+1$ de la unidad anterior. La cola de su tamaño bajo $\nu_n$ se controla por (Consulta) y (Aristas) como en §5.3. Adelantar esas marcas a la primera mitad de la unidad conserva el orden de filas iguales o vecinas, pues una vecina anterior de una movida también sería antecesora. La exploración en la imagen recupera el conjunto. Con a lo sumo $l$ marcas movidas el jacobiano inverso es $\le2^l$. Se borra primero la palabra en la llegada, luego se invierte la contracción. El costo resultante tiene logaritmo $l\log l+O(l)$. Con $l=\lfloor a\log L/\log\log L\rfloor$, $0<a<2\theta$, se verifica la zona mejorada de N113. Se exige la implicación hacia $A$ tras las dos intervenciones.

En las versiones posteriores consultadas comprobé sólo el alcance de los insumos, sin usar sus conclusiones en §§1–5.

* En 35 L35 el premio alto se exige entre dos puntos deterministas a distancia acotada en unidades propias del tercio. Basta el minorante puntual uniforme de 32.
* En 36 L26, 42, 52 y 60 el conteo con restricción conserva prefijos y se retienen representantes con tramo final bueno en un compacto determinista. El uso de (Ramas) es para una esperanza ordinaria. En la prueba con lista fijada el costo de (Paso-negativo) se aplica en un ambiente fresco. El cambio de N186 a N187 en L45, con $A^+$ en el mayorante, garantiza el signo al aplicar el reloj si $A$ pudiera ser negativo. No se dispone de una cota condicional uniforme dado un camino vencedor en sus propios relojes.
* En 44 L121 los exteriores transferidos sobreviven a la inserción y el suceso de llegada considera las candidatas próximas a la separación. Esto respeta el requisito de un evento común de 34. Esta comprobación no evalúa la estimación previa de las frecuencias.

## 7. Candidata independiente. La antigüedad pequeña se lee en el cono

El cálculo de la masa a tiempo pequeño usa sólo 01, 03, 09, 16 y 17. Al usar el reloj de 22 da una segunda prueba del borde $t=T_n/L<1$.

Para $n\ge1$ y $0<t\le1$ propongo
$$
 \nu_n\{-u<t\}\le C_K\,\frac{t^n}{n!},\qquad
 \nu_n\{-u<t\}=
 \frac{t^n}{n!}\left(\gamma_n(r)+O_K((n+1)t)\right),
 \qquad \inf_{r\in K}\gamma_n(r)>0\quad(n\text{ fijo}).
 \tag{Contacto-reciente}
$$
La primera cota es uniforme en $n$. La segunda es una estimación con error aditivo dentro del paréntesis. Sólo se afirma equivalencia para $n$ fijo.

A edad $v=-u$, si $I_{0n}>0$ se necesitan $P_i^0>-\infty$ y $P_{i+1}^n>-\infty$. Luego $i\le0$ y el alcance $D_v$ hacia atrás desde $n$ satisface $D_v\ge n-i-1$. En la ley ordinaria $m_i$ está en el pasado del corte y es independiente de ese alcance futuro. Por $I_{0n}\le m_i^2$, las normas de 16 en una fila y $1/M_n\le2$,
$$
 \frac1{M_n}\sum_{i\le0}\mathbb E I_{0n}(i,-v)
 \le C_K\sum_{j\ge n-1}\mathbb P(D_v\ge j)
 \le C_K\sum_{j\ge n-1}\frac{v^j}{j!}
 \le C_K e^v\frac{v^{n-1}}{(n-1)!}.
$$
Integrar da la primera afirmación. En $i<0$ la misma serie comienza en $n$ y cuesta $O_K(t^{n+1}/(n+1)!)$ tras integrar. Si $t=T_n/L<1$, por 22 se tiene $T_n\le C_K n^{1/(2\theta)}$. Así $t^n/n!\le t/n!\le C_K/L$ uniformemente.

Para $i=0$ tomo la configuración futura en filas $0,\ldots,n$ con exactamente una marca en cada una de $2,\ldots,n$ en ese orden temporal y ninguna otra. Para $n=1$ es el vacío en $0,1$. Su probabilidad es
$$
 e^{-(n+1)v}\frac{v^{n-1}}{(n-1)!}.
$$
El evento contiene una cadena desde la fila uno al destino $n$ y está contenido en $\{D_v\ge n-1\}$. El resto de ese evento de acceso cuesta a lo sumo $(1-e^{-(n+1)v})v^{n-1}/(n-1)!$ por el momento factorial de Poisson. El mismo mayorante con constante $C_K$ vale para la masa ponderada de ese resto por independencia de $m_0$.

Con las alturas $b_j$ previas al corte y las simples $b'_0,b'_1$ de 09, en la configuración indicada
$$
 U_n=\max\left(b'_1+n-1,\ \max_{2\le j\le n}(b_j+n-j+1)\right),\qquad
 d_n=(b'_0+n-U_n)^+ .
$$
El máximo vacío es $-\infty$. En efecto la fila uno puede cobrar las $n-1$ marcas y desde $j\ge2$ se cobra también la permanencia en $j$. Desde cero no hay acceso a $n$ por falta de marca en uno. Así $H_n=h_n^1=U_n$ en la notación de 09, $X_n=0$, $X_0=f_0$, $d_0=0$. Como $d_n\le f_0$, el área es $d_n^2/2$. Por independencia la constante es
$$
 \gamma_n(r)=\frac{\mathbb E_{\mu_r}[\big((b'_0+n-U_n)^+\big)^2]}{2M_n},
$$
donde la potencia es el cuadrado de la parte positiva. La expresión no depende de cómo se anclen las alturas. El factor $1-e^{-(n+1)v}\le(n+1)v$ y el aporte de $i<0$ dan el error de (Contacto-reciente).

Para $n$ fijo, con probabilidad uniforme positiva $b_0\ge\max_{1\le j\le n} b_j$. Basta pedir en el corte una unidad antes que las diferencias de esas alturas respecto de cero estén acotadas por un entero fijo según $K,n$, evento de probabilidad $\ge1/2$ por 16. En esa unidad se congelan las filas $1,\ldots,n$ y se exige al menos ese número de marcas de la fila cero. El costo es positivo e independiente de la entrada. En tal caso $U_n=b_0+n$, $d_n=f_0\ge1$. Con $M_n\le C_K$ esto prueba la positividad. En particular para $n=1$ la masa es comparable con $t$ a tiempo pequeño, de modo que una mejora uniforme a potencia de $t$ estrictamente mayor que uno sería falsa.

## 8. Candidata independiente. Déficit de los puentes y colas de ramas

Se proponen dos mejoras con los mismos compactos de pendientes, sin (CU). La primera es simultánea en las ventanas de 23. Para $D\ge1$ fijo, $T$ grande, $\mathcal W_T=\{(i,y)\in\mathbb Z^2: |i|\le D R_T,\ |y-cT|\le D R_T\}$ y $B_T\le x\le a_0 T$, reduciendo $a_0$ si hace falta,
$$
 \mathbb P\left\{\min_{(i,y)\in\mathcal W_T}\mathcal H_T(i,y)\le -x\right\}
       \le C_D e^{-d_D N_T(x)} .
 \tag{Déficit-ventanas}
$$
El evento incluye cualquier fallo de acceso. Esta es una cota superior para la probabilidad del déficit. No se afirma optimalidad de la potencia de su tasa.

La segunda propuesta es, para las cuentas de 33 L59–76 y $T\ge1$,
$$
 \mathbb P(N\ge k)+\sup_{1\le l\le1+R_T}\mathbb P(K_l(T)\ge k)
       \le C e^{-d k}\quad(k\ge1).
 \tag{Cola-ramas}
$$
Cada probabilidad se evalúa en su ley propia. Para $N$ se admiten ambos sentidos de lectura, datos fijos o condicionados independientes de la losa, $D$ fijo y fracciones en un compacto interior. Para $K_l$ se usa el equilibrio ordinario. La cota implica momentos exponenciales uniformes a algún parámetro positivo.

### 8.1. Equilibrio con una tolerancia pequeña en las unidades de la subdivisión

Escribo $T=ms$, $m\ge1$ entero, $s\ge1$, $b=B_s(r)$, $b^2=R_s(r)$. Para una trayectoria pongo $\Omega(\pi)=\operatorname{osc}(i(u)-cu)$ en filas físicas, incluyendo las caras de los saltos. Aplicando (Subdividir), 25 L39–45, con $u=m$ a las $O_D(1)$ celdas que cubren las llegadas de $\mathcal W_T$, salvo probabilidad $C_D e^{-d m}$ se tiene para **todo** camino hacia ellas
$$
 \frac{Z_r(\pi)}b+\rho\frac{\Omega(\pi)}{b^2}\le C_D m
 \tag{Techo-por-pasos}
$$
para cierta $\rho>0$. Se admite igualmente la ventana inicial en lugar de la final. Todos los desplazamientos de la malla son deterministas.

Considero el dato $X_i=h_i(0)-h_0(0)+ri$ y la salida $Y_y=h_y(T)-h_0(0)+ry-jT$. Para $y_0=\lfloor cT\rfloor$, el máximo con origen libre y precio $r$ tiene
$$
 W_T^{y_0}(r)-jT\ge-C_1 m b
$$
salvo probabilidad $\le e^{-d m}$. En efecto se elige sucesivamente hacia atrás, siempre a destino ya fijado por los relojes posteriores, un óptimo libre en cada una de las $m$ losas. Los déficits son copias independientes de $(js-W_s^0(r))^+$ por traslación e independencia. Por 27 L15–22 su suma supera $C_1m b$ con probabilidad $\le2^m e^{-d_0 C_1m}$. La concatenación da la cota anunciada.

Por 27 L77–91, salvo error $C_D e^{-dm}$,
$$
 \begin{aligned}
 |X_i|&\le C m b+\frac{\rho |i|}{2 b}\quad(i\in\mathbb Z),\\
 \sup_{|y-cT|\le D R_T}|Y_y-Y_{y_0}|&\le C_D m b.
 \end{aligned}
 \tag{Dos-bordes}
$$
En el primer renglón hasta radio $m b^2$ se usa el umbral $C m b$. En $2^j m b^2<|i|\le2^{j+1}m b^2$ se usa el máximo hasta el radio superior con umbral $\rho 2^{j-1}m b$, de costo $\le C e^{-d 2^j m}$. Se redondean radios hacia arriba y se usan ambos semiejes. En el segundo renglón la longitud es $\le C_D m^{2\Theta}b^2\le C_D m b^2$ por (Reloj) y se aplica la misma cota de Bernstein al corte final estacionario. No hace falta independencia entre los dos perfiles.

Por (Techo-por-pasos), el óptimo libre hacia $y_0$ tiene origen a distancia $\le C_D m b^2$ de cero. (Dos-bordes) le asegura entrada $\ge-C_D' m b$. Por competencia se obtiene $Y_{y_0}\ge-C_D''m b$ y luego $Y_y\ge-C_D'''m b$ en toda la ventana. Para cualquier óptimo de equilibrio hacia una de esas llegadas, con inicio $i$,
$$
 -C_D m-\frac{\rho |i|}{2 b^2}
 \le \frac{Z_r(\pi)}{b}=\frac{Y_y-X_i}b
 \le C_D m-\rho\frac{\Omega(\pi)}{b^2}.
$$
Como $|i|\le D R_T+\Omega(\pi)$ y $R_T\le C m b^2$, se absorbe la mitad del descuento. Se concluye que $\Omega(\pi)\le C_D m b^2$ y $|Z_r(\pi)|\le C_D m b$ simultáneamente.

Para cualquier $\eta>0$ fijo se puede reemplazar $C_D$ en estas dos últimas cotas por $\eta$, con costo $C_{D,\eta} e^{-d_{D,\eta}m}$. En efecto se rehace el argumento entero a $m'=\lfloor\epsilon m\rfloor$, $s'=T/m'$, para $m\ge2/\epsilon$. Por (Reloj),
$$
 m'B_{s'}\le C\epsilon^{1-\Theta} m b,\qquad
 m'R_{s'}\le C\epsilon^{1-2\Theta}m b^2.
$$
Se elige $\epsilon$ pequeño después de conocer las constantes. Los $m$ acotados se absorben en el prefactor de probabilidad. Queda para los óptimos ordinarios, en la ventana indicada,
$$
 \Omega(\pi)\le\eta m b^2,\qquad |Z_r(\pi)|\le\eta m b
 \tag{Óptimos-por-pasos}
$$
salvo dicho costo. El mismo cambio de $m$ permite un techo $Z_r\le\eta m b$ para caminos arbitrarios que toquen una de las celdas prescritas, simplemente descartando el descuento de (Techo-por-pasos).

### 8.2. Dos precios y cruce para todos los puentes

Para $s\ge s_*$ suficientemente grande según $K$, uso $z_\pm=r\pm1/b$, $c_\pm=v'(z_\pm)$. Por 22 L13–21, 31–45
$$
 d_0 m b^2\le |c_\pm-c|T\le C_0 m b^2,\qquad
 B_s(z_\pm)\asymp b,\qquad
 R_T(r)\le C m^{2\Theta} b^2=o(m b^2)
$$
cuando $m\to\infty$ uniformemente en $s\ge s_*$. El primer cálculo usa $s w_{1/b}=b^2$. La ampliación de $K$ se toma antes de fijar $s_*$. **Sólo se comparan centros al plazo $s$**. Es posible que $R_T(z_\pm)$ difiera mucho de $R_T(r)$.

Aplico (Óptimos-por-pasos) con precio $z_-$ en el ambiente físico hacia todos los $y$ de la ventana de llegada. Si hace falta se cubre esa ventana por traslaciones enteras de ventanas de radio $2R_T(z_-)$ respecto de su propia característica. Bastan $O_D(1+m^{2\Theta})$ pues $R_T(z_-)\ge R_s(z_-)\ge d b^2$. La misma entrada estacionaria de precio $z_-$ puede usarse en todas, haciendo la unión de fallos antes de elegir una trayectoria. El polinomio en $m$ se absorbe en $C_D e^{-d_D m}$. Elijo $\eta$ de (Óptimos-por-pasos) tan chico que el error en posición sea $\le d_0 m b^2/4$ en las unidades de $r$. Para $m$ suficientemente grande, los orígenes $i'(y)$ satisfacen
$$
 d' m b^2\le i'(y)\le C' m b^2,\qquad
 Z_r(i'(y)\to y)\ge-C' m b .
$$
En efecto $i'(y)$ dista a lo sumo el error de $y-c_-T$. Volver de $z_-$ a $r$ cuesta $\le |z_- - r|\,|\Delta i-cT|\le C m b$ por la identidad de §3.

En los relojes reflejados uso $z_+$ hacia $-i$ para todos los inicios $i$ de la ventana. El mismo recubrimiento da orígenes $i''$ a distancia entre $d' m b^2$ y $C' m b^2$ a la izquierda de $-cT$. Los premios, vueltos a precio $r$, tienen piso $-C'm b$. Las listas óptimas son no vacías, pues hay avance positivo. Como en 23 L62, al invertir cada lista de cobros y completar las permanencias se obtiene un camino original de $i$ a $y'(i)\in\{-i'',-i''-1\}$ con pérdida adicional de precio $\le |r|$. La reflexión no presupone igualdad de un premio discreto con su transpuesto. Los equilibrios auxiliares se sortean independientes de los relojes. Los dos ambientes de losas están relacionados por la reflexión y sólo se suman sus probabilidades de fallo.

Para $m$ grande se tiene $i<i'(y)$ y $y<y'(i)$ para cada pareja. El cruce da acceso y
$$
 \mathcal H_T(i,y)\ge- C m b-\mathcal H_T(i'(y),y'(i)).
$$
Cubrir todos los $i'(y)$ posibles por celdas de ancho $R_T(r)$ cuesta $O(1+m)$ porque $R_T(r)\ge b^2$. (Techo-por-pasos) con inicio en esas celdas da $\mathcal H_T(i'(y),y'(i))\le C m b$ fuera de otro error $C e^{-d m}$. Así queda un suceso de los relojes solos, con probabilidad $\ge1-C_D e^{-d_Dm}$, donde el mínimo de los crudos en $\mathcal W_T$ es $\ge-C_D m b$. Reduciendo otra vez el número de pasos como en §8.1, para $\gamma>0$ fijo,
$$
 \mathbb P\left\{\min_{\mathcal W_T}\mathcal H_T<-\gamma m B_s\right\}
            \le C_{D,\gamma}e^{-d_{D,\gamma}m},\qquad s=T/m\ge s_* .
 \tag{Puentes-por-pasos}
$$

Para (Déficit-ventanas) pongo $N=N_T(x)$ y llamo $b_x$ al parámetro de 32 L9–15. Tomo $m=\lceil N\rceil$ y $s=T/m$. Entonces $t_r(b_x)/2\le s\le t_r(b_x)$, con $s\ge s_*$ tras reducir $a_0$ como en §3. Además $mB_s\le2N b_x=2x$. En (Puentes-por-pasos) basta $\gamma=1/4$, dejando margen para el extremo cerrado del evento.

### 8.3. Recuperar las posiciones con $m=k$ pasos

Para que alguna de las dos cuentas alcance $k$ es necesario $k\le C_D(1+R_T)$, de manera que para $k$ grande $s=T/k\ge d_D k^{1/(2\Theta)-1}\to\infty$. Pongo $b=B_s$. Sea $\eta>0$ pequeño, por fijar. En la cuenta $K_l$, por (Óptimos-por-pasos) con tolerancia $\eta/2$ se puede exigir a todos los elegidos un tubo de radio $\eta k b^2$ respecto del eje hacia el primer destino y premio $Z_r\ge-\eta k b$, salvo costo $C_\eta e^{-d_\eta k}$. Aquí $R_T=o(kb^2)$ absorbe la anchura de la ventana de destinos.

Para $N$ se necesita el mismo control entre el corte $\beta$ y la salida. En la duración completa, (Puentes-por-pasos) con tolerancia $\gamma$ da $Z_r\ge-\gamma k b$ para los elegidos, comparando con el mejor dato de entrada. Para confinarlos, aplico (Techo-por-pasos) con $k'=\lfloor\epsilon k\rfloor$, $s'=T/k'$ y las celdas de una punta. Como $B_{s'}\ge b$ resulta
$$
 \Omega(\pi)\le C_D(k'+\gamma k) R_{s'}
       \le C_D'(\epsilon+\gamma)\epsilon^{-2\Theta} k b^2.
$$
Elijo primero $\epsilon$ pequeño y luego $\gamma\le\min(\epsilon,\eta/4)$. El tubo de radio $\eta k b^2$ se consigue también aquí, incluyendo $D R_T=o(k b^2)$.

Para el prefijo de lectura hasta el corte, de duración $\beta T$, uso el techo de §8.1 con $k$ pasos, tolerancia $\eta/2$ y entrada prescrita en las celdas que cubren la ventana de $f$. En lectura inversa esa punta es la llegada física. Se requieren $O_{D,\beta}(1)$ celdas pues $R_{\beta T}\asymp R_T$. Como $B_{\beta s}\le b$, todos estos prefijos tienen precio $\le(\eta/2) k b$, salvo costo $C_\eta e^{-d_\eta k}$. Restando, el tramo que queda cumple $Z_r\ge-\eta k b$. Toda esta selección se hizo en sucesos de probabilidad controlada antes de elegir las salidas.

Si la cuenta llega a $k$, en el éxito hay $k$ caminos ordenados, sin cobros en común, en duración $U=T$ para $K_l$ o $U=(1-\beta)T$ para $N$. En ambos casos $B_{U/k}\asymp b$ uniformemente. Repito el argumento de itinerarios de §4.2 conservando **la cantidad efectiva de celdas**. El reemplazo por la potencia de 33 L38 perdería el control del cociente con $k$ cuando varía el radio del tubo. El tubo tiene radio $\eta k b^2$, por lo cual cada corte se cubre con
$$
 M\le C\left(1+\frac{\eta k b^2}{R_{U/k}}\right)\le C'(1+\eta k)
$$
celdas de (Paso-negativo). La probabilidad de la existencia de esos caminos bajo la ley original de la losa de duración $U$ es a lo sumo
$$
 \binom{k+M}{M}^{k+1}
 \exp\left\{k\left(\lambda\eta k\,\frac b{B_{U/k}}-\kappa k\right)\right\}.
$$
No se condiciona este evento en el éxito de los controles anteriores. Para $k\ge1/\eta$,
$$
 \log\binom{k+M}{M}\le M(1+\log(1+k/M))
                  \le C''\eta(1+\log(1/\eta))k .
$$
Primero se fija $\eta$ para hacer la contribución de los dos términos positivos en el logaritmo inferior a $\kappa k^2/2$, luego los parámetros de los controles anteriores. Salvo su costo, queda $e^{-\kappa k^2/2}$. La unión con los errores $C_\eta e^{-d_\eta k}$ prueba (Cola-ramas), aumentando constantes para $k$ acotado. La inferencia no requiere una ley condicional de la losa tras elegir una rama.

Para una restricción previa que conserve prefijos y representantes finales ya buenos en radio $D R_U$ y premio $\ge-A B_U$ con $A,D$ fijos, basta incluso $m=\lfloor a k^{1/(2\Theta)}\rfloor$ en (Grupo). En efecto $U/m\ge s_0$ si $a>0$ es lo bastante pequeño por $k\le C(1+R_U)$, y $N_m\le C(1+D a^{2\Theta}k)$. El mismo cálculo de la binomial absorbe el costo eligiendo $a$ chico, pues $A B_U/B_{U/m}=O_A(m^\Theta)=o(m)$. Se obtiene $C\exp[-d k^{1+1/(2\Theta)}]$ para esa cuenta restringida. No se ha estimado el costo de imponer dicha calidad de los tramos.

En el rango original $A,D\le C_0 k^{1/4}$ de 33 L44, con $k\le C_1(1+R_U)$, el mismo cálculo permite $m=\lfloor a k^{3/(8\Theta)}\rfloor$. Ahora $D m^{2\Theta}\le C_0 a^{2\Theta} k$ y $k^{1/4}m^{\Theta-1}\to0$ porque $2\Theta<3(1-\Theta)$. Se obtiene $C\exp[-d k^{1+3/(8\Theta)}]$ para (Grupo) en este rango. El argumento de (Cola-ramas) requiere además el control simultáneo previo de los tramos.

### 8.4. Consecuencia para dos de las tres excepciones de (Zona)

El régimen antiguo sigue requiriendo el mayorante de (Orígenes) y el transporte de la palabra. Para los otros dos, (Óptimos-por-pasos) permite una distinción más fina. Con $t=T_n/L$ y $L\ge2$ propongo
$$
 \begin{aligned}
 \nu_n(-u<t)&\le
 \begin{cases}
 C\, t^n/n!,&t<1,\\
 C e^{-d L^\theta},&t\ge1,
 \end{cases}\\
 \nu_n(-u\le LT_n,\ |i-cu|>Ln)&\le C e^{-d L^{(1-2\Theta)/2}} .
 \end{aligned}
$$
Para el primer renglón en $t<1$ basta §7. En $1\le t<L^{2\theta}$ se tiene $n\ge d (tL)^{2\theta}$, luego $n/t\ge d L^{4\theta^2}$ y $n\ge d L^{2\theta}$. La coincidencia de orígenes a edad $2t$ requiere alcance al menos $n$ desde el segundo destino. Chernoff da costo ordinario $C e^{-d L^{2\theta}}$. Si $t\ge L^{2\theta}$, a edad $2t$ uso $m=\lfloor L^{2\theta}\rfloor$, con $s=2t/m\ge1$ y $m R_s\le m R_{2t}\le C n$. Elijo una tolerancia que haga los dos radios de (Óptimos-por-pasos) menores que $n/3$. Queda el mismo costo ordinario. Para el segundo renglón uso $U=2LT_n$, $m=\lfloor L^{1-2\Theta}\rfloor$, $s=U/m\ge1$, y $m R_s\le m R_U\le C Ln$. Una tolerancia fija pequeña excluye el desvío $Ln/2$ salvo costo $C e^{-d L^{1-2\Theta}}$. En ambos casos, con costo ordinario $C e^{-d L^\alpha}$, la elección $l=\lceil a L^{\alpha/2}\rceil$, $\tau=e^{-l}$ en (Palabra), con $a^2<d$, da $C'e^{-d' L^{\alpha/2}}$ bajo $\nu_n$. Las constantes se ajustan para $L$ acotado.

En particular la parte reciente sola queda $\le C/L$ para todo $n$ y ese orden uniforme es óptimo por $n=1$ en §7. No se deduce de aquí una mejora para el evento de (Zona) completo, que incluye la antigüedad excesiva.

## 9. Versiones y líneas

Las fechas son de modificación en Santiago, UTC−3. Calculé las huellas SHA-256 de los archivos completos y las contrasté con [VERSIONES.tsv](../VERSIONES.tsv). Durante la lectura 26 pasó de la copia hoy preservada como N180 a N181. Volví a comprobar los enunciados y el margen de malla utilizados en §2. Se conservan. Los capítulos 35, 36 y 44 figuran sólo como comprobación de puntos de uso.

| Clave | Archivo | Líneas | Fecha local | SHA-256 |
|---|---|---|---|---|
| N090 | [31_positivos.md](../prueba/31_positivos.md) | 1–105 | 2026-12-14 21:16:09 | `655732728d093296a093e396145badc4f9f2683f93999b1d576c6581c9a46f96` |
| N092 | [32_derecha.md](../prueba/32_derecha.md) | 1–77 | 2026-12-14 21:18:07 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| N107 | [33_ramas.md](../prueba/33_ramas.md) | 1–79 | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [34_palabra.md](../prueba/34_palabra.md) | 1–71 | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 5–39, 103, 111–134 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 5–28, 67, 131–144 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N173 | [06_velocidad.md](../prueba/06_velocidad.md) | 198–204 | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N036 | [09_intercambio.md](../prueba/09_intercambio.md) | 19–33, 53–58, 96–104 | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N037 | [10_ruido.md](../prueba/10_ruido.md) | 63–76 | 2026-12-14 19:05:08 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |
| N048 | [13_bandas.md](../prueba/13_bandas.md) | 55–75 | 2026-12-14 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| N053 | [14_testigos.md](../prueba/14_testigos.md) | 5–30 | 2026-12-14 19:27:32 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| N058 | [15_aristas.md](../prueba/15_aristas.md) | 3–19, 171–186 | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N055 | [16_difusivo.md](../prueba/16_difusivo.md) | 3–9, 63–68 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | [17_contactos.md](../prueba/17_contactos.md) | 3–18, 73–105 | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N062 | [18_franja.md](../prueba/18_franja.md) | 3–17 | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N063 | [19_replicas.md](../prueba/19_replicas.md) | 100–109 | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 5–52 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 3–11, 35–72, 89–100 | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 3–19 | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [25_excesos.md](../prueba/25_excesos.md) | 3–9, 39–63 | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N180 | [26_cuatro_v1.md](../revisadas/26_cuatro_v1.md) | 3–27, 54–72 | 2026-12-14 20:54:22 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N181 | [26_cuatro.md](../prueba/26_cuatro.md) | 3–29, 43–72 | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| N079 | [27_bernstein.md](../prueba/27_bernstein.md) | 3–22, 77–91 | 2026-12-14 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N082 | [28_mezcla.md](../prueba/28_mezcla.md) | 25–33 | 2026-12-14 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| N087 | [30_maximos.md](../prueba/30_maximos.md) | 3–13, 120–122 | 2026-12-14 21:10:13 | `c5f724c9cb8bdaf29b4ea39b9f6e50ddb2dcaff6e47d8a98e837680a4815dae0` |
| N094 | [derecha.md](../lecturas/derecha.md) | 5–101 | 2026-12-14 21:21:53 | `f823645f15915fc3bf455ec048cd96f59a709e195af086abcbf74655fb262c6b` |
| N105 | [ramas.md](../lecturas/ramas.md) | 5–95 | 2026-12-14 21:38:19 | `2fac34955b80b47eda62ed9055a884676365fe362884f618e7ed2d81718c97bd` |
| N109 | [palabra.md](../lecturas/palabra.md) | 5–69 | 2026-12-14 21:40:59 | `28ac887d4b4586d34df05e604ca4aae501c02b904c83dffd3886a58babc4b2b6` |
| N113 | [contraer.md](../alternativas/contraer.md) | 3–30 | 2026-12-14 21:41:55 | `7ef934ae7364dd13e4bdd363e1e6a5dbabac3acc85180946bf525aaf2db2bbb5` |
| V160 | [derecha.md](../../../avances/objetivo_2/forma/derecha.md) | 3–66 | 2026-12-13 23:06:55 | `7852e109a0713973ef3368d3710199cd2c4ec17db7795a31a776f1bb36cf2413` |
| V186 | [ramas.md](../../../avances/objetivo_2/forma/ramas.md) | 3–74 | 2026-12-13 23:11:15 | `de201c171f1935e4ff0f5ea01648ca61c6d51deac0ea758dd39324b548cff1cc` |
| N184 | [35_franja_v1.md](../revisadas/35_franja_v1.md) | 31–35 | 2026-12-14 21:41:44 | `ee89d1bd3f7bf51390dc00fb683408615c600777072f5ba78edac04cfefb083b` |
| N185 | [35_franja.md](../prueba/35_franja.md) | 31–35 | 2026-12-14 23:41:47 | `3440e048b03e43c3b53b6c2ad1daa90753aa36f189655133bb22ca829961047d` |
| N186 | [36_estabilidad_v1.md](../revisadas/36_estabilidad_v1.md) | 22–60 | 2026-12-14 21:45:19 | `966a54cbd5451d8fbc0c1e48dcfc9bd526369afb0262758180b806489deabd2a` |
| N187 | [36_estabilidad.md](../prueba/36_estabilidad.md) | 22–60 | 2026-12-14 23:41:47 | `ffd3e066dd1d3169f2bc90c279617d28d1ec97c1d732ccc62f90dd41b26decd6` |
| N129 | [44_datos.md](../prueba/44_datos.md) | 113–121 | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
