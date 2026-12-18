# Leyes locales de la altura en la característica

## 1. Los tres datos

Suponemos (CU) en un intervalo abierto y $\rho$ en un compacto interior con margen. Usamos
$$
 c=v'(\rho),\quad m=cT+O(1)\in\mathbb Z,\quad B=T^{1/3},\quad
 \sigma^3=\chi(\rho)^2v''(\rho)/2,\quad \tau=2\sigma^2/\chi(\rho).
$$
Fijamos el ancla inicial en cero. En el orden siguiente consideramos el valor entero $N_T$ y la ley de referencia de su versión centrada $X_T=(N_T+\rho m-Tv(\rho))/(\sigma B)$.

1. Para la semilla $N_T=H^+_{0,T}(0,m)$ la referencia es Tracy–Widom GUE.
2. Para el perfil plano en coordenadas centradas, con $h_i(0)$ entero y $|h_i(0)+\rho i|\le C_0$ en todas las filas, $N_T=h_m(T)$ tiene como referencia la ley de función de distribución $F_{\rm GOE}(4^{1/3}x)$ en $x$.
3. Para el equilibrio ordinario de gradientes $\mu_\rho$, $N_T=h_m(T)-h_0(0)$ tiene como referencia Baik–Rains en la normalización de [aplicaciones §1](../cuantitativo/aplicaciones.md).

Se supone independencia de la entrada respecto de los relojes posteriores. Sea $f$ la densidad continua de la referencia correspondiente, incluida la dilatación en el segundo caso. Para algún $\kappa>0$,
$$
 \boxed{\displaystyle
   \sup_{k\in\mathbb Z}
     \left|\sigma T^{1/3}\mathbb P\{N_T=k\}
               -f\left(\frac{k+\rho m-Tv(\rho)}{\sigma T^{1/3}}\right)
     \right|\le C T^{-\kappa}.}
 \tag{LocalKPZ}
$$
También se admite el redondeo de una altura de entrada browniana bilateral en las unidades del equilibrio, como en §2. Todas las constantes admiten uniformidad en la pendiente, el error acotado en $m$ y las perturbaciones indicadas. La conclusión es en error absoluto. En compactos donde $f$ es estrictamente positiva da error relativo de potencia.

## 2. Prueba y entradas más generales

Consideremos además cualquier función determinista $F$ sobre $\mathbb R$ de constante Lipschitz y valor absoluto en cero acotados por $C_0$. Escribimos $x_i=i/(\tau B^2)$. Usamos alturas iniciales **enteras** con
$$
       \left|h_i(0)+\rho i-\sigma B\big(F(x_i)+E_i\big)\right|\le C_0 .
$$
Aquí $E_i$ puede ser cero, el perfil centrado del equilibrio ordinario dividido por $\sigma B$ con ancla cero, o $\beta(x_i)$ para un movimiento browniano bilateral $\beta$ de varianza dos. Para permitir $F(0)\ne0$ no restamos una nueva ancla del dato modificado. Observamos $N_T=h_m(T)$. La referencia es
$$
       \max_{x\in\mathbb R}\{F(x)+\lambda\beta(x)+U(-x)\}
 \tag{DatoLocal}
$$
con $U$ la sección parabólica de Airy independiente y $\lambda=0$ si $E=0$, $\lambda=1$ en los otros dos casos. La afirmación (LocalKPZ) vale para la densidad de esta referencia, con constantes uniformes también en $F$.

En los problemas de entrada extensa, para $D$ grande, $D\le d_0 B$, el restringir a $|i|\le D B^2$ no altera el máximo salvo probabilidad $C e^{-c_0D^3}$. Es el recorte de [aplicaciones §1](../cuantitativo/aplicaciones.md), usando allí parámetro proporcional a $D$ suficientemente pequeño para que fuera de la ventana el techo quede estrictamente debajo del valor en cero, con margen superior al doble del error de redondeo en las alturas. Las constantes son uniformes incluso si $F$ cambia con $T$. En la semilla basta el único par y se trata primero $H$ real en acceso, omitiendo el resto. El fallo de acceso cuesta $C e^{-c_0T}$ y se puede reponer para $H^+$ al final.

