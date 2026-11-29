"""Independent rational replay of saved supports and the eight-window cover.

Use --gp in WSL with PARI/GP installed to certify all supplied prime numerals.
"""
import argparse
from collections import Counter
from fractions import Fraction
from math import prod
import json
import re
import subprocess
from pathlib import Path
from Erdos1052H3Branch18223 import valuation
from Erdos1052H3Branch18223Cover import cover

HERE = Path(__file__).resolve().parent


def replay(use_gp):
    audited_primes = set()
    prefix_source = (HERE/"Erdos1052H3Branch18223-audit.gp").read_text()
    prefix = tuple(map(int, re.findall(r"\d+", prefix_source.split("my(X = [")[1].split("]);")[0])))
    opens = [p for p in prefix if p not in (5,13) and all((q+1)%p for q in prefix)]
    upper, coarse, edges = cover(prefix,opens,prefix[-1],(),8)
    assert len(edges)==19 and upper<=coarse<2
    print("67-prime prefix, 8-window coarse upper minus 2:",float(coarse-2))

    witnesses = json.loads((HERE/"Erdos1052H3Branch18223-witnesses.json").read_text())
    for stage in (7,8):
        rows = json.loads((HERE/f"Erdos1052H3Branch18223-cut{stage}.json").read_text())
        print("cut",stage,"ancestry",dict(Counter(row["root"] for row in rows)))
        exponents = []
        for row, choices in zip(rows,witnesses[str(stage)],strict=True):
            X = sorted(row["X"]+choices)
            M = (row["N"]-1)*2**32+1
            assert all(row["N"]<=q<M and q not in row["U"] for q in choices)
            assert len(set(X))==len(X)
            audited_primes.update(X)
            used = {5,13}
            m=e=0
            for i,p in enumerate(X):
                a,b=valuation(p+1,2),valuation(p+1,17)
                m+=a
                e+=b
                odd=(p+1)//(2**a*17**b)
                for q in X[:i]:
                    if odd%q==0:
                        assert q not in used and (q!=2311 or p>=73951)
                        used.add(q)
                        odd//=q
                assert odd==1
            W=prod(Fraction(p+1,p) for p in X)
            j=1
            while 17**j<=M:
                j+=1
            t=sum(p not in used for p in X)
            upper=(W*(1+Fraction(1,2**max(1698,m)))*(1+Fraction(1,17**512))
                   *Fraction(M+1,M-1)**t*Fraction(M+1,M-3)**j*Fraction(17**j,17**j-3))
            core=(1+Fraction(1,2**max(1698,m)))*(1+Fraction(1,17**512))
            assert e<=512 and W*(1+Fraction(1,17**512))<2<=upper/core
            exponents.append(e)
        print(len(rows),"supports survive the 32-window terminal tests with e=512;",
              "consumed 17-valuations",min(exponents),max(exponents))

    if use_gp:
        program="print(vecmin(apply(isprime,["+','.join(map(str,sorted(audited_primes)))+"])))"
        result=subprocess.run(["gp","-fq"],input=program,text=True,capture_output=True,check=True)
        assert result.stdout.strip()=="1" and not result.stderr
        print("PARI isprime verified",len(audited_primes),"distinct primes")


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--gp",action="store_true")
    replay(parser.parse_args().gp)

