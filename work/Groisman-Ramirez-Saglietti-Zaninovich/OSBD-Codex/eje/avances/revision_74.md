# Revisión adversarial de [74] · Cortes entre bandas con tangentes distintas

**13 de diciembre de 2026. Dictamen favorable.** Rehice [74, (1)–(8)](74_cortes_con_dos_leyes.md). La reparación del tramo final sigue siendo válida para un corte elegido con todas las marcas y todos los movimientos brownianos. Las constantes se mantienen cuando $n/d$ diverge. No encontré un contraejemplo en los dominios enunciados. En §6 doy además una cota más fina en el mismo evento y una versión simétrica para dos alturas de razón arbitraria, ambas $\ge\ell^\kappa$.

Se entienden bandas de filas consecutivas, con una realización común de cada tipo y ventanas de grado fijo, como en [74, §§1 y 4]. En (4) se cuantifica sobre todas las trayectorias **óptimas** y todos los cortes que las realizan. En cada unión pura se fija el mismo apoyo en todas las subbandas que se componen. En (6) se maximiza la suma ya centrada en las duraciones de cada pieza. Si las dos pendientes de apoyo difieren, devolver los centros antes de maximizar introduce un término lineal en el corte.

## 1. Construcción simultánea en duraciones comparables

Fijo $\eta>0$, un grado de excepción $A$, el exponente $\nu$ de alturas y una ventana polinómica ampliada que cubra redondeos y cortes. Para los pares enteros de la ventana y las bandas consideradas hay a lo sumo $C\ell^P$ pruebas para cierto $P$ fijo. Se puede usar un orden de momento $r>(A+P+2)/\eta$ y pagar las otras excepciones con esa misma holgura en el exponente de probabilidad. Todo ello se fija antes de observar trayectorias.

Para Poisson, en un par entero de duración $V$ con $\mu=V/j\asymp\ell$, tomo $\mu$ como parámetro de crecimiento y como pendiente. Se tiene $j\le\mu^{\nu+1}$ para $\ell$ grande. Uso [55, §1, parte 3](55_comparacion_en_ley.md) con el grado $\nu+4$ que permite [60, (1)](60_centro_fisico_y_topologia.md) a grado $\nu+1$. La pendiente $\mu$ está en el interior del dominio de [44, §1](44_base_de_la_induccion.md) en todas las alturas pertinentes. La cota de [45, (2)](45_momentos_por_franjas.md) en un intervalo unitario que contiene cero estima el momento de orden $r$ en el punto $(0,0)$, tras trasladar el origen. Para visitas, el centro de caja difiere de $j g(\mu)$ en $O(s_j(\mu)\widetilde e_j)$ por [60, (1)]. Para el libre se usan [67, §3 y (4)](67_defecto_medio.md) con su propia comparación y centro final $j a(\mu)$. Sólo se está usando el resultado previo para cada prueba determinista.

Las visitas en esta comparación de momentos llevan inicialmente piso negativo. La ausencia de huecos de [44, §2] garantiza viabilidad simultánea para las duraciones consideradas. Así, al pasar a probabilidades basta agregar el fallo de ese evento. Bajo $m_0(\mu)$ se tiene $j\le C\ell^{1/50}\le\lfloor\ell^{1/20}\rfloor$. Las cotas [44, (6a)–(6b)] en la tangente de $\mu$ encierran ambas leyes de Poisson entre $j a(\mu)\pm C_A\log^C\ell\,s_j(\mu)$. Para las visitas el cambio a $j g(\mu)$ está cubierto por la extensión de base de [60, (1)].

Por Markov y unión tenemos [74, (3)] en las puntas enteras. En puntas reales el intervalo exterior y el interior cambian $V$ a lo sumo en dos y se mantienen en un rango comparable ampliado. La monotonía en inclusión vale para los dos máximos de Poisson, también en puntas que son marcas. El cambio de $j g_D(V/j)$ es $O(1)$ por los apoyos acotados de [57, (2)](57_centro_de_forma.md) y la derivada de $a$. Se obtiene (3) simultánea en puntas reales.

