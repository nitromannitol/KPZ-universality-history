# El segundo orden del choque y las corrientes estacionarias

## 1. Resultado

Bajo (CU) y en la ley de una unidad $\Pi_I$ usamos los parámetros de [ventanas](ventanas.md),
$$
   R=\delta^3T,\quad M=\delta T,\quad w=T^{2/3}/\delta,\quad
   t_j(r)=u_jT+r w,\quad \lambda_s=\frac{b-c_s}{\delta\tau_s},
      \qquad s\in\{+,-\}.
$$
Se toman $u_1<\cdots<u_m$ en $[a,B]$ separados por al menos $a>0$ y $|r|\le B$ con $B\ge1$ fijo. El signo $s$ etiqueta la pendiente. Sean
$$
 \begin{gathered}
      H_\pm(t)=Y(t)\pm V(t)/2,\qquad
      O_s(t)=A^s_{(b-c_s)t}(0),\\
      E_{sj}(r)=
       \frac{H_s(t_j(r))-O_s(t_j(r))}{\sigma_s T^{1/3}}.
 \end{gathered}
$$
En la referencia usamos dos brownianos estándar $\mathcal B_\pm$ y $2m$ copias $V^{sj}_0(y,t)$ del campo estacionario anclado del paisaje en la dirección cero, todos independientes entre sí. En particular $V^{sj}_0(y,0)$ es un browniano bilateral de varianza dos que se propaga por el paisaje posterior independiente. Definimos
$$
    \begin{aligned}
      G_s(v)&=\sqrt{\chi_s}\,\mathcal B_s(d_s v/\delta),\\
      C_{sj}(r)&=V^{sj}_0(\lambda_s r,u_j)-V^{sj}_0(\lambda_s r,0).
    \end{aligned}
$$
Se pueden acoplar estos procesos con los originales de modo que, para $R$ suficientemente grande, con algún $\gamma>0$, salvo fallo $\le C h$,
$$
 \boxed{\displaystyle
 \begin{aligned}
    \max_s\sup_{0\le v\le2B}
       \left(\left|\frac{H_s(Tv)}{\sqrt M}-G_s(v)\right|
            +\left|\frac{O_s(Tv)}{\sqrt M}-G_s(v)\right|\right)
                &\le h,\\
    \max_{s,j}\sup_{|r|\le B}|E_{sj}(r)-C_{sj}(r)|&\le h,\\
                         h&= R^{-\gamma}+S_T^{-\gamma}.
 \end{aligned}}
 \tag{SegundoChoque}
$$
Aquí $S_T$ es el de [equilibrio fuerte](../campo/lejos.md), con constante en el exponente del logaritmo que puede reducirse localmente. Las cotas son uniformes en los extremos del intervalo de pendientes en el compacto interior y en las listas indicadas. El acoplamiento puede depender de la lista y de $T$. Se admite la trayectoria cruda.

En particular, a tiempos macroscópicos distintos, al descontar los **valores iniciales efectivos**, se obtienen dos corrientes independientes con ley de Baik–Rains por tiempo, también independientes de todo el límite browniano de primer orden. En efecto $C_{sj}(0)$ tiene la ley de $u_j^{1/3}$ por una variable de Baik–Rains en la normalización de [aplicaciones](../cuantitativo/aplicaciones.md). El resto en $V$ se obtiene tomando la diferencia de los dos restos de $H_s$ y en $Y$ la semisuma, conservando los factores $\sigma_s$. En una misma ventana de ancho $w$ se usa en toda la ventana la **misma** sección de corriente para cada signo. Por continuidad de las funciones de los parámetros, para secuencias en que convergen las pendientes y los tiempos se obtienen los límites correspondientes. Si la separación baja a cero usamos $d_s/\delta\to v''(\rho)/2$ en el límite común $\rho$. Se mantiene $R\to\infty$.

## 2. Interpolación de los restos

Primero aproximamos por las copias ordinarias $F_{sj}$ de [tubos](tubos.md). Las acoplamos como allí, también con los brownianos macroscópicos. Para comparar en todos los puntos de la ventana precisamos los módulos en coordenadas $r$.

