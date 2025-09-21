#include <stddef.h>
#include <stdint.h>


void enable_fpu(void) {
  *(volatile uint32_t *)0xE000ED88 |= (0xF << 20); // set CP10 and CP11 Full Access
}


// Reset entrypoint
__attribute__((naked)) __attribute__((noreturn)) void ResetISR(void) {
  asm volatile("bl    enable_fpu");
  asm volatile("ldr   r0, =__data_start // dst");
  asm volatile("ldr   r1, =__flash_data_start // src");
  asm volatile("ldr   r2, =__flash_data_len // size");
  asm volatile("bl    memcpy"); // Relocate data section to RAM
  asm volatile("bl    main");


  // If main returns, spin.
  asm volatile("b     .");
}


void IntDefaultHandlerISR() { __builtin_trap(); }


// These are provided by the linker script
extern void *__stack_start;
extern void *__stack_end;


// Primary interrupt vector table
__attribute__((section(".vectors"))) const void *Vectors[120] = {
    (void *)(((uintptr_t)&__stack_end) - 4), // initial SP
    ResetISR,                                //  1 0x04 The reset handler
    IntDefaultHandlerISR,                    //  2 0x08 The NMI handler
    // All other interrupts are not handled
};


// ELF entrypoint, not actually called at runtime, but it's a GC root
void *_start_elf(void) { return (void *)&Vectors; }