Para $\theta,\mu\asymp\ell$, $x=\mu/\theta$, defino
$$
 B_D=j\big(g_D(\theta)+b_D(\theta)(\mu-\theta)-g_D(\mu)\big),
 \qquad P_\theta=j\sqrt\theta\,(\sqrt x-1)^2 .
$$
Para el libre $B_D=P_\theta$. Para las visitas, [64, (2)](64_curvatura_de_la_forma.md) con cualquier $0<\gamma<1/500$ y $H>\nu+1$ da
$$
 |B_D-P_\theta|
   \le C\ell^{-\gamma}\big(P_\theta+j\sqrt\ell\,\ell^{-2H}\big).
$$
El último sumando entre paréntesis dividido por $s_j(\theta)$ cuesta $O(\ell^{2\nu/3-2H})=o(1)$. Se **resta** $B_D$ al error de (3), obteniendo los dos signos de [74, (1)–(2)]. El control es determinista para todos los apoyos y evita una unión sobre pendientes que pudieran ser elegidas al cortar. Aquí bastan los exponentes originales de [55]–[67].

## 2. Duraciones arbitrarias y ley browniana

**Poisson.** Para $V\ge0$ escribo $\mathcal T_{j,\theta}=j a(\theta)+b(\theta)(V-j\theta)$. La prueba de [44, (8)] da para el libre, y por dominación para las visitas,
$$
 D_j-\mathcal T_{j,\theta}
 \le C_A\log^C\ell\, s_j(\theta)
       +C\ell^{-1/200}j\sqrt\ell-cP_\theta .
$$
Hasta $m_b$ sirve directamente [44, (6a)] incluso si $j<m_0$, alguna fila no aporta ninguna marca o $V=0$. Más arriba se divide en bandas de altura entre $m_b/3$ y $m_b$ y se aplica (6a) en sus duraciones efectivas. Pueden ser arbitrarias dentro de la ventana. La convexidad de $(\sqrt x-1)^2$ da la penalización total con pesos proporcionales a las alturas, y el error por fila en unidades $\sqrt\ell$ es a lo sumo un polilogaritmo por $m_b^{-2/3}=O(\ell^{-1/30})$. Es esencial que (6a) incluya las duraciones largas de [44, §4.1], pues una suma de duraciones comparable no controla cada sumando.

Para cambiar la tangente, sea $k=m_0(\theta)=\lceil\theta^{1/50}\rceil$. De [60, (1)] en esta altura de base se deduce
$$
 \frac{|g(\theta)-a(\theta)|}{\sqrt\ell}
       +\sqrt\ell\,|b_\theta-b(\theta)|
 \le C\widetilde e_k(k^{-2/3}+k^{-1/3})
 \le C\ell^{-1/150}.
$$
El costo adicional es $\le C\ell^{-1/150}j\sqrt\ell(1+|x-1|)$. En $x\notin[1/2,2]$ se cumple $1+|x-1|\le C(\sqrt x-1)^2$. Se absorben tanto este costo como el error de orden $\ell^{-1/200}j\sqrt\ell$ en una fracción de $P_\theta$, aun si $V/(j\theta)$ crece con $\ell$. El polilogaritmo cabe en $\ell^\eta$. Esto completa (1) para Poisson.

**Browniano con deriva uno.** Uso el escalamiento de [28, §1](28_suavizado_browniano.md) y el control en un punto de [44, §4.1]. Para puntas enteras,
$$
 D_j(u,v)\ \stackrel{\rm ley}{=}\ V+\sqrt V L_j^B(0,1),
 \qquad |D_j(u,v)-V-2\sqrt{jV}|\le K_{\log}\sqrt V\,j^{-1/6}