El valor centrado antes de dividir es un máximo de [valor](valor.md) con $f_i=h_i(0)+\rho i$, destino $j=m$ de precio cero. En la semilla se usa sólo $i=0$ y precio cero. Por (Residuo) de [bandas](bandas.md) la clase de todos los valores es $\rho m-Tv(\rho)+\mathbb Z$. Para cualquier $0<\beta_0<1$ aplicamos (Banda) con $d=1+\beta_0$, eligiendo la ventana para **cada banda** con $D=L^{\alpha/2}$, $\alpha$ suficientemente pequeño, en el detalle $\phi_{2L}-\phi_L$ de [bandas §3](bandas.md), para $L$ grande y después $T$ grande. Se absorben los cambios de escala por $\sigma$ y el extremo $m-cT=O(1)$. El costo del recorte es $\le C L e^{-c_0D^3}$. Condicionando en la entrada antes de aplicar (Banda), se obtiene así (Detalle) uniformemente en los datos. No se pide que el dato de equilibrio elegido sea típico para ese paso.

Para cada dato de referencia fijo, por (SemillaPotencia) de [semilla](../cuantitativo/semilla.md) o (EntradaDestino) de [aplicaciones](../cuantitativo/aplicaciones.md), la función de distribución de $X_T$ difiere de la correspondiente de referencia en $\le C T^{-a}$ para algún $a>0$. Para un redondeo acotado la misma prueba se aplica por el margen en altura y (NivelAiry) en la ventana logarítmica de esa nota. Para ver (Detalle) en una referencia fija se puede realizar toda la sucesión de entradas por redondeo al entero más próximo, aun si la tolerancia $C_0$ del enunciado fuera menor que uno. En la prueba se permite aumentar $C_0$ en una unidad. Pasando a la referencia para cada $L$ grande fijo se deduce de [bandas §3](bandas.md) una densidad Hölder de cualquier exponente menor que uno con cotas uniformes en la familia.

Por último elegimos $L=T^\zeta$, $0<\zeta<\min(a,1/3)$. Recortamos de nuevo en $D=L^{\alpha/2}$ para (Inversion), reduciendo $\alpha$ si hace falta. Aun al multiplicar por $B$ el costo de este recorte es menor que toda potencia inversa de $T$. Aplicamos (TransferirLocal) con el error de distribución $C T^{-a}+C e^{-c_0D^3}$. Da (LocalKPZ) tomando cualquier $\kappa<\min(\zeta\beta_0,a-\zeta)$. En particular las comparaciones de las distribuciones acumuladas se usaron una vez establecida la regularidad hasta la malla entera.

## 3. Variación total con la referencia redondeada

En todos los casos anteriores, si $Z$ tiene la ley continua de referencia,
$$
  d_{\rm TV}\big(\mathcal L(N_T),
    \mathcal L(\operatorname{red}(Tv(\rho)-\rho m+\sigma B Z))\big)
                                     \le C T^{-\kappa'}
 \tag{TVLocal}
$$
para algún $\kappa'>0$. Aquí $\operatorname{red}$ redondea al entero más próximo. En cada celda el promedio de la densidad difiere del valor en el centro en $O(B^{-\beta_0})$ por §2. Para $|X_T|\le T^\epsilon$ se suman los errores puntuales en $O(B T^\epsilon)$ enteros, tomando $\epsilon$ pequeño respecto de $\kappa$ y $\beta_0/3$. Las dos colas restantes cuestan menos que toda potencia inversa por los momentos uniformes de [techos](../cuantitativo/techos.md) y [aplicaciones](../cuantitativo/aplicaciones.md) y su paso al límite. Esta comparación de leyes admite un acoplamiento con igualdad exacta de los enteros salvo el error indicado.

