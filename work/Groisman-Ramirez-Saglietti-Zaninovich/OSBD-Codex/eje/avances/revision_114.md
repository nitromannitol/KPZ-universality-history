# Segunda corrección física y cambio de centros

**13 de diciembre de 2026. Dictamen favorable sobre [114, §§1–4](114_segundo_termino_de_la_forma_y_centrados.md).** Leí la versión con prefijo SHA-256 6b4723de1a1b8ab8. Verifiqué la implicación desde la **segunda afirmación** de [06, (3)](06_puntaje_y_campo.md) para las visitas completas, y después desde la primera media de [114, (1)]. Tomo los resultados previos de [59], [64], [65], [67], [72] y [75] en sus alcances escritos abajo. La auditoría de la premisa de [06] figura [por separado, §§1–7](auditoria_coeficiente_ahorro.md). No encontré una inferencia inválida. Conviene precisar la cita de densidad del último párrafo como en §5 de este dictamen.

## 1. Caja de calibración

Se toma $m=\lfloor\ell^3\rfloor$, $V=m\ell$, con $\ell$ real suficientemente grande. En [06] esto es $M=m$, $\lambda=\ell$, ventana de grado cuatro o mayor. La letra $m$ auxiliar polilogarítmica de [06] juega otro papel. El $v$ de esa nota es el $v_2$ de [114]. La ley es producto de relojes de Poisson de tasa uno. Para ambas optimizaciones se usa una sola realización de los relojes. Reflejar tiempos y filas y leer la cadena al revés da una biyección que conserva el peso y la propiedad de visitar cada fila. En esta caja determinista las convenciones de incluir o excluir las puntas coinciden casi seguramente. Así se obtiene la ley conjunta del libre y las visitas de [67, §1](67_defecto_medio.md), con el piso de [56, (2)](56_forma_de_visitas.md) aplicado al peso crudo después de maximizar. No se requiere una identidad para perfiles de OSBD en puntas seleccionadas.

Sea $X=L_m-K_m^0$. En el acierto de [06] el costo $D_{\rm total}$ es finito, luego $X=D_{\rm total}$. Allí
$$
 |X-mv_2(\ell)|\le C_{\epsilon,A}\ell^\epsilon
          (1+\sqrt{m/\ell}+m\ell^{-11/6})
      \le C'_{\epsilon,A}m\ell^{-11/6+\epsilon},
$$
pues los dos primeros términos juntos son $O(\ell)$ y el tercero es de orden $\ell^{7/6}$. En toda realización $0\le X\le N$ con $N$ el conteo total de ley $\mathrm{Pois}(m^2\ell)$. En particular $\|N\|_2=O(\ell^7)$ y $m|v_2(\ell)|=O(\ell^2)$. La contribución del fallo a la primera media absoluta es $O_A((\ell^7+\ell^2)\ell^{-A/2})$ por Cauchy–Schwarz. Basta $A=20$. Esto implica (1) con $\mathcal D_m=\mathbb EX$ sin integrar el costo infinito. La estimación [02, (F)] para el plano es prescindible en esta implicación.

## 2. Forma y pendientes de apoyo

La primera cantidad de [67, (1)] se aplica con $d=m$, $\nu=3$, $\lambda=\ell$. Por [72, (1)](72_potencia_casi_media.md) se admiten allí y en [64, (2)](64_curvatura_de_la_forma.md) los exponentes $\gamma=1/2-\eta$ para $0<\eta<1/2$. Con $v=a_0-g$ se obtiene
$$
 \left|\frac{\mathcal D_m}m-v(\ell)\right|
       \le C_\eta\sqrt\ell\,m^{-2/3}\ell^{-\gamma}
       = O_\eta(\ell^{-2+\eta}).
$$
Para $0<\eta<1/6$ lo absorbe el error de (1) por fila. La comparación vale para todo $\ell$ suficientemente grande. Al pasar a $\ell+h$ se recalibra con $\lfloor(\ell+h)^3\rfloor$, sin exigir comparar muestras de tamaños distintos. La constante de [96, (8)–(9)](96_ley_armonica_en_la_terna.md) coincide porque allí $G=1-s_*$. Se verifica $b_P/\kappa^2=1+\sqrt5+s_*-1/6-3/(2\sqrt5)>0$.

Para $h=\ell^{1/12}$ se usa
$$
 a_0(\ell)+\beta h-a_0(\ell+h)
     =\frac{(\sqrt{\ell+h}-\sqrt\ell)^2}{\sqrt\ell}
     \le \frac{h^2}{4\ell^{3/2}} .
$$
Por tanto el residuo en [64, (2)] con $L=\lambda=\ell$, $\mu=\ell+h$, $H=2$ es precisamente $v(\ell+h)-v(\ell)-(\beta-b_\ell)h$. Dividiendo por $h$, su cota es
$$
 C_\eta\ell^\eta(h\ell^{-2}+\ell^{-4}/h).
$$
El cociente incremental de $v_2$ es $O(\ell^{-2})$. El error de las dos expansiones de $v$ contribuye $O_\eta(\ell^{-11/6+\eta}/h)$. Así aparecen dos errores de orden $\ell^{-23/12+\eta}$ y los restantes son menores. Se toma $0<\eta\le\epsilon$ suficientemente pequeño. El cálculo es uniforme en todos los apoyos de $g$, sin presuponer derivabilidad y sin derivar el resto de una expansión. El orden del error impide identificar por esta vía un término de pendiente de orden $\ell^{-2}$.

## 3. Deriva y necesidad del umbral

