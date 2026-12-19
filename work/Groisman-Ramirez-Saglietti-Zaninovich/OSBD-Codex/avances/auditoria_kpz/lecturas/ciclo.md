# Segunda lectura de N086 y N087 · Transporte y tres centros

**Veredicto del 14 de diciembre de 2026.** Quedan verificadas las dos implicaciones a partir de los enunciados anteriores indicados abajo. No encontré un paso que requiera reparación. La eliminación de la parte de medio salto se hace en esperanza y el signo de la parte restante se obtiene en cada ambiente. Ambos puntos son indispensables. Esta lectura no reaudita las pruebas de los insumos, no usa dictámenes de terceros y no identifica la ley del perfil.

La ley es la ordinaria de equilibrio a tiempo determinista, con $\eta_i=h_{i-1}-h_i$, $\mathbb E\eta_i=r$, $f_i=1+\eta_i^+$, $\mathbb E f_i=j=v(r)$ y $c=v'(r)$. Los límites admiten sucesiones deterministas de pendientes en cualquier compacto interior. Se usa $0<c<1\le j$ y $\Theta<1/2$. Para cada $N>0$, el resultado para todo límite del perfil es incluso
$$
     \mathbb P(Z_N\le48)\ge 1/11,\qquad
     \#\{\text{celdas relevantes a nivel }h\}\le148e^h
                \quad(h\ge0)\quad\text{si } Z_N\le48 .
$$
La constante de probabilidad es común en $N$. El suceso puede cambiar con $N$.

## 1. Ventanas, N086

**Líneas 12–30.** Para $A=(a,a+\ell]\cap\mathbb Z$, $q=\lfloor ct\rfloor$ y $\rho=ct-q$, la martingala compensada $M_A(t)$ es la suma de las corrientes de $A$ menos la integral de las actividades sin centrar. Su segunda norma al cuadrado es $\ell t\,\mathbb E f_0^2$. La convención del gradiente fija el signo de los dos extremos. La expresión exacta, incluyendo el último bloque incompleto, es
$$
 R_A(t)=-M_A(t)+\sum_{i\in A} Z_i(t)
         -\rho\,Y(A-q)(0)-c\int_0^t[Z_a(u)-Z_{a+\ell}(u)]\,du .
$$
En efecto $h_{i-q}-h_i-rq$ suma los gradientes centrados de $i-q+1$ a $i$ y $c\,du$ mide exactamente las fracciones de los bloques. Por (Difusivo), (Reloj) y (Tránsito-propio), las cuatro normas a $0\le t\le\ell$ cuestan $C\ell$, $C\ell^{1+\Theta}$, $C\sqrt\ell$ y $C\ell^{1+\Theta}$, respectivamente. Esto incluye $q=0$, $t<1$ y $\ell=1$. Basta el supremo de las normas.

**Líneas 34–63.** Sea $b_{ik}=\mathbf1_{k\in A_i}/(\ell\sqrt n)$. Una adición común en las alturas se traduce en una adición común en $Q$. Por tanto $\sum_i\partial_i\phi=0$. Taylor da
$$
 \mathcal L\phi=\sum_i\partial_i\phi\,X(A_i)/(\ell\sqrt n)+E,\qquad
 \|E\|_2\le \tfrac12\|f_0\|_4^2
       \sum_{i,j}\|\partial_{ij}\phi\|_\infty\sum_k b_{ik}b_{jk}
       \le C C_2/(\ell n).
$$
La intersección más cara ocurre para dos ventanas iguales. Por (Actividad-intervalo) el primer término cuesta $C_\epsilon C_1\ell^{-1/2+\epsilon}/\sqrt n$ en segunda norma. Al multiplicar por $R_A$ no hay covariación de saltos. El integrando de la parte martingala usa valores anteriores al salto y su segundo momento integrado se acota por $4 C_0^2 |\bigcup_i A_i|\int_0^\ell\mathbb E R_A(u)^2\,du<\infty$. Esta cuenta sólo justifica centrar la integral. La magnitud de la unión no figura en la cota de error. Dividir la identidad de producto por $\ell$ y usar estacionariedad del integrando invariante da exactamente (Sustitución).

