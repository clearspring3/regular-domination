from itertools import combinations
from pathlib import Path
import ast
import networkx as nx
def audit(row,k):
    n=len(row)
    assert all(0<=a<1<<n and a.bit_count()==n//2 for a in row)
    assert all(not (a>>i)&1 for i,a in enumerate(row))
    assert all((row[i]>>j)&1==(row[j]>>i)&1 for i,j in combinations(range(n),2))
    assert all(x&3 for x in row)
    count=0
    for subset in combinations(range(n),k):
        mask=sum(1<<i for i in subset)
        if all((mask>>i)&1 or (a&mask).bit_count()>=2 for i,a in enumerate(row)):count+=1
    print(n,k,count)
    return count
for n,k,file in [(8,3,'Small'),(16,4,'Witness')]:
    rows=ast.literal_eval(Path(file+'.lean').read_text().split('def rows : List Nat := ')[1].splitlines()[0])
    g=nx.read_graph6(f'witness{n}.g6')
    assert rows==[sum(1<<j for j in g[i]) for i in g]
    assert audit(rows,k)==0 and audit(rows,k+1)>0
