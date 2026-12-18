# 074 · Traslación de cuantiles por cambios de intensidad locales

14 de diciembre de 2026, versión 2. BD lateral bilateral en la recta. Se consideran probabilidades y momentos bajo los relojes ordinarios de tasa uno. Las leyes auxiliares modifican la intensidad en regiones deterministas. Usamos 001 v2 §§1–4, 002 v2 §§1,3,4, 007 v2 §§1–3, 010 v2 §§1–2, 013 v2 §1, 014 v2 §§1–4, 015 v2 §2, 019 v1 §2, 022 v1 §1 y 024 v1 §3. Desarrollamos las adendas A de 064 y D de 069 para las dos colas y también para desplazamientos grandes frente a la escala logarítmica.

## 1. Lecturas y resultados

Tomemos cualquiera de las lecturas $F_T$ de 019 §2. Específicamente,
* $k=1$ para la recta $h_i(0)=-r_T i$, o para la ley estacionaria minimizante $\nu^{r_T}$ de gradientes, con ancla de altura determinista, independiente de los relojes futuros. Se lee la altura en un destino determinista y $r_T\to r$ con $|r|<r_*$. En particular se incluye el plano.
* $k=2$ para la semilla de precio cero en $x_T$ y $-\infty$ en el resto, con lectura $H^+_{0,T}(x_T,y_T)$ de piso cero sólo al leer. La dirección $(y_T-x_T)/T\to c\in\mathcal I$ y $r=R(c)$.

Las coordenadas espaciales, anclas y pendientes son fijas al cambiar la duración cerca de $T$. Se admiten sumandos deterministas en $F_T$ con la misma convención. Sean
$$
      [\alpha,\beta]=\partial v(r),\qquad D=\beta-\alpha,\qquad j=v(r).
$$
Para $\sigma=\pm1$ y un umbral determinista $m_T$ tal que $\liminf\mathbb P\{\sigma(F_T-m_T)\ge0\}>0$, por ejemplo una mediana, si $x/\sqrt{\log T}\to\infty$ y $x=o(T)$, entonces
$$
    \liminf_{T\to\infty}
       \frac{\log(T/x)}{x^2}\log
        \mathbb P\{\sigma(F_T-m_T)\ge x\}
                   \ \ge\ -\frac{D}{2 k j^2}.
 \tag{462}
$$


Para cada $\lambda_T\to\lambda\ne0$ real y $\mathcal A$ el evento de acceso (todo el espacio salvo en la semilla),
$$
   \liminf_{T\to\infty}
     \frac1{\log T}\log\mathbb E\!\left[
         {\bf1}_{\mathcal A} e^{\lambda_T(F_T-\mathbb E F_T)}\right]
                       \ \ge\ \frac{k\lambda^2 j^2}{2D}.
 \tag{463}
$$
Se admite valor infinito en el momento, y el miembro derecho se interpreta como infinito si $D=0$. En el equilibrio la altura inicial en el destino puede tener amplitud grande respecto del ancla. La prueba permite también descontar de la altura final la inicial en cualquier sitio prefijado, dejando la elección fija al variar la duración. En la semilla pura para $\lambda<0$ se puede sustituir $\mathbb E F_T$ por $Tg((y_T-x_T)/T)$ en (463), por la cota superior de (84) de 015 v2 §2. Si se añade una constante determinista a la lectura, se suma la misma constante a este centro.

## 2. Cambiar la duración sin mover los sitios

Escribamos $F(s)$ para la lectura a duración $s$ con los datos del problema de horizonte $T$. Bajo la ley ordinaria y con los mismos relojes, para cualquier $\tau\to\infty$, $\tau=o(T)$,
$$
            \frac{F(T+\sigma\tau)-F(T)}{\tau}
                              \longrightarrow \sigma j
                               \quad\text{en primera media}.
 \tag{464}
$$
En equilibrio es inmediato por (137). En los demás casos acoplamos con la evolución estacionaria a pendiente $r$ y los mismos relojes. En cada sitio terminal y sus vecinos, a edades en el intervalo entre esos tiempos, la actividad de actualización de la lectura converge en primera media a la de la evolución estacionaria en el sentido de que la media del módulo de la diferencia tiende a cero. En la recta fija vale (39) y, si la pendiente varía, el orden de los gradientes y la conservación de las medias añaden a lo sumo $2|r_T-r|$ para la actividad.

