# La misma discrepancia antes y después de tomar máximos

**Resultado bajo (CU).** La discrepancia entre dos equilibrios directos se puede seguir también al transformar sus alturas por una máscara común. En el sitio fijo, cada unidad transmitida queda retenida hasta que una corriente superior futura le gana a la cola de la inferior anterior a la transmisión. La ley observada al transmitir no es la de una estación ordinaria. El ajuste del retraso a escala $\epsilon^{-2}$ en esa ley equivale a (Objetivo). También damos una versión espacial en Palm por unidad presente.

## 1. Dos corrientes y una transmisión marcada

Sean $l<s<r$ en un compacto interior, con ampliaciones fijas. Usamos los directos completos ordinarios $h^s,h^r$ en el acoplamiento ordenado de [A]. En el sentido temporal inverso usamos un reflejado ordinario $a$ de pendiente $l$. Se construyen en las mismas marcas físicas con independencia de los perfiles en los extremos de las losas, como en [cola independiente](cola_independiente.md) §1. Escribimos $b_j=\max(a_j,a_{j+1})$ y
$$
   \eta_i^z=h_{i-1}^z-h_i^z,\quad
   k_i^z=1+(\eta_i^z)^+,\quad
   L_i=\eta_i^r-\eta_i^s,\quad
   \Delta K_i=k_i^r-k_i^s .
$$
Se toman valores posteriores en el sentido físico. El par de corrientes directas en cero es independiente de la corriente reflejada de $a_1$, en toda la recta temporal. Esto sigue de separar las filas físicas $\le0$ y $\ge1$ en cada losa finita, con las entradas independientes.

Usamos Palm $\mathbb P_{\rm tr}$ **por unidad transmitida** en la fila cero. Cada marca lleva la multiplicidad $\Delta K_0$ calculada con los directos anteriores. Se distingue uniformemente una de las unidades transmitidas y se le asigna un rango $B$ entre $1,\ldots,\Delta K_0$, según el orden de §2. La intensidad es $j=v(r)-v(s)$. Concretamente, para funciones no negativas de los datos y del rango se usa
$$
      \mathbb E_{\rm tr} f
         =j^{-1}\mathbb E\sum_{b=1}^{\Delta K_0}
                      f(\text{historia con la marca insertada},b).
$$
La suma está vacía si $\Delta K_0=0$. La fórmula usa Mecke en el proceso físico de la fila cero y $\mathbb E\Delta K_0=j$. La historia insertada contiene el salto en cero y los directos posteriores modificados. La corriente de $a_1$ permanece independiente de las dos trayectorias directas de la fila cero, aun después de este muestreo, porque no consulta los relojes ni los perfiles directos que se están sesgando. El perfil reflejado en las otras filas se prolonga desde el futuro con la marca al reconstruir su pasado.

Con
$$
  W=\sup_{v<0}\{h_0^s(v)-h_0^s(0-)+a_1(v)-a_1(0)\},
$$
definimos bajo esa ley
$$
  \boxed{\displaystyle
   T=\inf\{w\ge0:\ k_0^s(0-)+B+
       h_0^r(w)-h_0^r(0)+a_1(w)-a_1(0)>W\}.}
 \tag{Retraso}
$$
Se incluyen ambos lados de los saltos posteriores al origen al tomar el ínfimo. Se admite $T=0$. Se mantiene el mismo $a_1$ en el pasado y el futuro. No se supone independencia de esas dos mitades.

### 1.1. Criterio

Con $r-s=s-l=\epsilon$, $2<p\le3$ y $\gamma=(p+1)/(p-1)$ son equivalentes, localmente uniformemente en $s$,

1. La potencia de presión $p$.
2. $\mathbb E_{\rm tr} T\le C_K\epsilon^{-\gamma}$.
3. El ajuste
$$
   \boxed{\displaystyle
     \lim_{A\to\infty}\limsup_{\epsilon\downarrow0}
      \sup_{s\in K}\mathbb P_{\rm tr}(T>A\epsilon^{-\gamma})=0 .}
 \tag{AjusteRetraso}
$$

