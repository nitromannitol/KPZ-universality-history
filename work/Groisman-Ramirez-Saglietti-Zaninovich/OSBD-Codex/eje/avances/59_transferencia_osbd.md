# Transferencia a OSBD, ambos perfiles extremos y todos los reinicios

**13 de diciembre de 2026.** Se trabaja en el tiempo original, con las marcas de las filas de llegada. El perfil plano permite iniciar en una columna intermedia. Para las omisiones iniciales grandes se agregan visitas en una extensión corta del intervalo y se usa el signo de la ordenada al origen de la recta de apoyo. Para las pequeñas se usa el campo de [58] en puntas ligeramente modificadas.

## 1. Modelo y enunciado

Sean $Q_i$, $i\in\mathbb Z$, procesos de Poisson independientes de tasa uno en la recta. En la caja entre $(u,i)$ y $(v,j)$, $u<v$, $i\le j$, se usan ambas columnas extremas y los tiempos en $[u,v)$. Antes de $u$ se inicia la caja con $h(i)=0$, $h(l)=G(l-i+1)$ para $i<l\le j$, con $-\infty\le G(k)\le0$ y $G(1)=0$. En una marca de la columna $l$ se pone
$$
               h(l)\ \leftarrow\ 1+\max(h(l),h(l-1)),
                    \qquad h(i-1)\equiv-\infty .
$$
Llamamos $B^{G,{\rm raw}}((u,i);(v,j))$ al valor en $j$ inmediatamente antes de $v$. Así $S\le G\le F$, entre la semilla con sólo la primera entrada finita y el plano de todas las entradas cero. Es la orientación original de [26, §§1–2].

Sean $K\to\infty$ real, $\ell\to\infty$, $K\le\ell^\nu$ para algún $\nu\ge1$ fijo. Tomemos $T=K\ell$, $w_K,s_K,b_\ell,c_\ell$ de [58, §1], y escalas deterministas $\tau,\sigma>0$ con $\tau/w_K\to1$, $\sigma/s_K\to1$. Para $z=(x,s;y,t)\in U$ definamos
$$
 \begin{split}
     \Phi(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
     \chi(z)&=K g(\ell)(t-s)+b_\ell\tau(y-x),\\
     B^G(z)&=\frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi(z)}
                       {\sigma}.
 \end{split}                                                     \tag{1}
$$
$g$ se define por [56, (1)–(2)] y $b_\ell$ es cualquier pendiente de apoyo determinista.

**Teorema.** En el acoplamiento de [58] con un directed landscape $\mathcal L$, para todo compacto $\mathcal C\subset U$,
$$
     \sup_{z\in\mathcal C}\ \sup_{S\le G\le F}
                  |B^G(z)-\mathcal L(z)|
                             \xrightarrow{\mathbb P}0 .          \tag{2}
$$
Los campos de la caja son admisibles simultáneamente en esos compactos para todos los índices suficientemente grandes y finitos allí con probabilidad tendiente a uno. Se incluyen los dos redondeos de los extremos de tiempo descritos abajo. Las interpolaciones multilineales de malla de paso tendiente a cero convergen en ley en $C(U)$ para toda selección medible de los perfiles, incluso dependiente de los relojes y de las puntas.

**Consecuencia puntual.** Si $k\to\infty$ es entero, $\ell=t/k\to\infty$ y $k\le\ell^\nu$ para algún grado fijo, para la altura en la columna $k$ desde la primera columna,
$$
       \frac{h_G(t,k)-k g(t/k)}{\sqrt t\,k^{-1/6}}
                                  \Longrightarrow {\rm TW}_{\rm GUE}.
                                                                    \tag{3}
$$
En los mismos relojes la diferencia entre los dos perfiles extremos, dividida por esa escala, tiende a cero en probabilidad. Ambos resultados cubren $K=T^{a+o(1)}$ y $k=t^{a+o(1)}$, respectivamente, para cada $0<a<1$ fijo. En (1) se puede usar, en particular, la convención de [26, (3)] con $\beta=1+\ell^{-1/2}$, $\tau=w_K\beta^{1/3}$, $\sigma=s_K\beta^{2/3}$, con el nuevo centro $\chi$.
## 2. Encierro determinista y redondeos