Para la semilla se usa la comparación de 014 §2 con las dos rectas $r\pm\delta$ y luego $\delta\downarrow0$. El fallo de acceso o de comparación cuesta exponencialmente poco incluso con la actividad con piso por 014 §1. El argumento es uniforme en esas edades por la convergencia de direcciones. La media del módulo de la diferencia de los incrementos temporales de las dos lecturas se acota por la integral de la diferencia absoluta de actividades por compensación, que es $o(\tau)$. Esto demuestra (464).

Necesitamos una versión con margen de (108). Para cada $\zeta>0$ existen $\theta\in(0,1/2)$ y $\epsilon>0$ tales que para $1\le u_0\le\theta T$ la siguiente excepción tiene probabilidad $\le C e^{-d u_0}$. Se incluye como excepción la falta de acceso. En cualquier extremo considerado, para alguna edad $u\in[u_0,\theta T]$ una ruta cuyo valor total, incluyendo la entrada, está a distancia $\le\epsilon u$ del máximo ocupa una posición $i$ con
$$
       d_i\notin[\alpha-\zeta,\beta+\zeta],
       \qquad d_i=(y_T-i)/u\ \text{al final},\quad
                     d_i=(i-x_T)/u\ \text{al principio}.
 \tag{465}
$$
Sólo en semilla se prueba al principio.

Para el final y $u$ entero se toma la prueba de (80) con margen angular $\zeta/4$. En alcance de radio $2u$ los sufijos de los sitios exteriores a la banda, corregidos por $r(y_T-i)$, pierden $\kappa u$ respecto de $ju$ por (9) a los dos precios de comparación. Para un sitio a desplazamiento próximo a $a u$, $a\in\partial v(r)$, el premio corregido es al menos $(j-\kappa/4)u$ por (10). El perfil en el corte está a error $\kappa u/8$ de la recta de pendiente de gradiente $r$ anclada en el destino, por (81) para semilla y (72) para recta y equilibrio con $r_T$ cercano a $r$.

Con la cota del alcance, el fallo cuesta $C e^{-d u}$. Así queda una pérdida de al menos $\kappa u/2$ fuera de la banda, reduciendo $\kappa$ si hace falta.

Para el comienzo, como en (82), se invierte en el tiempo $b$ de la última marca del destino, imponiendo $b\ge(1-\epsilon_0)T$ para $\epsilon_0$ pequeño. Una ruta puede completar esa marca si no la usaba, sin disminuir su valor ni cambiar el prefijo de interés. Por (54) pasa a una ruta en la losa invertida a uno de los tres destinos $x_T,x_T\pm1$, con la bonificación de (54). Si perdía a lo sumo $\epsilon u$ en el problema entero, pierde a lo sumo eso en el correspondiente problema de destino fijo, pues la bonificación es la misma entre las rutas de esa opción. En los intervalos entre marcas usadas las posiciones correspondientes distan a lo sumo uno. Se aplica la prueba anterior hacia estos tres destinos con pendiente $-r$ y margen angular pequeño, todavía uniforme para esas direcciones si $\epsilon_0,\theta$ son pequeños por 014 §§2–4. Esto da la pérdida lineal para edades enteras grandes.

El paso a edades reales usa el control de alcances en una unidad. El sitio a edad entera está en la banda estrecha para las rutas consideradas, con $\epsilon$ reducido. Violar el margen completo en la unidad siguiente requiere al menos $\zeta u/4$ saltos para $u$ grande. La unión sobre los $O(u)$ sitios y la estimación factorial de 001 conservan el fallo exponencial. Se pueden usar los dos lados de cada salto. Ajustando el extremo de las ventanas y sumando sobre enteros queda (465).

## 3. Comparación de una ley local con un cambio de tiempo

