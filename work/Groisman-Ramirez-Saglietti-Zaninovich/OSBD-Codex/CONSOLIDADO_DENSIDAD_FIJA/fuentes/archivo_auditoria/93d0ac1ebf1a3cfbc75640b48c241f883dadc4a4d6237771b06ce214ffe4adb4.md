# Consecuencias de una comparación de potencia

## 1. Dependencias y conclusiones

Esta prueba usa (Par-potencia) y la estimación de la etiqueta condicional de [continuar](continuar.md), que se apoyan en (Contacto-local) de [masa local](masa_local.md). Es una ruta de refinamiento desde la [versión con promedios de 52](../revisadas/52_abrir_v1.md) a [55](../prueba/55_cocientes.md). Se mantienen el equilibrio ordinario de gradientes enteros, el precio determinista $r$ en un compacto interior, $c=v'(r)$ y las ampliaciones fijas de ese compacto. No usaremos las conclusiones sin tasa de esos capítulos como premisas para mejorar su misma prueba.

Para algún $\epsilon>0$ local se obtiene, reduciendo el exponente para reunir un número finito de estimaciones,
$$
 \begin{aligned}
 |M_n-M_\infty|+\big|n^{-1}\operatorname{Var}_{\mu_r}S_n-\chi(r)\big|
    &\le C n^{-\epsilon},\\
 d_{\rm BL}\big(\mathcal L(B_n^r),\mathcal L(\sqrt{\chi(r)}\mathcal B)\big)
    &\le C_A n^{-\epsilon_A}\quad\text{en }[-A,A],\\
 |D_h^2v(r)-v''(r)|&\le C h^\epsilon,\qquad 0<h\le h_0,\\
 |\chi(r)-\chi(s)|+|v''(r)-v''(s)|&\le C|r-s|^\epsilon .
 \end{aligned}
 \tag{Tasas-interiores}
$$
Aquí $S_n=h_0-h_n$, $B_n^r$ es el perfil espacial interpolado de [16](../prueba/16_difusivo.md), $\mathcal B$ es un browniano bilateral estándar anclado, $d_{\rm BL}$ usa la norma uniforme con tests acotados y Lipschitz de constantes uno, y $D_h^2v(r)=(v(r+h)+v(r-h)-2v(r))/h^2$. Se obtiene en el proceso $v''>0$ y $\chi=2M_\infty/c>0$ con cotas locales a ambos lados. Resulta también $G\in C^{2,\epsilon}_{\rm loc}(0,1)$. Estos exponentes son de existencia. No damos una tasa de convergencia al paisaje.

## 2. Ley de la pareja de marcas y dependencia del precio

