#include "../sw/neotpu.h"
#include <assert.h>
int main(void){
 const int8_t a[]={1,-2,3,4,5,-6},b[]={1,2,3,4,5,6};
 int32_t c[4];
 assert(neotpu_gemm(a,b,c,2,3,2,0)==0);
 assert(c[0]==10 && c[1]==12 && c[2]==-11 && c[3]==-8);
 return 0;
}