Tomemos un margen $\zeta>0$ fijo y $\theta'>0$ menor que la mitad del $\theta$ que sirve en (465) para margen $\zeta/2$. En cada una de las $k$ ventanas de edades $u_0\le u\le \theta'T$, con $u_0\to\infty$, $u_0=o(T)$, cambiemos las intensidades sólo en los sitios de la banda de (465) con margen $\zeta$, a
$$
      1+b/u,\qquad L=\log(\theta'T/u_0),\qquad
                    |b|/u_0\to0 .
$$


Denotemos por $\nu$ esta ley y $Z=d\nu/d\mathbb P$. Se deja intacta la entrada. El logaritmo de la densidad es la suma de $\log(1+b/u)$ en las marcas del cambio menos la integral de $b/u$ en esa región. Por las fórmulas elementales de Poisson, como hay $(D+2\zeta)u+O(1)$ sitios a cada edad,
$$
 \begin{aligned}
      \mathbb E_\nu\log Z
         &=\tfrac k2(D+2\zeta)b^2 L
                       +O\big((b^2+|b|^3)/u_0\big),\\
      \operatorname{Var}_\nu\log Z+\log\mathbb E Z^2
         &\le C b^2 L .
 \end{aligned}
 \tag{466}
$$
Para la primera identidad se integra $(1+z)\log(1+z)-z=z^2/2+O(|z|^3)$ con $z=b/u$. Los dos términos de la segunda línea son integrales de $(1+z)\log^2(1+z)$ y de $z^2$ respectivamente.

En el acoplamiento por adición o borrado sean $F^0,F^{\rm loc},F^{\rm tot}$ las lecturas ordinaria, con cambio local y con el mismo cambio extendido a todas las columnas en esas edades. La del medio está entre las otras dos. La última tiene ley de $F(T+k b L)$ por reloj determinista. Afirmamos que
$$
   \mathbb P_{\rm acop}(F^{\rm loc}\ne F^{\rm tot})=o(1)
              \quad\text{si } |b|L=o(u_0),\quad |b|L\to\infty.
 \tag{467}
$$
Para $b>0$ se usa el óptimo en el ambiente de cambio total. Sus edades en el reloj transformado son $u'=u+O(|b|\log(u/u_0))$ en cada ventana, con $u'/u\to1$ uniformemente. Por (465) en ese reloj, el óptimo queda dentro de la banda local salvo fallo $\le C e^{-d u_0}$. Así lo realiza también el ambiente local.


Para $b<0$, el valor de un óptimo local en los relojes ordinarios es al menos $F^{\rm tot}$ en acceso total. Por (464), $\mathbb E_{\rm acop}(F^0-F^{\rm tot})=O(|b|L)$. La probabilidad de que esta diferencia supere $\epsilon u_0$ tiende a cero, y la falta de acceso total cuesta exponencialmente poco. Fuera de esas excepciones (465) en el ambiente ordinario obliga a la ruta local a permanecer en la banda. El borrado adicional exterior la conserva, lo que da (467).

Para $b$ fijo no nulo y $u_0=K\log T$, con $K$ suficientemente grande, se tiene la mejora
$$
          \mathbb P_{\rm acop}(F^{\rm loc}\ne F^{\rm tot})
                        \le C T^{-10}.
 \tag{468}
$$
Para $b>0$ ya se demostró. Para $b<0$ usamos directamente los óptimos bajo la ley local. Por Cauchy, (466) y (465), salen de la banda con probabilidad a lo sumo $C e^{C b^2 L-d u_0/2}$, que basta eligiendo $K$ tras $b,\zeta$. Se incluyen los fallos de acceso. Este argumento no pide $|b|L=o(u_0)$.

## 4. Trasladar el umbral

Para (462) fijemos $a>1$, $\tau=a x/j$ y usemos
$$
   u_0=x\log(T/x),\qquad b=\sigma\tau/(kL).
$$
Se satisfacen las condiciones de (467) y $L\sim\log(T/x)$. Por (464) en un acoplamiento ordinario de las dos duraciones,
$$
      \liminf\mathbb P\{\sigma(F(T+\sigma\tau)-m_T)\ge x\}>0 .
$$
Se compara aquí con $F(T)$ y se usa $a>1$. La conclusión es marginal en la duración cambiada y por ello sirve en (467). Así bajo $\nu$ la probabilidad de ese desvío de la lectura local respecto de $m_T$ está separada de cero.


Como $b^2L\to\infty$, para $\epsilon'>0$ fijo el evento $\log Z\le\mathbb E_\nu\log Z+\epsilon' b^2 L$ tiene probabilidad tendiente a uno bajo $\nu$ por (466). En su intersección con el anterior se aplica la densidad inversa para obtener
$$
   \log\mathbb P\{\sigma(F_T-m_T)\ge x\}
        \ge-\left(\tfrac k2(D+2\zeta)+\epsilon'+o(1)\right)b^2 L .
$$
Sustituimos $b^2 L=a^2 x^2/(k^2 j^2 L)$ y hacemos $a\downarrow1$, $\zeta,\epsilon'\downarrow0$. Queda (462), con el mismo resultado si se exige además acceso.

## 5. Momentos y transición de la semilla

Tomemos ahora $b\ne0$ fijo y la elección de (468). Por Cauchy y las normas crudas de orden dos de los incrementos, que son $O(T)$ tanto con la ley ordinaria como con el cambio total, se tiene
$$
       \mathbb E_\nu F_T=\mathbb E F_T+k b j L+o(\log T).
$$
En efecto se usa (464), y en la comparación de los tres ambientes se puede sustraer la misma altura inicial del destino antes de usar la dominación por los dos extremos. Se evitan así costes que dependan del ancla. Para la semilla la probabilidad de fallo de acceso bajo $\nu$ es exponencialmente pequeña por comparación con el ambiente menor. Condicionar en acceso cambia la última media y la de $\log Z$ en $o(1)$ por Cauchy y (466), descontando los sumandos deterministas. Así Jensen con la ley $\nu$ condicionada en acceso da
$$
  \log\mathbb E[{\bf1}_{\mathcal A}e^{\lambda_T(F_T-\mathbb E F_T)}]
     \ge k\left(\lambda b j-\tfrac12(D+2\zeta)b^2\right)
                                   \log T+o(\log T).
$$
El término $\log\nu(\mathcal A)$ quedó en el error. Se elige $b=\lambda j/(D+2\zeta)$ y se hace $\zeta\downarrow0$, probando (463).


En particular, en 069 v1 §§2–3 escribamos $c_T=|y_T-x_T|/T\to c_0\in(0,1)\cap\mathcal I$, $r=R(c_0)$ y $\lambda_c=I(c_T)/g(c_T)$, $\lambda_0=I(c_0)/g(c_0)$. Si $\lambda_T$ denota ahora el punto de igualdad de masas de (423), entonces
$$
      \liminf_{T\to\infty}
       \frac{Tg(c_T)(\lambda_T-\lambda_c)}{\log T}
             \ge \frac12+\frac{\lambda_0^2 v(r)^2}{D}.
 \tag{469}
$$
En efecto se usa (463) a precio negativo $-\lambda_T\to-\lambda_0$ con centro $Tg(c_T)$. El resultado sigue al sustituir la masa de acceso inclinada sin normalizar por $p_T$ de (420). En el precio $-\lambda_c$ el mismo cálculo muestra que para $0<a<\lambda_0 v(r)^2/D$,
$$
     \mathbb P_{\lambda_c}\{F_T\ge Tg(c_T)-a\log T
                                 \mid\mathcal A\}\longrightarrow0.
$$
En el numerador sólo se necesita acotar el peso con el valor en el umbral.

Si $c_0\in(0,1)$ queda fuera de $\mathcal I$, estas dos últimas consecuencias valen con $D=2$, sin afirmar (464). En efecto en la reducción de intensidad con $b<0$ basta la banda $[-1-\zeta,1+\zeta]$ por el alcance de Poisson desde ambos extremos y el mismo paso de los enteros a tiempos reales. Para (468) sólo se necesitan los óptimos. A duración $T'=T+2bL$, la media de semilla con piso se acota por
$$
         T' v(R(c_T))-T c_T R(c_T)+O(T e^{-d T}).
$$
Se usa la recta de ese precio en acceso, y en el fallo el precio extra $T c_T R(c_T)$ con probabilidad exponencialmente pequeña. La continuidad de $R$ y el signo del exponente permiten aplicar Jensen con esta cota superior, y bastan $b<0$ y el centro de forma.