$$
en la segunda expresión salvo fallo de potencia arbitraria, con $K_{\log}$ polilogarítmico. En $V=0$ el peso es cero. Se hace la misma unión finita de §1. Para redondear hacia afuera se prolonga una trayectoria de la caja real por la primera y última fila. Para la cota inferior se prolonga una de la caja entera interior. El costo por las dos prolongaciones es polilogarítmico por la oscilación en intervalos unitarios y unión. Así se justifica el redondeo sin suponer monotonía del peso browniano.

El cambio de la forma es $O(1)$ para $V/j\asymp\ell$ y $O(1+\sqrt j)$ en general. Este segundo costo es $o(P_\theta)$ uniformemente en $x\notin[1/2,2]$. El error de la duración redondeada se acota por $C K_{\log}s_j(\theta)(1+|\sqrt x-1|)$, pues $\sqrt{V+2}\le\sqrt V+\sqrt2$. Como $P_\theta/s_j(\theta)=j^{2/3}(\sqrt x-1)^2$, se absorbe la parte lineal por $P_\theta/2+C K_{\log}^2s_j(\theta)$. En duración comparable se obtiene directamente (3) y se usa la identidad exacta de tangente. Así se tienen (1)–(3) en un mismo evento para las tres leyes.

El evento suficiente se construyó con pruebas de relojes y movimientos antes de elegir las puntas. Las comparabilidades de pendientes se amplían desde el comienzo por factores fijos. En particular se puede usar una misma realización en todas las subbandas y en cada unión pura. Basta la intersección de los eventos individuales de los tipos considerados para esta parte, cualquiera sea su acoplamiento.

## 3. Bisección y cambio de pendiente después de elegir un corte

Escribo $h=\ell^{\eta/2}$ para $0<\kappa<1$, $0<\eta<\kappa/100$ y tomo $\ell^\kappa\le L\le n$. En una trayectoria óptima pura todos los tramos de filas son óptimos entre las puntas heredadas. En Poisson los tiempos son distintos casi seguramente en la realización entera. Al partir en filas disjuntas una marca en el corte sólo puede estar en una de ellas. Esto permite mejorar cualquier tramo que admitiera mejora y concatenar de nuevo con puntas cerradas. El argumento incluye filas omitidas del libre. En el browniano se usan las particiones no decrecientes. Son las reglas de composición de [44, §2] y [67, §3]. Esta propiedad es para los pesos crudos y sus tangentes comunes a las subbandas.

Sea $V_j=j\theta_j$ la duración del tramo conservado en una etapa de [74, §2]. Se parte de $\theta_n=\theta\asymp\ell$. Si $\theta_j\in[\theta/2,2\theta]$ e $i=\max(L,\lceil j/2\rceil)$ con $j>L$, se comparan la cota inferior en el tramo entero y las dos superiores en las partes, todas en la tangente de $\theta_j$. De la cancelación exacta de esos centros se obtiene
$$
 i\sqrt{\theta_j}\big(\sqrt{\theta_i/\theta_j}-1\big)^2
 \le C h^2\sqrt{\theta_j}
       (j^{1/3}+i^{1/3}+(j-i)^{1/3}).
$$
Aquí aún no se sabe que $\theta_i$ sea comparable, y el tramo descartado puede tener sólo una fila o duración nula. Es justamente el uso de (1) a toda duración lo que evita la circularidad. Puesto que $j\le2i$,
$$
 |\sqrt{\theta_i/\theta_j}-1|\le C h i^{-1/3}=o(1),
 \qquad |\log(\theta_i/\theta_j)|\le C' h i^{-1/3}.
$$
La suma sobre cualquier lista inicial de pasos es $O(hL^{-1/3})=o(1)$. En efecto los techos al dividir por dos dan tamaños anteriores al menos $2i-1$, con un único posible paso adicional al imponer $L$. Esto cierra por inducción el rango de pendientes y da $|\theta_L/\theta-1|\le C hL^{-1/3}$. Multiplicando por $L\theta$ resulta (4) sin un factor $\log(n/L)$. Desde el extremo opuesto se conserva la parte inicial en cada paso.

