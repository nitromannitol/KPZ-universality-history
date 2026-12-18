# Revisión de la compatibilidad de los centros

**13 de diciembre de 2026. Dictamen favorable a [68, (1)](68_compatibilidad_de_centros.md) y al cambio de centro en las leyes.** La segunda fórmula de coeficientes en §2 requiere dos evaluaciones de la misma función truncada. La expansión de [68, (2)] se deduce bajo las dos hipótesis de [25, (2)] que declara la nota. El argumento extiende el uso puntual del centro de [26] para Tracy–Widom hasta cada $0<a<6003/7003$. No prueba la aproximación puntual o de campo por el libre en los mismos relojes en el rango nuevo.

## 1. Identificación de la pérdida y retiro del truncamiento

Escribo $R=\lfloor\ell^6\rfloor$ y mantengo $\ell$ fijo al comparar los dos argumentos de $v_*$. Usé la definición de [25, (1)](25_centro_y_curvatura.md), la exigencia de visitas de [22, §1](22_visitas_afines.md) sin exenciones y la convención de [16, §1](16_dos_etapas.md) de al menos una marca recogida en cada fila. Los extremos de la caja son deterministas. No se seleccionan mediante una óptima de una caja mayor.

Fijado $V>0$, casi seguramente no hay marcas en los tiempos $0,V$ ni coincidencias de tiempos entre filas. La inversión $(t,i)\mapsto(V-t,R+1-i)$ y la lectura de la cadena en orden inverso preservan el número de marcas, el orden estricto de tiempos, el orden débil de filas y la condición de cubrirlas todas. La imagen del conjunto de relojes tiene la misma ley producto. Una cadena puede codificarse por cortes en los huecos estrictos entre marcas elegidas de filas distintas, incluso con cortes repetidos si hay filas omitidas. El peso de los cortes así elegidos es al menos el de la cadena. En sentido inverso, ordenar los dos lados de un tiempo marcado sólo decide qué intervalo puede contar la marca, que no puede duplicarse en otra fila. El máximo coincide con el de las cadenas en ambas convenciones. Esto identifica conjuntamente el libre y las visitas completas de [67, §1](67_defecto_medio.md). No se precisa ninguna identidad de las alturas reflejadas de la semilla cuando las puntas se eligen entre marcas.

Escribo $L=L_R(0,V)$, $K^0=K_R^0(0,V)$ y $E$ para el suceso de inviabilidad. En $E^c$ el defecto es $L-K^0\in[0,L]$. En $E$ la cantidad truncada es $\ell^{10}$ y la de [67] es $L$. Por tanto
$$
 \left|R v_*(V/R)-\mathcal D_R(V)\right|
   \le \mathbb E(L-\ell^{10})_+
       +\mathbb E[(L+\ell^{10}){\bf1}_E].
$$
Para $V=R\lambda$ o $R\lambda+w$, con $w=2\lambda R^{2/3}$ y $c\ell\le\lambda\le C\ell$, se tiene $V\asymp\ell^7$. Por [56, §2](56_forma_de_visitas.md), $\Pr(E)\le2^R e^{-V/2}$. La desigualdad (3) de esa nota da $\mathbb E L^2\le C'(R+V+1)^2$ y
$$
    \mathbb E(L-\ell^{10})_+
        \le C'\exp[-R-\ell^{10}+C'(R+V)]
$$
para $\ell$ suficientemente grande, integrando la cola. Así ambos errores son $O_A(\ell^{-A})$ para todo $A$ por Cauchy–Schwarz en el segundo. La cuenta de todas las filas tiene media $RV\asymp\ell^{13}$ y bastaría para una cota polinómica de momentos en el fallo de viabilidad. No bastaría para la estimación del exceso sobre $\ell^{10}$.

## 2. Comparación de los dos coeficientes

Pongo $a(\lambda)=\lambda+2\sqrt\lambda$, $b(\lambda)=1+\lambda^{-1/2}$ y $v=a-g$. Denoto por $\delta_b=b(\lambda)-b_\lambda$ la diferencia con una pendiente de apoyo de $g$. Corresponde al símbolo $v'_*$ de [67, §1]. No se presupone que sea la derivada de la función de caja truncada $v_*$ de [25].

Apliqué [67, (1)] con $\nu=6$ y $d=R$. La [revisión de 67, §§3–6](revision_67.md) verifica el traslado al libre y los errores de ambas medias. En las unidades de [43, (1)](43_consistencia_de_centros.md) y con $V=R\lambda$, las dos restas exactas salvo el error de §1 son
$$
\begin{split}
  v_*(\lambda)-v(\lambda)
       &=\frac{\mathcal D_R(V)-R v(\lambda)}R
                              +O_A(\ell^{-A}),\\
  \widehat d(\lambda)-\delta_b
       &=\frac{\mathcal D_R(V+w)-\mathcal D_R(V)-w\delta_b}w
                              +O_A(\ell^{-A}).
