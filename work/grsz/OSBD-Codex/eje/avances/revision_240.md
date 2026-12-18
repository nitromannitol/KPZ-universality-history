# Revisión adversarial de [240] · Raíz de la brecha y transición de momentos

**14 de diciembre de 2026. Dictamen favorable a (1)–(5) y a la cota de Kolmogórov.** Revisé [240](240_raiz_critica_de_la_brecha_y_transicion_de_momentos.md), SHA-256 de prefijo eff32a5f19c5c2b4. No encontré una brecha. La corrección en el término de $\log\ell$ de (1) es necesaria para un resto uniformemente acotado en el dominio enunciado. El término de $\log N$ sí admite el coeficiente límite.

## 1. Muestreo y alcance de los insumos

Usé las pendientes $r=r(1/\ell),r+\delta$ de [219, §1](219_soportes_y_cuatro_esperas.md), con $\delta>0$, $N=2\ell/\delta^2\to\infty$, $\ell\to\infty$ y $N\le\ell^\nu$ para $\nu\ge1$ fijo. Según [225, §§1–2](225_intensidades_y_brechas_por_punto.md), 67c32f8ad8ef2079, en espacio se condiciona la ocupación del sitio cero. En tiempo se cuenta una vez cada transferencia de discrepancia estrictamente positiva en la columna cero y se traslada el evento de observación al origen. En particular «pagos positivos» en [240] se refiere a esa diferencia de pagos. La brecha $G$ va al punto estrictamente siguiente y es positiva y finita casi seguramente. Se mide en sitios o en tiempo físico, respectivamente. La identidad de control es $p\,\mathbb E^\circ G=1$. La ley de una brecha que contiene un origen ordinario tendría el factor adicional $pG$, y las leyes por unidad de masa de [225, (1)] tendrían otros pesos.

Cotejé los rangos de [230, (1)](230_retornos_y_momentos_de_palm.md), 7bcdb99df5d1d878, [232, (1)–(5)](232_retorno_temporal_microscopico.md), 86ec859ddf6c3ecb, y [239, (3)](239_presencia_y_colas_relativas_en_los_dos_cortes.md), 2c302b38d07cea4f, con sus dictámenes de [230](revision_230.md), [232](revision_232.md) y [239](revision_239.md). Todos emplean la misma brecha por punto. En [239] se permiten avances reales $1\le m\le N$. En la observación temporal el umbral físico de esa estimación es $\ell m$. Para el intervalo físico $[1,\ell]$ se precisa [232]. No se supone independencia entre brechas sucesivas.

## 2. Intensidad y corrección temporal

