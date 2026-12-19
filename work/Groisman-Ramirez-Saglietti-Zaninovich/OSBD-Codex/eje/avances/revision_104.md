# Revisión del umbral de centrado y segunda lectura de dos variantes

**13 de diciembre de 2026. Dictamen favorable** a [104, §§1–4](104_umbral_del_centrado_libre.md), tomando como entrada [103, (3)](103_ahorro_colectivo_y_coeficiente_de_la_forma.md). También es favorable la segunda lectura de [revisión de 94, §§6–7](revision_94.md) y [revisión de 97, §6](revision_97.md). No encontré una implicación inválida en estos tres argumentos. Las huellas SHA-256 de [104], [103] y de las dos revisiones comienzan respectivamente por 4af94f4b8670, 89bc3b69338a, 6a1f2c41cb9f y b933c1b28cdc.

La variante de [94] obtiene el orden bilateral del defecto de forma y la de [97] controla la parte negativa del test original en la medida de llegadas. El coeficiente con resto de potencia que se usa en [104] procede de [103]. Mantengo separadas las tres verificaciones.

## 1. Pendientes y centros en [104]

### 1.1. Resto de la tangente

Con $a_0(\ell)=\ell+2\sqrt\ell$, $\beta=1+\ell^{-1/2}$ y $v=a_0-g$, para $h>0$ se tiene exactamente
$$
 \begin{split}
 &g(\ell)+b_\ell h-g(\ell+h)
       -\frac{(\sqrt{\ell+h}-\sqrt\ell)^2}{\sqrt\ell}\\
 &\hspace{2cm}=v(\ell+h)-v(\ell)-(\beta-b_\ell)h .
 \end{split}
$$
La razón es que el cociente de raíces es la pérdida de la tangente de $a_0$ con pendiente $\beta$. En [64, (2)](64_curvatura_de_la_forma.md) el menor parámetro es $\ell$, la potencia de distancia $H=2$ da $\ell^{-7/2}$ y el cociente de raíces es $\le h^2/(4\ell^{3/2})$. [72, (1)](72_potencia_casi_media.md) permite todo $\gamma<1/2$ positivo fijo, para cualquier apoyo en el punto inicial. Por [103, (3)] en las dos pendientes, la diferencia de $v$ es $-\kappa h/(\ell(\ell+h))+O(\ell^{-1-\xi})$, con $\xi=1/30000$. Usando $h=\ell^{1/2-\xi/2}$ y dividiendo la desigualdad por $h$ resulta
$$
 |b_\ell-\beta|\le C_\gamma\big(
   \ell^{-2}+\ell^{-3/2-\xi/2}
   +\ell^{-1-\gamma-\xi/2}+\ell^{-4-\gamma+\xi/2}\big).
$$
Elegir $0<1/2-\gamma<\xi/2-\xi'$ antes del límite da (1) de [104] para todo $0<\xi'<\xi/2$. La prueba vale para todos los apoyos sin derivar el resto de [103]. La cota de error de (1) supera aún la escala $\ell^{-2}$.

### 1.2. Campo, perfiles y subsucesiones

En [59, (1)–(2)](59_transferencia_osbd.md) se mantienen las coordenadas $\Phi$ de tiempo físico $K\ell s+\tau x$ y fila $\lfloor Ks\rfloor$ en la entrada, con la misma regla en la salida. Se mantienen también el divisor $\sigma$, el apoyo determinista $b_\ell$ y el régimen $K,\ell\to\infty$, $K\le\ell^\nu$ con grado fijo. Sean $\Delta=t-s$, $X=y-x$ y $s_K=\sqrt\ell K^{1/3}$. Para esas mismas alturas, donde son finitas,
$$
 B^G_{\rm lib}-B^G
    =-\rho\frac{s_K}{\sigma}(\kappa+O(\ell^{-\xi}))\Delta
         +(b_\ell-\beta)\frac{\tau}{\sigma}X,\qquad
                    \rho=K^{2/3}\ell^{-3/2}.
$$
El signo del valor es negativo porque el centro libre es mayor en $Kv(\ell)\Delta$ en esa componente. En el acoplamiento de [59] la finitud es simultánea en cada compacto y en todos los perfiles con probabilidad tendiente a uno. Se puede usar la diferencia anterior sobre ese evento y la convergencia uniforme de [59]. La comparación vale con ambos redondeos de [59, §2] al usar en cada diferencia las mismas alturas redondeadas y centros nominales.

