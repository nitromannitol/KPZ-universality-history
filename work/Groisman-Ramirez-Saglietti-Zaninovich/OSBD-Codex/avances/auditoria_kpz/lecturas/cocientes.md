# III.102 · Segunda lectura de la comparación de curvaturas

**Dictamen del 14 de diciembre de 2026 en Santiago de Chile.** Verifico [N149](../prueba/54_curvatura.md), líneas 3–109, y [N151](../prueba/55_cocientes.md), líneas 4–83, desde los resultados anteriores en su alcance previo a (CU). La comparación de logaritmos tiene error localmente uniforme $C\exp[-d(\log(1/h))^{1/5}]$. Implica $v''$ continua con mínimo estrictamente positivo y máximo finito en cada compacto interior, (CU) y el módulo de Dini indicado. No encuentro una brecha en la deducción. Esta revisión toma como premisas los resultados anteriores, en particular la **tasa** para el perfil de III.101. La convergencia débil por sí sola dejaría sin justificar la estimación cuantitativa.

## 1. La media y los óptimos observados desde una fila fija

Trabajo con $r$ determinista en $K\Subset I=(-\infty,r_*)$ y un intervalo compacto ampliado dentro de $I$ que contiene en su interior la envolvente convexa de $K$. Las pendientes se pueden mover con $n$. N030, líneas 198–204, da $v\in C^1$, $v'$ estrictamente creciente en $I$ e inversa de $-G'$ en $(0,1)$. Se cumple $w_H=v'(r+H)-v'(r-H)>0$. Tomo
$$
 B=\sqrt n,\qquad H=B^{-1},\qquad t=n/w_H,\qquad
 c=v'(r),\qquad m=\lfloor ct\rfloor.
$$
En todo el intervalo $|z|\le1$ mantengo $n,t,m,r$ y la ley de la losa. Para cada $z$ uso la ley ordinaria $\mu_{r_z}$ con $r_z=r+Hz$, anclo $h_0(0)=0$ y tomo los relojes posteriores independientes. N019, líneas 12–18, 28 y 67, da corriente media $v(r_z)$ y $\mathbb E h_i(0)=-r_z i$. Es un corte a tiempo determinista, sin ponderación por una marca o por un óptimo.

En N149, líneas 12–28, al multiplicar por $B$ el sumando de $X(z)$, la suma de las tres contribuciones lineales en $i$ es $-ri+r_zi-Hzi=0$. Por N017, líneas 5–22, el premio de semilla se usa con $-\infty$ sin acceso y en el máximo completo siempre es viable $i=m$. El alcance hacia atrás es finito casi seguramente. Por N055, líneas 63–68, el perfil lleva el signo $+r_zi$ que requiere esta cancelación. Queda
$$
 \mathbb E X(z)
 =\frac{t}{B}[v(r_z)-v(r)]-\frac{zm}{n}
 =Q(z)-\frac{z(m-ct)}n.
$$
Así se recupera el signo de (Media-propia). Por integración de $v'-c$ resulta $0\le Q(z)\le |z|\le1$. El redondeo incluso se cancela en la diferencia simétrica.

Para N149, líneas 30–35, escribo $c_z=v'(r_z)$, $k_z=\lfloor c_z t\rfloor$, $a_z=m-k_z$ y $B_z=B_t(r_z)$. Entonces
$$
 |a_z|\le n+1,\qquad |m-c_zt|\le n+1,\qquad B_z\asymp B.
$$
Las dos primeras cotas usan $t|c_z-c|\le tw_H=n$. Para la tercera basta N068, líneas 5–11, 21 y 31–45, pues $|r_z-r|\le1/B_t(r)$ y $B_t(r)=B$. El tiempo tiende a infinito uniformemente, ya que $t\ge n$. En particular $t=B_z^2/w_{1/B_z}(r_z)$ cuando $n$ es grande. Descompongo exactamente
$$
 B(X(z)-\mathbb E X(z))
 =\big[h_m(t)-h_{a_z}(0)+r_z k_z-tv(r_z)\big]
  +\big[h_{a_z}(0)-h_0(0)+r_z a_z\big].
$$
El primer corchete tiene norma $p$ acotada por $C_pB_z$ por N063, líneas 16–26, y N068, líneas 47–52. El segundo cuesta $C_p\sqrt{|a_z|}$ por N055, líneas 3–9, y traslación. La desigualdad triangular permite dependencia total entre los dos. Esto prueba $\sup_{|z|\le1}\|X(z)\|_p\le C_p$.

