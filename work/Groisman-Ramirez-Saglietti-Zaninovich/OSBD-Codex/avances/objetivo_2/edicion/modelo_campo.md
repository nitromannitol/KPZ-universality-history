## Modelo y dependencias

**Relojes y alturas.** En cada fila $i\in\mathbb Z$ suena un reloj de Poisson de tasa uno, independiente por fila. La actualización es $h_i\gets 1+\max(h_i,h_{i-1})$. Una conexión desde la fila $i$ a la $j$ cobra un punto por cada marca que usa quedándose en su fila o llegando desde la fila anterior. El premio máximo $H$ vale $-\infty$ sin acceso y $H^+$ usa cero en ese caso.

**Unidades.** La pendiente $\rho$ se denota también por $r_0$. La media de $h_{i-1}-h_i$ en el equilibrio ordinario de la recta es $\rho$. Con velocidad de crecimiento $v=v(\rho)$ y dirección $c=v'(\rho)$ tomamos
$$
       \sigma^3=\chi(\rho)^2v''(\rho)/2,\qquad
       \tau=2\sigma^2/\chi(\rho).
$$
Se escribe $i=\lfloor cTs+\tau T^{2/3}x\rfloor$ y $j=\lfloor cTt+\tau T^{2/3}y\rfloor$. El precio normalizado es
$$
       A_T(x,s;y,t)=
        \frac{H^+_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v}{\sigma T^{1/3}} .
$$

**Hipótesis e insumos.** Se supone (CU) en un intervalo abierto o se usa la prueba del [tomo III](forma/aplicacion.md). Las constantes son locales uniformes en la pendiente. Se usan el [paisaje](paisaje/osbd.md), el [equilibrio local](equilibrio_local.md) y las [direcciones](paisaje/direcciones.md) del tomo II, la [comparación](tasas/potencia.md) y la [regularidad](tasas/curvatura.md) del IV, la [localización](cuantitativo/techos.md) del V y la evolución en [cajas](transiciones/adaptativa.md) y [ventanas largas](transiciones/largas.md) del VI. Las construcciones casi seguras se realizan para cada pendiente. Se especifica cuándo se puede usar un mismo acoplamiento en una familia de observaciones.

**Consulta.** Los superíndices remiten a otro tomo y capítulo. La versión en Markdown conserva los enlaces al [mapa de referencias](../../MAPA.md), los [ensayos iniciales](campo/programa.md) y las [revisiones](campo/revision.md).