\end{split}
$$
El punto de la segunda evaluación tiene pendiente $\lambda+w/R=\lambda(1+2R^{-1/3})$ y pertenece al mismo compacto ampliado después de dividir por $\ell$. Al cambiar de argumento se mantienen $R$ y el tope $\ell^{10}$. Si se recalcularan a partir de ese argumento, la segunda identidad ya no se seguiría de esta resta.

Por [67, (1)], los errores se acotan por $C\ell^{-\gamma}$ multiplicado, respectivamente, por
$$
       \frac{s_R}{R}=\sqrt\lambda\,R^{-2/3}\asymp\ell^{-7/2},
       \qquad
       \frac{s_R}{w}=\frac1{2\sqrt\lambda R^{1/3}}\asymp\ell^{-5/2}.
$$
Esto demuestra [68, (1)] uniformemente en $\lambda/\ell$ en compactos positivos y en la elección de $b_\lambda$. La diferencia de medias a la escala transversal de [67] es el insumo para la segunda afirmación. Una aproximación escalar a $v(\lambda)$ por sí sola no identifica el término lineal de $g$.

## 3. Campo, ley puntual y acoplamiento

En [59, (1)](59_transferencia_osbd.md) sean $h=t-s$, $\zeta=y-x$, $\tau/w_K\to1$ y $\sigma/s_K\to1$ con $w_K=2\ell K^{2/3}$, $s_K=\sqrt\ell K^{1/3}$. Al usar las propuestas de [68, §2] el cambio de centro, nuevo menos anterior, es
$$
       \widetilde\chi-\chi
          =K\big(v(\ell)-v_*(\ell)\big)h
                +\big(\delta_b-\widehat d(\ell)\big)\tau\zeta ,
       \qquad \delta_b=b(\ell)-b_\ell .
$$
Así se resta el defecto al libre tanto en el valor como en la pendiente. Las alturas crudas y las coordenadas físicas son idénticas en la comparación. Se usa el coeficiente $K h$ del centro de [59] y no se suma otro error por el número de columnas $\lfloor Kt\rfloor-\lfloor Ks\rfloor+1$.

En un compacto de $\{s<t\}$, el módulo del cambio dividido por $\sigma$ es a lo sumo
$$
   C_{\gamma,\mathcal C}
      \left(K^{2/3}\ell^{-4-\gamma}
                    +K^{1/3}\ell^{-2-\gamma}\right)
    \le C_{\gamma,\mathcal C}
      \left(\ell^{2\xi/3-\gamma}+\ell^{\xi/3-\gamma}\right)
$$
si $K\le\ell^{6+\xi}$. Con $0\le\xi<3/1000$ se puede fijar $2\xi/3<\gamma<1/500$. El cambio tiende a cero uniformemente en el compacto. El mismo acoplamiento de [59, (2)] con el paisaje sirve, incluidos los redondeos y el supremo sobre los perfiles. Para las interpolaciones se controla el cambio en los vértices en un compacto ampliado. La elección $\tau=w_K(1+\ell^{-1/2})^{1/3}$, $\sigma=s_K(1+\ell^{-1/2})^{2/3}$ de [26, (3)](26_campo_6_7.md) satisface las equivalencias usadas. En ese campo se modifica la pendiente de [26] con la segunda evaluación.

Para la ley en una sola altura se aplica [59, (3)] con $k$ columnas y $\ell=t/k$. El nuevo centro es $k(a(\ell)-v_*(\ell))=t+2\sqrt{tk}-k v_*(\ell)$ y cuesta sólo el primer término de la cota. Si $k=t^{a+o(1)}$, $0<a<1$, entonces
$$
     \frac{\log k}{\log\ell}\longrightarrow\frac{a}{1-a},
       \qquad \frac{a}{1-a}<6+\frac3{1000}
               \quad\Longleftrightarrow\quad a<\frac{6003}{7003}.
$$
En el intervalo abierto existe $\xi$ permitido con $a/(1-a)<6+\xi$. Esto cubre $a=6/7$ incluso si $k/\ell^6$ crece subpolinómicamente. En $a=6003/7003$ el argumento no garantiza margen.

**Precisión editorial en [68, §2].** [26, (1)] contiene dos límites. En el rango nuevo se recupera el segundo, la ley Tracy–Widom con el centro indicado. El primero compara en probabilidad dos alturas en los relojes comunes, al igual que [26, (4)] para los campos. Ninguno de estos dos enunciados de aproximación al libre se deduce del cambio de centro. Que el acoplamiento de [59] preserve los relojes en cada índice para comparar OSBD con el paisaje no suministra en él la convergencia del libre al mismo paisaje. La cota de [67, (7)] da acotación en momentos de la diferencia normalizada con piso. Por sí sola no da convergencia a cero.

