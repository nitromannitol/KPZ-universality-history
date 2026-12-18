# Casi media potencia en la comparación de esperanzas

**13 de diciembre de 2026.** Ajustamos los parámetros de [44]–[55] usando [71] en la base. Las alturas auxiliares y las ventanas de cortes crecerán como potencias muy chicas de la pendiente temporal. Para conservar el cierre a diámetros grandes se aumenta el exponente de crecimiento del ensayo básico. El número de subfranjas en el paso compacto se fija después de esos cambios.

## 1. Resultado cuantitativo

Las conclusiones de [64, (1)–(6)], [66, (1)–(6)] y [67, (1), (5)–(7)] se mantienen para **todo**
$$
                          0<\gamma<1/2.                          \tag{1}
$$
En particular si $k\le\ell^\nu$ con $\nu\ge1$ fijo y $\ell=t/k$ suficientemente grande, para $S\le G\le F$ y $F_2$ la función de distribución GUE de Tracy–Widom,
$$
 \sup_{v\in\mathbb R}\left|
     \Pr\!\left\{\frac{h_G(t,k)-k g(\ell)}
                 {\sqrt\ell\, k^{1/3}}\le v\right\}-F_2(v)\right|
        \le C_{\nu,\epsilon}\big(\ell^{-1/4+\epsilon}+k^{-2/3}\big)
                   \qquad(\epsilon>0).                          \tag{2}
$$
El perfil de OSBD puede seleccionarse según los relojes. El límite con $k=t^{a+o(1)}$ tiene así error de distribución $O_\delta(t^{-\delta})$ para cada $0<\delta<\min((1-a)/4,2a/3)$. Para las medias y los momentos de las dos partes de la variable normalizada con piso cero en crudo, la primera potencia en (2) mejora a $\ell^{-1/2+\epsilon}$ a todo orden fijo $\ge1$. Las tasas de variación de [65] son sólo de la referencia. Los teoremas cualitativos del campo no exigen la nueva elección de exponentes.

## 2. Dos parámetros de tamaño

Basta demostrar las estimaciones con exponentes que tiendan a $1/2$. Fijemos un entero $J\ge2$ y escribamos
$$
                r=\ell^{1/J},\qquad N=J\nu,\qquad
                       r^N=\ell^\nu .
$$
Se distinguen los dos usos de $\ell$ en [44]–[55].

* En la pendiente física, en $s_m=\sqrt\lambda m^{1/3}$, $w_m=2\lambda m^{2/3}$, en las tangentes y en los cocientes de pendientes se mantiene $\lambda\asymp\ell=r^J$. Se conserva también el piso $-\ell^{10+4\nu}$ en la altura cruda. Toda ventana polinómica en $\ell$ es polinómica en $r$, y lo mismo ocurre con las cotas gruesas de momentos por conteos y piso. Una excepción de potencia arbitraria en $r$ sigue siéndolo en $\ell$ por tener $J$ fijo.
* Los exponentes para ventanas de cortes, alturas auxiliares y márgenes relativos se aplican a $r$. En particular
$$
 \begin{split}
   m_0&=\lceil r^{1/50}\rceil,\quad m_b=\lfloor r^{1/20}\rfloor,\quad
        r_0=r^{-1/1000},\\
   J_m&=\ell[1/2+r_0\log(m/m_0),\ 2-r_0\log(m/m_0)],\\
   R_c&=r^{1/10^6},\qquad R_e=r^{1/10000},\qquad W=r^{1/20000},\\
   d_*&=\lceil r^{1/200}\rceil,\qquad d_{**}=\lceil r^{1/100}\rceil .
 \end{split}                                                       \tag{3}
$$
Aquí $r^{1/10^6}$ significa $r^{1/1000000}$. En [48] se usa el límite de $r^{1/60000}$ para los tamaños de las listas y los cocientes de alturas que allí se restringen. Los parámetros locales de radio también llamados $r$ en otros capítulos son variables de ensayo, distintas del $r$ de (3).

En vez del primer término de [44, (1)] y el valor de $p$ de [55], usaremos
$$
   \xi=\frac1{2000N},\qquad p=10^6 J,\qquad
              e_m=r^{-J/2+1/4}m^\xi .                          \tag{4}
