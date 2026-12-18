# Relojes recientes y perfil ordinario vistos desde el área

## 1. Proyección exacta de la parte discreta

La ley de equilibrio bilateral a precio $r$ se acopla a los relojes de tasa uno como en [34](../prueba/34_palabra.md), $j=v(r)$. Para $a=0,b=n\ge1$ a tiempo cero se usan las respuestas $A_i^x(T)$ a una sola inserción en la fila $i$ y época $-T$, y los pesos $B_{ab},I_{ab}$ de dos inserciones en [17](../prueba/17_contactos.md). Son dos probabilidades marcadas distintas
$$
             d\beta_n=B_{ab}\,d\lambda/j,\qquad
             d\nu_n=I_{ab}\,d\lambda/M_n,\qquad
       \frac{d\beta_n}{d\nu_n}=\frac{2M_n}{j}Z_*,
       \qquad Z_*=\frac{B_{ab}}{2I_{ab}} .
$$
Sea $\mathscr F_T$ la lista completa de relojes de **todas** las filas entre $-T$ y cero, con $T>0$ determinista. Escribimos $P_T$ por su ley ordinaria y $\vartheta|_{\mathscr F_T}$ por la ley inducida por una medida $\vartheta$. Tomamos como distancia de variación total el supremo de la diferencia absoluta en eventos. Se tiene
$$
 \begin{aligned}
 \frac{d(\beta_n(\cdot,\,-u>T)|_{\mathscr F_T})}{dP_T}
   &=\frac1j\mathbb E\left[\sum_i(A_i^b(T)-A_i^a(T))^+
                               \ \middle|\ \mathscr F_T\right]\le1,\\
 d_{\rm TV}(\beta_n|_{\mathscr F_T},P_T)&\le\beta_n(-u\le T).
 \end{aligned}
 \tag{Proyección}
$$
Esta parte no requiere comparación de masas.

En efecto, en (Rutas) de [09](../prueba/09_intercambio.md) tomamos el potencial $\mathcal P_{b\setminus a}$ con test uno entre $-U$ y $-T$, $U>T$. La variación se puede multiplicar por cualquier indicador $Y$ de $\mathscr F_T$. Los relojes que se cruzan y se insertan al aplicar Mecke están estrictamente a la izquierda del intervalo fijo de $Y$. Se usan los mismos destinos y la resta de longitudes de 17, líneas 83–96. Por tanto para $L(t)=\sum_i(A_i^b(t)-A_i^a(t))^+$
$$
       \int_{-U<u<-T}Y B_{ab}\,d\lambda
                              = \mathbb E[Y(L(T)-L(U))] .
$$
La integrabilidad a plazo finito es la de 09 y (Masa-cruda) de [08](../prueba/08_umbral.md). Por (Respuesta), $\mathbb E L(U)\to0$ a $n$ fijo. Se pasa por monotonía en el primer miembro. La densidad se acota por uno aplicando (Masa) a la suma de $A_i^b(T)$ con todos los precios futuros ya fijados. El complemento en $P_T$ de la submedida de la primera línea es positivo y tiene la misma masa que la parte reciente de $\beta_n$. La distancia entre estas dos medidas de igual masa no excede esa masa, dando la segunda línea.

**Otra dominación.** La restricción a $-u>T$ de la propia ley $\nu_n$ induce en $\mathscr F_T$ una submedida de densidad acotada por una constante local. Se puede incluir un peso $e^{d(m_i+K_i)}$ con $d>0$ pequeño ajustando la constante. Para verlo, en [14](../prueba/14_testigos.md) y [15](../prueba/15_aristas.md) se limita el dominio a $u<-T$ y se incluye el evento $Y=1$ en $J_i$. Es una restricción del futuro de cada punto. En (Aristas) la cuenta de $C S Z^2$ en cada realización queda multiplicada por $Y$. Todos los errores de consulta, aumentos y asociación contienen el mismo supremo ponderado con este $J_i$ restringido. Al absorber resulta $C\mathbb E Y$ y lo mismo en (Contacto), que da la afirmación por $I\le m_i^2$ y el piso de $M_n$. Esta dominación por sí sola no identifica la ley ordinaria.

## 2. Retorno y separación de la etiqueta en variación total

Usamos (Par-potencia) de [continuar](continuar.md). Escribimos $Y_n=(I_{0n},B_{0n})$. La convergencia de su ley en variación total a $\pi_r$ y el costo
$$
      \mathbb E_{\nu_n}\,
        d_{\rm TV}(\mathcal L_{\nu_n}(Y_n\mid G_{j_0}),\pi_r)
                                \le C n^{-d_0}
