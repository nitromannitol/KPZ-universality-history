# El término constante de la raíz y la transición de momentos

## 1. Una función con los dos extremos sustraídos

Usamos [intensidad](intensidad.md), para espacio o tiempo en sus unidades físicas. Suprimimos el índice $\iota$ en $\lambda(J),F_J,P^\circ_J$. Tenemos $I=(\rho,\rho+\delta]$,
$$
       K=\sqrt{2\chi/d_0},\qquad B=\sqrt{d_0/(\pi\chi)}
                         =\sqrt{2/\pi}/K,\qquad H=K^2/\delta^2 ,
$$
con $d_0=1,c$ respectivamente. Escribimos $F_\delta=F_I$ y $F_0=F_\rho$ en esta nota. Ponemos
$$
 \begin{aligned}
    f_\delta(s)&=\delta^{-1}(1-S_0(s/H)),\qquad f_0(s)=2B\sqrt s,\\
    R_\delta(s)&=F_\delta(s)-f_\delta(s)+2B\sqrt s\,\mathbf1_{\{s<1\}},
                                                   \qquad \delta\ge0 .
 \end{aligned}
$$
La función $S_0$ es la cola de $UZ^2$ de [espera](../saltos/espera.md), con $U$ uniforme y $Z$ normal estándar independientes. En particular $R_0(s)=F_0(s)$ para $s<1$. Tenemos con $\gamma>0$ suficientemente pequeño
$$
 \begin{aligned}
       |R_\delta(s)|&\le C
         \begin{cases}s,&0<s\le1,\\
           \sqrt s\,\Lambda_s^{-e},&s\ge1,\end{cases}\\
       |R_\delta(s)-R_0(s)|&\le C
         \begin{cases}s\delta^\gamma,&0<s\le1,\\
              \sqrt s\min(1,(\delta\sqrt s)^\gamma),&s\ge1.\end{cases}
 \end{aligned}
 \tag{DosRestos}
$$
En efecto se usan (PrimitivaRelativa), (PresenciaTV), (BrechaInfinita) y $|f_\delta(s)-2B\sqrt s|\le C\min(\sqrt s,\delta s)$ por (Cola) y Taylor en $\sqrt{s/H}$. A $s=1$ se admiten ambos mayorantes. Para cada $\delta>0$ fijo, $|R_\delta|$ está acotado por una exponencial decreciente en el infinito por las colas de las esperas ordinarias de [horizonte](../paisaje/horizonte.md) y [transporte](../paisaje/transporte.md).

## 2. Fórmula exacta

Para $0<\Re z<1$, $h=z-1/2$ y $\delta>0$,
$$
 \begin{aligned}
      \lambda(I)\mathbb E_I^\circ G^z
       &= z(1-z)\int_0^\infty R_\delta(s)s^{z-2}\,ds
                     +\frac{B}{2}\big[(2H)^h\Gamma(h)-4z(1-z)/h\big].
 \end{aligned}
 \tag{Mellin}
$$
La singularidad en $h=0$ es removible. Se toma la potencia compleja sobre el logaritmo real de un número positivo, con $\Gamma$ la función gamma de Euler.

Primero, para $0<\Re z<1$ y $g>0$,
$$
                   g^z=z(1-z)\int_0^\infty\min(s,g)s^{z-2}ds
$$
por integración en los dos intervalos. Al integrar contra la ley multiplicada por la intensidad, se obtiene el mismo término con $F_\delta$ bajo la integral. La convergencia absoluta se comprueba con el exponente real, pues $F_\delta\le C s$ en cero y $F_\delta\le1/\delta$ en infinito. Cuando $\Re z>1/2$, se puede integrar por separado $f_\delta$ y el término de sustracción en cero. Para el primero usamos
$$
          f_\delta(s)=\frac1\delta\mathbb E\min(1,s/(H Z^2)).
$$
Se obtiene $\delta^{-1}H^{z-1}\mathbb E|Z|^{2z-2}=(B/2)(2H)^h\Gamma(h)$. El segundo da $-2B z(1-z)/h$. Por (DosRestos) y la cota exponencial a $\delta$ fijo la integral restante es holomorfa en toda la franja. La continuación analítica da (Mellin).

## 3. Expansión a orden medio