$$
En toda la inducción se tiene
$$
 \begin{split}
  r^{-J/2+1/4}\le e_m
      &\le r^{-J/2+1/4+1/2000}
          \le r^{-J/3},\\
  e_m R_c^p&\ge r^{J/2+1/4},\qquad e_m R_e=o(1).
 \end{split}                                                       \tag{5}
$$
El primer renglón usa $J\ge2$. En particular $e_m$ admite una cota inferior por una potencia fija de $r$ para retirar fallos arbitrarios. La razón entre tamaños sigue siendo $e_i/e_m=(i/m)^\xi$. Usamos [55, §2] con los cambios (3)–(4), es decir
$$
  \eta=\sigma=\xi/(10^4 p),\quad \alpha=1/(100p),\quad
  \rho=\eta/100,\quad \rho_0=\rho/2,\quad
  h=\left\lceil 10^5(p+10)/\min(\sigma,\alpha)\right\rceil .
$$
Se mantienen las reglas de elección de $H_*$, los umbrales de contacto y todos los órdenes auxiliares. Cada uno es finito y anterior al límite de $r$.

Afirmamos que [55, §1] vale con las sustituciones indicadas, entendiendo en (1) de ese teorema el nuevo $p$. Para verificarlo detallamos los usos de los tamaños que cambian.

## 3. Base y estimaciones de una sola ley

En [44, §3] se reemplaza (4) por [71, (4)]. En duración comparable con $d\ell$, hasta $m_b$ inclusive, [71, (5)] acota la norma de la diferencia de los dos núcleos, con fallo de potencia arbitraria, por
$$
       C_A r^{-J/2+1/12}\log^{11}(2+r)
                              =o(r^{-J/2+1/8}).
$$
Esto vale asimismo en media y en cualquier norma de orden fijo para la versión con piso negativo, pagando los fallos por momentos polinómicos. Hasta $m_b$ se conservan los dos coeficientes de la tangente browniana. La referencia en [44, §4] sólo requiere duraciones en cartas de pendiente comparable y $R_e^3m_0^{-1/3}=o(1)$ al aproximar su parábola. En [44, §4.1] la longitud $T=\ell^{21/20}\log^2\ell$ aún domina las duraciones nominales de la base. Para tiempos hasta $T$ el último error de (6c) se reemplaza por $C_A d\log^{11}(2+\ell)$, que se absorbe en $\sqrt\ell\,d^{1/3}$ pues $d\le r^{1/20}$. La prueba para tiempos mayores por Chernoff es la misma. Se obtienen así (6a) y (6b) de [44] con el factor físico $\sqrt\ell$.

Para [44, §5] tomemos $D<r^\zeta$ con $\zeta=1/(100(h+1))$. El lado derecho exigido en [39, (1)] con $C_*=2$ es al menos $2^{1-h}r^{-J/2+1/4-\zeta h}$, que domina el costo de comparación anterior incluso con un factor constante. Para $D\ge r^\zeta$ las colas de cualquier orden fijo por unión de cajas y el radio polilogarítmico de las trayectorias de la base dan excepciones de potencia arbitraria en $r$, exactamente como en [44, §5]. Comparan con un lado derecho al menos de potencia inversa fija porque $D\le R_e^2$. En (7)–(9) de [44] se usa $r^{-1/200}$ como error relativo, pues $m_0^{-1/3}=O(r^{-1/150})$ y $m_b^{-2/3}$ por todo polilogaritmo es $o(r^{-1/200})$. En (7) la razón de escala empleada al medir $U_m,V_m$ sigue conteniendo $\sqrt\ell$.

En [45, §§1–4] se tiene $r_0^2m_0^{2/3}$ mayor que todo polilogaritmo y $r^{-1/200}=o(r_0^2)$. Así [44, (8)–(9)] cubre la misma zona de colas grandes. Se elige el extremo polinómico superior en los niveles de cola mayor que los tamaños del piso y de las cuentas en las nuevas unidades. En el extremo acotado la transferencia usa $e_d C(u_0)^p=o(1)$ para cada $u_0$ fijo antes del límite. En la base a todo nivel se puede usar el nuevo acoplamiento en toda la duración abarcada. Los cambios de pendiente son relativos a $\ell$, con margen $c\ell r_0$ al pasar a una fracción de altura separada de uno. Por eso las diferencias de centros de [43, (3)–(4)] y la recurrencia de colas conservan sus pruebas. En el paso a ventanas de tamaño $R_e$ se tiene $R_e m_0^{-1/3}=o(r_0)$ y $e_d R_e=o(1)$.

