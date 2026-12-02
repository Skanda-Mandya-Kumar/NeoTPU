#include "neotpu.h"
#define MAX_TILE 8
int neotpu_gemm(const int8_t *a,const int8_t *b,int32_t *c,size_t m,size_t k,size_t n,int use_hw){
 if(!a||!b||!c||k>131071) return -1;
 for(size_t i=0;i<m;i++) for(size_t j=0;j<n;j++) c[i*n+j]=0;
 if(!use_hw || m<4 || n<4 || k<4){
 for(size_t i=0;i<m;i++) for(size_t j=0;j<n;j++) for(size_t z=0;z<k;z++) c[i*n+j]+=(int32_t)a[i*k+z]*b[z*n+j];
 return 0; }
 size_t s=NEO_REG(12); if(s==0||s>MAX_TILE) return -2;
 if(NEO_REG(4)&1) return -3;
 for(size_t i=0;i<m;i+=s) for(size_t j=0;j<n;j+=s) for(size_t z=0;z<k;z+=s){
 for(size_t r=0;r<s;r++) for(size_t q=0;q<s;q++){
 NEO_REG(0x100+4*(r*s+q))=(uint8_t)((i+r<m&&z+q<k)?a[(i+r)*k+z+q]:0);
 NEO_REG(0x400+4*(r*s+q))=(uint8_t)((z+r<k&&j+q<n)?b[(z+r)*n+j+q]:0); }
 NEO_REG(0)=0;
 unsigned timeout=100000; while(!(NEO_REG(4)&2)){if(--timeout==0)return -4;}
 for(size_t r=0;r<s&&i+r<m;r++) for(size_t q=0;q<s&&j+q<n;q++) c[(i+r)*n+j+q]+=(int32_t)NEO_REG(0x700+4*(r*s+q));
 } return 0;
}
