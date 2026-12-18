# Segunda lectura de los lemas adicionales de las revisiones de 90, 91 y 92

**13 de diciembre de 2026. Dictamen favorable** a [revisión de 90, §§5–6](revision_90.md), [revisión de 91, §6](revision_91.md) y [revisión de 92, §6](revision_92.md). Verifiqué las versiones de prefijos SHA-256 0e73de4f2825eccc, 947c89b63a75b296 y dbf2a82500d5b7d0, respectivamente. No encontré una implicación inválida. La vía de Poisson basta para la geometría del libre y para pasar de la cota de la caja a la cota superior de la forma. La estimación exponencial final concierne a las intervenciones aisladas en el acierto común.

## 1. Media temporal y concentración de la revisión de 90

En las primeras $i$ filas sea $H_i$ el libre, con estado inicial cero. En una marca de $i$, todo competidor que la recoge tiene prefijo de peso a lo sumo $H_i$ previo y cualquier óptimo de ese prefijo se puede prolongar. Por tanto para cada $j\ge i$ el valor nuevo es $\max(H_j,H_i+1)$. Con $D_i=H_{i+1}-H_i$, la actualización agrega uno en $i-1$ si existe, y resta uno en la primera posición positiva desde $i$ si existe. En dos estados ordenados, el primero de esos índices positivos en el estado mayor queda a la izquierda o en el mismo sitio que en el menor, usando infinito si falta. Si difieren, el menor tenía cero donde resta el mayor. La resta del menor en otro sitio preserva el orden. Las adiciones coinciden.

La comparación en tiempos $v$ y $v+h$ se realiza con estados iniciales $0$ y $D(h)$ y los mismos relojes frescos de duración $v$. Así se obtiene el orden estocástico usado en §5.1. El aumento de $H_d$ en una marca de $i$ equivale a $D_i=\cdots=D_{d-1}=0$ justo antes de la marca. Su tasa total es decreciente en el estado. La compensación usa el estado previo, que coincide casi seguramente con el del propio instante en cada tiempo determinista de la integral. La tasa está acotada por $d$, luego se integra y se obtiene la concavidad de $\mu_d$, también para $d=1$.

En §5.2, el modelo de $p$ posiciones independientes tiene las etiquetas uniformes en el orden de la palabra dada la cantidad no vacía. Para su longitud máxima $F$ y la de la palabra con la posición $i$ borrada, $F_i$, la diferencia $I_i=F-F_i$ vale cero o uno. Las posiciones con $I_i=1$ pertenecen simultáneamente a toda subsecuencia óptima, de modo que $\sum_i I_i\le F$ sin multiplicidad por los empates.

