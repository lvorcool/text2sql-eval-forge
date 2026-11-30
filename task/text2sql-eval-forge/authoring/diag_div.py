import json, sys, types, importlib.util
from pathlib import Path
from collections import Counter
rk=types.ModuleType("rewardkit")
def criterion(*a,**k):
    def deco(f): return f
    return deco
rk.criterion=criterion
sys.modules["rewardkit"]=rk

# jaccard pairs
import jieba
rows=[json.loads(l) for l in Path("/app/output/eval_set.jsonl").read_text().splitlines() if l.strip()]
def tok(t): return {x.strip() for x in jieba.lcut(t) if x.strip()}
ts=[(r["id"], r["question"], tok(r["question"])) for r in rows]
pairs=[]
for i in range(len(ts)):
  for j in range(i+1,len(ts)):
    a,b=ts[i][2],ts[j][2]
    if not a or not b: continue
    jac=len(a&b)/len(a|b)
    if jac>=0.8:
      pairs.append((jac, ts[i][0], ts[j][0], ts[i][1], ts[j][1]))
pairs.sort(reverse=True)
print("JACCARD_PAIRS", len(pairs))
for p in pairs[:30]:
  print(f"{p[0]:.3f}\t{p[1]}\t{p[2]}")
  print(" ", p[3])
  print(" ", p[4])

# ast dup
spec=importlib.util.spec_from_file_location("sad","/tests/diversity/sql_ast_diversity.py")
sad=importlib.util.module_from_spec(spec); spec.loader.exec_module(sad)
sigs=[]
ids=[]
for r in rows:
  try:
    s=sad._structure_signature(r["sql"]); sigs.append(s); ids.append(r["id"])
  except Exception as e:
    print("parse_fail", r["id"], e)
c=Counter(sigs)
dups=[(n,s) for s,n in c.items() if n>=2]
dups.sort(reverse=True)
involved=sum(n for n,_ in dups)
print("AST_DUP_RATE", involved/len(sigs), "involved", involved, "unique_dup_sigs", len(dups))
# show which ids share top dup sigs
sig_to_ids={}
for i,s in zip(ids,sigs):
  sig_to_ids.setdefault(s,[]).append(i)
for n,s in dups[:15]:
  print(f"count={n}", sig_to_ids[s][:20])
