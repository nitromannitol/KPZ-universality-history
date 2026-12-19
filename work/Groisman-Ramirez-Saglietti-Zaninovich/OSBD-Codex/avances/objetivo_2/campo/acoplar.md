# Acoplar una hoja completa a densidad fija

## 1. Enunciado

Con las hipótesis y unidades de [geometría](geometria.md), en particular (EscalasCampo), para algún $\epsilon>0$ y todo $n$ suficientemente grande se pueden acoplar los relojes de OSBD de $[0,T]$ y un paisaje dirigido de modo que, salvo probabilidad $\le C n^{-1/2000}$, hay acceso para todas las parejas de la red en $[-R,R]^2$ y
$$
     \sup_{x,y\in[-R,R]\cap\mathcal G}
            |P^T_{0,1}(x;y)-P^\infty_{0,1}(x;y)|
                                           \le C n^{-1/2000}.
 \tag{HojaAcoplada}
$$
Se admiten también desplazamientos centrales $cT+O(1)$, con uniformidad para error acotado. Basta tomar $m(1)$ con ese valor en [cortes §1](../transiciones/cortes.md) manteniendo los redondeos interiores. Los desplazamientos centrales $m(t)-m(s)$ de los tramos difieren de $cT(t-s)$ en $O(1)$ filas. Las constantes son locales uniformes en la pendiente.

## 2. Lista de parejas y suavizado

Usamos las comparaciones de [perfil común](pegar.md) y el argumento de Taylor de [86, §§2–3 de la línea del eje](../../../eje/avances/86_acoplamiento_uniforme_de_una_franja.md). Para $m\le n^{1/100}$ parejas deterministas como en esa comparación escribimos $\mathbf M(u)=(M_i(u))_{1\le i\le m}$ de [geometría §4](geometria.md). Para $f$ de módulo a lo sumo uno y de constante de Lipschitz uno en la norma del máximo probaremos
$$
       \big|\mathbb E f(\mathbf M(0))-\mathbb E f(\mathbf M(1))\big|
                                              \le C n^{-1/1000}.
 \tag{ListaCampo}
$$
Convolucionamos $f$ en cada coordenada con la misma densidad suave de soporte en $[-\zeta,\zeta]$, obtenida de una densidad fija por reescala, para $\zeta=n^{-1/1000}$. El resultado $f_0$ tiene las mismas cotas de módulo y de Lipschitz, $\|f-f_0\|_\infty\le\zeta$, y
$$
     \|\partial_{i_1}\cdots\partial_{i_l} f_0\|_\infty
                              \le C_l\zeta^{1-l}\quad(1\le l\le4).
$$
Se pasan $l-1$ derivadas a las densidades y se usa Lipschitz para el último cociente incremental. Esto cubre índices repetidos y no depende de $m$. El error de suavizado se paga sólo en las dos puntas de la interpolación de leyes.


## 3. Taylor para las dos franjas

Comparamos los pasos de $e$ a $1-e$ con separación $\delta$. En cada paso de $t$ a $t+\delta$ la composición en el segundo campo de $\mathbf M(t)$ da las sumas que definen los $X_i$ con la franja de OSBD, antes del recorte en $I$. En $\mathbf M(t+\delta)$ la composición en el primer campo proporciona la opción del paisaje, con $u$ en el continuo y $v$ en la red. El recorte de [geometría §2](geometria.md) permite restringir a $I$ en todas las posiciones libres. Para usar la red también en $u$ basta el redondeo hacia dentro de un máximo de la opción del paisaje, con el error de [geometría §3](geometria.md) en los dos términos que lo usan. Con costo total $O(n^{-90})$ por paso en las medias de $f_0$ se tienen así las dos opciones del capítulo anterior. En este costo se incluye el complemento de $\mathcal O$ y, en $\mathcal O$, el fallo de (CruceCorto) en cada ley, reemplazando los precios por los recortados. Se usa el acotamiento de $f_0$ en los fallos, de modo que no se requiere el momento de un precio inaccesible.

