# Momentos del origen y la corriente en la ventana del eje

**14 de diciembre de 2026.** Se amplía la estimación de primera media aprovechando la recurrencia espacial. Esto da además una aproximación cuantitativa de la varianza en ventanas finitas.

## 1. Enunciado

Tomamos la ley ordinaria de [216, (2)]. Escribimos $\ell=1/c$, $M=\sqrt\ell$, $r=r(c)$, $v=v(r)$ y $X_i=h_i(0)-h_0(0)+ri$. Sean $1\le K\le\ell^\nu$ real, $k=\lfloor K\rfloor$, $T=\ell K$, $S=M K^{1/3}$ y $W=2 K^{2/3}$, con $\nu\ge1$ fijo. Definimos
$$
       Y=h_k(T)-h_0(0)-Tv+rk,\qquad
       O=\max\{|i|:\ i\text{ es origen de un óptimo hacia }(k,T)
                         \text{ en el corte cero}\}.
$$
Entonces para todo $p\ge1$ fijo, con $\ell$ grande,
$$
                      \|O\|_p\le C_{p,\nu}W,\qquad
                      \|Y\|_p\le C_{p,\nu}S .                    \tag{1}
$$
Los cortes fijos de lectura son ordinarios y se admite trasladarlos junto con las columnas.

Para $n$ entero con $1\le n\le\ell^\nu$ existe $\alpha>0$ según $\nu$ tal que
$$
    \left|\frac{\operatorname{Var}(X_n)}{\ell n}-1\right|
       +\left|\frac{\operatorname{Var}(h_0(\ell n)-h_0(0))}
                            {\ell n}-1\right|\le C_\nu n^{-\alpha}.
                                                                    \tag{2}
$$
También se obtienen los momentos absolutos de $X_n/(M\sqrt n)$ y de $(h_0(\ell n)-h_0(0)-\ell n v)/(M\sqrt n)$ de cualquier orden fijo con sus límites gaussianos cuando $n\to\infty$. La primera varianza no se ha sustituido por $n\chi(r)$ en (2). El límite de la varianza por sitio a $\ell$ fija queda fuera de estos cuantificadores.

## 2. Momentos de la semilla usados en la prueba

Denotemos
$$
           C(i,j)=H_{0,T}(i,j)-Tv+r(j-i)
$$
y por $C^+(i,j)$ el resultado con $H^+$ en vez de $H$. Si $d=j-i\in[K/2,2K]$ es entero, se tiene
$$
      C^+(i,j)= -T D(c,d/T)+S B_{ij},\qquad
            \|B_{ij}\|_q\le C_{q,\nu}\quad(q\ge1),               \tag{3}
$$
con $D$ de [208, §3]. En efecto se toma el tamaño $d$ y pendiente de duración $T/d\asymp\ell$ en [60, §3]. El centro es $T G(d/T)$. Para $d$ acotado se puede verificar directamente la cota.

Para esos $d$ se tiene $T G(d/T)=T+O(\sqrt T)$ por [208, (4)]. Para la cota inferior se parte de $i$, se avanza hasta $j$ en las primeras marcas posibles y se cobra allí todo el tiempo restante. La duración de la conexión es de ley gamma de parámetro entero $d$ y tasa uno, y tiene todos sus momentos acotados. Por la propiedad de Markov en la columna final, el número ulterior es Poisson de parámetro el tiempo sobrante positivo, con cero si no hay acceso. Su diferencia respecto de $T$ tiene norma $L^q$ de orden $O_q(\sqrt T)$ para $T\ge1$. Para arriba se usa el libre en $d+1$ columnas con [113, (1)]. Esto justifica (3) en todo el intervalo.

Usaremos asimismo para $0\le d=j-i\le 4T$,
$$
           \big\|(C^+(i,j))_+\big\|_q\le C_{q,\nu}S.             \tag{4}
$$
En el rango de (3) basta $D\ge0$. En el exterior con $d+1\le T$, el libre tiene centro $T+2\sqrt{T(d+1)}$ y cola superior de [113, (1)] en la escala $\sqrt T(d+1)^{-1/6}$. Para $K$ grande, el centro libre menos $Tv-rd$ es
$$
        M\{2\sqrt{K(d+1)}-K-d+O(\ell^{-3/2}(K+d))\}.
