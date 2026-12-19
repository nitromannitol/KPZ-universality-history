# Dos franjas auxiliares para una celda

## 1. Comparar las escalas de los cortes

Mantenemos (EscalasCampo), (Caras) e $I$ de [geometría](geometria.md). Sea $z$ un centro determinista de la red con $|z|\le JR+1$. Para $|v-z|\le 2s^{2/3}$ queremos representar las dos caras usando los últimos $s$ del paisaje que preceden a $t$, y los primeros $s$ de OSBD desde $t+\delta$. En la segunda cara se consideran $v$ de la red. En ambos lados quedan tramos largos de duración $w\ge e/2$. La estimación es simultánea en ese intervalo de posiciones para $x,y$ fijos y falla con probabilidad $\le C_p n^{-p}$ para $p$ fijo prefijado.

La restricción necesaria es que el punto del corte entre el tramo largo y el de longitud $s$ esté en
$$
                           [z-C_0 q s^{2/3},z+C_0 q s^{2/3}].
 \tag{CorteLocal}
$$
Se usa la versión de cada campo en su dominio. Esto reemplaza la interpolación de las trayectorias en filas del [paso de localización de 84, §2](../../../eje/avances/84_bifurcaciones_en_celdas_activas.md).

**Prueba.** Denotemos por $B(u)$ la sección del tramo largo, desde $x$ a $u$ o bien de $u$ a $y$, y por $Q(u,v)$ el precio del corto, invirtiendo el orden de las puntas en la segunda cara. El supremo en $u$ de $B(u)+Q(u,v)$ vale el precio de la cara correspondiente en $v$. En $|u|\le 2JR$ aplicamos (IncrementosCara) en la caja doble con $d=s$ y (CruceCorto) en la punta $v$. La opción de corte $u=v$ pierde desde el precio $B(v)$ a lo sumo $C q^2 s^{1/3}$. Para $\lambda$ mayor que el coeficiente de (IncrementosCara) más uno, la ventaja de una opción cualquiera sobre $B(v)$ es a lo sumo
$$
                  C q^2 s^{1/3}- q s^{-1/3}|u-v|.
$$
Así quedan descartados en esa caja los $u$ exteriores a (CorteLocal) para $C_0$ fijo grande.

Para $|u|>2JR$, alcanzan
$$
                       B(v)\ge-C R^2/w,\qquad
                       B(u)\le C R^2/w .
$$
Son (PisoCaja) y (TechoRecta) de [techos](../cuantitativo/techos.md) con $D=C_1 R w^{-2/3}$ en unidades de la duración $w$, usando que una de las puntas es $x$ o $y$. Las cotas admiten ambas orientaciones. El término negativo de (CruceCorto) por sí solo domina la diferencia, pues $|u-v|\ge JR/2$ y
$$
             \frac{R^2/w}{R s^{-1/3}}
                         \le C n^{1/1000-1/96}\longrightarrow0 .
 \tag{MargenDireccion}
$$
Esta razón es también la cota, salvo constante, para el cambio de pendiente medido en unidades del tramo corto si se lleva la dirección larga a su característica. En efecto la velocidad del par de puntas en el tramo largo hasta $v$ difiere de $c$ en $O(R T^{-1/3}/w)$, incluyendo redondeos. Por (CU) la pendiente nueva difiere de $r_0$ en ese mismo orden. Al multiplicar por $(Ts)^{1/3}$ queda $O(Rs^{1/3}/w)$. La prueba anterior absorbe ese costo usando directamente el módulo en la caja doble y la penalización exterior, sin tener que cambiar la pendiente. Todas las cotas con (PisoCaja) y (TechoRecta) son admisibles porque $R,w^{-1}=T^{o(1)}$.

## 2. Datos después de condicionar

Sea $U=[-C_0 q,C_0 q]$ y $V=[-2,2]$ en las unidades del tramo $s$. Para los dos campos ponemos la posición cero en $z$, las distancias en unidades $s^{2/3}$ y los precios en unidades $s^{1/3}$. Sea $\mathcal D=\Delta_{Ts}\mathbb Z$. Al restringir el corte como en (CorteLocal) se obtienen
$$
 \begin{aligned}
     \mathcal F(v)&=\sup_{u\in U}\{f(u)+P(u;v)\}, &&v\in V,\\
     \mathcal G_1(v)&=\max_{w\in U\cap\mathcal D}
                                    \{P_1(v;w)+g(w)\}, &&v\in V\cap\mathcal D .
 \end{aligned}
 \tag{CarasLocales}
$$
Aquí $f$ es la cara del paisaje hasta $t-s$ y $g$ la de OSBD desde $t+\delta+s$ hasta uno, en esas unidades. Los núcleos $P,P_1$ son independientes entre sí y de los dos datos juntos, con leyes $R_1,D_{Ts}$ respectivamente. Se tomó el centro en un nodo y el desplazamiento entero de $P_1$ es la diferencia de los redondeos temporales. No se ha condicionado en el éxito de (CorteLocal). En el caso de que $g$ carezca de valores finitos lo redefinimos como cero para las pruebas posteriores. Ésta es una excepción con el costo de §1 pues se tiene acceso en $w=0$ por el piso de la cara larga.

Con ese mismo presupuesto de excepción, en sus dominios,
$$
     \mathcal F(v)=s^{-1/3}F(z+s^{2/3}v),\qquad
     \mathcal G_1(v)=s^{-1/3}G(z+s^{2/3}v).
$$
Para una lista de parejas se conserva **la misma** primera hoja $P$ en la celda para todas las entradas. Podemos usar como referencia común $P(-2C_0 q;\cdot)$ aunque las entradas de $f$ dependan de la pareja.