$$
se siguen directamente por promedio en la segunda copia independiente y suma geométrica sobre duplicaciones como en [potencia, §2](potencia.md). La estimación es para el exterior de la celda marcada de índice $j_0=\lfloor(2/5)\log_2 n\rfloor$. Para cualquier $T>0$ se tiene
$$
 d_{\rm TV}\big(\mathcal L_{\nu_n}(Y_n,\mathscr F_T),\,\pi_r\otimes P_T\big)
 \le C\big[n^{-d_0}+\nu_n(-u\le T+C_0 n^{2/5})\big].
 \tag{Reciente}
$$
No se supuso que $Z_*$ esté separado de cero.

En efecto la celda y los relojes exteriores permiten conocer $\mathscr F_T$ si el corte superior del recinto es anterior a $-T$. Fuera de ese caso lo reemplazamos por la lista vacía. El dato modificado es medible en $G_{j_0}$ y el costo en variación total de usarlo es a lo sumo la probabilidad del fallo, acotada por el término de antigüedad escrito ya que $S=2^{j_0}/c=O(n^{2/5})$. Por proyección y desigualdad triangular, la ley del par original dista de $\pi_r$ por su propia marginal reciente en producto a lo sumo lo indicado en (Reciente), con posibles cambios de constantes. En particular se puede sustituir $\pi_r$ por la marginal de $Y_n$ con el mismo costo. Aplicando a esta última comparación la función $Z_*$ de la primera coordenada por el indicador de cualquier evento de la segunda coordenada y usando $2M_n/j\le C$, resulta la misma cota entre $\nu_n|_{\mathscr F_T}$ y $\beta_n|_{\mathscr F_T}$. Por (Proyección) y $B_{ab}\le2I_{ab}$ queda (Reciente).

Recordemos que $T_n$ satisface $R_{T_n}=n$ para $n$ grande, y $T_n\gtrsim n^{1/(2\Theta)}$ con $2\Theta<1$. De la cota reciente de [N194 §5](../lecturas/tres_filas.md), para cada entero fijo $k\ge1$ se deduce
$$
 d_{\rm TV}\big(\mathcal L_{\nu_n}(Y_n,\mathscr F_T),\,\pi_r\otimes P_T\big)
                  \le C_k[n^{-d_1}+(T/T_n)^k],
 \tag{Losa-reciente}
$$
con $d_1>0$ independiente de $k$. Los $n<k$ se absorben en $C_k$. Es igualmente válido adjuntar cualquier aleatoriedad independiente a los datos recientes.



## 3. Gradientes verdaderos sobre una ventana creciente

Fijemos un intervalo determinista $J$ de $m$ gradientes y un tiempo $-s$ con $s\ge0$. Sea $1\le m\le n$, $x=m/n$, y donde $x$ es suficientemente pequeño pongamos
$$
       T=t_r((mn)^{1/4}),\quad B=B_T=(mn)^{1/4},
                 \quad R=R_T=(mn)^{1/2}.
$$
Para $0\le s\le T$, en notación de [28](../prueba/28_mezcla.md),
$$
 d_{\rm TV}\!\left(\mathcal L_{\nu_n}
             (Y_n,\mathscr F_{s+T},\eta_J(-s)),
          \pi_r\otimes\mathcal L_P(\mathscr F_{s+T},\eta_J(-s))\right)
                               \le C x^{d_2}
 \tag{Perfil-reciente}
$$
para algún $d_2>0$. Aquí $P$ es la ley ordinaria del equilibrio a precio $r$ junto a sus relojes. Los gradientes son los del fondo **sin** las marcas añadidas. La estimación es uniforme en la ubicación, en $s$ determinista y localmente en el precio. No exige que los destinos pertenezcan al bloque. Para $x$ separado de cero vale la cota trivial con constante mayor, prolongando $t_r$ por el valor del extremo en argumentos pequeños. Se usa [Reunión-entradas](reunion_entradas.md).

Primero, por (Reloj), $T/T_n\le C x^{1/(4\Theta)}$. Como $1/n\le x$, (Losa-reciente) ya da (Perfil-reciente) al omitir $\eta_J(-s)$. Hay que recuperar los gradientes con probabilidad alta en las dos leyes, sin imponer condiciones de equilibrio al pasado de la ley sesgada.