Hay $e'>0$ localmente uniforme tal que
$$
 \begin{aligned}
       \lambda(I)\mathbb E_I^\circ\sqrt G
            &=B\log(1/\delta)+C_\rho+O(\Lambda_H^{-e'}),\\
       C_\rho&=\frac B2\big(\log(2K^2)-\gamma_{\rm E}\big)
                       +\frac14\int_0^\infty R_0(s)s^{-3/2}\,ds .
 \end{aligned}
 \tag{ConstanteCritica}
$$
Aquí $\gamma_{\rm E}$ es la constante de Euler. La integral converge absolutamente por (DosRestos). Para la media sin la intensidad se divide la expansión por $\lambda(\rho)$ con el mismo tipo de resto, por (PalmLocal). La función $C_\rho$ es continua, localmente uniforme en el sentido del módulo de continuidad en cada compacto interior, por (PresenciaTV), la continuidad de $\chi,c$ y convergencia dominada en la integral.

En efecto $\Gamma(h)=1/h-\gamma_{\rm E}+O(h)$ y $4z(1-z)=1-4h^2$, lo cual da los términos explícitos en (Mellin). La integral con $R_\delta-R_0$ hasta $s=1$ cuesta $O(\delta^\gamma)$. Entre $1$ y $\sqrt H$ cuesta $O(H^{-\gamma/4})$ por el segundo mayorante de (DosRestos). Desde $\sqrt H$ en adelante se integra $C\Lambda_s^{-e}ds/s$ con resultado $O(\Lambda_H^{-e'})$ para $e'>0$ suficientemente pequeño. Se usó el cambio de variable $\log s$ y la cola de una exponencial de potencia $1/40$.

En particular se distinguieron el término del régimen de longitudes grandes, el logaritmo y la contribución de todas las escalas de la medida de salto a pendiente puntual. El valor de esta última se expresa por una integral de la probabilidad de presencia infinitesimal. No usamos renovación ni una fórmula explícita para la ley de los gradientes ordinarios.

## 4. Momentos a ambos lados de la transición

Para $z$ real fijo con $0<z<1/2$ se tiene
$$
       \lambda(I)\mathbb E_I^\circ G^z
                 =\lambda(\rho)\mathbb E_\rho^\circ G^z+O_z(\delta^{b_z})
$$
para cualquier $0<b_z<\min(\gamma,1-2z)$. Basta aplicar el comienzo de §2 a la diferencia de las dos primitivas en (PresenciaTV) e integrar la cota con exponente $b_z$ en lugar de $\gamma$. Para $1/2-\gamma/2<z<1/2$ el primer término de corrección se identifica,
$$
       \lambda(I)\mathbb E_I^\circ G^z
              =\lambda(\rho)\mathbb E_\rho^\circ G^z
               +\frac B2(2H)^h\Gamma(h)+O_z(H^h\Lambda_H^{-e_z}),
                 \qquad e_z>0 .
 \tag{Subcritico}
$$
La función gamma es negativa en ese rango. En efecto para $h<0$ el momento puntual es
$$
           z(1-z)\left[\int_0^\infty R_0(s)s^{z-2}ds-2B/h\right].
$$
Sustrayendo en (Mellin), estimamos la integral de la diferencia. Sea $0<\theta<1$ tal que $\gamma\theta/2+h>0$. Sobre $s\ge1$ interpolamos las cotas de (DosRestos), con potencia $\theta$ en la cota de diferencia y $1-\theta$ en la cota de suma. El tramo desde $1$ hasta $\sqrt H$ queda de orden $O_z(H^h H^{-(\gamma\theta/2+h)/2})$. Desde $\sqrt H$ hasta $H$ se obtiene $O_z(H^h\Lambda_H^{-e_z})$ por el factor $\Lambda_s^{-e(1-\theta)}$. Desde $H$ basta el mayorante de la suma, usando $h<0$. El intervalo inicial $s\le1$ cuesta $O(\delta^\gamma)$. Esto prueba (Subcritico). Para $z>1/2$ se aplica directamente (MomentoConTasa) de [espera](../saltos/espera.md).

## 5. Acercarse al exponente crítico al variar la separación

Pongamos $L=\log H$ y $z=1/2+w/L$, con $w$ complejo en un compacto fijo. Localmente uniforme en ese compacto y en la pendiente se tiene
$$
 \begin{aligned}
    \lambda(I)\mathbb E_I^\circ G^z
       &= \frac B2 L \frac{e^w-1}{w}
           +\frac B2 e^w(\log 2-\gamma_{\rm E})\\
       &\hspace{1cm}+\frac14\int_0^\infty R_0(s)s^{-3/2}\,ds
                                          +O(L^{-1}),
 \end{aligned}
 \tag{VentanaMellin}
$$
con el valor uno para el cociente en cero. En el término explícito de (Mellin) basta Taylor con resto uniforme. En la integral hasta $s=H^2$ el factor $s^{w/L}$ está acotado en $1\le s\le H^2$ y sustituirlo por uno cuesta $O(L^{-1})$ por el primer momento logarítmico del mayorante de (DosRestos). Hasta uno se usa $|s^{w/L}-1|\le C L^{-1}|\log s|s^{-1/4}$ para $L$ grande. Desde $H^2$ la cota $|R_\delta(s)|\le C\delta^{-1}e^{-c_1s/H}$ se sigue de las colas exponenciales uniformes de la espera y de $S_0$ en el argumento $s/H$. Su integral ponderada es despreciable. Para $R_0$ en la fórmula final basta la cota integrable desde $H^2$ de §3. El cambio de $R_\delta$ por $R_0$ en el intervalo restante se hace como allí. Esto demuestra (VentanaMellin). Valen las mismas cotas para cada orden fijo de derivación en $w$, aplicando Cauchy en un compacto ampliado.

En particular bajo Palm por sitio o evento con sesgo adicional proporcional a $\sqrt G$, la variable $\log G/\log H$ converge en ley y en todos los momentos a la uniforme en $[0,1]$. En efecto el cociente de transformadas a $w$ y a cero converge a $(e^w-1)/w$ y usamos la convergencia de las funciones características y la de las derivadas. Este resultado es para un solo retorno sesgado. La afirmación de [raíz §1](../unidades/critico.md) es para todas las brechas de una ventana grande con su propia normalización aleatoria.