$$
Aquí se usó [208, (4)]. Si $d\notin[K/2,2K]$ la expresión entre llaves es $\le-c_0(K+d)$ para $K,\ell$ grandes por el cuadrado de la diferencia de raíces y la corrección $\le2\sqrt K$. La escala de cola es $\le M\sqrt K$. Integrando la cola exponencial tras esa pérdida se obtiene (4). Para $K$ acotado se aumenta la constante mientras $d$ es acotado y se conserva una pérdida $\ge c_0 M d$ para $d$ grande. Si $d+1>T$ se aumenta la duración del libre a $d+1$. El centro $3(d+1)$ queda por debajo de $Tv-rd$ en al menos $M d/2$ para $\ell$ grande y la escala de cola es $(d+1)^{1/3}$. Esto concluye (4).

## 3. Todos los orígenes

Afirmamos que para todo $q\ge1$ fijo
$$
            \Pr\{O\ge b\}\le C_{q,\nu}(1+b/W)^{-q}
                                       \qquad(b\in\mathbb N).    \tag{5}
$$
En $W\le b\le K/4$ consideramos $a=b,-b$. Si gana algún origen al menos $b$ o a lo sumo $-b$ respectivamente, se tiene por [211, (5)]
$$
           h_{k+a}(T)-h_k(T)+ra\ge C(a,k+a)-C(a,k)
$$
cuando la semilla de $a$ hacia $k+a$ tiene acceso, con fallo $\le C e^{-c_0T}$. En esa comparación también se tiene acceso de $a$ a $k$ por el intercambio. Por (3) y [208, (6)] la diferencia de los términos deterministas de la derecha es
$$
             T D(c,(k-a)/T)-T D(c,k/T)
                                  \ge c_1 M b^2/K
$$
para $K$ grande. En efecto para la primera dirección se separan las raíces en [208, (6)] en orden $(b/K)\sqrt c$. Para la segunda $|K-k|\le1$ da un término principal $O(M/K)$ una vez multiplicado por $T$. Se escoge el exponente $P>\nu+1$ en [208, (6)] con parámetro pequeño comparable con $c$ para que el resto aditivo sea menor. El orden del límite inferior es $S (b/W)^2$. Los errores de (3) tienen norma de cada orden $O(S)$ y el lado izquierdo de la comparación tiene norma de cada orden $O(M\sqrt b)$ por (2) de [216]. Se deduce (5) tomando momentos suficientes. Para $K/4<b\le C_* K$, $C_*$ fijo grande, basta usar el resultado en $\lfloor K/4\rfloor$ y para $K$ acotado basta ajustar la constante.

Para $C_* K\le b\le 2T$ sólo es posible el lado negativo. Tomamos $a=-b$ en la misma comparación. Ahora $d=k+b$, y en la prueba de (4) el centro del libre con duración $\max(T,d+1)$ queda bajo $Tv-rd$ en al menos $c_2 M b$, tomando $C_*$ suficientemente grande. La probabilidad de superar el umbral $-c_2 M b/2$ en $C(a,k)$ es $O_q(b^{-q})$ pues la escala de cola es $\le C M\sqrt b$. En $C(a,k+a)$ usamos (3) y $T D(c,k/T)\le C M$ (para $K$ acotado también por [208, (4)]). Por (2) de [216] con grado ampliado la oscilación a la salida tiene norma de cualquier orden $\le C M\sqrt b$. Así el costo total es $O_q(b^{-q})$, de nuevo aumentando los momentos utilizados. Para $b>2T$ basta la cota del cono $\Pr\{\operatorname{Pois}(T)\ge b\}$. Esto prueba (5) y la primera parte de (1).

## 4. Centrado de la corriente

Para la parte negativa de $Y$ se usa $Y\ge C(0,k)$ cuando hay acceso. Se aplica (3) con $T D(c,k/T)\le C M$, y en el fallo la cota $Y\ge X_k-Tv$. El perfil de entrada es independiente del fallo y su norma se controla por [216]. Así $\|Y^-\|_p\le C S$.

