def shapes(tokens,hidden,ffn):
 if min(tokens,hidden,ffn)<=0: raise ValueError("positive dimensions required")
 return {"qkv":(tokens,hidden,3*hidden),"attention_scores":(tokens,hidden,tokens),"attention_value":(tokens,tokens,hidden),"output":(tokens,hidden,hidden),"ffn_up":(tokens,hidden,ffn),"ffn_down":(tokens,ffn,hidden)}
if __name__=="__main__":
 from performance import estimate
 for tokens in (1,16,64):
  for name,shape in shapes(tokens,64,256).items():
   print(tokens,name,shape,estimate(*shape,8))