## 4. Qué usa la expansión condicional

Sólo en esta sección supongo las dos estimaciones de [25, (2)] relativas a la variación y al desarrollo escalar de $v_*$. Se fija $\ell=\lambda$ en el argumento inicial. La primera línea de [68, (2)] resulta de $g=a-v$ y [68, (1)] porque el error $\ell^{-7/2-\gamma}$ es menor que $\ell^{-11/6+\epsilon}$. El coeficiente de $\kappa$ queda negativo y el de $b_P$ positivo.

Sea $\Delta=w/R=2\lambda R^{-1/3}\asymp\ell^{-1}$ y $x=\Delta/\ell\asymp\ell^{-2}$. Con $\ell$ todavía fijo, [25, (2)] da
$$
 \begin{split}
   |\widehat d(\lambda)-\kappa p'(\lambda)|
     &\le C_\epsilon\frac{\ell^{-1+\epsilon}}{\Delta}
                   (x^2+\ell^{-1/2}|x|+\ell^{-5/2})\\
     &\le C'_\epsilon\ell^{-5/2+\epsilon}.
 \end{split}
$$
Aquí $x^2=O(\ell^{-4})$ y los otros dos términos son de orden $\ell^{-5/2}$. Puesto que $p'(\lambda)=-1/[\sqrt\lambda(1+\sqrt\lambda)^3]$, al despejar $b_\lambda=b(\lambda)-\delta_b$ se obtiene el signo positivo en la segunda línea de [68, (2)]. Se usó una diferencia controlada de $v_*$, sin derivar un resto asintótico de valor. El argumento vale para toda pendiente de apoyo.

Para $K\le\ell^{6-\delta}$ se tiene $s_K/w_K\ge\frac12\ell^{-5/2+\delta/3}$, de modo que basta $\epsilon<\delta/3$ para usar la pendiente explícita. Ese margen no se obtiene con $K=\ell^6$. Además el error del desarrollo escalar, si se sustituyera el centro truncado completo por sus dos términos explícitos, costaría en unidades del campo $O_\epsilon(K^{2/3}\ell^{-7/3+\epsilon})$. Esta cota sólo garantiza pequeñez con una holgura de potencia por debajo de $\ell^{7/2}$. El alcance de §3 se apoya en el valor completo de la esperanza truncada y, para el campo, en su segunda evaluación.

## 5. Segunda revisión independiente de la adición de [68, §4]

**13 de diciembre de 2026. Dictamen favorable a la nueva sección.** Rehice la comparación a partir de [67, (1)](67_defecto_medio.md) en la versión de [72, §§1 y 5](72_potencia_casi_media.md). La ampliación a $0<a<27/31$ es correcta para la receta antigua en una altura y para la receta de dos evaluaciones en el campo. Sustituye el límite de alcance indicado en el dictamen inicial de esta revisión. No hay cambio en la condición que requiere [68, §3] para su expansión. Una precisión editorial se volvió necesaria al agregar la sección. En el encabezamiento de [68](68_compatibilidad_de_centros.md), «La última» debe pasar a «La sección 3» para que la dependencia de [25, (2)] no se atribuya a §4.

### 5.1. Dos medias, tope y grado

Escribo $B>0$ para el exponente llamado $b$ en la última parte de [68, §4], reservando $b(\lambda)=1+\lambda^{-1/2}$ para la pendiente de la referencia. Sean $R=\lfloor\ell^B\rfloor$, $T_*=\ell^{B+2}$, $V=R\lambda$, $w=2\lambda R^{2/3}$ y $\lambda/\ell$ en un compacto positivo fijo. En [67, (1)] basta tomar grado $\max(1,B)$, con los aumentos auxiliares de [72, §5]. Las dos duraciones $V_i=V+iw$, $i=0,1$, están entre $R\lambda$ y $3R\lambda$. Aunque $w/R$ crezca si $B<3$, la segunda duración sigue en el rango necesario.

