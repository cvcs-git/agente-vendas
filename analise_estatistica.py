"""Testes estatísticos simples do piloto (07/12/2026).

A) Por modelo: Cochran Q entre as versões do prompt e McNemar exato entre pares (Holm).
B) Seis modelos locais somados: pergunta como bloco, nº de modelos que acertaram;
   Friedman entre as versões e Wilcoxon pareado entre pares (Holm).
C) Temperatura no v3: temperatura 0 contra a média das três sementes, por pergunta (Wilcoxon).

Uso:
    python analise_estatistica.py
"""
import pandas as pd
from pathlib import Path
R=Path("resultados")
def ler(f):
    out=[]
    for l in (R/f).read_text(encoding="utf-8").splitlines()[1:]:
        x=l.split(";",6)
        out.append(dict(modelo=x[1],q=x[3],ok=int(x[5]=="sim")))
    return pd.DataFrame(out)
NOMES={"gemini-3.8-flash":"gemini","openai/gpt-oss-20b":"gpt-oss Groq","gpt-oss:20b (ollama)":"gpt-oss:20b",
"gemma4:12b (ollama, raciocínio)":"gemma4 rac","gemma4:12b (ollama, sem raciocínio)":"gemma4 sem rac",
"qwen3.5:9b (ollama, raciocínio)":"qwen3.5 rac","qwen3.5:9b (ollama, sem raciocínio)":"qwen3.5 sem rac","qwen2.5-coder:7b (ollama)":"qwen2.5-coder"}
def matriz():
    v1,v2,vv,v3=[ler(f) for f in ["teste_manual_v1.csv","teste_manual_v2.csv","teste_manual_v2_views.csv","teste_manual_v3.csv"]]
    v2v=v2.set_index(["modelo","q"]).ok.copy(); 
    for _,r in vv.iterrows(): v2v[(r.modelo,r.q)]=r.ok
    tabs={"v1":v1.set_index(["modelo","q"]).ok,"v2":v2.set_index(["modelo","q"]).ok,"v2-views":v2v,"v3":v3.set_index(["modelo","q"]).ok}
    d=pd.DataFrame(tabs).reset_index()
    d=d[d.modelo.isin(NOMES)].copy(); d["modelo"]=d.modelo.map(NOMES)
    d["conj"]=d.q.str[0].map({"P":"desenv","V":"valid"})
    return d, v3
import numpy as np, pandas as pd, itertools
from scipy.stats import friedmanchisquare, wilcoxon, binomtest
from statsmodels.stats.contingency_tables import cochrans_q
from statsmodels.stats.multitest import multipletests
d,v3raw=matriz()
V=["v1","v2","v2-views","v3"]
PARES=[("v1","v2"),("v2","v2-views"),("v2-views","v3"),("v1","v3")]
def mcnemar(a,b):
    b01=int(((a==0)&(b==1)).sum()); b10=int(((a==1)&(b==0)).sum()); n=b01+b10
    p=1.0 if n==0 else binomtest(b01,n,0.5).pvalue
    return b01,b10,p
print("=== A) Por modelo, 40 perguntas: Cochran Q (versões) e McNemar exato (Holm dentro do modelo)")
linhas=[]
for m,g in d.groupby("modelo"):
    vs=[v for v in V if g[v].notna().all() and not (g[v].sum()==0 and v=="v3")]
    vs=[v for v in vs if not (m in("gemini","gpt-oss Groq") and v=="v3")]
    q=cochrans_q(g[vs].values)
    ps=[];res=[]
    for a,b in PARES:
        if a in vs and b in vs:
            b01,b10,p=mcnemar(g[a].values,g[b].values); res.append((a,b,b01,b10,p)); ps.append(p)
    adj=multipletests(ps,method="holm")[1]
    print(f"{m:16s} Q={q.statistic:5.2f} p={q.pvalue:.4f} | "+" ; ".join(f"{a}->{b}: +{b01}/-{b10} p={pa:.3f}" for (a,b,b01,b10,p),pa in zip(res,adj)))
locais=["gpt-oss:20b","gemma4 rac","gemma4 sem rac","qwen3.5 rac","qwen3.5 sem rac","qwen2.5-coder"]
print("\n=== B) Seis modelos locais somados, pergunta como bloco (nº de modelos que acertaram, 0 a 6)")
for conj,filtro in [("desenv (30)",d.conj=="desenv"),("desenv sem P16 (29)",(d.conj=="desenv")&(d.q!="P16")),("valid (10)",d.conj=="valid"),("todas (40)",d.conj.notna())]:
    s=d[filtro&d.modelo.isin(locais)].groupby("q")[V].sum()
    fr=friedmanchisquare(*[s[v] for v in V])
    ps=[];txt=[]
    for a,b in PARES:
        diff=s[b]-s[a]
        p=wilcoxon(s[a],s[b],zero_method="wilcox").pvalue if (diff!=0).any() else 1.0
        ps.append(p); txt.append((a,b,s[a].sum(),s[b].sum(),(diff>0).sum(),(diff<0).sum()))
    adj=multipletests(ps,method="holm")[1]
    tot=len(s)*6
    print(f"{conj:20s} Friedman χ²={fr.statistic:5.2f} p={fr.pvalue:.4f}")
    for (a,b,sa,sb,up,dn),p,pa in zip(txt,ps,adj):
        print(f"     {a:8s}->{b:8s}: {sa/tot:5.1%} -> {sb/tot:5.1%} | perguntas que melhoraram {up}, pioraram {dn} | p={p:.4f} Holm={pa:.4f}")
print("\n=== C) Temperatura (v3): temperatura 0 x média das 3 sementes, por pergunta (Wilcoxon)")
def lab(m,s): return m.format(s)
conds={"gemma4 rac":("gemma4:12b (ollama, raciocínio)","gemma4:12b (ollama, raciocínio, temperatura 1, semente {})"),
"gpt-oss:20b":("gpt-oss:20b (ollama)","gpt-oss:20b (ollama, temperatura 1, semente {})"),
"qwen3.5 rac":("qwen3.5:9b (ollama, raciocínio)","qwen3.5:9b (ollama, raciocínio, temperatura 0.6, semente {})")}
t=v3raw.set_index(["modelo","q"]).ok
qs=sorted(v3raw.q.unique())
tot0=[];totS=[]
for m,(r0,rs) in conds.items():
    a=np.array([t[(r0,q)] for q in qs]); b=np.array([np.mean([t[(rs.format(s),q)] for s in (1,2,3)]) for q in qs])
    tot0.append(a);totS.append(b)
    p=wilcoxon(a,b).pvalue if (a!=b).any() else 1
    print(f"{m:12s} t0 {a.mean():.1%} -> fabricante {b.mean():.1%} | melhoraram {(b>a).sum()} pioraram {(b<a).sum()} | p={p:.4f}")
a=np.sum(tot0,0);b=np.sum(totS,0)
print(f"{'3 somados':12s} t0 {a.mean()/3:.1%} -> fabricante {b.mean()/3:.1%} | p={wilcoxon(a,b).pvalue:.4f}")
