# Momentos de la corriente a partir de los contactos en tiempo

**Sin (CU), localmente uniforme para $r<r_*$.** Ponemos $j=v(r)$ y
$$
     Y=h_0(t)-h_0(0)-jt=J_0(t)-jt,\qquad L_t=\log(2+t)
$$
en el equilibrio ordinario $\mu_r$ de la recta. Probamos para todo $q\ge1$ fijo
$$
                  \boxed{\quad \|Y\|_q\le C_q\sqrt{1+t}\,L_t^{3/2}.\quad}
 \tag{TiempoLibre}
$$
La cota inferior de orden $\sqrt t$ para toda norma de orden al menos uno se obtuvo en [RuidoTemporal](limite_colas.md). Aquí adaptamos el intercambio de marcas de [contactos §3](../contactos.md) y el conteo de [Objetivo 1 §§79.2–79.4](../../prueba_objetivo.md). Usamos el conteo con un peso arbitrario de la **misma** diferencia terminal en el ambiente transformado. Para evitar un costo de momentos de la suma de respuestas remotas usamos [FilaLejana](acoplar.md).

## 1. El cálculo a horizonte polinómico

Fijado $p\ge2$ par, sea $\phi(y)=y^{p-1}$. Buscamos una cota de
$$
            \mathbb E[(f_0(t)-j)\phi(Y)],\qquad f_i=1+\eta_i^+ .
$$
Todos los momentos necesarios son finitos a tiempo fijo por [GradExp](encaje.md). Más precisamente,
$$
               \|Y\|_a\le C_a(1+t),\quad a\ge1 .
 \tag{TemporalCrudo}
$$
En una unidad se usa Hölder entre el conteo de la fila y la suma de potencias de las amplitudes, y Mecke para las marcas de esa suma. Por ejemplo, para la potencia $a$ basta la esperanza de la suma de $f^{2a}$ y un momento del conteo de orden $2a$. Se suman luego los intervalos unitarios en norma.

Tomemos $t>0$, $D=\lceil(2+t)^{1000(p+1)}\rceil$, $T=D^{100}$. Sean
$$
          F=h_0(t),\qquad G=h_0(0),\qquad R=h_D(t),\qquad h=(F,G,R).
$$
La altura se ancla antes de $-T-1$, con ley de gradientes estacionaria en el ancla y relojes futuros independientes. Para $-T\le u\le t$ se inserta una marca en la fila $i$ a tiempo $u$, escribiendo $A=h^i-h$ para sus efectos e imponiendo $A_G=0$ si $u>0$. Para $a=F,R$ ponemos
$$
 \begin{aligned}
 \mathcal P_a(h,A)
  &=\int_0^{A_a}\phi(F-G-jt+(A_F-w)^+-(A_G-w)^+)\,dw,\\
 K_a(u)&=\mathbb E\sum_i\mathcal P_a(h,h^i-h).
 \end{aligned}
$$
Las respuestas son no negativas y a lo sumo $f_i(u-)$ por contracción del máximo. En el tiempo terminal y al cruzar el tiempo cero,
$$
 \begin{aligned}
 K_F(t)&=\mathbb E\int_0^{f_0(t)}\phi(Y+w)\,dw,\qquad
 K_R(t)=\mathbb E[f_D(t)\phi(Y)],\\
 |K_a(0+)-K_a(0-)|&\le C_p\mathbb E[f_0(0)^2(|Y|+2f_0(0))^{p-2}] .
 \end{aligned}
$$
Al cruzar sólo cambia la respuesta hacia $G$, para $i=0$. Las afirmaciones en los extremos siguen por ausencia de marcas reales en tiempos dados y dominación por las sumas en los conos con uno o dos avances adicionales. Para precisar esta justificación, en cualquier unidad el supremo de la actividad de una fila se acota por $1+(h_{i-1}(s+1)-h_i(s))^+$ donde $s$ es el inicio. Tiene todos los momentos uniformes por (TemporalCrudo). Para los conos se suman las probabilidades de cadenas de avances prescritos en la duración total, omitiendo a lo sumo dos avances, y se aplica Hölder. Sirve también para la variación a horizonte fijo en §2.