Una cadena que inicia en la columna $r$ con su altura inicial puede recoger una marca en la misma columna o avanzar de una columna a la siguiente **recogiendo una marca de la nueva columna**. Se puede dejar pasar cualquier marca. El máximo de la altura inicial más el número recogido entre las cadenas que terminan en $j$ es la altura de OSBD. En efecto se verifica por inducción sobre las marcas, en ausencia de coincidencias temporales. Al procesar una marca la opción de no tomarla nunca supera la de tomarla desde la misma columna. El valor $-\infty$ se conserva si todas las opciones tienen ese valor. Esta descripción se aplica simultáneamente a los reinicios por finitud local.

Pongamos $(u,i)=\Phi(x,s)$, $(v,j)=\Phi(y,t)$ y
$$
      M=j-i+1=K(t-s)+O(1),\qquad V=v-u=T(t-s)+\tau(y-x).
$$
Para $0\le d\le M$, sea $K[d](u',v')$ el crudo de visitas a las últimas $d$ columnas, de $j-d+1$ a $j$, en el intervalo **cerrado** $[u',v']$ de [58], y $K[0]=0$. Toda cadena de visitas completas del intervalo original se realiza desde la semilla. Una cadena no vacía que viene del plano ha recogido marcas precisamente en un sufijo de las columnas, ya que sólo puede omitir su propia columna inicial antes del primer avance y todos los avances recogen marca. La cadena vacía da a lo sumo cero.

Por ejemplo, tomemos paso de tiempo $\Delta=1$ o cualquier paso determinista $0<\Delta\le1$. Sean
$$
  u^-=\Delta\lfloor u/\Delta\rfloor,\quad u^+=u^-+\Delta,\qquad
  v^+=\Delta\lceil v/\Delta\rceil,\quad v^-=v^+-\Delta .
$$
Entonces $[u^+,v^-]\subset [u,v)\subset[u^-,v^+]$ sobre el compacto para $K$ grande, incluso cuando una punta es una marca. Por tanto
$$
    K[M](u^+,v^-)\le B^{S,{\rm raw}}\le B^{G,{\rm raw}}
         \le B^{F,{\rm raw}}\le \max_{0\le h\le M}
                                      K[M-h](u^-,v^+).          \tag{4}
$$
Se usa el mismo encierro para los reinicios con puntas interiores o exteriores redondeadas en convención semiabierta, casi seguramente pues la malla fija numerable no contiene marcas. También basta ampliar ambos redondeos en un paso para hacer estrictas todas las inclusiones. De hecho el argumento siguiente admite cualquier variación acotada de esos tiempos en los dos lados de (4). La longitud de malla no se paga contando las marcas, y no se elimina ninguna de una cadena a la que todavía se le exigen visitas.

En lo que sigue se trabaja con divisor $s_K$. Usamos la notación $O_{\mathcal C}$ para constantes que admiten dependencia del compacto. Para $u',v'$ como en ambos lados de (4),
$$
   c_\ell(M-h)+b_\ell(v'-u')-\chi(z)
       =-c_\ell h +O_{\mathcal C}(\sqrt\ell+1) .                 \tag{5}
$$
En efecto el costo del redondeo de filas, incluida la fila adicional, es $c_\ell(M-K(t-s))$ y el de las puntas de tiempo es $O(|b_\ell|)$. Se aplica [57, (2)], en particular $c_\ell>0$. El término de error de (5) es $o(s_K)$.
## 3. Los sufijos que omiten pocas columnas

Sea $0\le h\le K^{1/2}$, $d=M-h$ y $l=j-d=i-1+h$. Tomemos en (1) de [58] las puntas
$$
      p'=\left(\frac{u'-l\ell}{w_K},\frac{l+1/2}{K}\right),
       \qquad q'=\left(\frac{v'-j\ell}{w_K},\frac{j+1/2}{K}\right).
$$
Sus imágenes físicas en [58] son exactamente los tiempos $u',v'$ y las filas $(l,j]$. La distancia de $(p';q')$ a $z$ es a lo sumo
$$
 C_{\mathcal C}\left(
   |\tau/w_K-1|+(1+h)K^{-2/3}+1/w_K+(1+h)/K\right)=o(1).
$$
En particular permanece en un compacto ampliado de $U$. Usando [58, (2)] en ese compacto, la continuidad de $\mathcal L$ y (5), se obtiene uniformemente en $z,h$ y los dos redondeos
$$
  \frac{K[M-h](u',v')-\chi(z)}{s_K}
       =\mathcal L(z)-\frac{c_\ell h}{s_K}+o_{\mathbb P}(1).     \tag{6}
