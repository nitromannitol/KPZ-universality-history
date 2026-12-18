# Identificación del límite de OSBD

## Normalización y orden de los límites

Reunimos las propiedades de la forma y del equilibrio usadas en la aplicación. En una ampliación compacta interior del conjunto de pendientes de trabajo se tienen $v\in C^2$, $0<v'<1$, $v''>0$, (Momentos-E) e (IB) con coeficiente continuo positivo $\chi$. En particular (CU) vale allí. Fijamos
$$
 c=v'(r),\qquad \sigma^3=\frac{v''(r)\chi(r)^2}{2},\qquad
 \tau=\frac{2\sigma^2}{\chi(r)} .
$$
Son válidas las identidades $\chi\tau/\sigma^2=2$ y $\tau^2=2\sigma v''$. Los dos factores y sus inversas están acotados.

Para una sucesión determinista $r=r_T$ en el compacto consideremos el campo con
$$
 \begin{aligned}
 i&=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
 j=\lfloor cTt+\tau T^{2/3}y\rfloor,\\
 A_T(x,s;y,t)&=\frac{H^+_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}
                        {\sigma T^{1/3}}.
 \end{aligned}
 \tag{Campo-OSBD}
$$
Tomamos las interpolaciones multilineales especificadas tras (Unidades). Extraigamos una subsucesión convergente en pendientes y en ley de las interpolaciones, con campo límite $A$, gracias a (Interpolación-propia) y al cambio de unidades. Por (Composición-propia) y el análisis de las traslaciones y los intervalos disjuntos, $A$ tiene las propiedades geométricas iniciales de la comparación. Para cada $d>0$ fijo el campo completo
$$
 P(x,s;y,t)=d^{-1/3} A(d^{2/3}x,ds;d^{2/3}y,dt)
$$
es el límite del mismo campo en escala física $S=Td$, con los parámetros de la sucesión. La igualdad de cambio de escala es exacta en los crudos. Las interpolaciones se aproximan en probabilidad sobre cada compacto. Esto da las mismas hipótesis geométricas para $P$ y permite trabajar en su sección de 0 a 1, manteniendo el resto del campo disponible. En todos los controles siguientes se pasa primero al límite a $d$ fijo y se obtienen constantes independientes de $d$. No se presupone autosimilitud de $A$.

## Parábola sobre cuadrados arbitrarios

Fijemos $a,b$ reales y pongamos $x=a+x_0$, $y=b+y_0$ con $0\le x_0,y_0\le1$, $m=b-a$. Para $S$ grande hay una pendiente $\widehat r$ en la ampliación con $v'(\widehat r)=c+\tau m S^{-1/3}$. Por continuidad uniforme de $v''$ y su cota inferior,
$$
 \lambda=\widehat r-r=\frac{\tau m S^{-1/3}}{v''(r)}+o(S^{-1/3}).
$$
Los extremos físicos son $i=\lfloor \tau S^{2/3}x\rfloor$, $j=\lfloor cS+\tau S^{2/3}y\rfloor$. El cambio de centrado desde $\widehat r$ hacia $r$ es
$$
 \begin{aligned}
 \frac{S[v(\widehat r)-v(r)]-\lambda(j-i)}{\sigma S^{1/3}}
 &=\frac{S v''(r)\lambda^2/2-\lambda\tau S^{2/3}(m+y_0-x_0)}
         {\sigma S^{1/3}}+o(1)\\
 &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}
$$
Al sumar $(x-y)^2$ queda $(y_0-x_0)^2+o(1)$. Tras trasladar las dos filas por $-\lfloor \tau S^{2/3}a\rfloor$, respecto de la nueva característica quedan en ventanas de radio $C S^{2/3}$ con $C$ independiente de $a,b$. Por (Puente-E) el supremo del módulo con el nuevo centro en esas ventanas, dividido por $\sigma S^{1/3}$, tiene momentos de todo orden uniformes. La aproximación en probabilidad por la interpolación original y el paso al límite de momentos truncados dan (Par) para la sección. El resto de Taylor sólo se usa uniformemente dentro de cada cuadrado fijado. Repitiendo para cada duración se obtiene (Par) para todo el campo, también para sus reescalamientos.

## La entrada estacionaria y su respuesta

Sea $|u|\le1$ fijo. Independientemente de los relojes futuros iniciemos el equilibrio ordinario de pendiente
$$
        r'=r-\frac{2u\sigma}{\tau S^{1/3}},\qquad h_0(0)=0 .
$$
En $x_i=i/(\tau S^{2/3})$ y con interpolación lineal, la entrada es
$$
 F_S(x_i)=\frac{h_i(0)+r i}{\sigma S^{1/3}}
         =\frac{h_i(0)+r'i}{\sigma S^{1/3}}+2u x_i .
$$
Por (IB) para pendientes móviles y continuidad de $\chi$ converge en ley sobre compactos a $\beta+2u\,\mathrm{id}$. La difusividad es $\chi(r)\tau/\sigma^2=2$ en el cálculo límite. Se puede usar el entero $\lfloor\tau S^{2/3}\rfloor$ en (IB) y reparametrizar por el cociente tendiente a uno. La convergencia es conjunta con la sección del campo, con independencia en el límite. En efecto, en una lista densa numerable del tiempo inicial cero al tiempo final uno basta usar las evaluaciones crudas de la sección con piso, que emplean únicamente los relojes en $(0,S]$. La continuidad de la sección límite determina su ley conjunta con la entrada. Esto evita pedir independencia de la interpolación temporal que podría consultar tiempos negativos.

Sea $j=\lfloor cS+\tau S^{2/3} y\rfloor$. La salida completa es
$$
 V_S(y)=\frac{h_j(S)+r j-Sv(r)}{\sigma S^{1/3}}
       =\max_i\left\{F_S(x_i)+
         \frac{\mathcal H_r(i,0;j,S)}{\sigma S^{1/3}}\right\}.
$$
Aquí la conexión imposible conserva $-\infty$. Para una lista fija de destinos en un compacto, todos los orígenes ganadores pertenecen a $|x_i|\le L$ salvo probabilidad $C_p L^{-p}$ para todo $p$, por (Origen-E) a $r'$ y $|j-Sc_{r'}|=O(S^{2/3})$. Asimismo $V_S(y)$ tiene momentos de todo orden uniformes allí, por (Dos-puntos), pues el cambio de centrado cuesta $O(S^{1/3})$ antes de dividir. En el compacto de orígenes la aproximación de crudos con acceso, la convergencia conjunta y la densidad de la malla permiten pasar al máximo continuo. Haciendo crecer $L$, por (Global) en el límite, las listas convergen a las de $P_1(\beta+2u\,\mathrm{id})$.

Por estacionariedad de los gradientes a tiempo $S$ y (IB), los incrementos finales convergen conjuntamente a los de $\beta+2u\,\mathrm{id}$. La convergencia de incrementos se refiere a su ley entre sí, sin requerir independencia con la entrada. Se usa traslación desde la fila $\lfloor cS\rfloor$ y el error de una fila se absorbe por (Momentos-E). Por integrabilidad uniforme se pasa también la media. En $y=0$ es
$$
 \begin{aligned}
 \mathbb E V_S(0)
   &=\frac{S[v(r')-v(r)]-(r'-r)\lfloor cS\rfloor}
             {\sigma S^{1/3}}\\
   &=\frac{2\sigma v''(r)}{\tau^2}u^2+o(1)=u^2+o(1).
 \end{aligned}
$$
La entrada se anula en cero. Esto da (Est), con el nivel absoluto y el signo del corrimiento de pendiente especificados.

