# Concentración a toda anchura por la medida de curvatura

Damos un contraste de [la prueba por covarianzas](../prueba/35_franja.md) con [V068 §8](../../objetivo_2/anticoncentracion.md). No se presupone (CU). Tomamos parejas en $|i|\le D R_T$, $|k-cT|\le D R_T$, permitiendo traslación común y precios arbitrarios $b_{ik}$, incluso $-\infty$ para prohibir parejas. Los precios son deterministas, o se condiciona en ellos si son conjuntamente independientes de la losa. Sea $M=\max_{i,k}\{\mathcal H_T(i,k)+b_{ik}\}$. Mantenemos $-\infty$ sin acceso. No se descompone el precio en sumandos de entrada y salida.

Para $T\ge1$, $h\ge0$ y $A_*$ suficientemente grande fijo, con $a=A_*(1+h)$,
$$
 \sup_{z\in\mathbb R}\mathbb P\{z\le M\le z+h\}
 \ \le\ C_D\min\left(1,\sqrt{\frac{w_{1/B_T}(r)}{w_{1/a}(r)}}\right)
 \ \le\ C'_D\min\left(1,\left(\frac{1+h}{B_T}\right)^{\alpha/2}\right).
 \tag{Concentración}
$$
La segunda desigualdad usa (Radios). El primer mayorante recupera directamente el exponente $1/2$ de V068 bajo (CU). Sin ella descarta átomos en los límites finitos de los máximos a escala $B_T$, incluso al variar la dirección en compactos interiores. Para pasar al límite en un punto usamos un intervalo abierto de radio $\epsilon$ en unidades de $B_T$, la cota uniforme y luego $\epsilon\downarrow0$.

## Escalas y pisos

Basta tratar el caso de alguna pareja permitida. Restamos el máximo de los precios, trasladando $z$. Sea $s_*=t_r(a)$, con $A_*$ bastante grande para tener $s_*\ge s_0$ del capítulo de la franja. Si $s_*>T$ el primer mínimo vale uno. En otro caso hacemos
$$
       m=\lfloor T/s_*\rfloor,\qquad s=T/m\in[s_*,2s_*],
       \qquad B_s\asymp a,\quad B_s>h .
$$
Por (Reloj) y (Radios),
$$
       \frac{R_T}{m R_s}
        =\frac{w_{1/B_T}(r)}{w_{1/B_s}(r)}
        \asymp\frac{w_{1/B_T}(r)}{w_{1/a}(r)} .
$$
Así basta $m$ grande. Para (Moderado) se usan a lo sumo $C_D(1+m^{2\Theta})$ celdas iniciales. Por (Puentes) y acceso para una pareja de precio cero, salvo error $C_q m^{-q}$ para cada $q$ fijo se tiene $M\ge-mB_s$, pues $m B_s/B_T\ge d m^{1-\Theta}$. Un ganador de $M$ entonces tiene premio centrado sin precios $\ge-mB_s$. Pagamos una vez el fallo de este piso y el de (Moderado), absorbibles por el mayorante buscado ya que $R_T/(mR_s)\ge1/m$.


## Coronas y varianza del indicador

Sea $x=z+h$. En el evento del intervalo y los éxitos anteriores elegimos un ganador con una regla medible. En el tubo central de radio $A_0 R_T$, con $A_0$ fijo grande según $D$, se usa (Covarianza-cajas) con $F=\{M>x\}$ y las cajas de todos los pasos con celda de inicio que toque el tubo. Se pide para $A_Q$ que el ganador esté en el tubo y tenga un paso moderado desde esa celda en el paso de la caja $Q$, además de las condiciones de intervalo y éxitos. Una realización de (Caja-alta) en esa caja daría $F$ por sustitución del paso, pues conserva las filas en sus puntas y supera el precio por más de $h$. Cada realización a contar aporta al menos $m/2$ cajas y su número posible es $\le C_{A_0}m R_T/R_s$. Queda una cota $C_{A_0}\sqrt{R_T/(m R_s)}$.

Para el resto usamos las coronas en que el máximo del módulo de la coordenada transversal del ganador dividido por $R_T$ pertenece a $(A,2A]$, $A=A_0 2^\ell$, $\ell\ge0$. Basta $A\le C_D T$ por monotonía de la fila física entre las dos ventanas de extremos. Tomamos las cajas cuya celda de inicio toca el tubo de radio $2A R_T$. En cada realización de la corona se retiene un instante de visita a distancia $>A R_T$. Se descartan los pasos que contienen ese instante en su clausura, a lo sumo dos. Para cada una de las al menos $m/4$ cajas restantes de pasos moderados del ganador, tras el reemplazo se obtiene una trayectoria de valor $>x$ que sigue saliendo del tubo de radio $A R_T$.

Si $x\ge-\delta A B_T$ para $\delta>0$ suficientemente chico, $F$ es la existencia de una trayectoria de valor $>x$ saliendo de ese tubo. Es un suceso creciente y $\mathbb P(F)\le C_D e^{-d A}$ por (Exceso-total) desde la ventana de entrada y precios no positivos. Para $x<-\delta A B_T$ tomamos $F=\{M>x\}$, con $\mathbb P(F^c)\le C_{D,q} A^{-2q}$ por (Puentes) en la pareja de precio cero y acceso, pues $A\le C_D T$. Aplicando en ambos casos (Covarianza-cajas) con $A_Q$ que exige también la corona y que el paso moderado de $Q$ no se haya descartado, se obtiene el mayorante
$$
          C_{D,q} A^{1/2-q}\sqrt{R_T/(m R_s)}
$$
por corona. Se suma con $q>1/2$. El producto de las probabilidades complementarias en (Covarianza-cajas) permite sumar sin una pérdida de exponente.

