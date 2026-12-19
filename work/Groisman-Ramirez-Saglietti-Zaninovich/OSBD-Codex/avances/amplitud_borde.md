# Innovación de la amplitud al ampliar la observación inicial

**Resultado parcial bajo (CU).** Usamos el equilibrio ordinario de una sola pendiente con las convenciones de [objetivo.md](objetivo.md) §§46–47. Combinamos la observación de una amplitud en la entrada con la pérdida de información por las marcas **interiores** de un bloque. El costo en una fila se mide en unidades de $\sigma_a^2$ de (SaltoPronostico). En caso de fallo damos estimaciones para bloques que pueden crecer con el récord.

## 1. El pronóstico desde la salida y los últimos gradientes

Denotemos por $A_i$ las corrientes de filas $i$ en un anclaje común y por $C_i$ las historias de sus incrementos hasta cero. Para $0<a\le 1/4$ se usan las variables de §46
$$
     G=G_a(A_0)=\int_{(0,\infty)}e^{-au}(dA_0(u)-v\,du),\qquad
     \sigma_a^2=2a\|G-\mathbb E[G\mid C_0]\|_2^2 .
$$
Se observa la fila cero y se agregan $m$ gradientes consecutivos a tiempo cero. Escribimos $k_i=f(\eta_i(0))$ y
$$
\begin{aligned}
   \mathcal F_m &= \sigma(C_0,\eta_{1-m}(0),\ldots,\eta_0(0)),&
   \mathcal F_0 &=\sigma(C_0),\\
   \mathcal K_m &=\mathcal F_m\vee \sigma(k_{-m}),&
   \mathcal F_m&\subset\mathcal K_m\subset\mathcal F_{m+1},\\
   P_m&=\mathbb E[G\mid\mathcal F_m],&
   P_m^k&=\mathbb E[G\mid\mathcal K_m],\\
   J_m&=\|P_m-P_0\|_2^2,&
   L_m&=\|P_m^k-P_m\|_2^2 .
\end{aligned}
$$
Aquí $P_m$ es un predictor, sin relación con el semigrupo de tiempo físico en otras notas. La $\mathcal K_m$ agrega sólo una amplitud posible en la fila de entrada. En particular $J_0=0$ y $L_0$ es el costo de dar $k_0$ en el caso de §46.

Para $m\ge1$ e $-m\le i<0$ sea $P_m\circ\Phi_i$ el predictor con los argumentos de gradientes actualizados por una marca en $i$, conservando $C_0$. Cuando $i=-m$ se añade $k_{-m}$ al primer gradiente. Estas evaluaciones están bien definidas casi seguramente, como se justifica en §2.2. Definimos
$$
    E_m=\sum_{i=1-m}^{-1}\|P_m\circ\Phi_i-P_m\|_2^2
      +\|P_m\circ\Phi_{-m}-P_m^k\|_2^2\qquad(m\ge1),
             \qquad E_0=0 .
$$
La última comparación hace uso de la amplitud de la entrada en **ambos** argumentos.

En un récord de fallo de una potencia $p\le3$ se toman $r=\rho$ y $a=-\log(1-1/(DR))$ como en §47.1 de la referencia, con la misma elección de $D$. Entonces
$$
 \boxed{\begin{aligned}
   J_m &\le (1/c+o(1))m\sigma_a^2 ,
                             &&1\le m\le R^{9/10},\\
   \sigma_a^2+E_m &\le (1+o(1)) L_m ,
                             &&0\le m\le R^{9/10}.
 \end{aligned}}
\tag{InnovacionEntrada}
$$
Los errores son uniformes en esos rangos a lo largo de la sucesión. Las constantes son locales en la pendiente con las ampliaciones de compactos de las referencias y pueden depender de $D$. Por ortogonalidad $J_{m+1}-J_m=L_m+\|P_{m+1}-P_m^k\|_2^2$. En particular
$$
 \boxed{\displaystyle
   \frac{1}{l}\sum_{m=0}^{l-1}
      \left(E_m+\|P_{m+1}-P_m^k\|_2^2\right)
       \le \big(1/c-1+o(1)\big)\sigma_a^2 ,
                         \quad 1\le l\le R^{9/10}.}
\tag{CostoRestoEntrada}
$$
Cada amplitud, aun después de dar el pasado de salida y los $m$ gradientes posteriores al sitio de esa amplitud, debe entonces revelar al menos $(1-o(1))\sigma_a^2$ de varianza en el pronóstico de salida. El excedente en (TiempoPorFila) por encima de una unidad paga simultáneamente los cambios interiores de los predictores y la ganancia por revelar el valor completo de un gradiente cuando la amplitud no lo determina.

## 2. Una desigualdad antes de tomar el récord

Sea $\Delta_i G$ el incremento al insertar a tiempo cero una marca en $i$, conservando el reloj posterior y el perfil anterior, con el salto de cero **incluido** en la corriente descontada. Definamos para $m\ge0$
$$
                 B_m(a)=\sum_{i=-m}^0\|\Delta_i G\|_2^2 .
$$
Se tiene
$$
 \boxed{\displaystyle
    \sigma_a^2-2aJ_m+
       \left(\sqrt{E_m}-\sqrt{B_m(a)}\right)_+^2
         \le \left(\sqrt{L_m}+\sqrt{B_m(a)}\right)^2 .}
\tag{BalancePronostico}
$$
La prueba considera $m,a$ fijos, sin exigir estimaciones uniformes del error en la derivada. El descuento queda fijo hasta tomar el límite de una observación de duración infinitesimal.

### 2.1. Las dos observaciones al final de un intervalo

En $h>0$ usemos $\mathcal F_m(h)$ con el mismo significado que $\mathcal F_m$, trasladando el corte hasta $h$. Esta información conserva la corriente de salida entre $0$ y $h$. Por estacionariedad,
$$
 D_h:=\mathbb E[G\mid\mathcal F_m(h)]
       =\int_{(0,h]} e^{-au}(dA_0(u)-v\,du)+e^{-ah}P_m(h),
 \quad
 \|G-D_h\|_2^2=e^{-2ah}\|G-P_m\|_2^2 .
$$
Aquí $P_m(h)$ es la misma función de los argumentos trasladados. Aunque estas observaciones para distintos $h$ no son anidadas, podemos dar la información mayor $\mathcal A_h$ formada por

* $\mathcal F_m$,
* los relojes de $-m,\ldots,0$ en $(0,h]$,
* las amplitudes de las marcas de la fila $-m$ en ese intervalo.

En efecto la actualización de los gradientes y la observación de la corriente de la fila cero se reconstruyen con estos datos. Sea $D_h^*=\mathbb E[G\mid\mathcal A_h]$. Por ortogonalidad,
$$
 (1-e^{-2ah})\|G-P_m\|_2^2+
                 \|D_h^*-D_h\|_2^2=\|D_h^*-P_m\|_2^2 .
\tag{ObservacionesEntrada}
$$
La derivada a derecha del primer sumando en cero es $\sigma_a^2-2aJ_m$.

### 2.2. Legalidad del cambio de los argumentos

Para $m\ge1$ e $-m\le i<0$ la ley del dato de $\mathcal F_m$ con la actualización $\Phi_i$ es absolutamente continua respecto de la ordinaria. En efecto sustituyamos la marca a tiempo cero por una en tiempo uniforme independiente en $(-b,0)$ de la fila $i$. La ley de los relojes así obtenidos tiene densidad $N_i(-b,0]/b$ por Mecke. La ley de los datos es entonces absolutamente continua. Si no hubo marcas ordinarias en $[-m-1,0]$ durante ese lapso el cambio en el dato es exactamente $\Phi_i$ al final. En particular no cambia la historia de salida ya que $i<0$. Para $m$ fijo la probabilidad de excepción tiende a cero con $b$, lo que da convergencia en variación total y la continuidad absoluta afirmada.

