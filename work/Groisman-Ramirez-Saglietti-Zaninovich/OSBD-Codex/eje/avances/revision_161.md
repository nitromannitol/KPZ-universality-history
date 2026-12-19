# Revisión independiente de [161] · Tres correcciones hasta $39/49$

**Dictamen favorable, tomando [160, (1)] como entrada.** Revisé [161, §§1–3] y las interfaces de los resultados que invoca. La tasa para la pareja es objeto de una revisión aparte. Para esta aplicación basta la media con signo en la raíz de [160, §1]. No encontré una brecha en (1)–(4), ni en el paso al acoplamiento conjunto. El extremo $a=39/49$ sigue sin decidirse por esta estimación.

## 1. Ley de la pareja y signos

En [157, (1)] se puede tomar $\lambda=\ell$, $M'=N_\ell=\lceil\ell^{120}\rceil$, $i'=\lfloor N_\ell/2\rfloor$. Basta fijar $P=121$ para absorber el techo, y márgenes de $M'/4$ a ambos lados para $\ell$ grande. La altura de esta raíz auxiliar es independiente del grado permitido para la observación de OSBD. Su duración es $M'\ell$ en relojes de Poisson independientes de tasa uno. [142, §1] y [144, §1] usan la misma pareja en la raíz libre, sin otras exigencias y con la misma convención de cero conjunto en inviabilidad. En particular
$$
 Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}
     =\delta(i,i+1\mid\varnothing),\qquad
 \mathbb E_{N_\ell}Z_{i'}=\ell^{-2}j(\ell).
$$
Por [114, §1], $v=\ell+2\sqrt\ell-g$ con la forma de [56, §1]. Despejar [157, (1)] resta la interacción en $v$. Escribiendo $D=\sqrt\ell$, $p=(1+D)^{-2}$, queda
$$
 \begin{split}
 v-v_3={}&
  \left(\kappa_Dp-\kappa\ell^{-1}+b_P\ell^{-3/2}
                    -c_{\rm ind}\ell^{-2}\right)
  -\ell^{-2}(j(\ell)-J_*)+O_\epsilon(\ell^{-21/10+\epsilon}).
 \end{split}
$$
El paréntesis es $O(\ell^{-5/2}\log\ell)$ por [143, (1)]. El segundo término es $O_\epsilon(\ell^{-5/2+\epsilon})$ por [160, (1)]. Así se obtiene [161, (1)] pues $g-g_3=-(v-v_3)$. Para argumentos comparables se elige la raíz auxiliar correspondiente a cada argumento y se comparan las potencias en un compacto fijo de razones. Sólo intervienen cotas deterministas uniformes de medias.

Por [147, (1)] y [149, (1)], $J_*=J_*^+-J_*^-\le J_*^+<0.310$, y el encierro final de [149] da $c_{\rm ind}>0.735$. Por tanto $c_{\rm fis}>0.425$. Su contribución a $g_3$ tiene signo negativo. En $h_G-k g_3$ entra con signo positivo. La pendiente se toma por separado de [115, (2)], que abarca cualquier apoyo determinista en $\ell$. Como $p'(\ell)=-\ell^{-1/2}(1+\sqrt\ell)^{-3}$, el desplazamiento $b_\ell-\beta$ tiene término principal $+\kappa\ell^{-2}$. Nada exige derivar el error de [161, (1)].

## 2. La traslación puntual

Para $s_k=\sqrt\ell\,k^{1/3}=\sqrt t\,k^{-1/6}$, si $X=(h_G-k g)/s_k$, la variable de [161, (2)] es $X+d$ con
$$
        d=k(g-g_3)/s_k,\qquad
        |d|\le C_\epsilon k^{2/3}\ell^{-13/5+\epsilon}.
$$
La probabilidad en $z$ es la de $X$ en $z-d$, también si la altura cruda admite $-\infty$. [75, (1)] vale en ese umbral para $1\le k\le\ell^\nu$, todo grado fijo $\nu\ge1$, todo $0<\gamma<1/2$ y perfiles medibles elegidos con los relojes entre semilla y plano. El cambio restante cuesta $\le C|d|$ en la distribución límite. En [63, (1)] se eligen $m=\infty$ y los dos perfiles deterministas iguales a cero en el origen y $-\infty$ fuera. Se cumplen las condiciones de semicontinuidad, longitud y centros, y se evalúa $\mathcal S(0,0)$ de ley GUE de Tracy–Widom en la normalización de [59, §6]. Esto prueba la cota incluso para grados en que su último sumando puede ser grande.

## 3. Cajas físicas, campo e interpolaciones

La caja de [59, (1)] usa $i=\lfloor Ks\rfloor,\ldots,j=\lfloor Kt\rfloor$ y el intervalo $[Ts+\tau x,Tt+\tau y)$. Su centro usa $N=K(t-s)$, aun con los dos redondeos de [59, §2]. En particular, si $M=j-i+1$ y $V=N\ell+\tau(y-x)$, la corrección al pasar de $\chi$ a $M g+b_\ell(V-M\ell)$ es $(M-N)(g-\ell b_\ell)=O(\sqrt\ell)$ por [59, (5)]. Cambiar solamente $N$ por $M$ delante de $g$ podría costar orden $\ell$. En [161] se conservan las coordenadas nominales en ambos sumandos.

Al pasar al nuevo centro se suma al campo de [59, (1)] la función
$$
  \frac{\chi-\chi_3}{\sigma}=
  \frac{K(g-g_3)(t-s)+(b_\ell-\beta)\tau(y-x)}{\sigma}.
$$
La razón $\tau/\sigma\sim2\sqrt\ell\,K^{1/3}$ da un término de pendiente $(2\kappa+o(1))K^{1/3}\ell^{-3/2}(y-x)$, con este orden de las puntas. Como $|t-s|,|y-x|\le2R$ en $\mathcal D_R$, resulta (4). Si $\nu<39/10$ y $0<\epsilon<13/5-2\nu/3$, podemos tomar
$$
 c=\min\left\{\frac{13/5-\epsilon}{\nu}-\frac23,\,
                   \frac{3}{2\nu}-\frac13\right\}>0 .
$$
Entonces (4) es $O(RK^{-c})$ por $\ell\ge K^{1/\nu}$, incluso con crecimiento lento de $K$. La restricción de pendiente aislada sería $\nu<9/2$. Para $R$ fijo basta [59, (2)].

El cambio es determinista e independiente del perfil. La monotonía reduce el supremo a los dos perfiles extremos, con error infinito en inviabilidad y la interpretación medible de [58, §5] y [59, §6]. En un compacto ampliado se tiene finitud simultánea con probabilidad tendiente a uno. Allí la interpolación se controla por el máximo error de los vértices y el módulo de continuidad del paisaje a escala de la malla. Esto permite la selección medible vértice a vértice. Los ceros de reemplazo fuera del evento común no intervienen en el argumento de monotonía. El agotamiento por compactos da la convergencia en ley de las interpolaciones.

## 4. Los cuatro campos y el exponente anunciado

[116, (3)] se aplica porque $\nu<6$. Se conserva el mismo acoplamiento de los relojes con el paisaje. Se cambia sólo el centro de OSBD. En las filas $(i,j]$, las visitas de [58, (1)] y el libre de [106, §1] mantienen sus propios tiempos, centros y unidades exactas. En las columnas $i,\ldots,j$ el libre físico conserva el centro $N(\ell+2\sqrt\ell)+\beta\tau(y-x)$. Para la tasa son esenciales las hipótesis de [87, §1], en particular
$$
   |\tau/w_K-1|+|\sigma/s_K-1|\le B_0\ell^{-1/2},
   \qquad w_K=2\ell K^{2/3},\quad s_K=\sqrt\ell\,K^{1/3}.
$$
Los desplazamientos de cada punta física de hasta $B_0\log(2+\ell)$ y las convenciones de inclusión mantienen el centro nominal. El evento ya es simultáneo en las elecciones. Se puede aumentar $B_0$ a uno para los redondeos.

Si $R_*=K^\eta$ es el radio de [116, (3)], fijemos $\epsilon$ como arriba según $\nu$ y $0<\rho<\min(\eta,c/5)$. Para $R=K^\rho$, el dominio se reduce, y en el mismo acierto el error máximo de los cuatro campos tras la sustitución es
$$
        \le R_*^{-4}+C_\epsilon RK^{-c}=o(R^{-4}).
$$
El fallo original cuesta a lo sumo $C_{\nu,B_0}R_*^{-100}\le C_{\nu,B_0}R^{-100}$. Para equivalentes arbitrarios, en las dos observaciones físicas se evalúa la versión de unidades exactas en $(\tau x/w_K,s,\tau y/w_K,t)$ y se multiplica por $s_K/\sigma$. La identidad incluye el centro afín. La continuidad del mismo paisaje sobre compactos ampliados da la conclusión cualitativa de [116, §2]. La comparación entre campos centrados en esos relojes pasa también al acoplamiento de [59] por conservar la ley de los relojes.

Por último, para $0<a<1$ fijo, $k=t^{a+o(1)}$ implica $k=\ell^{a/(1-a)+o(1)}$, y análogamente para $K,T$. Hay un grado fijo admisible estrictamente mayor que $a/(1-a)$ si $a<39/49$. En el extremo la pérdida $\ell^\epsilon$ en (1) impide deducir la convergencia por este argumento.

**Precisión editorial opcional.** En la primera línea de [161] conviene decir «con la forma y la pendiente de apoyo físicas» al aludir al alcance de [59] para todo $0<a<1$. Si se conserva la pendiente libre $\beta$ junto a $g$ exacta, [116, (5)] muestra el desplazamiento espacial ya en $K\asymp\ell^{9/2}$. Esta distinción está respetada en las fórmulas de [161].