## 4. Reparar la salida del prefijo

Para [74, (5)] tomo $0.95\ell\le\lambda\le1.05\ell$, $m=n+d\le\ell^\nu$, $d\ge\ell^\kappa$, $n\ge d/2$, $t_0=n\lambda$, $t=t_0+w_d z$. Las escalas sin argumento usan $\lambda$. Como $m\le3n$ y $|u|\le R_0w_m$, la duración $t_0-u$ es positiva y comparable con $n\lambda$, aun si $n$ sólo es $\ell^\kappa/2$. En la tangente de $\lambda$ su penalización vale a lo sumo
$$
 n\sqrt\lambda\,\big(u/(n\lambda)\big)^2\le C s_n .
$$
Por (2) el valor en $t_0$ es finito y al menos $-Ch^2s_n$. En caso de inviabilidad en $t$ la cota superior del incremento es automática.

Con $L=\lceil d(1+|z|)^{3/2}\rceil$, si $L\ge n/10$ usamos (1) directamente en $t$. El costo $Ch^2s_n$ alcanza, pues $n\le10L\le20d(1+|z|)^{3/2}$. Si $L<n/10$, $|t-t_0|\le w_L$, de modo que $\theta=(t-u)/n=\lambda+O(w_n/n)$. Tomo cualquier óptimo hacia $t$ y el corte $p$ que inicia sus últimas $L$ filas. Por (4) aplicado en esa pendiente efectiva y $w_L(\theta)\asymp w_L$,
$$
 |t-p-\lambda L|\le Ch w_L+
            (|u|+|t-t_0|)L/n\le C'h w_L,\qquad
 |t_0-p-\lambda L|\le C''h w_L .
$$
El factor $w_n L/n=w_L(L/n)^{1/3}$ impide una pérdida al crecer $n/d$. Ambas duraciones divididas por $\lambda L$ son $1+O(hL^{-1/3})=1+o(1)$. En particular $p<t_0$ también si el corte se tomó de una trayectoria hacia una salida posterior a $t_0$.

La trayectoria hasta $p$ puede conservarse y completarse desde $p$ hacia $t_0$ por (2). Indicando con un superíndice la banda final de $L$ filas, la comparación exacta en la pendiente **fija** $\lambda$ es
$$
 D_{n,\lambda}(u,t)-D_{n,\lambda}(u,t_0)
 \le D^{\rm fin}_{L,\lambda}(p,t)-D^{\rm fin}_{L,\lambda}(p,t_0).
$$
Se usa igualdad al cortar el óptimo original y desigualdad al armar el competidor. El término del prefijo se cancela, incluso su parte afín. La pendiente efectiva $\theta$ sólo se usó para estimar la posición de $p$. El cuadrado en (2) para la reparación es a lo sumo $C h^2L^{-2/3}$, y al multiplicar por $L\sqrt\lambda$ cuesta $C h^2s_L$. Con (1) para la otra salida resulta
$$
 D_{n,\lambda}(u,t)-D_{n,\lambda}(u,t_0)
 \le C\ell^\eta s_d(1+|z|)^{1/2}.
$$
Se obtiene así también la mejora mencionada al final de [74, §3]. No se usó una ley condicional en $p$ ni una independencia entre el óptimo y el competidor.

## 5. Interfaz de dos leyes y los dos cortes interiores

En [74, (6)] se compara cada candidato con el mismo $u$ y corte $t_0$. El prefijo y la banda final conservan cada uno su tangente. Para $x=1-2zd^{-1/3}\ge0$ la pérdida en la segunda, dividida por $s_d$, está gobernada por
$$
 d^{2/3}(\sqrt x-1)^2
   =\frac{4z^2}{(1+\sqrt x)^2}
   \ge \frac{z^2}{1+|z|d^{-1/3}}
   \ge \frac{z^2}{1+|z|}.