**Líneas 65–97.** Se aplica (Flujo) a $\Phi(h)=\phi(Q(h))$ en la lista de filas distintas, incluyendo $a$ aunque sea una coordenada muda. Las dos sumas pertinentes verifican
$$
   \|\partial_a\Phi\|_\infty\le C_1/(\ell\sqrt n),\qquad
   \sum_{k,l}\|\partial_{kl}\Phi\|_\infty\le C_2/n .
$$
La segunda usa $\sum_k b_{ik}=1/\sqrt n$ dos veces. El término terminal dista de $f_a\Phi$ en a lo sumo $f_a^2 C_1/(2\ell\sqrt n)$. Multiplicar (Sustitución) por $\sqrt n/\ell$ aporta los tres costos
$$
 \sqrt n\,\ell^{\Theta-1}C_0,\qquad
 \ell^{\Theta-1/2+\epsilon} C_1,\qquad
 n^{-1/2}\ell^{\Theta-1}C_2 .
$$
En (Flujo), tras sumar $\ell$ sitios con el multiplicador $-\sqrt n/\ell$, se agregan $O(C_1/\ell+C_2/\sqrt n)$. La parte lineal queda con signo $\operatorname{sgn}(b-a)$ y factor $1/\ell^2$. La diagonal no contribuye. La interpretación como esperanza contra $\mathcal I$ vale por (Masas) y Fubini en el fondo ordinario. Así se verifica (Campo-finito), incluso con todas las ventanas repetidas.

Para $\ell=\lfloor\delta n\rfloor$ se toma $n$ suficientemente grande para que $\ell\ge1$. Los costos fijos dan $O_{\delta,\epsilon}(n^{\Theta-1/2+\epsilon})$ si $0<\epsilon<1/2-\Theta$. Tras restar el ancla común,
$$
   T_i=\frac n\ell\left[B_n^r((a_i+\ell)/n)-B_n^r(a_i/n)\right].
$$
Esta diferencia y la suma de Riemann de $Q_i$ convergen conjuntamente en cada malla fija por continuidad local del perfil límite. Hay integrabilidad uniforme por la segunda norma del máximo de (Difusivo), también hacia la izquierda por traslación y diferencia de dos sumas parciales.

## 2. Tres posiciones, N087

**Líneas 15–30.** En el caso relevante $X_a>0$, $d_e>d_a$, el acceso desde $i$ a $a$ y desde $l=i+1$ a $e$ está asegurado. Sea $o$ un origen de $Z_b$ tras insertar sólo en $l$ y escribamos $P_o^k$ para los premios posteriores al corte. Si $o\le i$, el intercambio de colas da $P_i^b+P_o^a\ge P_i^a+P_o^b$ y por tanto $X_b\ge L_b-Z_b\ge X_a$. Si $o\ge l$, da $P_l^b+P_o^e\ge P_l^e+P_o^b$ y $W_b\ge R_b-Z_b\ge W_e$. Los empates de origen dan igualdad en la desigualdad de premios. Ninguna resta involucra un premio sin acceso.

Sea $t=d_e-d_b$ y $r_0=d_e-d_a>0$. Si falla $X_b\ge X_a$, necesariamente $X_b\ge X_e+t$. En $0\le z<r_0$ la parte $z<t$ cae en la suma de $be$ y queda dominada por $\min(X_b,X_e+z)$. La parte $z\ge t$ cae en la suma de $ab$ al tomar $z'=z-t\in[0,d_b-d_a)$ y queda dominada por $\min(X_a,X_b+z')$. Si $t<0$ se usa sólo la segunda parte, si $t\ge r_0$ sólo la primera. Ambas traslaciones preservan enteros y longitud. Esto prueba (Triángulo) para $D,I$. Tras integrar en el mismo fondo, la desigualdad para $\mathcal D$ vale simultáneamente para las ternas enteras por numerabilidad.

**Líneas 34–81.** Las posiciones repetidas se identifican antes de diferenciar. Se tiene $\partial_t w_x(s)=\alpha w_x(s)(\mathbf1_{s=t}-w_x(t))$, que desaparece al contraer contra $\mathcal A_{st}$. El término con $V_xw_x(t)$ de la línea 66 también desaparece. Con la tercera muestra, antisimetrizar en $x,y$ transforma $g(x-y)-2g(x-z)$ en $g(x-y)-g(x-z)+g(y-z)=G$. Promediar las tres rotaciones produce $\beta/3$. El resto de N086 es $o(1)$ tras la suma finita porque $m,N,\alpha,\beta,\delta$ están fijos.