**Intento de refutación en $z=\pm1$.** N063, líneas 100–109, sólo admite desplazamientos del centro de hasta un cuarto del paso. Aplicarlo con centro $r$ y paso $H$ sería inválido. N068, líneas 47–52, lo aplica al propio plazo, con centro $r_z$ y paso $1/B_z$, de modo que el desplazamiento de precio allí es cero. Para $L\ge4$, un inicio $|i|>nL$ exige
$$
 |i-m+c_z t|>nL-n-1\ge nL/2.
$$
Como $B_z^2\le Cn$, se toma una fracción fija de $L$ en el control del desvío. Los óptimos de $X(z)$ son exactamente los del equilibrio a precio $r_z$, por la cancelación ya comprobada. La probabilidad de que **alguno** empiece afuera se acota por $C_qL^{-q}$ para cada $q$ fijo. La fila $m$ es determinista y se puede trasladar. El supremo sobre $z$ se toma después de la probabilidad o de la norma. No se deduce un confinamiento conjunto para un continuo de entradas.

## 2. La ventana creciente y el cambio de ley

N149, líneas 40–59. Sean $L_n=(\log(2+n))^{1/5}$ y $L=\lceil e^{\alpha_0L_n}\rceil$. Aunque ningún inicio de la ventana acceda al destino, el máximo $F$ con el piso $-L$ vale un número real. Para $X_F=F(B_n^{r_z}-z\,\cdot)$,
$$
 |X_F-X(z)|\le (|X(z)|+L)
   \mathbf 1_{\{X(z)<-L\}\,\cup\,\{\text{algún óptimo empieza afuera}\}} .
$$
La esperanza cuesta $C_pL^{-p}$ usando momentos y probabilidad de orden $q\ge 2p+2$. No hace falta independencia entre el fallo y el tamaño del máximo. La cota exponencial de la línea 59 sigue de N078, líneas 3–9 y 35, con la celda de llegada que contiene $m-ct$ en las unidades pertinentes y eliminando la penalización no negativa. Para la sola integrabilidad se puede omitir incluso esa premisa. Por traslación, $\sup_i A_i$ tiene la ley de $(W_t(r)-tv(r))/B$, acotada en cada norma fija por N068, líneas 47–50. Por ello $|F(U)|\le L+(\sup_i A_i)^++\|U\|_\infty$.

En N149, líneas 61–73, primero se fijan los relojes de $(0,t]$. El test
$$
 T(U)=F(\sqrt L\,U(\cdot/L)-z\,\cdot)-F(-z\,\cdot)
$$
está definido por un máximo finito y medible aun con entradas inaccesibles. Es $\sqrt L$-Lipschitz para la norma uniforme y se anula en cero. Dado el futuro se mantiene la ley ordinaria del perfil completo. El browniano de comparación es independiente de la losa. Sólo se condiciona para el cambio de ley. Las cotas de confinamiento anteriores son incondicionales.

Como $L$ es entero, $B_n^{r_z}(y)=\sqrt L B_{nL}^{r_z}(y/L)$ incluso entre nodos con la misma entrada. La identidad browniana es en ley. Para los perfiles $U$ normalizados en $[-1,1]$ se cumple $\mathbb E\|U\|_\infty^q\le C_q$. En la rama negativa discreta basta trasladar al origen $-nL$, restar el valor del extremo derecho y pagar dos veces el máximo de sumas parciales de N055, líneas 3–9. La interpolación no lo aumenta. Para el browniano se usa la desigualdad maximal en cada rama y N144, líneas 11–21. Se obtiene
$$
 \mathbb E (|T|-L^2)^+\le (L^2)^{1-q}\mathbb E|T|^q
                        \le C_q L^{2-3q/2}.
$$
Se puede cubrir cualquier potencia $L^{-p}$ con $q$ fijo. El test recortado dividido por $L^2$ tiene módulo y constante de Lipschitz a lo sumo uno uniformemente en los relojes. Por N145, líneas 4–20, el costo del cambio de ley es $C L^2e^{-d_1 L_{nL}}$ a radio **uno**. La resta del mismo $F(-z\,\cdot)$ desaparece al comparar. El recorte superior se retira antes de estudiar convexidad.

N144, líneas 11–21, da un piso uniforme para $\chi$ y N145, líneas 33–40, da su módulo. Con el mismo browniano, sustituir $\sqrt{\chi(r_z)}$ por $\sqrt{\chi(r)}$ cuesta a lo sumo $C\sqrt L e^{-d_2 L_n}$, pues $\log(2+\sqrt n)\ge\frac12\log(2+n)$. El caso $z=0$ cuesta cero. En suma
$$
 \sup_{|z|\le1}|Q(z)-f(z)|\le
 C_p L^{-p}+C L^2e^{-d_1 L_n}+C\sqrt L e^{-d_2 L_n}+1/n.
