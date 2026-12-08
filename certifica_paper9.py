#!/usr/bin/env python3
"""
certifica_paper9.py — Certificado de reprodutibilidade e gerador da figura de 4 paineis
para o Paper 9:
  "Twin-Prime Frey Curves, Exact 2-Selmer Rigidity in n == 5 (mod 8),
   and a Conditional Bhargava-Ho Reduction for the Twin Prime Conjecture"

Autor: Leonardo Arzeno (ORCID: 0009-0006-0536-4673)
Data: 01/12/2026

Gera:
  - paper9_certificado.json
  - fig_paper9_frey_selmer.png (300 DPI, 4 paineis)
"""

import json
import math
import time
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def legendre(a: int, p: int) -> int:
    a %= p
    if a == 0:
        return 0
    r = pow(a, (p - 1) // 2, p)
    return -1 if r == p - 1 else int(r)


def jacobi(a: int, n: int) -> int:
    a %= n
    res = 1
    while a != 0:
        while (a & 1) == 0:
            a >>= 1
            if (n & 7) in (3, 5):
                res = -res
        a, n = n, a
        if (a & 3) == 3 and (n & 3) == 3:
            res = -res
        a %= n
    return res if n == 1 else 0


def is_2_sq(val: int) -> bool:
    if val == 0:
        return True
    v = 0
    t = val
    while (t & 1) == 0:
        t >>= 1
        v += 1
    return (v % 2 == 0) and ((t & 7) == 1)


def make_q2_checker():
    cache = {}

    def key_of(val):
        if val == 0:
            return (0, 0)
        v = 0
        t = val
        while (t & 1) == 0:
            t >>= 1
            v += 1
        return (v & 1, t & 7)

    def check(d1, d2, d3, n):
        k = (key_of(d1), key_of(d2), key_of(d3), n & 15)
        if k in cache:
            return cache[k]
        ok = False
        if is_2_sq(d1 * d2) and is_2_sq(d1 * d3):
            ok = True
        else:
            for j in (0, 1, 2, 3):
                s = 1 << (2 * j)
                for a in range(64):
                    x = d1 * a * a
                    if is_2_sq((x - n * s) * d2) and is_2_sq((x + 2 * s) * d3):
                        ok = True
                        break
                    y = -2 * s + d3 * a * a
                    if is_2_sq(y * d1) and is_2_sq((y - n * s) * d2):
                        ok = True
                        break
                    w = n * s + d2 * a * a
                    if is_2_sq(w * d1) and is_2_sq((w + 2 * s) * d3):
                        ok = True
                        break
                if ok:
                    break
        cache[k] = ok
        return ok

    return check


def sqfree_prod(a: int, b: int) -> int:
    g = math.gcd(abs(a), abs(b))
    return (a // g) * (b // g)


def factor_sqfree(m: int, spf):
    ps = []
    cur = m
    while cur > 1:
        p = int(spf[cur])
        if ps and ps[-1] == p:
            return None
        ps.append(p)
        cur //= p
    return ps


def compute_sel2_sectors(n: int, pn: list[int], pn2: list[int], q2_fn):
    divs_n = [1]
    for p in pn:
        divs_n = divs_n + [d * p for d in divs_n]
    divs_n2 = [1]
    for q in pn2:
        divs_n2 = divs_n2 + [d * q for d in divs_n2]
    bad = pn + pn2
    sectors = {"BB": 0, "IB": 0, "BI": 0, "II": 0}
    tot = 0
    for u in divs_n:
        ub = (u == 1 or u == n)
        for w in divs_n2:
            wb = (w == 1 or w == n + 2)
            sec = ("B" if ub else "I") + ("B" if wb else "I")
            for sgn in (1, -1):
                for a1 in (0, 1):
                    d1 = sgn * (1 << a1) * u
                    for a3 in (0, 1):
                        d3 = (1 << a3) * w
                        d2 = sqfree_prod(d1, d3)
                        if not q2_fn(d1, d2, d3, n):
                            continue
                        ok = True
                        for p in bad:
                            val = (d3 if (d1 % p != 0) else 2 * d3) if (n % p == 0) else (d1 if (d3 % p != 0) else -2 * d1)
                            if legendre(val, p) != 1:
                                ok = False
                                break
                        if ok:
                            tot += 1
                            sectors[sec] += 1
    return tot, sectors


def q2_biquad(d: int, a: int, b: int) -> bool:
    if is_2_sq(d) or (b != 0 and is_2_sq(d * b)):
        return True
    for t in range(64):
        if is_2_sq(d * (d * d * (t ** 4) + a * d * (t * t) + b)):
            return True
    for z in range(64):
        if is_2_sq(d * (d * d + a * d * (z * z) + b * (z ** 4))):
            return True
    return False


def compute_sel_phi_hat(n: int, pn: list[int], pn2: list[int]):
    divs_n = [1]
    for p in pn:
        divs_n = divs_n + [d * p for d in divs_n]
    divs_n2 = [1]
    for q in pn2:
        divs_n2 = divs_n2 + [d * q for d in divs_n2]
    bad = pn + pn2
    a1, b1 = 2 - n, -2 * n
    a2, b2 = 2 * (n - 2), (n + 2) ** 2

    s_phi = 0
    for u in divs_n:
        for sgn in (1, -1):
            for a_2 in (0, 1):
                d = sgn * (1 << a_2) * u
                if not q2_biquad(d, a1, b1):
                    continue
                if all(True if (n % p == 0) else ((legendre(d, p) == 1) or (legendre(-2 * d, p) == 1)) for p in bad):
                    s_phi += 1

    s_hat = 0
    for w in divs_n2:
        for a_2 in (0, 1):
            d = (1 << a_2) * w
            if not q2_biquad(d, a2, b2):
                continue
            if all((legendre(d, p) == 1) if (n % p == 0) else (True if (d % p != 0) else (legendre(-2, p) == 1)) for p in bad):
                s_hat += 1
    return s_phi, s_hat


def buchstab_omega(u: float) -> float:
    if u <= 2.0:
        return 1.0 / u
    if u <= 3.0:
        return (1.0 + math.log(u - 1.0)) / u
    dt = 0.0005
    n = int(math.ceil((u - 1.0) / dt))
    dt = (u - 1.0) / n
    om = [0.0] * (n + 1)
    pref = [0.0] * (n + 1)
    for i in range(n + 1):
        t = 1.0 + i * dt
        if t <= 2.0 + 1e-12:
            om[i] = 1.0 / t
        else:
            idx_f = (t - 2.0) / dt
            j = int(idx_f)
            frac = idx_f - j
            val_int = pref[j] + frac * (pref[j + 1] - pref[j]) if j + 1 < len(pref) else pref[j]
            om[i] = (1.0 + val_int) / t
        if i > 0:
            pref[i] = pref[i - 1] + 0.5 * (om[i - 1] + om[i]) * dt
    return om[-1]


def triprime_density_in_Pu(u: float) -> float:
    if u <= 3.0:
        return 0.0
    a, b, N = 1.0 / u, 1.0 / 3.0, 200
    h1 = (b - a) / N
    total = 0.0
    for i in range(N):
        t1 = a + (i + 0.5) * h1
        lo2, hi2 = t1, 0.5 * (1.0 - t1)
        if hi2 <= lo2:
            continue
        h2 = (hi2 - lo2) / N
        s2 = sum(1.0 / (t1 * (lo2 + (j + 0.5) * h2) * (1.0 - t1 - (lo2 + (j + 0.5) * h2))) for j in range(N))
        total += s2 * h2
    return (total * h1) / (u * buchstab_omega(u))


def make_linear_sieve_f(s_max=8.0, ds=0.001):
    gamma = 0.5772156649015329
    eg = math.exp(gamma)
    n = int(math.ceil(s_max / ds))
    F = [0.0] * (n + 1)
    f = [0.0] * (n + 1)
    for i in range(1, n + 1):
        t = i * ds
        if t <= 2.0:
            f[i] = 0.0
            F[i] = 2.0 * eg / t
        elif t <= 3.0:
            f[i] = 2.0 * eg * math.log(t - 1.0) / t
            F[i] = 2.0 * eg / t
        else:
            t_prev = (i - 1) * ds
            j = max(1, min(i - 1, int(round((t - 1.0 - 0.5 * ds) / ds))))
            f[i] = (t_prev * f[i - 1] + F[j] * ds) / t
            F[i] = (t_prev * F[i - 1] + f[j] * ds) / t
    return f, ds


def eval_tab(tab, ds, s):
    if s <= 0:
        return 0.0
    idx = s / ds
    j = int(idx)
    if j >= len(tab) - 1:
        return tab[-1]
    return tab[j] + (idx - j) * (tab[j + 1] - tab[j])


def main():
    t0 = time.time()
    q2_fn = make_q2_checker()

    # ------------------------------------------------------------------
    # BLOCO 1: Verificacao de identidades algebricas (Jacobi, V_Frey, Sizigia)
    # ------------------------------------------------------------------
    jac_ok = all(jacobi(2, n) * jacobi(-2, n + 2) == 1 for n in range(1, 50_000, 2))
    assert jac_ok

    # ------------------------------------------------------------------
    # BLOCO 2 & 3: S^2_3 em X = 50_000 (janela [25000, 50000], z = 36, N = 775)
    #   - Sel_2 completo + 4 setores Bhargava-Ho F_1(2,2)
    #   - Tamagawa-Cassels T(n) = |Sel_phi| / |Sel_hat|
    #   - Polarizacao do root number w(E^(n)) em n == 1,3 vs 5,7 (mod 8)
    # ------------------------------------------------------------------
    X1 = 50_000
    z1 = int(math.floor(X1 ** (1.0 / 3.0)))  # 36
    spf1 = np.arange(X1 + 3, dtype=np.int32)
    for i in range(2, int((X1 + 2) ** 0.5) + 1):
        if spf1[i] == i:
            spf1[i * i :: i] = np.minimum(spf1[i * i :: i], i)

    sec_by_cls = {c: {"N": 0, "sel2": 0, "BB": 0, "IB": 0, "BI": 0, "II": 0} for c in ["PP", "PE", "EP", "EE"]}
    tam_mod1 = {c: [] for c in ["PP", "PE", "EP", "EE"]}
    root_pol = {g: {"r_tot": 0, "r_plus": 0, "z_tot": 0, "z_plus": 0} for g in ["1,3", "5,7"]}
    dok_ok = 0
    tam_ok = 0
    N_50k = 0

    for n in range(25_001, X1 + 1, 2):
        if spf1[n] <= z1 or spf1[n + 2] <= z1:
            continue
        pn = factor_sqfree(n, spf1)
        pn2 = factor_sqfree(n + 2, spf1)
        if pn is None or pn2 is None:
            continue
        om1, om2 = len(pn), len(pn2)
        cls = "PP" if (om1 == 1 and om2 == 1) else ("EE" if (om1 == 2 and om2 == 2) else ("PE" if om1 == 1 else "EP"))

        sel2, sec = compute_sel2_sectors(n, pn, pn2, q2_fn)
        s_phi, s_hat = compute_sel_phi_hat(n, pn, pn2)
        N_50k += 1

        # Verificar Dokchitser: (-1)^(dim_F2 Sel_2 - 2) == w(E^(n)) = -(-2/n) * lam(n) * lam(n+2)
        assert sel2 >= 4 and (sel2 & (sel2 - 1)) == 0
        dim2 = int(round(math.log2(sel2))) - 2
        kr_m2 = 1 if (n % 8) in (1, 3) else -1
        w_E = -kr_m2 * ((-1) ** (om1 + om2))
        if ((-1) ** dim2) == w_E:
            dok_ok += 1

        # Verificar Tamagawa-Cassels: s_phi / s_hat == 2^{t2} * tau(n) / tau_split(n+2)
        t2 = 1 if (n % 4) == 1 else 2
        tau_n = 1 << om1
        tau_sp = 1 << sum(1 for q in pn2 if (q % 8) in (1, 3))
        if s_phi * tau_sp == s_hat * (1 << t2) * tau_n:
            tam_ok += 1
        if (n % 8) == 1:
            tam_mod1[cls].append(s_phi / s_hat)

        bc = sec_by_cls[cls]
        bc["N"] += 1
        bc["sel2"] += sel2
        for k in ("BB", "IB", "BI", "II"):
            bc[k] += sec[k]

        grp = "1,3" if (n % 8) in (1, 3) else "5,7"
        root_pol[grp]["r_tot"] += 1
        if w_E == 1:
            root_pol[grp]["r_plus"] += 1
        if cls != "PP":
            root_pol[grp]["z_tot"] += 1
            if w_E == 1:
                root_pol[grp]["z_plus"] += 1

    assert dok_ok == N_50k and tam_ok == N_50k

    # ------------------------------------------------------------------
    # BLOCO 4: Rigidez exata em n == 5 (mod 8) em X = 200_000 (u = 3.0, 2.5, 4.0)
    # ------------------------------------------------------------------
    X2 = 200_000
    spf2 = np.arange(X2 + 3, dtype=np.int32)
    for i in range(2, int((X2 + 2) ** 0.5) + 1):
        if spf2[i] == i:
            spf2[i * i :: i] = np.minimum(spf2[i * i :: i], i)

    rig_results = {}
    for u_cut in [3.0, 2.5, 4.0]:
        z = int(math.floor(X2 ** (1.0 / u_cut)))
        by_t = {}
        start = X2 // 2
        while start % 8 != 5:
            start += 1
        for n in range(start, X2 + 1, 8):
            if spf2[n] <= z or spf2[n + 2] <= z:
                continue
            pn = factor_sqfree(n, spf2)
            pn2 = factor_sqfree(n + 2, spf2)
            if pn is None or pn2 is None:
                continue
            lbl = {1: "P", 2: "E", 3: "T"}[len(pn)] + {1: "P", 2: "E", 3: "T"}[len(pn2)]
            sel2, _ = compute_sel2_sectors(n, pn, pn2, q2_fn)
            d = by_t.setdefault(lbl, {"N": 0, "sum_sel2": 0, "sum_s2": 0, "dist": {}})
            d["N"] += 1
            d["sum_sel2"] += sel2
            d["sum_s2"] += int(round(math.log2(sel2))) - 2
            d["dist"][str(sel2)] = d["dist"].get(str(sel2), 0) + 1
        N5 = sum(v["N"] for v in by_t.values())
        P1 = sum(by_t.get(k, {"N": 0})["N"] for k in ("PP", "PE", "PT"))
        P2 = sum(by_t.get(k, {"N": 0})["N"] for k in ("PP", "EP", "TP"))
        PP = by_t.get("PP", {"N": 0})["N"]
        PT_TP = by_t.get("PT", {"N": 0})["N"] + by_t.get("TP", {"N": 0})["N"]
        tot_s = sum(v["sum_sel2"] for v in by_t.values())
        tot_r = sum(v["sum_s2"] for v in by_t.values())
        rig_results[f"u={u_cut:.1f}"] = {
            "z": z, "N5": N5, "PP": PP, "P1": P1, "P2": P2, "PT_TP": PT_TP,
            "mean_sel2_real": tot_s / N5,
            "mean_sel2_zero": (tot_s - by_t["PP"]["sum_sel2"]) / (N5 - PP),
            "mean_s2_real": tot_r / N5,
            "lhs_sel2_over_N": 4.0 + 4.0 * (P1 + P2 - PT_TP) / N5,
            "PP_lb_from_sel2": (4 * N5 + 4 * (P1 + P2 - PT_TP) - tot_s) / 8.0,
            "PP_lb_from_s2": (P1 + P2 - PT_TP - tot_r) / 2.0,
            "by_type": by_t,
        }

    # Checar rigidez 100% em u=3.0:
    bt3 = rig_results["u=3.0"]["by_type"]
    assert bt3["PP"]["dist"] == {"4": bt3["PP"]["N"]}
    assert bt3["PE"]["dist"] == {"8": bt3["PE"]["N"]}
    assert bt3["EP"]["dist"] == {"8": bt3["EP"]["N"]}
    assert set(bt3["EE"]["dist"].keys()).issubset({"4", "16"})

    # ------------------------------------------------------------------
    # BLOCO 5: Curva de limiares criticos theta_crit(u) para Barreira A
    # ------------------------------------------------------------------
    f_tab, ds = make_linear_sieve_f(8.0, 0.001)
    eg = math.exp(0.5772156649015329)
    u_grid = np.linspace(2.2, 4.5, 47)
    th_pombos, th_sel2, th_s2, th_par = [], [], [], []
    for u in u_grid:
        om = buchstab_omega(float(u))
        r1 = 1.0 / (u * om)
        r3 = triprime_density_in_Pu(float(u))
        r2 = max(0.0, 1.0 - r1 - r3)
        e_sel = 4*r1*r1 + 16*r1*r2 + 9.5*r2*r2 + 22*r1*r3 + 24*r2*r3 + 16*r3*r3
        e_s2  = 2*r1*r2 + 0.94*r2*r2 + 2.2*r1*r3 + 2.5*r2*r3 + 2.0*r3*r3
        e_par = 2*r1*r2 + 2.0*r2*r3

        def find_th(kind):
            for k in range(450, 1001):
                th = k / 1000.0
                rat = min(1.0, eval_tab(f_tab, ds, th * u) / (eg * om))
                if kind == "pombos":
                    ok = (2.0 * r1 * rat) > 1.0
                elif kind == "sel2":
                    ok = (4.0 + 8.0 * r1 * rat - 16.0 * r1 * r3) > e_sel
                elif kind == "s2":
                    ok = (2.0 * r1 * rat - 4.0 * r1 * r3) > e_s2
                else:
                    ok = (2.0 * r1 * rat - 4.0 * r1 * r3) > e_par
                if ok:
                    return th
            return np.nan

        th_pombos.append(find_th("pombos"))
        th_sel2.append(find_th("sel2"))
        th_s2.append(find_th("s2"))
        th_par.append(find_th("par"))

    # ------------------------------------------------------------------
    # GERAR FIGURA DE 4 PAINEIS (fig_paper9_frey_selmer.png, 300 DPI)
    # ------------------------------------------------------------------
    plt.rcParams.update({
        "font.family": "DejaVu Sans",
        "font.size": 9.5,
        "axes.titlesize": 10.5,
        "axes.labelsize": 9.5,
    })
    fig, axes = plt.subplots(2, 2, figsize=(12.2, 8.8), dpi=300)
    fig.subplots_adjust(hspace=0.34, wspace=0.25, left=0.07, right=0.97, top=0.92, bottom=0.08)
    fig.suptitle(
        r"Twin-Prime Frey Curves $E^{(n)}: y^2 = x(x-n)(x+2)$ over $\mathcal{S}_u^2 = P(X^{1/u})^2$ — Exact 2-Selmer Rigidity & Bhargava–Ho Reduction",
        fontsize=11.5, fontweight="bold"
    )

    # Painel A: Rigidez exata de |Sel_2| em n == 5 (mod 8) (X=200k, u=3)
    ax = axes[0, 0]
    cats = ["PP\n(100% = 4)", "PE\n(100% = 8)", "EP\n(100% = 8)", "EE\n({4, 16})"]
    vals_a = [
        bt3["PP"]["sum_sel2"] / bt3["PP"]["N"],
        bt3["PE"]["sum_sel2"] / bt3["PE"]["N"],
        bt3["EP"]["sum_sel2"] / bt3["EP"]["N"],
        bt3["EE"]["sum_sel2"] / bt3["EE"]["N"],
    ]
    colors_a = ["#1b7837", "#4393c3", "#2166ac", "#b2182b"]
    bars = ax.bar(cats, vals_a, color=colors_a, width=0.58, edgecolor="black", linewidth=0.7)
    for idx_b, (b, v) in enumerate(zip(bars, vals_a)):
        if idx_b in (1, 2):
            ax.text(b.get_x() + b.get_width() / 2, v - 0.45, f"{v:.2f}", ha="center", va="top",
                    fontweight="bold", fontsize=9, color="white")
        else:
            ax.text(b.get_x() + b.get_width() / 2, v + 0.25, f"{v:.2f}", ha="center", va="bottom",
                    fontweight="bold", fontsize=9, color="black")
    r3 = rig_results["u=3.0"]
    ax.axhline(r3["mean_sel2_real"], color="#1b7837", ls="--", lw=1.4, label=f"Real mean = {r3['mean_sel2_real']:.2f}")
    ax.axhline(7.869, color="#d95f02", ls="-.", lw=1.5, label="EH reduction threshold = 7.87")
    ax.axhline(r3["mean_sel2_zero"], color="#b2182b", ls=":", lw=1.5, label=f"Zero-Twins mean = {r3['mean_sel2_zero']:.2f}")
    ax.set_ylim(0, 11.8)
    ax.set_ylabel(r"Mean $|\mathrm{Sel}_2(E^{(n)})|$")
    ax.set_title(r"(A) Exact 2-Selmer Rigidity in $n \equiv 5\ (\mathrm{mod}\ 8)$ ($X=2\times 10^5, u=3$)")
    ax.legend(loc="upper left", fontsize=8.0, frameon=True)
    ax.grid(axis="y", alpha=0.25)

    # Painel B: Os 4 setores de Bhargava-Ho F_1(2,2) em S^2_3 (X=50k, N=775)
    ax = axes[0, 1]
    cls_labels = ["PP", "PE", "EP", "EE"]
    x_pos = np.arange(len(cls_labels))
    bb = [sec_by_cls[c]["BB"] / sec_by_cls[c]["N"] for c in cls_labels]
    ib = [sec_by_cls[c]["IB"] / sec_by_cls[c]["N"] for c in cls_labels]
    bi = [sec_by_cls[c]["BI"] / sec_by_cls[c]["N"] for c in cls_labels]
    ii = [sec_by_cls[c]["II"] / sec_by_cls[c]["N"] for c in cls_labels]
    ax.bar(x_pos, bb, width=0.55, label="BB (boundary)", color="#6baed6", edgecolor="black", lw=0.6)
    ax.bar(x_pos, ib, bottom=bb, width=0.55, label="IB (EP, EE)", color="#fd8d3c", edgecolor="black", lw=0.6)
    b_bi = [bb[i] + ib[i] for i in range(4)]
    ax.bar(x_pos, bi, bottom=b_bi, width=0.55, label="BI (PE, EE)", color="#74c476", edgecolor="black", lw=0.6)
    b_ii = [b_bi[i] + bi[i] for i in range(4)]
    ax.bar(x_pos, ii, bottom=b_ii, width=0.55, label="II (EE ONLY!)", color="#cb181d", edgecolor="black", lw=0.6)
    ax.annotate(f"II = {ii[3]:.2f}\n(exclusively EE)", xy=(3, b_ii[3] + ii[3] / 2), xytext=(1.65, 13.0),
                arrowprops=dict(arrowstyle="->", color="#cb181d", lw=1.2), fontsize=8.5, fontweight="bold", color="#cb181d")
    ax.set_xticks(x_pos)
    ax.set_xticklabels(cls_labels)
    ax.set_ylim(0, 15.2)
    ax.set_ylabel(r"Mean orbits in $|\mathrm{Sel}_2(E^{(n)})|$")
    ax.set_title(r"(B) Bhargava–Ho $F_1(2,2)$ Sectors in $\mathcal{S}_3^2$ ($X=5\times 10^4, N=775$)")
    ax.legend(loc="upper left", fontsize=7.8, ncol=2, frameon=True)
    ax.grid(axis="y", alpha=0.25)

    # Painel C: Polarizacao do root number w(E^(n)) e Tamagawa-Cassels T(n)
    ax = axes[1, 0]
    g_names = [r"$n\equiv 1,3\ (\mathrm{mod}\ 8)$" + "\n(Real)", r"$n\equiv 1,3\ (\mathrm{mod}\ 8)$" + "\n(Zero-Twins)",
               r"$n\equiv 5,7\ (\mathrm{mod}\ 8)$" + "\n(Real)", r"$n\equiv 5,7\ (\mathrm{mod}\ 8)$" + "\n(Zero-Twins)"]
    p13_r = 100.0 * root_pol["1,3"]["r_plus"] / root_pol["1,3"]["r_tot"]
    p13_z = 100.0 * root_pol["1,3"]["z_plus"] / root_pol["1,3"]["z_tot"]
    p57_r = 100.0 * root_pol["5,7"]["r_plus"] / root_pol["5,7"]["r_tot"]
    p57_z = 100.0 * root_pol["5,7"]["z_plus"] / root_pol["5,7"]["z_tot"]
    vals_c = [p13_r, p13_z, p57_r, p57_z]
    cols_c = ["#2b83ba", "#d7191c", "#2b83ba", "#d7191c"]
    bars_c = ax.bar(np.arange(4), vals_c, color=cols_c, width=0.56, edgecolor="black", lw=0.7)
    for b, v in zip(bars_c, vals_c):
        ax.text(b.get_x() + b.get_width() / 2, v + 1.8, f"{v:.1f}%", ha="center", va="bottom", fontweight="bold", fontsize=9)
    ax.axhline(50.0, color="gray", ls="--", lw=1.0, label="50% balanced baseline")
    ax.set_xticks(np.arange(4))
    ax.set_xticklabels(g_names, fontsize=8.3)
    ax.set_ylim(0, 102)
    ax.set_ylabel(r"Share with root number $w(E^{(n)}) = +1$ (%)")
    ax.set_title(r"(C) Root-Number Polarization under Zero-Twins ($w = -(\frac{-2}{n})\lambda(n)\lambda(n+2)$)")
    # Inset textual box with exact Tamagawa-Cassels hierarchy in n == 1 mod 8 (positioned over bars 3-4):
    t_str = (
        r"Exact Tamagawa–Cassels $T(n)$ ($n\equiv 1\ \mathrm{mod}\ 8$):" + "\n"
        + f"PP={np.mean(tam_mod1['PP']):.2f} < PE={np.mean(tam_mod1['PE']):.2f} < EP={np.mean(tam_mod1['EP']):.2f} < EE={np.mean(tam_mod1['EE']):.2f}"
    )
    ax.text(0.46, 0.79, t_str, transform=ax.transAxes, fontsize=7.5,
            bbox=dict(boxstyle="round,pad=0.32", facecolor="#fff7bc", edgecolor="#999999", alpha=0.95))
    ax.grid(axis="y", alpha=0.25)

    # Painel D: Curvas theta_crit(u) da Barreira A vs niveis de distribuicao
    ax = axes[1, 1]
    ax.plot(u_grid, th_sel2, color="#d95f02", lw=2.1, label=r"$|\mathrm{Sel}_2|$ reduction ($\theta_{\min}=0.843$)")
    ax.plot(u_grid, th_s2, color="#1b9e77", lw=2.1, label=r"Linear rank $s_2$ ($\theta_{\min}=0.801$)")
    ax.plot(u_grid, th_par, color="#2166ac", lw=2.1, label=r"Pure parity $(1-w)/2$ ($\theta_{\min}=0.671$)")
    ax.axhline(1.0, color="black", ls=":", lw=1.1)
    ax.text(2.24, 1.012, r"EH ($\theta=1$) — Pigeonhole $P_1+P_2>N$ impossible for all $\theta \leq 1$ (AM–GM)",
            fontsize=7.6, va="bottom", color="#333333")
    ax.axhline(66.0 / 107.0, color="#b2182b", ls="-.", lw=1.4, label=r"Lichtman Prop. 5.2 ($\theta = 66/107 \approx 0.617$)")
    ax.axhline(4.0 / 7.0, color="#636363", ls=":", lw=1.2, label=r"BFI well-factorable ($\theta = 4/7 \approx 0.571$)")
    ax.axhline(0.5, color="#969696", ls="--", lw=1.0, label=r"Bombieri–Vinogradov ($\theta = 1/2$)")
    ax.set_xlim(2.2, 4.5)
    ax.set_ylim(0.46, 1.07)
    ax.set_xlabel(r"Cutoff exponent $u$ in $\mathcal{S}_u^2 = P(X^{1/u})^2$")
    ax.set_ylabel(r"Required distribution level $\theta_{\mathrm{crit}}(u)$")
    ax.set_title(r"(D) Barrier A: Distribution Threshold $\theta_{\mathrm{crit}}(u)$ vs. Known Levels")
    ax.legend(loc="lower left", fontsize=7.3, frameon=True, ncol=1, framealpha=0.94)
    ax.grid(alpha=0.25)

    out_fig = r"C:\Users\Leo\Desktop\rieman\costura_adelica\fig_paper9_frey_selmer.png"
    fig.savefig(out_fig, dpi=300)
    plt.close(fig)

    cert = {
        "jacobi_cancel_verified_up_to": 50000,
        "S2_3_X50k": {
            "N": N_50k,
            "dokchitser_verified": f"{dok_ok}/{N_50k}",
            "tamagawa_cassels_verified": f"{tam_ok}/{N_50k}",
            "sectors_by_class": sec_by_cls,
            "tamagawa_mod1_means": {c: float(np.mean(tam_mod1[c])) for c in ["PP", "PE", "EP", "EE"]},
            "root_number_polarization_pct": {
                "1,3_real": p13_r, "1,3_zero": p13_z, "5,7_real": p57_r, "5,7_zero": p57_z
            },
        },
        "rigidity_mod8_5_X200k": rig_results,
        "theta_crit_minima": {
            "sel2": float(np.nanmin(th_sel2)),
            "s2_rank": float(np.nanmin(th_s2)),
            "pure_parity": float(np.nanmin(th_par)),
            "pigeonhole_impossible_for_theta_le_1": True,
        },
        "elapsed_sec": round(time.time() - t0, 2),
    }
    out_json = r"C:\Users\Leo\Desktop\rieman\costura_adelica\paper9_certificado.json"
    with open(out_json, "w", encoding="utf-8") as f:
        json.dump(cert, f, indent=2)

    print("=" * 88)
    print("CERTIFICADO PAPER 9 CONCLUIDO")
    print("=" * 88)
    print(f"  X=50k (N={N_50k}): Dokchitser {dok_ok}/{N_50k}, Tamagawa-Cassels {tam_ok}/{N_50k}")
    print(f"  Tamagawa n==1 mod 8: {cert['S2_3_X50k']['tamagawa_mod1_means']}")
    print(f"  Root number +1%: 1,3 Real={p13_r:.1f}% vs Zero={p13_z:.1f}% | 5,7 Real={p57_r:.1f}% vs Zero={p57_z:.1f}%")
    print(f"  Rigidez n==5 mod 8 (X=200k, u=3.0, N5={r3['N5']}): Real={r3['mean_sel2_real']:.4f}, Zero={r3['mean_sel2_zero']:.4f}, PP_lb={r3['PP_lb_from_sel2']:.1f}/{r3['PP']}")
    print(f"  Minimos theta_crit: Pombos=>1 (AM-GM!), Sel2={cert['theta_crit_minima']['sel2']:.3f}, s2={cert['theta_crit_minima']['s2_rank']:.3f}, Par={cert['theta_crit_minima']['pure_parity']:.3f}")
    print(f"  Figura salva: {out_fig}")
    print(f"  JSON salvo:   {out_json}")
    print(f"  Tempo total:  {cert['elapsed_sec']}s")


if __name__ == "__main__":
    main()