Cada término expandido que multiplica a $\mathcal U_{ab}$ contiene un producto invariante $\psi$ de pesos de primera derivada acotada en $Q$. Para $a\ne b$, (Unidad) da
$$
 |\mathbb E[(\mathcal U_{ab}-j)\psi]|
      \le C\sum_k\|\partial_{h_k}\psi\|_\infty
      \le Cn^{-1/2}\sum_s\|\partial_{Q_s}\psi\|_\infty .
$$
Se aplica antes de ordenar las muestras. El factor $\ell^{-2}$ absorbe todas las parejas por ventanas. La diagonal conserva valor cero. No se ha inferido independencia ni convergencia en norma de $\mathcal U_{ab}$ a $j$. El signo para $a<b<e$ es $J_H=\mathcal D_{ab}+\mathcal D_{be}-\mathcal D_{ae}+j/2\ge j/2$.

**Líneas 83–96.** Para $x<y<z$, $G$ es el negativo del defecto de aditividad de $u\mapsto\min(u/2,1)$ en los dos huecos. Así $G=0$ si $z-x\le2$, $G\le0$ siempre y $G=-1$ con ambos huecos $\ge2$. Si $y-x\ge2$, cualquier desplazamiento usado por $x$ satisface $\lfloor ns\rfloor+\ell\le\lfloor n(s+\delta)\rfloor\le\lfloor ny\rfloor$. La primera fila cubierta por $y$ es estrictamente posterior. La igualdad del hueco con dos es admisible.

Tanto la matriz $w$ tras retirar factores positivos de filas y columnas como la matriz de inclusión de ventanas tienen intervalos de unos con extremos no decrecientes. Las dos entradas cruzadas positivas obligan a las dos directas. Cauchy–Binet da los menores de orden dos no negativos de $P$, incluso con filas repetidas por redondeo. Cuando $z-x>2$ las dos filas extremas tienen soportes disjuntos. Restringidas a tres columnas, alguna tiene a lo sumo una entrada positiva. Si es la primera fila y su entrada está en la columna $j>1$, el menor de columnas $k,j$ con $k<j$ y cualquier fila inferior obliga a que toda la columna $k$ se anule. Para la última fila el argumento es simétrico. En los restantes casos basta expandir por una esquina diagonal o una fila nula. El menor tiene signo no negativo.

La separación es esencial para esta prueba. Tomando $m=3$, $N\ge1$, $n$ múltiplo de seis y $\delta=1/6$, los intervalos de posiciones distintas son disjuntos. En las filas $0,1/3,2/3$ y una columna de cada ventana de $1/3,2/3,1$, el menor de $P$ tiene, salvo factores positivos, la matriz
$$
   \begin{pmatrix}1&1&0\\1&1&1\\0&1&1\end{pmatrix}
$$
de determinante $-1$. Precisamente en esta terna $G=0$.

Al expandir con tres muestras independientes condicionales, las coincidencias anulan $J_H$ y las seis permutaciones de cada terna estrictamente creciente dan el determinante por alternancia. Si ambos huecos son al menos dos, las muestras de filas ya están en orden estricto y $J_{\widehat{\mathcal A}}\ge j/2$. Puesto que el producto con $G$ es simétrico, el costo de las ternas separadas es $-\beta jP_3/6$ sin otro factor de permutaciones.

**Líneas 98–122.** Se pasa a $n\to\infty$ sólo en el primer miembro y en la probabilidad de las tres muestras. En la malla fija la indicadora de separación es un coeficiente determinista. A continuación $m\to\infty$. Casi seguramente $Q_\delta$ es $C^1$ y la convergencia de las sumas de Riemann de $e^{\alpha Q_\delta}$ y $Q_\delta'e^{\alpha Q_\delta}$ es uniforme en centros por continuidad en el compacto. Los denominadores límite son positivos. El promedio con $V$ está dominado por $2\sup_{[0,N+1+\delta]}|X|/\delta$, integrable por (Difusivo) y truncación. Las fronteras de separación dos son nulas para la densidad producto límite. Esta justificación admite $mN$ no entero y $N<1$.

