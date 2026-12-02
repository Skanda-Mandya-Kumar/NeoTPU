#ifndef NEOTPU_H
#define NEOTPU_H
#include <stdint.h>
#include <stddef.h>
#ifndef NEOTPU_BASE
#define NEOTPU_BASE 0xF0000000u
#endif
#define NEO_REG(o) (*(volatile uint32_t *)(uintptr_t)(NEOTPU_BASE+(o)))
int neotpu_gemm(const int8_t *a,const int8_t *b,int32_t *c,size_t m,size_t k,size_t n,int use_hw);
#endif
