# Segunda revisión de [266] · Primitivas exactas y datos de borde

**14 de diciembre de 2026. Dictamen favorable.** Verifiqué el [suplemento del dictamen de 266, §5](revision_266.md), SHA-256 abreviado 4d4fa0009fdb8874, con las definiciones y (1) de [266](266_constante_individual_y_serie_convergente_con_logaritmos.md), 887c0fd4790369e6. La identidad (R1) es exacta para $0<s<1$. Sus tres constantes y los datos en ambos extremos son correctos. Se pueden deducir los datos de [266, §3] sin usar [143]. La prolongación en $s=1$ corresponde a $Y$.

## 1. Derivación de las primitivas

Tomo $s=\xi$, $d=3-s$, $D_0=(1-s)d$, $t=27(1-s)/d^3$, $f=F(t)$ y $h=H(t)$. Se tiene $t'=-54s/d^4$ y $1-t=s^2(9-s)/d^3$. Por los coeficientes de [266, (1)],
$$
 (tH)'_t=F,\qquad
 (1-t)F'_t=\tfrac29 H,
$$
pues $(n+1)C_{n+1}-nC_n=2C_n/(9(n+1))$. Así, con primas en $s$,
$$
 f'=-\frac{12h}{sd(9-s)},\qquad
 h'=-\frac{2s}{D_0}(f-h),\qquad
 Y'''=\frac4{D_0}(f-h).
$$
En particular $sY'''=-2h'$. Para $J_0=Y''$, $J_1=sY''-Y'$ y $J_2=s^2Y''-2sY'+2Y$ vale $J_j'=s^jY'''$. El coeficiente de $f$ en $(\alpha f+\beta h)'$ es $\alpha'-2s\beta/D_0$ y la suma de los dos coeficientes es $(\alpha+\beta)'-12\alpha/(sd(9-s))$. Esto comprueba el sistema que debe satisfacer la tabla.

Para $j=0$, $\alpha_0'=4(9+s)/d^3$ y $(\alpha_0+\beta_0)'=16/d^3$. La primera ecuación da $4[(1-s)(9+s)+2s(1+s)]/d^2=4$, y la segunda se cumple al multiplicar por $sd(9-s)$. El par de $j=1$ se sigue de $sY'''=-2h'$. Para $j=2$ obtengo
$$
 s\beta_0+\beta_2=-4-\frac{4s(1-s)}{3d},\qquad
 (\alpha_2+\beta_2)'=-\frac{16s}{d^3}.
$$
Por tanto $sd(9-s)(\alpha_2+\beta_2)'=12\alpha_2$ y, usando $\alpha_2=-s\alpha_0$,
$$
 D_0\alpha_2'-2s\beta_2
  =-D_0\alpha_0-4s-2s(s\beta_0+\beta_2)
  =4s-\frac{4s(1-s)}{3d}(9-3s)=4s^2 .
$$
Se deduce $J_j=\alpha_j f+\beta_j h+\gamma_j$ en el intervalo conexo $(0,1)$.

## 2. El extremo regular fija las tres constantes

Con $q=2m+1$, $\theta=(1-s)/2$, para $0\le j\le2$ la derivada de cada sumando de $Y$ se acota por
$$
 2^{-j}w_m q^{\overline j}\|\Delta^j h_m\|_\infty
  \le C w_m(m+1)^2\le C'(m+1)^{-3/2}.
$$
La barra denota factorial ascendente. La cota es uniforme en $0\le s\le1$, definiendo $N_q=0$ en $\theta=0$. Los sumandos individuales son racionales regulares allí por la suma finita sobre $n\le m$. El paso al límite en las dos derivadas es válido por tanto también en el borde derecho.

En $s=1$ las contribuciones a $Y,Y',Y''$ son, respectivamente,
$$
 w_m(m+1)(m+2),\qquad w_m q(m+1),\qquad w_m q(q+1)/2 .
