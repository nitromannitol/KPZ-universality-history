# Tres correcciones hasta orden 23 sobre 10

**15 de diciembre de 2026. Objetivo A.** Las ventanas con cambio de [389], el soporte de [390] y la duración de [391] permiten ensanchar el intervalo de alturas del árbol de [380]. El nuevo balance llega al punto en que las hojas y la pareja vecina cuestan lo mismo. En el extremo de las mallas recíprocas se agotan seis precios.

## 1. Afirmación y escalas

Para la forma física por columna de [56] y el grupo de extremos no vecinos de [265, (1)] se tiene, para todo $\epsilon>0$,
$$
 \boxed{\begin{aligned}
 g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                                      -c_{\rm fis}/\ell^2,\\
 |g(\ell)-g_3(\ell)|+|T(\ell,U)|&\le C_\epsilon\ell^{-23/10+\epsilon}.
 \end{aligned}}                                                     \tag{1}
$$
Las constantes del centro son las de [161, §1], $c_{\rm fis}=c_{\rm ind}-J_*>0$. Para altura y campos de [380, §5] con este centro y la pendiente aproximada de [115] basta $0<a<21/26$ fijo.

Tomamos $\Gamma=7/15$, $q=11/6+\Gamma=23/10$. En la raíz de $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno con tiempo $M\ell$ usamos el árbol diádico de [380, §1], con los mismos márgenes y convenciones de inviabilidad. El bloque de $R_*=2^{\lfloor5\log_2\ell\rfloor}$ filas se centra en un intervalo de [265]. Cambiamos las alturas inferior y superior a
$$
     H_0=2^{\lfloor(3/10)\log_2\ell\rfloor},
          \qquad R_{\rm alto}=2^{\lfloor(12/5)\log_2\ell\rfloor}.
$$
Sea $s_h=\sqrt\ell\,h^{1/3}$, $q_h=h/\ell$. Por [340, (3)] se aproxima la pérdida por fila $v(\ell)$ por la suma de las medias de costos a altura $R_{\rm alto}$ dividida por $R_*$. El error por fila cuesta, salvo pérdidas arbitrarias, $1/(\ell s_{R_{\rm alto}})$. En las hojas de $H_0$ filas [370, (4)] permite conservar los costos individuales y restar las interacciones de las parejas vecinas interiores. El error por fila cuesta $\ell^{-5/2}H_0^{2/3}$. Completar en la media las parejas restantes cuesta $O(\ell^{-2}/H_0)$ por [265, §2]. Los tres precios son de orden $\ell^{-q}$ antes de pérdidas.

Para el padre de altura $2H_0\le H\le R_{\rm alto}$, con hijos $A_1,A_2$, probaremos para cada $\alpha>0$
$$
  |\mathbb E\delta(A_1,A_2)|\le C_\alpha\ell^\alpha P_H,
   \qquad P_H=H\ell^{-q}=q_H\ell^{-5/6-\Gamma}.                     \tag{2}
