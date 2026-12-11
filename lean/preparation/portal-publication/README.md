# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonvanishing of the first interior residue summand

## Original statement

    For every nonnegative integer $m$ and every real angle $0<\alpha<\pi$, prove that the first summand in the residue formula for the interior diagonal $x=y=\cos\alpha$ of the fundamental solution $K_2$ for the second logarithmic Laplacian is nonzero. After removing the common nonzero factor $2e^{\gamma_E m}/\pi$, where $\gamma_E$ is the Euler–Mascheroni constant, this asks for
    $$
    F_m(\alpha)=
    \sum_{\ell=1}^{m+1}(-1)^\ell\,\ell!\,p_{m+1-\ell,S_2}(-m)
    \sum_{k=0}^{\lfloor\ell/2\rfloor}
    \frac{(1/2)_k^2}{(k!)^2}\,b_{\ell-2k,k}(\alpha)\ne 0.
    $$

## Source or original work

    Bart Rosenzweig and Jonathan Stanfill, On the fundamental solutions of two nonlocal parabolic equations related to logarithmic Laplacians, arXiv preprint, version one, June 2026. Page four, part three of Open Problem One dot Six, using the first line of the residue formula in Theorem One dot Five.

## Definitions and assumptions

    Let $B_j$ be the Bernoulli numbers with $B_1=-1/2$. Set $s_j^{(2)}=-B_j/j$ for $j\ge 1$ and $(a)_k=\prod_{q=0}^{k-1}(a+q)$, with empty product $1$. For $0\le k\le n$, the partial ordinary Bell polynomial and the polynomial built from the sequence $S_2$ are defined by
    
    $$
    \widehat B_{n,k}(z_1,\ldots,z_{n-k+1})=
    \sum_{\substack{u_i\ge 0\\ \sum_{i=1}^{n-k+1}u_i=k\\ \sum_{i=1}^{n-k+1}i u_i=n}}
    \frac{k!}{\prod_{i=1}^{n-k+1}u_i!}
    \prod_{i=1}^{n-k+1}z_i^{u_i},
    \qquad
    p_{n,S_2}(t)=\sum_{k=0}^n\frac{(-1)^k}{k!}
    \widehat B_{n,k}(s_1^{(2)},\ldots,s_{n-k+1}^{(2)})\,t^k.
    $$
    
    The indices $u_i$ are nonnegative integers. In particular $p_{0,S_2}(t)=1$. For $i,k,j\ge 0$, define the angle coefficients using the Kronecker delta $\delta_{j,0}$. The displayed sum for $d_{j,k}$ applies when $j\ge k\ge 1$.
    
    $$
    b_{i,k}(\alpha)=\sum_{j=0}^{\lfloor i/2\rfloor}d_{k+j,k}(\alpha)c_{i-2j}(\alpha),
    \qquad d_{j,0}(\alpha)=\delta_{j,0}.
    $$
    $$
    d_{j,k}(\alpha)=\frac{1}{(2j)!}
    \sum_{h=k}^j \binom{h-1}{k-1}
    \frac{(-1)^{h-k}}{4^h\sin^{2h}\alpha}
    \sum_{v=0}^{2h}(-1)^v\binom{2h}{v}(h-v)^{2j}.
    $$
    
    Use the following finite Bell polynomial expression for $c_j$, given in Remark 2.12 of the paper for $j\ge 0$ and all $0<\alpha<\pi$, including $\alpha=\pi/2$. Here $r_i$ is used for $i\ge 1$.
    
    $$
    r_i(\alpha)=(-1)^i\frac{2^i-2\cos(2\alpha)}{i!},
    \qquad
    c_j(\alpha)=\frac{1}{2\sin\alpha}
    \sum_{k=0}^j\frac{(-1)^k(2k)!}{16^k(k!)^2\sin^{2k}\alpha}
    \widehat B_{j,k}(r_1(\alpha),\ldots,r_{j-k+1}(\alpha)).
    $$