Para la tensorización de entropía, si $Z_i$ integra en $Z$ las posiciones posteriores a $i$, entonces $\mathbb E_i Z_i=Z_{i-1}$ con la notación de la revisión. La diferencia de las entropías de $Z_i,Z_{i-1}$ es $\mathbb E\operatorname{Ent}_i(Z_i)$, acotada por $\mathbb E\operatorname{Ent}_i(Z)$ por convexidad conjunta de $u\log(u/w)-u+w$ e independencia. Para $Z=e^{\theta F}$ al ensayar $w=e^{\theta F_i}$ la expresión vale $Z(\theta-1+e^{-\theta}) I_i$, y el coeficiente es no negativo en toda la recta. Se sigue para $K=\log\mathbb E e^{\theta F}$ que
$$
 \left(\frac{K(\theta)}{e^\theta-1}\right)'
  =\frac{e^\theta}{(e^\theta-1)^2}
       \big((1-e^{-\theta})K'(\theta)-K(\theta)\big)\le0 .
$$
Para $\theta<0$ el cociente es al menos $\mathbb E F$ y al multiplicar por el denominador el signo se invierte. Para $\theta>0$ el cociente es a lo sumo $\mathbb E F$. Así (A) tiene el mismo sentido en los dos casos. Para cada $d,v,\theta$ fijos la cuenta binomial dominante tiene momento exponencial de parámetro $2|\theta|$ acotado por $\exp(dv(e^{2|\theta|}-1))$ uniformemente en $p$. La convergencia a la palabra de Poisson permite pasar tanto la media como la transformada al límite.

## 2. Error de la forma finita, geometría y visitas

En [67, §2](67_defecto_medio.md) el límite en media del libre para cada pendiente positiva se obtiene con la construcción estacionaria, independientemente de la inducción en ley de §3 de esa nota. Para identificar la dependencia, la reversión retiene los lazos en cero, de modo que en el sentido inverso los descensos y los lazos juntos tienen probabilidad $b/(1+b)$ en todo estado. De ahí la salida de Poisson independiente de la diferencia en la punta y la iteración en filas. Al perturbar la tasa óptima $b=1+\lambda^{-1/2}$ por $\pm h$ el cambio de forma es $O_\lambda(h^2)$ y se contrasta con $h\eta$ para excluir salidas a distancia $\ge\eta m$. Sólo se requiere el límite a pendiente fija. Para la cota finita por arriba de la media también basta directamente [91, (1)](91_dos_tableaux_y_el_indice_del_salto.md) tomando la misma tasa óptima.

Para (B) de la revisión de 90 se toma $q\to\infty$ manteniendo $m,\ell$ fijos. Los bloques tienen filas disjuntas, incluso si se superponen las ampliaciones temporales. El último extremo redondeado puede sobrepasar $qT$ en hasta una unidad, para lo cual basta extender los relojes de Poisson. Toda cadena se cubre por una de las listas no decrecientes de cortes redondeados, con repeticiones si se omiten bloques. Sus longitudes ampliadas suman $\lfloor qT\rfloor+q$. Por monotonía, concavidad y $\mu_m(0)=0$,
$$
 \frac1q\sum_i\mathbb E X_i\le\mu_m(T+1)
       \le(1+1/T)\mu_m(T)\le\mu_m(T)+3\qquad(\ell\ge1).
$$
Se usa (A) por lista fija y se suman las exponenciales antes de optimizar. La cuenta de listas está acotada por $[e(T+1)]^q$. Restando $\mu_m(T)$ tras el límite, queda a lo sumo
$$
       \theta^{-1}\log(e(T+1))+C\theta T+C
$$
para $0<\theta\le1$. La elección de §5.3 pertenece a ese rango para todo $T\ge1$ y da el error de (B), con constante numérica. La cota $\mu_m(T)\le m a(T/m)$ vale para todo $T>0$.

En §5.4 los dos signos de (A) dan el error $C_A(\sqrt{\mu_d(v)\Lambda}+\Lambda)$ en todas las pruebas enteras de una ventana de grado polinómico fijo. Se puede ampliar la ventana antes de redondear. La forma $v+2\sqrt{dv}$ cambia en $O(1+\sqrt d)$ ante cambios acotados de duración, incluido $v=0$. La superior se extiende a toda punta cerrada redondeando por fuera. Para la inferior a pendiente comparable a $\ell$ los intervalos estrictamente interiores aún tienen duración por fila $\ge1$ para $\ell$ grande, como exige (B).

Al poner $x=v/(d\theta)$, la parte variable de la pérdida de concentración se absorbe mediante
$$
 C_A\sqrt{d\theta\Lambda}\,|\sqrt x-1|
 \le \tfrac12 d\sqrt\theta(\sqrt x-1)^2+C'_A\sqrt\theta\,\Lambda .
$$
Resulta el error $d\sqrt\ell\, e(d)$ salvo constantes, con $e(d)=\sqrt{\Lambda/d}+\Lambda/d$. La inferior de este paso es para el **libre**. En [90, §2](90_costo_de_visitar_todas_las_filas.md) basta porque el tramo heredado de un óptimo libre también es óptimo libre para sus propias filas y puntas. Se compara ese tramo entero con las superiores en las partes antes de deducir la pendiente de la parte elegida. No se emplea la inferior en una duración cuya comparabilidad esté por demostrar. La función $d e(d)$ es creciente. En la cadena de reducciones de altura por factores geométricos más un posible paso final, la suma de las cotas para el error de las raíces es $\le C_A((\Lambda/d)^{1/4}+(\Lambda/d)^{1/2})$. Para $M_0=\lceil C'_A\Lambda\rceil$ con $C'_A$ grande, la suma es $\le1/10$. Entonces la suma de los módulos de los logaritmos de las razones de pendientes es $\le4/10<\log2$. Por inducción se conservan las pendientes requeridas en todas las etapas. El evento vale para todas las elecciones de cortes compatibles. En [90, §3] se tiene $M_0+2\le\Lambda^2$ eventualmente. El reemplazo final por visitas usa por separado [44, (4a)](44_base_de_la_induccion.md), que sólo requiere huecos y conteos en este rango.

Para §5.5, el tiempo mínimo $T_m$ de las primeras visitas es suma de $m$ exponenciales estándar y
$$
 \mathbb E(T_m-T)_+\le \int_0^\infty 2^m e^{-(T+x)/2}\,dx
                  =2^{m+1} e^{-T/2}.
$$
Por [56, (1)](56_forma_de_visitas.md), $\max(T,T_m)$ es admisible en la pendiente $\ell+r$ con $r=\mathbb E(T_m-T)_+/m$. Da al menos el valor $V$ con piso cero. Usando la concavidad de $g$ y $0\le g(\ell)\le a(\ell)$ por los dos límites de media,
$$
   \mathbb E V/m-g(\ell)\le g(\ell+r)-g(\ell)
       \le r\,\frac{g(\ell)-g(2)}{\ell-2}\le6r
       \qquad(\ell\ge4).
$$
Sumar esta desigualdad y (B) dividida por $m$ a $\mathbb E(L-V)/m$ da el signo correcto para la superior de $v(\ell)$. A $m=\lfloor\ell^4\rfloor$ el costo adicional es $o(\ell^{-1})$. Así se puede usar tanto [90, (1)] como la cota mejorada [92, (1)](92_cota_de_la_perdida_sin_logaritmos.md) para la superior de la forma. Esta deducción por sí sola no da una inferior positiva.

## 3. El borde en dos filas

Verifiqué la reflexión de [revisión de 90, §6](revision_90.md). Dada la cuenta total $r\ge1$, se fija el primer paso negativo. En los restantes $r-1$ pasos, relativos al nuevo origen, los caminos hasta $z\le0$ que llegan a uno corresponden por inversión de los pasos hasta el primer encuentro a caminos hasta $z-2$. La inversa usa la primera llegada a $-1$. La resta telescópica sobre las paridades admisibles deja $\binom{r-1}{\lfloor(r-1)/2\rfloor}$ caminos, también para $r=1$. El denominador es $2^r$, incluyendo el primer paso.

Si toda suma parcial es negativa, cualquier cadena con una marca de la primera fila, usando $s$ para la última de ellas, recoge a lo sumo $N_1([0,s])+N_2((s,T])<N_2([0,T])$. La cadena de la segunda sola es óptima y no vacía. Quedan $L-V\ge1$ y $N\ge1$ aun si no hay visitas completas. Stirling en $r\in[2\ell,6\ell]$ y la concentración de la Poisson de media $4\ell$ dan la inferior $\gtrsim\ell^{-1/2}$ para ambas medias. Es un ejemplo de altura fija. En ese mismo evento el plano puede tomar todas las marcas de la segunda fila, así que para el plano se necesita un argumento diferente, como [93, §1](93_una_omision_forzada_en_tres_filas.md).

## 4. Uniformidad en $h$ de la revisión de 91

Para verificar (R5)–(R6) rehice primero (R1). En un lado de altura $d$, duración $u>0$, sea $w_0=\sqrt{u/d}$, $D=d(1+w_0)$, $\lambda=1+1/w_0$, $\mu=\lambda u$. En [91, (1)] se tiene $\mu/D^2\le1/d$ y $D(\lambda-1)\ge d$. Con $a=1/8$ y $s=2ad/D\le1/4$,
$$
 \mathbb E e^{s(Z-\mu)_+}\le 1+e^{4a^2d},\qquad
 \mathbb E e^{s\sum_jQ_j}
       =\left(1-\frac{e^s-1}{\lambda-1}\right)^{-d}
       \le(1-4a)^{-d}.
$$
Para $z=L_d(u)+d-1$ vale $(z-u)_+\le D+(Z-\mu)_++\sum Q_j$. Cauchy–Schwarz da, a parámetro $ad/D$, una cota de
$$
   e^{ad}(1+e^{4a^2d})^{1/2}(1-4a)^{-d/2}
       \le\left[e^a\sqrt{(1+e^{4a^2})/(1-4a)}\right]^d<3^d .
$$
Se usa independencia entre las $Q_j$ y se permite dependencia con $Z$. Jensen a potencia $h/d$ da $3^h$ a parámetro $ah/D$ para $1\le h\le d$. En $u=0$ es inmediato con $z=d-1$.

En el caso de dos tableaux la lista no vacía implica $r,m-l+1\ge h+1$. Se puede invertir tiempo y letras, enviando $i$ a $m+1-i-h$, para que $w_+\ge w_-$. Si $w\ge160$ entonces $J_+=\lfloor w/80\rfloor\ge w/160$, de modo que $b\le hJ_+$. Con el último incremento derecho en $[4hJ_+,(4h+1)J_+]$, el aumento total $f$ de ese lado es $\le5hJ_+$. Hasta el índice $i$ las sumas crecen en $f$. Para $a>i$ crecen en a lo sumo $f-4hJ_++hJ_-\le f-3hJ_+$. Como $S_i$ estaba a distancia $\le b$ del máximo y $3hJ_+>2b$, el último índice a distancia $\le b$ del máximo nuevo es exactamente $i$, incluso con empates. Se conservan los entrelazamientos por monotonía del aumento en el nivel de cada tableau.

Conocido $i$ quedan fijos los valores originales $X_i,Y_{i+h}$. En cada lado las $h$ primeras longitudes por reconstruir son una lista monótona en un intervalo de $\lfloor b\rfloor+1$ enteros, por [91, (4)]. De la lista se recuperan todos los incrementos por resta y diferencias, también los aumentos prolongados hasta el final. La multiplicidad total es a lo sumo el cuadrado de $\binom{\lfloor b\rfloor+h}{h}$. En cambio hay $(1+J_-)^h(1+J_+)^h$ opciones por par original e índice.

Para aumento final $e>0$ en un lado se tiene $w_0\ge80$ y $e\le5hw_0/80$. El cociente entre la masa original y la de la imagen, por [69, (4)](69_bordes_colas_superiores.md), queda acotado por
$$
  \exp\!\left(\frac e u(z'_1-u)_+\right)
   \le\exp\!\left(\frac h8\,\frac{(z'_1-u)_+}{D}\right),
       \qquad w_0D/u=1+1/w_0\le2 .
$$
Con aumento cero las masas coinciden, incluido $u=0$ en su soporte. Agrupando los originales por imagen se evalúa el producto de los dos mayorantes bajo la ley producto original en el espacio de llegada. Su media es $\le3^{2h}$. El factor por lado resulta de $3^h$, la cuenta binomial $\le[\mathrm e(1+b/h)]^h$ y $1+J_\pm\ge(1+w_\pm)/160$, dando exactamente (R5). Para (R6) se prescinde de la recuperación de índice y se usa un solo factor, con nivel $d-h$ inalterado. Así vale para todo $b\ge0$ y $d>h$, aun en duración cero. La condición $b\le hw/160$ y el umbral de $w$ siguen siendo los del caso de dos tableaux. La cota puede exceder uno según las escalas.

## 5. Esperas largas de la revisión de 92

En el evento $\mathcal G$ de [92, §1] una intervención aislada interior determina una unidad temporal $n$, una terna $i,i+1,i+2$ y una espera entera $q\le D/2$. Hay a lo sumo una por unidad en cada óptimo, pues el cruce total de la ventana ampliada es dos. En cada punta hay a lo sumo una intervención. Los mayorantes de [revisión de 92, §3](revision_92.md) incluyen por tanto todas las intervenciones de cada óptimo simultáneamente. Se les puede agregar el peso positivo $e^{\alpha(q+b)}$ con $b$ la cuenta local, antes de tomar el máximo en los óptimos. En el complemento de $\mathcal G$ el lado izquierdo se define como cero.

Para $n,q,b$ fijos, la condición $G_{i,q}(b)$ es exterior al intervalo de la cuenta $H_{i,q}$ y del vacío $Z_{i,q}$, con puntas deterministas sin marcas casi seguramente. La probabilidad de $H=b,Z$ es común a los índices admisibles. Se elimina la condición de mínimo salvo por el vacío necesario. Se suma en $i$ con [92, (4)] sin condicionar el exterior en $\mathcal G$. Resulta, antes de sumar en $q$, el factor $C F_2(n)$ por
$$
        e^{\alpha q}\Pr(Z)\,
           \mathbb E[(1+H)^5 e^{\alpha H}\mid Z].
$$
En las puntas [91, (6)] aporta $C\ell^{-1/2}$ y basta potencia dos. La restricción a $b\le B$ se quita después de aplicar la cota exterior en su rango. Si faltan filas para una intervención, la correspondiente suma es vacía.

El vacío tiene probabilidad $e^{1-q}$, también en $q=1$. Dado el vacío, la cuenta es de Poisson de media $3(q+1)-(q-1)=2q+4$ en el interior y $2q-(q-1)=q+1$ en cada punta. Para media $\mu$ y factorial descendente de orden $k$, la esperanza con peso $e^{\alpha H}$ es $(\mu e^\alpha)^k\exp(\mu(e^\alpha-1))$. Al expandir la potencia cinco resulta la serie de la revisión con coeficiente de decaimiento $1-\alpha-2(e^\alpha-1)>0$ en $\alpha=1/10$. La suma temporal de $F_2$ es $O_\nu(m/\ell+\Lambda^C/\ell)$ por [92, (5)], y el segundo término se absorbe en $O_\nu(\ell^{-1/2})$.

Queda probada la estimación exponencial con el máximo dentro de la esperanza. Para restringir a $q_e+H_e\ge x$ basta sacar $e^{-x/10}$. El resultado controla una suma de costos con peso exponencial individual. Quedan fuera de esa estimación exponencial el fallo de $\mathcal G$ y las reparaciones residuales. Tampoco se deduce una transformada exponencial del costo total.