$$
Aquí $f$ usa un único $\chi(r)$, el mismo $F$ y la misma distribución de la losa para todo $z$. Se fija $0<d_*<\min(d_1,d_2)/2$ antes de $\alpha_0$. Si $0<\alpha_0<d_*/4$ y luego $p>d_*/\alpha_0$, las tres tasas en $L_n$ son al menos $d_*$ usando $L\le2e^{\alpha_0L_n}$. Sólo la constante y el umbral pueden depender de $\alpha_0$. En particular ningún orden de momento varía con $n$.

## 3. Comparación relativa aun si la segunda derivada es muy pequeña

En N149, líneas 78–96, para $Z=\sqrt{\chi(r)}\mathcal B$ se tiene $\operatorname{Var}N_0=\chi(r)/(2L)=1/V$. Cuando $y<0$, $\operatorname{Cov}(Z(y),Z(-L))=-\chi(r)y$ y la covarianza con $Z(L)$ es cero. Para $y\ge0$ interviene sólo la rama positiva. En ambos casos $\operatorname{Cov}(Z(y),N_0)=y/V$. La independencia gaussiana de $N_0$ y $Z_0=Z-yN_0$ vale en toda la lista finita usada en $F$. Además la losa es independiente del par. De ahí
$$
 f(z)=\mathbb E_{N_0}\phi(z-N_0),\qquad
 \phi(u)=\mathbb E F(Z_0-u\,\cdot).
$$
La opción constante $-L$ tiene pendiente cero. Las otras opciones finitas tienen pendiente $-i/n$ de módulo a lo sumo $L$. Así $\phi$ es convexa y $L$-Lipschitz en toda la recta, con derivada derecha monótona entre $-L$ y $L$. Su medida de Stieltjes $\mu$ es positiva de masa a lo sumo $2L$. Integrar la derivada derecha frente a la gaussiana es legítimo por la cota Lipschitz y la nulidad del conjunto de quiebres. Al escribir esa derivada como una constante más $\mu((-\infty,u])$, la derivada de la función de distribución normal integrada da $f''(z)=\int G_V(z-u)\mu(du)$. Para cada $L$ el integrando queda dominado por $\sqrt{V/(2\pi)}$.

En N149, líneas 98–109, $V\asymp L$. Sobre $|u|\le L$ y $|z|\le z_0\le L^{-2}$, el logaritmo del cociente de núcleos es $Vzu-Vz^2/2$, de módulo $\le C L^2 z_0\le C$. Pasar del logaritmo al error relativo cuesta otro factor constante. Integrando contra $\mu\ge0$ se paga $C L^2 z_0 f''(0)$. Para $|u|>L$ y $L\ge2$, $|u-z|\ge L/2$ y ambas integrales cuestan a lo sumo $C L^{3/2}e^{-dL^3}$. Este corte cubre incluso una medida concentrada enteramente en la cola. Hasta aquí $f''(0)$ podría ser cero. Dividir por ella prematuramente, o convertir el costo de la cola en un error relativo sin otro piso, dejaría una brecha.

## 4. Elección de las escalas y cancelación de la normalización

N151, líneas 4–11. Por integración de $v'$ y N068, líneas 5–11,
$$
 A_z=D_z^2Q(0)=\frac{1}{Hw_H z^2}\int_0^{Hz}w_s\,ds
      =\frac{H}{w_H}D_{Hz}^2v(r)
      \asymp\frac{w_{Hz}}{zw_H}\ge d z^{\beta-1}.
$$
En $[Hz/2,Hz]$ se usa $w_{Hz}/w_s\le C2^\beta$ y luego $w_H/w_{Hz}\le Cz^{-\beta}$. Ambos pisos usan el mayorante de (Radios). No se ha comparado $w_H$ con $H$.

En N151, líneas 13–38, escribo $R=(\log(1/h))^{1/5}$. Fijo $0<b_*<d_*/(2(\beta+1))$, luego $0<\alpha_0<\min(d_*/4,b_*/8)$ y por último el orden $p$ de la sección 2. Dado $n=\lfloor\exp(2R^5-2b_*R)\rfloor$ resulta, para $h$ suficientemente pequeño,
$$
 2^{-1/2}e^{-b_*R}\le z_0=h\sqrt n\le e^{-b_*R},\qquad
 R\le L_n\le2R,\qquad
 L^2 z_0\le4e^{(4\alpha_0-b_*)R}\le4e^{-b_*R/2}.
