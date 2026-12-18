# Precios y localización al cambiar de franja

## 1. Coordenadas comunes

Usamos $m(t)=\lfloor cTt\rfloor$, la red $\mathcal G=\Delta_T\mathbb Z$ y $\delta=t-s>0$. Para $x=i\Delta_T$, $y=j\Delta_T$ escribimos
$$
  P^T_{s,t}(x;y)=
 \frac{H_{Ts,Tt}(m(s)+i,m(t)+j)
       +r_0(m(t)+j-m(s)-i)-T\delta v(r_0)}{\sigma T^{1/3}} .
$$
Se usa $-\infty$ sin acceso. Hay composición exacta en $\mathcal G$. La ley de este núcleo es la de
$$
           \delta^{1/3} D_{T\delta}(\delta^{-2/3}x;\delta^{-2/3}y)
$$
con desplazamiento central $m(t)-m(s)$. La referencia $P^\infty_{s,t}(x;y)=\mathcal L(x,s;y,t)$ en el continuo tiene la expresión en ley con $R_1$ en lugar de $D_{T\delta}$. Usaremos los dos campos independientes. En cada uno se conserva la dependencia entre intervalos temporales que se solapan.

Fijamos constantes positivas $a,S,A,L,b$, con $0<a<S$ y $A,L,b\ge1$. Usamos $H$ entero grande, $H\le(\log T)^{1/10}$, $q=H^{1/3}$. Las duraciones de interés cumplen $e^{-LH}\le\delta\le S$. Los costos $e^{-bH}$ siguientes se pueden imponer a la vez en listas de hasta $e^{C H}$ intervalos para $C$ fijo, aumentando el parámetro de costo antes de la unión. Todas las constantes son locales uniformes en la pendiente.

## 2. Tres estimaciones

**Techo.** Para cualquier $\lambda\ge1$ fija, con fallo $\le e^{-bH}$, para todo $x,y$ de la red propia del campo $P$,
$$
        P_{s,t}(x;y)\le C q^2+q |x|-\lambda q |x-y|.
 \tag{TechoCorte}
$$
El coeficiente de $|x|$ se mantiene al disminuir la duración. Para verificarlo en OSBD se repite [techos §1](../cuantitativo/techos.md) en las unidades de duración física $s'=T\delta$ con $D=C_0 q$ grande. En la celda inicial $j\le\delta^{-2/3}x<j+1$ usamos en (Multiescala) de [premio superior](../forma/premio_superior.md)
$$
         u=D^3+\alpha q D\delta^{1/3}|j|
