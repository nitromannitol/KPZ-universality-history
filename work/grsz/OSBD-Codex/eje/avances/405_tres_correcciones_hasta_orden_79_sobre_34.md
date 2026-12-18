# Tres correcciones hasta orden 79 sobre 34

**15 de diciembre de 2026. Objetivo A.** Las nuevas estimaciones [400]–[404] permiten rehacer el balance de [392]. El costo crítico de la pareja que cruza una división se cobra ahora sólo al completar los bloques más altos. En la última parte de las alturas basta usar la disjunción necesaria para la resta de dos interacciones. El nuevo límite del cálculo proviene de la malla y del residuo cuando $H$ es comparable a $\ell$.

## 1. Resultado y árbol

Para la forma física por columna de [56] con el centro explícito de [161, §1] y el grupo de [265, (1)], uniformemente en los intervalos deterministas $U$ de esa nota, para todo $\epsilon>0$,
$$
 \boxed{\begin{aligned}
     g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                                         -c_{\rm fis}/\ell^2 ,\\
     |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                          &\le C_\epsilon\ell^{-79/34+\epsilon}.
 \end{aligned}}                                                     \tag{1}
$$
Se admite $0<a<72/89$ fijo con esas tres correcciones en la altura y en las cartas del campo de [375, §5].

Usamos $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno con duración $M\ell$, la convención de anulación conjunta de [117] y el bloque de $R_*=2^{\lfloor5\log_2\ell\rfloor}$ filas de [392, §1], centrado en un intervalo de [265]. En el árbol diádico de [400, §3] tomamos
$$
 \begin{gathered}
     \Gamma=25/51,\quad q=11/6+\Gamma=79/34,\qquad
           P_H=H\ell^{-q},\qquad q_h=h/\ell,\quad s_h=\sqrt\ell\,h^{1/3},\\
       H_0=2^{\lfloor(1-3\Gamma/2)\log_2\ell\rfloor},
       \qquad R_{\rm alto}=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor}.
 \end{gathered}
$$
El precio por fila al aproximar la pérdida $v(\ell)$ con la suma de medias de costos a altura $R_{\rm alto}$ dividida por $R_*$ es $1/(\ell s_{R_{\rm alto}})\asymp\ell^{-q}$ a pérdidas arbitrarias por [340, (3)]. El precio de hojas y parejas en [400, §3] también queda cubierto. Probaremos para cada padre de tamaño $2H_0\le H\le R_{\rm alto}$ con hijos $A_1,A_2$, $r_*=\max A_1$, para todo $\alpha>0$,
$$
            |\mathbb E(\delta(A_1,A_2)-Z_{r_*})|
                                  \le C_\alpha\ell^\alpha P_H .     \tag{2}
