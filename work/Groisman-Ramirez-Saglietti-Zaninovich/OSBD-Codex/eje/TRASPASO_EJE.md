# OSBD cerca del eje · Estado matemático para retomar

**Corte de la investigación** · 12 de diciembre de 2026. Preparación del traspaso el 13 de diciembre.

El punto de partida es [E15, §§15 y 16](notas/OSBD_hacia_15_19.md). La nota propone la extensión bilateral hasta $13/17$ bajo resultados previos. Este traspaso organiza los argumentos y las tareas de revisión. La cadena completa de lemas sigue sujeta a auditoría. La pregunta sobre integrabilidad y la presión dinámica a densidad fija pertenece al otro chat.

## 1. Tres alcances distintos

| Objeto | Alcance consignado en las notas | Qué queda pendiente |
|---|---|---|
| Altura física y campo reiniciado | TW GUE y convergencia uniforme sobre compactos para $0<a<13/17$ por [34] y [E15] §§10–15 | Auditar (A+) y la transferencia. La primera parte de [E15] sólo llegaba a $51/67$. |
| Altura física por abajo | (UnTW) y (UnDL) hasta $a<27/35$ | En la banda adicional puede haber ahorro colectivo. Falta la cota superior para la altura. |
| Suma de costos individuales | (Ind) y (B) para $3/4\le a<15/19$ | Una trayectoria diferente puede realizar cada óptimo. Falta controlar la interacción al imponer visitas simultáneas. |

Todas las fronteras superiores de la tabla son estrictas. Un resultado para cada exponente fijo no implica uniformidad cuando $a=a(t)\uparrow1$, ni cubre automáticamente todo $k=o(t)$.

## 2. Modelo y acoplamiento

En las filas $r=1,\ldots,k$ hay relojes de Poisson independientes de tasa uno. A una marca de la fila $r$ se actualiza

$$
h_G(s,r)=1+\max\{h_G(s-,r-1),h_G(s-,r)\},\qquad h_G(s,0)=-\infty.
$$

La semilla satisface $S(1)=0$ y $S(r)=-\infty$ para $r\ge2$. El perfil plano es $F\equiv0$. Se trabaja simultáneamente con $S\le G\le F$. Para la comparación y la reflexión de relojes, usar [M] §§2–3 y su Teorema 3.3.

En los mismos relojes reflejados, $L=L(t,k)$ es el máximo número de marcas de una cadena con tiempos crecientes y filas no decrecientes. Usar la geodésica canónica inferior con la convención de último cruce de [M]. Escribir $h_G=h_G(t,k)$ y

$$
 E_k=L-h_F,\qquad S_k=\sum_{r=1}^k c_r,\qquad J_k=E_k-S_k.
$$

- $c_r$ es la pérdida respecto de $L$ al exigir que la cadena recoja una marca de la fila $r$. Se fija $c_r=0$ en filas vacías. Omitir una fila en la canónica es compatible con que otra óptima la visite.
- $D_J$ es la pérdida de la mejor cadena que visita simultáneamente cada fila de $J$. Vale $+\infty$ si no existe. $D_{\rm tot}$ impone todas las filas. Para reemplazarlo por el defecto físico $E_k$ hay que justificar las condiciones de borde.
- $J_k>0$ significa que las visitas cuestan más juntas. $J_k<0$ significa ahorro. Como $h_F=L-E_k$, controlar $(J_k)_+$ da una **cota inferior** para la altura. La semilla $S$ y la suma $S_k$ son objetos diferentes.

## 3. Escalas y centrado

Para $k=t^{a+o(1)}$ con $0<a<1$ fijo, ponemos

$$
\ell=t/k,\quad \nu=\frac{a}{1-a},\quad k=\ell^{\nu+o(1)},\quad
D=\sqrt\ell,\quad Q=k/\ell,\quad R=Q/D=\frac{k^{5/2}}{t^{3/2}},
$$

