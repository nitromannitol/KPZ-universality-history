# Pruebas de los relojes recientes bajo pesos de déficit

**Sin (CU).** Usamos el equilibrio ordinario en un compacto de $r<r_*$. La cota de [bandas](bandas.md) se aplicará a sitios y épocas cuya ley está afectada por la cercanía de un máximo. Justificamos aquí esa operación con un peso que admite más crecimiento que las potencias de [candidato estricto](../../candidato_estricto.md).

## 1. Marco de las pruebas

Para tiempos $u$ en un intervalo finito y un entero $i$, los relojes posteriores a $u$ determinan un suceso $J_i(u)$ y en él una lista $b_{i,k}$ con soporte viable finito, completada con $-\infty$, tal que $b_{i,i}\ge0$. Suponemos $\mu(1)<\infty$ para la medida
$$
      \mu(X)=\int\mathbb E\sum_i\mathbf1_{J_i(u)} X_i(u)\,du,
        \qquad D_i=\max_k(h_k(u)+b_{i,k})-h_i(u).
$$
Los índices se dejan implícitos en las pruebas $X$. Sean $B\ge2$ un entero fijo y
$$
     w(z)=\exp((\log(2+z))^B),\qquad
     A=\sup_{z\ge0}\mu(D_i\le z)/w(z).
$$
Las constantes pueden depender de $B$ y del compacto. Para una duración $L\ge1$, si un evento $E$ tiene probabilidad condicional $\le\delta$ dados los relojes posteriores a $u$ y toda la historia hasta $u-L$, en $J_i(u)$, entonces
$$
       \mu(D_i\le z,E)\le C\sqrt\delta\,w(z)
                 \exp(C(\log(2+L))^B)\,A .
 \tag{PruebaPeso}
$$
Esto admite auxiliares independientes. Si $k=k_i(u)$ es cualquier fila determinada por los relojes posteriores a $u$ y $\ell\ge0$ una antigüedad fija, se tiene
$$
  \mu(D_i\le z,\ |\eta_k(u-\ell)|>v)
      \le C e^{-d v}w(z)\exp(C(\log(2+\ell))^B)A,\qquad v\ge0 .
 \tag{SitioPeso}
$$

## 2. El costo de retroceder la entrada

Para $\Phi(y)=\exp((\log(2+y))^{2B})$ escribimos
$$
  A_*=\sup_{z\ge0,k}
      \frac{\mu(\mathbf1_{\{D_i\le z\}}\Phi(|\eta_{k}(u)|))}{w(z)} .
$$
Aquí las elecciones de $k$ son medibles en los futuros, conjuntamente medibles en los parámetros. Se tiene $A\le A_*<\infty$ por (GradExp) e independencia del perfil frente a los relojes posteriores. Utilizaremos
$$
           w(z+a(1+y))\le C w(z)
              \exp\{C(\log(2+a))^B+C(\log(2+y))^B\}.
 \tag{SepararPeso}
$$
Si $z\ge (a(1+y))^2$ la razón es acotada por el teorema del valor medio aplicado al logaritmo de $w$ para $z$ grande. En el caso restante se acota el logaritmo directamente.

Sea $P$ el máximo número de cobros hacia $i$ en la losa de duración $L$. Separamos $P\le a_0=\lceil16L\rceil$ y $a/2<P\le a$ con $a=2^m a_0$, $m\ge1$. En una clase de cota $a$, poniendo $Y=\max_{0\le l<a}|\eta_{i-l}(u-L)|$, la condición $D_i\le z$ exige
$$
             \max_k(h_k(u-L)+b_{i,k})-h_i(u-L)\le z+a(1+Y).
$$
En efecto el máximo con precios no baja y el incremento de $h_i$ está acotado por $a(1+Y)$ porque el origen se encuentra a distancia a lo sumo $a$. La condición obtenida es medible para la información en (PruebaPeso). Con esa información la probabilidad de $E$ y la clase es $\le\delta$ para la primera y $\le C\sqrt\delta\, e^{-d a}$ para las demás, por (Cam) y el mínimo de las cotas.

Conservando el mismo futuro y la misma lista, al integrar la condición sobre la entrada de $u-L$ se puede usar la ley de la de $u$ por estacionariedad e independencia. Para $Y\le1$ basta $w(z+2a)A$. En cada clase $2^{l-1}<Y\le2^l$, $l\ge1$, se paga
$$
        a A_*\, w(z+a(1+2^l))/\Phi(2^{l-1}) .
$$
Por (SepararPeso) la suma en $l$ más el término de $Y\le1$ cuesta a lo sumo $C A_* w(z)\exp(C(\log(2+a))^B)$. Multiplicando por los costos condicionales de las clases de $P$ y sumando en ellas se obtiene (PruebaPeso) con $A_*$.

