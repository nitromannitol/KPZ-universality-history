# Entradas simultáneas en la semirrecta hasta el eje

**15 de diciembre de 2026. Objetivo B.** Fijamos el centro de la semilla. Los perfiles pueden ganar altura a un ritmo que depende de la dirección. Se los compara todos con la operación de máximo sobre un mismo paisaje, incluso cuando varían las puntas o se elige la entrada según los relojes.

## 1. Datos y afirmación

Usamos las coordenadas $0<c\le c_0<1$, $K=cT\to\infty$, $r,a_T,w_T,i,j$ y $\mathcal L$ del acoplamiento de [360, (1)–(2)]. Se trata de sucesiones deterministas, una por acoplamiento. Para $A,L\ge0$ fijos, consideremos **todas** las funciones
$$
       f:[0,\infty)\to[-\infty,\infty),\qquad
       f(0)=0,\quad f(u)\le A+Lu.
$$
No se pide continuidad. En $Ts$ reiniciamos los relojes de la banda $[i,j]$ con alturas en $i+m$, $0\le m\le j-i$,
$$
    P_m^f=-r m+a_T\sup_{m\le w_T u<m+1} f(u).
$$
Así $0\le P^f_0\le a_T(A+L/w_T)$. Llamamos $H^f$ al máximo de $P_m^f+H_{Ts,Tt}(i+m,j)$ con los valores inviables en $-\infty$. Es la altura de OSBD al prohibir sitios anteriores a $i$. Para $z=(x,s;y,t)$ sean
$$
 \begin{aligned}
  A_T^{f,+}(z)&=\frac{\max(0,H^f)+r(j-i)-T(t-s)v(r)}{a_T},\\
  \mathcal T_f(z)&=\sup_{u\ge0}\big\{\mathcal L(x+u,s;y,t)+f(u)\big\}.
 \end{aligned}
$$
El piso se pone al final de la maximización, antes de centrar. Para todo compacto $\mathcal C$ de $s<t$ y cada $p\ge1$ fijo,
$$
   \boxed{\displaystyle
     \left\|\sup_{z\in\mathcal C,\,f}
             |A_T^{f,+}(z)-\mathcal T_f(z)|\right\|_p
                               \longrightarrow0 .}                 \tag{1}
$$
Sin piso vale la convergencia en probabilidad. Se admiten simultáneamente las inclusiones de extremos de [360]. Los supremos y normas admiten sentido exterior, por las cotas medibles de la prueba. Para una selección aleatoria se presupone la medibilidad de los observables usados o se mantienen esas convenciones. No se afirma que una selección cambiante de perfiles tenga una única ley límite independiente de la selección. En (1) se usa el mismo $f$ en ambos términos.

El antecedente interior es `../avances/auditoria_kpz/OTROS_DATOS.md`, 9abccf00f28cf5d9 §4 y su revisión en `lecturas/cierre_datos.md`, a0fdf2e34b47845a §5 y sus versiones indicadas, consultados en modo de lectura el 15 de diciembre. En esa sección se analiza el plano sobre la semirrecta y su inclinación efectiva en compactos interiores. Aquí partimos de [360]–[361] y damos la prueba para todo el intervalo de direcciones y para entradas que sólo cumplen la cota por arriba y la condición en cero. No precisamos que el precio cero sea interior.

## 2. Recorte común

Con $B=K^{1/3}$ y $A_T$ de semilla **sin** piso se tiene para todo $u\ge0$ y $z\in\mathcal C$
$$
       A_T(x+u,s;y,t)
              \le Z_T-d\min(u^2,Bu),\qquad
                      \|Z_T\|_p\le C_{\mathcal C,p}.                \tag{2}
$$
En efecto trasladamos [361, (1)] a una losa que cubra los tiempos del compacto, de largo reducido $D K$ para $D$ fijo, desplazando la referencia espacial en el mismo número de filas que la traslación de tiempo reducido salvo el redondeo. Por [360, §3], $a_T/(MB)$ y $w_T/B^2$ están entre constantes positivas. El peso del extremo final está acotado, $\delta$ está entre constantes positivas y la distancia transversal en esas unidades es al menos $d_1 u-C$ aun con los pisos de las filas. Para $u$ acotado se aumenta $Z_T$ en una constante. La cota vale asimismo si no hay acceso, en particular desde una fila posterior al destino.

También
$$
       \mathcal L(x+u,s;y,t)\le Z_\infty-d u^2
                 \qquad (u\ge0,\ z\in\mathcal C)                    \tag{3}
$$
con $Z_\infty$ de todas las normas fijas finitas. En efecto para $u\le R$ fijo y $B\ge R$ tomamos el supremo de $A_T(x+u,s;y,t)+d u^2$ sobre el producto. Por (2), [360, (2)] sin piso sobre el compacto ampliado y paso a las potencias truncadas de la parte positiva, el supremo límite tiene todos esos momentos acotados independientemente de $R$. Se hace crecer $R$ por monotonía. La continuidad del paisaje da la simultaneidad.

Recortamos ambos supremos a $0\le u\le R$, usando también ese rango en el supremo que define $P_m^f$. Para todo $u$ puesto $m=\lfloor w_T u\rfloor$ la contribución de la semilla sin piso, con su dato y su centro, es exactamente
$$
                  A_T(x+m/w_T,s;y,t)+ f(u) .                       \tag{4}
