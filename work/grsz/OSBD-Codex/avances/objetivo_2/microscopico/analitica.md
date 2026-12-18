# Dependencia analítica de toda la ley de la interfaz

## 1. Una extensión en dos variables

En [localizar](localizar.md) ponemos $v=(l,z)$ y $|v|=|l|+|z|$. Las probabilidades $\mathbb Q_v$ sobre $C[0,1]$ son mutuamente equivalentes para $v\in\mathbb R^2$. La aplicación se extiende a una función entera de $v\in\mathbb C^2$ con valores en las medidas complejas finitas en variación total. Además para cada $w\in\mathbb R^2$, $1\le p<\infty$,
$$
      \boxed{\displaystyle
       \left\|\frac{d\mathbb Q_v}{d\mathbb Q_w}\right\|_{L^p(\mathbb Q_w)}
                        \le C_p\exp(C_p(|v|+|w|)^3).}
 \tag{LeyEntera}
$$
La extensión es entera con valores en cada uno de esos espacios. En particular esta continuidad absoluta se refiere a la curva **desde** cero. La coordenada $z$ da una traslación por velocidad constante en virtud de (InclinacionInterfaz).

En los cuatro brownianos estándar de [entrada](perfil.md) usamos para $R\ge1$ entero el peso
$$
 L_R(v)=\exp\{l(W_+(R)+W_-(R))
              +2z(B_+(R)-B_-(R))-R(l^2+4z^2)\}.
$$
Condicionando en todo el paisaje y en los brownianos hasta $R$, la esperanza del peso a $R+1$ es el peso a $R$. Además $|L_R(v)|=L_R(\operatorname{Re}v)\exp(R[(\operatorname{Im}l)^2+4(\operatorname{Im}z)^2])$. Definimos en los borelianos de $C[0,1]$
$$
          Q_R(v)(E)=\mathbb E[L_R(v)\mathbf1_{\{J^{[R]}_{0,0}\in E\}}].
$$
Por integrabilidad gaussiana de los pesos localmente uniforme es una función entera en variación total, directamente por la serie de la exponencial. A parámetros reales es la ley recortada buscada por cambio de deriva en cada browniano. En particular difiere de $\mathbb Q_v$ en variación total por $\le C e^{-dR^3}$ para $R\ge C_0(1+|v|)$, por (RecorteInterfaz).

Restando $Q_R$ de $Q_{R+1}$ se puede usar el peso a $R+1$ en ambos. Bajo su parte real de parámetro los recortes se pueden prolongar con las derivas reales hasta el infinito y ambos coinciden con la interfaz completa salvo costo $\le C e^{-dR^3}$. Para el parámetro complejo deducimos
$$
    \|Q_{R+1}(v)-Q_R(v)\|_{\rm TV}
                       \le C \exp(4(R+1)|v|^2-dR^3),
       \qquad R\ge C_0(1+|v|).
$$
La serie da la extensión única de $\mathbb Q_v$ y, aumentando $C_0$,
$$
                 \|\mathbb Q_v-Q_R(v)\|_{\rm TV}\le C e^{-d'R^3}
                              \quad(R\ge C_0(1+|v|)).
 \tag{CapasInterfaz}
$$
Aquí la norma de medidas es la masa de la variación.

## 2. Cambio de referencia

Sean $M=1+|v|+|w|$ y $0<\alpha<1$. Para $R\ge C_0 M$, por Hölder entre los pesos gaussianos a radio $R$ con ley base de deriva $w$,
$$
     |\mathbb Q_v|(E)
       \le e^{C_\alpha R M^2}\,
              (\mathbb Q_w(E)+Ce^{-d'R^3})^\alpha
                       +C e^{-d'R^3}.
$$
En efecto la variación del recorte se domina integrando el módulo del peso en el evento y para el cociente de pesos se toma el momento $1/(1-\alpha)$, acotado por la fórmula gaussiana. Se usó (CapasInterfaz) para ambos recortes. Si $\mathbb Q_w(E)=0$ se lleva $R$ a infinito. Si $q=\mathbb Q_w(E)>0$, para todo $0<\alpha'<\alpha$ elegimos
$$
           R=\left\lceil C_1\big(M+\log(1/q)^{1/3}\big)\right\rceil
$$
con $C_1$ suficientemente grande. Se absorbe $C_\alpha R M^2\le C_{\alpha,\alpha'} M^3+(\alpha-\alpha')\log(1/q)$ por Young. Así
$$
               |\mathbb Q_v|(E)\le C_{\alpha'} e^{C_{\alpha'}M^3}
                                              \mathbb Q_w(E)^{\alpha'}
$$
para cada $\alpha'<1$ positiva. En los conjuntos de nivel de la densidad en módulo esto da una cola de potencia de exponente $1/(1-\alpha')$. Tomando éste mayor que $p$ y luego integrando se obtiene (LeyEntera). En particular para parámetros reales hay equivalencia intercambiando ambos puntos.

Para la holomorfía en $L^p$, las series de Taylor de medidas en cualquier polidisco se acotan coeficiente a coeficiente usando Cauchy en su frontera distinguida y (LeyEntera). En detalle cada medida coeficiente es absolutamente continua respecto de $\mathbb Q_w$ por el argumento de integrar la fórmula de Cauchy sobre conjuntos nulos. Testeando contra funciones simples de norma dual $\le1$ su densidad tiene norma $p$ acotada por el máximo de la cota de (LeyEntera) en la frontera, dividido por el producto de los radios a las potencias del multiíndice. Esto da convergencia absoluta en $L^p$ en cada polidisco menor y la suma coincide por convergencia en variación total.
