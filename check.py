import networkx as nx
from ortools.sat.python import cp_model as cp

def solve(model):
    s=cp.CpSolver()
    s.parameters.num_search_workers=1
    status=s.solve(model)
    if status==cp.INFEASIBLE:return None
    if status!=cp.OPTIMAL:raise RuntimeError(s.status_name(status))
    return s

if __name__=='__main__':
    for m in range(3,9):
        g=nx.read_graph6(f'regular{m}.g6')
        n=len(g)
        a,b=0,n//2
        assert all(g.degree[v]==b and (a in g[v] or b in g[v]) for v in g)
        D={b}|{2**i for i in range(m)}
        assert all(len(set(g[v])&D)>=2 for v in set(g)-D)
        R=set(g)-{a,b}
        S={a,b}
        while R:
            v=max(set(g)-S,key=lambda v:len(R&({v}|set(g[v]))))
            old=len(R)
            R-=set(g[v])|{v}
            S.add(v)
            assert 2*len(R)<old
        print(n,'greedy',len(S),'witness',len(D))
        if m<=4:
            M=cp.CpModel()
            x=[M.new_bool_var(str(v)) for v in g]
            for v in g:M.add(2*x[v]+sum(x[u] for u in g[v])>=2)
            M.minimize(sum(x))
            s=solve(M)
            assert s.objective_value==m+1
            print('CP-SAT optimum',s.objective_value)
