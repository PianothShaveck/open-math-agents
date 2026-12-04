"""Numerical quadrature for the two volumes in ordering-asymptotic.md."""
import numpy as np
from scipy.special import beta, betainc, betaincc, roots_legendre


def volumes(order):
    nodes, weights = roots_legendre(order)
    nodes, weights = (1 + nodes) / 2, weights / 2
    t_break = np.sqrt(np.sqrt(2) - 1)
    u_break = t_break / (1 + t_break)
    written = excess = 0.0
    for u_lo, u_hi in [(0.0, u_break), (u_break, 1.0)]:
        for unit, weight in zip(nodes, weights):
            u = u_lo + (u_hi - u_lo) * unit
            t = u / (1 - u)
            base = (1 + t*t)**2 + 1
            split = np.sqrt(max(0.0, 3 - base))
            for lo, hi in [(0.0, split), (split, 1.0)]:
                if hi <= lo:
                    continue
                z = lo + (hi - lo) * nodes
                a = base + z*z
                lower = z*z / (a + z*z)
                top2 = np.minimum(1, a / 3)
                upper = top2 / (a + top2)
                total = betaincc(0.5, 1.25, lower)
                extra = betainc(0.5, 1.25, upper) - betainc(0.5, 1.25, lower)
                factor = (beta(0.5, 1.25) / 7) * a**(-1.25)
                measures = weight * (u_hi-u_lo) / (1-u)**2 * (hi-lo) * weights
                written += np.dot(measures, total * factor)
                excess += np.dot(measures, extra * factor)
    return written, excess


if __name__ == "__main__":
    for order in (16, 32, 64, 128, 256):
        a, b = volumes(order)
        print(f"order={order:3} written={a:.12g} excess={b:.12g} ratio={1+b/a:.12g}")