En cada compacto el error del valor respecto de $-\kappa\rho\Delta$ es $o(\rho)$ aun sin tasa para $s_K/\sigma\to1$. Con $\tau\sim 2\ell K^{2/3}$, el término de pendiente dividido por $1+\rho$ es en módulo
$$
       \le C_{\mathcal C,\xi'}\frac{\sqrt\rho}{1+\rho}
                                   \ell^{-1/4-\xi'}=o(1).
$$
Esto prueba (2) en el sentido localmente uniforme en probabilidad de [59], simultáneo en los perfiles. Si $\rho$ diverge, el resto $o_{\mathbb P}(1+\rho)$ es suficiente tras dividir por $\rho$. La norma del paisaje es finita casi seguramente en el compacto y $\kappa>0$ por [103, (2)]. En todo compacto no vacío la mínima $\Delta$ es positiva. Por eso incluso el supremo del campo centrado sin la división adicional tiende a $-\infty$ en probabilidad. Para $\rho\to r<\infty$ la traslación límite es $-\kappa r\Delta$. Si $\rho$ no tiende a cero, hay una subsucesión con límite en $(0,\infty]$. La divergencia o la traslación no nula de una marginal real en un solo punto excluyen la ley original en esa subsucesión.

### 1.3. Una altura y las recetas

Con $\ell=t/k$ se cumplen
$$
    k a_0(\ell)=t+2\sqrt{tk},\qquad
    \sqrt t\, k^{-1/6}=\sqrt\ell\,k^{1/3},\qquad
    \frac{k v(\ell)}{\sqrt t\,k^{-1/6}}
       =\left(\frac{k}{t^{9/13}}\right)^{13/6}
                            (\kappa+O(\ell^{-\xi})) .
$$
El centro puntual de [59, (3)] ya usa las $k$ columnas, con el ajuste de una columna tratado en [59, §6]. Así se resta la última cantidad de una variable que converge a Tracy–Widom GUE. Se obtiene tanto la ley desplazada como el límite en probabilidad tras dividir por $\rho$ cuando éste diverge, por acotación en probabilidad de la variable centrada por $kg$. El encierro de perfiles se mantiene. Para $k=t^{a+o(1)}$, $0<a<1$ fijo, cabe un grado polinómico fijo en $\ell$ y el exponente de $\rho$ en $t$ es $(13a-9)/6+o(1)$. En el caso crítico el desplazamiento depende de $k/t^{9/13}$.

Con el primer término de corrección, el error de valor en unidades de altura es
$$
  O(\rho\ell^{-\xi})
      =O\left(\left(K/\ell^{9/4+3\xi/2}\right)^{2/3}\right)
$$
y lo mismo con $k$. En efecto se compara directamente con $Kg(\ell)$ usando el mismo $\sigma$ en ambos centros, sin introducir un error de orden $\rho|s_K/\sigma-1|$. En el rango de la primera receta, la pendiente cuesta $o(\ell^{-1/4+\xi/2-\xi'})=o(1)$. Para la segunda, basta elegir $\max(0,\alpha/3-1)<\xi'<\xi/2$, posible por la desigualdad estricta del enunciado. Las recetas citadas de [60, §1](60_centro_fisico_y_topologia.md) y [66, §5](66_estimaciones_osbd.md) usan, respectivamente, la calibración de visitas de [55, (3)] por encima del umbral de altura de [60] y la del plano, con $d=\lfloor K\rfloor$ en el campo y $d=k$ en la altura, bajo el mismo crecimiento polinómico fijo. Todo el paso de [104] compara centros deterministas de las mismas alturas de OSBD.

## 2. Segunda lectura de [revisión de 94, §§6–7]

Aquí $\Lambda=\log(2+\ell)$, $d=\lfloor\ell^{18}\rfloor$, $a=\ell+2\sqrt\ell$, $\mathcal T(x)=\beta x+d\sqrt\ell$. El insumo de [94, (1)](94_minoracion_de_la_perdida_por_intervalos.md) es la separación en caja determinista, válida con grado $19$ y parámetro $x/d$ cuando $d\ell/2\le x\le2d\ell$, pues $d\le(\ell/2)^{19}$ para $\ell$ grande. Se usan [56, (1)–(2)](56_forma_de_visitas.md) y la construcción estacionaria de [67, §2](67_defecto_medio.md). El argumento evita [67, (1)]. En la caja de duración $x$, $V$ es el peso de visitas con piso cero, $\eta$ la configuración, $\Delta_z$ la pérdida al retirar la marca $z$ y $G=\sum_{z\in\eta}\Delta_z^2$.

### 2.1. Retirar una marca y estimar el octavo momento

Para visitas completas óptimas el descenso de [90, §2](90_costo_de_visitar_todas_las_filas.md) funciona con parámetro $x/d$. Se usa la cota de visitas en el abierto para el todo de cada paso, pues se admite cualquier sustitución de ese tipo entre los cortes heredados. Para las partes basta el libre. Así, con $M$ una potencia logarítmica suficientemente grande, cada bloque de $M$ filas tiene duración $\ge c M\ell$ en el acierto. La exigencia de dos marcas interiores en toda ventana de longitud $u=C_D\Lambda$ cuesta un fallo de potencia arbitraria por malla, ya que en cada intervalo interior de longitud $\ge u-2$ la probabilidad de a lo sumo una marca es $O(u e^{-u})$. Se conserva la cota superior de cuentas en ventanas de longitud $Mu$.

Se fija un óptimo. Sólo sus marcas pueden tener $\Delta_z>0$. Después de retirar una de ellas, cualquier bloque de $M$ filas que la contenía permite la corrección de [44, §3](44_base_de_la_induccion.md) con las mismas puntas, pues queda al menos una marca en cada tramo de longitud $u$ y la duración del bloque supera $Mu$. Cada corte se mueve en a lo sumo $Mu$ y la pérdida adicional total es $\le C M^2u$. No hay coincidencias de marcas en las uniones con filas exteriores. Se obtiene $G\le C\Lambda^C V$ simultáneamente para todas las retiradas. En inviabilidad inicial el piso cero da $G=0$.

Por [91, (1)](91_dos_tableaux_y_el_indice_del_salto.md) con $\lambda=\beta$, el Poisson tiene norma cuarta $O(d\ell)$ y la suma de geométricas $O(d\sqrt\ell)$. Sobre el fallo de probabilidad $O(\ell^{-1000})$ se usa $G\le|\eta|^3$, con cuenta de media $dx=O(d^2\ell)$. La contribución a la norma cuarta es $O((d^2\ell)^3\ell^{-125})=O(\ell^{-14})$ por Hölder. Esto verifica (R1).

Para la desigualdad de varianza, el incremento de esperanzas condicionales al revelar una celda es una proyección ortogonal de norma a lo sumo uno en $L^2$. Anula la función con esa celda vaciada, por independencia. Se aplica a la diferencia y se suman los cuadrados. En una sucesión determinista de particiones por filas e intervalos de malla decreciente se separan finalmente todos los puntos casi seguramente. Sólo aportan las celdas no vacías y la suma está dominada por $|\eta|$ veces un polinomio en $|\eta|$. Esto justifica el paso al límite.

Para $Y=V-\mathbb EV$, la función centrada evaluada tras retirar $z$ vale $Y-\Delta_z$ con el mismo centro. El cuadrado de la diferencia de las potencias de orden $r$ se acota por $C_r(|Y|^{2r-2}\Delta_z^2+\Delta_z^{2r})$. Usando $\sum_z\Delta_z^{2r}\le G^r$ y Hölder se obtiene la desigualdad de §6.1. Con $U=\|Y\|_{2r}$ y $P=\|G\|_4$, en cada uno de los pasos $r=1,2,4$ se tiene $U^{2r}\le C_r(P^r+U^{2r-2}P)$ por el paso anterior o por $\mathbb E Y=0$ al inicio. Da $U\le C_r\sqrt P$ y prueba (R2) uniformemente en cada duración determinista central.

### 2.2. Estimación exponencial y suma sobre los cortes

Para $\lambda=1+\alpha/\sqrt\ell$ con $3/4\le\alpha\le5/4$, en [91, (1)] se separa por Cauchy–Schwarz el Poisson de las geométricas. Con $0<s\le c/\sqrt\ell$, el logaritmo centrado del primero en $2s$ es $O(s^2 x)$. Para una geométrica es
$$
    -\log(1-y)-2s/(\lambda-1)=O(s^2\ell),\qquad
                    y=(e^{2s}-1)/(\lambda-1)\le1/2.
$$
Se justifica así la transformada usada para $L_d(x)$, sin independencia de ambos sumandos. La diferencia de centros es
$$
    (\alpha-1)x/\sqrt\ell+(\alpha^{-1}-1)d\sqrt\ell .
$$
Es $\le-(x+d\ell)/(20\sqrt\ell)$ con $\alpha=5/4$ por debajo de $d\ell/2$ y con $\alpha=3/4$ por encima de $2d\ell$. Para $\theta=A\ell\log\ell/d$ la pérdida exponencial domina tanto el error cuadrático como $24\log\ell$, también en $x=0$.

En el rango central, [94, (1)] da una pérdida media $\ge c_0 d/\ell$ frente al libre. Con el parámetro óptimo de [91, (1)] se tiene $\mathbb E L_d(x)\le x+2\sqrt{dx}\le\mathcal T(x)$. Por (R2) la excepción al umbral $\mathcal T(x)-c_0 d/(2\ell)$ cuesta $O(\Lambda^C\ell^{12}/d^4)$. En ella Cauchy–Schwarz con $\lambda=\beta$ y $s=2\theta$ paga $O(\Lambda^C\ell^6/d^2)$ pues $\theta^2d\ell=o(1)$. Fuera de ella se paga $\ell^{-Ac_0/2}$. Se llega a (R3) para todo $x\ge0$ con el mismo $A$ fijo.

En $Nd$ filas, las duraciones ampliadas de la lista redondeada son $x_i=n_i-n_{i-1}+1$, de suma $\le Nd\ell+N$. La última punta puede sobresalir hasta una unidad, permitida por los relojes en la recta. Toda cadena viable queda cubierta por una lista. En inviabilidad global la mayoración sigue por no negatividad de los pesos locales con piso cero. Hay $\binom{\lfloor Nd\ell\rfloor+N-1}{N-1}\le(Cd\ell)^N$ listas, y para cada lista fija hay independencia por filas y $\sum_i\mathcal T(x_i)\le Nd a+\beta N$. Por (R3) y suma antes de elegir cortes, el costo exponencial es $\le(Cd\ell\,\ell^{-24})^N\le\ell^{-4N}$. Jensen da
$$
   \mathbb E V_{Nd}(Nd\ell)/(Nd)\le a+\beta/d-4/(A\ell).
$$
Se hace $N\to\infty$ con $\ell,d$ fijos en [56, (2)]. Esto prueba $g(\ell)\le a-c/\ell$ sin extender la cota polinómica en filas a $Nd$ ni condicionar en una duración optimizada.

### 2.3. Salida estacionaria y presupuesto medio

Para $t=d\ell$ la representación de [67, §2, (3)] da $X_\lambda$ como el contador en $t$ más $d$ diferencias geométricas independientes entre sí. La varianza de cada diferencia es $\lambda/(\lambda-1)^2$ y la del contador es $\lambda t$. La desigualdad triangular centrada basta para la cota $C d\ell$ de varianza en las tres tasas. El supremo sobre $s$ se alcanza por el comportamiento en $-\infty$ y la finitud local.

Para $R=d/\ell^2$, $h=\delta\ell^{-7/2}$, en el acoplamiento por superposición un maximizador en $s\ge R$ fuerza el exceso de $X_{\beta+h}$ y en $s\le-R$ el de $X_{\beta-h}$. En tiempos negativos la cuenta anclada en cero lleva signo menos, por lo que **retirar** puntos aumenta el valor. En ambos casos se domina una cuenta de prueba de media $hR$. Se tiene exactamente
$$
  \mathbb E(X_{\beta\pm h}-X_\beta)
      =\frac{d\ell^{3/2}h^2}{1\pm h\sqrt\ell}
      =hR\frac{\delta}{1\pm h\sqrt\ell}\le hR/4
$$
para $\delta$ pequeño. Chebyshev con umbral $hR/2$ sobre las diferencias y sobre las cuentas por separado cuesta $O_\delta(\ell^{11/2}/d+\ell^{12}/d)$. No hace falta independencia con la salida elegida.

En el acierto, para una salida en $[-R,0]$ se divide la cadena en cero y para una en $[0,R]$ basta la inclusión en $(0,t]$. Así $0\le X_\beta-L_d((0,t])\le f_\beta(R)+L_d((-R,0])$. El exceso tiene costo medio a lo sumo $O(R+\sqrt{dR})=O(d/\ell)$ en ese evento por [91, (1)]. En el fallo se usa $\|X_\beta\|_2=O(d\ell)$ y el costo es $O(d\ell\,\ell^6/\sqrt d)=O(d/\ell^2)$. Como $\mathbb E X_\beta=da$, se obtiene la minoración del libre. Acortar una unidad cuesta en media a lo sumo $1+2\sqrt d=o(d/\ell)$. [92, (1)](92_cota_de_la_perdida_sin_logaritmos.md) a pendiente $(t-1)/d$ y grado $19$ da entonces $\mathbb E V_d(t-1)\ge da-Cd/\ell$.

Por [56, §2] se tiene $\mathbb E e^{T_d/2}=2^d$. Integrando la cola desde $t-1$ sale $\mathbb E(T_d-t+1)_+\le2^{d+1}e^{-(t-1)/2}<1$. La regla $\max(t-1,T_d)$ tiene por tanto media $\le t$, y es viable porque el intervalo de [56, (1)] es cerrado incluso en el instante aleatorio $T_d$. Su peso domina a $V_d(t-1)$, también si éste vale cero por inviabilidad. Esto da $g(\ell)\ge a-C/\ell$ y completa la otra dirección.

## 3. Segunda lectura de [revisión de 97, §6]

Distingo el test anterior $c=\min(k,m_R^-,1+m_R^+)$, calculado con los contadores de [96, §§1–3](96_ley_armonica_en_la_terna.md) incluso tras el primer valor negativo de $J$, y $\widehat c=\max(0,c)$, que es el test vigente de [97, §2](97_llegadas_de_la_canonica_y_datos_exteriores.md). En ambos se admite mínimo vacío infinito antes de truncar. La obstrucción al argumento puntual con el test anterior es real. En la palabra de [revisión de 97, §1], $X_{i-1}=n+1$, $X_i=X_{i+1}=X_j=n+2$ y todo $Y$ es cero. Hay llegada con salto dos, pero en la terna pasada aislada se lee $P$ y luego $n$ letras $N$, de modo que $c=1-n$. En mi [revisión de 99, §4](revision_99.md) había dado por válida la cota por $k$ en cada mala al tomar [97] como entrada. Ese cobro requiere el piso cero ya introducido o la estimación integrada que se verifica aquí.

### 3.1. Medida de error que se usa en la variante

Se mantienen el dominio determinista de [97, §2] o un subconjunto determinista medible, $\ell^{3/2}\le m\le\ell^2$, $T=m\ell$, $R=\ell^{1/10}$, $k=\lceil\log^2(2+\ell)\rceil$, $B=\ell^{3/100}$, $q=m/\ell$. Para $i,t$ fijos los sucesos $U_i=E_i\cap W_{i,2}$ y $V_i=\mathcal D_i\cap\mathcal C\cap\mathcal T_i$ se evalúan en los relojes sin la marca distinguida de [97, (2)]. La masa de $U_i$ integrada y sumada es $\le Cq$ por [92, (1)].

Para comprobar la potencia de (R1) de [revisión de 97, §3], en el cambio correspondiente a cada uno de los seis márgenes de [97, §3] las primeras longitudes reciben un aumento de cero o $e$ no decreciente en el orden de sus niveles. Se preservan las dos mesetas y $X_i>X_{i-1}$. La suma en $i$ gana tanto como cualquier competidora o más. En los cambios dobles todas aumentan por igual. La cantidad ensayada aumenta exactamente en $e$. Para duración $u\ge m\ell^{49/50}$ y $e\le\ell^{47/100}$ la pérdida logarítmica de masa de [69, (4)](69_bordes_colas_superiores.md) en cada lado es
$$
    \le e(\Lambda^2(\sqrt{mu}+m)+e)/u=o(1)
$$
fuera del fallo de [91, (2)], ya que $e\sqrt{m/u}\le\ell^{-1/50}$. El índice $i$ se conserva en la suma. Cada valor inicial del margen en $[-1,1000R]$ y la imagen determinan $e$ y el original. Por tanto la masa del fallo de los márgenes es $O(q R\ell^{-47/100})=O(q\ell^{-37/100})$.

La variación admisible de $40R$ en el margen de dos caras de [97, §4] deja más de $500R$. Bajo $\mathcal R$ y las cotas de márgenes se deduce $\mathcal D_i$ para los originales con $U_i$. Sobre $\mathcal D_i\cap\mathcal C\cap\mathcal R$ vale la equivalencia de [97, §5], porque las entradas externas no alcanzan las primeras alturas de las ternas y los competidores externos quedan estrictamente debajo. Los fallos de $\mathcal R,\mathcal C$ se pagan antes de integrar con factor $mT\le\ell^5$ y precisión suficientemente alta. Resulta
$$
    \int_{\mathcal A}\Pr(U_i\triangle V_i)\,d(i,t)
                                      \le C q\ell^{-37/100},
$$
con conteo en $i$ y Lebesgue en $t$.

Al desintegrar $V_i$ ya se retiró $\mathcal R$. Dadas las formas exteriores salvo las cuatro longitudes, cada cuádrupla legal tiene la misma masa por [69, (4)]. En $\mathcal D_i$ las dos alturas disponibles $A_\pm$ de [revisión de 97, §5] superan $500R$. En $\mathcal C$ los pares permitidos por [96, (1)] tienen $v^\pm\le P^\pm(R)\le2R$, luego caben todos. Contarlos da la densidad [96, (2)] en cada una de las dos lecturas independientes, con par uniforme dado el trío. El descarte de $\mathcal C^c$ bajo esas leyes cuesta exponencialmente poco en $R$ por la densidad polinómica en las cuentas. La masa común por cuádrupla es $\le1$, así que también se puede pagar este fallo con $mT$. Ensayar uno y el test acotado da (R2) de esa revisión. Es una comparación de integrales, sin elegir una llegada por el costo.

### 3.2. Test con piso y test con parte negativa

Bajo las dos leyes armónicas $J$ es no negativo. Para $1\le r\le k$ la cola del mínimo sin truncar es el producto de las colas en $r,r-1$ de las dos lecturas. Por [96, (5), (7)–(8)] la suma de los errores de horizonte es $O(k^2/\sqrt R)$ y la cola a partir del truncamiento cuesta $O(e^{-c'k})$. Así (R2) da el error total
$$
       O\big(q(k\ell^{-37/100}+k^2\ell^{-1/20}+e^{-c' k})\big)
$$
para el test $\widehat c$. Para las holguras de [97, (8)] se ensaya el indicador de fallo con [96, (4)] en cada lado. Sumando además la discrepancia de §3.1 y el fallo de $\mathcal R$ se obtiene $O(q\ell^{-1/50})$ de masa de malas, pues $(1+B)/\sqrt R=O(\ell^{-1/50})$.

Para la variante con el test anterior, $c^-=\max(0,-c)$ se anula sobre $V_i$ por la supervivencia de ambas lecturas en $\mathcal T_i$. En cualquier palabra, $T(s)\le N(s)+Q(s)$ para el libre de dos filas de [96, §1]. Por tanto $c^-\le\max_\pm(N^\pm(R)+Q^\pm(R))$. En $\mathcal C$ esto es $\le4R$. En $\mathcal C^c$ se puede quitar el indicador de $U_i$ y usar Cauchy–Schwarz con la norma segunda $O(R)$ y Chernoff sobre las seis cuentas a tiempo fijo. Resulta
$$
   \langle c^-\rangle_{2,\mathcal A}
       \le C Rq\ell^{-37/100}+C mT R e^{-c'R}
       = O(q\ell^{-27/100}).
$$
Esto prueba (R3). Con la discrepancia más débil $O(q\ell^{-1/4})$ el mismo cálculo da $O(q\ell^{-3/20})$. Ambas son suficientes en [97, (3)] por $c=\widehat c-c^-$. También lo son en [99, §5](99_masa_de_los_dos_empates.md), pues la contribución absoluta de las malas queda acotada por su masa multiplicada por $k$ más la integral de $c^-$. En el texto vigente el piso cero permite usar directamente el primer sumando y deja intactos el costo físico de las llegadas buenas y la constante armónica.
