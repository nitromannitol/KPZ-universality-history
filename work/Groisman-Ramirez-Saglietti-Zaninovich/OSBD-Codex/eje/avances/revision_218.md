# Revisión adversarial de [218] · Transporte de Euler y encierro exacto

**14 de diciembre de 2026. Dictamen favorable.** Revisé [218](218_transporte_en_la_escala_de_euler.md), versión 615beeae259766aa, tomando [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md), versión 6fa2a83e64696512, como entrada con [dictamen independiente favorable](revision_217.md). Se sostienen (1)–(6), incluido el encierro sin corrección vertical para tiempos de ambos signos. No encontré una brecha que requiera modificar el enunciado.

## 1. Ley, escalas y centros

La ley es la de [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51, estacionaria conjunta en los gradientes con relojes comunes y cortes deterministas ordinarios. Admite cualquier lista finita de índices en la ventana de construcción. La restricción en la cardinalidad de [212, (1)] rige para acoplar con el horizonte. Para (1)–(2) de [218] basta la ley ordenada de §2 y las estimaciones por marginal, incluso con $n^B$ índices. Al trasladar en tiempo se usan gradientes, incrementos y orígenes. El ancla de altura absoluta en $(0,0)$ se cancela en esas consultas.

Por [208, (3)–(5)](208_forma_dual_y_curvatura_media.md) las elecciones de $c_\xi$ son interiores para $n,\ell$ grandes y $c_\xi/c\to1$ uniformemente, ya que $(r_\xi-r)/M=-\sqrt{2/n}\,\xi$. Para $\delta=\max(c,c_\xi)$ y $|c_\xi-c|\ge\delta^{1+P}$ usamos [208, (7)]. El módulo de $1-(c_\xi/c)^{-1/2}$ es comparable con $|c_\xi/c-1|$ en este rango de razones próximas a uno. Sale la primera cota de (3). Por debajo del umbral basta $|c_\xi/c-1|=O(c^P)=o(n^{-1/2})$ con $P>\nu/2$. Los dos subgradientes de $v$ dan
$$
 0\le v_\xi-v-c(r_\xi-r)\le(c_\xi-c)(r_\xi-r)
          \le C_B cM/n=C_B/(Mn).
$$
En todos los usos $\ell_\xi\asymp\ell$ y $M_\xi=\sqrt{\ell_\xi}\asymp M$. Un grado fijo $\nu+2$ cubre cantidades de orden $O_B(n)$ en [216, (2)](216_momentos_uniformes_del_equilibrio.md) y [217, (1)] para $\ell_\xi$ grande.

## 2. Las dos orientaciones del incremento

En (4) para $m>0$ se parte de $i=j-m$ a tiempo $a=0$. Para $m<0$ se parte de $i=j$ a tiempo $a=\ell m$. Con $d=|m|$, $b=a+\ell d$, el término dentro de la norma es el siguiente, multiplicado por el signo de $m$,
$$
           h_{i+d}(b)-h_i(a)-v\ell d+rd .
$$
Suprimí el superíndice $r_\xi$. Es un incremento **hacia adelante** en ambos casos. En particular, para $m<0$ el destino físico es $j-m$ a tiempo cero. Para $m=0$ la diferencia es nula.

Con $K'=c_\xi\ell d\ge1$ y $k'=\lfloor K'\rfloor$ se tiene $\ell_\xi K'=\ell d$. El incremento anterior es la suma
$$
\begin{aligned}
 &h_{i+k'}(b)-h_i(a)-v_\xi\ell d+r_\xi k'\\
 &\quad +h_{i+d}(b)-h_{i+k'}(b)+r_\xi(d-k')\\
 &\quad +\ell d\,[v_\xi-v-c(r_\xi-r)] .
\end{aligned}
$$
El primer término cuesta $O_q(M d^{1/3})$ por [217]. El segundo cuesta $O_q(M\sqrt{|d-k'|})$ por [216] en el corte final, con $|d-k'|\le1+C_B d/\sqrt n$. El tercero cuesta $O_B(M)$ por (3). Esto prueba la cota de (4) cuando $K'\ge1$.

## 3. Control continuo durante una celda y paso al supremo

Para $s=\ell_\xi$ se resta del tránsito de un avance de [217] el incremento espacial $h_{j+1}(a+s)-h_j(a+s)+r_\xi$ para obtener $h_j(a+s)-h_j(a)-v_\xi s$. Ambos tienen norma $O_q(M)$ por [217] y [216]. Dos incrementos sucesivos cuestan el doble a lo sumo por la desigualdad triangular.

En el sitio $j$ y la duración $s$ la corriente es $N(s)+A(s)$, con $N$ el conteo en $(a,a+s]$ y $A$ la suma de $\eta_j^+$ inmediatamente antes de cada marca. $A$ es no decreciente y no negativa. Al restar el conteo a tiempo $2\ell_\xi$, la cota anterior, la norma de orden $q$ del Poisson centrado y $2\ell_\xi|v_\xi-1|=O(M)$ dan $\|A(2\ell_\xi)\|_q=O_q(M)$. Así el supremo de (5) está acotado por
$$
   \sup_{s\le2\ell_\xi}|N(s)-s|+A(2\ell_\xi)+\ell|v-1|.
$$
La desigualdad de Doob a orden $\max(q,2)$ da $O_q(M)$ para el primer término, pues la variable de Poisson centrada de parámetro $\lambda\ge1$ tiene norma a cada orden fijo $O_q(\sqrt\lambda)$ por sus momentos pares. Sólo se usa la ley marginal del reloj. Si $0<K'<1$ entonces $d=1$ para $n$ grande. Sumando a la corriente centrada de duración $\ell$ el incremento de un sitio en la salida, con centro $r$, se completa (4).

Para $j=\lfloor nx\rfloor$ y $m=\lfloor nt\rfloor$ se parte siempre del tiempo $\ell m$, también cuando $t<0$. La distancia de $n(x-t)$ a $j-m$ es menor que uno. La interpolación de $F_\xi$ cuesta un incremento de un sitio, de norma $O_q(M)$ antes de dividir por $D$. Los $O_B(n^{B+2})$ ensayos de (4), (5) y gradientes espaciales dan para el supremo de (1) norma $q$ a lo sumo
$$
           C_{q,B,\nu} n^{-1/6+(B+2)/q}.
$$
Basta elegir $q\ge p$ con $q\epsilon>B+2+p$ para obtener tanto la norma $p$ como el fallo por Markov. La cuenta es polinómica en $n$ aun si $\ell$ excede cualquier potencia de $n$. Los supremos se pueden leer con aproximaciones por la derecha más los extremos superiores del rectángulo.

Para las listas fijas, [212, (1)] se aplica en radio $2B$ para $n$ grande. Se puede adjuntar la evolución bilateral según su ley condicional dado el perfil inicial. La unión de fallos da error $O(n^{-1/6+\epsilon}+n^{-5e})$ con fallo $O(n^{-p}+n^{-9e})$. Esto conserva la dependencia del campo con su pasado.

## 4. Encierro de las discrepancias

Para $\xi<\eta$ se tiene $r_\eta<r_\xi$ y $\eta_i^{r_\eta}\le\eta_i^{r_\xi}$. Por ello el incremento espacial de $Z$ es $\eta_i^{r_\xi}-\eta_i^{r_\eta}\ge0$ y el salto en el tiempo es $f(\eta_i^{r_\eta})-f(\eta_i^{r_\xi})\le0$ con los gradientes previos. Las versiones continuas por derecha y la finitud local dan ambas monotonías en todo tiempo. Evaluar el camino óptimo de $\xi$ en la altura de $\eta$ da la cota inferior de (6), y la sustitución inversa da la superior. Se usan las mismas marcas, cobradas en $(\alpha,\beta]$, y en todos los cortes deterministas de malla no hay marcas casi seguramente.

Para tiempo de tránsito $\ell d$ y destino $j$ se traslada [217] por $j-k'$. El radio máximo de todos los orígenes respecto de $j-d$ tiene norma $\le C_{q,B,\nu} n^{2/3}$, sumando el error $|d-k'|$ anterior. Para $d=1$ con $K'<1$ se mantiene el corte inicial, incluso si está en $-\ell$, y se compara con duración $2\ell$. El origen mínimo al tiempo más largo es menor o igual al mínimo al corto. Si arrancase más a la derecha, al primer destino su trayectoria estaría a lo sumo en $j$. Los pasos unitarios fuerzan un contacto. Al intercambiar prefijos en ese estado se preserva la suma con entradas y, por optimalidad, ambos valores. El destino tardío adquiriría el origen mínimo del temprano. Así todos los orígenes tempranos están entre el mínimo tardío y $j$. Para $n$ grande $1\le2K'<2$, luego el centro tardío de [217] es precisamente $j-1$. En duración cero el único origen es el mismo sitio.

La unión sobre pendientes, tiempos y destinos ampliados cuesta $O(n^{B+2-q\epsilon})$ al radio $a_n/8$. Este mismo evento cubre todas las parejas, sin fijar desempates. Para $m\ge0$ basta (6) con la monotonía espacial. Para $m<0$ sean $\alpha=\ell m$ y $j_\pm=j-m\pm\lfloor a_n/3\rfloor$. Ambos están en el rango ampliado porque $a_n=o(n)$. Los orígenes $i^\eta_-$ para $j_-$ e $i^\xi_+$ para $j_+$ están a izquierda y derecha de $j$ respectivamente. La cadena exacta es
$$
    Z_{j_-}(0)\le Z_{i^\eta_-}(\alpha)\le Z_j(\alpha)
                   \le Z_{i^\xi_+}(\alpha)\le Z_{j_+}(0).
$$
Se puede ampliar el radio de malla a $\lfloor a_n/2\rfloor$. En el paso continuo, $Z_j(\ell(m+1))\le Z_j(\ell nt)\le Z_j(\ell m)$. Los centros de esos dos encierros son $j-m-1$ y $j-m$ y $\lfloor n(x-t)\rfloor$ coincide con uno de los dos. Sobra margen hasta $a_n$. Se obtiene (2) sin interpolar $Z$ ni perder una unidad de masa.

## 5. Fuentes y alcance

Cotejé el [tomo I, cap. 26 §1](../../avances/objetivo_2/manuscrito_equilibrio.md), 2e10e3e000ea06df, con [dictamen §18](../../avances/objetivo_2/revision.md), 4621712557d473e9, y el [tomo VIII, cap. 186 §§1–2](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, con [dictámenes §§13–14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111. Son favorables para las hipótesis interiores. El signo del transporte es $x-cs$ con $s=\ell t$, y la orientación de las pendientes en el segundo tomo citado corresponde a $\rho_-=r_\eta$, $\rho_+=r_\xi$. Los argumentos de [218] emplean los incrementos ordinarios y los momentos del eje. No trasladan constantes de (CU), ni requieren la identificación de una varianza límite o una ley de primera discrepancia.
