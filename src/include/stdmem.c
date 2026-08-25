#include "stdmem.h"

void memset(void* dest, uint8_t value, size_t n){
    uint8_t* dest8 = (uint8_t*)dest;
    while(n--){
        dest8[n] = value;
    }
}

void memcpy(void* dest, void* src, size_t n){
    volatile uint8_t* d = (volatile uint8_t*)dest;
    const uint8_t* s = (const uint8_t*)src;

    while(n--){
        *d++ = *s++;
    }
}