Usaremos también continuidad en probabilidad de la evaluación de $P_m$ al prolongar la historia de salida constantemente por una duración $h$ y trasladar el origen, dejando fijos los gradientes. Para un dato ordinario basta aproximar $P_m$ en segunda norma por funciones acotadas de los gradientes y de una cantidad finita de incrementos observados en instantes deterministas. Las segundas evaluaciones de la aproximación tienen el mismo control en el proceso trasladado, por estacionariedad. La probabilidad de fallo de la continuidad para las aproximantes tiende a cero por actividad local finita y ausencia de marcas en tiempos deterministas. La prolongación descrita coincide con el proceso trasladado salvo probabilidad $O_m(h)$, excluyendo todas las marcas de $[-m,0]$ en $(0,h]$. Así se obtiene la continuidad en probabilidad, y por continuidad absoluta vale también para el dato modificado por $\Phi_i$. El dato prolongado para cada $h$ se puede evaluar con la misma versión de $P_m$, pues en la ley ordinaria su distribución se obtiene condicionando en ese silencio independiente del dato, y la prolongación preserva la continuidad absoluta de la ley modificada.

### 2.3. Un solo salto en los relojes observados

En el evento de una sola marca en $[-m,0]$ y que ésta sea en $i$, la probabilidad es $he^{-(m+1)h}$ y su posición es uniforme en $(0,h]$. Bajo esa ley el estado y el pasado a tiempo cero son ordinarios. Para $i>-m$ ponemos $\mathcal V_i=\mathcal F_m$ y para $i=-m$ usamos $\mathcal V_i=\mathcal K_m$. En esta realización, cuando $h\downarrow0$ se tiene
$$
          D_h^*\longrightarrow
              \mathbb E[G+\Delta_i G\mid\mathcal V_i]
                       \quad\text{en segunda norma}.
\tag{UnaEntrada}
$$
Explicitamos el acoplamiento y el límite. Desde el proceso ordinario vaciamos los relojes observados en $(0,h]$, colocamos en $i$ la marca en $hU$ con $U$ uniforme independiente y conservamos el resto. El dato de $\mathcal A_h$ se representa por el de $\mathcal F_m$, $U$ y, sólo para $i=-m$, la amplitud de la marca. Esta amplitud es $k_{-m}$ salvo probabilidad $O(h)$, excluyendo una marca de $-m-1$. El dato límite, formado por $\mathcal V_i$ y $U$, se obtiene por tanto con probabilidad de discrepancia que tiende a cero.

La variable descontada en el ambiente modificado converge en segunda norma a $G+\Delta_i G$. Fuera del mismo tipo de excepción, excluyendo las marcas ordinarias en $[-m-1,0]$ antes de vaciar el intervalo, las alturas hasta la fila cero coinciden desde $h$ con las obtenidas insertando en cero. Sólo en $i=0$ hay que mover el peso de la marca de $hU$ a cero. La integrabilidad uniforme de los cuadrados se ve comparando con el ambiente que sólo vacía el intervalo. Este último tiene ley ordinaria condicionada en un suceso de probabilidad que tiende a uno y, al agregar una marca, el cambio del descuento es a lo sumo su amplitud. En efecto, por integración por partes, el cambio es el promedio en $t\ge0$ con pesos $a e^{-at}\,dt$ de las diferencias de altura de salida, acotadas por la amplitud por contracción. Las amplitudes a tiempos independientes en el ambiente vacío tienen momentos uniformes por la misma comparación con la ley ordinaria.

Para pasar a las proyecciones basta el siguiente hecho. Si $X_h=X$ salvo probabilidad que tiende a cero, entonces $\mathbb E[V\mid X_h]\to\mathbb E[V\mid X]$ en segunda norma para cada $V$ de segunda norma finita. Por truncación sirve $V$ acotada. Tomamos $g(X)=\mathbb E[V\mid X]$ con $g$ acotada por $\|V\|_\infty$. Al probar $V-g(X_h)$ contra cualquier función de $X_h$ de módulo a lo sumo uno, cambiar $X_h$ por $X$ cuesta a lo sumo $4\|V\|_\infty\mathbb P(X_h\ne X)$ y deja esperanza cero. Así $\mathbb E[V\mid X_h]-g(X_h)$ tiende a cero en primera norma, y por acotación también en segunda. El reemplazo de $g(X_h)$ por $g(X)$ es inmediato. Aplicando esto y la contracción de las proyecciones, y retirando $U$ por independencia en la observación límite, se obtiene (UnaEntrada).

En la misma ley de una sola marca para $i<0$ tenemos $D_h\to P_m\circ\Phi_i$ en probabilidad. En efecto la historia de salida se prolonga sin marcas y el vector final de gradientes es el de la actualización salvo la posible excepción en $-m-1$. Se usa §2.2 y la expresión de $D_h$ de §2.1. Para $i=0$ no necesitamos esa convergencia y omitiremos su contribución no negativa del segundo sumando en (ObservacionesEntrada).

### 2.4. Los otros números de saltos

En el lado derecho de (ObservacionesEntrada), la contribución del suceso de al menos dos marcas es $o(h)$ por su probabilidad $O_m(h^2)$ y los momentos de orden mayor que cuatro de $G$ a $a$ fijo, que pasan por contracción a las proyecciones. En caso de silencio de todos esos relojes, $D_h^*$ sólo agrega ese dato a $\mathcal F_m$. El cambio en la proyección tiene segunda norma $O_{a,m}(h^{1-1/q})$ para cada $q>2$, como en §46.3 de [objetivo.md](objetivo.md). En efecto el silencio tiene probabilidad condicional $p=e^{-(m+1)h}$ y se sustrae la contribución del complemento usando Hölder condicional, con costo a lo sumo $2p^{-1}(1-p)^{1-1/q}\|G\|_q$. Se obtiene otra vez $o(h)$ para el cuadrado.

Ahora dividimos (ObservacionesEntrada) por $h$. Escribamos $B_i^*=\mathbb E[\Delta_i G\mid\mathcal V_i]$, con $\sum_{i=-m}^0\|B_i^*\|_2^2\le B_m(a)$. Aplicando (UnaEntrada) y la desigualdad triangular a las contribuciones de una sola marca, el lado derecho dividido por $h$ tiene límite a lo sumo
$$
               (\sqrt{L_m}+\sqrt{B_m(a)})^2 .
$$
En efecto sólo $i=-m$ cambia la proyección de $G$ respecto de $P_m$. En el lado izquierdo aplicamos semicontinuidad en el límite para los cuadrados sobre los sucesos de una sola marca en $i<0$. Para $m\ge1$ se obtiene como minorante del segundo sumando después de dividir por $h$ y tomar límite inferior
$$
     \sum_{i=1-m}^{-1}\|P_m\circ\Phi_i-P_m-B_i^*\|_2^2
            +\|P_m\circ\Phi_{-m}-P_m^k-B_{-m}^*\|_2^2 .
$$
Queda justificada también la finitud de $E_m$. Retirando los $B_i^*$ por la desigualdad triangular inversa concluimos (BalancePronostico), incluyendo $m=0$ donde se omite ese sumando.

## 3. Retirar los efectos físicos de las marcas

Usando sólo la potencia previa de [G] (Pol), para cada $\epsilon>0$ tenemos
$$
             B_m(a)\le C_{\epsilon,K}\,a(1+m)^{1+\epsilon}.