$$
Incluso usando el término más grande $C\ell^{2\eta}(1+|z|)^{1/2}$ de (5), la pérdida lo domina junto con $C\ell^\eta$ en $|z|\ge\ell^{6\eta}$. El cociente del primer costo por la pérdida es allí $O(\ell^{-\eta})$. Esto excluye todos esos cortes. El máximo es finito y se alcanza por semicontinuidad superior sobre el conjunto compacto de cortes y por viabilidad en $t_0$. Una recompensa semicontinua superior en $u$, con máximo real y dominio compacto en el rango dado, se cancela en la comparación. El argumento sirve también para la elección conjunta del óptimo y de $u$.

Para (8) hay dos aplicaciones distintas. La optimalidad de una trayectoria global implica la de la unión pura entre sus puntas heredadas.

* Si se unen las últimas $q+d$ filas, para $n>0$ la condición $n\ge q+d$ permite usar (7) con altura final $q+d$. Como $d\le q$, se tiene $|t_1-n\lambda|\le Cw_q\ell^{6\eta}$. Cuando $n=0$ esta cota se sigue de $t_1=u$. La pendiente de la unión difiere relativamente de $\lambda$ en $O(\ell^{6\eta}q^{-1/3})=o(1)$. Por (4) en las últimas $d$ filas,
$$
 |t_2-(n+q)\lambda|
 \le Ch w_d+\frac{d}{q+d}|t_1-n\lambda| .
$$
* Si se unen las primeras $n+q$ filas, entonces $n+q\ge d$, también para $n=0$, y (7) da $|t_2-(n+q)\lambda|\le w_d\ell^{6\eta}$. La pendiente de la unión inicial es comparable porque $m\le2(n+q)$. Por (4) en las últimas $q$ filas de esta unión,
$$
 |t_1-n\lambda|
 \le Ch w_q+\frac{n}{n+q}|t_2-(n+q)\lambda|+\frac{q}{n+q}|u| .
$$
El último sumando cuesta a lo sumo $Cw_q(q/(n+q))^{1/3}$. Si $n=0$ la interpolación se reduce a $t_1=u$.

Ambas cuentas dan $O(w_q\ell^{6\eta})$ y por tanto (8) con coeficiente uno para $\ell$ grande. La condición $n=0$ se interpreta omitiendo el bloque vacío. No hace falta aplicar (1)–(4) a altura cero.

## 6. Refuerzo al ajustar la longitud de la reparación

En el mismo evento se puede conservar el factor $h=\ell^{\eta/2}$ de (4) en los dos cortes. Con $n\ge d/2$ permito incluso $|u|\le R_0h w_m$. El costo en $t_0$ de §4 sigue siendo $O(h^2s_n)$. Tomo ahora
$$
 r=|z|/h,\qquad L_*=\lceil d(1+r)^{3/2}\rceil .
$$
Si $L_*\ge n/10$, $s_n\le C s_d(1+r)^{1/2}$. En el caso contrario se tiene $|t-t_0|\le h w_{L_*}$ y la pendiente efectiva es $\lambda+O(h w_n/n)\asymp\ell$. Las dos desviaciones de las duraciones finales en §4 siguen acotadas por $Ch w_{L_*}$, porque $w_nL_*/n\le w_{L_*}$. Se conserva $hL_*^{-1/3}=o(1)$. La misma reparación da
$$
 D_{n,\lambda}(u,t)-D_{n,\lambda}(u,t_0)
       \le C h^2 s_d(1+|z|/h)^{1/2}.
$$
En la primera racionalización de §5, $h d^{-1/3}\le1$ para $\ell$ grande. La penalización dividida por $s_d$ es por tanto al menos $c h^2r^2/(1+r)$. Para un óptimo esto obliga a $r^2/(1+r)\le C(1+\sqrt{1+r})$, luego $r\le C'$. Resultan
$$
 |t-n\lambda|\le Ch w_d,\qquad
 |t_1-n\lambda|\vee|t_2-(n+q)\lambda|\le Ch w_q
