.syntax unified
.cpu cortex-m7
.thumb

.section .isr_vector
.global g_pfnVectors

g_pfnVectors:
    .word _estack
    .word Reset_Handler