Para un sitio a antigüedad $\ell$, el suceso de excedencia de $v$ grande se cubre por los testigos de [encaje §4](encaje.md). Aparte de la primera prueba de duración $O(1+v)$, las duraciones son a lo sumo $C(1+v)C_*^{(3/2)^{m+1}-1}$ en el nivel $m\ge0$ y las probabilidades a lo sumo $C\exp(-d v (C_*^{(3/2)^m-1})^{1/3})$, con $C_*>1$ fijo, según (LocalExp). Se aplican las pruebas a la fila prescrita por el futuro, con duración aumentada en $\ell$. Sus probabilidades se pueden condicionar como en (PruebaPeso) porque son pruebas de relojes. Los costos de duración al sumar dejan a lo sumo $C\exp(C(\log(2+\ell))^B-d'v)$, pues el logaritmo del resto del costo es $O(1+(\log(2+v))^B+(3/2)^{B(m+1)})$. Resulta (SitioPeso) con $A_*$. Para $\ell=0$ integramos contra $\Phi'(v)$ a partir de $v_0$ grande, de modo que la integral con $C e^{-d'v}$ sea menor que $1/2$. Hasta $v_0$ basta $\Phi(v_0) A$. Al tomar supremos resulta $A_*\le2\Phi(v_0) A$. Quedan probadas las dos estimaciones.


## 3. Pruebas para una suma de equilibrio

Sea $s$ grande, $1\le n\le C_1 s$, $\ell\ge0$ una antigüedad y $k$ elegida por el futuro. Denotamos por $Y$ la suma de los $n$ gradientes a la derecha de $k$ a tiempo $u-\ell$. Para cada $b_0,C_1$ fijos, existe $C_2$ tal que
$$
 \begin{split}
 \mu\big(D_i\le z,\ |Y-rn|>\sqrt n\,(\log s)^{C_2}\big)
    \le C A w(z)\exp\{C(\log(2+\ell))^B-(\log s)^{b_0}\}.
 \end{split}
 \tag{SumaPeso}
$$
La cota no utiliza la ley ordinaria de la suma en el lugar seleccionado.

Verificamos primero una versión de [DosTiempos](encaje.md) con separación de pendientes $\Delta>0$. Por (SecantesUmbral) de [umbral](umbral.md), en una ampliación fija se tiene $v'(z_2)-v'(z_1)\ge d\Delta^3$ si $z_2-z_1=\Delta$ es pequeño. Para los dos desplazamientos de óptimos de entradas lineales de esos precios, de horizontes $t,t'$ con $1\le t\le t'$ en cualquier orden, en la última losa de duración $t$ valen respectivamente las restricciones
$$
       m_1/t\le v'(z_1+\Delta/4)+d_0\Delta^3,\qquad
       m_2/t\ge v'(z_2-\Delta/4)-d_0\Delta^3
$$
salvo probabilidad $\le C(1+t')^2 e^{-d_1\Delta^8 t^2/t'}$. Se elige $d_0$ de modo que la diferencia de las dos velocidades intermedias sea $\ge4d_0\Delta^3$. En efecto en [encaje §2](encaje.md) se usan ahora los precios auxiliares $z_1+\Delta/4,z_2-\Delta/4$ y tolerancia $d_0\Delta^4 t/16$ en los tres premios afines de cada comparación. La desigualdad de la secante con la derivada en el extremo interior da lo escrito, usando (Gauss) y (Cam) como allí. En particular, si $n\le d_0\Delta^3 t$, el encuentro de óptimos ordena las diferencias desde las rectas en ambos órdenes de horizontes salvo el error indicado. Para comparar las dos puntas se evalúa cada entrada en ambos destinos tras el intercambio y se suman los puntajes.

Sea $T=s^{100}$, $\Delta=1/s$, $T_m=T^{(3/2)^m}$. En el horizonte $T$ usamos las dos entradas lineales de pendientes $r\pm\Delta$. Salvo un conjunto nulo, la suma $Y$ está entre las dos diferencias resultantes a error de redondeo dos, con fallos cubiertos por pruebas de relojes de duraciones $T_{m+1}$ y probabilidades $\le C e^{-d T_m^{1/3}}$. En efecto se aplica el encaje de [§3 de esa nota](encaje.md) con pendientes $r\pm\Delta/(m+1)$ a horizontes $T_m$. En el paso $m$ el hueco de pendientes es $\Delta/((m+1)(m+2))$. La cota anterior sirve, pues
$$
   (\Delta/((m+1)(m+2)))^8\, T_m^{1/2}\ge T_m^{1/3}
$$
para $s$ grande uniformemente en $m$, y $n$ satisface la restricción de encuentro. Para pasar a la ley de equilibrio se prueba primero el mismo orden con la recta redondeada de pendiente $r$ desde un horizonte cualquiera entre $T_j$ y $T_{j+1}$, con el paso terminal desde $T_j$, absorbiendo el error de redondeo. Se promedia en el horizonte remoto y se usa la convergencia de las leyes en un corte prefijado junto con sus relojes posteriores independientes, como en (EntreRectas). Al excluir los fallos hasta un nivel fijo, el costo restante se acota por la suma desde ese nivel hasta infinito, lo que justifica la cobertura en la propia realización del equilibrio.

Cada una de esas dos diferencias lineales de horizonte $T$ se desvía hacia afuera del intervalo de (SumaPeso), incluso con el margen de dos, con probabilidad $\le C\exp(-(\log s)^{b_1})$ para cualquier $b_1$ fijo eligiendo $C_2$ suficientemente grande. Para verificarlo en la ley **ordinaria** de los relojes, comparamos la diferencia desde la recta de pendiente $r+\Delta$ por arriba con el equilibrio de pendiente $r+2\Delta$, y la de $r-\Delta$ por abajo con $r-2\Delta$. Los órdenes se comprueban por el mismo encuentro. Esta vez en el horizonte $T$ la entrada de equilibrio tiene sobre $O(T)$ filas de su cono error de la aproximación lineal a lo sumo $d_0\Delta^4 T/100$ salvo probabilidad pequeña a escala $s$, por (ListaRara) de [orden](orden.md) y $\sqrt T(\log s)^C=o(\Delta^4 T)$ para todo $C$ fijo. Por tanto las restricciones de los desplazamientos de las dos pendientes se mantienen con la misma holgura, tomando si hace falta una tolerancia menor en (Gauss). La suma ordinaria de la pendiente de comparación satisface el control por (ListaRara), con $2\Delta n=O(1)$ de error en el centrado.

Esta última prueba sólo estimó la probabilidad de un evento de la recta determinista en una losa de duración $T$, de modo que se le aplica (PruebaPeso) con duración $T+\ell$. Lo mismo se hace para cada prueba del encaje con duración $T_{m+1}+\ell$. Escogiendo $b_1>b_0+B+1$, la absorción del costo de duración y la suma en $m$ dan (SumaPeso). Las coberturas salvo nulo a sitios fijos valen para la medida escrita por condicionamiento en el futuro y Tonelli.


## 4. Uso a tiempos distintos

Sea $s$ una duración de referencia. Si las duraciones $a$, las antigüedades $\ell$, el umbral $z$ y el número de pruebas son a lo sumo $\exp((\log s)^C)$ y $\log a\ge(\log s)^{1/C}$ para una constante $C>1$, se concluye lo siguiente. Intersectando con $D_i\le z$, el costo en $\mu$ de los fallos de (BandaEstirada) y (AhorroCaracteristico) en cualquiera de esas pruebas hacia destinos fijados por el futuro, en las $a$ unidades anteriores a $u-\ell$, es pequeño a escala $s$ multiplicado por $A$. Se permiten las restricciones del enunciado por separado para distintas escalas con un mismo $C$.

En efecto para los fallos que ya son pruebas de relojes, sirve (PruebaPeso) con la duración hasta $u$. En [bandas §1](bandas.md) se usa (SumaPeso) para cada comparación de la entrada, pudiendo elegir $b_0$ tan grande como se quiera antes de fijar la potencia del logaritmo del umbral. Dicho umbral se absorbe en $a^{2/3}$ o su versión para la duración intermedia, pues ésta es al menos $\sqrt a$. En [bandas §2](bandas.md) el control del máximo lineal $W_y$ y el del restringido $V_y$ ya se probaron como eventos de los relojes. Entonces para $X_y$ y los premios de los óptimos del equilibrio basta el control de la posición de entrada de ambas clases de óptimos y (SumaPeso) en la entrada sobre longitudes $\le 2R_a+2$. Se puede pasar directamente por el máximo restringido **sin** truncamiento inferior, pues con fallo pequeño el restringido truncado está cerca de $ja>0$. Los errores espaciales $\sqrt{R_a}(\log a)^{C'}$ son $o(\sqrt a/L_a^3)$ para todo $C'$ fijo. Las probabilidades ordinarias de los máximos en [bandas §2](bandas.md) se demostraron con margen de un factor $L_a$ en el umbral final. Esto verifica la afirmación sin aplicar una ley espacial ordinaria a un ganador.