Con $V'=\frac12\int_{|x-y|<2}p(y)\,dy$ y $p'=\beta F'p$ se obtiene
$$
 -\frac{c_*}{2\beta}P_2
 \le c_*\mathbb E\int p V F'
 \le -\frac{\beta j_*}{6}P_3,\qquad
 1-3P_2\le P_3\le \frac{3c_*}{\beta^2j_*}P_2 .
$$
El borde se descarta en el primer sentido porque $V(N)\ge0\ge V(0)$. Se puede hacer antes de promediar. A $\beta=1$ resulta $P_2\ge1/6$. Primero $\delta\downarrow0$ conserva la convergencia uniforme de los promedios al perfil. Luego $\alpha\to\infty$ aproxima el máximo uniformemente pues, para $0<\rho<1$, el error en cada centro es a lo sumo $\omega_X(\rho)+|\log\rho|/\alpha$, integrando en una vecindad del maximizador de longitud al menos $\rho$. Las probabilidades condicionales están acotadas por uno.

Finalmente la densidad condicional no supera $1/Z_N$, luego la probabilidad de cercanía es a lo sumo $1/12$ si $Z_N>48$. De $1/6\le1/12+(11/12)\mathbb P(Z_N\le48)$ sale la mejora anunciada. Quedan a lo sumo cuatro celdas de borde que sólo aporten testigos fuera de $[1,N]$. Cada otra aporta un intervalo $[s-1,s]$ de masa $\ge e^{-h}$ en $Z_N$. Un centro pertenece a lo sumo a tres intervalos porque $[x,x+1]$ toca a lo sumo tres celdas enteras cerradas. La cuenta da $4+3\cdot48e^h\le148e^h$, también para $N<1$ al contar sólo bordes.

## Insumos y versiones consultadas

Las referencias numéricas se refieren a líneas de los archivos de prueba. Se usaron 01 líneas 5–31 para acceso y cruce, 03 líneas 5–28 para equilibrio, 06 líneas 198–204 para las direcciones, 07 líneas 88–92 para momentos, 09 líneas 19–33 y 53–64 para las inserciones, 16 líneas 3–9 y 63–68 para el perfil, 17 líneas 3–18, 44–57, 73–80 y 100–106 para los contactos, 19 líneas 16–26 y 22 líneas 31–52 para el tránsito y 28 líneas 60–66 para la actividad. Se cotejó la notación en 02 líneas 1–16 y 13 líneas 10–28. Los tres primeros archivos son de la raíz, los demás de la carpeta de pruebas de la auditoría. Se consigna la fecha local de modificación en Santiago, UTC−03, y SHA-256 del archivo completo. Para los archivos de estado se consigna la última lectura.

| Archivo | Fecha local | SHA-256 |
|---|---|---|
| `ESTADO_ACTUAL.md` | 2026-12-14 21:10:48 | `0e0eafca03f04f139ac0cb47959fcafb6423dd8d57ec10134ba7f538e111c5ea` |
| `GOAL_AUDITORIA_KPZ.md` | 2026-12-14 17:57:35 | `d004425c7d49f93ec7645417d378ed6bc6b68b37b2944170ac8d65f26409d4a7` |
| `REGISTRO.md` | 2026-12-14 21:10:48 | `acc7abecb7f66a064c9681d14affe8805637274833ff9105a9d77effacf00420` |
| `01_modelo.md` | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `02_apoyo.md` | 2026-12-14 18:35:39 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| `03_equilibrio.md` | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| `06_velocidad.md` | 2026-12-14 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| `07_encaje.md` | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| `09_intercambio.md` | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| `13_bandas.md` | 2026-12-14 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| `16_difusivo.md` | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| `17_contactos.md` | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| `19_replicas.md` | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| `22_escalas.md` | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| `28_mezcla.md` | 2026-12-14 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| `29_ventanas.md` | 2026-12-14 21:08:21 | `d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed` |
| `30_maximos.md` | 2026-12-14 21:10:13 | `c5f724c9cb8bdaf29b4ea39b9f6e50ddb2dcaff6e47d8a98e837680a4815dae0` |