$$
En particular $z_0\le L^{-2}$ desde cierto umbral. Para $z\in[z_0/2,z_0]$, las dos integraciones que dan la segunda diferencia de $f$ producen una densidad triangular de masa uno. Escribiendo $D_*=f''(0)$ resulta
$$
 |A_z-D_*|\le 4C_{\alpha_0} z^{-2}e^{-d_* L_n}
         +C'e^{-d' L^3}+C L^2 z_0 D_*.
$$
Los dos primeros términos, divididos por $A_z$, se acotan respectivamente por
$$
 C_{\alpha_0}'e^{(-d_*+(\beta+1)b_*)R},
 \qquad
 C''\exp\big((\beta-1)b_*R-d'e^{3\alpha_0R}\big).
$$
El primer exponente es menor que $-d_*R/2$ y el segundo decrece más rápido que cualquier múltiplo negativo de $R$. La elección admite $\beta$ arbitrariamente grande pero fijo en el compacto. De allí $|A_z-D_*|\le\eta_h(A_z+D_*)$ con $\eta_h=Ce^{-dR}$. Como $A_z>0$ y $\eta_h<1/2$, se deduce $D_*>0$ y $|\log A_z-\log D_*|\le 4\eta_h$.

El punto decisivo es que $D_*$ no depende de $z$ en esta comparación. Para cada $s\in[h/2,h]$ se usa $z=s/H$ y se compara con $z_0=h/H$. La resta de logaritmos cancela $\log(H/w_H)$ exactamente. Sólo después se toma el supremo determinista en $r,s$. No se comparan máximos construidos con duraciones distintas ni se requiere una realización de las entradas simultánea en sus precios.

## 5. Límite clásico y prueba contra una degeneración lenta

N151, líneas 43–53. Por estricta convexidad, $\log D_{h_0}^2v$ es continua y acotada en $K$ para un $h_0$ fijo admisible. La suma de los errores diádicos desde cualquier $h\le h_0$ es a lo sumo
$$
 C e^{-d(\log(1/h))^{1/5}/2}
   \sum_{j\ge0}e^{-d(j\log2)^{1/5}/2}<\infty.
$$
Así hay límite uniforme de los logaritmos en los pasos $h_0 2^{-j}$. Cada paso intermedio se compara con el extremo superior del intervalo diádico. Ya identificado el límite único, se puede sumar desde cualquier $h$ para obtener la tasa. Al exponenciar en un intervalo acotado de logaritmos resulta $\lambda$ continua, con cotas estrictamente positivas y finitas en $K$ y la tasa de (Cocientes). Los límites en compactos que se cortan coinciden.

**Caso adverso.** Cerca de cero consideré $v(x)=v_0+c_0x+x^2/(2\log(1/|x|))$, extendida por $v(0)=v_0$, $0<c_0<1$. Con $\ell=\log(1/|x|)$, $v''(x)=\ell^{-1}+3/(2\ell^2)+\ell^{-3}$ fuera de cero y $v''(0)=0$. En un entorno pequeño $w_h(r)\asymp h/\log(1/(|r|+h))$ por integración en la mitad exterior del lado de mayor módulo y monotonía en $|x|$. Cumple (Radios) localmente porque el cociente adicional de logaritmos entre dos radios está entre $1$ y $1+\log(H/h)$. Sin embargo $D_h^2v(0)=1/\log(1/h)$ y
$$
 |\log D_{h/2}^2v(0)-\log D_h^2v(0)|
   =\log\!\left(1+\frac{\log2}{\log(1/h)}\right).
$$
Este error tiende a cero pero su suma diádica diverge. La comparación logarítmica es incluso $o(1)$ **uniforme** en un compacto pequeño. Para verlo, si $a=|r|+h\to0$ y $h/2\le s\le h$, escribo $\ell_0=\log(1/a)$ y $q(u)=\log(a/|r+su|)\ge0$ en $[-1,1]$. Su integral está acotada uniformemente. Si $|r|\ge2h$ basta $q\le\log3$, y en el resto $a/s\le6$ da $q(u)\le\log6+\log^+(1/|r/s+u|)$. En la representación triangular de $D_s^2v(r)$, reemplazar $1/(\ell_0+q)$ por $1/\ell_0$ cuesta a lo sumo $\ell_0^{-2}\int q$. Los demás términos de $v''$ cuestan $O(\ell_0^{-2})$. Así $D_s^2v(r)=\ell_0^{-1}+O(\ell_0^{-2})$ para todos esos pasos. Cuando $r$ queda separado de cero se aplica continuidad uniforme con piso positivo. Por tanto un mero $o(1)$ uniforme dejaría abierta la degeneración. La tasa sumable de la sección 4 la excluye.

N151, líneas 55–72. Para $x<y$ en $I$, $h=(y-x)/m$, la diferencia entre dos secantes consecutivas es $hD_h^2v(x+ih)$. Sumando y pasando al límite con el control uniforme sobre $[x,y]$ se obtiene
$$
 \int_x^y\lambda(u)\,du=v'(y)-v'(x).
$$
La primera derivada existe por N030. La identidad en todo intervalo y la continuidad de $\lambda$ dan $v''=\lambda$ clásicamente. La inversión de $-G'$ da $G''(v'(r))=-1/\lambda(r)$. Integrar $\lambda$ en la envolvente convexa del compacto da las secantes de (CU). Ésta es la primera vez que se dispone de esas cotas.

