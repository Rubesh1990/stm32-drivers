#include <stdint.h>

extern uint32_t _sidata;
extern uint32_t _sdata;
extern uint32_t _edata;

extern uint32_t _sbss;
extern uint32_t _ebss;

extern int main(void);

void Reset_Handler(void)
{
    uint32_t *src;
    uint32_t *dst;

    /* Copy .data */
    src = &_sidata;
    dst = &_sdata;

    while(dst < &_edata)
    {
        *dst++ = *src++;
    }

    /* Clear .bss */
    dst = &_sbss;

    while(dst < &_ebss)
    {
        *dst++ = 0;
    }

    main();

    while(1)
    {
    }
}