$$
con $\alpha>0$ fijo pequeño. La celda requiere un número acotado de celdas de esa estimación y la unidad de altura es $(s')^{1/3}/D$. Después de cambiar a las unidades de esta nota resulta la cota
$$
 \frac{\delta^{1/3}}{\sigma D}
       \left(C D^3+\alpha qD\delta^{1/3}|j|
                     -k D^2\delta^{-2/3}|x-y|\right)
$$
con $k>0$, absorbiendo el redondeo en el primer término. El coeficiente deseado se obtiene con $\alpha\le\inf_K\sigma$, pues $|j|\le1+\delta^{-2/3}|x|$. Para el término negativo se toma $C_0$ grande según $\lambda,S$. El fallo sumado es $\le C(1+\delta^{-1/3})e^{-d D^3}$ y entra en el presupuesto por la elección de $C_0$. Aquí $s'\ge T e^{-LH}$ y no hay dificultad con el extremo superior de $D$ en esa prueba. La transferencia a la referencia es como en [techos §3](../cuantitativo/techos.md), con $H,\delta$ y las listas finitas de posiciones fijos mientras la duración física tiende a infinito en una dirección interior. Se agota por continuidad. No se aplica la convergencia sin tasa con un intervalo de tiempo que decrece durante el límite.

**Pisos.** Para $\delta\ge a$, con el mismo costo se tiene $P_{s,t}(x;y)\ge-C q^2$ en $|x|,|y|\le A q$ simultáneamente, por (PisoCaja). Para cualquier $\delta$ del rango, con el mismo costo,
$$
                    P_{s,t}(y;y)\ge-C q^2
                           \qquad (|y|\le A q).
 \tag{PisoDiagonal}
$$
Se cubre por $C(1+q\delta^{-2/3})$ cajas de radio dos en las unidades de la duración, se traslada a un centro cercano de la red y se usa (PisoCaja) con $D=C_0 q$ con $C_0$ suficientemente grande. La conversión multiplica por $\delta^{1/3}\le S^{1/3}$.

**Redondeos en la referencia.** Para $|x|,|y|,|x'|,|y'|\le A q$ y $|x-x'|,|y-y'|\le C_1\Delta_T$ con $C_1$ fijo, simultáneamente con fallo $\le T^{-2}$,
$$
       |P^\infty_{s,t}(x;y)-P^\infty_{s,t}(x';y')|\le T^{-1/4}.
 \tag{RedondearCorte}
$$
En (ModuloCaja) de [módulo](../cuantitativo/modulo.md) se usan $h=(1+C_1)\delta^{-2/3}\Delta_T$, radio $1+A q\delta^{-2/3}$, $D=C_2(1+A q\delta^{-2/3}+(\log T)^{1/3})$, $u=C_2\sqrt{\log T}$. El costo del término gaussiano incluye $O(T^{2/3}(1+q))$ ventanas y se toma $C_2$ grande. Multiplicando por $\delta^{1/3}$ se absorben $T^{-1/3}\sqrt{\log T}$ y $T^{-2/3}e^{O(H)}(1+\log T)$.


## 3. Recorte de una cadena con pocos tramos

Sea $f$ un dato en $\mathcal G$ que puede tomar $-\infty$ y satisface
$$
       f(x)\le A q^2+A q|x|,\qquad
       f(x_0)\ge -A q^2\quad\text{para algún }|x_0|\le A q .
 \tag{DatoCorte}
$$
También se admite un dato de dominio $\mathbb R$, con los mismos requisitos y sin hipótesis de continuidad, si la primera franja es de la referencia. Las posiciones intermedias pueden estar restringidas a la red para una composición con el paisaje. Supongamos que hay entre uno y tres tramos, con el primero de duración al menos $a$, y que el destino $y$, $|y|\le A q$, está admitido en todos los cortes intermedios. El valor es el supremo de $f$ más los precios a lo largo de la cadena, con $-\infty$ permitido y la convención de acceso del §1. Para el uso con datos de dominio continuo los supremos contra campos continuos se pueden tomar sobre un conjunto denso numerable de parejas posición y altura.

Existe $J$ fijo tal que, con costo $\le e^{-bH}$, simultáneamente para todos esos destinos, se obtiene el mismo valor restringiendo todas las posiciones libres a $[-Jq,Jq]$, y el valor está entre $-Cq^2$ y $Cq^2$. En efecto una opción es ir del ancla a $y$ y quedarse en esa coordenada en todos los cortes. Las dos versiones del piso dan la cota inferior. Si $V$ es la suma de las distancias de los tramos, toda posición tiene módulo $\le A q+V$. Sumamos (TechoCorte) con $\lambda>A+4$ y (DatoCorte). Queda la cota $C' q^2-q V$. Se elige $J$ después de las constantes de las dos estimaciones para excluir todos los candidatos exteriores con margen. No hace falta independencia entre el recorte, el dato y los precios si se dispone simultáneamente de las hipótesis deterministas sobre el dato.

## 4. Regularidad del perfil que llega de un tiempo macroscópico

Sea $a\le t\le S$ y $F(x)=\sup_{z\in\mathcal G}\{f(z)+P^T_{0,t}(z;x)\}$ con (DatoCorte). Para cualquier $J$ fijo, dada $e^{-LH}\le\delta\le S$ con $\delta^{2/3}q\le1$, salvo probabilidad $\le e^{-bH}$, $F$ es real en la ventana $[-Jq,Jq]\cap\mathcal G$ y satisface allí
$$
       |F(x)-F(x')|\le C\delta^{1/3}
           \big(q^2+q\delta^{-2/3}|x-x'|\big).
 \tag{PerfilCorte}
$$
Aplicamos §3 a los destinos de esta ventana con la constante espacial ampliada. Usamos después (ModuloCaja) en la caja ampliada para orígenes y destinos y la duración $t$, hasta distancia $h=q\delta^{2/3}$ en las coordenadas comunes. En las unidades de la duración, radio y distancia se multiplican por $t^{-2/3}$. Si la distancia excede uno se parte en un número acotado de incrementos del tamaño permitido, pues $t\ge a$. Se usan $D=C_2 q$, $u=C_2\sqrt H$ para $C_2$ suficientemente grande para el fallo, incluidas $O(1+q/h)$ ventanas. Se obtiene para los incrementos del núcleo y por tanto de $F$ a esa distancia
$$
           C(q h+\sqrt{Hh}+T^{-1/3}H)\le C' q^2\delta^{1/3}.
$$
Se encadena en la red en a lo sumo $C(1+|x-x'|/h)$ pasos ya que $\Delta_T\ll h$. Esto da (PerfilCorte).