En [46, §§3–5] el acoplamiento para los nodos de altura menor o igual que $m_b$, incluso bajo $m_0$, sigue teniendo error $o(1)$ en unidades propias. En la subdivisión se toma $\beta<\min(\zeta,10^{-5}/N)$ donde $\zeta$ es el exponente de regularidad de ese capítulo. Los factores $2^{k\beta}$ son $\le C r^{1/100000}$. En particular
$$
  r^{1/10000+1/100000}d_*^{-1/3}=o(r_0),
       \qquad d_*=o(d_{**}^{2/3}),\qquad d_{**}=o(m_0).
$$
Se mantiene el dominio de pendientes en los ensayos y el costo de detener las particiones. [47] usa las mismas estimaciones con parámetros de oscilación fijados antes del límite y las entradas de [28]–[29]. En particular no le hace falta una velocidad para la compacidad en variación total.
## 4. Ventanas y sustituciones

Verificamos los pasos que podrían limitar el nuevo $p$ o exigir un error mayor.

1. En [48, (1)] la cota de la mayor razón de alturas es $\kappa\le r^{1/60000}$. Se tiene $8W\kappa^{2/3}\le R_e$ y $W^{\rho_0}\kappa=o(W^2)$, por (3). El primer control de productos deja un error de potencia arbitraria en $r$ y se puede llevar por debajo de $e_t$ por cualquier potencia inversa fijada, por (5). La reducción posterior por [48, (7)–(8)] conserva el factor $e_t$ porque $(1-2p+(1-2\rho)h)/3>1$ y los órdenes de momentos usados en las excepciones se eligen después de $p,h$.
2. En [49] se tiene $p\ge10000$ y $h\ge100(p+1)$. Para $R\ge R_c$ se cumple $e_m R_c^p\gg R_e^{\rho_0}$ por (5). Para $R\le R_c$ el número de subdivisiones es fijo antes del límite, y la prueba usa [48] con el mismo $p$ tanto en la hipótesis como en la conclusión. La relación de los errores es exactamente la de [44]. Todas las absorciones por una potencia de la desventaja se conservan con $h$ como en §2. En [50] los errores de potencia arbitraria se hacen $o(e_t)$ y el paso de alturas de [43] usa $\xi<1/3$. Los coeficientes se eligen en el orden de [55, §2].
3. En [51, §§2–3] siguen siendo válidas las cotas de altura de las piezas, pues $12/10^6<1/60000$, $1/20-12/10^6>1/50$ y $9/10^6<1/10000$. Se mantienen $D=R^{1/20}$, $\delta=1/200$ y las otras potencias del radio $R$ de [51]. En [51, (9)] se necesita controlar $e_L(C R^\delta)^p/u$ con $u=C'R^{-1/5}$. Ahora, para $R\le R_c$,
$$
         e_L\le r^{-J/3}\le R^{-10^6 J/3},
                    \qquad \delta p+1/5=5000 J+1/5<10^6 J/3.
$$
Así el segundo término de aquella cota tiende a cero con $R$ uniformemente en $r$ y también el primero porque $2\delta<2/25$. Las cotas restantes requieren $p-(2-\rho)h<-100$, $9p-(1/20-9\rho)h<-100$ y $21+3p/4<p$, que se cumplen. En particular la prueba que usaba $p=10000$ funciona aquí con el valor mayor porque la comparación de intervalos usa simultáneamente el nuevo $e_L$.
4. En [52]–[54] se cumplen $\alpha<1/(48p)$, $\rho<\alpha/6$, $h\alpha\ge20(p+2)$ y $h\sigma\ge100(p+10)$. El centro auxiliar de [54, §2] cambia la parte izquierda de [44, (7)] en $O_n(e_m m^{-1/3})=o(r^{-1/200})$ y se conserva $e_m R_e=o(1)$. En el paso de altura sólo se piden $n,\omega$ fijos antes de tomar el límite, con las constantes de [41]–[42] para este $p$ fijo. En particular la pequeñez de $e_m$ permite primero todas las aplicaciones de [36, §6] y la comparación cualitativa de [28]–[29] se multiplica por la distancia de otra pieza. El uso de [54, (6)–(7)] conserva las ganancias, pues
$$
          (4p+3)\eta<\xi,\quad
          (2p+1+20/3)\eta<\xi,\quad 6p\alpha<1/4.
