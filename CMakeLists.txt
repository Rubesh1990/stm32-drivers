cmake_minimum_required(VERSION 3.28)

project(stm32_drivers C ASM)

add_executable(app.elf
    startup/startup.c
    startup/startup_m7.s
    examples/led_blink/main.c
)

target_compile_options(app.elf PRIVATE
    -mcpu=cortex-m7
    -mthumb
)

target_link_options(app.elf PRIVATE
    -mcpu=cortex-m7
    -mthumb
    -nostartfiles
    -T${CMAKE_SOURCE_DIR}/linker/stm32h745_flash.ld
    -Wl,-Map=app.map
)