Por (FilaLejana), (GradExp), (TemporalCrudo) y Hölder,
$$
     |K_R(t)-j\mathbb E\phi(Y)|
     \le C_p(1+t)^{p-1} D^{-1/120}\le C_p .
$$
Aquí se usan las cuartas normas de la diferencia de actividades y de $\phi(Y)$ y la raíz de la probabilidad de desacuerdo. Reemplazar $K_F(t)$ por $\mathbb E[f_0(t)\phi(Y)]$ cuesta a lo sumo la misma expresión que para el cruce temporal con $f_0(t)$ en lugar de $f_0(0)$. En ambas, truncando $f$ a $b=\lceil C_p'\log(2+T)\rceil$ con constante suficientemente grande, se paga en total
$$
              C_p\big(1+b^2(\mathbb E|Y|^{p-2}+b^{p-2})\big).
 \tag{BordesTiempo}
$$
En todo el cálculo $x^0=1$ también para $x=0$.

En el tiempo $-T$ la **diferencia** de los potenciales satisface
$$
                         |K_F(-T)-K_R(-T)|\le C_p .
 \tag{ComienzoTiempo}
$$
En efecto en cada $i$ sólo hay que integrar entre los dos extremos $A_F,A_R$. Por (ExtincionLibre) y la variación espacial de la respuesta, como en [dos bloques §2](dos_bloques.md),
$$
                 \mathbb E\sum_i |A_F-A_R|\le C D (T+t)^{-1/12}.
$$
En el suceso donde todas las amplitudes del corte en los conos son $\le b$ y $|Y|\le C(1+t)b^2$ el costo queda acotado por $C_p ((1+t)b^2)^{p-1}D (T+t)^{-1/12}$. El fallo cuesta menos que $T^{-20p}$ en probabilidad aumentando $C_p'$. Para las filas del corte se usa la unión en $[-4(T+t),D]$, (GradExp) y la cola del cono. Para $Y$ se trunca el conteo en la fila cero a $C(1+t)b$ y cada amplitud de las marcas a $b$, por Chernoff y Mecke. El costo en el fallo es acotado por Hölder, ya que $\sum_i(A_F+A_R+A_G)$ tiene cada norma fija de orden a lo sumo $C_a(1+T+t)$ por (Crudo) de [dos bloques](dos_bloques.md), y acota también cada amplitud de respuesta individual. Esto prueba (ComienzoTiempo).

## 2. El intercambio para dos tiempos

Fuera del cruce en cero, se aplica Mecke al mover la marca en tiempo creciente. Usamos $l=i+1$ y los superíndices en orden de aplicación. En el ambiente sin ninguna de las dos marcas de la cuenta escribimos
$$
    H=h^{li}=h^i\vee h^l,\quad U=H-h^i,\quad X=H-h^l,\quad d=h^{il}-H .
$$
Esto vale coordenada a coordenada también después del tiempo cero, con $U_G=X_G=d_G=0$ en ese tramo. Por (Arista) de [entrada de Poisson](poisson.md), ahora con todas las tasas iguales a uno, el cambio medio de $K_a$ se obtiene integrando en $u$ la suma en $i$ de las esperanzas de
$$
  \mathcal P_a(H-X,X)+\mathcal P_a(H,d)-\mathcal P_a(H-X,X+d).
 \tag{DosRutasTiempo}
$$
En detalle, las dos contribuciones antes de simplificar son la variación desde $U$ hasta $U+d$ con base $H-U$ y menos la variación desde $X$ hasta $X+d$ con base $H-X$. En el primer recorrido $U_k>0$ implica $d_k=(1+b_i'-b_l')^+$, donde $b_i',b_l'$ son las alturas de las filas tras sus marcas individuales. Es el mayor valor posible de $d$ y por ello se recorre primero $U$, luego $d$. Las integrales absolutas a horizonte fijo se justifican por los conos y momentos de §1.

Sea $m_i=f_i(u-)+f_l(u-)$. Todos los valores de los vectores intermedios están entre $h$ y $h+m_i$ coordenada a coordenada. Para una pareja ordenada de coordenadas cualesquiera ponemos
$$
               I_{ak}=\int_0^{(d_k-d_a)^+}\min(X_a,X_k+s)\,ds .
