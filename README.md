stm32-drivers/
│
├── CMakeLists.txt
├── README.md
├── .gitignore
│
├── cmake/
│   └── arm-gcc-toolchain.cmake
│
├── startup/
│   ├── startup_m7.s
│   ├── vectors.c
│   └── system_init.c
│
├── linker/
│   ├── stm32h745_flash.ld
│   └── memory_map.md
│
├── include/
│   ├── stm32h745xx.h
│   ├── platform.h
│   └── common_types.h
│
├── drivers/
│   ├── gpio/
│   │   ├── include/
│   │   ├── src/
│   │   └── tests/
│   │
│   ├── uart/
│   ├── timer/
│   ├── interrupt/
│   ├── flash/
│   ├── ethernet/
│   ├── spi/
│   └── i2c/
│
├── bsp/
│   └── nucleo_h745zi/
│       ├── include/
│       └── src/
│
├── examples/
│   ├── led_blink/
│   ├── button_interrupt/
│   ├── uart_echo/
│   ├── timer_pwm/
│   ├── flash_demo/
│   └── ethernet_ping/
│
├── tests/
│
├── docs/
│   ├── architecture.md
│   ├── memory_map.md
│   ├── startup_flow.md
│   └── notes.md
│
└── scripts/
    ├── flash.sh
    └── build.sh