Las mismas equivalencias valen para la distancia $D$ definida en §2, sustituyendo la ley por Palm $\mathbb P_{\rm un}$ por **unidad de $L_0$ presente en un corte ordinario**. En el extremo se recupera el objetivo por [I] (Vacio) y [F] (EspP) como en [objetivo.md](objetivo.md) §54.1. El criterio no da aquí la estimación necesaria a $p=3$.

## 2. Etiquetas y orden

Anclamos las alturas enteras una sola vez, conservando las constantes en las evoluciones. Para $z=s,r$ usamos los dos máximos de [cola independiente](cola_independiente.md) §§1 y 6,
$$
 \begin{aligned}
  H_i^z&=\sup_{x\ge i}(h_x^z+b_x),\\
  M_i^z&=\sup_{w\le t}\{h_i^z(w)+a_{i+1}(w)\}
             =\max(h_i^z+a_{i+1},H_{i+1}^z),\\
  Q_i^z&=M_i^z-h_i^z-a_{i+1},
 \end{aligned}
$$
donde los términos sin tiempo se leen en $t$. La segunda igualdad es (ColaOrdinaria), válida simultáneamente en los dos sentidos laterales. A separaciones positivas las cargas $Q_i^z$ tienen momentos de cada orden por la potencia previa. Definimos las fronteras
$$
        d_i=h_i^s-h_i^r,\qquad
        d_i^H=H_i^s-H_i^r,\qquad d_i^M=M_i^s-M_i^r .
$$
Para cada corte,
$$
    \boxed{d_i\le d_i^H\le d_i^M\le d_{i+1}^H,\qquad
           d_i^M-d_i=Q_i^s-Q_i^r=:\Xi_i\ge0 .}
 \tag{Intercalar}
$$
En efecto $d_i-d_{i-1}=L_i\ge0$ y al restar dos máximos con los mismos candidatos el resultado queda entre el ínfimo y el supremo de las diferencias de los candidatos. Esto da $d_i^H\ge d_i$ y, usando $M_i^z=\max(h_i^z+a_{i+1},H_{i+1}^z)$, también $d_i\le d_i^M\le d_{i+1}^H$. Finalmente $H_i^z=\max(h_i^z+a_i,M_i^z)$ da $d_i^H\le d_i^M$.

Para cada fila, las tres fronteras son no crecientes en tiempo. En una marca de $i$, $d_i$ baja en $\Delta K_i$. Para $d_i^H$ la afirmación se demuestra en la §6 de la referencia usando la trasposición. Para $d_i^M$ sólo hay cambios en las marcas de la misma fila, y allí los aumentos de $M_i^z$ son $(k_i^z-Q_i^z)^+$, con los datos anteriores. La desigualdad de las cargas de (Intercalar) y el orden de las $k$ dan el signo buscado.

Para una etiqueta entera $p'$ ponemos $F=\min\{i:d_i\ge p'\}$ y análogamente $F_H,F_M$. Son trayectorias no decrecientes y
$$
               F_M\le F_H\le F,\qquad F_H-F_M\le1 .
$$
En un corte fijo están definidas simultáneamente para todos los enteros por los límites de las fronteras en ambos extremos espaciales. En efecto sus cocientes por $i$ tienden en probabilidad a $r-s>0$ al ir a $+\infty$ o $-\infty$, por [F] (EspP), (Intercalar) y estacionariedad y finitud de la carga. La monotonía da la divergencia casi segura y basta aplicar esto en tiempos enteros y acotar entre ellos. Asimismo en una fila fija cada frontera cruza en tiempo cada etiqueta, desde arriba hacia abajo. Se usa el mismo argumento con el cociente por $t$, de límite $-j<0$ en probabilidad, por la ley de grandes números de las corrientes ordinarias y las cargas estacionarias. La ley de grandes números temporal también se deduce de la primera línea de [I] (TubDos) y [F] (EspP). Todas las afirmaciones son sobre el espacio-tiempo de marcas ordinarias. Por Mecke los enunciados simultáneos pasan al muestreo de una transmisión siempre que se expresen en la historia que incluye la transmisión y se conserven por traslación y cambio de anclas.

