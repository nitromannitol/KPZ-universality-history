## Modelo y dependencias

**Convenciones.** Cada fila $i\in\mathbb Z$ tiene su reloj de Poisson independiente de tasa uno que actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Se usa la ley estacionaria ordinaria a sitio fijo, con gradientes $\eta_i=h_{i-1}-h_i$ de media $\rho$. Al aumentar la pendiente en los mismos relojes aumentan los gradientes y los envíos en cada marca. Bajo (CU), o por el [tomo III](forma/aplicacion.md), tomamos $c=v'(\rho)$, $\sigma^3=\chi(\rho)^2v''(\rho)/2$ y $\tau=2\sigma^2/\chi(\rho)$. Todas las constantes son locales uniformes respecto de $\rho$.

**Horizonte.** Para $i=\lfloor cTt+\tau T^{2/3}y\rfloor$ y $\rho_\xi=\rho-2\sigma\xi/(\tau T^{1/3})$ escribimos
$$
         V^T_\xi(y,t)=\frac{h_i^{\rho_\xi}(Tt)-h_0^{\rho_\xi}(0)
                           +\rho i-Ttv(\rho)}{\sigma T^{1/3}}.
$$
Usamos versiones continuas a derecha en $\xi$, que crece al bajar la pendiente física. Para $\xi<\eta$ la diferencia $V^T_\eta-V^T_\xi$ es no decreciente en $y$. Su medida es la masa espacial de discrepancias normalizada. La referencia del [tomo VII](campo/lejos.md) es $V^{(T)}_\xi(y,t)=T^{-1/3}V_{\xi/T^{1/3}}(T^{2/3}y,Tt)$ construida con un paisaje dirigido.

**Insumos.** Se usan el [bloque corto](bloque.md), las [inversiones](paisaje/saltos.md) y el [horizonte](paisaje/horizonte.md) del tomo II, la [comparación de semilla](cuantitativo/semilla.md) del V y las [aproximaciones fuertes](campo/escalas.md) del VII. Las revisiones de las notas están en los [dictámenes](saltos/revision.md) y la estrategia inicial en el [programa](saltos/programa.md).
