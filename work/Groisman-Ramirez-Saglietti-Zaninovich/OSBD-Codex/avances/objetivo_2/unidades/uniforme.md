# Transición uniforme desde la primera masa hasta la escala crítica

## 1. Perfiles y átomo

Usamos las hipótesis de [relativa](relativa.md). Sea $A>0$ fijo y pongamos
$$
     N=2\chi(\rho)/\delta^2,\qquad l=\sqrt{n/N}
         =\frac{\delta n}{2s_n},\qquad
     Y^\pm(u)=X^\pm_0(u)+l u,\qquad 0\le u\le1 .
$$
Esto centra los dos perfiles por la pendiente media del par. Las unidades $\chi,\tau,\sigma$ y la dirección $c$ siguen evaluadas en la menor $\rho$. Para $0<l\le A$ usamos la definición integral de $c_l$ de [reflejado](reflejado.md),
$$
  c_l(f)=\mathbb E\!\int_0^{M_l(1)} e^{-2l q}
              f(B-W-l\,\mathrm{id},B-W-l\,\mathrm{id}+2(M_l-q)^+)\,dq .
$$
Para cualquier $A$ fijo y algún $e>0$, uniformemente en ese rango y en los tests de (Relativa),
$$
 \left| \frac{\mathbb E[f(Y^+,Y^-)\mathbf1_{\{Z_0>0\}}]}{2l}
                       -c_l(f)\right|\le C_A\Lambda_n^{-e}.
 \tag{PerfilRelativo}
$$
Las constantes se toman locales uniformes en la pendiente. En particular con $S_0(x)=2(1+x)\Phi(-\sqrt x)-2\sqrt x\,\phi(\sqrt x)$ de (Cola) en [horizonte §4](../paisaje/horizonte.md),
$$
          \big|p_n-(1-S_0(n/N))\big|
                           \le C_A\sqrt{n/N}\,\Lambda_n^{-e}.
 \tag{AtomoRelativo}
$$
En efecto $2l\,c_l(1)=1-S_0(l^2)$ por escala browniana. Este valor es comparable a $l$ para $0<l\le A$. Se puede por tanto normalizar (PerfilRelativo) como una ley de probabilidad condicional.

## 2. Solapar dos regímenes

Para $l\le\Lambda_n^{-d}$ con $d>0$ fijo, (Relativa) da (PerfilRelativo) para $n$ suficientemente grande. El cambio de centrado en los tests altera el cociente por $O(l)$ gracias a (Corto), y $c_l(f)-c_0(f)=O(l)$ por (CoeficienteVisible).


Para $l\ge\Lambda_n^{-d}$ volvemos al acoplamiento (ListaFuerte) a duración $(n/\tau)^{3/2}$ como en [comparadores §2](comparadores.md). Usamos esta vez los índices $-l,0$. Al sumar la función $l\,\mathrm{id}$ a los dos miembros del par límite se obtiene la misma ley que para $-l/2,l/2$, por la fórmula de BSS. Con el mismo error de malla y la misma prueba del indicador para $t=0$ en aquella nota,
$$
       \left|\mathbb E[f(Y^+,Y^-)\mathbf1_{\{Z_0>0\}}]-2l\,c_l(f)\right|
                \le C_A \Lambda_n^{-d_0}
$$
para algún $d_0>0$. En efecto las derivas están acotadas y el costo de una masa en $(0,h]$ en las unidades de $s_n$ es $\le C_A h^b$ en OSBD por (PequenaPotencia) y $\le A h$ en la referencia por el exponencial independiente. La potencia $d_0$ es independiente de $d$. Se elige $0<d<d_0/2$ y se divide por $2l$. Los tamaños restantes se cubren por (Corto) aumentando las constantes.

## 3. Qué ley se identifica

Cuando $n\to\infty$ y $l\downarrow0$ la ley condicional de los dos perfiles se aproxima a $c_0/c_0(1)$, con error $\le C_A(l+\Lambda_n^{-e})$ para $l\le A$. Para la masa $Z_0$ la probabilidad límite en este régimen tiene densidad
$$
                       \sqrt{\pi/2}\,\Phi(-u/2),\qquad u>0 .
$$
En efecto para $c_0$ se integra $u=2(M_0(1)-q)$ en $0<q<M_0(1)$ y $\mathbb P(M_0(1)>u/2)=2\Phi(-u/2)$. El coeficiente para la normalización de probabilidad es $1/c_0(1)=\sqrt{\pi/2}$. Se recupera así la marca de [visibles §5](../saltos/visibles.md) observando un intervalo prefijado, aunque su longitud reescalada sea arbitrariamente pequeña.