En [59, (1)–(2), §§2 y 6](59_transferencia_osbd.md) valen $K,\ell\to\infty$, $K\le\ell^\nu$ con grado fijo, $\tau\sim2\ell K^{2/3}$ y $\sigma\sim\sqrt\ell K^{1/3}$. Se conserva el acoplamiento de esa nota, con una elección determinista de apoyo. Escribo $\Delta=t-s$, $X_0=y-x$, $\rho=\sigma/(\sqrt\ell K^{1/3})$. Las dos normalizaciones restan centros a la misma altura cruda, con las mismas filas $\lfloor Ks\rfloor,\ldots,\lfloor Kt\rfloor$ y cualquiera de los dos redondeos de tiempo. En el evento de finitud simultánea,
$$
 B_1^G-B^G
    = K(\kappa/\ell-v)\Delta/\sigma+(b_\ell-\beta)\tau X_0/\sigma.
$$
La fila adicional ya está tratada en [59, (5)]. No se vuelve a redondear $K\Delta$ en los centros. El primer término en el compacto es $b_P\omega\Delta/\rho+O_\epsilon(\omega\ell^{-1/3+\epsilon})$ con $\omega=K^{2/3}/\ell^2$. El otro tiene módulo $\le C_\epsilon\sqrt\omega\,\ell^{-5/12+\epsilon}$. Con $\epsilon<1/3$ y $\rho\to1$ resulta (3), usando $\sqrt\omega/(1+\omega)\le1/2$. Sólo hace falta que la contribución de la pendiente sea $o(1+\omega)$, también cuando $\omega$ es muy pequeño.

El error de [59] es uniforme en probabilidad en cada compacto y en los perfiles entre los dos extremos. Esto permite perfiles elegidos con los relojes y con las puntas. Para hablar de leyes en $C(U)$ se mantiene la convención de interpolaciones de [59, §6]. Para $\omega\to r<\infty$ la deriva converge uniformemente en cada compacto a $b_P r\Delta$. Para $\omega\to\infty$ la norma del paisaje dividida por $\omega$ tiende a cero en probabilidad allí. Como $\min\Delta>0$ en un compacto no vacío de $U$, el ínfimo de los campos sin dividir diverge a $+\infty$ en probabilidad. Si $\omega$ no tiende a cero existe una subsucesión con límite en $(0,\infty]$. En el caso finito positivo una marginal real tendría que ser invariante por una traslación no nula para conservar la ley del paisaje, lo cual es imposible para una probabilidad. Esto prueba la necesidad ya para una punta y un perfil fijo.

Para (4) se parte directamente de [59, (3)]. El centro exacto es $k g(\ell)$, el divisor es $\sqrt t\,k^{-1/6}=\sqrt\ell\,k^{1/3}$ y el desplazamiento al centro de un término es $+b_P\omega+o(\omega)$. No hay pendiente en esa comparación. La variable con centro exacto es tensa asintóticamente, incluida la convención cruda en inviabilidad. Quedan ambos regímenes por traslación o división, según el límite de $\omega=k^{8/3}/t^2=(k/t^{3/4})^{8/3}$. Entre exponentes $0<a<1$ fijos sólo $a=3/4$ deja indeterminado el cociente en esta comparación.

## 4. Dos términos y rango abierto

Se resta el segundo término antes de aproximar el divisor. La identidad es
$$
 \frac{\chi-\chi_2}{\sigma}
 =\frac{K(v_2-v)\Delta+(b_\ell-\beta)\tau X_0}{\sigma}.
$$
En particular no queda un error $\omega(\rho^{-1}-1)$ que podría crecer. El primer término es $O_\epsilon(K^{2/3}\ell^{-7/3+\epsilon})$ y el segundo $O_\epsilon(K^{1/3}\ell^{-17/12+\epsilon})$ en cada compacto. Para $\nu<7/2$ se toma $\epsilon$ menor que ambos márgenes $7/3-2\nu/3$ y $17/12-\nu/3$. En la altura sólo se usa el primero con $K=k$. Para $k=t^{a+o(1)}$ se tiene $k=\ell^{a/(1-a)+o(1)}$ y se puede elegir tal grado fijo si $0<a<7/9$. El extremo $7/9$ queda abierto por esta estimación. Con forma exacta en el término de $\Delta$ sólo se necesita $\nu<17/4$ para reemplazar la pendiente por $\beta$.

## 5. Última cita y distancia de Kolmogorov

[75, (1)](75_tasa_puntual.md) vale para la altura cruda y todo $0<\gamma<1/2$, con selección medible del perfil. La cota de densidad de Tracy–Widom se extrae de [65, (2), (4)–(6), §§3–4](65_tasa_gue.md). La variación total de [65, (1)] por sí sola no la implicaría. En efecto, para cada $s$ la contracción positiva $K_\infty(s)$ satisface $\operatorname{tr}K_\infty(s)\ge c_1s_-$ y $\|K_\infty'(s)\|_1\le C(1+s_-)^2e^{-s_+}$. En [65, (4)] se puede elegir $N$ tan grande como precise el intervalo compacto dado. Se integra el primer renglón de (6) para las compresiones de $K_\infty$ entre $a<b$ y se pasa al límite como en [65, §4], con mayorante previo $e\|K_\infty'\|_1$ y convergencia de las trazas y los determinantes. Así
$$
 |F_2(b)-F_2(a)|\le C\int_a^b(1+s_-)^2e^{-s_+-c_1s_-}\,ds
                \le C'(b-a).
$$
El cambio del umbral en [75, (1)] cuesta entonces a lo sumo $C'k|v_2-v|/(\sqrt\ell\,k^{1/3})$. La cota total con el centro explícito es
$$
 C_{\nu,\gamma}(\ell^{-\gamma}+k^{-2/3})
      + C_\epsilon k^{2/3}\ell^{-7/3+\epsilon}.
$$
Se usa únicamente la regularidad de la distribución límite. Esta comparación es puntual y no atribuye una tasa al error del acoplamiento de campo.