Para la parte superior, la contribución de los orígenes con $d=k-i>4T$ se puede retirar con costo $O(S)$ en cualquier norma fija. En efecto en cada $d$ se requiere acceso, de probabilidad $\le e^{-c_0d}$. Por [216] y la desigualdad triangular $\|X_i\|_{2p}\le C_p M |i|$ aun sin restricción de tamaño. Para el premio con piso basta sumar las cuentas de $d+1$ columnas en duración $T$ y el centro, con norma $\le C_p((d+1)(1+T)+Md)$. Hölder y la suma en $d$ prueban la afirmación.

En $d\le4T$ elegimos un origen ganador $I$ si lo hay, y lo dejamos fuera de las pruebas si no. Se tiene $Y=X_I+C(I,k)$ allí. Para $X_I$ dividimos en $|I|\le W$ y anillos hasta $|I|\le 5T$ de radios $2^j W$. En cada anillo con $j\ge1$ la norma $2p$ del máximo espacial es a lo sumo $C_p M\sqrt{2^j W}$ por [216] en grado ampliado. Multiplicar por la raíz de orden $2p$ de la cota de (5) en el radio anterior permite sumar las normas $p$ con total $\le C S$. El primer trozo se controla directamente.

Para el premio positivo podemos suponer $K$ grande y tomar $R=K^\epsilon$ de [209] con exponente fijo. En los índices $|i|\le W R/8$, el máximo de las partes positivas de $C(i,k)$ es, en el acierto de esa nota, a lo sumo
$$
            S\left(2R^{-4}+\sup_{x\in\mathbb R} L(x,0;0,1)_+\right)
$$
por elegir $x=i/W$, con $k=\lfloor K\rfloor$. Esta cota tiene norma $p$ de orden $S$ por [183, (2)] y la parábola. En el fallo, la norma $m$ del máximo se acota por $C_m S K^{1/m}$ por (4) y la cantidad de índices. Con $m\ge 2p$ suficientemente grande según $\epsilon,p$, Hölder con $O(R^{-100})$ da $O_p(S)$ en norma de orden $p$ restringida al fallo.

Para los índices restantes en $d\le4T$ agrupamos en anillos de radios $2^j W R/8$, $j\ge1$. Por (4) la norma $2p$ del máximo de las partes positivas de los premios en cada anillo es a lo sumo $C_p S(1+2^j W R)^{1/(2p)}$. Se multiplica por $C_{p,q}(2^j R)^{-q/(2p)}$ por (5) y Hölder. Eligiendo $q$ grande según $\epsilon$ se absorbe $W$ y se suma la serie. Cuando $K$ es acotado el mismo argumento sirve con $R=1$ y (4) directamente en el primer trozo. Queda probada (1).

## 5. Varianza observada

Por (1) de [212] para $\xi=0$ se acoplan $X_n/(M\sqrt n)$ y un normal estándar de modo que su diferencia es $O(n^{-5e})$ salvo probabilidad $O(n^{-9e})$. Por [216, (2)] sus normas de cada orden fijo son uniformemente acotadas. Hölder da diferencia de segundo momento $O(n^{-4e})$ y convergencia de todos los momentos absolutos, también con potencia según el orden. Para la corriente se escribe con $K=n$,
$$
              h_0(\ell n)-h_0(0)-\ell n v=Y-X_n(\ell n).
$$
El segundo sumando tiene la misma ley que $-X_n$ con el signo de resta incluido. El primero tiene norma de orden $p$ a lo sumo $C M n^{1/3}$ por (1). Al dividir por $M\sqrt n$ la diferencia en norma es $O_p(n^{-1/6})$. Las medias son cero por estacionariedad del gradiente y el flujo. Se obtiene (2), por ejemplo con $\alpha=\min(4e,1/6)$.

La descomposición por el perfil de salida es análoga al transporte por el perfil de entrada del tomo I, caps. 2 §1 y 26 §1 de `../avances/objetivo_2/manuscrito_equilibrio.md`, `2e10e3e000ea06df`, con revisión favorable `../avances/objetivo_2/revision.md` §§1 y 18, `4621712557d473e9`, consultadas el 14 de diciembre. Allí se emplean (CU) y coeficientes en compactos interiores. La identidad anterior es algebraica. Se obtuvo aquí la aproximación uniforme usando [212], [216] y (1), sin la varianza límite ni la estimación de respuesta del cap. 26. La normalización corresponde a los tiempos $\ell n$ y a la amplitud $M$, no a un tiempo $n$ con una velocidad separada de cero.