$$
Las potencias de los errores absolutos se eligen mayores que $J/2$ más los costos polinómicos del producto antes de tomar $r\to\infty$. Los términos $o(e_m)$ obtenidos al dejar las proporciones fijas siguen siendo relativos al nuevo $e_m$.

Con esto se aplica de nuevo el argumento de primera altura con falla de [55, §3], incluidas las pruebas a alturas menores sobre los intervalos completos $J_d$. Queda probada la afirmación al final de §2. También siguen valiendo las diferencias de medias de [55, (3)–(4)] con esos mismos coeficientes y errores. Las modificaciones del modelo sin obligatoriedad de visitas de [67, §3] se verifican sin cambios, pues [71, (4)] ya vale para el libre.

## 5. Paso a la forma y a las tasas

Para $d\le\ell^\nu$ se aplica lo anterior con $\nu+3$ en lugar de $\nu$ y el mismo $J$. El bloque de comparación de [57, §§2–4] conserva la altura $q=\lfloor\ell^{\nu+2}\rfloor$ y el grado físico de sus ventanas. Para evitar confusión, en esos apartados $q$ no es un orden de momento. La cota [44, (8)] vale para toda duración. El umbral $r_0$ al usarla en [45, §2] y [46, §3] se reemplaza por el de (3) y su cuadrado sigue venciendo al error relativo $r^{-1/200}$. En [57, §2] la separación relativa es incluso constante. En la estimación de [57, (4)] los costos de la unión en duraciones y de los supremos fuera de la ventana central son polinómicos en $\ell$ y las excepciones siguen siendo de potencia arbitraria en esa variable. [57, (6)] da pues de nuevo la cota $C_\beta\ell^\beta$ con $\beta=1/10$ admisible. Tanto para [57, (8)] como para el refuerzo de pendientes de [60, (1)] los errores adicionales son
$$
       O\!\left(\ell^{1/10}(d/q)^{2/3}
                 +\ell^{1/10}(d/q)^{1/3}\right)
         =O(\ell^{-17/30})=o(\ell^{-1/2}) .
$$
Se absorben por (5), que da $e_d\ge\ell^{-1/2}$, extendiendo a $d<m_0$ con $\widetilde e_d=e_{m_0}$. La cota inferior en el libre se obtiene igual que en [67, §3]. Se concluyen [60, (1)] y [67, (4)] con los centros y errores nuevos.

Finalmente
$$
           \widetilde e_d\le\ell^{-\gamma_J},\qquad
             \gamma_J=\tfrac12-\frac{1/4+1/2000}{J}.
$$
Si $0<\gamma<1/2$ se elige $J$ fijo con $\gamma_J>\gamma$. En [64, §1] se elige el grado $\nu$ suficientemente grande para las alturas auxiliares de (4) de ese capítulo y se utiliza la nueva cota en esas alturas. La antigua condición sobre $\nu$ que contenía $1/500-\gamma$ se reemplaza por $\gamma_J>\gamma$. La prueba de [64, §§2–3] sigue siendo determinista.

Para [66, §3] se hace lo mismo en todas las alturas. Bajo $m_0$ se usa [71, (5)] en lugar de [44, (4)] con el mismo margen de §3 de esta nota. En [61, §2] se conserva la prueba independiente con su altura de bloque física $\lfloor\ell^{1/20}\rfloor$, lo que mantiene el error relativo de allí. El cambio de perfil o convención por [61] cuesta a lo sumo $C\Lambda/s_d=O(\ell^{-\gamma})$ en esperanza del supremo. Los argumentos para los momentos en [66, §4] usan un $\gamma'$ estrictamente intermedio entre $\gamma$ y $\gamma_J$. Las mismas sustituciones bajo $m_0$ sirven para las dos medias de [66, §5] y [67, §4]. En pendientes comparables se puede tomar el parámetro físico de tamaño igual a $\lambda$ y aumentar el grado de altura por una constante como allí. Se obtienen (1) y (2) de esta nota y las demás afirmaciones. La elección de $J$ no se hace depender de $\ell$ y no se obtiene el extremo $\gamma=1/2$.