Por (IncrementoChoque) de [corto](corto.md) y estacionariedad, después de interpolar $H_s$ en tiempos físicos enteros se tiene
$$
   \left\|\frac{\widehat H_s(t_j(r))-\widehat H_s(t_j(r'))}
                        {T^{1/3}}\right\|_q
      \le C_{q,B}\big(|r-r'|^{1/2}+R^{-1/9}|r-r'|^{1/3}\big).
$$
En efecto $\sqrt{\delta w}=T^{1/3}$ y $(w/T)^{1/3}=R^{-1/9}$. Entre nodos se aplica la cota directa y para dos puntos generales se interpola como en [doble §2](doble.md). En la ventana hay $O_B(1+w)$ celdas unitarias. Por (MomentoCorto) y estacionariedad la norma $q$ del máximo error crudo normalizado es $\le C_{q,B}T^{1/q-1/3}$ pues $w\le T$. Para $q$ grande da una potencia de $1/R$ por $R\le C T$.

En cada $F_{sj}$ los dos términos son a tiempos fijos y sus posiciones se mueven en a lo sumo $C T^{2/3}|r-r'|$ filas. Por las marginales ordinarias de (EspP), el módulo en norma $q$ **para cada par** de argumentos, en las unidades de $F_{sj}$, es $\le C_q |r-r'|^{1/2}$. El mismo cálculo sirve para $O_s(t_j(r))/T^{1/3}$ usando en él los datos ordinarios de esa copia en toda la ventana. Esta sustitución en los incrementos es exacta en el evento de (BloquesOrigen), porque $|e_s r w|\le C_B T^{2/3}$. Sólo se usan incrementos al comparar el módulo. No se requiere que la altura ordinaria en el centro del bloque reproduzca el precio acumulado desde cero.

Por encadenamiento diádico, como en [doble §2](doble.md), los módulos uniformes a distancia $\theta$ de las partes interpoladas o copiadas tienen norma $q$ a lo sumo $C_q\theta^{1/4}$ para $q>12$, $0<\theta\le1$. Sea $g$ el exponente de (HastaCorte), reducido a $g\le1/10$. Usamos en $r$ una malla de paso $\le R^{-g/2}$ con $O(R^{g/2})$ puntos. Las excepciones de (HastaCorte) cuestan $\le C R^{-g/2}$. Los módulos, el retorno a tiempos crudos y la sustitución de los incrementos de entrada tienen costo y fallo de una potencia de $1/R$ por Markov y (BloquesOrigen). Se obtiene para algún $g'>0$
$$
     \mathbb P\left\{\max_{s,j}\sup_{|r|\le B}
                 |E_{sj}(r)-F_{sj}(r)|> R^{-g'}\right\}
                                  \le C R^{-g'} .
 \tag{RestosCopiados}
$$

## 3. Dos usos de acoplamientos anteriores

La primera línea para $O_s$ se obtuvo ya en (BloquesOrigen). Para $H_s$ usamos que para cierto $\beta>0$
$$
     \mathbb E\sup_{0\le v\le 2B}|H_s(Tv)-O_s(Tv)|
                                     \le C\sqrt M\, R^{-\beta}.
$$
En efecto en la construcción de (ChoqueFuerte) en [doble](doble.md) el mismo browniano de cada rama aproxima $H_s$ por combinación lineal inversa de $G$ en esa nota y $O_s$ por (RamasChoque) hasta el radio $C_B M$. Se toma $p=1$ en ambas. La cota resultante para la diferencia es intrínseca a la ley original, por lo que se usa con Markov en el acoplamiento actual. No se mezclan allí los auxiliares de las dos construcciones.

Finalmente para cada copia ordinaria, trasladamos la fila inicial por $\lfloor z_{sj}\rfloor$ y aplicamos (EquilibrioFuerte) a la pendiente $\rho_s$, a tamaño $T$ y a los tiempos $0,u_j$. Como $e_s r w=\tau_s T^{2/3}\lambda_s r$, los dos términos de $F_{sj}(r)$ se leen en las coordenadas de esa comparación, en posición $\lambda_s r$ salvo redondeos y la fracción de la fila inicial. Para incluir las interpolaciones se usan también las posiciones de los dos nodos vecinos, a distancia $\le 3/(\tau_s T^{2/3})$ en las mismas unidades. En ambas secciones de la referencia los incrementos espaciales son brownianos de varianza dos, por lo cual esos cambios cuestan $\le S_T^{-1}$ con fallo menor que toda potencia de $1/S_T$ por reflexión y unión. La resta cancela la elección de ancla de $A^{sj}$. Se sigue que $F_{sj}$ se puede acoplar con $C_{sj}$ con error uniforme y fallo de orden $O(S_T^{-\beta'})$ para algún $\beta'>0$.

Esta última construcción se completa con su ley condicional en cada evolución ordinaria usando auxiliares independientes. Las evoluciones eran independientes entre sí y de $\mathcal B_\pm$, por lo que se mantiene exactamente la ley conjunta de referencia en §1. Se combinan las excepciones y se reducen los exponentes para absorber constantes en $h$. Esto prueba (SegundoChoque).

## 4. Alcance del descuento

Para cada $p\ge1$, en un punto $r$ fijo del intervalo, (OrigenesChoque) y (AlturaChoque) de [seguimiento](seguir.md) dan momentos uniformes de orden $p$ de $E_{sj}(r)$. Con (MomentoChoque) y (ColaUnidad) se tienen las mismas cotas para el primer orden en tiempos fijos normalizados como en §1, incluyendo los tiempos pequeños por (MomentoCorto). Los límites respectivos tienen momentos de todos los órdenes por las colas gaussianas y las de la corriente estacionaria. En consecuencia la comparación se extiende a momentos mixtos fijos de las listas en §1 con error $O(h^{1/2})$ por Cauchy–Schwarz en la excepción y la diferencia de productos en el resto. Para pagar el primer orden a tiempos pequeños se usa $T^{1/3}\le\sqrt M$.

En la segunda línea se descuentan las alturas de entrada completas en los puntos $e_s t_j(r)$. La sola aproximación por los brownianos de primer orden tiene un error admisible que podría exceder $T^{1/3}$. Por eso la afirmación a segundo orden conserva el observable de la configuración inicial.