N151, líneas 74–83. En el intervalo compacto ampliado, ahora sí $|\partial_r D_h^2v|\le2C_K/h$ por las dos diferencias de $v'$. Con $h=\sqrt{|r-s|}$ el error por desplazar el centro es $O(\sqrt{|r-s|})$ y los dos errores de aproximación conservan la tasa exponencial en la raíz quinta del logaritmo. Para pares separados basta acotación compacta. La integral de Dini en cero se reduce a una cola de $\int e^{-d u^{1/5}}\,du$ por el cambio $u=\log(1/|r-s|)$. Con $d_K=\min\lambda$ en ese intervalo se tiene $|r-s|\le |v'(r)-v'(s)|/d_K$ y $|1/\lambda(r)-1/\lambda(s)|\le d_K^{-2}|\lambda(r)-\lambda(s)|$. Esto transporta el módulo a $G''$. El de $\chi$ ya resulta de N145.

## 6. Contraste posterior e inventario

Reconstruí las cuentas antes de comparar con las revisiones anteriores. N040, líneas 122–201, y V003, líneas 216–235, tratan una ventana de orden logarítmico y errores en potencias inversas del logaritmo. La ventana de N149 crece más deprisa y requiere la tasa de N145, en el alcance precisado también por N150, líneas 76–91. La cuenta de las secciones 2 y 4 verifica la compatibilidad de los exponentes nuevos. V002, línea 191, emplea (CU) para la ruta del tomo I. Aquí no se usa su tiempo $n^{3/2}$, su argumento de presión ni una cota absoluta de derivada tercera. La reducción a un test de radio uno está justificada directamente.

Las líneas se cuentan desde uno. Fechas locales de modificación y SHA-256 comprobados contra los archivos y el inventario de versiones. Los dos primeros son los textos auditados. Siguen las premisas y los cuatro dictámenes usados para contraste.

```text
N149  avances/auditoria_kpz/prueba/54_curvatura.md  2026-12-14T22:34:49-03:00  0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7
N151  avances/auditoria_kpz/prueba/55_cocientes.md  2026-12-14T22:39:09-03:00  a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359
N017  avances/auditoria_kpz/prueba/01_modelo.md  2026-12-14T18:43:33-03:00  93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9
N019  avances/auditoria_kpz/prueba/03_equilibrio.md  2026-12-14T18:43:54-03:00  cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03
N030  avances/auditoria_kpz/prueba/06_velocidad.md  2026-12-14T18:54:04-03:00  854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012
N055  avances/auditoria_kpz/prueba/16_difusivo.md  2026-12-14T19:30:53-03:00  035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149
N063  avances/auditoria_kpz/prueba/19_replicas.md  2026-12-14T20:39:29-03:00  fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60
N068  avances/auditoria_kpz/prueba/22_escalas.md  2026-12-14T20:46:50-03:00  c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae
N078  avances/auditoria_kpz/prueba/25_excesos.md  2026-12-14T20:56:08-03:00  4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb
N144  avances/auditoria_kpz/prueba/52_abrir.md  2026-12-14T22:30:17-03:00  da6a27a6cc74151042307a23432ba12936991b6364111b8417c4a0317c387cc3
N145  avances/auditoria_kpz/prueba/53_browniano.md  2026-12-14T22:30:50-03:00  b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47
N040  avances/auditoria_kpz/lecturas/curvatura.md  2026-12-14T19:06:45-03:00  bb3860563e56af82205834ef83e6a13989e07c9a7217399a8a6454f3acfd26d0
N150  avances/auditoria_kpz/lecturas/browniano.md  2026-12-14T22:35:09-03:00  6d142f9c97972021511aa69519df00625a3b4c25ca53d781e4176106ec7c625f
V003  CONSOLIDADO_DENSIDAD_FIJA/control/forma.md  2026-12-14T17:19:15-03:00  ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d
V002  CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md  2026-12-14T17:20:07-03:00  edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7
```