$$
Entonces el módulo de (DosRutasTiempo) se acota por
$$
            C_p(|Y|+2m_i)^{p-2}
                \sum_{k=F,G,\ k\ne a}(I_{ak}+I_{ka}) .
 \tag{AreasTiempo}
$$
En efecto a altura $H_a+z$ de la coordenada que paga, $-X_a<z<d_a$, las coordenadas $k$ de ambas rutas, descontando $H_k$, son
$$
 C_k(z)=\begin{cases}\max(-X_k,z),&z<0,\\
                     (d_k-d_a+z)^+,&z>0,\end{cases}
 \qquad
 A_k(z)=\max(-X_k,d_k-d_a+z).
$$
Si $d_k\ge d_a$, $A_k-C_k$ es no negativa y su integral es $I_{ak}$ por integrar $\mathbf1_{\{z+s>-X_k\}}$ para $z<0$ y $0<s<d_k-d_a$. Si $d_k<d_a$, integrando $C_k-A_k$ se obtiene $I_{ka}$. A cada $0<s<d_a-d_k$ las dos partes en $z<0$ y $z>0$ dan las longitudes con $z-s>-X_k$ en $(-X_a,0)$ y $-X_k<z-s<0$ en $(0,d_a)$ respectivamente. Suman $\min(X_k,X_a+s)$. Esto prueba (AreasTiempo), sin exigir que los destinos a tiempos distintos estén ordenados.

En $0<u<t$ las áreas con $G$ son cero. Para que haya área entre $R$ y $F$ se requieren accesos desde $i$ o $l$ a los dos destinos en la duración restante, pues hacen falta $X>0$ para uno y $d>0$ para el otro. En particular $i\le0$ y se necesitan al menos $D-i-1$ avances para el de la derecha. Como $D$ es grande frente a $1+t$, el costo integrado de (AreasTiempo) allí es $O_p(1)$ por (TemporalCrudo), (GradExp), $I_{ak}\le m_i^2$ y la cola de Poisson. Esta separación evita modificar la observación en cero al contraer tiempos positivos cercanos a ella.


## 3. Pagar el peso en el ambiente donde se cuentan los saltos

Para las parejas ordenadas distintas $a,k$ en $F,G,R$, afirmamos
$$
 \int_{-T}^0 \mathbb E\sum_i I_{ak}(|Y|+2m_i)^{p-2}\,du
       \le C_p\big(1+b^3(\mathbb E|Y|^{p-2}+b^{p-2})\big).
 \tag{PesoTiempo}
$$
El argumento vale en los dos órdenes. Truncamos $m_i$ y la cantidad de antecesoras de $(i,u)$ en la unidad pasada a $b$, con la definición de [dos bloques §1](dos_bloques.md) que usa distancia de filas a lo sumo uno. Los fallos cuestan $O_p(1)$ por (GradExp), (TamanoPasado) de [Objetivo 1 §79.3](../../prueba_objetivo.md), $I_{ak}\le m_i^2$, (TemporalCrudo), Hölder y unión integrada con $O((T+t+D)^2)$ de volumen. Fuera de $[-4(T+t+D),D]$ en la fila se usa la exigencia de acceso como antes.

Recordamos la propiedad decisiva del conteo, para verificar que se admiten distintos tiempos terminales. Sea $P_s^a(w)$ el premio futuro desde la fila $s$ en un corte $w$ hacia el destino $a$, y $h_a$ el valor terminal. En una misma realización definimos, hasta el menor tiempo de ambos destinos, el máximo
$$
 \mathcal M(w)=\max\{h_s(w)+P_s^a(w):\
  P_s^a(w)>-\infty,\quad P_s^k(w)<P_s^a(w)+h_k-h_a\}.
$$
Vale $-\infty$ en vacío. Es no decreciente en el corte. Siguiendo una continuación óptima a $a$, si se perdiese la desigualdad estricta se podría seguir esa misma porción hacia $k$ y la desigualdad habría fallado en el corte anterior. El puntaje sobre la continuación no baja. Este argumento considera sólo tramos anteriores a los dos tiempos.

