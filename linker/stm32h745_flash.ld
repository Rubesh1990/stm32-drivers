MEMORY
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 2048K
    DTCM  (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

_estack = ORIGIN(DTCM) + LENGTH(DTCM);

SECTIONS
{

    .isr_vector :
    {
        KEEP(*(.isr_vector))
    } > FLASH
    
    .text :
    {
        *(.text*)
    } > FLASH
    
    . = ALIGN(4);
    
    .rodata :
    {
        *(.rodata*)
    } > FLASH

    . = ALIGN(4);
    
    .data :
    {
        _sdata = .;

        *(.data*)

        _edata = .;
    } > DTCM AT > FLASH

    _sidata = LOADADDR(.data);

    .bss :
    {
        _sbss = .;

        *(.bss*)
        *(COMMON)

        _ebss = .;
    } > DTCM
}