$$
Se trata de una estimación simultánea en las coordenadas, así que puede aplicarse incluso si el sufijo se elige con los relojes. Para $h=0$ da en particular el límite del lado inferior de (4).

## 4. Cota por una recta de apoyo en ventanas de duración variable

Precisamos un corolario de [57]–[58]. Sea $d\asymp K$ una altura entera, $\mu\asymp\ell$, $u_0$ un origen determinista y
$$
                |u'-u_0|,\ |v'-u_0-d\mu|\le C w_K .
$$
En esas ventanas, con $V'=v'-u'$ y $K_d^{\rm raw}$ el núcleo sobre cualquier banda determinista de $d$ filas, se tiene, para cada $q\ge1$ fijo,
$$
 \left\|\sup_{u',v'}
      \left(\frac{K_d^{\rm raw}(u',v')-c_\ell d-b_\ell V'}{s_K}\right)_+
                                  \right\|_{L^q}\le C_q.        \tag{7}
$$
Las constantes dependen de los topes de comparabilidad, del ancho $C$ y del exponente fijo de crecimiento. En inviabilidad la parte positiva se define como cero.

Por [58, (3)] con parámetro de pendiente $\mu$ y altura $d$, trasladando el origen, vale la cota con centro $d g(\mu)+b_\mu(V'-d\mu)$ para una pendiente de apoyo determinista $b_\mu$. Las unidades en altura y espacio son comparables con $s_K,w_K$. Uniformemente se cumple
$$
        d g(\mu)+b_\mu(V'-d\mu)
                      \le d g(V'/d)+C s_K
                      \le c_\ell d+b_\ell V'+C s_K .             \tag{8}
$$
La segunda desigualdad es la de apoyo global en $\ell$. Para la primera tomamos [57] con parámetro de crecimiento $\mu$, que puede variar en un compacto de $(0,\infty)$ por $\ell$, y con grado fijo aumentado si hace falta. Tanto $\mu$ como $V'/d$ son pendientes del intervalo de [57, §1] para $d$ grande porque $V'/d=\mu(1+O(d^{-1/3}))$. Por [57, (1)] podemos sustituir las alturas de forma y la pendiente de apoyo por los correspondientes centros de [55] con error $o(s_K)$. Para $d\ge m_0(\mu)$ sirve [43, (4)] con desplazamiento acotado. Para $d<m_0(\mu)$ es la misma resta exacta de las tangentes de la referencia sin error de correctores. Se obtiene (8), luego (7). Así evitamos pagar globalmente la variación de la pendiente de apoyo entre dos razones de aspecto separadas.
## 5. Exclusión de las omisiones grandes

Pongamos $L=\ell^{1/4}$. En toda la ventana física necesaria, ampliada en tiempo por $C_{\mathcal C} K L+10$ en ambos sentidos, con probabilidad tendiente a uno todo intervalo de longitud $L$ en cada fila contiene una marca en su interior. Basta una malla entera con intervalos interiores de longitud $\ge L/2$ y usar el crecimiento polinómico fijo de la ventana. En este evento consideremos $h>K^{1/2}$, $h\le M$, y pongamos
$$
       r=\lfloor h/2\rfloor,\qquad d=M-h+r,\qquad
                  \widetilde u=u^--r L,\qquad \widetilde v=v^+ .
$$
Se tiene $d\asymp_{\mathcal C} K$ y se pueden anteponer $r$ visitas en filas consecutivas a toda cadena del sufijo de $M-h$ columnas, una marca interior en cada intervalo anterior de longitud $L$ en el orden correspondiente. Esto incluye el sufijo vacío. De aquí
$$
           K[M-h](u^-,v^+)\le K[d](\widetilde u,\widetilde v).
$$
Podemos omitir la ganancia de las nuevas marcas. Esta construcción sólo da una desigualdad, por lo que no requiere independencia entre el óptimo inicial y los intervalos añadidos.

Para cada terna de enteros $i,j,h$ usemos (7) con
$$
                    u_0=i\ell-rL,\qquad
                    \mu=(M\ell+rL)/d .
$$
Son parámetros deterministas en el ensayo de esa terna y $\mu\asymp\ell$ uniformemente. Se tiene $u_0+d\mu=(j+1)\ell$, de modo que para todas las puntas del compacto que producen esa terna se cumplen las condiciones de ventana de §4, con los dos errores espaciales $\le C_{\mathcal C}w_K$. También lo hacen si se cambian los redondeos por otros de error acotado. Hay $O_{\mathcal C}(K^3)$ ternas. Usando $q>48$ en (7), por Markov salvo fallo de probabilidad tendiente a cero se tiene simultáneamente
$$
       K[d](\widetilde u,\widetilde v)
                     \le c_\ell d+b_\ell(\widetilde v-\widetilde u)
                                                   +s_K K^{1/12}.
$$
Al restar $\chi(z)$ y aplicar (5) resulta
$$
   K[M-h](u^-,v^+)-\chi(z)
        \le -c_\ell(h-r)+b_\ell r L + O_{\mathcal C}(\sqrt\ell+1)
                                              +s_K K^{1/12}.
$$
El lado derecho dividido por $s_K$ tiende a $-\infty$ uniformemente, ya que $h-r\ge h/2$, $b_\ell\le2$, $L=o(\sqrt\ell)$, $c_\ell\sim\sqrt\ell$ y $h/K^{1/3}>K^{1/6}$. Quedan excluidas las omisiones grandes. La estimación conserva su fuerza para $K$ de crecimiento lento, al haber unido sólo un polinomio en $K$ de ensayos de (7).
## 6. Ley conjunta, perfiles y una altura

Por (4), (6) y §5 el límite es el mismo para semilla y plano, simultáneamente en el compacto, pues $\mathcal L$ tiene norma finita allí casi seguramente y $c_\ell>0$. La monotonía encierra toda elección de perfil, incluso con un perfil distinto en cada punto de evaluación. Esto demuestra (2) con $s_K$. Multiplicando por $s_K/\sigma\to1$ se obtiene (2) en la convención de (1).

El supremo sobre los perfiles en (2) se reduce al mayor de los errores para $S,F$. Las evaluaciones de estos dos campos son conjuntamente medibles en parámetros y relojes, por el algoritmo de marcas en la caja con sus convenciones en las puntas. El resto de las cuestiones de medibilidad y de interpolación se tratan como en [58, §5]. Concretamente, sobre un compacto ampliado, con probabilidad tendiente a uno todos los vértices son simultáneamente finitos para todo perfil. Sólo allí se emplea la monotonía para las interpolaciones, que fuera de ese evento podrían perder el orden al sustituir los valores no finitos por cero. La diferencia con el campo crudo sobre el compacto original tiende a cero en probabilidad, por (2) en el ampliado y la continuidad uniforme del límite allí. Las interpolaciones convergen en ley en $C(U)$ por agotamiento por compactos. Si las elecciones medibles de perfiles usan además otra fuente de información, basta comparar sus interpolaciones con las de la semilla en la ley original en los vértices. La diferencia está dominada por la de los extremos en el evento de finitud común. Así no hay que reconstruir en el acoplamiento información adicional a los relojes.

Para (3) se toman $K=k$, $T=t$, $\ell=t/k$, $\tau=w_K$ y $\sigma=s_K$. Tras trasladar las columnas a $0,\ldots,k-1$ usamos los puntos $(0,0)$ y $(\ell/w_K,(k-1)/k)$. La imagen física es exactamente $(0,0)$ y $(t,k-1)$ y el centro es
$$
           (k-1)g(\ell)+b_\ell\ell=k g(\ell)-c_\ell .
$$
Por (2), $c_\ell/s_K\to0$ y la continuidad de $\mathcal L$, el límite es $\mathcal L(0,0;0,1)$, de ley Tracy–Widom GUE por la normalización de [Dauvergne, Ortmann y Virág, Defs. 1.2 y 1.4 y §2](https://arxiv.org/pdf/1812.00309). Las dos alturas extremas convergen juntas a la **misma** variable y su diferencia normalizada tiende a cero en probabilidad en la ley gráfica. No se afirma integrabilidad de la altura de la semilla en caso de inviabilidad.

Si $K=T^{a+o(1)}$ con $0<a<1$ fijo, entonces $\ell\to\infty$ y $K=\ell^{a/(1-a)+o(1)}$, por lo que se puede fijar un grado $\nu$ suficientemente grande. La misma cuenta vale para $k$ y $t$. El argumento no da uniformidad en grados que divergen con $\ell$ ni cubre pendiente temporal acotada.
