"""Reachability certificate for positive-boundary decimal profiles."""
from functools import lru_cache
from collections import Counter
import sys
import time

def s(n): return sum(map(int,str(n)))
def machine(h,c,ts):
    start=tuple((0,s(t*h)+s(t*c)) for t in ts)
    states={}
    todo=[(start,0,0)]
    bad=[]
    while todo:
        st,pos,nz=todo.pop()
        key=(st,pos,nz)
        if key in states: continue
        states[key]=len(states)
        for d in range(0 if pos else 1,10):
            ns=[]
            for (carry,remain),t in zip(st,ts):
                x=t*d+carry
                rem=remain-x%10
                if rem<0:break
                ns.append((x//10,rem))
            else:
                p1=min(5,pos+1); z1=min(3,nz+int(d>0))
                if d and p1==5 and z1!=2 and all(s(carry)==rem for carry,rem in ns):bad.append((key,d))
                if all(rem>=1 for _,rem in ns):
                    todo.append((tuple(ns),p1,z1))
    return len(states),bad
def main():
    ts=tuple(map(int,sys.argv[1].split(','))) if len(sys.argv)>1 else tuple(range(1,17))
    targets=[(h,c) for h in range(1,10) for c in range(h,10)]
    if len(sys.argv)>2:targets=[tuple(map(int,sys.argv[2:4]))]
    for h,c in targets:
        t=time.monotonic()
        n,bad=machine(h,c,ts);print(h,c,n,len(bad),round(time.monotonic()-t,2),flush=True)
if __name__=='__main__':main()