\tag{MarcasEntrada}
$$
Sea $U_i(t)$ la diferencia de altura en la fila cero al agregar una marca en $i$ a tiempo cero. Entonces $0\le U_i(t)\le k_i$. Por integración por partes, con la marca de tiempo cero incluida, y Jensen,
$$
 B_m(a)\le a\int_0^\infty e^{-at}
                        \sum_{i=-m}^0 \mathbb E U_i(t)^2\,dt.
$$
Para $q>2$ la media de cuadrados de cada una de esas variables se acota interpolando entre su primera media y su momento de orden $q$, acotado por el de $k_i$. Con $\theta=(q-2)/(q-1)$, la suma interior es a lo sumo
$$
         C_q(m+1)^{1-\theta}
                         \left(\sum_{i=-m}^0\mathbb E U_i(t)\right)^\theta .
$$
La suma de las primeras medias es a lo sumo $v$ por (FlujoInsercion) de [flujo_insercion.md](flujo_insercion.md) §1. Para $t\ge C_0(m+1)$, tomando $C_0$ grande fijo en el compacto, es $O_l(t^{-l})$ para todo $l$ fijo por (TuboInsercion) allí, pues $ct-m\ge ct/2$ y la anchura de la estimación es $\le t^{3/4}$. Para ese uso se trasladan los puntos de inserción al origen de la referencia. Basta elegir $q$ grande con $1-\theta\le\epsilon$ e integrar. En particular para $m\le R^{9/10}$ en el récord, con $\epsilon=1/20$,
$$
                       B_m(a)=O_D(R^{-11/200}).
$$

## 4. Cierre de las cotas en el récord

El dato $\mathcal F_m$ es función de la corriente $A_{-m}$ hasta tiempo cero y los relojes pasados independientes de las $m$ filas siguientes, por (Cola) de [A]. Para recuperar los gradientes se puede anclar la primera corriente en cero y calcular las alturas de las demás en ese mismo anclaje. En particular la innovación $Y_a(A_{-m})$ tiene proyección cero en $\mathcal F_m$. Así
$$
             J_m^{1/2}\le
                \|Y_a(A_0)-Y_a(A_{-m})\|_2 .
$$
Por la última parte de la prueba de (TiempoPorFila), §47.4 de [objetivo.md](objetivo.md),
$$
   \|Y_a(A_0)-Y_a(A_{-m})\|_2
         \le (1/\sqrt c+o(1))\sqrt m\,\sigma_a .
$$
En efecto al trasladar esa prueba a las filas $-m,\ldots,0$ la corrección $a\sum V_i$ tiene norma $\le C_D m\sigma_a R^{-1/2+1/25}=o(\sqrt m\,\sigma_a)$ en el rango indicado. Esto da la primera cota de (InnovacionEntrada).

Entonces $2a J_m=o(\sigma_a^2)$ en ese rango. Por (MarcasEntrada) y $\sigma_a^2\to\infty$, tenemos $B_m(a)=o(\sigma_a^2)$. En (BalancePronostico) se puede reemplazar el último sumando del lado izquierdo por $(1-o(1))E_m-o(\sigma_a^2)$ como minorante y el lado derecho por $(1+o(1))L_m+o(\sigma_a^2)$ como mayorante, aplicando Young con parámetro $R^{-1/100}$. Se obtiene la segunda cota de (InnovacionEntrada). Sumando y usando la descomposición ortogonal de $J_l$ indicada en §1 queda (CostoRestoEntrada).

**Límite de lo probado.** La desigualdad no contradice todavía el coeficiente $1/c$ de (TiempoPorFila), ya que $c<1$. En particular una predicción que dependa de los $m$ gradientes sólo por su suma no pagaría los términos de $E_m$ correspondientes a cambios interiores. El costo restante en la frontera de entrada compara la predicción tras agregar masa con la calculada después de observar la amplitud que se agregaría. La desigualdad conserva ese término, incluso cuando no hay ninguna marca interior.



## 5. La energía de todas las inserciones

Sea $2<p_0\le3$ una potencia de presión disponible y $\xi=(p_0+1)/(2p_0)$. Se puede reemplazar (MarcasEntrada) por
$$
 \boxed{\displaystyle
    \sum_{i\le0}\|\Delta_i G\|_2^2\le C_K a^{1-\xi}.}
\tag{TodasMarcasEntrada}
$$
Esta vez agrupamos tiempos cercanos en la integral de las alturas, usando el ancho de la característica y la integrabilidad de las amplitudes sobre los candidatos a óptimos.

Para cada $q\ge1$ fijo se tiene
$$
           \sum_{i\le0}\mathbb E U_i(t)^q\le C_{q,K}.
$$
En efecto basta dar los relojes de $(0,t]$, fijando la máscara de las filas con acceso al destino $(0,t)$ y sus premios. El perfil inicial es independiente de esos relojes. Se aplica (InsertarPremio) de [premio_espacial.md](premio_espacial.md) §5 con lista vacía y esa máscara, y se integra. Para $k\ge1$ tenemos además a todo orden $b$ fijo
$$
   \sum_{|i+ct|>k(1+t)^\xi}\mathbb E U_i(t)^2
                      \le C_{b,K} k^{-b}.
$$
La versión para la primera potencia de $U_i$ es (TuboInsercion) si $t\ge1$. Para $t<1$ se usa el cono con cola de Poisson sobre la distancia del antepasado posible más lejano y la cota del momento dado el cono. Para la segunda potencia interpolamos por Cauchy–Schwarz en el producto de sitio y probabilidad entre los momentos primero y tercero aumentando a $2b$ el orden de la primera estimación.

Si $s\le t$, en cada $i$ al menos una de las distancias $|i+cs|$ y $|i+ct|$ es $\ge c(t-s)/2$. Separando las dos regiones y aplicando otra vez Cauchy–Schwarz,
$$
        \sum_{i\le0}\mathbb E[U_i(s)U_i(t)]
             \le C_{b,K}\left(1+\frac{t-s}{(1+t)^\xi}\right)^{-b} .
$$
Se elevó el orden en el control de los cuadrados y se usa la cota sin restricción cuando $(t-s)/(1+t)^\xi$ es acotado. Por tanto para $b>1$, por Tonelli y la representación integral de §3,
$$
     \sum_{i\le0}\|\Delta_i G\|_2^2
          \le C_K a^2\int_0^\infty e^{-at}(1+t)^\xi\,dt
          \le C'_K a^{1-\xi},
$$
como se quería probar.

## 6. Ganancia de observar un bloque de largo comparable al descuento

**Resultado en el récord.** Ponemos $\lambda=e^{-a/c}$ y mantenemos la notación de §1. Entonces para todos los anchos $m\ge0$ se cumple
$$
 \boxed{\displaystyle
      \left|\|G-P_m\|_2^2-\lambda^{2m}\|Y_a\|_2^2\right|
                      \le C_D H B_R .}
\tag{CurvaEntrada}
$$
Aquí y en lo sucesivo $B_R$ **sin** argumento de descuento es la escala bilateral $B_w$ a $w=R$ de [I] (EscBi), con $B_R/H\le R^{-1/9}$ por (PromedioGradiente) de [objetivo.md](objetivo.md) §47. Se puede observar sólo la historia de la salida y los gradientes a tiempo cero, sin los pasados de las filas intermedias. El costo se compara con el de revelar estos últimos pasados. Para anchos pequeños el error de (CurvaEntrada) puede superar la ganancia en el pronóstico.

### 6.1. Recuperar el pronóstico de la entrada

Escribamos $F_i=H_a(A_i)$ y tomemos por ahora $R^{7/10}\le m\le R^{11/10}$, $u=m/c$. Tenemos $H^{1/1000}\le u\le t$ para índices grandes, pues $t\ge R^{4/3}$. Entonces
$$
       \|F_{-m}-\mathbb E[F_{-m}\mid\mathcal F_m]\|_2^2
               \le C_D\left(H B_u + H B_R\right).