Por [56, §2 y (3)](56_forma_de_visitas.md), la probabilidad de inviabilidad es $\le 2^R e^{-V_i/2}\le e^{-cR\ell}$ para $\ell$ grande. La segunda norma del libre es $O(R\ell)$ y la esperanza de su exceso sobre $T_*$ es $\le C\exp(-T_*+C'R\ell)$. El error de truncamiento de §1 de esta revisión es así menor que toda potencia prefijada de $\ell^{-1}$, también tras dividir por $R$ o por $w$. Si $B=6$, esto vale con el tope nuevo $\ell^8$ y con el de [25, (1)](25_centro_y_curvatura.md), $\ell^{10}$. En la afirmación sobre la receta anterior se puede mantener exactamente este último.

Sean $v_R$ la media truncada por fila y $\widehat d_R=R(v_R(\lambda+w/R)-v_R(\lambda))/w$, con **la misma** $\ell$, altura y truncamiento en ambos términos. Por [67, (1)] los dos errores de §2 de este dictamen están acotados simultáneamente por
$$
 C_\gamma\ell^{-\gamma}\frac{s_R}{R}
    =O_\gamma(\ell^{1/2-\gamma}R^{-2/3}),\qquad
 C_\gamma\ell^{-\gamma}\frac{s_R}{w}
    =O_\gamma(\ell^{-1/2-\gamma}R^{-1/3}).
$$
El segundo estima $\widehat d_R-(b(\lambda)-b_\lambda)$ para cualquier apoyo. Se usa la comparación de la diferencia de medias a desplazamiento uno, sin tomar la derivada de un error puntual. Eligiendo $0<1/2-\gamma<\epsilon$ quedan las potencias $-2B/3+\epsilon$ y $-1-B/3+\epsilon$. Para $B=6$ dan $-4+\epsilon$ y $-3+\epsilon$.

### 5.2. Cambio de centro en la observación

Se restan ambos coeficientes del defecto a los del libre como en §3 de esta revisión. El costo en el campo de [59, (1)–(2)](59_transferencia_osbd.md) se obtiene multiplicando las cotas respectivas por $K/\sigma\asymp K^{2/3}\ell^{-1/2}$ y $\tau/\sigma\asymp\ell^{1/2}K^{1/3}$. En cualquier compacto queda
$$
  C_{\gamma,\mathcal C}\ell^{-\gamma}
                \big((K/R)^{2/3}+(K/R)^{1/3}\big).
$$
El cambio es determinista y uniforme en las puntas y los perfiles del campo. Se conservan el acoplamiento, las escalas y los redondeos de la prueba original. Para la ley de una sola altura basta el primer sumando con $K=k$ y $\ell=t/k$.

Para $B=6$ y $K\le\ell^{27/4-\delta}$ los exponentes sobre $\ell$ son a lo sumo
$$
 -9/2+(2/3)(27/4-\delta)+\epsilon=-2\delta/3+\epsilon,
 \qquad
 -5/2+(27/4-\delta)/3+\epsilon=-1/4-\delta/3+\epsilon .
$$
La elección de $\epsilon$ de [68, §4] sirve para ambos. El valor es el que limita el rango. Para $K=T^{a+o(1)}$, $\ell=T/K$, se tiene $a/(1-a)<27/4$ precisamente si $a<27/31$. En el extremo no hay margen para la primera potencia, ni siquiera al fijar $K=\ell^{27/4}$. La prueba no descarta un alcance mayor por otra estimación. Tampoco transfiere la comparación en los mismos relojes del primer límite de [26, (1)](26_campo_6_7.md) ni de [26, (4)], incluido el caso $a=6/7$. La pendiente para el campo sigue obteniéndose por la segunda evaluación.

### 5.3. Altura de calibración menor

La condición $R\ge K\ell^{-3/4+\delta}$ da exactamente los dos márgenes anteriores por la cota en $K/R$. Para una potencia fija de observación $a>0$ se puede escoger $\max(0,a/(1-a)-3/4)<B<a/(1-a)$ y después una $\delta>0$ con holgura, obteniendo $R=o(K)$. Para una sucesión subpolinómica, por ejemplo $K=\log\ell$, cualquier $B>0$ fijo daría en cambio $R>K$. La última frase de [68, §4] también se puede justificar para esas sucesiones con la siguiente variante.

**Extensión directa.** Para todo entero determinista $1\le R\le\ell^{B_0}$ con $B_0$ fijo se puede usar $T_*=R\ell^2$. Las estimaciones de §5.1 valen uniformemente en ese rango, pues $V_i\asymp R\ell$ y $T_*/(R\ell)=\ell$. [67, (1)] incluye las alturas desde uno. No se necesita que $w/R$ tienda a cero. Dado $K\to\infty$ con $K\le\ell^\nu$, tomar $R=\lceil K\ell^{-3/4+\delta}\rceil$ para $0<\delta<3/4$ fijo cumple la condición y da $R/K\le\ell^{-3/4+\delta}+1/K\to0$. Las cajas de calibración se usan por sus medias en duraciones deterministas. No se eligen sus extremos a partir de una trayectoria observada.

La adición revisada de [68] tiene prefijo SHA-256 c3dd1286e7cf.
