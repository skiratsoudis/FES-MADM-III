"""Verify FES-MADM III entropy bounds using reporting-precision supplementary inputs.
Run: python verify_entropy_bounds.py
Requires numpy and scipy. Outputs CSVs in this script's directory.
"""
import argparse
import csv
import itertools
import json
from pathlib import Path
import sys
import numpy as np
import scipy
from scipy.special import xlogy
from scipy.optimize import linprog, minimize


def entropy_terms(p):
    return -xlogy(p, p) / np.log(2)


def entropy(p):
    return float(np.sum(entropy_terms(p)))


def clipped_sum(l, u, target):
    lo, hi = np.min(target-u), np.max(target-l)
    for _ in range(100):
        mid = (lo+hi)/2
        if np.clip(target-mid,l,u).sum() > 1:
            lo = mid
        else:
            hi = mid
    return np.clip(target-(lo+hi)/2,l,u)


def allocate(l,u,q):
    p = l.copy()
    remaining = 1-p.sum()
    for j in np.argsort(q,kind='stable'):
        d = min(max(remaining,0),u[j]-l[j])
        p[j] += d
        remaining -= d
    return p


def ratio_bounds(l,u):
    return l/(l+u.sum()-u), u/(u+l.sum()-l)


def residual(p,l,u):
    return max(abs(p.sum()-1), float(np.max(l-p)), float(np.max(p-u)), 0.)


def verify(l,u):
    n = len(l)
    scale = np.log2(n)
    assert np.all(l>0) and np.all(u>=l) and l.sum()<=1<=u.sum()
    width = u-l
    q = np.divide(entropy_terms(u)-entropy_terms(l),width,out=np.zeros_like(l),where=width>1e-15)
    p_chord = allocate(l,u,q)
    const = float(np.sum(entropy_terms(l))-q@l)
    cert = max(0.,const+q@p_chord)/scale
    lp = linprog(q,A_eq=np.ones((1,n)),b_eq=[1.],bounds=list(zip(l,u)),method='highs')
    if not lp.success:
        raise RuntimeError(lp.message)
    cert_lp = max(0.,const+lp.fun)/scale
    p_max = clipped_sum(l,u,np.zeros_like(l))
    slsqp = minimize(lambda p:-entropy(p), clipped_sum(l,u,(l+u)/2),
        jac=lambda p:(np.log(p)+1)/np.log(2),method='SLSQP',bounds=list(zip(l,u)),
        constraints={'type':'eq','fun':lambda p:p.sum()-1,'jac':lambda p:np.ones_like(p)},
        options={'ftol':1e-12,'maxiter':500})
    if not slsqp.success:
        raise RuntimeError(slsqp.message)
    h_max = entropy(p_max)/scale
    h_slsqp = entropy(slsqp.x)/scale
    candidate = min(entropy(p_chord),entropy(allocate(l,u,-u)))/scale
    return dict(lower_certificate=cert,highs_certificate=cert_lp,
        abs_certificate_difference=abs(cert-cert_lp),maximum=h_max,slsqp_maximum=h_slsqp,
        abs_maximum_difference=abs(h_max-h_slsqp),slsqp_success=slsqp.success,
        slsqp_feasibility_residual=residual(slsqp.x,l,u),highs_feasibility_residual=residual(lp.x,l,u),
        feasible_candidate=candidate)


def exact_min_vertices(l,u):
    n=len(l); values=[]
    for k in range(n):
        other=[j for j in range(n) if j!=k]
        for pattern in itertools.product([0,1],repeat=n-1):
            p=l.copy()
            for j,upper in zip(other,pattern):
                p[j]=u[j] if upper else l[j]
            p[k]=1-p[other].sum()
            if l[k]-1e-12<=p[k]<=u[k]+1e-12:
                values.append(entropy(p)/np.log2(n))
    return min(values)


def save(path,rows):
    with path.open('w',newline='',encoding='utf-8') as f:
        writer=csv.DictWriter(f,fieldnames=list(rows[0]));writer.writeheader();writer.writerows(rows)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--inputs',type=Path,default=Path(__file__).resolve().with_name('verification_inputs.json'))
    parser.add_argument('--output-dir',type=Path,default=Path(__file__).resolve().parent)
    args=parser.parse_args(); args.output_dir.mkdir(parents=True,exist_ok=True)
    data=json.loads(args.inputs.read_text(encoding='utf-8'))
    assert data['alpha']==.6 and len(data['scenarios'])==5
    assert data['supplier_ids']==[f'S{j:02}' for j in range(1,41)]
    assert data['criterion_ids']==[f'X{k}' for k in range(1,11)]
    a,b=np.array(data['anchor_lower']),np.array(data['anchor_upper'])
    cost=np.array(data['cost'],bool)
    rows=[]
    for s,scenario in enumerate(data['scenarios']):
        assert scenario['scenario']==f'S{s}'
        c,r=np.array(scenario['centers']),np.array(scenario['radii'])
        assert c.shape==r.shape==(40,10)
        lo,hi=c-.4*r,c+.4*r
        L=np.where(cost,(b-hi)/(b-a),(lo-a)/(b-a)).T
        U=np.where(cost,(b-lo)/(b-a),(hi-a)/(b-a)).T
        for k,(l,u) in enumerate(zip(L,U),1):
            pl,pu=ratio_bounds(l,u)
            result=verify(pl,pu)
            rows.append(dict(scenario=f'S{s}',criterion=f'X{k}',alpha=.6,**result))
    save(args.output_dir/'solver_comparison_50_cases.csv',rows)
    examples=[]
    for k,example in enumerate(data['worked_example']):
        assert example['criterion']==f'X{k+1}'
        l,u=np.array(example['probability_bounds'],float).T
        result=verify(l,u); hmin=exact_min_vertices(l,u)
        assert result['lower_certificate']<=hmin+1e-12<=result['feasible_candidate']+2e-12
        examples.append(dict(criterion=f'X{k+1}',exact_minimum=hmin,**result))
    save(args.output_dir/'worked_example_vertex_verification.csv',examples)
    summary=(f'Python {sys.version.split()[0]}; NumPy {np.__version__}; SciPy {scipy.__version__}\n'
             f'SLSQP success: {sum(r["slsqp_success"] for r in rows)}/{len(rows)}\n'
             f'Maximum absolute normalized-entropy difference (SLSQP): {max(r["abs_maximum_difference"] for r in rows):.6e}\n'
             f'Maximum absolute normalized-certificate difference (HiGHS): {max(r["abs_certificate_difference"] for r in rows):.6e}\n'
             f'Maximum SLSQP feasibility residual: {max(r["slsqp_feasibility_residual"] for r in rows):.6e}\n'
             f'Maximum HiGHS feasibility residual: {max(r["highs_feasibility_residual"] for r in rows):.6e}\n')
    (args.output_dir/'verification_summary.txt').write_text(summary,encoding='utf-8');print(summary)

if __name__=='__main__':
    main()
