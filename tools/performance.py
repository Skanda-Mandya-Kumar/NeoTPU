import argparse
from math import ceil
def estimate(m,k,n,s,word_cycles=1):
 if min(m,k,n,s,word_cycles)<=0: raise ValueError("positive dimensions required")
 tiles=ceil(m/s)*ceil(k/s)*ceil(n/s)
 compute=tiles*(3*s-1)
 transfer=tiles*(3*s*s+3)*word_cycles
 return dict(tiles=tiles,compute_cycles=compute,minimum_transfer_cycles=transfer,
             useful_mac_utilization=m*k*n/(compute*s*s),
             estimated_cycles=compute+transfer)
if __name__=="__main__":
 p=argparse.ArgumentParser()
 for name in ("m","k","n","s"): p.add_argument(name,type=int)
 p.add_argument("--word-cycles",type=int,default=1)
 print(estimate(**vars(p.parse_args())))