$$
g=t+2\sqrt{tk},\qquad \sigma=Dk^{1/3}=\sqrt t\,k^{-1/6},\qquad
\mathfrak c(t,k)=g-\kappa Q+b_P R .
$$

Con la corrección de [RP] y [D] §6 (PL),

$$
s_*=\frac{9\sqrt3}{4\pi}-\frac23,\qquad
\kappa=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1},
\qquad b_P=2\kappa-\kappa^2\left(s_*+\frac16+\frac3{2\sqrt5}\right).
$$

Se tiene $\kappa\simeq0.4562340729$, $b_P\simeq0.6187045487$ y

$$
\theta(\ell)=\frac{\kappa_D}{(1+D)^2}
=\frac{\kappa}{\ell}-\frac{b_P}{\ell^{3/2}}+O(\ell^{-2}).
$$

En particular, $k\theta(\ell)=\kappa Q-b_PR+O(Q/\ell)$. En $k\sim\lambda t^{3/4}$, usar el centro anterior $g-\kappa Q$ añade $+b_P\lambda^{8/3}$ a la ley puntual porque $R/\sigma=(k/t^{3/4})^{8/3}$. Conservar el signo positivo del segundo término de la altura.

## 4. Estimaciones que hay que tener abiertas

Para $\nu\ge3$ fijo, la extensión de [E15] §§11–15 propone

$$
\mathbb E|E_k-\kappa Q+b_PR|\le C_\epsilon Q\ell^{-2/3+\epsilon}.
\tag{A+}
$$

Se usa (Glob+) sobre $(k\theta(\ell)-E_k)_+$, la media de $S_k$ y la cota del signo opuesto de §12

$$
\mathbb E(E_k-S_k)_+\le C_\epsilon\big(\ell^{1+\epsilon}+Q\ell^{-3/4+\epsilon}\big).
\tag{UnP}
$$

En [E15] §5 se propone para $3\le\nu<15/4$, con $\epsilon$ suficientemente pequeño según $\nu$,

$$
\mathbb E|S_k-k\theta(\ell)|
\le C_\epsilon\ell^\epsilon
\left(\ell+\sqrt Q+\frac{k^{2/3}}{\ell}+\frac Q\ell\right)
=o(\sigma).
\tag{Ind}
$$

Así, bajo esos insumos,

$$
\frac{E_k-\kappa Q+b_PR}{\sigma}=\frac{J_k}{\sigma}+o_{L^1}(1).
$$

Para la comparación con los mismos relojes en este rango basta y es necesario que $J_k/\sigma\to0$ en probabilidad. Una ley marginal podría establecerse por otra vía. En el tramo con (UnP) ya disponible, ver la reducción por medias de [PRIMER_PROBLEMA_EJE.md](PRIMER_PROBLEMA_EJE.md).

**Lectura de las potencias.** Si el error es $Q\ell^{-\xi+\epsilon}$, en unidades de $\sigma$ queda $\ell^{2\nu/3-3/2-\xi+\epsilon+o(1)}$. Para esta contribución se necesita

$$
\nu<\frac94+\frac32\xi,\qquad a<\frac{9+6\xi}{13+6\xi}.
$$

| $\xi$ | Techo de $\nu$ | Techo de $a$ | Interpretación |
|---|---|---|---|
| $5/8$ | $51/16$ | $51/67$ | Primera parte de [E15] |
| $2/3$ | $13/4$ | $13/17$ | Extensión propuesta |
| $67/100$ | $651/200$ | $651/851$ | Ensayo de mejora, sin prueba probabilística completa |
| $3/4$ | $27/8$ | $27/35$ | Disponible en un signo según (UnP) |
| $1$ | $15/4$ | $15/19$ | Objetivo sugerido por (Meta) |

## 5. Qué exige la convergencia al directed landscape

