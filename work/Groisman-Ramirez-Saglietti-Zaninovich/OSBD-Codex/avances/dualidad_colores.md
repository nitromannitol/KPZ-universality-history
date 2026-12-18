# Dualidad y restricción de colores en la lista de discrepancias

**Resultados parciales.** La lista de discrepancias entre $r<s$ soporta dos funciones de altura de incrementos binarios. Las pendientes directas intermedias determinan una fracción creciente de unos en cada sitio. Las pendientes de prueba de [colores de la cúspide](colores_cuspide.md) usan una máscara independiente al corte. Las dos listas se trasponen al ordenar los lotes y la restricción a un subintervalo de pendientes da dos colas de Lindley que operan en sentidos opuestos. Los pasos algebraicos son exactos y los criterios probabilísticos se formulan bajo (CU). Sigue abierto el control uniforme crítico de los largos de los bloques.

## 1. Dos funciones sobre el mismo conjunto de niveles

Fijamos $r<s$ y dos pendientes $l,q\in(r,s)$, que pueden ser iguales. Se usa el acoplamiento por los mismos relojes para todos los directos $h^p$ y las anclas enteras. Para la orientación contraria se usa la máscara $b_i^q=\max(a_i^q,a_{i+1}^q)$ de un reflejado ordinario de pendiente $q$ independiente de los directos en el corte. Las dependencias y la ley de Palm son las de [cúspide](cuspide.md) §§1–2. Recordemos
$$
 D_i=h_i^r-h_i^s,\qquad L_i=D_i-D_{i-1}=\eta_i^s-\eta_i^r,\qquad
 X_n=\min\{i:D_i\ge n\}.
$$
Escribimos $A_i^l=h_i^r-h_i^l$, $a_i(l)=A_i^l-A_{i-1}^l=\eta_i^l-\eta_i^r$ y $S_i=h_i^r+b_i^q$. Definimos
$$
 \begin{aligned}
 \Phi^l(n)&=\inf_i\{A_i^l+(n-D_i)^+\},\\
 \Psi^q(n)&=\sup_i\{S_i-(D_i-n)^+\},\\
 \phi^l_n&=\Phi^l(n)-\Phi^l(n-1),\qquad
 \theta^q_n=\Psi^q(n)-\Psi^q(n-1).
 \end{aligned}
 \tag{DosAlturasColor}
$$
La segunda altura es $M^n$ de [cúspide](cuspide.md) y por tanto finita. Las dos funciones de altura son no decrecientes, uno-Lipschitz, de valores enteros. Se admite $\Phi^r(n)=0$ y $\Phi^s(n)=n$. Una suma o resta de constantes enteras en las alturas se refleja en los cambios de origen de nivel correspondientes.

En $D_{i-1}\le n\le D_i$ valen las fórmulas
$$
 \begin{aligned}
 \Phi^l(n)&=\min\{A_i^l,A_{i-1}^l+n-D_{i-1}\},\\
 \Psi^q(n)&=\max\left\{\sup_{j<i} S_j,\,
                         n+\sup_{j\ge i}(S_j-D_j)\right\}.
 \end{aligned}
$$
En efecto $A_i^l$ y $D_i-A_i^l$ son no decrecientes en $i$. Esto reduce el ínfimo a los dos sitios indicados. Para la segunda basta separar el supremo en $j<i$ y $j\ge i$. Así $\Phi^l(D_i)=A_i^l$, y en los $L_i$ niveles de $(D_{i-1},D_i]$ la lista $\phi^l$ tiene primero $a_i(l)$ unos y después ceros. Al leer los niveles de derecha a izquierda se obtiene la prioridad de las clases altas de [A] (Ad). La lista $\theta^q$ tiene los ceros antes que los unos.

Para $a\le b$ enteros, se sigue
$$
 \boxed{\displaystyle
 \max_{a\le n\le b}(\Psi^q(n)-\Phi^l(n))=
 \max\left\{\Psi^q(a)-\Phi^l(a),\,\Psi^q(b)-\Phi^l(b),\,
        \sup_{i:\,a\le D_i\le b}(h_i^l+b_i^q)\right\}.}
 \tag{CorteDual}
$$
La convención es que el supremo del vacío vale $-\infty$. Para un competidor fijo $i$ en $\Psi^q$, el valor $S_i-(D_i-n)^+-\Phi^l(n)$ crece hasta $D_i$ y decrece después, en sentido amplio. Allí vale $h_i^l+b_i^q$. Esto prueba la fórmula y por la misma razón, en sentido extendido,
$$
                   \sup_n(\Psi^q(n)-\Phi^l(n))
                             =\sup_i(h_i^l+b_i^q).
$$
La identidad en toda la recta puede tener ambos miembros infinitos. En el corte finito las dos alturas de los extremos todavía consultan el exterior.

## 2. Dos ordenamientos y la trasposición de una marca

Para un conjunto $\mathcal D\subseteq\mathbb Z$ ilimitado en ambos sentidos y una altura no decreciente uno-Lipschitz $F$ ponemos
$$
  U_{\mathcal D} F(n)=\inf_{d\in\mathcal D}(F(d)+(n-d)^+),\qquad
  V_{\mathcal D} F(n)=\sup_{d\in\mathcal D}(F(d)-(d-n)^+).
$$
Coinciden con $F$ en $\mathcal D$. Entre índices consecutivos de $\mathcal D$ tienen respectivamente los unos primero y los ceros primero si $F$ es entera. Para dos alturas de esa clase se tiene
$$
   \sup_n(G(n)-U_{\mathcal D}F(n))
     =\sup_{d\in\mathcal D}(G(d)-F(d))
     =\sup_n(V_{\mathcal D}G(n)-F(n)).
 \tag{TrasponerLista}
$$
Basta intercambiar los supremos y elegir $n=d$ para cada $d$ fijo. Vale también para el máximo en un intervalo con extremos en $\mathcal D$. Para $\mathcal D=\{D_i\}$ se tiene $U_{\mathcal D}\Phi^l=\Phi^l$ y $V_{\mathcal D}\Psi^q=\Psi^q$.

Tomemos una marca física en $i$. Los primados indican el corte posterior en el tiempo físico. Los directos avanzan y la máscara se propaga hacia atrás. Llamando $\mathcal D'$ al conjunto de niveles después de la marca,
$$
        \boxed{\qquad (\Phi^l)'=U_{\mathcal D'}\Phi^l,\qquad
                    \Psi^q=V_{\mathcal D}(\Psi^q)' .\qquad}
 \tag{OrdenarLotes}