La primera trayectoria $F$ es la etiqueta real de discrepancia de [A]. En una marca de la fila cero se transmiten exactamente las etiquetas $d_0(0)<p'\le d_0(0-)$, de donde tomamos
$$
                         B=p'-d_0(0).
$$
En un corte ordinario Palm por unidad presente se sesga por $L_0/(r-s)$ y se elige uniformemente $d_{-1}<p'\le d_0$. Para esa etiqueta definimos
$$
                            D=F-F_M .
$$
La máscara se conserva en el experimento Palm. En un corte ordinario es independiente de los directos. Si se usa $F-F_H$ en lugar de $D$ el error es a lo sumo uno y, para $n\ge1$,
$$
        \{F-F_H\ge n\}
        =\{H_0^s\ge
              \max_{-n\le x<0}(h_x^r+p'+b_x)\}.
$$
En efecto, en $x<0$ domina estrictamente $h_x^r+p'$ sobre $h_x^s$ y en $x\ge0$ domina $h_x^s$ en sentido amplio. La desigualdad del evento equivale a $d_{-n}^H\ge p'$.

Hay una partición idéntica en el tiempo para $d_0^M$ en la ley de una transmisión. En tiempos $v<0$ domina $h_0^s(v)$ sobre $h_0^r(v)+p'$ y en tiempos $v\ge0$ domina estrictamente $h_0^r(v)+p'$. Así $d_0^M(t)\ge p'$ para $t\ge0$ si y sólo si
$$
       \sup_{v<0}(h_0^s(v)+a_1(v))\ \ge\
                  \sup_{0\le w\le t}(h_0^r(w)+p'+a_1(w)).
$$
Restando $h_0^s(0-)+a_1(0)$ y usando
$h_0^r(0)+p'-h_0^s(0-)=k_0^s(0-)+B$ se obtiene (Retraso). Es precisamente el tiempo hasta que $F_M$ abandone la fila cero después de que $F$ la ha abandonado.

## 3. Dos truncamientos exactos

En tiempo cero y fila cero, en la ley ordinaria, escribimos
$$
      U_n=\sum_{i=1}^n L_i,\qquad
      V_t=\sum_{\substack{\text{marcas de cero}\\-t<w\le0}}\Delta K_0(w-).
$$
Para todos los enteros $n\ge1$ y tiempos $t>0$,
$$
  \boxed{\begin{aligned}
        (r-s)\mathbb E_{\rm un}(D\wedge n)
                  &=\mathbb E(\Xi_0\wedge U_n),\\
        j\mathbb E_{\rm tr}(T\wedge t)
                  &=\mathbb E(\Xi_0\wedge V_t),\\
        (r-s)\mathbb E_{\rm un} D
           = j\mathbb E_{\rm tr} T
                  &=\mathbb E Q_0^s-\mathbb E Q_0^r .
  \end{aligned}}
 \tag{Edades}
$$
En el sitio fijo se usa la misma corriente reflejada para las colas de las dos pendientes. Las variables de cada mínimo pueden ser dependientes.

**Prueba.** En espacio las etiquetas $d_0<p'\le d_0^M$ tienen $F_M\le0<F$. Las que además tienen $F\le n$ son exactamente $\Xi_0\wedge U_n$ al ser $U_n=d_n-d_0$. Se traslada en $-i$ el término de cada fila $i=F\in[1,n]$. Al sumar las medias se obtiene $(r-s)\sum_{i=1}^n\mathbb P_{\rm un}(D\ge i)$. El cambio de anclas sólo renumera las etiquetas por traslación común. En tiempo las mismas $\Xi_0$ etiquetas ya pasaron por cero en la trayectoria real y todavía no pasaron en la de $M$. Las que pasaron en la real en $(-t,0]$ son $\Xi_0\wedge V_t$ al ser $V_t=d_0(-t)-d_0(0)$.
 Aplicar la fórmula de Palm a esas transmisiones según la duración pendiente da $j\int_0^t\mathbb P_{\rm tr}(T>u)\,du$. Se pasa al límite en ambos casos por convergencia monótona y la divergencia de $U_n,V_t$. Esto prueba (Edades).

Para la convención con los máximos $H$ se puede repetir el argumento con $d_0^H-d_0$ en lugar de $\Xi_0$. El error en las esperanzas de ambos truncamientos es $\le r-s$, pues $D$ varía a lo sumo en uno. En particular si $T_H$ es el retraso con esa convención, $0\le T_H\le T$ y
$$
              0\le\mathbb E_{\rm tr}(T-T_H)
                           \le (r-s)/j .
$$
Así también se puede utilizar la clase alta de [cola independiente](cola_independiente.md) §6 en cada una de las condiciones.

## 4. Prueba del criterio

La potencia $p$ implica $\mathbb E Q_0^s\le C_K\epsilon^{1-\gamma}$ por (TallaOrdinaria) de la referencia. Basta la parte necesaria de esa prueba, por [F] (EspP), para el directo completo y la máscara ordinaria. Entonces (Edades), $j\asymp r-s=\epsilon$ y la desigualdad de Markov dan las condiciones de media y ajuste en ambos muestreos. Para la recíproca mostramos en un fallo que ambos truncamientos con longitud y duración del orden de $R$ cuestan al menos un múltiplo positivo de $H$.


### 4.1. Un contenido de orden $H$ entre dos cargas

Usamos el récord de [I] §7.1, con centro $\rho$, $R=\sqrt{t_*H}$, $H\to\infty$, $c_*H^{p_0}\le t_*=o(H^p)$ y $d=H/R$, escribiendo $t_*$ para la duración de referencia. Se tiene $d\to0$ y $d^\gamma R\to\infty$. Por [objetivo.md](objetivo.md) §58.2, antes de estimar la ubicación del ganador, para $l=\rho-a d$ con $a>0$ fijo pequeño se tiene
$$
                   \mathbb P(Q_0^\rho\ge z H)\ge\pi
$$
con $z,\pi>0$ uniformes. En detalle, en un sitio $m\asymp R$ la señal positiva es para $h_m^\rho-h_0^\rho+a_m-a_0$, y pasar a $Q_0^\rho$ cuesta sólo $a_1-a_0$ de primera norma acotada, pues $b_m\ge a_m$.

Con la misma máscara, para un $D_*$ grande fijo obtenemos
$$
          \mathbb P(Q_0^{l+D_* d}> z H/2)\le \pi/2 .
$$
Para verificarlo, el candidato a distancia $x\ge1$ en la representación espacial es una diferencia de alturas directas e incremento de máscara, de deriva $-D_* d x$ y error de un vecino en $b_x$ y el anclaje. Para $0<b<1$ fijo, hasta distancia $bR$ el máximo del módulo de las oscilaciones centradas tiene norma dos $\le C\sqrt b H+C$ por (EspBi) con $R_T=2bR$ y $B_T\le(2b)^{1/2}H$ si $2b\le1$. Fijamos $b$ pequeño para hacer el fallo a altura $zH/2$ menor que $\pi/4$.
 En las coronas $yR\le x\le2yR$, $y=2^k b$, $k\ge0$, el mismo máximo tiene norma dos $\le C(1+y^{2/3})H$ por (EspBi) con $R_T=\max(1,3y)R$ y las razones de (EscBi). Basta superar $D_* yH$ para competir. Al sumar los mayorantes de Markov se puede dejar el resto del fallo debajo de $\pi/4$ eligiendo $D_*$ grande, por la convergencia de la suma en $k$. Todas las pendientes están a distancia a lo sumo una constante fija por $d$ del centro y las escalas y duraciones de (EspBi) son admisibles para el récord avanzado. En particular las constantes de las estimaciones de oscilación se toman en los compactos ampliados sin crecimiento en $D_*$.

Elegimos $D_*=2^m a$ para un entero fijo $m\ge1$ grande. Para las pendientes directas $l+2^i a d$, $0\le i\le m$, evaluamos las medias de $Q_0$ recortada al intervalo $[zH/2,zH]$. La caída de la primera media a la última es al menos $z\pi H/4$, por las dos probabilidades anteriores. Así para alguna pareja consecutiva $s,r$ la caída de medias es al menos $z\pi H/(4m)$. En el acoplamiento ordenado de esa pareja la diferencia de cargas recortadas es no negativa por (Intercalar), no supera $zH/2$ y está acotada por $\Xi_0$. Resulta
$$
        r-s=s-l=\epsilon\asymp d,\qquad
        \mathbb P(\Xi_0\ge z\pi H/(8m))\ge\pi/(4m).
 \tag{ContenidoEtiqueta}
$$
La pareja se fija según el índice del récord, antes de muestrear el dato. Los perfiles directos de cualquier pareja así elegida se usan con su ley ordenada de [A].

### 4.2. Conservar etiquetas de edad acotada

Sea $A\ge1$ grande fijo, $n=\lceil AR\rceil$. Bajo la ley ordinaria las medias de $U_n,V_n$ son $\epsilon n$ y $j n$, ambas al menos $c A H$. Además
$$
       \|U_n-\epsilon n\|_2+\|V_n-jn\|_2\le C A^{2/3}H .
$$
Para la primera norma se usa (EspBi) con $R_T=2AR$. Para la segunda, $V_n$ es la diferencia de las corrientes reales de $r$ y $s$ en la fila cero en duración $n$. En cada una, el crecimiento centrado se descompone en un viaje característico de norma dos $\le C B_n$ por (CarBi) y un incremento centrado del perfil de entrada en distancia a lo sumo $n$, con costo como el de $U_n$. Para $A$ fijo y el récord avanzado $n\le t_*$, por lo que $B_n\le H$.

Al tomar $A$ grande se conserva al menos la mitad de la probabilidad de (ContenidoEtiqueta) al exigir también que los dos conteos superen $z\pi H/(8m)$. Las dos identidades truncadas de (Edades) dan
$$
         \mathbb E_{\rm un}(D\wedge n)\ge c' R,\qquad
         \mathbb E_{\rm tr}(T\wedge n)\ge c' R .
$$
Así $\mathbb P_{\rm un}(D\ge c'R/2)$ y $\mathbb P_{\rm tr}(T\ge c'R/2)$ están acotadas por debajo por constantes positivas. Pero $R\epsilon^\gamma\to\infty$ por la elección del récord. Esto contradice cualquiera de los dos ajustes y prueba el criterio.

**Alcance.** En (Retraso), $W$ usa el pasado de la corriente inferior y el servicio posterior procede de la superior, en el acoplamiento de la marca seleccionada. Sería suficiente a escala crítica controlar la probabilidad de que el servicio acumulado hasta $A/\epsilon^2$, descontado el incremento reflejado, nunca supere el umbral de (Retraso). La separación en filas da una orientación independiente, pero las dos partes directas se observan bajo Palm y no se demostró esa cota.


## 5. Comparación de las colas espaciales y temporales

De nuevo $r-s=s-l=\epsilon$, y ponemos $u=j/(r-s)$, la velocidad media de una unidad real. Tomamos cualquier potencia previa $p_0>2$ de [G] (Pol) en un compacto ampliado y $\xi_0=(p_0+1)/(2p_0)$. Para todo $0<\zeta<1$ se tiene
$$
 \boxed{\displaystyle
   \left|\mathbb E_{\rm un}(D-n)^+
                    -\mathbb E_{\rm tr}(uT-n)^+\right|
       \le C_{K,\zeta}\big(\epsilon n+
                         \epsilon^{-\zeta}n^{\xi_0}\big),
                         \qquad n\ge1.}
 \tag{ColasEtiqueta}
$$
En particular, en cualquier escala $N\ge\epsilon^{-1}$, las leyes de $D/N$ y $uT/N$ bajo sus muestreos respectivos tienen los mismos límites débiles en $[0,\infty]$ sobre la misma subsucesión, si convergen. Esto incluye la posibilidad de masa en infinito.

**Prueba.** Fijemos $n$ entero. Contamos en el origen las etiquetas tales que $F_M\le0$ y $F>n$. Trasladar por la posición real como en §3 da $(r-s)\mathbb E_{\rm un}(D-n)^+$ para la media. Por otra parte cada una pasó por la fila cero a una edad $v$ en su versión real y continúa esperando la segunda transmisión. Al aplicar Palm y trasladar esa época a cero resulta
$$
       \mathbb E_{\rm un}(D-n)^+
          = u\,\mathbb E_{\rm tr}\int_0^T
                       \mathbf1_{\{F(v)>n\}}\,dv .
 \tag{CruzarEtiqueta}
$$
Aquí $F(v)$ es la posición física de la unidad transmitida en cero, con $F(0)=1$. No hay independencia entre su retraso y su senda.

Consideremos en la historia de esta transmisión los óptimos ordinarios hacia la fila $n$ a tiempo $v$ que parten del corte posterior de tiempo cero. Si $F(v)>n$, todos los óptimos para la pendiente $r$ parten de sitios $x\le0$. En efecto $d_n(v)<p'$, mientras un origen $x\ge1$ da $d_x(0)\ge p'$ y probar el mismo camino en $s$ daría $d_n(v)\ge d_x(0)$. Si $F(v)\le n$, todos los óptimos para la pendiente $s$ parten de sitios $x\ge1$ por el argumento inverso.

Los dos perfiles posteriores de la transmisión admiten cotas de origen de [G] (OriM), con un costo adicional $1/\epsilon$. En detalle, para cualquier evento $A_z$ de los gradientes posteriores de una pendiente $z=s,r$ y los relojes futuros directos,
$$
   \mathbb P_{\rm tr}(A_z)
        \le j^{-1}\|\Delta K_0\|_2
                 \,\mathbb P_{\Phi_0\mu_z}(A_z)^{1/2}
        \le C_K\epsilon^{-1}\mathbb P_{\mu_z}(A_z)^{1/4}.
$$
Los relojes futuros son ordinarios en ambas probabilidades de la derecha. En la primera cota se usó Mecke seguido de Cauchy–Schwarz y en la segunda (PalabraTerminal) de [borde condicional](borde_condicional.md) §5 en norma dos para una marca. Los momentos locales de la multiplicidad sin sesgo son uniformes. Por (OriM), para $v$ superior a una constante del compacto y $q$ arbitrario grande,
$$
 \begin{aligned}
  \mathbb P_{\rm tr}(F(v)>n)
       &\le C_{K,q,\zeta}\epsilon^{-\zeta}
                (1+(n-c_r v)/v^{\xi_0})^{-q}
                        &&(v\le n/c_r),\\
  \mathbb P_{\rm tr}(F(v)\le n)
       &\le C_{K,q,\zeta}\epsilon^{-\zeta}
                (1+(c_s v-n)/v^{\xi_0})^{-q}
                        &&(v\ge n/c_s).
 \end{aligned}
$$
Se usó la cota por uno para elevar la anterior a $\zeta$, subiendo antes el orden del momento. 

Reemplazamos en (CruzarEtiqueta) el indicador por $\mathbf1_{\{uv>n\}}$. En el intervalo $[n/c_r,n/c_s]$ que contiene $n/u$ el costo es $O_K(\epsilon n)$ por (CU). Fuera de él se pueden integrar las dos cotas sin imponer ninguna restricción de retraso. Hasta $2n/c_s$ se puede tomar el denominador de las desviaciones igual a $C n^{\xi_0}$ y la integral cuesta $O_{K,q,\zeta}(\epsilon^{-\zeta} n^{\xi_0})$ para $q>1$, incluyendo el tramo inicial de largo acotado. Después de $2n/c_s$ basta integrar $C_{K,q,\zeta}\epsilon^{-\zeta}v^{-q(1-\xi_0)}$ con $q$ suficientemente grande. Esto demuestra (ColasEtiqueta) para $n$ entero y por Lipschitz y redondeo también para $n$ real.

Por (Edades) la misma desigualdad vale con truncamientos por $n$ en lugar de partes positivas de los excesos. En $n=xN$, para cada $x>0$ fijo, el error dividido por $N$ tiende a cero al escoger $\zeta<1-\xi_0$. Las funciones $y\mapsto y\wedge x$ son continuas en la compactificación y sus integrales determinan la ley por derivación lateral en $x$. Esto prueba la afirmación sobre límites. La comparación controla el cambio del muestreo y de la escala de la observación, sin forzar que sean ajustados los retrasos.