Si $I_{ak}>0$, entonces $X_a>0$ y $d_k>d_a$. Al insertar las dos marcas en orden $i,l$ a tiempo $u$, los nuevos valores son
$$
   h_a'=b_i'+P_i^a+d_a,\qquad h_k'=1+b_i'+P_l^k,
$$
con premios del corte posterior. El máximo calculado con los nuevos valores salta en la segunda marca desde un valor $\le h_a$ hasta $h_a'-d_a$. En efecto, después de ella $b_i'+P_i^k\le h_k'-d_k<h_k'-d_a$, mientras que antes hay igualdad en la comparación de premios para $i$ ya que desde allí los dos futuros son $P_i^a+d_a$ y $1+P_l^k$. La fila $l$ no satisface la comparación estricta en ninguno de los dos cortes, porque $1+b_i'+P_l^a\le h_a'$ y el acceso desde $l$ cuesta el mismo paso en ambos premios al retroceder la marca. Las otras filas no superan el valor anterior $h_a$. Además $h_a'-d_a-h_a\ge X_a$. Se atraviesan al menos $X_a$ niveles enteros en $[h_a'-2b,h_a']$ y $I_{ak}\le b X_a$.

Para integrar, contraemos las antecesoras en $(u-1,u)$ con factor $1-1/(b+1)$ desde el inicio de la unidad. Como se comprobó en [dos bloques §1](dos_bloques.md), se conserva el orden entre filas iguales o vecinas, la lista se recupera y el jacobiano inverso está acotado por $\mathrm e$. **Los tres destinos se leen después de la contracción**, que sin las nuevas marcas preserva sus valores. Ponemos la primera marca uniformemente en el hueco final de longitud $1/(b+1)$ en $i$, y la segunda en $l$ a tiempo $u$. La primera conmuta con todo lo que se encuentra en el hueco. En el nuevo ambiente se cumplen los cruces de niveles verificados y para la nueva variable $Y'$ se tiene $|Y'-Y|\le 2b$ por contracción de los máximos hacia los destinos. Por tanto se puede mayorar el peso por $C_p(|Y'|^{p-2}+b^{p-2})$ antes de retirar las restricciones auxiliares.

Por Mecke para pares reales, en una realización cada segunda marca admite como primera únicamente la última anterior de $i$. El número de niveles contados a lo largo de **todos** esos saltos es $\le2b+1$ pues se evalúa el mismo máximo con la misma diferencia terminal. El peso usa asimismo el mismo $Y'$ con ley ordinaria en la integral de Mecke. En consecuencia el costo truncado es a lo sumo
$$
       C_p\mathrm e\,b(b+1)(2b+1)
                       (\mathbb E|Y|^{p-2}+b^{p-2}),
$$
como se quería. No se condiciona la corriente en la presencia de un contacto.

## 4. Inducción de momentos

Como $b\le C_p L_t$, §§1–3 dan
$$
 \left|\mathbb E[(f_0(t)-j)Y^{p-1}]\right|
 \le C_p L_t^3\big(\mathbb E|Y|^{p-2}+L_t^{p-2}\big).
 \tag{ActividadTiempo}
$$
El generador de $Y$ da, para casi todo $t$,
$$
   \frac d{dt}\mathbb E Y^p
    =p\mathbb E[(f_0(t)-j)Y^{p-1}]
      +\sum_{a=2}^p\binom pa\mathbb E[f_0(t)^aY^{p-a}].
$$
En un tiempo determinista no hay marca y la versión predecible coincide casi seguramente. La fórmula integrada y la continuidad absoluta local siguen por compensación, (TemporalCrudo) y (GradExp). El resto en suma se acota por la esperanza de $C_p f_0^2(|Y|+f_0)^{p-2}$ y satisface (BordesTiempo). Empezando por $p=2$ e integrando sucesivamente se obtiene $\mathbb E Y^p\le C_p(1+t)^{p/2} L_t^{3p/2}$. La monotonía de las normas da (TiempoLibre). El exponente del logaritmo es el mismo para todos los órdenes fijos, aunque las constantes dependen del orden.