$$
en los respectivos dominios de (7) y (8), usando en la segunda cota las mismas interpolaciones de §5. Los factores constantes son independientes de las razones de alturas.

También se obtiene una versión simétrica para dos bandas de alturas $n,d\ge\ell^\kappa$, $m=n+d\le\ell^\nu$, con puntas $u,v$ en la ventana y $|v-u-m\lambda|\le R_0h w_m$. Para cualquier maximizador de la suma de las dos bandas centradas en $\lambda$,
$$
 \left|t-\left(u+\frac{n}{m}(v-u)\right)\right|
                  \le Ch w_{\min(n,d)} .
$$
Si $n\ge d$, el argumento anterior se hace en coordenadas relativas a $v-m\lambda$. El corte nominal es $v-d\lambda$ y su distancia a la interpolación es a lo sumo $R_0h w_d(d/m)^{1/3}$. Si $d>n$, se invierte el orden de las bandas, las filas y el tiempo. Los incrementos brownianos se invierten con $B(s)\mapsto-B(-s)$ y las marcas de Poisson con $s\mapsto-s$, manteniendo los pesos y duraciones de los tramos correspondientes. El corte nominal es ahora $u+n\lambda$ y el error de interpolación es a lo sumo $R_0h w_n(n/m)^{1/3}$. Son cambios de coordenadas de las desigualdades simultáneas en los tramos originales, válidos incluso si se escogieron $u,v$ al mirar la realización.

## 7. Uso en sustituciones de leyes

Contrasté el uso de (7)–(8) en [75, §§2–4](75_tasa_puntual.md). Aquí el umbral de base es $m_b=\lfloor\ell^{1/(20J)}\rfloor$ de [75, §2]. Si $l>m_b$ se divide en $d=\lfloor l/2\rfloor$ y $q=l-d$. Entonces $m_b/3\le d\le q\le2d$ y después del primer paso $n=m-l\ge l$. Para los parámetros de [75], $m_b/3\ge\ell^\kappa$ eventualmente. Los dos productos que se comparan son exactamente las dos agrupaciones puras de §5. Al detenerse, el prefijo tiene altura al menos la de la última banda y se puede aplicar (7) a ambos productos.

Con $U=\ell^{8\eta}$, en las ventanas deterministas de (8) las duraciones de las bandas de alturas $q,d$ son las nominales por $1+O(U d^{-1/3})$. Si $n>0$, la duración de la primera banda es la nominal multiplicada por $1+O(n^{-1/3}+U q^{-1/3})$, pues $m\le2n$. Así las piezas son viables simultáneamente en **todo el rectángulo** salvo fallo de potencia arbitraria. Si $n=0$ se identifica la primera punta con $u$ y se restringe el perfil al soporte permitido. El paso de crudo a piso dentro de las ventanas queda justificado para comparar leyes de máximos. Es importante por el requisito de núcleos reales de [29, §1](29_varias_sustituciones.md).

Primero se compara cada máximo original con la versión restringida con piso mediante un fallo de probabilidad pequeña. Después se aplican las comparaciones a las leyes incondicionales de las piezas restringidas, usando la independencia de las bandas disjuntas en la construcción de [75]. El evento de localización involucra todas las piezas. Condicionar en él podría perder esa independencia. Para [73, (1)](73_traslacion_vertical.md) alcanza $2^{2/3}U+1\le d^{1/3}/8$, consecuencia de $\eta<\kappa/100$. Para aplicar la comparación de núcleos hasta $R_e$ de [72, (3)](72_potencia_casi_media.md) se necesita además $2U\le R_e$. Esto se cumple por la elección $9\eta<1/(10000J)$ en [75, §2]. La comprobación aquí se refiere a la interfaz de localización y recorte. La tasa de distribución usa adicionalmente los insumos de comparación y traslación de aquellas notas.
