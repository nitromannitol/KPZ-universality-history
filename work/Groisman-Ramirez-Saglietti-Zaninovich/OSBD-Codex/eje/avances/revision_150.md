# Revisión independiente de [150] · Umbral con dos correcciones

**13 de diciembre de 2026. Dictamen favorable bajo las entradas indicadas.** Verifiqué (1), los dos regímenes puntuales y de campo, las interpolaciones y la necesidad para sucesiones que pueden oscilar. Tomé [149, (1)] como hipótesis. De esa desigualdad basta $c_{\rm fis}>0$. No encontré una laguna que requiera alterar el umbral o la prueba. Preciso en §3 el sentido de la tensión en presencia de alturas infinitas.

## 1. Alcance y constantes

El argumento necesita [59, (2)–(3)] con la ley gráfica original de procesos de Poisson independientes de tasa uno, [148, (2)] para la forma y [115, (2)] para cualquier pendiente de apoyo determinista. Se puede fijar una sola vez $0<\epsilon<1/100$. En particular las dos últimas entradas son estimaciones deterministas en el argumento $\ell$. Las restricciones de grado de las comparaciones que se usaron para probar esas estimaciones no se trasladan a $K$ ni a $k$ en [150]. Sería insuficiente invocar [148, (3)–(4)] para los grados grandes. [150] usa directamente [59] para el término aleatorio.

Se mantienen los dos parámetros tendiendo a infinito y el grado polinómico arbitrario **fijo** de [59], también para el sentido necesario. Se conservan las dos columnas extremas, la convención de los relojes en $[u,v)$, las variantes de redondeo de [59, §2] y las escalas deterministas equivalentes. La conclusión se entiende para cada compacto fijo de $U$. No se infiere ninguna tasa uniforme al variar el grado ni una afirmación hasta la diagonal.

## 2. Comparación directa del campo

Pongo $c=c_{\rm fis}$, $\beta=1+\ell^{-1/2}$, $s_K=\sqrt\ell K^{1/3}$ y $X^G=B^G$ de [59, (1)]. En el evento de finitud simultánea de [59], para cada alternativa de redondeo se resta la misma altura cruda en los dos campos. De $g=\ell+2\sqrt\ell-v$ resulta
$$
 Y^G-X^G=\frac{K(v_2-v)}{\sigma}(t-s)
                  +(b_\ell-\beta)\frac{\tau}{\sigma}(y-x).
$$
En particular el signo temporal que queda al utilizar el centro truncado es negativo. Recalculando los errores,
$$
 \begin{split}
 \frac{K(v_2-v)}{\sigma}+c\omega
    &= c\omega(1-s_K/\sigma)
       +O_\epsilon(\omega\ell^{-1/100+\epsilon})=o(\omega),\\
 |b_\ell-\beta|\frac{\tau}{\sigma}
    &= O(K^{1/3}\ell^{-3/2})
     = O(\sqrt\omega\,\ell^{-1/4}).
 \end{split}
$$
La primera línea usa $K\ell^{-2}=\omega s_K$. En la segunda, $\tau\sim2\ell K^{2/3}$ y [115] da $O(\ell^{-2})$ para la diferencia de pendientes. El término espacial puede crecer para grados mayores que $9/2$, y cuando $\omega$ tiende a cero tampoco necesitamos que sea $o(\omega)$. La cota $\sqrt\omega/(1+\omega)\le1/2$ cubre ambos extremos. Esto explica por qué los meros equivalentes de las escalas alcanzan.

El error normalizado de (1), denotado $E_{\mathcal C}$, queda acotado por el supremo de [59, (2)] más un error determinista que tiende a cero por la acotación de $t-s,y-x$. Los perfiles extremos controlan simultáneamente el supremo absoluto por monotonía incluso con un perfil distinto en cada punta. Se hereda la medibilidad de [59, §6] y el convenio de error infinito fuera de la finitud común, cuyo fallo tiene probabilidad tendiente a cero.