**Óptimos del perfil original.** Centramos el eje de velocidad $c=v'(r)$ en una punta de la lista de $m+1$ alturas a tiempo $-s$. Usamos $R,B$ como unidades transversal y de premio en $[-s-T,-s]$. Sea $a=x^{-\xi_0}$ con $0<\xi_0<1/16$, de modo que $a\le B^{1/3}$, $A=w_{a/B}/w_{1/B}\ge d a^\alpha$. Con $\delta_0>0$ fijo suficientemente pequeño, todo origen óptimo en el corte inicial está en radio $\delta_0 A$ para las $m+1$ salidas, salvo probabilidad $O(x^p)$ para todo $p>0$ bajo $P$, y de algún orden positivo bajo $\nu_n$.

En efecto, bajo $P$ vale aun para todos los candidatos cuyo déficit sea $\le B$. La entrada corregida (sumando $r$ por fila y restando el valor en la fila más próxima al eje), dividida por $B$, está acotada en módulo en cada posición $z$ por $W(1+|z|)^{3/4}$, con $W$ de todas las normas uniformes. Se suman los máximos de (Difusivo) sobre radios $2^l$, $l\ge0$, después de dividir por $2^{3l/4}$. Por (Todos-tramos) y (Conexión) hacia salidas en radio dos, los puntajes centrados de las trayectorias de oscilación $D$ están acotados por
$$
     C V - k D + C W (1+D)^{3/4} \le C'(V+1+W^4)-kD/2 .
$$
En cada salida hay una opción de puntaje al menos $-C[V+W(1+V)^{3/4}]$, sumando las dos cotas de [24](../prueba/24_tramos.md) sobre la opción de conexión para controlar su oscilación. Así $D$ para los candidatos indicados se domina por una variable de todas las normas uniformes. Basta Markov y $A\ge d a^\alpha$.

Para $\nu_n$ descartamos $-u\le s+T$ por la cota de antigüedad pequeña. Aplicamos (Niveles-evento) de [49](../prueba/49_masas.md) con $l=\lceil C_1\log(1/x)\rceil$, $C_1$ fijo positivo. Con $m_i+K_i\le l$ las modificaciones concluyen antes del corte inicial. La contracción preserva las alturas posteriores a $u$, y las inserciones sólo las aumentan, a lo sumo en $l$ por (Datos-arista) y el principio del máximo, usando las mismas constantes aditivas. Se conservan los relojes de la losa. Cada óptimo original desde ese corte tiene por tanto déficit $\le 2l\le B$ en el ambiente de llegada para $x$ suficientemente chico. La existencia de un candidato de ese déficit con origen fuera del radio indicado es un solo evento ordinario que no depende del punto marcado. El costo con edad mayor que $s+T$ es a lo sumo $C_p l^3 x^p+C e^{-d l}$ puesto que $M_n\ge j/2$. Se obtiene la afirmación.

**Dos comparadores.** Añadimos al inicio de la losa dos entradas auxiliares de equilibrio a precios $r\pm a/B$, independientes de todo el fondo, y las propagamos con los mismos relojes que el perfil original. Para los auxiliares en la ley ordinaria (Radio-inclinado) de [23](../prueba/23_puentes.md) coloca todos los orígenes óptimos del precio mayor a la izquierda de $-2\delta_0 A$ y los del menor a la derecha de $2\delta_0 A$, salvo costo de orden arbitrario en $x$, eligiendo $\delta_0$ por las constantes locales. Además ambos vectores de gradientes coinciden en $J$ salvo costo
$$
          C\left(m/R_T(r-a/B)+4ma^2/B^2\right)^\epsilon .
$$
Este costo es una potencia positiva de $x$. Para justificar el cambio de centro en (Reunión-entradas), por (Radios) y comparación de centros,
$$
       w_{1/B}(r-a/B)\le C w_{a/B}(r)\le C a^\beta w_{1/B}(r),
                   \qquad R_T(r-a/B)\ge d a^{-2\beta\Theta}R .
$$
La segunda desigualdad resulta de $t_{r-a/B}(B)\ge d a^{-\beta}T$ y (Reloj), distinguiendo si $t_{r-a/B}(B)$ excede $T$ o no. Elegimos desde el comienzo también $\xi_0<1/(8\beta\Theta)$. Así $m/R_T(r-a/B)\le C x^{1/2-2\beta\Theta\xi_0}$ y $ma^2/B^2=x^{1/2-2\xi_0}$.

