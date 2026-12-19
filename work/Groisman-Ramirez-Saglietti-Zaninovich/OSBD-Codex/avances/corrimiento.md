# Candidatos con distinto índice en el directo y en la máscara

**Proposición sin (CU).** En la notación de [objetivo.md](objetivo.md) §15 (CercaDos), fijemos $\theta>0$ y $g(x)=\min(1,e^{\theta x})$. Sean
$$
R_{n,j}(h)=\mathbb E_b g(h_j+b_{j+n}-M(h,b)),\qquad
W_{n,j}(h)=R_{n,j}(\Phi_j h),\qquad n\ge0.
$$
Los índices se levantan respetando las torsiones. Se usa la norma $\|R_n\|^2=\mathbb E_h\sum_{j=1}^P R_{n,j}^2$, y lo mismo para $W_n$. Para constantes que sólo dependen de $\theta$,
$$
\boxed{\displaystyle
\|R_n\|+\|W_n\|\le C_\theta A_\theta^{n}\sqrt D.}
\tag{Corrimiento}
$$
Las dos máscaras en los cuadrados son independientes, con el mismo directo ordinario. En particular para $n=1$ y $z\ge0$,
$$
\mathbb E_h\sum_j
\mathbb P_b\{h_j+1+b_{j+1}\ge M(h,b)-z\}^2
\le C'_\theta e^{2\theta z}D .
$$
El recorte por uno en $g$ importa en la prueba. No se afirma una estimación exponencial de la **ganancia** por encima del máximo.

## 1. Variación del denominador por trasposición

Usamos $p_i=1+\max(h_i,h_{i-1})+b_i-M$ recortado por debajo en cero y $u_i=\mathbb E_b p_i$ de [objetivo.md](objetivo.md) §14, de modo que $\|u\|^2=D$. Para $n,j$ dados escribimos $z=h_j+b_{j+n}-M$ y
$$
C_{ji}=\mathbb E_b[g(z)-g(z-p_i)]\ge0,
$$
con la dependencia en $n$ implícita. Si $i\ne j$ módulo $P$, la marca directa en $i$ sólo cambia el máximo del argumento de $g$, por lo que
$$
R_{n,j}(\Phi_i h)=R_{n,j}(h)-C_{ji}.
$$
Al actualizar la máscara traspuesta en $i$, el máximo también aumenta en $p_i$. Por estacionariedad de la máscara, con $h$ fijo, sumando en todas las marcas la variación media de $g(z)$ es cero. Se deduce
$$
\begin{aligned}
\sum_i C_{ji}
&=\sum_i\mathbb E_b\big[
 g(h_j+(\Psi_i b)_{j+n}-M-p_i)-g(z-p_i)\big]\\
&\le (e^\theta-1)R_{n,j}+e^\theta R_{n+1,j}.
\end{aligned}
\tag{DenCorr}
$$
Sólo contribuyen los residuos de $j+n$ y $j+n+1$, distintos para $P\ge2$. En el primero $b_{j+n}$ sube en uno y $g(x+1)\le e^\theta g(x)$. En el segundo $b_{j+n}$ pasa al máximo de su valor y $1+b_{j+n+1}$. Usamos que el aumento de $g$ es a lo sumo el valor de $g$ en el candidato nuevo y luego quitamos la reducción $p_i$.

## 2. Un corrimiento a partir de la marca propia

En una marca de $j+1$ la altura en ese sitio se vuelve al menos $h_j+1$. Como $g$ es $\theta$-Lipschitz y el aumento del máximo es $p_{j+1}$,
$$
R_{n+1,j}\le W_{n,j+1}+\theta u_{j+1}.
\tag{Subir}
$$
Cada término se evalúa en el perfil anterior a la marca, con la actualización incorporada a la definición de $W$. La desigualdad vale también cuando $n+1$ excede el período.

Aplicamos estacionariedad en el directo a $\sum_j R_{n,j}^2$. Para las marcas en $i\ne j$ se usa la variación de §1. Resulta
$$
\|W_n\|^2-\|R_n\|^2
=\mathbb E_h\sum_j\sum_{i\ne j}(2R_{n,j} C_{ji}-C_{ji}^2)
\le 2\mathbb E_h\sum_j R_{n,j}\sum_i C_{ji}.
$$
En particular, si $x=\|W_n\|$, $y=\|R_n\|$, por (DenCorr), (Subir) y Cauchy–Schwarz,
$$
x^2\le (2e^\theta-1)y^2+2e^\theta y(x+\theta\sqrt D).
$$
Así $x\le C_\theta(y+\sqrt D)$ con constante independiente de $n,P$ y la pendiente. Por (Subir) también $\|R_{n+1}\|\le x+\theta\sqrt D$. La desigualdad (CercaDos) da el inicio $\|R_0\|\le C_\theta\sqrt D$ y la iteración prueba (Corrimiento). En el caso particular $n=1$ el indicador se mayora por $e^{\theta(z+1)}g(h_j+b_{j+1}-M)$, como se requería.
