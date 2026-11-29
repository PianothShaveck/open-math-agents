#!/usr/bin/env python3
"""Report the exact parameters and decimal evaluations of the Wave Five bounds."""
from decimal import Decimal as D, localcontext
from fractions import Fraction


def show(stages, radix, scales):
    with localcontext() as ctx:
        ctx.prec = 52
        logs = [(D(q.denominator)/D(q.numerator)).ln() for q in stages]
        product = D(2)**len(stages)
        loss = Fraction(radix)
        for q, a, s in zip(stages, logs, scales):
            print(f'rho = {q}, log(1/rho) = {a}')
            product *= a
            loss *= s/q
        order = len(stages)+1
        coefficient = D(order)*(product**(D(1)/order))
        print(f'C = {order} * ({2**len(stages)} * product(log(1/rho)))^(1/{order})')
        print(f'C = {coefficient}')
        print(f'z = (C/{order}) * log(2*N)^(1/{order})')
        print(f'radix loss = {radix}, fixed denominator including density factors = {loss}')
        print('variable denominator = product(1 + z/log(1/rho))')


print('Three stages, k >= 9 and N >= 1')
show((Fraction(2,3),Fraction(1723,6144),Fraction(1,16)),
     2**14*33**4*17**2, (1617,400000017,145))
print('Lean comparison via Taylor lower sums for exp:')
print('A < 0.4055 (6 terms), B < 1.2715 (9 terms), C < 2.7728 (12 terms).')
print('4*(8*A*B*C)^(1/4) < 7.356 < 7.365610406345.')
print()
print('Four stages, k >= 17 and N >= 1')
show((Fraction(2,3),Fraction(1723,6144),Fraction(1,16),Fraction(1,256)),
     2**30*33**8*17**4*257**2, (1617,400000017,385,32785))
