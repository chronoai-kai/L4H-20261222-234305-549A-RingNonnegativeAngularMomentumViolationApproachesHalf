# Violation close to one half of the classical bound on a ring by states with nonnegative angular momentum

## Original statement

For every angle $\varphi$ and every $\varepsilon>0$ there are $N\ge0$ and $c_{-N},\dots,c_N\in\mathbb C$ with $\sum_{m=-N}^{N}|c_m|^2=1$ and $c_m=0$ for every $m<0$ such that $\Delta_+(\varphi,\pi/2)=T_{QM}(\varphi,\pi/2)-\sum_{m=1}^{N}m|c_m|^2>\tfrac12-\varepsilon$.

## Source or original work

Shiloh Kiu, Tomasz Paterek and Arseni Goussev, arXiv 2612.00327 version 1, Section V, third paragraph, proved in Section IV B and Appendix A.

## Definitions and assumptions

$T_{QM}(\varphi,\alpha)=\frac{\alpha}{\pi}\sum_{m,n=-N}^{N}(m+n)\,\overline{c_m}\,c_n\,\operatorname{sinc}\big(\alpha(m^2-n^2)\big)e^{-i(m-n)\varphi}$ with $\operatorname{sinc}0=1$ is the transfer of Eq. (17), and the classical bound $B_+=\sum_{m\ge1}\lceil 2m\alpha/\pi\rceil|c_m|^2$ of Eq. (19) equals $\sum_{m\ge1}m|c_m|^2$ at $\alpha=\pi/2$. For states supported on $m\ge0$ a positive violation is what the edition calls an overflow.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section V, Analytical upper bound for alpha equal to pi over 2

https://arxiv.org/pdf/2612.00327v1

Paper 6b2a1d95c055d8e48efa9926 / 3 / s5

SHA-256: d05cb43b987f6ec4118fc39b4f5fd1cffef8db06c9fb5d0ddc40bd4ac39bb332

Page 9, Section V, third paragraph, third sentence, states with nonnegative angular momentum approach one half

Furthermore, states supported entirely on $m\ge0$ can yield a violation arbitrarily close to $1/2$, consistent with our numerical results.
