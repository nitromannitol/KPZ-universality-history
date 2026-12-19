# Ley relativa de los dos perfiles en una discrepancia rara

## 1. Resultado

Bajo (CU), para $\rho,\rho+\delta$ en un compacto interior tomamos el par ordinario simultáneo de equilibrios, a tiempo y sitio fijos. Usamos $h^+$ para la pendiente mayor, $h^-$ para la menor y $s_n=\sqrt{\chi(\rho)n/2}$. Escribimos
$$
       X^\pm_x(j/n)=\frac{h^\pm_{x+j}-h^\pm_x+\rho j}{s_n},
       \qquad Z_x=X^-_x(1)-X^+_x(1),
$$
con interpolación lineal en $[0,1]$. Sea $z=\delta\sqrt n$ y
$$
    \Lambda_n=\exp\{(\log(2+n))^{1/40}\}.
$$
Para $f$ de módulo y constante Lipschitz a lo sumo uno en la pareja de perfiles con la norma máxima uniforme, ponemos
$$
 \begin{aligned}
 L&=B-W,\qquad M_0(u)=\sup_{0\le v\le u}W(v),\\
 c_0(f)&=\mathbb E\!\int_0^{M_0(1)} f(L,L+2(M_0-q)^+)\,dq ,
 \end{aligned}
$$
con $B,W$ brownianos estándar independientes en $[0,1]$. Entonces, para algún $e>0$ localmente uniforme y todo $0<z\le1$,
$$
 \boxed{\displaystyle
 \left| \frac{s_n}{\delta n}\,
      \mathbb E[f(X^+_0,X^-_0)\mathbf1_{\{Z_0>0\}}]-c_0(f)\right|
          \le C\big(\Lambda_n^{-e}+z^e\big).}
 \tag{Relativa}
$$
En particular si $p_n=\mathbb P(Z_0>0)$,
$$
 \left|\frac{p_n}{\delta\sqrt n}
             -\frac{2}{\sqrt{\pi\chi(\rho)}}\right|
          \le C\big(\Lambda_n^{-e}+z^e\big).
 \tag{CortoExacto}
$$
Al condicionar en $Z_0>0$ se obtiene con el mismo orden de error en distancia acotada Lipschitz la ley $c_0/c_0(1)$. Se admiten intervalos de pendientes arbitrariamente pequeños respecto de $n^{-1/2}$. El centrado en ambos perfiles usa la pendiente menor.

## 2. Parámetros de la comparación

Usamos [tres antepasados](ramas.md) con $\epsilon=1/8$ y margen $a<1/100$. Fijamos $0<\nu<\min(1/1000,a/20)$ y tomamos
$$
 \begin{aligned}
 M&=\left\lfloor\min(S^\kappa,z^{-1})\right\rfloor,
   & D_0&=M^\nu,\qquad H=M^{2\nu},\\
 R&=M n,\quad T=R^{3/2},& r&=M^{-1/5},\quad s=r^3T,
 \end{aligned}
$$
con $S,\kappa$ de [comparadores](comparadores.md) para $n$ grande. Para $n$ o $M$ acotados las conclusiones resultan de (Corto) aumentando la constante. Suponemos que ambos superan umbrales fijos suficientemente grandes. Así $T\ge r^{-100}$ pues $S^\kappa=n^{o(1)}$. Además $\delta\sqrt R\le1$, $H\ge C_1 D_0$, $H/\sqrt R=o(1)$ y $C H\le r^{-a}$ para toda constante prefijada y $M$ suficientemente grande.

Aplicamos [ventana](ventana.md), con sus sucesos $U,G,\widehat G$ y sus dos equilibrios auxiliares. Denotamos su conjunción por $A$. La ley de los auxiliares a tiempo cero es independiente de $U$, que depende del pasado original hasta $-T$. En las unidades del bloque de longitud $n$ ponemos
$$
      l=\frac{2H}{\sqrt{2\chi M}},\qquad
      F(t)=f(X^+_x,X^-_x)\mathbf1_{\{Z_x>0\}}-c_l(f) Z_x,
                \qquad x=\lfloor n t\rfloor,\quad 0\le t<M .
$$
En el modelo auxiliar usamos la misma fórmula con los perfiles centrados también por $\rho$, y sombreros para $X,Z,F$. Aquí $c_l(f)$ es el coeficiente de [reflejado](reflejado.md).

Queremos controlar la esperanza de $\int_0^M F(t)\,dt$ con su signo. Podemos introducir $\mathbf1_A$ a un costo en valor absoluto $\le C_q z M^{-q}$ para todo $q>0$. En efecto, uniformemente en cada $x$ indicado,
$$
 \mathbb P(Z_x>0,A^c)\le C_p z\sqrt{D_0 M}
                   \left(D_0^{-p}+ e^{-dH^3}\right)
$$
por (RecorteRaro) y (Flancos). Por (MasaCorta) de [bloque](../bloque.md), $\mathbb E F(t)^2\le C z$. Aplicamos Cauchy–Schwarz y elegimos $p$ según $q$ y $\nu$ antes de integrar.

## 3. Una selección por intervalos

Usamos los cuatro árboles de las entradas recortadas a tiempo $-T$, y en cada uno leemos para cada destino $y$ de $[0,2R]$ la posición elegida a tiempo $-s$. Se pueden trasladar las filas por un entero próximo a $cT$ para usar (TresRamas) y (Cambios). En esas estimaciones el radio inicial en unidades de $\tau R$ es $O(H)$ y el de los destinos está acotado. Denotamos por $N$ la suma de sus cuentas de posiciones distintas. En $A$ hay acceso para todos los destinos y las elecciones coinciden con las originales. Definimos en ese suceso
$$
 E=\{t\in[0,M):\ \text{las dos posiciones de las entradas verdaderas en }
                           x=\lfloor nt\rfloor\text{ son distintas}\}.
