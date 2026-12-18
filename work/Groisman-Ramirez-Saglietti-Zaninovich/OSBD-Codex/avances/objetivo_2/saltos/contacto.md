# Dos diferencias en una celda que contiene un máximo aproximado

## 1. El costo por celda

Mantenemos la convención de [dos paradas](paradas.md). Sean $P_j$ dos hojas parabólicas independientes del paisaje, de duraciones $a_j$, $j=1,2$. Se admite como hoja la traspuesta de un núcleo de futuro. Para esto usamos la simetría de [Dauvergne y Virág, proposición 14.1, (14.2)](https://arxiv.org/pdf/2104.08210#page=108), que permite intercambiar los argumentos sin cambiar sus signos. Sea
$$
         F_j(v)=\sup_x\{f_j(x)+P_j(x;v)\},\qquad
         E_j(v)=P_j(x_j;v),\qquad D_j=F_j-E_j ,
$$
donde $f_j$ tiene máximo real y todo su soporte efectivo está contenido en un compacto de $[x_j,\infty)$. Permitimos $-\infty$ y tomamos las envolventes semicontinuas superiores. Los datos son deterministas. Supongamos que las duraciones y sus inversas, los soportes, los $x_j$ y $z$ son de módulo $\le K_0$. Para $I=[z,z+l]$, $0<l\le K_1r^2$, se tiene
$$
 \begin{split}
  \mathbb P\big\{&D_1,D_2\text{ ambas no constantes en }I,\\
                 &\sup_I (F_1+F_2)
                   \ge\sup_{[z-1,z+1]}(F_1+F_2)-K_2r\big\}
                       \le K r^7 .
 \end{split}
 \tag{ContactoDoble}
$$
No se pide control de la oscilación inicial de los precios. Las constantes son polinómicas en $A$ para grados fijos de $K_0,K_1,K_2$. Podemos suponer $l\le1/4$ y $K_1 r^2\le1/4$, por la cota trivial si el segundo requisito falla.

## 2. Las dos brechas y la prueba hacia la izquierda

En cada hoja aplicamos (Emparedar) de [horizonte](../campo/horizonte.md) en la ventana $[z-1,z+1]$, sin condicionar en el éxito y con independencia entre hojas. Precisamos la uniformidad. En unidades de duración uno los soportes y la ventana siguen acotados por $K$. El parámetro $D_0$ de [horizonte §3](../campo/horizonte.md) puede tomarse múltiplo grande de ese radio más $A$, y $D$ múltiplo grande de $D_0$. El costo es $\le C_p r^p$ por las colas exponenciales allí usadas. Al volver a las unidades de cada hoja la varianza por unidad espacial sigue siendo dos y las derivas se multiplican por $a_j^{-1/3}$. Tenemos así
$$
             L_j\preceq E_j\preceq F_j\preceq U_j
$$
con los perfiles estacionarios de (ParHorizonte), derivas $\mp d_j$ y $0<d_j\le K$. El orden compara incrementos hacia la derecha. Por (HuecoHorizonte), que se conserva por ese mismo cambio de unidades, la brecha en $z$ es exponencial de parámetro $d_j$.

Para $H=K_3r$ fijo, la probabilidad de que ambas diferencias aumenten en $I$ y se cumpla
$$
      \sup_{0\le u\le1}\sum_{j=1,2}
                 [F_j(z-u)-F_j(z)]\le H
 \tag{Izquierda}
$$
es a lo sumo $K r^3$. En efecto deben aumentar ambos $U_j-L_j$. En cada hoja se paga $\le d_j(C\sqrt l+2d_j l)\le K r$ porque los incrementos futuros de la diferencia de los dos conductores deben superar la brecha. Se puede sustituir $F_j$ por $U_j$ en (Izquierda) para una condición necesaria. Se paga entonces $\le K r$ por reflexión para un browniano de varianza cuatro y deriva $-d_1-d_2$, como en [horizonte §4](../campo/horizonte.md). Los tres ensayos necesarios con los horizontes son independientes por (HuecoHorizonte). Se suman los dos costos arbitrarios de fallo.

Finalmente, en toda la ventana de comparación, los dos $F_j$ tienen incrementos de módulo $<K_4r$ a distancias $\le K_1r^2$ salvo fallo arbitrario. Es consecuencia de la comparación de incrementos y reflexión browniana en intervalos solapados de largo $2K_1r^2$ para $L_j,U_j$. Se puede aumentar $K_1$ a uno si era menor. Esto no depende del tamaño efectivo de $l$.

## 3. Dos tiempos de aumento y el ensayo hacia la derecha

Fijamos $\varepsilon>0$. Pedimos $D_j(z+l)-D_j(z)>\varepsilon$ para $j=1,2$, los módulos estrictos del párrafo anterior y
$$
       \sup_{-1\le u\le1}\sum_{j=1,2}
                    [F_j(z+u)-F_j(z)]< H
 \tag{AmbosLados}
$$
con $K_3>K_2+2K_4$. Con los módulos, la condición de máximo en (ContactoDoble) implica la última prueba. Estas pruebas juntas son abiertas en la norma uniforme de los dos núcleos en compactos. Aproximamos las dos hojas de manera independiente por los $P_m$ de [traslaciones](../transiciones/trasladar.md), trasladando el origen de las líneas ordenadas a $x_j$ y cambiando unidades según $a_j$. Por convergencia y apertura basta acotar el límite inferior de las probabilidades en estas aproximaciones.

Sea $\tau_j$ el primer aumento de tamaño $\varepsilon$ desde $z$ para la diferencia en la familia finita $j$, o infinito si no se llega en $I$. Son paradas en los pasados correspondientes. Escribimos $F_{j,m}$ para los supremos resultantes. Por (UltimaLinea) de [contacto §3](../campo/contacto.md), al alcanzar el nivel en $\tau_j$ el perfil tiene el mismo valor que el máximo que termina allí en la segunda línea. En particular
$$
             F_{j,m}(\tau_j+u)-F_{j,m}(\tau_j)\ge Z_j(u),
                 \qquad 0\le u\le1/2,
$$
con las series de [dos paradas](paradas.md) desde cada origen. Las coordenadas de salida son posteriores a todas las de entrada para $m$ suficientemente grande. Usamos (AmbosLados) a $u$ y los dos módulos tanto en los puntos $\tau_j,\ z$ como en $\tau_j+u,\ z+u$. Resulta necesario
$$
                     \sup_{0\le u\le1/2}[Z_1(u)+Z_2(u)]
                                                   \le H+4K_4r .
$$
No se exigió que las dos paradas fuesen iguales.

El evento $D_*$ de paradas finitas y (Izquierda) en los perfiles finitos se lee en los dos pasados detenidos. Redondeamos las paradas hacia arriba en particiones diádicas de $I$. Sigue siendo un evento de los pasados redondeados. Por continuidad uniforme de las líneas en los compactos, el último ensayo implica el de (DosParadas) desde los tiempos redondeados para toda partición suficientemente fina, con el umbral aumentado en $r$. Por Fatou y la uniformidad en las listas la probabilidad de las pruebas abiertas en las familias finitas es a lo sumo
$$
                       K r^4\,\mathbb P_m(D_*)+C_p r^p.
$$
Para el límite superior de $\mathbb P_m(D_*)$ usamos (Izquierda) y los dos aumentos $\ge\varepsilon$, que son condiciones cerradas. En el límite su probabilidad se acota por $K r^3$ según §2 porque $\varepsilon>0$. Elegimos $p>7$ en los fallos globales. Al hacer $\varepsilon\downarrow0$, las diferencias son no decrecientes por la desigualdad cuadrangular y obtenemos (ContactoDoble).

