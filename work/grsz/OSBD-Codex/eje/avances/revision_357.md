# Revisión independiente de [357] · Núcleo traspuesto del libre de Poisson

**15 de diciembre de 2026 UTC. Dictamen favorable.** Comprobé [357, §§1–4](357_comparar_perfiles_finales_por_el_nucleo_traspuesto_del_libre.md), SHA-256 82b5d0addb09062d554db0e09991e0a57574029c9093ceff994692f7370a6670. Se justifican (1)–(3) con las hipótesis declaradas en volumen finito. No hallé defectos en la trasposición, el acoplamiento adaptado, el cambio de ley ni las potencias. La afirmación vale para el proceso libre con perfil inicial fijo en $\mathcal W_m$ y relojes independientes de tasa uno. El traslado a las visitas queda pendiente.

## 1. Inversión con índices

El máximo al que se puede agregar la marca en $i$ es $x_i$, porque la entrada está ordenada y se aceptan filas vacías. El resultado $x_i+1$ puede propagarse en el instante a todas las filas siguientes. Esto coincide con la convención del libre de [67, §§1–2](67_defecto_medio.md), d6081b91cbc7703c, y la actualización de alturas de prefijo de [05, §1](05_conteo_interior.md), 39da3a4378805f2e. Sólo se contrastan las definiciones. Ninguna de sus restricciones de escala se necesita para esta prueba.

Sea $l$ el último índice de valor $x_i$. Por integralidad, $U_i$ aumenta exactamente $[i,l]$ en una unidad. Para $y=U_i x$, el primer índice de valor $y_l$ es $i$, pues el anterior, si existe, vale a lo sumo $x_i$. Por tanto $V_l y=x$. Aunque $y_{l+1}=y_l$, la bajada sólo actúa hasta $l$. Recíprocamente, dado un $y$ y el índice de bajada $l$, sea $i$ el primer índice de valor $y_l$. En $x=V_l y$ el último índice de valor $x_i$ es $l$, aun si la bajada se une a la meseta anterior. Esto cubre los dos bordes y $m=1$.

Se invierten los pares estado e índice y después el orden temporal. A número fijo $k$ de marcas, las palabras de longitud $k$ con extremos $x,y$ quedan en biyección con las inversas de extremos $y,x$. Su peso es $m^{-k}$ bajo cada ley y en las dos el conteo tiene distribución $\mathrm{Pois}(mS)$. Se obtiene $Q_S(y,x)=P_S(x,y)$ sin exigir invertibilidad de $U_i$ a índice fijo ni una distribución estacionaria de alturas.

## 2. Dos procesos en la misma filtración

Bajo $\mathbb P_1$ el proceso inferior $\widetilde Y$ usa sólo los relojes comunes, de modo que es ordinario. Para un salto común, $V_j$ es monótono y conmuta con traslaciones constantes, lo que preserva la banda $0\le Y-\widetilde Y\le R$. Para un salto extra en $i$, la condición previa implica $Y_i-1\ge\widetilde Y_i\ge\widetilde Y_j$ para todo $j\le i$. Por ello se conserva el orden y la cota superior sigue por descenso de $Y$.

Si el sufijo estrictamente posterior a $i$ coincide, un salto común más a la derecha recorta ambos valores en $i$ con el mismo techo. Uno en $i$ resta uno a ambos y uno más a la izquierda los deja intactos. El sufijo sigue igual. Cada propuesta aceptada reduce en uno la diferencia de $i$ y después de llegar a cero se suspende la aceptación. Al pasar a las partes siguientes no se añaden saltos a la derecha. La inducción descendente se aplica sobre el suceso de al menos $R$ propuestas en cada parte, incluidas las propuestas que habrían sido rechazadas tras la coincidencia. El conteo ofrecido por parte tiene media $\lambda S/m=2R$. La unión de los fallos cuesta a lo sumo $m e^{-(1-\log 2)R}$. Es un error absoluto, sin condicionar en el destino $x$.

## 3. Cambio de ley y costo relativo