$$
Es unión de a lo sumo $1+N$ intervalos, por orden en cada lista. Fuera de $A$ puede tomarse vacío.

Marcamos un $t$ si en alguna lista las posiciones hacia $x,x+n$ difieren o si hacia $x$ entre las cuatro listas hay tres o más posiciones distintas. Escribimos $B_t$ para esta condición en $A$. Entonces
$$
             F(t)=\mathbf1_E(t)\widehat F(t)\qquad
                        \text{en }A\setminus B_t .
 \tag{Copiar}
$$
En efecto hacia todos los destinos entre $x$ y $x+n$ cada lista tiene la misma posición de corte por monotonía. Si las dos verdaderas coinciden, las dos alturas tienen en todo el bloque los mismos incrementos, pues sólo difieren en el valor anterior a ese sitio de corte. Si son distintas, por (OrdenCuatro) y porque hay a lo sumo dos sitios, las posiciones de cada verdadera y su auxiliar del mismo signo coinciden. Se copian todos sus incrementos por la misma composición.

También en los bloques marcados tenemos en $A$
$$
                           0\le Z_x\le\widehat Z_x .
$$
En efecto para $x<y$ en la ventana, el elegido auxiliar de mayor pendiente hacia $y$ parte estrictamente a la izquierda del verdadero de mayor pendiente hacia $x$ y por tanto se encuentran. El intercambio en el encuentro da que el incremento auxiliar es menor o igual que el verdadero. Con las dos pendientes menores se usa el auxiliar hacia $x$ y el verdadero hacia $y$ para la desigualdad opuesta. Esto usa sólo los flancos en el corte inicial y vale en las dos lecturas de las marcas.

## 4. Pérdidas por los bloques marcados

Dados los dos pasados hasta $-T$, los cuatro datos recortados son deterministas para la losa fresca. Por (TresRamas) el costo de tres posiciones hacia $x$ es $\le C r^{3-1/8}$. Para el otro tipo de marca, en $A$ cada cambio de grupo en la lista de destinos aporta a lo sumo $n$ valores de $x$, es decir longitud a lo sumo uno en $t$. (Cambios) da un mayorante $N_*$ con esperanza condicional $\le C r^{-2-a}$ y fallo $\le C_p r^p$ en la prueba condicional para estos datos. Al promediar sin condicionar en las localizaciones,
$$
 \frac1M\int_0^M\mathbb P(B_t\mid U)\,dt
       \le C(r^{3-1/8}+M^{-1} r^{-2-a})+C_p r^p
       \le C M^{-23/40}.
$$
Si $U$ es nulo se omiten los términos que lo contienen. Por independencia de los auxiliares respecto de $U$, $\widehat Z_x$ tiene condicionalmente a $U$ su ley ordinaria con momentos acotados de todo orden fijo, por (EspP) y $l\le1$. En $A$ la diferencia de (Copiar) se acota por $C(1+\widehat Z_x)$ y se anula fuera de las marcas. Por Hölder con exponente $100$ para ese mayorante en el producto de la ley dada $U$ y el promedio en $t$,
$$
 \mathbb E\!\left[\mathbf1_A\int_0^M
         |F(t)-\mathbf1_E(t)\widehat F(t)|\,dt\right]
     \le C \mathbb P(U) M^{1-(23/40)(99/100)}
     \le C z M^{0.94}.
$$
Se usó $\mathbb P(U)\le C z M^{(1+\nu)/2}$.

## 5. Centrar sin fijar de antemano los intervalos

Tomamos $K=\lceil M^{0.45}\rceil$. En $A$ con $1+N\le K$, el módulo de $\int_E\widehat F$ se domina por el supremo de (Comparadores). Esta cota depende sólo de las salidas auxiliares, independientes de $U$. Su aporte en esperanza es a lo sumo
$$
 C\mathbb P(U)\left(\log(2M)\sqrt{K l M}+ S^{-\kappa}\right)
       \le C z M^{0.99},
$$
pues $l M\le C M^{1/2+2\nu}$. Para el resto usamos
$$
   \mathbb P(A,\ 1+N>K\mid U)
           \le C M^{(2+a)/5-0.45}+C_p r^p
           \le C M^{-0.048}
$$
por (Cambios) y Markov. Por la segunda cota de (Comparadores) y Cauchy–Schwarz dada $U$, el costo es $\le C\mathbb P(U) l M\, M^{-0.024}\le C z M^{0.99}$. Ninguna de estas pruebas requiere independencia de la selección respecto del par auxiliar.

Finalmente $\mathbb E\int_0^M F(t)\,dt=M\mathbb E F(0)$ por estacionariedad de la pareja verdadera y $\mathbb E Z_0=\delta n/s_n$. Hemos probado
$$
  \left|\mathbb E[f(X^+_0,X^-_0)\mathbf1_{\{Z_0>0\}}]
                 - c_l(f)\,\delta n/s_n\right|\le C z M^{-0.01}.
$$
Por (CoeficienteVisible), $|c_l(f)-c_0(f)|\le C M^{-1/2+2\nu}$. Como $S\ge \Lambda_n^{d}$ para algún $d>0$ localmente uniforme y $n$ grande, concluimos (Relativa). Usar $c_0(1)=\sqrt{2/\pi}$ da (CortoExacto), y el minorante de (Corto) permite dividir por la probabilidad sin perder el orden relativo.

