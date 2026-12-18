# Revisión independiente de [157] · La reducción a una pareja

**Dictamen favorable bajo [156, (1)] en su enunciado exacto.** Revisé [157](157_reducir_la_forma_a_una_pareja_con_error_de_orden_veintiun_decimos.md), SHA-256 f83216a8fc8c028351cb6b5408a615522172097a868deab5479a30de789d710d, con [156](156_cambios_sucesivos_en_una_malla.md) de prefijo f3a558366d172231. Verifiqué las hipótesis heredadas de [152] y las demás entradas del argumento. No encontré una objeción matemática. Al escribir $C_{\epsilon',\Gamma}$ en (2) se entiende que $\theta$ se fija en función de $\Gamma$, como en [154]. No se necesita uniformidad en $\theta\downarrow0$.

## 1. Raíz, signos y esquina

Se trabaja en cada raíz determinista con relojes independientes de Poisson de tasa uno y tiempo igual al número de filas por $\lambda=\ell$. Las pérdidas se anulan conjuntamente en inviabilidad. En particular la identidad de [117, (1)] sigue valiendo al expresarla en las pérdidas. Los intervalos del árbol son deterministas y todos los requisitos se imponen en la raíz entera. La orientación de la suma es
$$
 \Delta_M(U)=\sum_{Q\in\mathcal Q}\Delta_M(Q)
          -\sum_{\text{padres }P}\mathbb E\delta(A_P,B_P),
 \qquad \Delta_M(I)=\mathbb E D_I-\sum_{i\in I}\mathbb E c_i .
$$
Importa que para los padres se use el módulo de la media.

La extensión [138, (4)] permite $0<\alpha<\tau<1$, con $U$ de tamaño diádico $R$ y las posiciones aquí indicadas. Se tiene $R/M\le\ell^{-\theta}$, de modo que hay espacio para los márgenes. La elección $\zeta=1/6$ da $\alpha<1-\zeta$. La entrada de calibración conserva $\kappa_Dp(\lambda)$, imprescindible con $\alpha>1/2$. Su error antes de pérdidas es $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$. No se ha empleado la conclusión de [154] fuera de su rango.

En [129, (3)] la esquina se descompone por [117, (2)] en orden creciente a la izquierda y decreciente a la derecha. Las exigencias previas para cada pareja quedan en dos intervalos estrictamente exteriores, justo los de [138, §2]. El padre tiene $H\le\ell^{1+3\Gamma}<\ell^{11/6}$, dentro de la extensión de ambas cotas de [127, (1)]. A distancia $h$ caben a lo sumo $\min(h,l)$ parejas. La primera cota da $\ell^{-2+2\delta}$ hasta $\ell^\delta$. La segunda, con $\gamma=\delta>0$ fijo, da a partir de ahí
$$
 C\ell^{p-5/2}\sum_{h\le2l}\min(h,l)h^{-1/3}
          \le C'\ell^{p-5/2}l^{5/3},
$$
omitiendo las pérdidas. Como $H\ge2H_0>\ell^{1/3}$ y $3\delta<3/10$, la primera cantidad cabe en $H\ell^{-2-\delta}$. La segunda, respecto de $q_H\ell^{-5/6}$, tiene exponente $2x/3\le-\Gamma$ si $x\le-3\Gamma/2$, y $p+5y/3-x=-\Gamma$ en el resto. En el primer caso $l=H/2$ y son nulas las otras tres interacciones.

## 2. Aplicabilidad de [156]

En el intervalo restante $y\le x$ y $-3\Gamma/2<y\le3\Gamma/10$. Los redondeos dejan $l\asymp m\asymp\ell^{1+y}$, uniformemente porque $1+y>3/5$. Además $1+y\le1+3\Gamma/10<1.08$, $l\le H/16$ y $m\le H/64$. Cada grupo tiene de $7H/16$ a $H/2$ filas, y entre los dos hay $l$ o $2l$ filas libres. La frontera central deja $m$ filas libres por lado, $\max J-f\le H$, y tanto los grupos como las fronteras $f,f\pm m$ conservan márgenes de proporción fija. Los tres términos tienen exigencias previas vacías. En [152, §1] sirven, por ejemplo, $c=1/2,\ c_1=2/5,\ c_2=\theta/2,\ \zeta=1/6,\ C_0=1$. Se fija un grado común bastante grande para ambas raíces y las ventanas de los insumos.

Con $p=\max(x,0)/2,\ u=\min(x,0)$, $a_d-\theta$ vale $3\Gamma/10+x/5$ para $x\le0$ y $3\Gamma/10-x/40$ para $x\ge0$. Es no negativo. En particular
$$
 d\asymp\ell^{d_0},\qquad d_0=5/6+p/4-\Gamma/2-\theta,
 \qquad d_0-2p\ge(25/8)(4/15-\Gamma)-\theta>0.
$$
También $d_0-1/2\ge1/3-\Gamma/2-\theta>0$. Para $H>\ell$ se usan los cargos enteros de [126, §4] con cota de tamaño $H$, por [138, §1], que incluye la cota inferior posterior. El símbolo $H_0$ local de [126] se toma allí igual a $H$. Para $H\le\ell$ sirven los cargos nulos y $b=B=\lceil\ell^\xi\rceil$ de [136]. En ambos casos $b\lesssim\ell^{p+\xi}$, $B\lesssim\ell^{2p+\xi}$. Tomando $\xi$ y el margen $\eta$ de [152] suficientemente pequeños tras fijar $\Gamma,\theta$, se respetan $B\le d\ell^{-\eta}$, $d\le s_m\ell^{-\eta}$ y $D\ell^\eta\le d$. Finalmente $T_H\lesssim\ell^{z+\xi}$ con $z=p/2+x/3-5/6+\Gamma+2\theta\le-1/10+2\theta$. Así $T_H\le1$ eventualmente. Se puede usar $n=3$ en toda la familia.

## 3. Extremos de las seis potencias

Partí directamente de [156, (1)]. Al dividir por $q_H\ell^{-5/6-\Gamma}$, el factor común de los tres términos que llevan $L_H$ aporta $u-y/3+\Gamma$, pues $2p+u=x$. Se agregan respectivamente $-4a_d,\ p-d_0,\ 3z$. Los otros tres aportan $z+1/6-2x/3+\Gamma,\ z-x/3+\Gamma,\ p+u-1/3-2x/3+\Gamma$. En la tabla se omiten $\xi$ y la pérdida de [156].

| Término en [156] | Pendiente para $x<0$ | Pendiente para $x>0$ | Máximo en el intervalo cerrado |
|---|---:|---:|---:|
| $T_H q_H H^{-2/3}$ | $-1/3$ | $-1/12$ | $5\Gamma/2-2/3+2\theta$ |
| $T_H q_H/s_H$ | $0$ | $1/4$ | $11\Gamma/4-5/6+2\theta$ |
| $L_H(d/s_m)^4$ | $0$ | $0$ | $-4\theta$ |
| $L_H b/d$ | $4/5$ | $11/40$ | $101\Gamma/40-5/6+\theta$ |
| $L_H T_H^3$ | $9/5$ | $33/20$ | $183\Gamma/20-5/2+6\theta$ |
| $q_H Q_H H^{-1/3} b/s_H$ | $1/3$ | $-1/6$ | $\Gamma-1/3$ |

El primer máximo vale $-5(4/15-\Gamma)/2+2\theta<0$. El segundo, cuarto, quinto y sexto son menores o iguales a $-0.098,-0.159,-0.054,-1/15$ por los topes de $\Gamma,\theta$. El tercero requiere $\theta>0$. El mayor costo adicional por los topes es $5\xi$ en el quinto sumando. Se puede hacer que $5\xi$ más la pérdida de [156] sea menor que el menor de los seis márgenes. La esquina permite igualdad en la potencia objetivo, por lo que requiere reservar parte de $\epsilon'$. Esto da (2) uniformemente, aun con $x$ variable.

## 4. De las hojas a la pareja fija

Cada generación suma $q_R$, hay $O(\log\ell)$ generaciones y $q_R/R=1/\ell$. Por tanto se paga el mismo orden que en la calibración salvo pérdida arbitraria. En [142, (1)] las exigencias interiores son deterministas y $H_0\le\ell$. Las $R/H_0$ hojas aportan tras dividir por $R$ un error de orden $\ell^{-13/6}$. Hay $R/H_0-1$ parejas partidas y se usa [127, (1)] sólo en las dos filas de cada pareja, pagando $\ell^{-7/3}$ por fila después de normalizar. Ambos órdenes admiten la pérdida arbitraria. Queda $-R^{-1}\sum_{i,i+1\in U}\mathbb E_M Z_i$.

La raíz final puede ser menor que la auxiliar. [144, (1)] permite ambos órdenes a la misma pendiente y con el mismo convenio de cero. Para $r=\lceil\ell^{9/8}\rceil$ se pueden usar $c=1/10,\ c'=2/5$, pues $M\wedge M'\ge\ell^{1.54}$. Los dos errores relativos son $O(\ell^{-3/8})$ y $O(\ell^{-83/600})$. [127, (1)] controla el término faltante $\mathbb E_{M'}Z_{i'}/R$. No se seleccionó ninguna pareja consultando los relojes.

Finalmente $11/6+\Gamma=21/10-(4/15-\Gamma)$. Para cada $\epsilon>0$ se elige primero $\Gamma$ a distancia menor que $\epsilon/3$ del extremo superior, luego $\theta$ y las pérdidas. Se absorbe el logaritmo en la holgura restante. Queda (1) con el signo indicado. La estimación es para la media física de la pareja, y la sustitución por $J_*/\lambda^2$ al mismo orden requeriría el control local adicional señalado al final de [157].
