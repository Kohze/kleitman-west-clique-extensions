"""Finite checks for the exact extension and deletion formulas."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json

if not __debug__:
    raise SystemExit("Enable assertions")


def ids(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask^=bit


def check(n,r):
    words=list(combinations(range(1,n+1),r))
    index={x:i for i,x in enumerate(words)}
    N=len(words)
    universe=(1<<N)-1
    down=[0]*N
    adj=[0]*N
    for i,x in enumerate(words):
        for j,y in enumerate(words):
            if all(a<=b for a,b in zip(y,x)):
                down[i]|=1<<j
            if len(set(x)&set(y))==r-1:
                adj[i]|=1<<j
    wt=[sum(x)-r*(r+1)//2 for x in words]
    out=Counter()
    bases={}
    def edges(F):
        return sum((adj[i]&F).bit_count() for i in ids(F))//2
    def ideal(F):
        return all(down[i]&~F==0 for i in ids(F))
    if n<=5:
        scores=[edges(T) for T in range(1<<N)]
        best=[max(v for j,v in enumerate(scores) if j.bit_count()==s)
              for s in range(N+1)]
        opt=[j for j,v in enumerate(scores) if v==best[j.bit_count()]]
    for L in range(n-r+1):
        for U in range(L+r,n+1):
            t=U-L-r+1
            for a in range(r):
                for b in range(r-a):
                    blocks={}
                    for i,x in enumerate(words):
                        tag=(tuple(z for z in x[:a] if z<=L),
                             tuple(z for z in x[r-b:] if z>U))
                        blocks[tag]=blocks.get(tag,0)|(1<<i)
                    # Enumerate assignments to the records directly.
                    # Precompute all predecessor requirements.
                    req=[]
                    for block in blocks.values():
                        prior=0
                        for i in ids(block):
                            prior|=down[i]
                        req.append((block,prior&~block))
                    # Some different records may be interleaved. Order
                    # by componentwise label sums of the padded records.
                    def key(tag):
                        xs,ys=tag
                        return sum(xs)+(a-len(xs))*(L+1)+sum(ys)+(b-len(ys))*U
                    req=[p for _,p in sorted(zip(blocks,req),key=lambda z:key(z[0]))]
                    current=[0]
                    visited=0
                    for block,prior in req:
                        assert prior&~visited==0
                        visited|=block
                        current.extend([v|block for v in current if not prior&~v])
                    assert visited==universe
                    out["descriptions"]+=len(current)
                    for F in current:
                        assert ideal(F)
                        bases[F]=max(bases.get(F,0),t)
                        if F==universe:
                            continue
                        for i in ids(universe^F):
                            if down[i]&~F!=1<<i:
                                continue
                            c=words[i]
                            d=max(h for h,z in enumerate(c) if z<=U)
                            assert d>=a and c[d]<=L+r
                            accum=F
                            for u in range(c[d],U+1):
                                j=index[c[:d]+(u,)+c[d+1:]]
                                assert (adj[j]&F).bit_count()==wt[i]
                                assert down[j]&~accum==1<<j
                                accum|=1<<j
                                out["lineWords"]+=1
                            out["segments"]+=1
    for F,t in bases.items():
        out["bases"]+=1
        T=universe^F
        B=max(((adj[i]&F).bit_count() for i in ids(T)),default=0)
        delta=min(((adj[i]&F).bit_count() for i in ids(F)),default=0)
        for i in ids(T):
            z=(adj[i]&F).bit_count()
            assert all((adj[j]&F).bit_count()>=z for j in ids(down[i]&T))
        if T:
            assert B==max(wt[i] for i in ids(T) if down[i]&T==1<<i)
        if n>5:
            continue
        for u in range(t+1):
            if T:
                assert max(scores[F|G] for G in range(1<<N)
                           if not F&G and G.bit_count()==u)==scores[F]+B*u+u*(u-1)//2
                out["extensionValues"]+=1
            if F:
                assert max(scores[F^G] for G in range(1<<N)
                           if not T&G and G.bit_count()==u)==scores[F]-delta*u+u*(u-1)//2
                out["deletionValues"]+=1
        if not F or not T:
            continue
        for X in opt:
            h=(F&~X).bit_count()
            y=(X&~F).bit_count()
            if abs(h-y)<=t and max(h,y)<delta-B+1:
                assert min(h,y)==0
                assert edges(F^X)==(h+y)*(h+y-1)//2
                out["twoSigns"]+=1
    return dict(n=n,r=r,**out)


if __name__=="__main__":
    data=[check(n,r) for n in range(3,11) for r in range(2,min(n,6))]
    dest=Path(__file__).resolve().parents[1]/"evidence"/"clique-lines.json"
    if dest.exists():
        assert json.loads(dest.read_bytes())==data
    else:
        dest.write_text(json.dumps(data,indent=2)+"\n",encoding="ascii")
    print(len(data),sum((Counter({k:v for k,v in row.items() if k not in ("n","r")})
                         for row in data),Counter()))