$$
Esto usa $\lfloor cTs+w_T x+m\rfloor=i+m$ y el término $-rm$ de la entrada. Se entiende el supremo de (4) para cada celda, incluso si no se alcanza. Con piso se añade una sola opción, la de altura física cero centrada. El valor recortado con piso es al menos $A_T^+(z)$ por $u=0$, sin necesidad de que la semilla sea viable.

Para $R$ suficientemente grande según $\mathcal C,A,L$ y $B\ge R$, el descuento en (2) con argumento $m/w_T\ge u-1$ domina $A+Lu+d_2 R^2$ para $u>R$, con $d_2>0$. Por ello el costo del recorte para el discreto está acotado por
$$
             (Z_T+\sup_{\mathcal C}|A_T^+|-d_2R^2)^+ .
$$
Por (3) se obtiene el mismo tipo de cota con $Z_\infty$ y $\sup_{\mathcal C}|\mathcal L|$ para el continuo. Ambas tienen norma $p$ a lo sumo $C_{p,N}R^{-N}$ para todo $N$ fijo por momentos de orden superior y [360, (2)], uniformemente para $T$ suficientemente grande en la sucesión. En particular los valores completos tienen supremo en módulo con momentos uniformes de cada orden fijo. Para esta última afirmación los recortes a $R$ fijo se controlan por el piso inferior ya indicado y por (2)–(3) más $A+LR$, incluyendo en el discreto la opción de altura cero, que se acota superiormente por $A_T^+(z)$.

## 3. Comparación en el compacto y consecuencias

A $R$ fijo y para $T$ suficientemente grande, todas las filas consideradas en (4) están entre $i,j$, pues $w_T/K\to0$. Salvo fallo de probabilidad tendiente a cero, hay acceso simultáneo por [360, §3]. En ese caso la opción de altura cero se puede retirar por $f(0)=0$ y la semilla viable. La diferencia de los dos máximos recortados se acota en módulo por
$$
     \sup_{\mathcal C_R}|A_T^+-\mathcal L|
            +\omega_{\mathcal C_R}(\mathcal L,1/w_T),
$$
donde $\mathcal C_R$ es la imagen compacta de $\mathcal C\times[0,R]$ al desplazar el primer argumento y $\omega$ el módulo de continuidad. Se usa el mismo $u$ y pago en cada lectura de (4). El primer término tiende a cero en probabilidad por [360] y el segundo por continuidad y $w_T\to\infty$. Enviando después $R$ a infinito resulta (1) en probabilidad, simultáneamente en $f$. Por los momentos de §2 se obtiene (1) en las normas anunciadas. En acceso de la semilla $H^f$ es no negativa para todo $f$ y esto da la conclusión sin piso.

En particular el campo límite para $f$ fijo es continuo, pues en cada compacto la maximización se reduce a un rango acotado aleatorio por (3) y hereda el módulo del paisaje en esa ampliación. La misma continuidad en las cuatro variables es uniforme en los $f$ de §1 con $A,L$ comunes. Los datos discretos de cualquier perfil con $P_0=0$ y $(P_m+r m)/a_T\le A+Lm/w_T$ se pueden representar exactamente tomando $f$ con esos valores en $m/w_T$ y $-\infty$ fuera de esa malla.

Consideremos las alturas afines de semirrecta
$$
          P_m=-rm+\lambda a_T m/w_T,\qquad -\infty<\lambda\le L .
$$
La conclusión (1) vale a la vez para todas ellas, con límite
$$
        \sup_{u\ge0}\{\mathcal L(x+u,s;y,t)+\lambda u\}.             \tag{5}
$$
En efecto $f(u)=\lambda u$ realiza esas alturas exactamente si $\lambda\le0$ y las sube en $\lambda a_T/w_T$ si $\lambda>0$, un costo normalizado $\le L/w_T$ aun con piso. Para $\lambda\to-\infty$ el supremo de (5) converge a $\mathcal L(z)$ uniformemente en $\mathcal C$ y en toda norma fija. A distancia $u\ge\varepsilon>0$ basta (3) y el costo $-|\lambda|\varepsilon$ frente al valor en cero. En la parte restante se usa la continuidad, y después los momentos como en §2.

En particular, si
$$
                  r w_T/a_T\longrightarrow-\infty,                \tag{6}
$$
la conclusión de [360, (2)] se extiende simultáneamente a cualquier perfil entre la semilla y el plano nulo, por (5) en el plano y el orden de las alturas. Esto incluye todas las sucesiones con $c\to0$, pues $r w_T/a_T\sim-2K^{1/3}$ por [208, (4)] y [325, (9)], y las de un compacto interior con $rT^{1/3}\to-\infty$. Si en cambio $r w_T/a_T\to\lambda$ finito, el plano tiene el límite (5) con esa $\lambda$, por el recorte uniforme y continuidad en la pendiente en rangos acotados. No se presupone la existencia de tal sucesión. El argumento de comparación con la semilla para el plano requiere (6) y no implica esa conclusión para todo precio interior. $\square$