Estos dos controles de auxiliares sólo requieren $\mathscr F_{s+T}$ y la aleatoriedad independiente. Por (Losa-reciente) se mantienen bajo $\nu_n$ con error de potencia. En el éxito de todos los controles, (Encierro) de 28 sitúa los gradientes originales entre dos vectores coincidentes. En las dos leyes se puede reemplazar por tanto el vector buscado por el auxiliar de precio menor, al costo indicado. Esa operación sobre los datos de (Losa-reciente) es la misma en ambas leyes, lo que prueba (Perfil-reciente).



## 4. Toda una observación espacio temporal

Sea $s\ge0$, $m\ge1$, $D=\max(m,\lceil R_s(r)\rceil)$ con la convención constante de [22](../prueba/22_escalas.md) para tiempos pequeños. Consideremos en $[-s,0]$ el tubo $|i-z-ct|\le m$ con $z\in\mathbb Z$ fijo. Tomamos como dato $O$ todos los relojes de $\mathscr F_s$ y todas las alturas del fondo dentro del tubo, restando a cada una la altura en una misma fila de referencia a tiempo $-s$ dentro del tubo y próxima al eje. Son observables medibles por las trayectorias continuas por la derecha, usando los extremos y lados de los cortes en cada fila. Con $D\le n$ se obtiene
$$
       d_{\rm TV}\big(\mathcal L_{\nu_n}(Y_n,O),
                      \pi_r\otimes\mathcal L_P(O)\big)
                                   \le C(D/n)^{d_3}
 \tag{Tubo-reciente}
$$
con $d_3>0$ local. Por proyección sirve para toda la trayectoria de cualquier diferencia de alturas o corriente contenida en ese tubo, con los mismos relojes que las produjeron. Se admite también adjuntar todos los relojes posteriores a cero pues el peso de $\nu_n$ usa sólo el pasado.

Basta $x=D/n$ pequeño. Fijemos $b=1/8$ y tomemos a tiempo $-s$ todas las filas a distancia $\le 4D x^{-b}$ del eje. Las diferencias de altura allí son función de $M\asymp D x^{-b}\le n$ gradientes consecutivos. En (Perfil-reciente) a ese tamaño se tiene $s\le t_r((Mn)^{1/4})$ porque $R_s\le D\le\sqrt{Mn}$. Por tanto disponemos de la comparación para esos gradientes y $\mathscr F_s$, con costo $\le C x^{(1-b)d_2}$. Evolucionamos desde las filas elegidas, poniendo $-\infty$ fuera. Si todos los destinos tienen un óptimo con origen admitido, los datos se recuperan de manera exacta.

Bajo $P$ usamos [24](../prueba/24_tramos.md) en la escala $S=t_r(\sqrt D)\ge s$ (aumentando el mínimo de $D$ si hace falta para $S\ge1$). La restricción a subintervalos se puede comprobar prolongando los relojes o usando sólo la parte observada de las desigualdades. Todas las puntas del tubo están en radio uno en unidades $D$. El argumento del §3 con (Todos-tramos) y (Conexión) en todos los subintervalos desde $-s$ da, para todo candidato de déficit $\le 2l$, divergencia lateral respecto del eje en unidades $D$ acotada por $W_1+C l/\sqrt D$, con $W_1$ de todas las normas uniformes. En efecto $\delta=(1+\text{duración})/S\le2$ permite conservar el descuento lineal con constante fija, aun en los intervalos más cortos. Para $l=\lceil C_1\log(1/x)\rceil$ y $x$ chico, la existencia de tal candidato con origen exterior tiene costo $\le C_p x^p$ para todo $p$ fijo. El evento es único para todas las puntas, también cuando $s=0$.

Bajo $\nu_n$ descartamos $-u\le s$ y aplicamos (Niveles-evento) como en el §3 a la existencia de un óptimo con origen exterior. El costo es $\le C_p l^3 x^p+C e^{-d l}$ más el de edad pequeña, de potencia positiva en $x$. Esto justifica recuperar los datos de forma simultánea en ambas leyes con el costo de (Tubo-reciente). No se controla desde allí un tubo de anchura comparable con $n$ con error que se anule.

**Observación sobre el peso.** En (Perfil-reciente) y (Tubo-reciente) se puede reemplazar $\nu_n$ por $\beta_n$ si se reemplaza $\pi_r$ por la ley de densidad $Z_*/\int Z_*\,d\pi_r$ respecto de $\pi_r$. En efecto $0\le Z_*\le1$ y $\int Z_*\,d\mathcal L_{\nu_n}(Y_n)=j/(2M_n)\ge d>0$ uniformemente. El cambio de normalización tiene el mismo costo por el control de la marginal. Esto no da una cota uniforme al condicionar en valores raros de la etiqueta.