$$
Para el directo, $D_i'=D_i-d$, con $d=(\eta_i^s)^+-(\eta_i^r)^+$. Como $0\le d\le L_i$, se está quitando un sufijo del lote. Se cumple
$$
      (A_i^l)'=A_i^l-((\eta_i^l)^+-(\eta_i^r)^+)
         =A_i^l-(d-L_i+a_i(l))^+=\Phi^l(D_i').
$$
En la segunda igualdad se usa $\eta_i^r\le\eta_i^l\le\eta_i^s$ y se consideran los signos de $\eta_i^r,\eta_i^s$. Los otros $D_j,A_j^l$ no cambian. Así el nuevo perfil se obtiene ordenando su nuevo lote de llegada, $D_i'<n\le D_{i+1}$. El sufijo trasladado ya estaba ordenado internamente, y el prefijo que se queda también.

Para el reflejado, (AreaCuspide) de [cúspide](cuspide.md) implica que el incremento de $\Psi^q(n)$ se anula salvo si $D_{i-1}<n<D_i$. En particular se preservan los valores en todos los niveles de $\mathcal D$, incluso si hay lotes vacíos. Al retroceder sólo hay que ordenar el antiguo lote de partida con los ceros primero. Esto da la otra identidad. La trasposición también se comprueba en cada tramo de niveles cuyos extremos son comunes a las dos particiones,
$$
    \max_n(\Psi^q(n)-\Phi^l(n))
           =\max_n((\Psi^q)'(n)-(\Phi^l)'(n)),
$$
con ambos máximos sobre ese tramo. En efecto se puede quitar $V_{\mathcal D}$ contra $\Phi^l=U_{\mathcal D}\Phi^l$ y luego poner $U_{\mathcal D'}$ contra $(\Psi^q)'=V_{\mathcal D'}(\Psi^q)'$ usando (TrasponerLista).

La suma de los incrementos de $\Phi^l(n)$ sobre todos los niveles en una marca es
$$
            \big((\eta_i^s)^+-(\eta_i^l)^+\big)\,
                                (\eta_{i+1}^l-\eta_{i+1}^r)
$$
por la cuenta de transposiciones adyacentes al ordenar el lote de llegada. Por [A] (Ad) su media en una inserción ordinaria es
$$
       (s-r)\,d_l,\qquad
       d_l=\frac{s-l}{s-r}v(r)+\frac{l-r}{s-r}v(s)-v(l).
$$
Es la misma para $\Psi^l$ por (MediaArea). Los tamaños de los lotes y sus instantes provienen del entorno, por lo que estas igualdades de medias no dan tasas autónomas de intercambios de las listas.

## 3. Restringir el intervalo de pendientes

Sea $r\le r'<q<s'\le s$. Se mantiene la misma máscara de pendiente $q$. Sean $\Phi_*^l$ para $l\in[r',s']$ y $\Psi_*^q$ las funciones de (DosAlturasColor) usando los directos $r',s'$ y el mismo acoplamiento completo. Los asteriscos en las alturas denotan la restricción y no un sesgo de la ley. Pongamos
$$
       A(n)=\Phi^{r'}(n),\qquad B(n)=\Phi^{s'}(n),\qquad
       K(n)=B(n)-A(n).
$$
Como las listas de unos están anidadas, $K(n)-K(n-1)$ es cero o uno y vale uno precisamente cuando el nivel tiene color directo entre los dos umbrales. En cada sitio $K(D_i)=h_i^{r'}-h_i^{s'}$. En particular $K$ recorre los enteros por las densidades en ambos semiejes. Se cumplen
$$
 \boxed{\begin{aligned}
     \Phi_*^l(K(n))&=\Phi^l(n)-A(n),\\
     \Psi_*^q(K(n))&=\max\left\{\sup_{m\le n}(\Psi^q(m)-A(m)),\
                             K(n)+\sup_{m\ge n}(\Psi^q(m)-B(m))\right\}.
 \end{aligned}}
 \tag{RestringirLista}
$$
Como consecuencia, la lista directa se recorta borrando los niveles fuera del nuevo intervalo. La lista reflejada usa ambos lados de la original, incluso en los cortes interiores.

**Prueba.** La primera igualdad en los niveles $D_i$ es inmediata. En cada lote quedan primero los unos de $\phi^l$ no borrados y después los ceros no borrados, lo que determina el valor en todo el lote. Para la segunda igualdad, fijemos un candidato $i$ de $\Psi^q$ y escribamos $d=D_i$. El supremo en $m\le n$ del primer término se alcanza para este candidato en $m=\min(n,d)$, y el de $m\ge n$ en $m=\max(n,d)$. Si $d\le n$ los dos valores son
$$
                S_i-A(d),\qquad S_i-A(n).
$$
El primero es mayor o igual. Si $d\ge n$ son
$$
      S_i-d+n-A(n),\qquad S_i-B(d)+K(n).
$$
El segundo es mayor o igual porque $B(d)-B(n)\le d-n$. En ambos casos el mayor es
$$
         S_i-A(d)-(K(d)-K(n))^+ .
$$
El supremo en $i$ recupera exactamente la definición de $\Psi_*^q(K(n))$. Esto prueba la identidad y también que borrar primero los umbrales inferiores y luego los superiores, o en sentido inverso, da las mismas listas finales con las mismas anclas. $\square$

### 3.1. Las dos colas

Definamos
$$
 \begin{aligned}
   W^-(n)&=\sup_{m\le n}(\Psi^q(m)-A(m))-\Psi^q(n)+A(n),\\
   W^+(n)&=\sup_{m\ge n}(\Psi^q(m)-B(m))-\Psi^q(n)+B(n).
 \end{aligned}
$$
Son finitas por (RestringirLista). El exceso $\Psi_*^q(K(n))-\Psi^q(n)+A(n)$ es $\max(W^-(n),W^+(n))$. Las ecuaciones exactas son
$$
 \begin{aligned}
    W^-(n)&=(W^-(n-1)+\phi^{r'}_n-\theta^q_n)^+,\\
    W^+(n-1)&=(W^+(n)+\theta^q_n-\phi^{s'}_n)^+ .
 \end{aligned}
 \tag{ColasLista}
$$
Por ejemplo, si $s'=s$, la segunda se anula y en el lugar de un nivel conservado $n$ se lee
$$
     \theta^q_{*,K(n)}
           =\mathbf1_{\{W^-(n-1)=0,\ \theta^q_n=1\}}.
$$
En un nivel borrado la función $\Psi_*^q(K(n))$ no crece. Así estamos leyendo los servicios sobrantes de una cola binaria, omitiendo los índices de llegada. Si $r'=r$, en los niveles conservados se obtiene
$$
      1-\theta^q_{*,K(n)}
           =\mathbf1_{\{W^+(n)=0,\ \theta^q_n=0\}}.
$$
Se usan las fórmulas de los supremos con empates admitidos y la integralidad.

### 3.2. Ley de muestreo

Usamos $\mathbb P_{\rm un}^{r,s}$ de Palm por unidad presente, con nivel distinguido $\alpha$ como en (PalmCuspide). Las leyes de las listas están centradas en ese nivel. Bajo esta ley la probabilidad de que se conserve $\alpha$ es $(s'-r')/(s-r)$. Condicional en conservarlo, la ley conjunta de los datos directos, máscara y listas restringidas, con nivel $K(\alpha)$, es precisamente la de Palm por unidad presente para $r',s'$. En efecto la suma de la definición de Palm en $(D_{-1},D_0]$ restringida a las unidades conservadas recorre una vez cada entero de $(K(D_{-1}),K(D_0)]$. Hay que dividir por la nueva densidad. No se necesita que $K$ sea independiente de la máscara o de las listas. Al variar $\alpha$ en la lista original la ley no cambia si se recientra todo como en [cúspide](cuspide.md) §2.

En particular, si $s'=s$, de (DensidadColor) y del servicio sobrante se obtiene
$$
  \mathbb P_{\rm un}^{r,s}\{W^-(\alpha-1)=0,\
            \phi^{r'}_\alpha=0,\ \theta^q_\alpha=1\}
                        =\frac{q-r'}{s-r}.
$$
Análogamente para $r'=r$,
$$
  \mathbb P_{\rm un}^{r,s}\{W^+(\alpha)=0,\
            \phi^{s'}_\alpha=1,\ \theta^q_\alpha=0\}
                        =\frac{s'-q}{s-r}.
$$
La masa de estos sucesos es el primer momento de los servicios sobrantes. No se identifica su proceso de puntos con una renovación.

## 4. Una cola binaria sobre una lista exterior fija

En (CU) ampliamos un compacto interior de pendientes $K_0$ y elegimos $r,s$ fijos en la ampliación, separados positivamente de $K_0$ por ambos lados. Sean $q\in K_0$, $l=q+\epsilon<s$, $\epsilon>0$ suficientemente pequeño, y tomemos $r'=r$, $s'=l$ en §3. Escribamos $W=W^+$, $\xi_n=\theta_n^q-\phi_n^l$, $\delta=s-r$. La probabilidad de Palm $\mathbb P_*$ por unidad de $(r,s)$ se toma **siempre con la misma densidad exterior $\delta$**, incluso cuando $\epsilon$ tiende a cero. Se cumple
$$
 W(n-1)=(W(n)+\xi_n)^+,\qquad
 \xi_n\in\{-1,0,1\},\qquad
 \mathbb E_*\xi_\alpha=-\epsilon/\delta .
 \tag{ListaFija}
$$
Esto usa (DensidadColor) y la media de $\phi^l$ por la suma de las unidades en el sitio cero. La estacionariedad en el nivel no implica independencia entre $W(n)$ y $\xi_n$.

### 4.1. Comparación exacta con la cola temporal

Pongamos
$$
 \begin{aligned}
 R_i^z&=\sup_{j\ge i}(h_j^z+b_j^q)-h_i^z-b_i^q,\qquad z>q,\\
 L_i^z&=\sup_{j\le i}(h_j^z+b_j^q)-h_i^z-b_i^q,\qquad z<q.
 \end{aligned}
$$
El superíndice distingue la segunda cantidad del número $L_i$ de unidades. Por (RestringirLista) o (CorteDual) a la derecha,
$$
   \boxed{\quad W(D_i)=\big[R_i^l-\max(L_i^r,R_i^s)\big]^+.\quad}
 \tag{DescontarExtremos}
$$
En efecto $\Psi^q(D_i)-\Phi^l(D_i)=h_i^l+b_i^q+\max(L_i^r,R_i^s)$. Al pasar al supremo en los niveles $\ge D_i$, además de este candidato se admiten las alturas $h_j^l+b_j^q$ de $j\ge i$. Los sitios menores con el mismo nivel $D_i$ ya están entre los competidores de la primera expresión. Esto demuestra la igualdad.

Para el contenido $Q_i$ de (ColaOrdinaria) en [cola independiente](cola_independiente.md) §1 con directo $l$ y reflejado $q$,
$$
 R_i^l=(Q_i+a_{i+1}^q-b_i^q)^+,\qquad
 0\le Q_i-W(D_i)\le |a_{i+1}^q-a_i^q|+L_i^r+R_i^s .
 \tag{CostoExterior}
$$
El mayorante tiene momentos de todo orden fijo uniformes en $q,\epsilon$ porque las separaciones exteriores están acotadas por debajo. Se aplica [F] (EspP) con una potencia previa de [G] (Pol), control del máximo por encadenamiento y suma de coronas como en la prueba de (TallaOrdinaria), también con el semieje invertido.

### 4.2. Equivalencia y covarianza

Para $2<p\le3$, $\lambda=2/(p-1)$, la potencia $p$ de presión equivale a cada una de
$$
 \boxed{\begin{aligned}
 &\lim_{A\to\infty}\limsup_{\epsilon\downarrow0}
       \sup_{q\in K_0}\mathbb P_*\{W(\alpha)>A\epsilon^{-\lambda}\}=0,\\
 &\mathbb E_* W(\alpha)\le C_{K_0,r,s}\epsilon^{-\lambda}.
 \end{aligned}}
 \tag{ColaBinariaExterior}
$$
Como en (TallaOrdinaria), el enunciado se pide en cada compacto y se permite ampliarlo con margen. Se puede fijar $r,s$ para todo el compacto en cada aplicación. La potencia implica la misma cota para cualquier norma de orden fijo.

**Prueba.** Por (ListaFija), $|W(n)-W(n-1)|\le1$. Para $D_{-1}<n\le D_0$ se tiene $W(n)\le Q_0+L_0$, con los datos ordinarios. Al pasar a Palm se multiplica por $L_0/\delta$, que tiene todos los momentos uniformes con los exteriores fijos. Por Hölder y (TallaOrdinaria) se obtiene la cota de cualquier norma bajo la potencia. También da los momentos finitos para cada $\epsilon$ fijo usando [G] (Pol).

Para volver desde el ajuste basta tener una unidad de la lista **exterior** en los primeros $N$ sitios, con $N$ grande fijo. La probabilidad de que no exista tiende a cero al aumentar $N$ por la densidad $\delta$ determinista, con ley independiente de $q,\epsilon$. Si existe, elijamos un índice $1\le i\le N$ con $L_i>0$. Para todo $u>0$,
$$
 \mathbb P\{\exists\,1\le i\le N:L_i>0,\ W(D_i)>u\}
       \le N\delta\,\mathbb P_*\{W(\alpha)>u\}
$$
por sumar en todas las unidades y trasladar. La diferencia de $Q_i$ y $W(D_i)$ está controlada por (CostoExterior), y la de $Q_0$ y $Q_i$ por la suma de módulos de gradientes locales hasta $N+1$, por (AlternarOrdinaria). Para cada $N$ fijo esos costos máximos se anulan en probabilidad al multiplicar por $\epsilon^\lambda$, uniformemente. Primero se fija $N$ según el error deseado, después el umbral $A$ de (ColaBinariaExterior), y finalmente se deja bajar $\epsilon$. Resulta el ajuste de $Q_0$ requerido en (TallaOrdinaria). La equivalencia de la potencia tres con (Objetivo) se usa como en [objetivo](objetivo.md) §54.1. $\square$

La estacionariedad del cuadrado en (ListaFija) y la segunda igualdad de servicios sobrantes de §3.2 dan
$$
    \frac{\epsilon}{\delta}\,\mathbb E_* W(\alpha)
       = \mathbb P_*\{\xi_\alpha=1\}
               +\operatorname{Cov}_*(\xi_\alpha,W(\alpha)).
 \tag{CovBinaria}
$$
En efecto, al cuadrar se descuenta una unidad en $\{W(\alpha)=0,\xi_\alpha=-1\}$, de probabilidad $\epsilon/\delta$, y $\mathbb E_*\xi_\alpha^2-\epsilon/\delta=2\mathbb P_*\{\xi_\alpha=1\}$. En particular basta y es necesaria una cota superior uniforme de esta covarianza para (Objetivo). La forma es análoga a [I] (IdCovDos), con incrementos acotados por uno y ley de observación fija en la lista exterior. Los controles anteriores no prueban esa cota.

## 5. Emparejar los colores con las posiciones de la otra lista

Mantenemos la lista exterior de §4 y fijamos $q$. Para cada umbral de un conjunto numerable denso de $(r,s)$ se toman los directos con los mismos relojes. La anidación de las listas permite definir
$$
        C_n=\inf(\{l:\phi^l_n=1\}\cup\{s\})
$$
donde en el ínfimo se usa el conjunto denso. Bajo Palm $C_\alpha$ es uniforme en $[r,s]$ por la media de $\phi^l$. Para cualquier número numerable de umbrales adicionales prefijados podemos tomar $\phi^l_n=\mathbf1_{\{C_n\le l\}}$ simultáneamente casi seguramente, por orden y la continuidad de la marginal. Se puede pasar de Palm a todos los niveles de la observación ordinaria sumando en cada sitio y usando numerabilidad. No se supone que colores de índices distintos sean diferentes.

### 5.1. Una permutación con prioridades

De derecha a izquierda, en cada nivel $n$ llega una unidad si $C_n>q$ y se ofrece un servicio si $\theta_n^q=0$. En cada servicio se toma la unidad pendiente de mayor color, admitiendo la llegada en ese mismo nivel. Para empates usamos la de mayor índice de llegada. En la otra dirección simétrica, de izquierda a derecha llegan las unidades con $C_n<q$, hay servicio si $\theta_n^q=1$ y se toma primero el menor color, desempatando con el menor índice de llegada. Se obtiene así una biyección $P_q$ de los niveles sobre sí mismos, donde $P_q(n)$ es el nivel del servicio de la llegada $n$. En particular
$$
    C_n>q\ \Longrightarrow\ P_q(n)\le n,\qquad
    C_n<q\ \Longrightarrow\ P_q(n)\ge n .
$$
La regla se formula mediante colas estables truncadas, pues los dos sistemas con todos sus colores tienen oferta y demanda de igual densidad.

**Construcción.** Para $l>q$ procesamos sólo las unidades de color $>l$. El inventario al terminar el nivel $n+1$, es decir, justo antes del $n$, es $W(n;l)=W^+(n)$ de §4. El servicio sin usar en $n$ tiene indicador
$$
       O_n(l)=\mathbf1_{\{\theta_n^q=0,\ C_n\le l,\ W(n;l)=0\}} .
$$
Hay servicios sin usar arbitrariamente lejos a ambos lados. Para verlo, las dos listas tienen densidades deterministas en ambos semiejes. Para $\phi^l$ esto resulta de $\Phi^l(D_i)=A_i^l$ y para $\theta^q$ de
$$
       \Psi^q(D_i)=h_i^r+b_i^q+\max(L_i^r,R_i^s) .
$$
Los restos en los puntos $i$ son $o(|i|)$ casi seguramente por sus momentos a separaciones fijas. Se tiene $D_i/i\to\delta$, y entre cortes consecutivos basta que $L_i=o(|i|)$ y que las alturas sean uno-Lipschitz. Estas leyes fuertes pasan a Palm por absoluta continuidad en los datos de los dos perfiles y la máscara antes de elegir el nivel. También $W(n;l)/|n|\to0$ en ambos extremos por sus momentos de orden dos bajo Palm y la estacionariedad en el nivel. Alternativamente en los sitios ordinarios se usa (CostoExterior) y se interpola en los lotes. La ecuación de Lindley da
$$
          O_n(l)=W(n-1;l)-W(n;l)+\phi_n^l-\theta_n^q .
$$
Por tanto la densidad de estos servicios es $(l-q)/\delta>0$ en ambos semiejes.

El contenido queda vacío en cada servicio sin usar. Entre dos de ellos se realiza el algoritmo finito de prioridad descrito. Si se baja el umbral $l$ a $l'>q$, los servicios no usados por la lista ampliada son también servicios no usados por la anterior, por el orden de las cargas. Empezando en cualquiera de los nuevos vacíos, la lista de pendientes de color $>l$ se procesa exactamente igual en ambas, por prioridad y el desempate fijo. Así al bajar $l$ por una sucesión hasta $q$ queda definido el servicio de cada unidad con $C_n>q$, y diferentes unidades tienen diferentes servicios. Ninguna oferta $\theta_n^q=0$ se pierde en el límite, pues la probabilidad de no usarla bajo Palm tiende a cero por §3.2. La afirmación simultánea en todos los índices se deduce de la estación en el nivel y en la ley ordinaria por suma sobre los sitios. Las unidades con $C_n<q$ se tratan igual, procesando primero sólo $C_n<l$ con $l<q$, usando $W^-$ y la otra identidad de §3.2. Esto completa la construcción.

Para cualquier umbral $l>q$ fijado de antemano,
$$
 \boxed{\quad W(n;l)=
     \#\{j>n:C_j>l,\ P_q(j)\le n\} .\quad}
 \tag{CruzandoLista}
$$
En efecto, los elementos de la cola truncada antes de procesar $n$ son precisamente esos. Se puede incluir $l$ en la lista de umbrales usada al construir $P_q$. En particular no se escogieron servicios para niveles individuales a posteriori de conocer su espera.

### 5.2. Distancia bajo Palm de un intervalo de colores

Para $\epsilon>0$ pequeño sea $\mathbb P_\epsilon$ la ley $\mathbb P_*$ condicionada a $q+\epsilon<C_\alpha\le q+2\epsilon$ y sea
$$
             D=\alpha-P_q(\alpha)\ge0 .
$$
Se mide distancia en **niveles de la lista exterior**. En un corte ordinario esta ley equivale a sumar en las unidades del sitio cero de color en $(q+\epsilon,q+2\epsilon]$ y dividir por $\epsilon$, por §3.2. Es una ley por unidad presente, independiente de toda selección por transferencia o por tiempo de servicio.

El transporte de las unidades a los cortes cruzados da
$$
 \boxed{\qquad
 \frac{\epsilon}{\delta}\mathbb E_\epsilon D=
          \mathbb E_*[W(\alpha;q+\epsilon)-W(\alpha;q+2\epsilon)].
       \qquad}
 \tag{CostoTransporteLista}
$$
Para probarlo se resta (CruzandoLista) a los dos umbrales, se usa Tonelli para sumar en $j-\alpha=k\ge1$ y se traslada el nivel distinguido en $k$. El costo resultante es la suma de las probabilidades de $D\ge k$ bajo $\mathbb P_\epsilon$ por la fracción de unidades elegibles.

**Teorema bajo (CU).** Con los compactos y las pendientes de §4, para $2<p\le3$, $\gamma=(p+1)/(p-1)$, la potencia $p$ equivale a cada una de las dos condiciones siguientes, con uniformidad local,
$$
 \boxed{\begin{aligned}
      \mathbb E_\epsilon D&\le C_{K_0,r,s}\epsilon^{-\gamma},\\
 \lim_{A\to\infty}\limsup_{\epsilon\downarrow0}\sup_{q\in K_0}
       \mathbb P_\epsilon(D>A\epsilon^{-\gamma})&=0 .
 \end{aligned}}
 \tag{AjusteTransporteLista}
$$
La necesidad de la primera condición sigue de (CostoTransporteLista) y §4.2 con $\lambda=\gamma-1$. Implica la segunda. La primera por sí sola da también la vuelta por telescopía de los costos diádicos hasta una separación fija con los momentos de §4. Damos la suficiencia del ajuste sin utilizar integrabilidad uniforme de las distancias normalizadas.

### 5.3. Conservación de las unidades de una ventana en un fallo

Supongamos un fallo de potencia. Tomamos el récord de [I] §7.1 con pendiente $\rho$, escalas $H,R$ y $d=H/R\to0$, $R d^\gamma\to\infty$. En [objetivo](objetivo.md) §58.2 y [retraso de una etiqueta](retraso_etiqueta.md) §4.1 se usan las siguientes dos estimaciones. Hay $a,z,\pi>0$ fijos y un sitio determinista $m\asymp R$ tales que para $q=\rho-ad$,
$$
 \mathbb P\{h_m^\rho+b_m^q-h_0^\rho-b_0^q\ge zH\}\ge\pi,\qquad
 \mathbb P\{R_0^{q+B d}>zH/4\}\le\pi/4
 \tag{DosCargasLista}
$$
para $B=2^k a$ suficientemente grande fijo y después el récord avanzado. Recordamos las verificaciones. En la primera estimación se conserva el sitio de la señal de §58.2 y se usa $b_m^q\ge a_m^q$. El costo de $b_0^q-a_0^q$ tiene primera norma acotada. En la segunda, hasta $uR$ con $u>0$ fijo pequeño, la oscilación centrada de ambos perfiles cuesta $C\sqrt u H+O(1)$ en segunda norma por [I] (EspBi) a radio $2uR$ y (EscBi). Se toma $u$ pequeño según $\pi,z$. En cada corona de $yR$ a $2yR$, $y=2^j u$, se tiene segunda norma a lo sumo $C(1+y^{2/3})H+O(1)$. El costo de la deriva es $B y H$. Se suman los errores de Markov, eligiendo después $B$ grande. Los gradientes de la máscara para los vecinos están incluidos en los máximos espaciales por ampliación del radio. Las pendientes se mantienen en el margen del récord y en una ampliación de $K_0$, y si hace falta se fijan $r,s$ más alejadas al comienzo.

En el acoplamiento directo completo y con esa máscara, en el sitio ordinario cero, por (CostoExterior) y la expresión exacta para $\Psi^q(D_i)$, con probabilidad al menos $\pi/2$ se cumplen
$$
 \begin{aligned}
   &\sum_{D_0<n\le D_m}(\theta_n^q-\phi_n^\rho)
     = (\Psi^q-\Phi^\rho)(D_m)-(\Psi^q-\Phi^\rho)(D_0)
                                      \ge 3zH/4,\\
   & W(D_0;q+B d)\le zH/4.
 \end{aligned}
$$
En la primera desigualdad se resta sólo el resto $\max(L_0^r,R_0^s)$ en el punto inicial, de primera norma uniformemente acotada, y se descarta el del punto final que es no negativo. La suma es la diferencia entre las llegadas con $C_n>\rho$ y los servicios $\theta^q_n=0$ en esa ventana. Aunque todas las ofertas se hubiesen usado para llegadas de esa misma ventana, quedarían al menos $3zH/4$ llegadas de allí destinadas a índices $\le D_0$. Las de color $>q+B d$ son a lo sumo el segundo inventario por (CruzandoLista). Por consiguiente al menos $zH/2$ colores de $(\rho,q+B d]$ procedentes de los sitios $1,\ldots,m$ cruzan el corte $D_0$.

Pongamos $m_0=\lfloor bR\rfloor$ con $b>0$ fijo tan pequeño que $m_0<m$ y $(B-a)b\le z\pi/32$. En los sitios $1,\ldots,m_0$ el número esperado de unidades de esa franja de colores es $(B-a) d m_0\le z\pi H/32$. Por Markov, con costo a lo sumo $\pi/8$ se puede excluir que haya más de $zH/4$. Además $D_{m_0}-D_0\ge \delta bR/2$ salvo $o(1)$ por la ley fuerte de la lista exterior fija. Así con probabilidad $\ge\pi/4$ al menos $zH/4$ de las unidades de los primeros $m$ sitios tienen color en $(q+ad,q+B d]$ y desplazamiento de emparejamiento en niveles $\ge\delta b R/2$.

Tomando esperanzas en los datos ordinarios y sumando primero por sitios y luego por las $k$ bandas diádicas de colores,
$$
       m\sum_{j=0}^{k-1} 2^j a d\
          \mathbb P_{2^j a d}\{D\ge\delta b R/2\}
                             \ \ge\ z\pi H/16 .
$$
El factor $m(B-a)d$ es de orden $H$ con constantes fijas. Alguna de esas probabilidades queda separada de cero en el récord, aunque la banda pueda variar con su índice. La elección de la banda se hace en probabilidades ordinarias, antes de observar las muestras. Como $R(2^j a d)^\gamma\to\infty$ uniformemente en esa lista finita, se contradice el ajuste. Esto concluye la equivalencia y el retorno a (Objetivo) para $\gamma=2$ usa [I] (Vacio). $\square$

## 6. Basta un color de media un medio a separación macroscópica

**Resultado bajo (CU).** Se puede retirar toda máscara en otro criterio y usar sólo la lista directa partida por su pendiente central. Las tres pendientes de un ensayo están separadas por una constante, uniforme al crecer el bloque de observación. En particular el nuevo criterio tampoco involucra una rareza impuesta a la distribución de un color individual.

Sea $2<p\le3$ y $\nu=2/(p+1)$. En un compacto $K_1$ interior se toma $a_0>0$ fijo suficientemente pequeño para que $K_1+[-3a_0,3a_0]$ siga en el abierto. Para $x\in K_1$, $a\in[a_0,2a_0]$ usamos la lista de pendientes
$$
                 r=x-a,\qquad l=x,\qquad s=x+a .
$$
Se observa el color $\phi^x$ bajo Palm por unidad de $(r,s)$, con nivel distinguido $\alpha$. Es la lista de [A] (Ad) con las clases bajas escritas primero en cada lote. La marginal de un color es Bernoulli de parámetro $1/2$. Definimos
$$
                 B_m(x,a)=\sum_{j=1}^m(\phi^x_{\alpha+j}-1/2).
$$

**Teorema.** La potencia $p$ de presión equivale a
$$
  \boxed{\displaystyle
     \lim_{A\to\infty}\limsup_{m\to\infty}
     \ \sup_{\substack{x\in K_1\\a_0\le a\le2a_0}}
           \mathbb P_{\rm un}^{x-a,x+a}
             \{|B_m(x,a)|> A m^\nu\}=0 .}
 \tag{ColorMedio}
$$
El criterio se pide en cada compacto interior para anchos $a_0>0$ arbitrariamente pequeños fijos. No se pide uniformidad en $a_0$ al reducirlo. El intervalo de anchos fijos se puede sustituir por cualquier intervalo cerrado de longitud positiva, interior a los anchos admitidos y suficientemente pequeño para que la primera ampliación usada abajo quepa dentro del compacto donde se tiene el criterio. Para la necesidad se obtiene la cota en cualquier norma fija de orden finito. La suficiencia sólo necesita ajuste. En el caso crítico $\nu=1/2$.

### 6.1. Necesidad

Usamos (EspP) de [F] con la potencia $p$ y la ampliación correspondiente. En origen ordinario, para $N$ sitios los máximos de los módulos de las sumas iniciales centradas de cada uno de los tres gradientes tienen norma $O_b(N^\nu)$ para cada $b$ fijo. Se usa el encadenamiento de [colores de la cúspide](colores_cuspide.md) §3.1. Por resta, lo mismo vale para los procesos
$$
    D_i-D_0-2ai,\qquad
      \Phi^x(D_i)-\Phi^x(D_0)-ai \qquad(0\le i\le N).
$$
Sea $F(n)=\Phi^x(n)-n/2$, que es $1/2$-Lipschitz. Para $N=\lceil m/(2a)\rceil$ resulta
$$
 \left\|\max_{D_0\le n\le D_N+m}|F(n)-F(D_0)|\right\|_b\le C_b m^\nu .
$$
En efecto, se aproxima $n-D_0$ por $2ai$, $0\le i\le2N$, con error a lo sumo $2a+|D_N-D_0-2aN|$, y de ahí por $D_i-D_0$. Se usa la estimación de máximos hasta $2N$. La suma de Palm en las unidades de los primeros $N$ sitios, dividida por $2aN$, da para el momento de orden $b$ de $B_m$ la cota
$$
       \frac{1}{2aN}\,\mathbb E\!\left[(D_N-D_0)
           \left(2\max_{D_0\le n\le D_N+m}|F(n)-F(D_0)|\right)^b\right]
                 \le C_b m^{b\nu}
$$
por Cauchy y el mismo control al orden $2b$. Esto prueba la necesidad.

### 6.2. Traslado de un ajuste con dos extremos aleatorios

Escribimos $S_{i,j}(u)=h_i^u-h_j^u=\sum_{k=i+1}^j\eta_k^u$. Para $N\to\infty$ elegimos $I,J$ enteros independientes uniformes respectivamente en $[0,N/4]$ y $[3N/4,N]$, independientes de todos los datos de OSBD. De (ColorMedio) se sigue el ajuste uniforme en origen ordinario de
$$
 \frac{1}{N^\nu}
  \left(S_{I,J}(x)-\frac{S_{I,J}(x-a)+S_{I,J}(x+a)}2\right)
        =\frac{F(D_J)-F(D_I)}{N^\nu} .
 \tag{DosExtremosColor}
$$
El paso no es una evaluación de (ColorMedio) en la longitud aleatoria $D_J-D_I$.

En efecto, en cada sitio $i$ definimos $H_i=\min\{h\ge1:L_{i+h}>0\}$. Por (EspP) a la potencia previa de [G] (Pol), $\sup_{x,a}\mathbb P(H_i>b)\to0$ al crecer $b$. Basta acotar la probabilidad de que la suma de $b$ incrementos de $D$ se aparte de su media $2ab$ en al menos $2a_0 b$. Desechamos $H_I>b$ o $H_J>b$ y $D_N-D_0>C N$, con probabilidad que se hace arbitrariamente pequeña eligiendo $b,C$ grandes fijos. En el último caso basta Markov.

Para los pares de extremos restantes, $D_I+1$ es una unidad de un sitio en $[1,N+b]$ y lo mismo vale para $D_J+1$. Para cada unidad hay a lo sumo $b$ extremos que le dan origen, pues el sitio de la unidad debe ser uno de sus $b$ sucesores inmediatos. Cambiar ambos niveles a los de esas unidades cuesta a lo sumo uno en la diferencia. Así para $A N^\nu\ge2$ la probabilidad restante de un exceso de $A N^\nu$ en módulo se acota por
$$
   \frac{C_1 b^2}{N^2}\,
   \mathbb E\sum_{i=1}^{N+b}\ \sum_{D_{i-1}<\alpha\le D_i}
         \sum_{m=1}^{\lfloor C N\rfloor}
    \mathbf1_{\{|F(\alpha+m)-F(\alpha)|>A N^\nu/2\}}.
$$
Longitud cero no contribuye. La suma de sitios y unidades cuesta $2a(N+b)$ por la regla de Palm, quedando la suma en $m$ de las probabilidades bajo esa ley. Como $N^\nu\ge C^{-\nu}m^\nu$, (ColorMedio) las hace uniformemente pequeñas para $A$ grande fijo y todos los $m$ suficientemente grandes. La parte finita de longitudes chicas desaparece al dividir por $N$. Esto prueba (DosExtremosColor).

### 6.3. Multiplicar por cuatro la separación de una ventana

Supongamos (ColorMedio) pero que falla la potencia. Tomamos el récord de [I] §7 con pendiente $\rho$, $H,R,d=H/R$ y $H/R^\nu\to\infty$. Usamos [I] (Hueco), que también se obtiene por [auditoría del vacío](auditoria_vacio.md) en su versión geométrica. En la versión de [I] hay constantes $\lambda,h,\pi>0$ fijas tales que con $d_1=\lambda d$, $N=\lfloor hR\rfloor$,
$$
             \mathbb P\{J_{d_1}(\rho)>N\}\ge\pi .
 \tag{VacioInicialColor}
$$
El compacto donde se pide (ColorMedio) se toma previamente con margen respecto del compacto de selección del récord y $a_0$ suficientemente pequeño para admitir los centros que siguen. Por ejemplo, basta admitir centros hasta $2a_0$ a la derecha de todo ese compacto. El orden de elección de los compactos se precisa en §6.4.

Para los dos extremos aleatorios de §6.2 abreviamos $S(u)=S_{I,J}(u)$. Fijamos $a$ en el interior de $[a_0,2a_0]$. Definimos
$$
            E(x,w)=2S(x)-S(x-w)-S(x+w).
$$
Por (DosExtremosColor), $E(x,w)=o_{\mathbb P}(H)$ para los centros y anchos permitidos en el récord avanzado. Para $e$ de la forma $4^j d_1$ con $j\ge0$ fijo se aplica simultáneamente a cuatro ternas en los mismos relojes y con los **mismos** $I,J$. Restar en los dos centros correspondientes da
$$
 \begin{aligned}
 E(\rho+e,a+e)-E(\rho,a)
    &=2\big(S(\rho+e)-S(\rho)\big)
            -\big(S(\rho+a+2e)-S(\rho+a)\big),\\
 E(\rho+a+2e,a-2e)-E(\rho+a,a)
    &=2\big(S(\rho+a+2e)-S(\rho+a)\big)
            -\big(S(\rho+4e)-S(\rho)\big).
 \end{aligned}
$$
Así se retorna al centro inicial y se obtiene
$$
 S(\rho+4e)-S(\rho)=4\big(S(\rho+e)-S(\rho)\big)+o_{\mathbb P}(H).
 \tag{CuadruplicarColor}
$$
Estas relaciones se establecen en la ley ordinaria y no requieren una afirmación de independencia entre ternas ni condicionar la estimación de Palm en una ventana vacía.

En (VacioInicialColor) se anula $S(\rho+d_1)-S(\rho)$ para todos los extremos del ensayo. Por iteración en una cantidad fija $k$ de pasos, para cualquier $z>0$ fijo,
$$
       \mathbb P\left\{S(\rho+4^k d_1)-S(\rho)\le zH\right\}
                           \ge \pi-o(1).
$$
Sin embargo $J-I\ge N/2$, y uniformemente en los extremos admisibles, por (EspBi) y suma en un número acotado de tramos si hace falta,
$$
     \big\| S(\rho+4^k d_1)-S(\rho)-4^k d_1(J-I)\big\|_2
               \le C_h H .
$$
La constante es independiente de $k$ para el récord suficientemente avanzado según el $k$ fijo, pues la ventana de pendientes de (EspBi) admite cualquier múltiplo fijo de $d$. Con $z=1$ se elige $k$ grande fijo según $C_h,\lambda,h,\pi$, antes de avanzar en la sucesión, para que la probabilidad anterior sea a lo sumo $\pi/2$. La contradicción prueba la suficiencia.

### 6.4. Margen para los centros

Para clarificar el requisito sobre los compactos, una formulación sin ambigüedad es la siguiente. Dado un compacto de selección $K_0$ con una ampliación interior, basta **un solo** $a_0>0$ con $K_0+[-4a_0,5a_0]$ interior, exigiendo (ColorMedio) en $K_1=K_0+[0,2a_0]$ y los anchos $[a_0,2a_0]$. Se usa §6.3 para los fallos con centros de récord en $K_0$. La necesidad se mantiene con todos esos anchos. Para el enunciado sobre cada compacto $K_1$ se toma $K_1$ con margen antes de pedir el criterio y se exige que la elección de $a_0$ respete también ese margen. No se concluye de una prueba para un único centro ni para un único ancho sin perturbaciones.

En particular, en el extremo la cota a demostrar es el ajuste de las sumas de una lista binaria centrada, con los tres parámetros exteriores fijos en intervalos macroscópicos. El paso de la potencia tres a (Objetivo) es el de [I] (Vacio). La estimación independiente de (ColorMedio) sigue pendiente.

## 7. Los colores como velocidades retrospectivas de una permutación

**Resultado bajo (CU).** Se puede reconstruir el color directo en el corte cero usando las discrepancias de las dos pendientes exteriores en los cortes y las marcas del pasado, sin hacer evolucionar el equilibrio del color intermedio. Damos primero la identidad determinista para una losa finita. Sirve también para formular el criterio de §8 en origen ordinario.

### 7.1. El núcleo de rangos en tiempo finito

Conservamos un par fijo $r<s$, la lista de niveles enteros de §§1–2 y las anclas sin recentrar en el transcurso del tiempo. Añadimos el tiempo en subíndice o entre paréntesis. En el tiempo $-T$ se asigna un **nombre** distinto a cada unidad. En el sitio $i$ los nombres son los enteros de $(D_{i-1}(-T),D_i(-T)]$. Los nombres se escriben en orden decreciente al leer ese lote en niveles crecientes. En cada marca se transfiere el sufijo de §2 y se reordena el lote de llegada de nuevo con los nombres mayores a la izquierda. Por tanto el nombre menor es el de mayor prioridad para la transmisión. Cada unidad de un sitio inicial tiene prioridad sobre las de sitios inicialmente a su derecha.

Denotemos por $\tau_T(n)$ el nombre de la unidad que queda en el nivel $n$ en el tiempo cero. Es una permutación de los enteros. En efecto, el destino de cualquier unidad está bien definido porque sus avances quedan acotados por la cadena que sigue la primera oportunidad de transferencia en cada fila. Para recuperar una lista en una fila terminal fija basta retroceder hasta los sitios iniciales en su cono de Poisson, añadiendo la fila vecina para la frontera. Con ello se reconstruye por una cantidad finita de operaciones y no se repite ningún nombre. Se toma la intersección numerable para las filas y unidades. Pongamos
$$
   Z_T(n)=\min\{i:D_i(-T)\ge\tau_T(n)\},\qquad
   \mathcal R_T(n,k)=\#\{j\le n:\tau_T(j)>k\}.
$$
La segunda cantidad es finita. Si $n$ está en la fila $i$ final, todos los nombres con nivel final $\le n$ son a lo sumo $D_i(-T)$ por el sentido del movimiento. $Z_T(n)$ es la fila inicial, que no cambia al modificar las anclas. El nombre sí se desplaza si se corre el origen de las etiquetas.

Sea $w^k$ la altura directa de entrada
$$
    w_i^k(-T)=\min(h_i^r(-T),h_i^s(-T)+k)
$$
evolucionada por las mismas marcas. Para $r<l<s$ tenemos
$$
 \boxed{\begin{aligned}
 \mathcal R_T(D_i(0),k)&=h_i^r(0)-w_i^k(0),\\
 \Phi_0^l(n)&=\min_{k\in\mathbb Z}
                  \left\{\Phi_{-T}^l(k)+\mathcal R_T(n,k)\right\}.
 \end{aligned}}
 \tag{NucleoNombres}
$$
La primera igualdad vale inicialmente porque la cuenta hasta la fila $i$ es $(D_i(-T)-k)^+$. En cada lote el indicador del nombre mayor que $k$ tiene los unos primero. Sus cuentas evolucionan por (OrdenarLotes) para el perfil intermedio $w^k$. Esta prueba es local en cada operación aunque la cuenta se haya escrito en un semieje. En efecto en la frontera que se desplaza se resta la cantidad del sufijo transmitido y las demás cuentas en las fronteras no cambian.

Para la segunda igualdad, al inicio se tiene
$$
      h_i^l(-T)=\sup_k\{w_i^k(-T)-\Phi_{-T}^l(k)\}.
$$
Se usa la propiedad uno-Lipschitz no decreciente de $\Phi^l$, con igualdad para $k=D_i(-T)$. El supremo se propaga por la evolución de máximos, que conmuta con la suma de constantes. Para cada destino $i$ se logra con $k=D_z(-T)$ si $z$ es **cualquier origen óptimo** hacia $i$ para el equilibrio $h^l$. Restar de $h_i^r(0)$ da la segunda igualdad de (NucleoNombres) para $n=D_i(0)$. En el lote cerrado $[D_{i-1}(0),D_i(0)]$ cada función de $n$ a la derecha sigue la primera fórmula de §1, con mínimo de dos términos, pues sus incrementos están ordenados. Intercambiar los mínimos demuestra la igualdad en todo el lote, y para un minimizador se puede usar una de esas dos filas y un origen óptimo hacia ella. $\square$

### 7.2. Dos desigualdades deterministas

Para un destino $i$ escribimos $z_i^{l,-},z_i^{l,+}$ para los orígenes óptimos mínimo y máximo desde $h^l(-T)$. Son no decrecientes en $i$. En efecto, si dos caminos óptimos hacia destinos distintos tienen orígenes en orden inverso, se tocan y se pueden intercambiar las continuaciones. La suma de premios no cambia y ambos nuevos caminos han de ser óptimos. También se sigue de propagar las dos listas de antecesores extremos marca a marca.

En el lote final $D_{i-1}(0)<n\le D_i(0)$ se tiene
$$
 \boxed{\begin{aligned}
      \phi_n^l=1&\quad\Longrightarrow\quad Z_T(n)> z_{i-1}^{l,-},\\
      \phi_n^l=0&\quad\Longrightarrow\quad Z_T(n)\le z_i^{l,+}.
 \end{aligned}}
 \tag{OrigenNombre}
$$
Para el primer caso usamos un minimizador $k$ de (NucleoNombres) en $n-1$ obtenido de una de las dos filas, $i-1,i$. El aumento de $\Phi_0^l$ es a lo sumo $\mathcal R_T(n,k)-\mathcal R_T(n-1,k)=\mathbf1_{\{\tau_T(n)>k\}}$. Si vale uno resulta $\tau_T(n)>k=D_z(-T)$ con $z\ge z_{i-1}^{l,-}$. Para el segundo caso usamos en cambio el minimizador de $n$, que da una cota inferior del aumento, y $z\le z_i^{l,+}$. Esto permite empates y lotes vacíos en las dos fronteras.

### 7.3. Ley fuerte para un nombre visto desde el presente

En el acoplamiento bilateral de (CU), para los horizontes enteros $T$ y todos los niveles finales $n$, casi seguramente,
$$
 \boxed{\qquad
       -\frac{Z_T(n)}{T}\longrightarrow c_{C_n}=v'(C_n),
       \qquad
       \frac{\tau_T(n)-n}{T}\longrightarrow
         v(s)-v(r)-(s-r)c_{C_n}.
        \qquad}
 \tag{VelocidadNombre}
$$
No se sigue una misma partícula a lo largo de los horizontes. En cada uno se vuelve a iniciar la permutación con los nombres ordenados por fila de procedencia.

**Prueba.** Por [G] (Pol) tomamos $2<p_0<3$ localmente admisible en un compacto que contenga $[r,s]$ con margen. Para cada destino fijo y cada pendiente $l$ de un conjunto denso numerable de $(r,s)$, por [G] (OriM) los dos orígenes óptimos divididos por $T$ tienden casi seguramente a $-c_l$. Basta Borel–Cantelli con las cotas de orden arbitrario a radio $T^{(p_0+1)/(2p_0)}=o(T)$. Las afirmaciones se tienen a la vez para todos los destinos, luego también para las dos filas aleatorias de cada nivel. Por §5 se tiene casi seguramente $r<C_n<s$ en todos los niveles y $\phi_n^l=\mathbf1_{\{C_n\le l\}}$ a los umbrales elegidos. Aplicando (OrigenNombre) por ambos lados y usando continuidad de $v'$ se obtiene el primer límite.

Para el segundo, con anclas en el corte cero, $D_0(-T)/T\to v(s)-v(r)$ por las corrientes bilaterales, o por [I] (TubDos), primera desigualdad para la potencia previa, y [F] (EspP) en la corrección espacial. En este último argumento la norma de cada orden fijo del error sin dividir por $T$ es $O(T^{2/(p_0+1)})$, suficiente para Borel–Cantelli. También
$$
 \max_{|i|\le 2T}|D_i(-T)-D_0(-T)-(s-r)i|=o(T)
$$
casi seguramente por (EspP), la misma potencia previa, estacionariedad y unión sobre esos sitios. Por el primer límite $Z_T(n)$ y su predecesor están en ese rango para todo $T$ suficientemente grande. Como
$D_{Z_T(n)-1}(-T)<\tau_T(n)\le D_{Z_T(n)}(-T)$ resulta la segunda afirmación. Ambos límites pasan a Palm por unidad en el corte final, por la suma de la definición de esa ley. $\square$

En particular, la lista directa de colores en tiempo cero está determinada, casi seguramente, por el historial de los lotes de **una sola pareja exterior**. Para esto sólo importa el orden de $c_l$ y se usa su inyectividad bajo (CU). La identificación casi segura no da por sí misma un error uniforme en el número de niveles que interesa a (Objetivo).

## 8. Dos rectángulos en una losa finita

**Equivalencias bajo (CU).** Dado $2<p\le3$ ponemos
$$
  \gamma=\frac{p+1}{p-1},\qquad
  \xi=\frac{p+1}{2p}=\frac{\gamma}{\gamma+1},\qquad
  T=N^{1/\xi},\qquad N=1,2,\ldots .
$$
Para $x$ en un compacto interior $K$ y $A>0$ fijo, sean
$$
     a=\lfloor-c_x T-A N\rfloor,\qquad
     b=\lceil-c_x T+A N\rceil .
$$
En el primer ensayo, el par exterior $r<s$ se toma fijo con $K$ en el interior de $(r,s)$ y $[r,s]$ interior al abierto de (CU). Sólo se usa este par y el procedimiento de §7.1 con entrada ordinaria en $-T$, independiente de las marcas de la losa. Contamos las unidades
$$
      P_{N,A}(x)=\#\{D_0(0)<n\le D_N(0):a<Z_T(n)\le b\}.
$$
En el segundo ensayo se usan únicamente las marcas ordinarias de la losa. Escribimos $G(j,i)$ para el premio óptimo de $(j,-T)$ a $(i,0)$, que incluye la cobranza del tramo inicial en $j$ y permite quedarse allí hasta la primera transferencia elegida. Es el núcleo de la evolución de alturas directas, con la convención de $H^+$ para los premios con acceso, y $-\infty$ sin acceso. Formamos el rectángulo de [objetivo](objetivo.md) §22.1,
$$
      M_{N,A}(x)=G(a,0)+G(b,N)-G(a,N)-G(b,0).
$$
Si falta algún acceso entre las cuatro esquinas definimos $M_{N,A}(x)=0$ para el ensayo. Para $A$ fijo y $N$ grande todos los desplazamientos son positivos y menores que $(1-\epsilon)T$ con $\epsilon>0$ uniforme, por el compacto y $0<c_x<1$. El fallo de acceso tiene probabilidad $O(e^{-cT})$ por la cadena de primeros avances y la cota de Poisson.

**Teorema.** Son equivalentes la potencia local $p$ de presión y cada una de
$$
 \boxed{\begin{aligned}
       &\lim_{A\to\infty}\limsup_{N\to\infty}\sup_{x\in K}
                     \mathbb P\{P_{N,A}(x)=0\}=0,\\
       &\lim_{A\to\infty}\limsup_{N\to\infty}\sup_{x\in K}
                     \mathbb P\{M_{N,A}(x)=0\}=0 .
 \end{aligned}}
 \tag{RectangulosFinitos}
$$
Las condiciones se piden en cada compacto interior. Para la primera basta un par por compacto. También valen las dos equivalencias exigiendo, para algún $\beta_K>0$ suficientemente pequeño, que se anule el mismo límite con eventos $P_{N,A}(x)<\beta_K A N^2/T$ o $M_{N,A}(x)<\beta_K A N^2/T$. El extremo de interés es $T=N^{3/2}$ y $N^2/T=\sqrt N$. El segundo ensayo no usa entradas de equilibrio ni una ley de Palm.

### 8.1. Comparación con orígenes óptimos

Con todos los accesos, el rectángulo $M$ es no negativo. Dos caminos desde $a,b$ a $N,0$ se tocan y se pueden intercambiar. Además,
$$
 M=0\quad\Longleftrightarrow\quad
 \text{algún óptimo de }a\text{ a }0\text{ se encuentra con algún óptimo de }b\text{ a }N.
 \tag{EncuentroEsquinas}
$$
En un sentido se intercambian esos óptimos obteniendo la cota contraria. En el otro se parte de los dos óptimos cruzados, cuyo intercambio debe dar dos óptimos si hay igualdad. El contacto puede ser en un sitio común sin exigir una marca de cobro conjunta.

Para $l<u$ interiores a $(r,s)$ llamemos $B(l,u)=\sum_{i=1}^N(\eta_i^u-\eta_i^l)$ en tiempo cero. Consideremos dos disposiciones de orígenes, con la notación de §7.2.

1. Si $a\le z_0^{u,-}$ y $z_N^{l,+}\le b$, se tiene
$$
                  P_{N,A}(x)\ge B(l,u),\qquad M_{N,A}(x)\ge B(l,u).
 \tag{EncerrarOrigen}
$$
2. Si $z_N^{u,+}\le a$ y $b\le z_0^{l,-}$, se tiene
$$
                  P_{N,A}(x)\le B(l,u),\qquad M_{N,A}(x)\le B(l,u).
 \tag{ExcluirOrigen}
$$

Las desigualdades para $M$ se formulan cuando hay acceso en las cuatro esquinas. Para $P$, una unidad contribuye a $B(l,u)$ exactamente cuando $\phi_n^u=1$ y $\phi_n^l=0$. En la primera disposición (OrigenNombre) y el orden de los orígenes la colocan en el intervalo de nombres pedido. En la segunda, (OrigenNombre) excluye $\phi_n^u=0$ y $\phi_n^l=1$ para cualquier unidad de ese intervalo en las filas finales $1,\ldots,N$, donde se excluye cada alternativa por separado.

Para $M$ sea $V_y=h_N^y(0)-h_0^y(0)$ y $V(j)=G(j,N)-G(j,0)$. Si $j\le z_0^{y,-}$ entonces $V(j)\le V_y$. En efecto basta cruzar un óptimo de $j$ a $N$ con el óptimo del equilibrio a $0$ desde ese origen. El intercambio da la desigualdad usando el mismo valor inicial del equilibrio en el camino que pasa a terminar en $N$. Si $z_N^{y,+}\le j$ análogamente $V_y\le V(j)$. Restando en cada disposición se obtienen las comparaciones porque $M=V(b)-V(a)$ y $B(l,u)=V_l-V_u$.

### 8.2. La potencia implica ambos ensayos

Por (CU) tomamos $\Gamma$ cota superior de las pendientes secantes de $v'$ en una ampliación. Fijamos $d_*>0$ con $\Gamma d_*\le1/4$, y usamos $l=x-d_* A N/T$, $u=x+d_* A N/T$. Para $A$ grande fijo y después $N$ suficientemente grande, son pendientes del compacto ampliado, interiores a $(r,s)$. Los orígenes medios de referencia $-c_u T$ y $N-c_l T$ están dentro de $[a,b]$ con margen al menos $A N/2$ respecto del borde correspondiente. Por [G] (OriM) a potencia $p$, el fallo de la primera disposición de §8.1 tiene probabilidad $O_q(A^{-q})$ a cualquier orden fijo, pues $T^\xi=N$.

Por otra parte, en la ley ordinaria
$$
   \|B(l,u)-2d_* A N^2/T\|_q\le C_q N^{2/(p+1)}
                           =C_q N^2/T
$$
por [F] (EspP). Se obtiene la cota de probabilidad anterior para el fallo de $B(l,u)\ge d_* A N^2/T$. (EncerrarOrigen) y el control de acceso prueban las dos afirmaciones, también con $\beta_K=d_*$.

### 8.3. Un fallo de potencia deja vacíos ambos rectángulos

Por [I] §§7 y 10 tomamos un récord con (Hueco) en un intervalo de selección interior. Como en §6.3 tenemos constantes fijas $\lambda,h,\pi>0$, centro $\rho$, escalas $H,t,R=\sqrt{tH}$ y $d=H/R=R/t$, con
$$
    e=\lambda d,\quad N=\lfloor hR\rfloor,\qquad
    \mathbb P\{B(\rho,\rho+e)=0\}\ge\pi,\qquad R d^\gamma\to\infty.
$$
Se pide cada ensayo en un compacto con margen respecto de todo el intervalo de selección para incluir $x=\rho+e/2$. En el primer ensayo $r,s$ se eligen con el mismo margen. La disposición que se necesita ahora es la segunda de §8.1 con $l=\rho$ y $u=\rho+e$.

En efecto, el horizonte de los ensayos satisface
$$
      \frac{T}{t}=(h^{1/\xi}+o(1))\,R^{1/\gamma}d\to\infty,\qquad
      \frac{N}{T d}\to0 .
$$
Por [I] (EscBi), para $T\ge t$ el radio $R_T$ **del récord** satisface
$$
                    \frac{R_T}{T d}\le(T/t)^{-1/4}\to0 .
$$
Por (CU) las separaciones $c_u-c_x$ y $c_x-c_l$ son al menos $\kappa e/2$ con $\kappa>0$ fijo. Por ello, para cada $A$ fijo el margen entre $N-c_uT$ y $a$, así como entre $b$ y $-c_l T$, es positivo de orden $T d$. Por [I] (TubBi) los dos orígenes requeridos se apartan de esas referencias en $O_{\mathbb P}(R_T)$, uniforme a lo largo del récord. Se aplica esa estimación sólo en $\rho,\rho+e$, dentro del margen de pendientes de §7.1 de [I], y a duración $T\ge t$. En consecuencia la segunda disposición se da salvo probabilidad $o(1)$.

Por (ExcluirOrigen) cada probabilidad de vacío es al menos $\pi-o(1)$ para todo $A$ fijo. Esto contradice el ensayo correspondiente. No se usó una estimación de localización a escala $N$ en este sentido, pues podría ser precisamente la que falla. La vuelta de la potencia tres a (Objetivo) es [I] (Vacio). $\square$

**Obstáculo.** La prueba de §8.2 que encierra a los orígenes usa la potencia buscada. Con la potencia previa $p_0<3$ el radio a $T=N^{3/2}$ es $T^{(p_0+1)/(2p_0)}\gg N$. Para avanzar a partir de (EncuentroEsquinas) hace falta una estimación independiente de la probabilidad de que dos óptimos de las esquinas alineadas se encuentren. La mera existencia de una elección de dos óptimos disjuntos, en presencia de empates, no garantiza $M>0$.

## 9. Dos intentos de estimar los rectángulos o la lista

### 9.1. Permitir avances sin marca no ordena los rectángulos

La comparación de premios individuales con el modelo libre de [A] §2 no da una comparación de los indicadores de (EncuentroEsquinas) en los mismos relojes. En una losa finita tomemos los sitios iniciales $0,1$ y los terminales $2,3$. Prescribimos la palabra de las filas $0,1,2,3$ en el orden de las marcas en el tiempo. Cada palabra exacta tiene probabilidad positiva, y las filas restantes no intervienen. La tabla da los cuatro premios por filas de origen y columnas de destino.

| Palabra | OSBD | Avances libres | $M$ de OSBD | $M$ libre |
| --- | --- | --- | --- | --- |
| $1,0,2,0,3,0$ | $\left(\begin{smallmatrix}2&3\\2&3\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}3&3\\2&3\end{smallmatrix}\right)$ | $0$ | $1$ |
| $2,1,3,3,2,3$ | $\left(\begin{smallmatrix}2&3\\2&4\end{smallmatrix}\right)$ | $\left(\begin{smallmatrix}2&4\\2&4\end{smallmatrix}\right)$ | $1$ | $0$ |

Para verificarla, en OSBD se inicia sólo el origen en cero y se hace $h_i\leftarrow1+\max(h_i,h_{i-1})$ en la letra $i$. En el modelo libre se inicia además en cero todo sitio a la derecha, y tras sumar uno en $i$ se eleva cada sitio a su derecha al menos al nuevo valor de $i$. En la primera palabra los tres ceros pueden cobrarse en el modelo libre para el origen cero y cualquier destino. En OSBD desde cero no se puede perder la única marca de uno, anterior a esos tres ceros. En la segunda palabra, el premio cuatro se logra desde uno pasando a tres a través del dos inicial. Desde cero requiere el avance libre antes de la primera letra. Los ejemplos excluyen una implicación camino por camino en ambas direcciones. No deciden una comparación de probabilidades a gran escala.

### 9.2. La parte debida a unos iniciales independientes es difusiva

Fijemos $r<s$, $0<z<1$ y $x=r+z(s-r)$. En una losa de duración $T$, tomamos el par exterior ordinario y damos a cada unidad inicial un bit de ley Bernoulli de parámetro $z$, independientemente entre sí y de todo el entorno. Primero ordenamos los unos al comienzo de cada lote y luego aplicamos (OrdenarLotes) a cada marca. El resultado es el gradiente intermedio iniciado en
$$
      \widetilde\eta_i(-T)=\eta_i^r(-T)
                   +\sum_{D_{i-1}(-T)<j\le D_i(-T)}\beta_j ,
$$
con $\beta_j$ los bits iniciales antes de ordenar. En el corte final usamos Palm del par exterior por unidad presente con nivel distinguido $\alpha$. Escribimos $Y$ para el número de unos en los niveles $\alpha+1,\ldots,\alpha+m$ y $\mathcal E$ para el entorno exterior completo y el nivel elegido, sin revelar los bits. Para todo $m,T$ se cumple
$$
 \boxed{\qquad \mathbb E_*Y=mz,\qquad
           \mathbb E_*\operatorname{Var}(Y\mid\mathcal E)
                 \le m z(1-z).\qquad}
 \tag{VarianzaBits}
$$

**Prueba.** Por conservación y traslación la masa media de unos por sitio sigue siendo $z(s-r)$ en todo tiempo. Basta integrar los flujos de entrada y salida, que están acotados por las transferencias del par. Aplicando la definición de Palm al lote distinguido se obtiene media $z$ para el bit del nivel $\alpha$. La ley de la lista terminal con los bits es estacionaria en el nivel bajo ese muestreo, por la misma traslación por unidades de §3.2. Para esto basta invarianza por traslación espacial de todos los datos, que se mantiene porque los bits iniciales son independientes e idénticamente distribuidos. Esto prueba la primera fórmula simultáneamente como igualdad de medias para todo $z$.

A entorno dado sólo se consultan finitos bits por los conos de antecesores de los sitios terminales involucrados. Cada ordenamiento es monótono en los bits y conserva la suma. En particular, pasar un bit $j$ de cero a uno aumenta el conteo $Y$ en $\nabla_jY\in\{0,1\}$. Para $g_{\mathcal E}(z)=\mathbb E_z(Y\mid\mathcal E)$, derivando el polinomio de un producto finito de Bernoulli obtenemos
$$
            g_{\mathcal E}'(z)=\sum_j\mathbb E_z(\nabla_jY\mid\mathcal E).
$$
La varianza condicional es a lo sumo $z(1-z)$ veces esa suma. Para verlo se revelan los bits en un orden fijo a entorno dado. Cada diferencia de la martingala es el bit centrado por la media condicional de $\nabla_jY$ dados los bits anteriores. Al elevar al cuadrado usamos que esa media está en $[0,1]$. La ortogonalidad da la cota. Al tomar la esperanza exterior aplicamos Fatou a los cocientes de incrementos positivos de $g_{\mathcal E}$. La ley de $\mathcal E$ no depende de $z$ y la primera fórmula da $\mathbb E_*g_{\mathcal E}'(z)\le m$. Esto demuestra (VarianzaBits) sin estimar el número de bits consultados. $\square$

**Qué queda en el límite.** Para cada $m$ fijo, bajo (CU), en el acoplamiento común con el equilibrio directo de pendiente $x$ se tiene
$$
  Y\longrightarrow Y_\infty=\sum_{j=1}^m\phi^x_{\alpha+j}
                  \quad\text{en segunda norma al hacer }T\to\infty .
 \tag{PerderBits}
$$
En particular la varianza condicional de (VarianzaBits) tiende a cero en primera media, y la varianza de $g_{\mathcal E}(z)$ tiende a la varianza del conteo de equilibrio.

Justificamos el paso. En ley ordinaria iniciamos el ensayo en tiempo cero por traslación. El perfil intermedio tiene densidad $x$ casi seguramente en ambos semiejes por las densidades del par y la ley fuerte de los bits. Se mantiene entre los dos equilibrios exteriores. Por la ley de grandes números desde perfiles con densidad determinista de [A] §3, su corriente en un sitio dividida por $T$ converge en probabilidad a $v(x)$. La convergencia es también en primera media por comparación con la corriente superior y sus promedios de incrementos temporales estacionarios integrables. Por conservación su gradiente tiene media $x$.

Todo límite de los promedios temporales de la ley conjunta con los equilibrios exteriores y el equilibrio de pendiente $x$ es estacionario para los mismos relojes. La acotación entre los dos exteriores asegura el ajuste, la integrabilidad uniforme de gradientes y flujos locales, y la propiedad de Feller usada en [A] §3.1 se aplica al acoplamiento por el mismo cono finito. La marginal intermedia tiene en el límite flujo $v(x)$ por compensación y la convergencia de la corriente media. Su densidad espacial aleatoria $\bar x$ pertenece a $[r,s]$ y tiene media $x$. Al desintegrar en esa densidad como en [A] §3.1, la media del flujo es al menos $\mathbb E v(\bar x)$. Por (CU) y Jensen, necesariamente $\bar x=x$ casi seguramente. Por [A] §3.2 las dos pendientes iguales coinciden en el acoplamiento límite. Como la esperanza de la discrepancia absoluta en un sitio es no creciente por (Can), tiende a cero también sin promediar en el tiempo.

Volviendo al corte final cero, la integridad y la suma en cualquier intervalo fijo dan coincidencia con probabilidad que tiende a uno en todos sus sitios, en ley ordinaria y también bajo Palm del par exterior por absoluta continuidad con peso $L_0/(s-r)$. En Palm el número de sitios para cubrir los $m$ niveles siguientes es finito casi seguramente y su ley no depende de $T$. Truncando esa distancia y usando que los dos conteos están acotados por $m$ se obtiene (PerderBits). Por §7.3, $Y_\infty$ es medible en el historial completo del par y $\alpha$, que podemos incluir en $\mathcal E$ desde el comienzo sin perder la independencia de los bits. Por contracción también $g_{\mathcal E}(z)\to Y_\infty$ en segunda norma, como se afirmaba.

Así la cota difusiva de (VarianzaBits) no controla la variación del predictor al cambiar el entorno. Ese último término recoge toda la varianza en el límite a $m$ fijo. El ajuste en $m$ del conteo real sigue pendiente.