En las trayectorias etiquetadas se observan los tiempos y filas de $Y$ y, en cada salto, si participa $\widetilde Y$. Las propuestas rechazadas quedan fuera de esta información. En ella se conoce justo antes del salto si la fila dedicada está activa. En la ley del acoplamiento las dos tasas activas, compartida y exclusiva, son $1,\lambda$. En la referencia son $1/(1+\lambda),\lambda/(1+\lambda)$. La suma en la referencia es uno, así que $Y$ es allí ordinario. Las tasas en las demás filas o estados coinciden. El cociente referencia sobre acoplamiento da $1/(1+\lambda)$ en **cada** marca activa de la fila dedicada, incluidas las compartidas, y el cociente de esperas da $e^{\lambda D}$. Los cortes entre partes son deterministas y no portan marcas casi seguramente. Las intensidades están acotadas, y la multiplicación de densidades usa también la última espera hasta $S$.

Para verificar el momento, cambio la suma de tasas activas a $a=(1+\lambda)^{1-p}$ con las mismas proporciones de etiquetas. El cociente de esa ley sobre $\mathbb P_1$ es
$$
 L_a=\exp[(1+\lambda-a)D](1+\lambda)^{-pN}.
$$
Es una densidad de media uno por la construcción de tasas predecibles acotadas. Así $L^p=L_a e^{F(\lambda)D}$ con $F(\lambda)=p\lambda+a-(1+\lambda)$. Para $p>1$, $F(0)=F'(0)=0$ y $0\le F''(\lambda)=p(p-1)(1+\lambda)^{-p-1}\le p^2$. Esto permite usar $D\le S$ sin suponer independencia del conteo y la duración ni una ley de Poisson condicional en $D$.

Para $A=\{Y(S)=x\}$ y $p=K^3$, Hölder aplicado a $\mathbb E_1[L\mathbf1_A]$ da
$$
 P_S(x,y')\ge \mathbb P_1(A)-m e^{-dR}
 \ge P_S(x,y)\exp\left[-\frac{K^2+S p^2\lambda^2/2}{p-1}\right]-m e^{-dR}
$$
cuando $P_S(x,y)\ge e^{-K^2}$. La primera desigualdad usa que $\widetilde Y$ es ordinario bajo $\mathbb P_1$. La segunda usa que $Y$ lo es bajo $\mathbb P_0$. El sentido es el de bajar la salida desde $y$ hasta $y'$.

Se tiene $S\lambda^2=4m^2R^2/S\le64K^{-10}$, luego $Sp^2\lambda^2/2\le32K^{-4}$. El exponente en valor absoluto es $O(K^{-1})$. El error relativo de desacople está acotado por $4K\exp[K^2-d(K^4-1)]$, pues $S\ge K^{20}$. Uniformemente, para $K$ grande el factor exponencial es al menos $3/4$ y el error relativo a lo sumo $1/4$. Esto prueba (1) sin restricción superior en $S$.

## 4. Masa descartada y multiplicidad

En cada salto toda altura aumenta en cero o uno. Con a lo sumo $2mS$ marcas, el conjunto de salidas cabe en $\prod_j [x_j,x_j+\lfloor 2mS\rfloor]$. La cola superior del total cuesta a lo sumo $\exp[-(2\log 2-1)mS]$. Al sumar las probabilidades pequeñas sobre ese producto queda (2), uniformemente en el rango de $x$. Si $\log S\le K^{1/2}$ entonces
$$
 m\log(2mS+1)\le4K(\log(8K+1)+\sqrt K)=o(K^2).
$$
Esto da el descarte de (3).

Bajar las primeras $a$ coordenadas conserva el orden. Si el salto de la imagen vale $g$, toda preimagen admisible exige $g-b\le l\le g$, además de $0\le l\le R$. Cada uno de esos enteros determina la preimagen. Se suman las $R+1$ comparaciones de (1) para cada salida de $\mathcal A$ en el umbral o por encima, y la masa del resto se agrega una sola vez. La multiplicidad es $\le b+1$ incluso si $b=0$. Tonelli permite conjuntos infinitos. Esto justifica (3).

Como control finito adicional, invertí las 127001 palabras de longitudes cero a cuatro para todos los perfiles ordenados en $\{-2,-1,0,1,2\}^m$, $1\le m\le5$. También comprobé los pasos comunes y extras en 4861 parejas con diferencia coordenada entre cero y dos. Las comprobaciones pasaron. La uniformidad proviene de los argumentos anteriores. No se obtuvo aquí un control de sustitución del libre por visitas ni de amplificación del error aditivo bajo otra medida.