\tag{RecuperarEntrada}
$$
Para verlo se toman dos copias independientes del sistema hasta tiempo cero condicionalmente en $\mathcal F_m$. Después se da a ambas el mismo futuro de relojes independientes, de modo que cada marginal conserva su ley. Usamos (TransportePronostico) de [objetivo.md](objetivo.md) §48 trasladando las filas en $-m$. En cada versión, el error cuadrático de aproximar $F_{-m}$ por el pronóstico $H_a(T_u A_0)$ está acotado por $C_D H B_u$.

Fijamos $w=R^{1/200}R_u$ y $u'=u-w$, positivo en el rango elegido por $R_u\le u^{3/4}$. En todo ese rango
$$
   \frac{w/R}{B_R/H}
       = R^{1/200}\frac{R_u}{R_R}
                          \frac{R_R/R}{B_R/H}
       \le C R^{1/200+3/40}(R/t)^{1/4}\le C ,
$$
pues $R_u/R_R\le C R^{3/40}$ por $u/R\le C R^{1/10}$, $B_R/H\ge (R/t)^{1/2}$ y $R/t\le R^{-1/3}$. Por tanto $w=o(R)$. En las dos versiones toda la historia de incrementos de la fila cero hasta $u'$ es idéntica salvo probabilidad $O_{q,D}(R^{-q})$ para cada $q$ fijo. En efecto hasta cero la historia es común por $\mathcal F_m$. A partir de cero las alturas en $[-m,0]$ son las mismas al anclar ambas versiones en la fila cero al inicio. Un óptimo hacia $(0,u')$ parte en ese intervalo salvo el error indicado, pues el centro inicial está en $-m+cw$ y $w/R_{u'}\ge R^{1/200}$ por monotonía. Se aumenta el orden en [I] (TubBi). En ese suceso existe también un óptimo que parte en $[-m,0]$ hacia cada $(0,z)$ con $0\le z\le u'$. Se puede tomar la trayectoria elegida con desempate por el menor antepasado. Su posición inicial no aumenta con el tiempo de llegada, por composición de las elecciones al volver al tiempo anterior y orden espacial. Se procede en ambas versiones y bastan tiempos racionales y los extremos, usando continuidad a derecha. Así los valores coinciden pues siguen admitiendo el máximo restringido al intervalo común.

Por los momentos de orden cuatro de §48.2 de la referencia, las dos evaluaciones de $H_a(T_{u'} A_0)$ difieren en segunda norma a lo sumo $C_{q,D}H R^{-q}$. Nos falta comparar en una misma versión los dos tiempos $u',u$. Mostramos
$$
       \|H_a(T_u A_0)-H_a(T_{u'} A_0)\|_2
                            \le C_D H\sqrt{w/R}.
\tag{RetrocederEntrada}
$$
Por estacionariedad pasamos a los tiempos $0,w$. De la identidad de §46.3 de la referencia, la segunda norma del cambio de la proyección de $G$ al observar la fila cero desde el corte inicial hasta $w$ es a lo sumo $\sqrt w\,\sigma_a$. Dicha proyección a tiempo $w$ es
$$
         \int_{(0,w]} e^{-as}(dA_0(s)-v\,ds)+e^{-aw}H_a(T_w A_0).
$$
Retirar el descuento del último término cuesta a lo sumo $C_D H w/R$ en segunda norma.

Para la integral inicial tomamos $x$ con $R_x=2w$. Se tiene $w\le x\le t$ y, por (EscBi), $B_x/H\le(x/t)^{1/3}$, luego $B_x/H\le\sqrt{R_x/R}$. En cada duración $z\le w$ se estima la corriente centrada mediante el viaje característico a desplazamiento $\lfloor cz\rfloor$ y la suma espacial centrada correspondiente. La primera parte cuesta a lo sumo $C B_x$ en segunda norma por (CarBi) y la segunda lo mismo por (EspBi) a $x$. Para la primera en $z<H^{1/1000}$ basta el costo local de $O(1+z)\le C B_x$. Integrando por partes, el costo de toda la integral es a lo sumo $C B_x$. Esto prueba (RetrocederEntrada).

Juntando las comparaciones resulta que el cuadrado de la segunda norma de la diferencia entre los dos valores de $F_{-m}$ tiene cota del orden indicado en (RecuperarEntrada). Por independencia condicional de esos dos valores es el doble del error cuadrático de su proyección en $\mathcal F_m$. Los relojes futuros sólo se dieron para comparar y no se revelaron en el predictor.

### 6.2. La proyección de la suma espacial

Usamos (DescuentoEspacial) de [entropia_tandem.md](entropia_tandem.md) §11.2 con
$$
 S_i=\sum_{j\ge0}\lambda^j(\eta_{i-j}(0)-r),\qquad
 F'_i=\mathbb E[S_i\mid\mathcal T_i],\qquad
 \mathcal T_i=\sigma(C_j:j\ge i).
$$
Allí se muestra por integración de (CarBi) y proyección que
$$
     \|G_a(A_i)-S_i\|_2+\|F_i-F'_i\|_2\le C_D B_R .
$$
Se verifica $\mathcal F_m\subset\mathcal T_{-m}$. En efecto, dadas las historias consecutivas se reconstruyen los gradientes con (Cola) y se lee el reloj de cada fila de salida por los saltos estrictamente positivos.

Como $S_0-\lambda^m S_{-m}$ sólo usa los gradientes revelados, se tiene la descomposición ortogonal exacta
$$
 \begin{aligned}
  \|S_0-\mathbb E[S_0\mid\mathcal F_m]\|_2^2
    =\lambda^{2m}\Big(
       \|S_{-m}-F'_{-m}\|_2^2+
       \|F'_{-m}-\mathbb E[F'_{-m}\mid\mathcal F_m]\|_2^2\Big).
 \end{aligned}
\tag{DosProyeccionesEntrada}
$$
El error de sustituir $S_0$ por $G$ en el lado izquierdo es $O_D(H B_R)$ por contracción en la diferencia y $\|G\|_2\le C_D H$. También $\|S_{-m}-F'_{-m}\|_2^2=\|Y_a\|_2^2+O_D(H B_R)$.

En $R^{7/10}\le m\le R^{11/10}$ el último sumando de (DosProyeccionesEntrada) se acota por (RecuperarEntrada) más $O_D(B_R^2)$, con un factor constante. Tras multiplicar por $\lambda^{2m}$ resulta un costo $O_D(H B_R)$, pues $B_u/B_R\le C(1+m/R)^{1/2}$ y $\lambda^{2m}\le e^{-c_D m/R}$.

Para $m>R^{11/10}$ basta la cota $C_D H^2$ dentro del paréntesis de (DosProyeccionesEntrada) y el factor exponencial. Para $m<R^{7/10}$, el primer control de (InnovacionEntrada) da $J_m\le C_D H^2 R^{-3/10}$. Además $1-\lambda^{2m}\le C_D R^{-3/10}$. Como $B_R/H\ge (R/t)^{1/2}=\sqrt{H/R}\ge R^{-1/4}$, esto basta para (CurvaEntrada) también en ese rango.

### 6.3. Una comparación de las innovaciones

Sea $D'_i$ la diferencia entre proyectar $S_i$ en $\mathcal T_{i-1}$ y en $\mathcal T_i$. Para $m\ge0$,
$$
 \boxed{\displaystyle
     \left\|P_m-P_0-\sum_{j=0}^{m-1}\lambda^jD'_{-j}\right\|_2^2
                \le C_D H B_R.}
\tag{SumaEntradaEspacial}
$$
En efecto la suma coincide con la diferencia de las proyecciones de $S_0$ en $\mathcal T_{-m}$ y $\mathcal T_0$ porque $S_0-\lambda^j S_{-j}$ se conoce en $\mathcal T_{-j}$. Al sustituir $S_0$ por $G$ en ambas proyecciones se paga $O_D(B_R)$ en segunda norma. La de $G$ en $\mathcal T_0$ es $P_0$ por la generación de los pasados hacia la derecha con relojes independientes dada $C_0$. Para la proyección en $\mathcal T_{-m}$ el costo de sustituirla por $P_m$ tiene cuadrado igual a la diferencia de los errores cuadráticos residuales, por inclusión de los datos. El error usando $\mathcal T_{-m}$ vale $\lambda^{2m}\|Y_a\|_2^2+O_D(HB_R)$, pues (DosProyeccionesEntrada) para ese dato carece del último sumando. El otro error lo da (CurvaEntrada). Esto demuestra (SumaEntradaEspacial).

Para $m\ge R^{9/10}$ el costo $H B_R$ es $o((m\wedge R)\sigma_a^2)$, pues $B_R/H\le R^{-1/9}$. Aunque las historias de los sitios interiores podrían aportar información adicional sobre cada innovación por separado, a estos anchos su contribución a la suma tiene norma de orden menor que la de la suma.

## 7. Igualdad de los costos

### 7.1. Reconstrucción de los dos datos cuando se observa la marca de salida

De hecho se puede cerrar (ObservacionesEntrada) con una igualdad para las dos derivadas. Para $B_i^*$ como en §2.4, $a,m$ fijos, se cumple
$$
 \boxed{\begin{aligned}
    \sigma_a^2-2aJ_m
       &+\sum_{i=1-m}^{-1}\|P_m\circ\Phi_i-P_m-B_i^*\|_2^2
          + \|P_m\circ\Phi_{-m}-P_m^k-B_{-m}^*\|_2^2\\
       &=\sum_{i=1-m}^{0}\|B_i^*\|_2^2
           +\|P_m^k-P_m+B_{-m}^*\|_2^2 .
 \end{aligned}}
\tag{IgualdadEntrada}
$$
Si $m=0$ se omite el último sumando del miembro izquierdo junto con las sumas vacías. Por (UnaEntrada) y §2.4 el lado derecho es exactamente el límite del cociente del segundo miembro de (ObservacionesEntrada) por $h$. Basta probar una cota superior para $\|D_h^*-D_h\|_2^2/h$ coincidente con la inferior de §2.4.

Como $D_h$ es la proyección de $D_h^*$ en $\mathcal F_m(h)$, se permite ensayar cualquier estimador en ese dato. Elegimos $0<\beta<1/2$ y lo recortamos a $[-h^{-\beta},h^{-\beta}]$ en todos los casos. La historia de la fila cero hasta $h$ permite conocer su historia hasta cero y todas sus marcas con sus amplitudes en $(0,h]$. El estimador antes del recorte se define de la siguiente manera.

* Si no se observa marca de salida, se toma $P_m$ calculado con el pasado hasta cero y los gradientes **a tiempo $h$**.
* Si se observa una sola marca de salida, se reconstruye la información de $\mathcal A_h$ suponiendo que fue la única de los sitios $[-m,0]$. Se usan el pasado hasta cero y el tiempo del salto. Para $m\ge1$ se recupera el vector de gradientes anteriores añadiendo la amplitud al gradiente final en cero. Para $m=0$ se registra la amplitud de la entrada, que es la de salida y se conoce. Se usa como estimador el valor de $D_h^*$ en ese dato reconstruido.
* Si se observa más de una marca se toma cero.

Se eligen versiones medibles en los datos, extendidas por cero donde haga falta. La extensión sólo puede importar en las configuraciones en que falla la reconstrucción.

En silencio de todos los sitios el estimador antes del recorte es $P_m$, con error frente a $D_h^*$ de segunda media $o(h)$ por §2.4. El recorte cuesta $o(h)$ en segunda media eligiendo un momento $q$ con $\beta(q-2)>1$. En caso de una sola marca que es de salida, se recupera exactamente $D_h^*$ antes del recorte. El recorte cuesta otra vez $o(h)$ por los momentos incondicionales de $D_h^*$, acotados por los de $G$. En caso de dos o más marcas en total el costo del estimador recortado es $O_m(h^{2-2\beta})=o(h)$, y el de $D_h^*$ es $o(h)$ por Hölder.

En el caso de una sola marca en $i<0$ el estimador recortado tiende a $P_m\circ\Phi_i$ en segunda norma en la realización de §2.3. En efecto antes del recorte coincide con esa variable salvo el error en $-m-1$ de probabilidad $O(h)$, donde la segunda media del estimador recortado tiende a cero. Ya sabemos que $P_m\circ\Phi_i$ tiene segundo momento finito por §2.4, y es la misma variable en todo el acoplamiento del límite. Su recorte y la omisión del evento excepcional tienen costos que tienden a cero. Aplicando (UnaEntrada) se recupera el costo de cada sumando del lado izquierdo de (IgualdadEntrada) aparte del primero. Esto prueba la igualdad sin pedir diferenciabilidad bajo traslaciones del predictor en una ley modificada.

### 7.2. La contribución total en todo el rango del descuento

Para $l\ge1$ ponemos $N_l=\sum_{m=0}^{l-1}\lambda^{2m}$. En la sucesión de fallo, para cada $C_*>0$ fijo, tenemos uniformemente en $R^{9/10}\le l\le C_*R$
$$
  \boxed{\begin{aligned}
     J_l&=(1/c+o(1))N_l\sigma_a^2,\\
     \sum_{m=0}^{l-1}
        \left(E_m+\|P_{m+1}-P_m^k\|_2^2\right)
               &=(1/c-1+o(1))N_l\sigma_a^2 .
  \end{aligned}}
\tag{RepartoEntrada}
$$

Para la primera fórmula se usa directamente (CurvaEntrada) restando la varianza residual de $\|Y_a\|_2^2$, y $(1-\lambda^2)/(2a)=1/c+o(1)$. El error $H B_R$ es $o(N_l\sigma_a^2)$ porque $N_l\asymp_{C_*,D} l$ y $B_R/H\le R^{-1/9}$. Para la segunda escribimos $D_m^{\rm res}=\sigma_a^2-2aJ_m=2a\|G-P_m\|_2^2$. Otra aplicación de (CurvaEntrada) da
$$
       \sum_{m=0}^{l-1} D_m^{\rm res}
         = N_l \sigma_a^2+O_D(al H B_R)
         = (1+o(1)) N_l \sigma_a^2.
$$
Por (TodasMarcasEntrada), en la suma en $m$ de (IgualdadEntrada), retirar los $B_i^*$ cambia cada raíz de suma de cuadrados a lo sumo en $C_K\sqrt{l a^{1-\xi}}=o(\sqrt{N_l}\,\sigma_a)$. En el primer miembro se incluye $D_m^{\rm res}\ge0$ sin variar, en el segundo la suma sin los $B_i^*$ es $\sum L_m\le J_l$. Por tanto
$$
        \sum_{m=0}^{l-1}(D_m^{\rm res}+E_m)
                  =\sum_{m=0}^{l-1} L_m + o(N_l\sigma_a^2).
$$
Agregando el costo de revelar el gradiente completo después de $k_{-m}$ se recupera $J_l$ y se concluye.

En particular (InnovacionEntrada) y (CostoRestoEntrada) valen con cualquier tope $o(R)$ en vez de $R^{9/10}$. En la parte nueva basta observar que $N_l/l=1+o(1)$, que el primer control de (RepartoEntrada) da $2aJ_m=o(\sigma_a^2)$ y que (TodasMarcasEntrada) permite repetir el paso desde (BalancePronostico). Más precisamente para todo $0\le m\le C_*R$,
$$
         L_m=(1+o(1))\big(\lambda^{2m}\sigma_a^2+E_m\big).
\tag{CadaEntrada}
$$
En efecto $D_m^{\rm res}=\lambda^{2m}\sigma_a^2+O_D(aH B_R)$ y por (IgualdadEntrada) las raíces de $L_m$ y $D_m^{\rm res}+E_m$ difieren en valor absoluto a lo sumo $2\sqrt{B_m(a)}$. En el rango indicado $\lambda^{2m}$ está separada de cero.



## 8. Cambiar la fila de salida manteniendo fija la entrada

Usamos las notaciones de [compresion_innovaciones.md](compresion_innovaciones.md) §8 (CostoTraslado) y el mismo récord que en §6. Escribimos $\tau_j$ para el traslado en las filas que lleva un observable de cero a $j$. El $\lambda=e^{-a/c}$ de este apartado es el descuento espacial, no la fase de Fourier de la referencia.

### 8.1. Proyectar desde distintas filas de salida

Fijamos $S_i$ de §6 y desplazamos el bloque de predicción, dejando fijo su sitio de entrada. Para $m\ge0$ ponemos
$$
   \mathcal L_m=\sigma(\eta_j(0):1\le j\le m)\vee\mathcal T_m,\qquad
   V_m=\mathbb E[S_0\mid\mathcal L_m].
$$
Estos datos son decrecientes al crecer $m$. En efecto $\mathcal T_m$ determina $\eta_{m+1}(0)$ y contiene $\mathcal T_{m+1}$. La predicción $V_m$ coincide con la que usa sólo los $m$ gradientes y $C_m$. Los demás pasados se generan dados los incrementos en $C_m$ mediante relojes independientes de las filas hasta $m$. Sea $d_m=\|V_0-V_m\|_2^2$. Por ortogonalidad
$$
    \sum_{j<m}\|V_{j+1}-V_j\|_2^2=d_m.
$$

En particular $d_{2\lceil R\rceil+2}\le C_D H B_R$ por (RecuperarEntrada) aplicada a $m=2\lceil R\rceil+2$ y trasladada, con (DescuentoEspacial). Para este ancho se puede tomar $w=R^{1/200}R_u$ como en §6.1.

Trabajamos con las funciones de §8.2 de la nota citada,
$$
    F_m=\tau_m(P_{m+1}-P_m).
$$
Si $\widetilde F_m$ se obtiene sustituyendo $G$ por $S_0$ antes de proyectar y trasladar, entonces
$$
 \begin{aligned}
      \sum_{m\ge0}\|F_m-\widetilde F_m\|_2^2
                   &\le\|G-S_0\|_2^2\le C_D B_R^2,\\
      \widetilde F_m&=\lambda^m\big(\eta_0(0)-r
                           +\lambda\tau_{-1}V_{m+1}-V_m\big).
 \end{aligned}
\tag{CambiarSalida}
$$
Para la primera línea se usan proyecciones anidadas **antes** del traslado, que preserva cada norma por separado. Para la segunda se observa que tras trasladar la prueba en $m$ es $S_m$. Los primeros $m$ sumandos ya se conocen con ambas observaciones, y en la cola queda $\lambda^m S_0$. La observación más amplia agrega $\eta_0(0)$, quedando por proyectar el término $\lambda S_{-1}$ en el bloque de $m+1$ gradientes e historia en $m$.

Por (CambiarSalida), la cota para $d_{2\lceil R\rceil+2}$ y $1-\lambda\le C_D/R$ se tiene para todo entero $1\le h\le R$
$$
  \boxed{\displaystyle
       \sum_{m=0}^{2\lceil R\rceil+1-h}
                \|F_{m+h}-F_m\|_2^2
         \le C_D\big(B_R^2+hH B_R+(h/R)^2 H^2\big) .}
\tag{DesplazarSalida}
$$
En efecto al variar el factor geométrico se paga $O_D((h/R)^2 H^2)$ pues las diferencias sin trasladar de $\widetilde F_m$ son ortogonales y $\|S_0\|_2\le C_D H$. Los otros dos cambios se suman usando
$$
   \sum_{m=0}^{2\lceil R\rceil+2-h}\|V_{m+h}-V_m\|_2^2
          \le h\,d_{2\lceil R\rceil+2},
$$
pues cada incremento elemental aparece en a lo sumo $h$ de esas sumas de cuadrados. Esta estimación compara las innovaciones de **anchos distintos en la misma fila**. En particular para $h=o(R^{1/9})$ el mayorante de (DesplazarSalida) es $o(H^2)$.

### 8.2. Una marca manteniendo las historias distantes

Damos la extensión de (PalabraTerminal) de [borde_condicional.md](borde_condicional.md) §5 para una marca y con historias remotas. Sea $\mu_L$ la ley de $(\eta(0), (C_j)_{j\ge L})$. Si en la actualización de $\Phi_i$ se conservan esas historias, entonces para $q>1$ fijo
$$
   \left\|\frac{d(\Phi_i)_*\mu_L}{d\mu_L}\right\|_q\le C_q
                   \qquad\big(i+\lceil4q\rceil<L\big).
\tag{HistoriaRemota}
$$
La constante no usa (CU) ni la distancia del sitio a la frontera una vez que se cumple la restricción indicada.

Para una palabra cronológica finita $w$ de sitios menores que $L$ sea $\nu_w(s)$ la ley del mismo dato al agregar la palabra en tiempo $-s$, usando la evolución verdadera hasta cero. Como todas las letras se sitúan a la izquierda de $L$, en la época de inserción no hay un salto añadido en las historias observadas. Si $w$ y sus vecinos inmediatos están a la izquierda de $L$, se tiene
$$
   \nu_w(h)-\nu_w(0)=
      \int_0^h\sum_{i':\operatorname{dist}(i',w)\le1}
            \big(\nu_{w i'}(s)-\nu_{i' w}(s)\big)\,ds .
\tag{MoverPalabra}
$$
Para comprobarlo se desliza la palabra desde cero hacia atrás en los relojes ordinarios fijos. La única variación posible se da al pasar una marca de una letra o de una fila vecina. Entre ellas conmutan todas las actualizaciones atravesadas con la palabra. El orden relativo con una marca en fila observada tampoco cambia su amplitud en este paso, porque esa fila está separada de la palabra en al menos dos. Al pasar una de las épocas que importan, el cambio pone la palabra inmediatamente antes de esa marca en vez de después. Se suma y se aplica Mecke en esos relojes para obtener (MoverPalabra). El argumento se hace sobre pruebas de una cantidad finita de coordenadas y épocas, con el cono finito para cada una, y luego sobre las medidas que determinan.

Empezando en una sola letra $i$, iteramos $k=\lceil4q\rceil$ veces. El supuesto de distancia asegura que en la última aplicación siguen quedando a la izquierda de $L$ todas las letras y vecinos que se deben intercalar. Obtenemos un polinomio en $h$ de grado a lo sumo $k-1$, con término constante $\nu_i(0)$, que aproxima $\nu_i(h)$ con error en variación total $\le C_k h^k$. En efecto sólo hay un número acotado de palabras en cada paso y el volumen de integración iterado es $h^k/k!$.

Elegimos un polinomio $b$ de grado menor que $k$ en $[0,1]$ con $\int_0^1 b(x)x^j\,dx=\mathbf1_{\{j=0\}}$ para $0\le j<k$, posible por la positividad definida de la matriz de Gram. Promediando $\nu_i(hx)$ con ese peso aproximamos $\nu_i(0)$ con el mismo orden de error. Por Mecke la medida promedio tiene densidad $D_h$ respecto de $\mu_L$ dada por proyectar en el dato observado
$$
                h^{-1}\int_{(-h,0)} b(-s/h)\,dN_i(s).
$$
Su norma $2q$ es $\le C_q/h$ para $0<h\le1$ por el momento del conteo en una unidad. Así $\|D_h-D_{h/2}\|_1\le C_q h^k$ y por interpolación con parámetro $\theta=1/(2q-1)$,
$$
     \|D_h-D_{h/2}\|_q
             \le C_q h^{k\theta-(1-\theta)} .
$$
El exponente es positivo. Al sumar en $h$ diádico y usar la convergencia de medidas se obtiene (HistoriaRemota), pues $\nu_i(0)=(\Phi_i)_*\mu_L$.



## 9. Una prueba sin historias, dada por la innovación espacial ordinaria

**Condición necesaria de fallo.** En el mismo récord, se puede usar en (CostoTraslado) una función real de los gradientes **a tiempo fijo**, con fase igual a uno. Se especifica la función y se permite cualquier largo $d=o(R)$ en el costo. En particular la función antes de normalizar debe tener norma divergente. No se supone ninguna propiedad de regularidad de una proyección en los gradientes.

Conservamos $S_i$ y $\lambda=e^{-a/c}$ de §6. Usamos la lectura espacial en el sentido creciente de los sitios observados hacia el pasado de las filas. Precisamente, sea $\Pi_j$ la proyección en $\eta_{j:\infty}(0)$ y sean
$$
 \begin{aligned}
    W&=S_0=\sum_{j\ge0}\lambda^j X_{-j},&
    X_i&=\eta_i(0)-r,&
    B&=\sum_{j\ge0}\lambda^j (k_{-1-j}-v),\\
    P&=\Pi_1 W,&
    Y&=W-P,&
    M&=(\Pi_0-\Pi_1)W.
 \end{aligned}
$$
La letra $P$ es ahora sólo este predictor. Para cada $i$ sea $\partial_i$ la diferencia al actualizar el par de gradientes por $\Phi_i$. Probaremos que
$$
 \boxed{\begin{aligned}
   \|M\|_2^2&=(1-\lambda^2)\|Y\|_2^2\asymp_D H^2/R
                                   \longrightarrow\infty,\\
   \|M-\partial_0\tau_1 M\|_2^2
        +\sum_{\ell=1}^d
           \left\|\partial_\ell\sum_{j=1}^{\ell+1}\tau_j M\right\|_2^2
                   &\le (1-c+o(1))\,\|M\|_2^2 .
 \end{aligned}}
\tag{TrasladoEstatico}
$$

### 9.1. Una identidad de energía en el semieje

Por traslación y la descomposición $W=X_0+\lambda S_{-1}$ se tiene
$$
         M=X_0+\lambda\tau_{-1}P-P,\qquad
         Y=M+\lambda\tau_{-1}Y.
$$
La segunda descomposición es ortogonal porque $\tau_{-1}Y$ se anula al proyectar en los gradientes desde cero. Además $\|W\|_q\le C_{q,D} H$ a cada orden fijo $q\ge2$ por (EspBi) a escala $t$, partición en intervalos de largo $\lfloor R\rfloor$ y Abel. Como $\mathcal T_0$ contiene los gradientes desde uno, el error cuadrático de predecir $W$ a partir de éstos es al menos el error de predecirlo con $\mathcal T_0$. Por (DescuentoEspacial) de [entropia_tandem.md](entropia_tandem.md) §11 y [objetivo.md](objetivo.md) §47.1 la raíz del último error es $\|Y_a\|_2+O_D(B_R)\asymp_D H$. Queda demostrada la primera línea de (TrasladoEstatico).

Afirmamos que con la ley de una sola pendiente y $0<\lambda<1$ se tiene la desigualdad
$$
 \begin{aligned}
  \|M-k_0-\partial_0P\|_2^2
     +\sum_{i\ge1}\|\partial_i P\|_2^2
     +\frac{1-\lambda}{1+\lambda}\mathbb E k_0^2
       &\le \|M\|_2^2-2(1-\lambda)\langle Y,B\rangle .
 \end{aligned}
\tag{EnergiaEstatica}
$$
La demostramos primero con $P$ reemplazado por $P^{(n)}$, la proyección en $\eta_{1:n}(0)$, $Y^{(n)}=W-P^{(n)}$, y $M^{(n)}$ la proyección de $Y^{(n)}$ en $\eta_{0:n}(0)$. En este caso vale igualdad.

En efecto $\mathcal L W=(1-\lambda) B-(k_0-v)$ para el generador físico. Las marcas de $i<0$ dan $\partial_i W=(1-\lambda)\lambda^{-i-1} k_i$ y la de cero da $-k_0$. Las demás no cambian la suma. Por estacionariedad,
$$
 \begin{aligned}
   \sum_{i\in\mathbb Z}\|\partial_i Y^{(n)}\|_2^2
   &=-2\langle Y^{(n)},\mathcal L Y^{(n)}\rangle\\
   &=2\langle M^{(n)}, k_0+\partial_0P^{(n)}\rangle
                        -2(1-\lambda)\langle Y^{(n)},B\rangle .
 \end{aligned}
$$
En la segunda igualdad, para $i\ge1$ los cambios de $P^{(n)}$ se conocen dados los gradientes desde uno hasta $n$ y por tanto son ortogonales a $Y^{(n)}$. Para $i=0$ se necesita agregar el gradiente en cero, que determina $k_0$. La primera igualdad se verifica para truncaciones de la serie de $W$ por compensación en la fórmula del cuadrado y se pasa al límite en segunda norma en las series de funciones y derivas. Los cuadrados de las diferencias convergen en la suma pues los coeficientes de las marcas de la cola y del extremo artificial tienden a cero en norma de sucesiones de cuadrado sumable. Para las funciones locales no acotadas sirve la aproximación por recorte con (PalabraTerminal) de [borde_condicional.md](borde_condicional.md) §5 y los momentos de todo orden a $\lambda$ fijo.

El cambio de $Y^{(n)}$ en la marca de cero es $-k_0-\partial_0P^{(n)}$. Los sitios negativos pagan en suma $(1-\lambda)\mathbb E k_0^2/(1+\lambda)$. Completando el cuadrado se obtiene la igualdad afirmada. Por convergencia de martingalas las tres variables $P^{(n)},Y^{(n)},M^{(n)}$ convergen en toda norma finita a $P,Y,M$. Las diferencias a sitio fijo convergen en segunda norma por (PalabraTerminal). Usamos Fatou en la suma y resulta (EnergiaEstatica).

### 9.2. La actividad en la componente no prevista

En el récord probaremos
$$
              \big|\langle Y,B-cW\rangle\big|=o(H^2).
\tag{ActividadEstatica}
$$
Usamos una duración intermedia $w=R^{17/20}$. Necesitamos que el tiempo sea largo para identificar el factor $c$ y corto para que el predictor no cambie demasiado. Damos las cotas respectivas con sus pérdidas.

Primero
$$
       \|B\|_2\le C_D H R^{1/30}.
\tag{ActividadBruta}
$$
En efecto por (SepararBiTiempo) de [entropia_tandem.md](entropia_tandem.md) §7.2 a tiempos iguales, la covarianza a distancia $j\ge H^{1/10}$ tiene módulo $\le C(H/R)^2(1+R/j)$. Para $j$ menor basta la segunda norma local. Al sumar las parejas con los pesos de $B$ cada desfase cuesta un factor a lo sumo $C_D R\lambda^j$, dando el mayorante de varianza
$$
       C_D\big(R H^{1/10}+H^2\log(2+R)\big)
                      \le C'_D H^2 R^{1/15}.
$$
Se usaron $R\le H^2$ en la sucesión avanzada y $H\le R^{2/3}$.

Denotamos por $W(s),B(s)$ las pruebas a tiempo $s$ de los gradientes. Se tiene
$$
 \left\|\frac1w\int_0^w(B(s)-c W(s))\,ds\right\|_2
     \le C_D\big(1+\sqrt{R/w}+R B_w/w\big)=o(H).
\tag{PrimitivaEstatica}
$$
Aquí $B_w$ vuelve a ser la escala de [I], no la prueba $B(w)$. Para justificar la estimación, se puede sustituir $B(s)$ por la suma con los pesos $b_i=\mathbf1_{\{i\le0\}}\lambda^{-i}$ sobre las actividades en $i$ en vez de $i-1$. La diferencia cuesta $O(1)$ por la variación total de los pesos y los momentos locales.

Pongamos $l(s)=\lfloor cs\rfloor$ y $Z_i(s)=h_i(s)-h_{i-l(s)}(0)+r l(s)-sv(r)$. Por (CarBi) y la cota local de $O(1+s)$ antes de $H^{1/1000}$ se tiene $\|Z_i(s)\|_2\le C B_w$ para $s\le w$. La integral de la suma de actividades centradas con pesos $b_i$ difiere de
$$
                 \sum_i b_i\sum_{j=0}^{l(w)-1} X_{i-j}
$$
en segunda norma a lo sumo $C_D(\sqrt{w R}+R B_w)$. En efecto se compensan las marcas en las alturas con costo $C\sqrt{w\sum b_i^2}$ por ortogonalidad y se usa $Z_i(w)$ con $\sum b_i\le C_D R$. Por otra parte,
$$
      W(s)=\sum_i b_i X_{i-l(s)}
                   +\sum_i (b_{i+1}-b_i) Z_i(s).
$$
Al integrar el primer término multiplicado por $c$ se recupera la misma suma doble salvo la última fracción, que cuesta $O_D(R)$ por momentos locales. El segundo término cuesta $O(w B_w)$. Estas cuentas se justifican truncando los pesos y pasando al límite con las mismas cotas. Se divide por $w$ y se usa
$$
    \frac{R B_w}{w H}
        \le (R/w)^{2/3}\frac{B_R}{H}
        \le R^{1/10-1/9}.
$$
Esto demuestra (PrimitivaEstatica).

Por último denotemos por $Y(s),P(s)$ los mismos residual y predictor a tiempo $s$. Afirmamos
$$
             \sup_{0\le s\le w}\|Y(s)-Y\|_2
                    \le C_D H (w/R)^{1/4}.
\tag{MoverEstatica}
$$
La representación de $W(s)$ recién dada permite estimar
$$
          \|W(s)-W\|_2\le C_D H\sqrt{w/R}.
$$
En efecto la parte transportada se obtiene de $W$ restando los primeros $l(s)$ sumandos y multiplicando por $\lambda^{-l(s)}=1+O_D(w/R)$. Para la suma quitada se usa Abel con (EspBi) a escala $x$ tal que $R_x=2w$, de costo $O(B_x)\le C H\sqrt{w/R}$ como en §6.1. El costo $O(B_w)$ del resto queda absorbido.

Ponemos $b=\lceil 3w\rceil$. Damos en el tiempo inicial los gradientes desde $-b$ y todos los relojes futuros, independientes. La proyección de $Y$ en estos datos tiene segunda norma
$$
       \left\|\sum_{j=0}^b\lambda^j\tau_{-j}M\right\|_2
                      \le C_D H\sqrt{w/R}
$$
por la identidad ortogonal de §9.1 iterada. El cambio en $P(s)$ si se completa el perfil a la izquierda de $-b$ con una copia independiente dada la información inicial desde $-b$ tiene segunda norma a lo sumo $C_D H e^{-c_1 w}$. Para cambiar un gradiente a partir de uno se necesita una cadena de avances de al menos $b$ marcas en duración $s$. Se acoplan los relojes futuros y se usan los momentos de orden cuatro de $P$ por proyección de $W$ en las dos marginales. El valor de la copia es condicionalmente independiente de $Y$ dados los datos iniciales indicados y los relojes, de donde
$$
          |\mathbb E[Y P(s)]|\le C_D H^2\sqrt{w/R}.
$$
Así por estacionariedad y ortogonalidad
$$
      \tfrac12\|Y(s)-Y\|_2^2
             =\langle Y,W-W(s)\rangle+\mathbb E[Y P(s)]
             \le C_D H^2\sqrt{w/R}.
$$
Esto prueba (MoverEstatica) sin regularidad del predictor respecto del generador.

Promediamos ahora $\mathbb E[Y(s)(B(s)-c W(s))]$ para $0\le s\le w$. Es el producto de (ActividadEstatica) por estacionariedad. Reemplazar $Y(s)$ por $Y$ cuesta a lo sumo
$$
        C_D H^2 R^{1/30}(w/R)^{1/4}
                       =C_D H^2 R^{-1/240}
$$
por (MoverEstatica) y (ActividadBruta). Tras el cambio basta (PrimitivaEstatica) con $\|Y\|_2\le C_D H$. Esto demuestra (ActividadEstatica).

### 9.3. La longitud de la suma de cambios interiores

Como $\langle Y,W\rangle=\|Y\|_2^2$, la segunda línea de (TrasladoEstatico) se deducirá de
$$
     \|M-k_0-\partial_0P\|_2^2+
            \sum_{i\ge1}\|\partial_iP\|_2^2
              \le (1-c+o(1))\|M\|_2^2 ,
\tag{SemiejeEstatico}
$$
que resulta de (EnergiaEstatica) y (ActividadEstatica) usando $2(1-\lambda)/(1-\lambda^2)=1+o(1)$. En particular $\|\partial_0 P\|_2\le C\|M\|_2$ porque $\|M\|_2$ diverge y $k_0$ tiene segunda norma acotada.

En $\partial_0\tau_1 M=k_0+\lambda\partial_0 P$ el cambio respecto de $k_0+\partial_0P$ cuesta $o(\|M\|_2)$. Para $\ell\ge1$ se tiene exactamente
$$
   \partial_\ell\sum_{j=1}^{\ell+1}\tau_j M
           =\lambda\partial_\ell P
                  -(1-\lambda)\sum_{j=1}^{\ell}\tau_j\partial_{\ell-j}P .
\tag{CadenaEstatica}
$$
En efecto la parte de los $X_j$ no cambia por conservación y la de $\tau_{\ell+1}P$ no cambia pues usa datos desde $\ell+2$. La norma de la diferencia entre el vector de (CadenaEstatica) y el vector de $\partial_\ell P$ para $1\le\ell\le d$ es a lo sumo
$$
       (1-\lambda)(1+d)
              \left(\sum_{i=0}^d \|\partial_iP\|_2^2\right)^{1/2}
                  =o(\|M\|_2)
$$
por desigualdad triangular y traslación en los sumandos de cada $j$. Usando (SemiejeEstatico) concluimos (TrasladoEstatico).

**Alcance.** La prueba se aplica a la innovación del semieje en la orientación de $\eta_{0:\infty}$, sin datos del pasado temporal. La tasa de divergencia en la primera línea de (TrasladoEstatico) es esencial para lo que dice este argumento sobre el fallo. No hemos demostrado una separación estricta del cociente variacional respecto de $1-c$ para el conjunto de innovaciones espaciales.

