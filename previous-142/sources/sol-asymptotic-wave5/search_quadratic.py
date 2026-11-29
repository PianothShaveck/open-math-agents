#!/usr/bin/env python3
"""Search anchored quadratic sheets using all affine circuits on nine terms."""
from itertools import combinations, product
from fractions import Fraction
import sys

Q = 8
D = 768
base = (256, 191, 191, 256, 179, 191, 191, 256)
circuits = tuple(((i, s*(k-j)), (j, -s*(k-i)), (k, s*(j-i)))
                 for i,j,k in combinations(range(9),3) for s in (1,-1))


def paths():
    for sign in (1, -1):
        high = tuple((i%2 == 0) == (sign == -1) for i in range(9))
        for init in product(range(Q), repeat=3):
            b = list(init)
            for j in range(6):
                b.append((3*b[j+2]-3*b[j+1]+b[j]-sign*(-1)**j)%Q)
            yield sign, tuple(b), high


def candidates():
    for sign,b,high in paths():
        options = {}
        for row in circuits:
            rhs = D//4*sum(w*high[i] for i,w in row)
            if rhs >= 0:
                continue
            left = tuple((b[i],-w) for i,w in row if w<0)
            c = abs(sum(w*(i*(i-1)//2) for i,w in row))
            key = left,rhs,c
            options.setdefault(key,row)
        yield sign,b,high,options


def margin(options, caps):
    return max((( -rhs-sum(caps[s]*w for s,w in left), c, row)
                for (left,rhs,c),row in options.items()),
               key=lambda t:Fraction(t[0],t[1]))


def search():
    cases = tuple(candidates())
    caps = list(base)
    print(f'{len(cases)} cases on 9 terms, {len(circuits)} oriented affine circuits each')
    worst = [margin(opts,caps) for _,_,_,opts in cases]
    print('baseline gap', min(Fraction(n,c*D) for n,c,_ in worst),flush=True)
    for order in (range(Q), reversed(range(Q)), (4,1,2,5,6,0,3,7)):
        caps = list(base)
        for j in order:
            for inc in range(256,caps[j],-1):
                trial = caps.copy()
                trial[j] = inc
                if all(any(-rhs > sum(trial[s]*w for s,w in left)
                           for (left,rhs,c) in opts) for _,_,_,opts in cases):
                    caps=trial
                    break
        worst = [margin(opts,caps) for _,_,_,opts in cases]
        print('caps',caps, 'density',Fraction(sum(caps),Q*D),
              'radius', min(Fraction(n,c*D) for n,c,_ in worst),flush=True)


def audit():
    from pathlib import Path
    from collections import Counter
    from math import gcd

    caps = (256, 191, 191, 256, 191, 191, 191, 256)
    pending = {i: {row for (left,rhs,c),row in opts.items()
                   if 4*(-rhs-sum(caps[s]*w for s,w in left)) >= c}
               for i,(_,_,_,opts) in enumerate(candidates())}
    selected = []
    while pending:
        row = min(Counter(row for options in pending.values() for row in options).items(),
                  key=lambda p: (-p[1], p[0]))[0]
        selected.append(row)
        pending = {i: opts for i,opts in pending.items() if row not in opts}
    print(f'{len(selected)} distinct Farkas rows cover all 1024 cases at scaled radius 1/4.')
    with Path('quadratic-farkas.log').open('w') as log:
        print(f'Q={Q} D={D} caps={caps}, exact requested radius=1/{D*4}', file=log)
        print('Each row annihilates constants and linear sequences. The slack is the '
              'endpoint lower bound after subtracting the alternating offset. '
              'The certificate checks 4*slack >= absolute binomial second moment.', file=log)
        for row in selected:
            print('row',row,file=log)
        for sign,sheets,high in paths():
            for index,row in enumerate(selected):
                slack = sum(w*((caps[sheets[i]] if w < 0 else 0) - D//4*high[i])
                            for i,w in row)
                moment = sum(w*(i*(i-1)//2) for i,w in row)
                if 4*slack >= abs(moment):
                    print(f'sign={sign:+} sheets={sheets} row={index} slack={slack} moment={moment}', file=log)
                    break
            else:
                raise AssertionError((sign,sheets))
    with Path('quadratic-moduli.log').open('w') as log:
        print(f'Q={Q} D={D} caps={caps}; all ordered start/differences in each modulus.', file=log)
        totals = [0,0,0]
        for m in range(1, 129):
            allowed = {x: Q*x%m for x in range(m) if D*(Q*x%m) < caps[Q*x//m]*m}
            count = [0,0,0]
            for a,b in product(allowed,range(m)):
                seq = [(a+j*b)%m for j in range(9)]
                if all(x in allowed for x in seq):
                    z = [allowed[x] for x in seq]
                    assert all(z[j+2]-2*z[j+1]+z[j] == 0 for j in range(7))
                    count[0] += 1
            for a,b,c in product(allowed,range(m),range(m)):
                seq = [(a+j*b+j*(j-1)//2*c)%m for j in range(9)]
                if not all(x in allowed for x in seq):
                    continue
                z = [allowed[x] for x in seq]
                d3 = [z[j+3]-3*z[j+2]+3*z[j+1]-z[j] for j in range(6)]
                count[1] += 1
                energy = sum(w*z[j]**2 for j,w in enumerate((1,-1,-3,3,3,-3,-1,1)))
                if not any(d3):
                    assert energy == 48*(z[2]-2*z[1]+z[0])**2
                else:
                    count[2] += 1
                    assert d3 == [d3[0]*(-1)**j for j in range(6)] and abs(d3[0]) == m
                    assert 196608*energy > m*m
            print(f'modulus={m} allowed={len(allowed)} affine={count[0]} quadratic={count[1]} '
                  f'nonlifting={count[2]}',file=log)
            totals = [a+b for a,b in zip(totals,count)]
        print(f'totals affine={totals[0]} quadratic={totals[1]} nonlifting={totals[2]}',file=log)
    return selected


if __name__ == '__main__':
    if sys.argv[1:] == ['--audit']:
        audit()
    else:
        search()