Si $\omega\to r<\infty$, se puede retirar el divisor $1+\omega$ y sustituir $\omega$ por $r$. Si $\omega\to\infty$,
$$
 \sup_{\mathcal C,G}|Y^G/\omega+c(t-s)|
 \le (1+1/\omega)E_{\mathcal C}
      +\|\mathcal L\|_{\mathcal C}/\omega
 \ \xrightarrow{\mathbb P}\ 0 .
$$
La norma es finita casi seguramente por continuidad. Con $m=\min_{\mathcal C}(t-s)>0$ en un compacto no vacío, con probabilidad tendiente a uno todos los valores son finitos y están por debajo de $-cm\omega/2$.

## 3. Altura individual

Para $K=k$, $\ell=t/k$, la escala es exactamente $s_k=\sqrt t\,k^{-1/6}$ y
$$
 Y_{\rm pt}^G=\frac{h_G(t,k)-kg(\ell)}{s_k}
                -c\omega+O_\epsilon(\omega\ell^{-1/100+\epsilon}).
$$
[59, §6] ya contabiliza las $k$ columnas y el desfase de un índice con el centro del campo. No se agrega un segundo ajuste por pendiente. Las alturas extremas centradas físicamente convergen juntas a la misma variable Tracy–Widom y su diferencia normalizada tiende a cero en probabilidad. El encierro consiguiente vale para todos los perfiles, incluidas las selecciones según los relojes. Así se obtienen la ley puntual trasladada cuando $\omega\to r<\infty$ y la convergencia simultánea después de dividir por $\omega$ cuando $\omega\to\infty$.

La frase «es tensa» de [150, §2] se entiende como acotación asintótica en probabilidad del supremo del módulo de las alturas centradas físicamente y normalizadas. Para cada índice la semilla aún puede valer $-\infty$. Si se quieren leyes de variables reales, se puede poner cero en los cocientes en el fallo común de finitud. Basta exigir una marca de cada columna en su intervalo sucesivo de duración $\ell$, evento suficiente con probabilidad al menos $1-ke^{-\ell}\to1$. Este convenio auxiliar deja intactas todas las conclusiones.

## 4. Interpolación y necesidad

Para un compacto ampliado $\mathcal C'\Subset U$ que contenga en su interior a $\mathcal C$, todos los vértices que se usan para interpolar sobre $\mathcal C$ pertenecen a $\mathcal C'$ eventualmente. En la finitud común sobre $\mathcal C'$, los ceros de sustitución no intervienen. La combinación multilineal es convexa y reproduce exactamente $t-s$, incluso si $\omega$ crece arbitrariamente respecto de la inversa del paso de la malla. El error de (1) para el interpolado está acotado por $E_{\mathcal C'}$ más el módulo de continuidad de $\mathcal L$ en $\mathcal C'$ al diámetro máximo de esas celdas, dividido por $1+\omega$. Esto basta para la convergencia local uniforme en probabilidad en el acoplamiento y en ley en $C(U)$ en el régimen finito, así como para la afirmación reescalada en el infinito.

Finalmente $(K/T^{15/19})^{19/6}=K^{2/3}\ell^{-5/2}$ y vale la misma identidad puntual. La suficiencia es el caso $r=0$. Si el cociente no tiende a cero, se extrae una subsucesión con $\omega$ acotado inferiormente por una constante positiva y luego con límite $r\in(0,\infty]$. Para el campo interpolado se evalúa en $(0,0;0,1)$, aplicación continua en la topología indicada, aunque el punto no sea vértice. En ambos problemas un límite infinito fuerza escape a $-\infty$ en probabilidad. Uno finito traslada la ley real por $-cr\ne0$, lo cual la modifica por el argumento de intervalos de [150]. Ninguna selección de perfiles compensa ese cambio. El criterio exacto al exponente crítico es el pequeño $o$ enunciado. Una especificación sólo como $K=T^{15/19+o(1)}$ o $k=t^{15/19+o(1)}$ no decidiría el régimen.