$$
Las últimas dos coinciden. Con $\sum B_m v^m=(1-v)^{-1/2}$, las integrales contra $1$ y $v$ en $[0,1]$ valen $2$ y $4/3$. Como $(2m+1)/((m+1)(m+2))=-1/(m+1)+3/(m+2)$, sigue $Y(1)=Y'(1)=Y''(1)=2$. Aquí $t(1)=0$ y $f(1)=h(1)=1$. Los valores de $(J_0,J_1,J_2)$ son $(2,0,2)$ y los de $\alpha_j+\beta_j$ son $(2/3,-2,-14/3)$. La resta da $(\gamma_0,\gamma_1,\gamma_2)=(4/3,2,20/3)$.

En $2Y=J_2+s^2J_0-2sJ_1$ el término constante en $f,h$ es $4(s^2-3s+5)/3$. El coeficiente de $f$ es $-4(1-s)s^2(9-s)/(3d^2)$ y el de $h$ es $-4(1-s)(1-4s^2/(3d^2))$. Al dividir por dos se recupera exactamente (R1).

## 3. El extremo singular y la independencia de [143]

Por Stirling, $nC_n\to c=\sqrt3/(2\pi)$. La telescopía del §1 da $H(1)=9c/2$. Además $C_n=O(1/n)$ para $n\ge1$ implica $f(s)=O(1+|\log s|)$ por $1-t\sim s^2/3$. Cada $\alpha_j f$ tiende a cero. Así se evita calcular la parte constante del logaritmo para fijar los datos. Como $Y$ es de clase $C^2$ hasta cero por la dominación anterior y $(\beta_0,\beta_1,\beta_2)(0)=(-4/9,-2,-4)$, los tres límites dan
$$
 (Y''(0),-Y'(0),2Y(0))
   =(4/3-2c,\ 2-9c,\ 20/3-18c).
$$
Esto evalúa (R1) en cero por límite. Sustituir directamente $F(1)$ en un producto con factor cero carecería de sentido. De $Y(s)=2(1+x)G_{1+x}$ con $x=s/(1-s)$ se recuperan $G=5/3-9c/2$, $g_1=Y'(0)/2-G=2/3-2G$ y $g_2=Y''(0)/4-G-2g_1=4-14c$.

## 4. Verificación de los coeficientes en el extremo regular

En $v=1-s$ se tiene $\theta=v/2$, de modo que en la derivación respecto de $v$ no aparece un signo alternante adicional. Para $k\ge3$,
$$
 \Delta^k h_m(0)=
 \begin{cases}
 -2(-1)^{k-3-m}\binom{k-3}{m},&m\le k-3,\\
 0,&m>k-3 .
 \end{cases}
$$
Se obtiene aplicando $\Delta^{k-3}$ a $-2\mathbf1_{\{n=m\}}$. El multiplicador de Taylor es $2^{-k}q^{\overline k}/k!=2^{-k}\binom{2m+k}k$. La extracción término a término se justifica desde la serie de $Y'''$ de [266, (1)]. Por ejemplo en $|v|\le1/8$ se tiene $|t|\le1728/3375<1$. En $\partial_v^3 Y(1-v)=-Y'''(1-v)$ el sumando de índice $m$ tiene factor $v^m$ con denominador regular y la suma converge normalmente. Integrando tres veces con los datos en $v=0$ sólo contribuyen $m\le k-3$ al grado $k$. Esto evita invocar para órdenes altos la cota de dominación que sólo se probó hasta orden dos.

Como control suplementario recalculé con fracciones exactas los grados $0$ a $220$ por esa diferencia y por (R1). En la segunda evaluación usé $[v^j](2+v)^{-p}=(-1)^j2^{-p-j}\binom{p+j-1}j$ para $p>0$, el término constante para $p=0$ y $27^n C_n=(3n)!/(n!)^3$. Coinciden todos los coeficientes, incluidos los diez publicados. La identidad en el intervalo completo queda demostrada por las primitivas.