$$
Fijamos
$$
 \begin{gathered}
       x=\log_\ell H-1\in(-25/34,25/17],\qquad
       y=3(x-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,\\
       u=\min(x,0),\qquad p=\max(x,0)/2,\qquad Q_H=\ell^u .
 \end{gathered}
$$
Por [129, (3)] hay tres interacciones de grupos separados con signos $+,+,-$, y una esquina con signo positivo. Para $x\le0$ la esquina menos la pareja se trata por [400, (3)] y su §3. Para $x>0$ se puede pagar la pareja por separado. Hasta $x=99/100$ inclusive se aplica a la esquina [252, (2)] como en [392, §1] con $\zeta=1/100$, $\iota=1/1000$. De ahí hasta $x=25/17$ aplicamos [403, (2)] con $\rho=3/4$, $\eta=\gamma=1/1000$, posible porque $1+25/17<2+2\rho/3-\eta$. El término $\ell^{-5/2} l^{5/3}$ tiene potencia relativa $5y/3-x+\Gamma=0$. Las otras potencias relativas en los dos tramos positivos son a lo sumo
$$
       -2+2\iota+5/6+\Gamma<0,\qquad
       -2+2\gamma+2\rho+5/6+\Gamma-99/100<0 ,
$$
respectivamente. Falta la cota para los tres pares separados.

## 2. Geometría determinista y pasos

En cada uno de los tres pares $A,J$ las longitudes están en $[7H/16,H/2]$ y el hueco inicial mide $l$ o $2l$. Elegimos $f$ en el centro del hueco utilizado, con redondeo inferior, y $m\asymp\ell^{1+Y}$ filas libres a cada lado. Los extremos lejanos quedan a distancia $\le2H$. En cada resta $f$ y $m$ son comunes a ambos términos. Usamos los siguientes casos, ensayando ambas reglas en los extremos de transición.

* **Baja, $x\le-4/11$.** Directamente usamos el hueco inicial, $m=\lfloor l/4\rfloor$, $Y=y$.
* **Etapas y alejada, $-4/11\le x\le3/10$.** Tomamos $Y_*=u-1/200$. Se tiene $-13/25<y<Y_*<u$ con márgenes fijos. Aplicamos [374, (2)] con las retiradas de [392, §2] desde $R_0=l$ hasta el último $R_j=2^j l\le\ell^{1+Y_*}/16$. Cada vez se quitan las $R_j$ filas finales del grupo izquierdo restante. Para la resta se usa el hueco anterior a esa retirada, de ancho $R_j$ o $R_j+l$, con $m=\lfloor R_j/4\rfloor$ y $Y=y+j\log_\ell 2$. Para el par alejado final se usa el hueco final con $m$ la cuarta parte entera de la última longitud retirada y $Y=Y_*$.
* **Resta y alejada altas, $x\ge3/10$.** Se retiran de una vez las $R=\lfloor\ell^{1+y+\lambda_*}/16\rfloor$ filas finales del grupo izquierdo, donde
$$
   \lambda_*=
      \begin{cases}
         3/25,&3/10\le x\le2/5,\\
         1/5,&2/5\le x\le25/17 .
      \end{cases}
$$
Se tiene $0<y+\lambda_*<x$ con márgenes fijos. Para la resta se usa el hueco inicial con $m=\lfloor l/4\rfloor$, $Y=y$. Para la alejada se usa el hueco final con $m=\lfloor R/4\rfloor$, $Y=y+\lambda_*$.

En las dos reglas de retirada se han quitado en total $o(H)$ filas y los grupos finales aún tienen longitudes en $[H/4,H]$. La condición de distancia a la frontera de [389] en las etapas vale con $f-\max A\le2R_j$ para el grupo que se va a acortar.

Denotamos por $g_*$ la potencia ahorrada en la malla,
$$
  g_*=
     \begin{cases}
          p,&\text{restas de las etapas},\\
          (x-y-\lambda_*)/2,&\text{resta alta},\\
          0,&\text{demás términos}.
     \end{cases}
$$
Usamos $b=\lceil\ell^\xi\rceil=B$ y cargos nulos para $x\le0$. Para $x>0$ tomamos $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$ y $B=b+\lceil C(1+q_H)\rceil$ con $C$ suficientemente grande. En las etapas positivas y su par alejado se usan los cargos de [126, §4] con [138, §1], iguales en ambos términos de cada resta. En los dos problemas de la zona alta usamos [340, §4] y [373, §§2–3].

Salvo en la **resta alta para $x\ge23/17$**, que estimaremos sin malla, tomamos orden $n=64$ y las potencias
$$
 \begin{gathered}
   \sigma=5/6+Y/3,\qquad \Delta=\Gamma+u-Y/3,\qquad
        a_d=(\Delta-g_*)/4,\quad a_e=1/10,\\
       D=\sigma-a_d,\qquad z=p+5/6+x/3-2D,\qquad
                d=s_m\ell^{-a_d-\theta},\quad e=s_m\ell^{-a_e}.
 \end{gathered}
$$
La malla de $e$ sólo se necesita para las interacciones **que no son restas altas** en
$$
                  -8/17=1-3\Gamma\le x\le6\Gamma-2=16/17.          \tag{3}
$$
Para $\theta,\xi>0$ suficientemente pequeños las hipótesis de los pasos de §3 se cumplen con márgenes de potencia. En efecto se verifican las siguientes desigualdades antes de esas pérdidas, por los cálculos afines de §4,
$$
 \begin{gathered}
    1+Y>1/4,\quad Y\le x,\qquad 3(1+Y)\ge 1+x+1/2\quad (x\le0),\\
    a_d\ge0,\qquad z\le-1/51,\qquad D>\max(1/2,p).
 \end{gathered}
$$
En los usos de $e$ se cumple $\sigma-a_e>\max(1/2,p)$. Para la baja en (3), las etapas y su par alejado se tiene además $\min(D,\sigma-a_e)>\max(1/2,2p)$ y $Y<1/5$. Así se admiten topes $B$ en esa parte. En la zona alta se trabaja con el pago en la entrada, $B=o(s_M)$ y margen de los pasos sobre $2b$. Para la resta sin malla se tiene $\sigma>p$.

## 3. Costos

En todo lo que sigue se acota el módulo de una media y los precios admiten pérdidas arbitrarias de potencia. Sea
$$
   L_H=b^2 Q_H^2/s_m,\qquad T_d=b s_H/d^2,\qquad
   T'_e=s_H/e^2,\qquad W_H=q_H Q_H H^{-1/3}b/s_H .
$$
Para las interacciones con malla distintas de la resta alta partimos de [392, (4)],
$$
 \begin{aligned}
  &T_d(d/s_m+T_d) q_H(Q_H H^{-2/3}+1/s_H)\\
  &\qquad+\ell^{-g_*} L_H\{(d/s_m)^4+b/d+T_d^n\}+W_H .            \tag{4}
 \end{aligned}
$$
Para la baja y los pares alejados con $x\le0$ es [348, (7)], para el alejado de las etapas con $x>0$ es [156, (1)] con [346, (6)] en el primer orden. Para el alejado alto se usa [340, (4)] con la misma mejora de las sumas simples por [346, (6)]. La regla de pago anterior a la banda verifica [338, §1] como en [340, §4]. Los cambios en (4) son los siguientes.

**Etapas.** En las restas de las etapas se usa [389, (1)], con la sustitución únicamente en el producto $T_d(d/s_m) q_H Q_H H^{-2/3}$,
$$
                        Q_H\ \longmapsto\
                \ell^{-p+\min(0,(x+2Y)/3)} .                       \tag{5}
$$
Se conserva $\ell^{-p}$ en el costo de malla y se puede soltar en el producto con $1/s_H$. La razón de amplitudes es de orden $\ell^{-p}$ pues $R_j\le\ell$. El soporte que se usa en (5) es $\min(1,q_H(R_j/H)^{2/3})$.

Para $0<x\le3/10$ se tiene $y>-2/5$ con margen y rigen las hipótesis de [389]. Para $-4/11\le x\le0$ basta la extensión del punto 3 de [392, §3] con $H\ge\ell^{63/100}$ y $R_j\ge m\ge\ell^{12/25}$. La justificamos. El presupuesto de todo el prefijo de [389, §2] sigue cubierto por $\ell^{9/20}$ y la duración en las subbandas desde $\ell^{1/30}$ por [08, (2)]. La prueba para filas a distancia $>\ell^{1/20}$ de la última exigencia admite las mismas bandas de radio $\ge\ell^{1/30}$ pues $m\ge\ell^{12/25}$. Cerca de ella se usa el déficit local $\ell^{1/10}$ en la banda de radio $\lfloor R_j/40\rfloor$ por [138, (1)], pues $R_j\le\ell$. El precio adicional de esta parte en [389, §2] es $\le C\ell^{1/20+4/10}/R_j\le C\ell^{-3/100}$. Para las listas con déficit $K s_H$ de esa sección, $K$ polilogarítmico, [119, (3)] sólo requiere una potencia de margen de $H$ en la raíz. En [389, §3] se mantiene $m\le R_j\le H$ y en ambas escalas valen [338] y [346] con los pasos de §2. Para los demás precios se usan [368, §4], [136], [348, §5] y [391], con $m^3/H\ge\ell^{1/2}$ a constante fija y los márgenes de §2. Los argumentos de selección en [152] y [339] usan los mismos desplazamientos nulos en las puntas de la malla. No se requiere aquí un cambio positivo de cargo. Quedan verificados (5) y el precio de malla para estas etapas.

**Soporte.** Para $x\le0$, sólo en el término $T_d(d/s_m)q_H/s_H$, mantenemos el precio de soporte para la suma simple. Para $x\le-1/2$ multiplicamos por el segundo argumento del mínimo de [390, (3)] con $P=q_H$ y para $-1/2\le x\le0$ por $Z_H(q_H)$ de [372, (3)]. En una resta de etapas esto se justifica exactamente como en [392, §3]. El soporte de la suma simple recortada está cubierto por la existencia de una ventana con cambio y su probabilidad es $\le C_\alpha\ell^\alpha q_H$ por [389, (2)] con la extensión precedente. Se aplica [372, (3)] a los indicadores con signo de sus niveles con la selección que retira $p_0=\max J-f+m$, como en [389, §4]. Cada indicador tiene ese mismo precio de soporte y en el sumando $H^{-2/3}$ se mantiene la integración del soporte que da (5). La razón de amplitudes para $x\le0$ es uno. Estas aplicaciones usan [348, §5] y los dos márgenes de al menos $m$ filas en el test, sin insertar en él el evento de buena geometría.

**Duración.** En el rango (3), en lugar de $W_H$ en (4), se usa
$$
 \begin{aligned}
   &W_H T_d+q_H H^{-1/3}\bigg[
      \frac b{s_m}\{Q_H(d/s_m)^4+Q_H(e/s_m)^4+U_d+Q_H U'_e\}\\
   &\hspace{40mm} +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg],\\
   &\qquad U_d=T_d(d/s_m+T_d),\qquad U'_e=T'_e(e/s_m+T'_e).
 \end{aligned}                                                       \tag{6}
$$
En el primer orden se toma la suma simple sin seleccionar en el producto con la duración antes de introducir la selección para el residuo. Para $x\le0$ se aplica [404, (1)], para las etapas y su alejado con $x>0$ se usa [391, (1)], y para el alejado alto [402, (1)]. En las restas de etapas estos costos se cobran para cada término por separado. En órdenes desde dos se usa [156, (7)] con las extensiones de [348, §5] o [340, §4]. Así se obtiene (6) al aplicar $|\kappa_{\sqrt\ell}p'(\ell)| w_H\le C q_H H^{-1/3}$ como en [392, §3].

**Resta alta.** Como $R\ge\ell$ para $\ell$ grande, en $3/10\le x\le23/17$ usamos [401, (2)] con los dos pagos de entrada de [373]. Esto cambia (4) a
$$
        \ell^{-g_*}\big[T_d q_H(H^{-2/3}+1/s_H)
                + L_H\{(d/s_m)^4+b/d+T_d^n\}+ W_H\big].           \tag{7}
$$
No usamos (6) aquí. Para $x\ge23/17$ basta el precio
$$
                              \ell^{-g_*} L_H .                     \tag{8}
$$
En efecto aplicamos [373, §§2–3] hasta construir $g^\pm$ con $|g^\pm|\le b$, $|g^+-g^-|\le b_0$, donde $b_0=\lceil\ell^\xi(1+\sqrt{q_R})\rceil$. Esa construcción no requiere los pasos de malla ni $T_d\le1$. Sólo usa los márgenes de alturas de [373, §2], $B=o(s_M)$ y la regularidad de los centros de [340, (1)]. En el acierto la diferencia de interacciones es
$$
               2\{\Phi(C_f-g^-)-\Phi(C_f-g^+)\}
$$
por [373, §5]. El módulo es $\le2b_0$ por la norma uniforme y la definición de $\Phi$ en [126, §2]. Se requiere asimismo la disjunción a derecha de [373, (4)] en la banda de $m$ filas, de precio $K b/s_m$ por [119, (2)], pues $b/s_m$ pierde una potencia. Con $b_0/b\asymp\ell^{-g_*}$ se deduce (8). En todo el cálculo se integran las excepciones usando el número polinómico de términos, los topes y los momentos del total de marcas.

## 4. Verificación de las potencias

Dividimos por $P_H$ y omitimos momentáneamente $\xi,\theta$ y las pérdidas arbitrarias. Usamos los exponentes de [392, §4],
$$
 \begin{gathered}
  J=z+5/6+\Gamma-a_d,\qquad I=J+u-2(1+x)/3,\qquad
  J_2=J-5/6-x/3,\qquad K_2=2z+5/6+\Gamma,\\
  w=\Gamma-1/3+(u-p)/3,\qquad
  E=\Gamma-1/3+p-(x+Y)/3,\qquad z_e=5/6+x/3-2\sigma+2a_e .
 \end{gathered}
$$
Así $L_H/P_H$ tiene exponente $\Delta$, $T_d$ tiene $z$ y $T'_e$ tiene $z_e$. Escribimos $Z$ para cada potencia de [390, §2] si $x\le-1/2$, es decir $1/4+3x/4,-1/6+x/3,x$, y para $3x/4,-1/2-2x/3,-1/6+x/3,x$ en $[-1/2,0]$. Los máximos en las clausuras se dan en la tabla. El término de suma simple directa con $I$ se desglosa por regla de geometría.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| Paso de malla | $z$ | $-1/51$ |
| Nodo malo | $\Delta-4a_d-g_*$ | $0$ |
| Vecino | $\Delta+p-D-g_*$ | $0$ |
| Resto | $\Delta+64z-g_*$ | $-262/255$ |
| Simple baja | $I$ | $-1/330$ |
| Etapas | $I-p-u+\min(0,(x+2Y)/3)$ | $-1/34$ |
| Alejada por etapas | $I$ | $-7/40800$ |
| Alejada alta | $I$ | $-1/120$ |
| Simple con soporte | $J_2+Z$ | $0$ |
| Simple restante | $J_2$ | $0$ |
| Desde orden dos | $K_2-2(1+x)/3+u$ | $-1/34$ |
| Desde orden dos | $K_2-5/6-x/3$ | $-2/51$ |
| Resta alta | $J+a_d-2(1+x)/3-g_*$ | $-7/1020$ |
| Resta alta | $J_2+a_d-g_*$ | $-37/850$ |
| Resta alta, duración | $w-g_*$ | $-47/1275$ |
| Resta final | $\Delta-g_*$ | $0$ |
| Duración directa | $w$ | $0$ |
| Duración desde orden dos | $w+z$ | $-19/102$ |
| Duración simple | $E-4a_d+u$ | $-2/15$ |
| Duración simple | $E-4a_e+u$ | $-37/255$ |
| Duración simple | $E+z-a_d$ | $-4/85$ |
| Duración simple | $E+2z$ | $-4/17$ |
| Duración simple | $E+z_e-a_e+u$ | $-24/85$ |
| Duración simple | $E+2z_e+u$ | $-158/255$ |
| Duración simple | $\Gamma-1/6+z_e$ | $-7/85$ |
| Duración simple | $\Gamma-1/3+x/3+z_e$ | $-83/510$ |
| Duración simple | $\Gamma-2/3$ | $-3/17$ |

Para las restas de etapas, a $x$ fijo las pendientes respecto de $Y$ de $D,z,J,E,z_e$ son $5/12,-5/6,-3/4,-1/3,-2/3$, respectivamente. En el término con (5) la pendiente adicional es a lo sumo $2/3$, y en los que contienen $-4a_d$ la suma es constante. Por tanto los costos se acotan en $Y=y$. Para los márgenes se prueban ambos extremos $y,Y_*$. Los redondeos y la posición de la última retirada contribuyen $O(1/\log\ell)$ en las potencias, es decir factores constantes. Con los dos casos en las fronteras y cada argumento del máximo de potencias $Z$ por separado las funciones son afines por tramos. Basta sustituir
$$
    -25/34,\ -1/2,\ -8/17,\ -4/11,\ 0,\ 6\Gamma/11,\ 3/10,\
                2/5,\ 16/17,\ 23/17,\ 25/17 .
$$
El punto $6\Gamma/11$ es el cero de $x+2y$ y $23/17$ es el cero de $\Delta-g_*$ en la resta alta con $\lambda_*=1/5$. El programa `balance_405.py` verifica en racionales estos máximos, los márgenes de §2 y las cuentas de la esquina. En particular el extremo de la resta por malla se prueba con $a_d=0$ antes de agregar $\theta$.

Fijado $\alpha>0$ suficientemente pequeño se eligen $\theta,\xi$ positivos y después las pérdidas de las entradas de modo que se mantengan todos los márgenes estrictos, $z+\xi+2\theta<0$ y el aumento de las potencias de costo sea menor que $\alpha/2$. Se usan exponentes fijos y grados acotados. Cada padre sólo requiere $O(\log\ell)$ términos, lo que da (2) al absorber las pérdidas.

## 5. Forma y campos

La identidad de [117, (1)] resta la interacción de la suma de costos de los hijos. Por (2), sumando en los $R_*/H$ padres de cada altura y dividiendo por $R_*$ se tiene el costo por fila $O_\epsilon(\ell^{-q+\epsilon})$ si se eligió $\alpha<\epsilon/2$. Las parejas se cuentan como en [400, §3], de modo que [265, §2] da
$$
      v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon}).
$$
Por [143, (1)] y [160, (1)] queda $c_{\rm fis}=c_{\rm ind}-J_*>0$ en el término de orden dos de la pérdida, restado en la forma. La identidad [265, (2)] con $j(\ell)-J_*=O_\epsilon(\ell^{-1/2+\epsilon})$ implica la cota de $T$ en (1). Sigue sin identificarse el coeficiente total de orden cinco medios.

En el régimen $k,\ell=t/k\to\infty$ con $k\le\ell^\nu$, $\nu\ge1$ fijo, la altura entre semilla y plano con centro $kg_3(\ell)$ y divisor $\sqrt\ell k^{1/3}$ tiene, por [75, (1)] y [63, (1)], distancia de Kolmogórov a Tracy–Widom GUE a lo sumo
$$
          C_{\epsilon,\nu,\gamma'}
             (\ell^{-\gamma'}+k^{-2/3}
                           +k^{2/3}\ell^{-48/17+\epsilon}),
                           \qquad 0<\gamma'<1/2 .
$$
Por separado se usa [115, (2)] para $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$. Como en [375, §5], los cambios de centro en los campos de [326, (2)–(4)] con $T=K\ell$ cuestan en sus unidades, en cada compacto de $s<t$,
$$
           C_{\epsilon,\mathcal C}
                 (K^{2/3}\ell^{-48/17+\epsilon}
                                   +K^{1/3}\ell^{-2+\epsilon}) .
$$
Se conservan las opciones de perfiles y extremos de [375, §5] y los índices efectivos en ambos centros de los tiempos físicos. Para $K,\ell\to\infty$ y $K\le\ell^\nu$ con $\nu<72/17$ fijo se obtiene por [87] la convergencia uniforme en probabilidad en compactos al directed landscape en perfiles y visitas y a su reflexión espacial en los tiempos físicos. En particular $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ con $0<a<72/89$ fijo basta en la respectiva formulación. Sigue abierta la igualdad para las tres correcciones. $\square$