Fijadas las caras en $\mathcal O$ desarrollamos $f_0$ en
$$
             \mathbf b+\alpha\widetilde{\mathbf Z},
                  \qquad \alpha=\delta^{1/3}=n^{-1/3},
$$
hasta orden tres alrededor de $\mathbf b=(b_i)_{1\le i\le m}$. La diferencia en las medias del término lineal tiene módulo $\le C m\alpha D n^{-100}$ por (LinealSiempre). Incluso en el fallo de (SinBifurcacion) esta estimación sólo utiliza las marginales. En cambio para $l=2,3$ se usa (MixtosCambio) en $\mathcal C$ y la cota $2D^l$ para el cambio de cada momento recortado fuera. Tras promediar en las caras el costo de grado $l$ es
$$
         C_l \zeta^{1-l}m^l\alpha^l D^l(n^{-100}+m n^{-0.49}).
$$
Los coeficientes en el desarrollo dependen sólo de las caras y se ha usado la probabilidad incondicional de fallo de $\mathcal C$. El resto en ambas leyes se acota en módulo por $C\zeta^{-3}m^4\alpha^4D^4$, por Taylor en la recta y la suma de las derivadas mixtas.

Sumamos a lo sumo $n$ cambios. Para el término cuadrático el exponente de $n$ en el sumando dominante después de sumar, salvo la potencia de $\Lambda$, es
$$
                    1+1/1000+3/100-2/3-0.49<-1/10 .
$$
Para el cúbico se agrega $1/1000+1/100-1/3<0$, y para el resto el exponente es $1+3/1000+4/100-4/3<-1/4$. Esto da una ganancia mayor que la pedida. Los dos cambios de los extremos cuestan $O(q^2 n^{-1/96})$ por (BordesCampo), usando Lipschitz en el éxito y acotamiento fuera. Agregando el suavizado se obtiene (ListaCampo).


## 4. Del vector a todas las posiciones

Tomemos en cada eje una sublista de nodos de $[-R,R]$ que cubra los demás con radio $n^{-3/1000}$ y cantidad a lo sumo $C R n^{3/1000}$. Se puede usar una progresión de paso entre la mitad y el total de ese radio salvo un último intervalo. El producto tiene a lo sumo $C n^{8/1000}\le n^{1/100}$ elementos. Se usa (ListaCampo) y la dualidad de Kantoróvich y Rubinstein para la distancia $\min(1,\|u-v\|_\infty)$. Las funciones de Lipschitz uno en esa distancia se pueden anclar en cero con módulo a lo sumo uno. Se obtiene un acoplamiento de los dos vectores con costo medio $\le C n^{-1/1000}$ para esa distancia.

Se prolonga por las leyes condicionales de los relojes y el paisaje dados sus respectivos vectores, en los espacios de Borel estándar de medidas puntuales y de funciones continuas con topología de convergencia en compactos. Los vectores de OSBD en (ListaCampo) usan $H^+$ en tiempo completo, por lo que son reales. Ahora se usa (ModuloCaja) de [módulo](../cuantitativo/modulo.md) en cada marginal por separado con radio $R$, distancia $n^{-3/1000}$, $D=C R$ y $u=C\sqrt{\Lambda}$. La cota de módulo es
$$
        C\big(n^{-2/1000}+n^{-3/2000}\sqrt\Lambda+T^{-1/3}\Lambda\big)
                                               \le C n^{-1/1000}
$$
con fallo de orden $O(n^{-10})$ e incluyendo acceso en OSBD. Por Markov en los vectores y desigualdad triangular se obtiene (HojaAcoplada). En particular se controlan también las evaluaciones en posiciones reales que se redondean dentro de la ventana con error $O(\Delta_T)$, aplicando el mismo módulo al paisaje.

