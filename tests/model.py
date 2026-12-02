import random

def systolic(a,b):
 n=len(a); x=[[0]*n for _ in a]; y=[[0]*n for _ in a]; c=[[0]*n for _ in a]
 for t in range(3*n-1):
  for i in range(n):
   for j in range(n): c[i][j]+=x[i][j]*y[i][j]
  x=[[a[i][t-i] if j==0 and 0<=t-i<n else (x[i][j-1] if j else 0) for j in range(n)] for i in range(n)]
  y=[[b[t-j][j] if i==0 and 0<=t-j<n else (y[i-1][j] if i else 0) for j in range(n)] for i in range(n)]
 return c
if __name__=='__main__':
 random.seed(42)
 for n in (2,4,8):
  for _ in range(100):
   a=[[random.randint(-128,127) for _ in range(n)] for _ in range(n)]; b=[[random.randint(-128,127) for _ in range(n)] for _ in range(n)]
   assert systolic(a,b)==[[sum(a[i][k]*b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
 print('300 cycle-model comparisons passed')