En [K] y [E15] §10.3, $T\to\infty$, $K=T^{a+o(1)}$, $\ell=T/K$, $Q=K/\ell$, $R=Q/\sqrt\ell$. Para $z=(x,s;y,t)$ con $s<t$, usar

$$
\begin{aligned}
\beta&=1+\ell^{-1/2},&\tau&=2TK^{-1/3}\beta^{1/3},&
\sigma_n&=\sqrt T K^{-1/6}\beta^{2/3},\\
\Psi_n(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor).
\end{aligned}
$$

$$
\chi_n^{(P)}(z)=(T+2\sqrt{TK}-\kappa Q+b_PR)(t-s)+\beta\tau(y-x).
$$

Sea $Z_n^G=(B_n^{G,\mathrm{raw}}-\chi_n^{(P)})/\sigma_n$ la altura reiniciada entre extremos transformados, centrada y escalada. Para cada compacto $\mathcal C\subset\{s<t\}$ se busca en el acoplamiento de [K]

$$
\sup_{S\le G\le F}\sup_{z\in\mathcal C}|Z_n^G(z)-\mathcal L(z)|
\xrightarrow{\mathbb P}0.
$$

En el entorno original se obtiene convergencia en ley. (UnDL) controla únicamente $(\mathcal L-Z_n^G)_+$. Verificar para cada extensión lo siguiente.

1. Control para las sucesiones de rectángulos que aparecen en las mallas. Comprobar el desarrollo de Taylor del centro y la convención filas frente a avances.
2. Comparación simultánea sobre mallas finitas. En el rango de (UnDL), si se identifican las leyes marginales de la semilla con las del libre, todo límite conjunto está ordenado y tiene marginales iguales. Hay igualdad casi segura en cada coordenada. Justificar la tensión y aplicar la unión finita.
3. Colas inferiores para conectores por [D, (Am)], incluidos tamaños pequeños, y redondeos interior y exterior por [K] §§3–6. Usar la comparación de semilla y plano de [M]. Pasar primero al límite de escala y luego refinar la malla. Revisar [E15] §15.

## 6. Hacia todo exponente fijo menor que uno

En la convención $\gamma(\ell)=\lim_{n\to\infty}n^{-1}\mathbb E h_F(n\ell,n+1)$, [E15] §15 propone mejorar (Forma) a

$$
\gamma(\ell)=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
+O_\epsilon(\ell^{-5/3+\epsilon}).
$$

Identificar el segundo coeficiente en escala $R$ no resuelve las fluctuaciones en escala $\sigma$ para $a>3/4$. Conviene distinguir tres preguntas.

- **Centrado de la altura.** $Q/\ell$ alcanza la escala $\sigma$ en el balance $a=15/19$. Determinar si hay una contribución física a ese orden o incluso un término intermedio. El tercer coeficiente del cálculo de Palm local de [D] no identifica por sí solo el de OSBD. Investigar el centro con la forma exacta si se controla su error a tamaño finito.
- **Centrado del campo.** El término $-\kappa n^2/v$ tiene derivada temporal $+\kappa n^2/v^2$. Para variaciones de tamaño $\tau$ su aporte en unidades de $\sigma_n$ es de orden $K^{1/3}/\ell^{3/2}$. El balance es $a=9/11$. Recalcular la pendiente y el resto de Taylor, además de la altura. Una cota puntual del resto de la forma no permite derivarlo.
- **Acoplamiento.** La cota $\sqrt Q/\sigma=k^{1/6}/\ell$ pierde pequeñez en el balance $a=6/7$. Esto indica dónde revisar la estrategia. No prueba una transición de ley ni una imposibilidad de otro acoplamiento.

Para cada una de estas potencias, el caso de igualdad requiere tratar los factores subpolinomiales. Una prueba para todos los $a<1$ fijos requiere poder ganar precisión para todo $\nu<\infty$ o cambiar de método. El régimen $k=\Theta(t)$ supone otra pregunta.