$$
Escribimos
$$
 \begin{gathered}
 x=\log_\ell H-1\in(-7/10,7/5],\quad
 y=3(x-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,\\
 u=\min(0,x),\quad p=\max(0,x)/2,\qquad Q_H=\ell^u.
 \end{gathered}
$$
Tenemos $-7/10\le y\le x$. Usamos [129, (3)] con signos $+,+,-,+$, tres pares separados $A,J$ de longitudes en $[7H/16,H/2]$ con hueco $l$ o $2l$, y esquina de ancho $l$.

En la esquina se aplica [117, (2)] con exigencias previas exteriores en los dos intervalos. Para $x\le0$ se usa directamente [370, (1)] y se suman a lo sumo $h$ parejas a cada distancia $1\le h\le 2l$. Para $0<x\le99/100$ se usa [252, (2)] con $\zeta=1/100$ e $\iota=1/1000$. A continuación se aplica [344, (2)] con $\gamma=\eta=1/1000$ y
$$
        \rho=101/200\quad (99/100<x\le133/100),\qquad
        \rho=151/250\quad (133/100<x\le7/5).
$$
En ambos tramos $1+x<2+2\rho/3-\eta$. El término $\ell^{-5/2} l^{5/3}$ tiene potencia relativa $5y/3-x+\Gamma=0$. El otro término cuesta $\ell^{-2}$, $\ell^{-2+2\iota}$ o $\ell^{-2+2\gamma+10\rho/3}$, respectivamente. Sus potencias relativas son $\le0$ por sustitución del extremo inferior de cada tramo, incluida la igualdad en $x=-7/10$ para la primera. Así la esquina entra en (2).

## 2. Elección de intervalos y mallas

Sea $0<\delta_0<1/100$ que fijaremos pequeño en función de $\alpha$. Las dos mallas se usan para
$$
                 -2/5\le x\le4/5-\delta_0 .                        \tag{3}
$$
Para cada interacción elegimos $m\asymp\ell^{1+Y}$ filas libres a cada lado de la frontera $f$, a distancia $\le2H$ de los extremos lejanos. En las restas se conserva $f$ común. Por defecto tomamos el centro del hueco original y $m=\lfloor l/4\rfloor$, $Y=y$. Hay los siguientes cambios.

* **Etapas para $-7/25\le x\le9/20$.** Tomamos $Y_*=u-1/200$. Se cumple $-1/2<y<Y_*<\min(0,x)$, con márgenes fijos. Usamos [374, (2)] retirando por vez las $R_j=2^j l$ filas finales del grupo izquierdo que queda, hasta la última longitud $\le\ell^{1+Y_*}/16$. La resta del paso $j$ usa el centro del hueco anterior a esa retirada, $m=\lfloor R_j/4\rfloor$, $Y=y+j\log_\ell 2$. El hueco mide $R_j$ o $R_j+l$ porque ya se han retirado $R_j-l$ filas. En el último par alejado usamos el centro del hueco final, con $m$ la cuarta parte entera de la última longitud retirada y $Y=Y_*$. Se han retirado en total $o(H)$ filas.
* **Alturas con $x>4/5-\delta_0$.** Retiramos en un paso $R=\lfloor\ell^{1+y+3/20}/16\rfloor$ filas. Tenemos $0<y<y+3/20<x$ con márgenes fijos y $R=o(H)$. La resta alta usa $Y=y$ y la frontera original. El par alejado alto usa el centro del nuevo hueco, $m=\lfloor R/4\rfloor$, $Y=y+3/20$.

Las longitudes se mantienen en $[H/4,H]$. Los grupos, fronteras y parámetros son deterministas. Usamos los pasos
$$
 \begin{gathered}
  \sigma=5/6+Y/3,\qquad \Delta=\Gamma+u-Y/3,\qquad
                    D=\sigma-a_d,\qquad z=p+5/6+x/3-2D,\\
  (a_d,g_*)=
  \begin{cases}
     ((\Delta-p)/4,p),&\text{restas de las etapas},\\
     (\Delta/4-1/18,(x-y-3/20)/2),&\text{resta alta},\\
     (\Delta/4,0),&\text{otros casos},
  \end{cases}\\
  d=s_m\ell^{-a_d-\theta},\qquad
  e=s_m\ell^{-a_e}\ \text{en (3)},\qquad
  a_e=\begin{cases}9/80,&x\le0,\\1/10,&x>0.\end{cases}
 \end{gathered}
$$
Aquí $g_*$ es el ahorro en la potencia del error de malla. Se toma orden $n=64$, con $\theta,\xi>0$ pequeños. Para $x\le0$ usamos $b=B=\lceil\ell^\xi\rceil$ y cargos nulos. Para $x>0$ usamos $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$ y $B=b+\lceil C(1+q_H)\rceil$ con $C$ grande. En (3) usamos los cargos de [126, §4] con [138, §1], comunes para las dos izquierdas en cada resta. A mayor altura se toman los de [340, §4] y [373, §2].

En todos los casos
$$
 \begin{gathered}
  \Delta,a_d\ge0,\qquad D>\max(1/2,p),\qquad z\le-1/90,\qquad
   1+Y>1/4,\quad Y\le x,\\
  3(1+Y)\ge1+x+3/5\quad(x\le0),\\
  \min(D,\sigma-a_e)>\max(1/2,2p),\qquad Y<1/5\quad\text{en (3)} .
 \end{gathered}
$$
Estas desigualdades salen de la comprobación afín de §4. En la última línea los márgenes dependen de $\delta_0$. Para $x\in[9/20,4/5]$ y la regla directa, $D-2p$, $\sigma-a_e-2p$ y $1/5-Y$ son afines, positivos a la izquierda y cero en $4/5$. El punto final sólo se usa para verificar potencias. Así para $\theta,\xi$ suficientemente pequeños $T_d=b s_H/d^2\le1$ y $d$ tiene margen de potencia sobre $\sqrt\ell$ y $2b$, y bajo $s_m$. En (3) se tiene además margen de ambos pasos sobre $B$ y $m\le\ell^{6/5}$. En la zona alta basta $B=o(s_M)$ porque en [340] y [373] se aplica la inversión con tope de entrada $2b$.

## 3. Los costos a comparar

Tomamos los siguientes precios de [380, (3)] para el módulo de la media, salvo pérdidas arbitrarias,
$$
 \begin{gathered}
    L_H=b^2 Q_H^2/s_m,\qquad
    \mathcal M=L_H((d/s_m)^4+b/d+T_d^n),\qquad
    W_H=q_H Q_H H^{-1/3} b/s_H,\\
    T_d(d/s_m+T_d)q_H(Q_H H^{-2/3}+1/s_H)
                              +\ell^{-g_*}\mathcal M+W_H .         \tag{4}
 \end{gathered}
$$
Cuando no se resta se usa [348, (7)] para $x\le0$, [156, (1)] en el resto de (3) y [340, (4)] después, los últimos dos con [346, (6)] para la suma simple. Se cumplen los márgenes de [152, §1] y [348, §5] en sus usos, con $H\le\ell^{2-1/5}$ en (3), $m$ de potencia inferior fija y $m^3/H$ de potencia si $H\le\ell$. Se hacen estos cambios en (4).

1. **Duración.** En (3) para cada interacción, incluso en ambas de una resta, se reemplaza $W_H$ por
$$
 W_H T_d+q_H H^{-1/3}
  \left[
    \frac b{s_m}\big\{Q_H(d/s_m)^4+(e/s_m)^4+U_d+U'_e\big\}
      +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\right],            \tag{5}
$$
con $U_d=T_d(d/s_m+T_d)$, $U'_e=T'_e(e/s_m+T'_e)$ y $T'_e=s_H/e^2$. Es la sustitución de [350, §3] usando [391, (1)] para el primer orden y [156, (7)] para los demás. Se conserva en el primer orden la suma original antes de elegir selectores para el residuo.
2. **Resta alta.** El primer producto de (4) pasa en su totalidad a $\ell^{-g_*} T_d q_H(H^{-2/3}+1/s_H)$ por [373, (1)] con $R\ge\ell$. Esto da también el ahorro indicado en $\mathcal M$.
3. **Restas de las etapas.** Para $x\in[-1/5,2/5]$ se aplica [389, (1)]. En esta zona $y\ge-2/5$, con igualdad en $x=-1/5$ donde los prefactores pueden dejar $m,R_j$ algo menores que $\ell^{3/5}$. Para todo $x\in[-7/25,0]$ justificamos enseguida la extensión necesaria. Para $x>2/5$ hasta $9/20$ se aplica [379, (1)] con $m,R_j\ge\ell^{18/25}$ y $R_j\le\ell$. En todas las etapas $f-\max A_j\le 2 R_j$ y $m\le R_j$. Además si $x>2/5$ entonces $x+2y>0$ con margen fijo, por lo que basta soporte uno. En resumen, en el término $T_d(d/s_m)q_H Q_H H^{-2/3}$ de (4) se cambia $Q_H$ por
$$
                        \ell^{-p+\min(0,(x+2Y)/3)} .               \tag{6}
$$
Se puede soltar la razón de amplitudes en el término con $1/s_H$. El ahorro $p$ se conserva en $\mathcal M$.
4. **Orden uno a alturas pequeñas.** En el término $T_d(d/s_m)q_H/s_H$ se inserta para $x\le-1/2$ el segundo argumento del mínimo de [390, (3)] con $P=q_H$, y para $-1/2<x\le-1/10$ el precio $Z_H(q_H)$ de [372, (3)]. La aplicación sin resta es la de [372, (4)] y [390, §2], reteniendo el precio original en órdenes superiores. En las restas del intervalo respectivo, [389, (2)] da soporte $\le C_\epsilon\ell^\epsilon q_H$ para la suma simple y por tanto para todos los indicadores de nivel de [389, §4]. Al integrar [372, (3)] en vez de [348, (1)] se mantiene (6) y se gana $Z_H(q_H)$ en el término indicado, a pérdidas arbitrarias. Esto usa el retiro de $p_0=\max J-f+m$ filas de [348, §5] y [389] para que el test conserve los dos márgenes.

Precisamos la extensión del punto 3. Para $\ell^{7/10}\le H\le\ell$ se conserva [389, (1)] si $m\ge\ell^{1/2}$ en lugar de $\ell^{3/5}$, manteniendo $m\le\min(R,H/4)$. En [389, §2] se tiene $q_H\le1$, así que (3) de esa nota sigue valiendo por el mismo presupuesto del prefijo. El radio de banda lejos del último requisito es $\ge\ell^{1/30}$, el de la segunda prueba sigue siendo de orden $R$ y en la suma de los pares de la lista el precio adicional de esa prueba se acota por $C\ell^{1/20+4/10}/R\le C\ell^{-1/20}$. La selección y la cuenta por [119, (3)] sólo requieren que $H$ sea de potencia con margen en la raíz. Las sumas de [389, §3] usan $H\ge R\ge m$ y los márgenes de pasos ya verificados para [346]. En [389, §4] se usa para los demás términos [368, §4] con [136, §3], [348, §5] y [349], aquí con (5). Exigen los márgenes de [152] y $m^3/H\ge\ell^{1/2}$. Los cargos son nulos. Esto justifica la extensión, incluida la cota de soporte usada en el punto 4. En nuestras etapas negativas $1+y\ge69/125>1/2$.

## 4. Balance exacto

En las siguientes expresiones $J,I$ denotan exponentes. Como en [380, §4], dividimos por $P_H$. Sin las pérdidas,
$$
 \begin{gathered}
   J=z+5/6+\Gamma-a_d,\quad I=J+u-2(1+x)/3,\quad
   K_2=2z+5/6+\Gamma,\qquad J_2=J-5/6-x/3,\\
   w=\Gamma-1/3+(u-p)/3,\quad E=\Gamma-1/3+p-(x+Y)/3,\qquad
                   z_e=5/6+x/3-2\sigma+2a_e .
 \end{gathered}
$$
La potencia de $L_H/P_H$ es $\Delta$, la de $T_d$ es $z$ y la de $T'_e$ es $z_e$. La tabla muestra el balance con $4/5$ como corte formal. El símbolo $Z$ indica cada una de las tres potencias $1/4+3x/4,-1/6+x/3,x$ para $x\le-1/2$ o las cuatro de [375, §4] para $-1/2\le x\le-1/10$. La resta alta usa sus dos filas específicas en vez de las de las sumas simples y las de orden mayor del residuo. Las dos filas con $I$ directo cubren los tramos sin resta ni retirada.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| Malla, nodo malo | $\Delta-4a_d-g_*$ | $0$ |
| Malla, vecino | $\Delta+p-D-g_*$ | $0$ |
| Malla, resto | $\Delta+64z-g_*$ | $-1397/1800$ |
| Simple directa hasta $-2/5$ | $I$ | $-3/50$ |
| Simple directa en (3) | $I$ | $-1/1200$ |
| Resta por etapas | $I-p-u+\min(0,(x+2Y)/3)$ | $-3/50$ |
| Alejada por etapas | $I$ | $-11/2400$ |
| Alejada alta | $I$ | $-17/80$ |
| Simple con soporte | $J_2+Z$ | $-13/200$ |
| Simple restante | $J_2$ | $0$ |
| Desde orden dos | $K_2-2(1+x)/3+u$ | $-1/10$ |
| Desde orden dos | $K_2-5/6-x/3$ | $0$ |
| Resta alta | $J+a_d-2(1+x)/3-g_*$ | $-121/360$ |
| Resta alta | $J_2+a_d-g_*$ | $-17/72$ |
| Duración directa | $w$ | $0$ |
| Duración desde orden dos | $w+z$ | $-1/10$ |
| Duración simple | $E-4a_d+u$ | $-1/30$ |
| Duración simple | $E-4a_e$ | $-1/100$ |
| Duración simple | $E+z-a_d$ | $0$ |
| Duración simple | $E+2z$ | $0$ |
| Duración simple | $E+z_e-a_e$ | $-27/400$ |
| Duración simple | $E+2z_e$ | $-7/20$ |
| Duración simple | $\Gamma-1/6+z_e$ | $-19/200$ |
| Duración simple | $\Gamma-1/3+x/3+z_e$ | $-1/10$ |
| Duración simple | $\Gamma-2/3$ | $-1/5$ |

En las restas por etapas $Y$ recorre de $y$ a $Y_*$ a precisión $O(1/\log\ell)$. A $x$ fijo las pendientes de $D,z,J,E,z_e$ son $5/12,-5/6,-3/4,-1/3,-2/3$. En la fila con (6) la nueva pendiente positiva es $\le2/3$, menor que $3/4$. Las filas con $-4a_d$ son constantes en $Y$. Las restantes no crecen, de modo que basta $Y=y$ para acotar los costos. Para los márgenes se ensayan ambos extremos de $Y$.

Los tramos son afines para cada sumando en cada uso. Los máximos se verifican por sustitución de
$$
     -7/10,\ -1/2,\ -2/5,\ -7/25,\ -1/10,\ 0,\ 14/55,\
                2/5,\ 9/20,\ 4/5,\ 7/5 ,
$$
probando en cada cambio las dos reglas en sus respectivas clausuras. En particular $x+2y=0$ en $14/55$. El programa `balance_392.py` hace la comprobación racional e incluye los extremos para la esquina. En la franja $4/5-\delta_0\le x\le4/5$ con la regla alta, todas las potencias menos $w$ son $\le0$ como se verifica también en $x=79/100$. Se tiene $w\le\delta_0/6$. Los márgenes estrictos de §2 se conservan con la regla alta en toda esa franja.

Primero se elige $\delta_0$ con $\delta_0/6<\alpha/8$ y luego $\theta$ suficientemente pequeño para mantener los márgenes dependientes de $\delta_0$, seguido de $\xi$ y las pérdidas de todas las entradas. Los factores tienen grados acotados y las elecciones de $\theta,\xi$ se pueden reducir para que el aumento de potencia sea menor que $\alpha/2$ y que $z+\xi+2\theta$ siga negativo. Los redondeos de alturas, anchos y pasos por etapas aportan sólo constantes y en cada padre se suman $O(\log\ell)$ términos. Esto da (2).

## 5. Signo y consecuencias

Por [117, (1)] se recupera el costo de cada padre restando la interacción de la suma de los costos de los dos hijos. Al sumar sobre los $R_*/H$ padres de cada altura y dividir por $R_*$ se absorbe el número de generaciones usando $\alpha<\epsilon/2$. Las medias de hojas de [265, §2] en la misma raíz dan
$$
    v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
               -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-23/10+\epsilon}).
$$
Usando [143, (1)] y [160, (1)] queda $+c_{\rm fis}$ en la pérdida de orden dos y por tanto $-c_{\rm fis}$ en la forma. La identidad [265, (2)] con $j(\ell)-J_*=O_\epsilon(\ell^{-1/2+\epsilon})$ da la otra parte de (1), uniforme en los intervalos deterministas de esa nota. Sigue abierto el coeficiente total de orden cinco medios.

Para $\ell=t/k\to\infty$, $k\to\infty$, $k\le\ell^\nu$ con $\nu\ge1$ fijo, por [75, (1)] y [63, (1)] la altura entre semilla y plano, con centro $kg_3(\ell)$ y escala $\sqrt\ell k^{1/3}$, tiene distancia de Kolmogórov a Tracy–Widom GUE a lo sumo
$$
           C_{\epsilon,\nu,\gamma'}
               (\ell^{-\gamma'}+k^{-2/3}+k^{2/3}\ell^{-14/5+\epsilon}),
                       \qquad 0<\gamma'<1/2 .
$$
Para el campo por separado se usa [115, (2)] con $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$. Los dos cambios de centro en las unidades del campo de [326, (2)–(4)] cuestan en cada compacto
$$
               C_{\epsilon,\mathcal C}
              \big(K^{2/3}\ell^{-14/5+\epsilon}
                               +K^{1/3}\ell^{-2+\epsilon}\big).
$$
Con $\ell,K\to\infty$, $K\le\ell^\nu$, $\nu<21/5$ fijo, se obtiene en el acoplamiento de [87, (1)] la convergencia uniforme en probabilidad en compactos a $\mathcal L$ en perfiles y visitas y a su reflexión espacial en tiempos físicos. Se mantienen los índices efectivos en ambos centros de la última carta y las libertades de [326] por la transferencia de [375, §5]. Así basta $0<a<21/26$ fijo en todas estas formulaciones. El caso de igualdad para $g_3$ sigue abierto. $\square$