Bajo $\nu_n$ sea $Y_n=(I,B_{0n})$ y $\pi_{n,r}$ su ley. El espacio de estados es numerable, contenido en los pares de medios enteros positivos y enteros no negativos. Sea $K_{j,n}$ la ley de $Y_n$ dada la información $G_j$ de [49](../prueba/49_masas.md). La variación total se define por el supremo sobre eventos. Siguiendo [N195 §7](../lecturas/integral_factorizar.md), (Par-potencia) y el promedio en los datos exteriores dan
$$
 d_{\rm TV}(\pi_{n,r},\pi_{n',r})\le C n^{-\epsilon}
                          \quad(n\le n'\le2n).
$$
Al mismo tamaño e integrando sólo en la segunda copia inicial independiente dan $\mathbb E_{\nu_n} d_{\rm TV}(K_{j_0,n},\pi_{n,r})\le C n^{-\epsilon}$. Por completitud en norma uno y suma geométrica en las escalas diádicas, comparando un tamaño cualquiera con la potencia de dos anterior, existe una probabilidad $\pi_r$ con
$$
 \begin{aligned}
 \mathbb E_{\nu_n} d_{\rm TV}(K_{j_0,n},\pi_r)&\le C n^{-\epsilon},\\
 \int B/(2I)\,d\pi_r(I,B)&=v(r)/(2M_\infty(r)),\\
 \int e^{d\sqrt I}\,d\pi_r(I,B)&\le C .
 \end{aligned}
 \tag{Marcas-potencia}
$$
Aquí $j_0=\lfloor(2/5)\log_2 n\rfloor$. Las dos últimas líneas usan la misma suma diádica para (Comparar-potencia), (Sesgo) y $I\le m_i^2$ con (Contacto) a exponente algo mayor que $d$, por truncación. La primera línea es también la distancia de la ley conjunta a la ley producto de su dato exterior **marcado** y $\pi_r$. Basta elegir en cada fibra el conjunto medible de los átomos con exceso de probabilidad.

También se tiene $d_{\rm TV}(\pi_r,\pi_s)\le C |r-s|^\epsilon$ con posible pérdida de exponente. Sean $\Delta=|r-s|$ pequeña, $A'>1+1/(2\theta)$, $n=\lceil\Delta^{-1/(10A')}\rceil$, $T=n^{A'}$. La restricción a $-T\le u<0,\ |i|\le3T$ pierde masa $\le C n^{-\epsilon'}$ en cada pendiente por (Zona-potencia), tomando parámetro $n^\xi$ para $0<\xi<\min(1/2,A'-1/(2\theta))$. Para **cada** $(i,u)$ fijo acoplamos en orden las entradas inmediatamente antes del ensayo en $u$, independientemente de todos los relojes posteriores comunes. El acoplamiento a ese tiempo basta para comparar las integrales. En $[-6T,6T]$ las entradas coinciden salvo constante aditiva con excepción $\le C T\Delta$ por integralidad, orden, medias y unión. Los dos conos de las filas presentes $0,n$ tienen alcance $\le4T$ salvo costo $Ce^{-dT}$. Se incluyen $i-1,i,i+1$ en la lista inicial, por lo que los dos pares de marcas coinciden en este éxito, también al evaluar accesos cruzados. Para toda prueba $|\psi|\le1$ extendida por cero en $I=0$, la diferencia de sus integrales de masa sin normalizar es, por (Gradiente) y Cauchy–Schwarz a punto fijo, a lo sumo
$$
        C n^{-\epsilon'}+C T^2(\sqrt{T\Delta}+e^{-d'T}).
$$
El término algebraico en $T$ es $O(\Delta^{1/4})$. La prueba uno y $M_n\ge1/2$ permiten dividir por las normalizaciones. Con (Marcas-potencia) queda la estimación. Este cálculo no utiliza la continuidad de $\chi$.


## 3. Factorización en listas deterministas de diámetro arbitrario

Fijemos $\zeta>0$. Para funciones $F$ acotadas de cualquier lista finita de alturas a tiempo cero, invariantes al sumar constantes y con costos Lipschitz $L_z$ por fila (agregando repeticiones), vale
$$
 \left|\int I_{0n}\psi(Y_n)F\,d\lambda
       -M_\infty(r)\pi_r(\psi)\mathbb E F\right|
       \le C_\zeta n^{-d_\zeta}\|F\|_\infty+
                        C_\zeta n^\zeta\sum_z L_z
 \tag{Lista-amplia}
$$
para cualquier $|\psi|\le1$, con algún $d_\zeta>0$. No se impone restricción al diámetro ni al número de filas. El resultado reduce el costo por fila en la propuesta de N195 §8 mediante un cambio del rango de índices. Para las tasas de (Tasas-interiores) bastan las listas del argumento original y un exponente $\zeta<1/2$.

**Elección de índices.** Fijamos $0<b<\min(2/5,\zeta)$, $a=b/2$. En [continuar](continuar.md) se puede tomar
$$
  j_0=\lfloor bN\rfloor,\qquad j_b=\lfloor(a+b)N/2\rfloor,\qquad
                   j_1=\lceil a(N+1)\rceil .
$$
Se usan las celdas de [44](../prueba/44_datos.md) en $[aN,N/2]$. En efecto (Cambio-destino) admite $a,1/2$ y las pruebas de [41](../prueba/41_coronas.md) incluyen todo rango de exponentes positivos fijos. En (Volumen) sigue habiendo margen temporal. Los centros enteros tienen a lo sumo cuatro candidatas por nivel para la ventana de tres filas ya que $S\ge n^a$ y $R\ge d n^{2a\theta}$. Las condiciones geométricas de traslación y las constantes de las opciones de relleno no usan el exponente inferior del rango, sólo que los dos tamaños físicos crecen y el ángulo está en el compacto. En (Contacto-local) se toma $\delta<a\theta$, por lo que hay margen para la renovación. También caben los radios $O(N)$ del argumento de (Fallo-condicional) y $q_lS\gtrsim n^a$ en las últimas pruebas. Las constantes de empalme y la elección de $K$ fijo se hacen después de tomar $\eta<\min(1/1000,(b-a)/32)$. Así $j_0-j_b-4\eta N\gtrsim_b N$ y $j_b-j_1\gtrsim_b N$. Se mantienen la torre y el cobro exponencial de longitudes. Por tanto (Marcas-potencia) vale para este otro $j_0$, con un exponente que puede depender de $b$.

**Omitir una losa.** Si la suma de costos $L$ es positiva usamos los pesos $\alpha_z=L_z/L$. En la ventana de 51, cada celda candidata en $j_0$ tiene un corte inferior $t_-$ y otro superior $t_+$ separados por $4S=O(n^b)$ y anteriores al presente para $n$ grande. Queda un número polinómico de celdas deterministas. Fuera de la ventana perdemos sólo $C n^{-d'}$ bajo $\nu_n$ por (Zona-potencia). Para cada celda de la lista, en la evolución de $t_+$ al presente sustituimos la altura de entrada en cada fila $w$ por $h_w(t_-)$. Fijamos una misma ancla original. La variación de la altura en una fila $z$ está acotada por
$$
       E_{C,z}=\max_{w:\ H_{t_+,0}(w,z)>-\infty}
                       |h_w(t_+)-h_w(t_-)| .
$$
La independencia del cono posterior con respecto a los incrementos y (Cruda) dan, para todo $p\ge1$,
$$
 \mathbb E E_{C,z}^p\le C_p n^{A'+bp},\qquad
 \mathbb E\left(\sum_z\alpha_z E_{C,z}\right)^p
                              \le C_p n^{A'+bp}.
$$
La primera desigualdad usa que la cantidad media de filas con acceso es $1+|t_+|=O(n^{A'})$, con $A'$ de la ventana de 51, y la segunda es Jensen. No hay un factor por cardinalidad de la lista y los sitios son deterministas. Por Markov y unión en las celdas, superar $n^\zeta$ en el promedio en alguna de ellas tiene costo ordinario de toda potencia inversa. En la ventana, la integral de $I$ en ese evento conserva esa precisión por Cauchy–Schwarz a punto fijo y el volumen polinómico.

Resulta un test exterior $\widehat F$ en $G_{j_0}$, leído en la celda marcada si está en la **lista de celdas** y cero si no lo está, de módulo $\le\|F\|_\infty$. No precisa saber si el punto pertenece a la ventana. Se tiene
$$
            \mathbb E_{\nu_n}|F-\widehat F|
              \le C n^{-d'}\|F\|_\infty+n^\zeta L .
$$
Si $L=0$ basta el test constante. Por (Marcas-potencia) obtenemos la factorización con margen del mismo tipo manteniendo el valor $\mathbb E_{\nu_n}F$. Para reemplazarlo por la esperanza ordinaria se aplica la misma factorización al cociente $Z_*$ con media $v(r)/(2M_n)$, usando (Unidad) de [17](../prueba/17_contactos.md). Esta última tiene costo $C L$ y la media de $Z_*$ está separada de cero. Reemplazar $M_n$ por su límite concluye la prueba.


## 4. Ganancia en el perfil y la varianza

Tomamos $\zeta=1/4$ en (Lista-amplia). Para una pareja de filas de distancia $n^{4/5}\le D\le C_A n$ el error después de trasladar queda acotado por
$$
            C_A n^{-e}\left(\|F\|_\infty+\sqrt n\sum_z L_z\right),
       \qquad 0< e\le \min(4d_{1/4}/5,1/4).
$$
En efecto $D^{1/4}\le C_A' n^{1/4}$. En (Desplazar) y (Lista-normal) de [52](../revisadas/52_abrir_v1.md) y con (Campo-finito) de [29](../revisadas/29_ventanas_v1.md) tomamos
$$
   \max(4/5,1/(2(1-\Theta)))<\delta_0<1,\qquad
   \ell=\lfloor n^{\delta_0}\rfloor,\qquad 0<e_0<1/2-\Theta .
$$
Los errores de Taylor, de (Campo-finito), de las parejas más cercanas y de la convolución con un incremento normal, tras sumar los pasos en el rango fijo, se pagan con
$$
   C_A D_G\left(n^{-e_1}+m\ell/n\right)
$$
para $e_1$ positivo menor que
$$
 \min\{e,\ \delta_0-4/5,\ \delta_0(1-\Theta)-1/2,\
             \delta_0(1/2-\Theta-e_0),\ 1/2\}.
$$
Aquí $m$ es la longitud de la lista y $D_G$ suma todas las normas de derivadas hasta orden tres como en 52. En particular la proporción $O(n^{4/5}/\ell)$ se paga dentro de la suma de derivadas. Los $m\ell$ pasos de separación corta ya están en el segundo término. El coeficiente normal es $\chi=2M_\infty/c$.

Como en [53](../revisadas/53_browniano_v1.md), con $P=\lceil n^\rho\rceil$ sitios salvo un factor fijo y suavización de desviación $P^{-2}$, el error en distancia acotada Lipschitz en $[-A,A]$ es
$$
     C_A\left(P^{-1/4}+P\sqrt{\ell/n}+P^{-1}
                       +P^9 n^{-e_1}+P^{10}\ell/n\right).
$$
Basta elegir $0<\rho<\min(e_1/10,(1-\delta_0)/11)$ para obtener el segundo renglón de (Tasas-interiores) con algún $e_2=\epsilon_A>0$. En $A=1$, truncando el cuadrado en altura absoluta $2n^{e_2/4}$, los momentos de orden cuatro pagan $O(n^{-e_2/2})$ y el error del test truncado es del mismo orden. Esto da la estimación de la varianza. En la comparación de dos precios del capítulo 53, tomando $n=\lceil|r-s|^{-1}\rceil$, el costo adicional en la varianza es $C(\sqrt n|r-s|)^{1/3}$. Así $\chi$ es Hölder local de algún exponente $e_3>0$ que podemos tomar menor que $\min(e_2/2,1/6)$.

## 5. El paso relativo y la segunda derivada

Para $H=n^{-1/2}$, $t=n/w_H(r)$, $m=\lfloor ct\rfloor$, $r_z=r+Hz$ y $|z|\le1$, usamos $Q,X,A_i,F,f$ de [54](../prueba/54_curvatura.md). Fijamos $L=\lceil n^\alpha\rceil$. La integrabilidad de $F$ incluso para ventanas crecientes sigue de la observación de [N196 §7.1](../lecturas/integral_segundas.md). Condicionalmente en los relojes de la semilla $\mathscr S$ la entrada centrada tiene media cero, de modo que
$$
                  \sup_i (A_i-zi/n)\le\mathbb E[X(z)\mid\mathscr S].
$$
Se compara con cada fila que tenga acceso y se intersecta en las filas numerables. Por el recorte inferior en $-L$ esto acota $\|F(-z\,\mathrm{id})\|_p$ por $L+\|X(z)\|_p$. Para $z$ real arbitrario basta la estimación en cero y la constante Lipschitz $L$ como función de $z$.

Al aplicar el primer cambio de ley de (Suavizar) en el compacto fijo $[-1,1]$ a escala $nL$, el error es $\le C L^2(nL)^{-e_2}$. La variación del coeficiente browniano cuesta $\le C\sqrt L\,n^{-e_3/2}$ porque $|r_z-r|\le n^{-1/2}$. Para $0<d_*<\min(1,e_2,e_3/2)/2$, $\alpha<d_*/4$, resulta
$$
     \sup_{|z|\le1}|Q(z)-f(z)|
       \le C_p L^{-p}+C L^2 n^{-e_2}
                         +C\sqrt L n^{-e_3/2}+1/n
       \le C_\alpha n^{-d_*}
$$
tomando $p>d_*/\alpha$. Los momentos y el confinamiento de todos los órdenes de 54 se aplican antes de la variación del precio, con $w_H$ en el reloj exacto.

Elegimos para el paso pequeño $h>0$
$$
   0<b_*<\min(1/4,d_*/(2(\beta+1))),\qquad
   n=\lfloor h^{-2+2b_*}\rfloor,\qquad z_0=h\sqrt n\asymp h^{b_*}.
$$
Aquí $\beta$ es el exponente de (Radios), y tomamos también $\alpha<b_*/8$. Se tiene $n\ge h^{-1}$ para $h$ chico y $L^2 z_0=O(h^{b_*-4\alpha})$. Con $A_z=D_z^2 Q(0)$, $D_*=f''(0)$, el promedio triangular y (Error-relativo) de 54 en $z_0/2\le z\le z_0$ dan
$$
 |A_z-D_*|\le C n^{-d_*} z^{-2}
               +C e^{-d L^3}+C L^2 z_0 D_* .
$$
Por (Piso-relativo) de [55](../prueba/55_cocientes.md), $A_z\ge d z^{\beta-1}$ y $A_z=(H/w_H)D_{Hz}^2v(r)$, sin presuponer un piso para $D_*$. Al dividir los dos primeros términos por $A_z$ se obtiene costo $O(h^{d_*-(\beta+1)b_*})$ y un error menor que toda potencia de $h$. Luego
$$
       |A_z-D_*|\le C h^{e_4}(A_z+D_*),
            \qquad e_4=\min(d_*-(\beta+1)b_*,b_*-4\alpha)>0 .
$$
Así $D_*>0$ y se comparan los logaritmos de $D_s^2v(r)$ en $h/2\le s\le h$ a costo $C h^{e_4}$ porque $H/w_H$ es común. La suma diádica da el mismo orden para la cola de errores hasta el límite, uniforme en el compacto interior. Exponenciar conserva ese orden y el piso positivo. El telescopio de 55 identifica el límite con la segunda derivada continua. Usando ya las secantes a ambos lados, las segundas diferencias a paso $h$ tienen constante Lipschitz en el centro $\le C/h$. Con $h=|r-s|^{1/(1+e_4)}$ se obtiene el exponente $e_4/(1+e_4)$ para $v''$. La derivada segunda de $G$ es el negativo del recíproco de $v''$ en el precio inverso, que es localmente Lipschitz. Se concluye (Tasas-interiores).

