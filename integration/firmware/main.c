#include <neorv32.h>
#include "../../sw/neotpu.h"
int main(void){
 neorv32_rte_setup();
 neorv32_uart0_setup(19200,0);
 int8_t a[16],b[16]; int32_t ref[16],out[16];
 for(int i=0;i<16;i++){a[i]=i-8;b[i]=7-i;}
 if(neotpu_gemm(a,b,ref,4,4,4,0)||neotpu_gemm(a,b,out,4,4,4,1)){
 neorv32_uart0_printf("driver error\n");return 1;}
 for(int i=0;i<16;i++) if(ref[i]!=out[i]){
 neorv32_uart0_printf("mismatch %u\n",(unsigned)i);return 2;}
 neorv32_uart0_printf("NeoTPU PASS, last tile cycles %u\n",(unsigned)NEO_REG(8));
 return 0;
}
