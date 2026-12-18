# OSBD a densidad fija · VI. Transiciones y barreras

Comparación con el punto fijo de KPZ para varias semillas, para datos generales y para la corriente de equilibrio observada en una región del espacio y el tiempo.

## Resultados del sexto tomo

Usamos las unidades $\sigma^3=\chi^2 v''/2$, $\tau=2\sigma^2/\chi$ y el núcleo de OSBD
$$
   P^T_{0,t}(x;y)=\frac{H_{0,Tt}(i,j)+r_0(j-i)-Tt v(r_0)}{\sigma T^{1/3}}
$$
con $i,j$ redondeos de $\tau T^{2/3}x$ y $cTt+\tau T^{2/3}y$, $c=v'(r_0)$. Dado un perfil determinista $f$ de crecimiento a lo sumo lineal y con un ancla de altura finita, se observa la evolución
$$
         U^T_t(y)=\sup_x\{f(x)+P^T_{0,t}(x;y)\}.
$$
Se conserva la altura de cada entrada al redondear su posición. Sea $U$ la misma evolución con el paisaje dirigido $\mathcal L(x,0;y,t)$ en lugar de $P^T$.

En un compacto de $t>0$ y $y$ las probabilidades de que $U^T$ y $U$ queden bajo una barrera cualquiera difieren a lo sumo en
$$
                             C\exp[-c_1(\log T)^{1/40}].
$$
Se pueden imponer todas las restricciones simultáneas, sin condiciones de regularidad. Si los tiempos distintos tienen separación mínima fija positiva, se obtiene el exponente $1/10$. Estas tasas se conservan para el equilibrio ordinario de OSBD comparado con la entrada browniana en el paisaje.

Para un número fijo de semillas en una ventana compacta y un solo tiempo se obtiene un error $O(T^{-\kappa})$ con $\kappa>0$ incluso si las entradas se aproximan entre sí. Las estimaciones son locales uniformes en la pendiente y los teoremas precisan la dependencia de las cotas del dato y la ventana.