Puse $M=\sqrt\ell$, $d=\delta/M=\sqrt{2/N}$. Para $N$ grande, $d\le1/2$. Por [208, (4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, $r=-M+O(M^{-2})$ y por tanto $-r-u\asymp M$ en $0\le u\le\delta$. Tanto esa cota como las de [208, §2] son uniformes en el apoyo inicial.

La función $v$ es convexa y de Lipschitz a lo sumo uno por su representación de [208, (1)]. A cualquier parámetro del intervalo le corresponde algún maximizador interior para $M$ grande. Tal dirección es subgradiente de $v$, luego coincide con $v'$ donde ésta existe. Para casi todo $u$ se obtiene, por el primer renglón de [208, (5)] con una pérdida fija menor que uno,
$$
    v'(r+u)=(-r-u)^{-2}+O(M^{-5})
           =(M-u)^{-2}+O(M^{-5}).
$$
El segundo error usa una traslación $O(M^{-2})$ y derivada $O(M^{-3})$ de la función explícita $x^{-2}$ en el rango positivo correspondiente. Sólo se evalúa la expansión de las direcciones óptimas. En particular, no se diferencia ni se resta en las puntas un resto de la expansión de $v$.

Por continuidad absoluta, incluso para $\delta$ mucho menor que $M^{-2}$,
$$
 \Delta v=\frac1{M-\delta}-\frac1M+O(\delta M^{-5}),\qquad
 \frac{\sqrt H}2\Delta v
   =\frac{1}{\sqrt2(1-d)}+O(M^{-3}).
$$
Aquí $\sqrt H=M\sqrt N$ y $\delta\sqrt N=\sqrt2 M$. Como el término principal está acotado, el error relativo $O_\nu(\ell^{-1/16})$ de la **primera** igualdad de [232, (3)] da exactamente (2) de [240]. Conservar el factor $\delta$ al integrar hace que el error siga siendo uniforme aunque el intervalo de pendientes sea muy corto.

## 3. Control integrado de las dos colas

Sea $T(u)=P^\circ(G>u)$. Por [230, (1)] tanto $p_s\sqrt N$ como $p_t\sqrt H$ están acotados arriba y separados de cero. En espacio, para $a_*=p_s\sqrt N$, [239, (3)] da
$$
    |a_*\sqrt u\,T(u)-\sqrt{2/\pi}|
       \le C_\nu\big(u^{-e}+\sqrt{u/N}\big),\qquad 1\le u\le N .
$$
La integral del paréntesis contra $du/u$ cuesta a lo sumo $1/e+2$.

En tiempo $a_*=1$. Desde uno hasta $\ell$, [232, (2) y (5)] dan el mayorante $C_\nu(u^{-1}+(u/\ell)^{1/8})$ para la diferencia respecto de $2/\sqrt\pi$, con integral acotada por $9C_\nu$. De $\ell$ a $H$ tomé $m=u/\ell$. Se tiene
$$
 \sqrt u\,T(u)=
 \frac{\sqrt{2/\pi}+O_\nu(m^{-e}+\sqrt{m/N})}{p_t\sqrt H},
 \qquad
 (p_t\sqrt H)^{-1}=\sqrt2(1-d)+O_\nu(\ell^{-1/16}).
$$
El cambio $du/u=dm/m$ da el mismo costo integrado que en espacio para el error del numerador. El costo adicional es
$$
       O_\nu\big((N^{-1/2}+\ell^{-1/16})\log N\big)=O_\nu(1),
$$
pues $\log N\le\nu\log\ell$. La longitud logarítmica en este paso es $\log N$. Multiplicar el error $N^{-1/2}$ por $\log H$ podría perder la uniformidad. Esto prueba (4) en las dos observaciones.

## 4. Ambos bordes del intervalo y momento completo

Para cada $g>0$ vale
$$
 g^b\mathbf1_{\{L<g\le U\}}
     =L^b\mathbf1_{\{g>L\}}-U^b\mathbf1_{\{g>U\}}
                +b\int_L^U u^{b-1}\mathbf1_{\{g>u\}}\,du.
$$
Al tomar $g=L$ se obtiene cero y al tomar $g=U>L$ queda $U^b$. También funciona para $L=U$. La identidad al promediar emplea por tanto la cola estricta de [239], incluso en las longitudes enteras con masa.

Sea $b$ en un compacto de $(0,\infty)$ con máximo $b_1$, $h=b-1/2$. Por [230] cada borde multiplicado por $a_*$ se acota por $C u^h$ en $u=L,U$. La diferencia de la integral respecto de $b C_* D_h(L,U)$ está acotada por
$$
 b_1\max(L^h,U^h)
          \int_1^R |a_*\sqrt u\,T(u)-C_*|\frac{du}u.
$$
Esto demuestra (3) para los dos signos de $h$ y en $h=0$, sin una constante singular en $1/|h|$.

Para la media completa, $a_*\mathbb E^\circ[G^b\mathbf1_{\{G\le1\}}]\le C$, incluyendo el átomo espacial en uno. Para $G>R$, tomando un orden de cola fijo $s>b_1$ en [230, (1)],
$$
 a_*\left(R^b T(R)+b\int_R^\infty u^{b-1}T(u)\,du\right)
    \le C_s R^h\left(1+\frac{b_1}{s-h}\right).
$$
Ambas contribuciones caben en $C\max(1,R^h)$. La transición da un error aditivo uniforme. Para $b$ fijo separado de $1/2$ ese error puede ser comparable con el principal.

## 5. Tres fórmulas críticas y comprobación de la divergencia

En $b=1/2$, la mitad de $C_*$ es $1/\sqrt{2\pi}$ en espacio y $1/\sqrt\pi$ en tiempo. Así se obtienen las dos primeras líneas de (1). Como $\ell^{-1/16}\log H=O_\nu(1)$, al multiplicar la temporal por (2) queda
$$
 \frac{\log H}{\sqrt{2\pi}(1-d)}
     =\frac{1}{\sqrt{2\pi}}
        \left(\log N+\frac{\log\ell}{1-d}\right)
       +\frac{d\log N}{\sqrt{2\pi}(1-d)} .
$$
El último término es acotado. Como comprobación independiente, la contribución de $\ell<G\le H$ en la media multiplicada por $p_t\sqrt H$ es $(\log N)/\sqrt{2\pi}+O_\nu(1)$ directamente de [239, (3)] y la identidad de bordes. Para $G\le\ell$ se multiplica [232, (4)] por (2), y para $G>H$ basta §4. Esto da la misma tercera línea.

La diferencia entre el principal correcto y el que sustituye el denominador por uno es exactamente
$$
          \frac{\log\ell}{\sqrt{\pi N}\,(1-\sqrt{2/N})}.
$$
Es positiva y no acotada si lo es $(\log\ell)/\sqrt N$. Para $N=\log\ell$ resulta equivalente a $\sqrt{\log\ell/\pi}$. Esa elección lleva a $\delta=\sqrt{2\ell/\log\ell}$ y cumple [219] aunque $\delta$ crezca. Sólo su cociente por $\sqrt\ell$ debe tender a cero. El error acotado de la tercera línea no puede compensar esa diferencia.

## 6. Kolmogórov y órdenes subcríticos en tiempo

Para $|\theta|\le A$ fijo y $R$ suficientemente grande se tiene $1/4\le b=1/2+\theta/\log R\le3/4$. Sea $I_\theta(x)=\int_0^x e^{\theta y}\,dy$. Para todo $x\in[0,1]$, la sustitución $u=R^y$ en (3) y el aporte de $G\le1$ dan
$$
  a_*\mathbb E^\circ[G^b\mathbf1_{\{G\le R^x\}}]
        = b C_*\log R\, I_\theta(x)+O_{A,\nu}(1).
$$
El error es uniforme en $x$ porque $R^{xh}\le e^A$. Para el denominador completo vale la misma fórmula con $x=1$ y el mismo orden de error. Como $I_\theta(1)\ge e^{-A}$, el cociente dista de $I_\theta(x)/I_\theta(1)$ a lo sumo $C_{A,\nu}/\log R$. Fuera de $[0,1]$ se usan las dos cotas de §4 y $R^h=e^\theta$. Esto controla la distancia de Kolmogórov sobre la recta, incluidos los extremos. La ley resultante es la de una brecha de Palm ponderada por su propia potencia $G^b$.

En (5), para $0<b<1/2$ fijo, ambas medias son finitas por [230, (1)] y [232, (5)]. Integro la diferencia de colas en valor absoluto contra $b u^{b-1}du$. En $(0,1)$ la primera línea de [232, (2)] da $O_\nu(\ell^{-1/8})$ por proyección a la primera marginal. Entre $1$ y $\sqrt\ell$ su segunda línea da $C_\nu\ell^{-1/16}u^{-1/2}$. Desde $\sqrt\ell$ hasta infinito las dos colas son a lo sumo $C_\nu u^{-1/2}$. Por ello los dos últimos aportes juntos se acotan por
$$
    C_\nu\frac{b}{1/2-b}
       \left(\ell^{-1/16}+\ell^{-(1/2-b)/2}\right).
$$
Resulta el exponente indicado en (5), para $b$ fijo. Esta estimación no da uniformidad hasta $b=1/2$.

## 7. Dependencias

Cotejé el 14 de diciembre de 2026 el [tomo IX de densidad fija, cap. 204 §1](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y sus [dictámenes §§9 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorables para las hipótesis interiores. Allí el control de la suma aleatoria usa presencia en una ventana y tiempo convertido a unidades de avance. Aquí sólo coincide la integración de excedencias estrictas. La prueba no importa una estimación de esa línea para el intervalo físico $[1,\ell]$ ni afirma un teorema para listas empíricas. La expansión de direcciones de [208, §2] antecede a las estimaciones de discrepancia. [230], [232] y [239] proporcionan las colas y la intensidad sin usar el coeficiente crítico de [240]. No detecté circularidad.
