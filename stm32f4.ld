/* STM32F411CEU6 Black Pill - Linker Script */

MEMORY
{
   flash (rx)      : ORIGIN = 0x08000000, LENGTH = 512K   /* Flash */
   sram_stack (rw) : ORIGIN = 0x20000000, LENGTH = 16K    /* Stack */
   sram_data  (rw) : ORIGIN = 0x20004000, LENGTH = 80K    /* Data (.data + .bss) */
   sram_heap  (rw) : ORIGIN = 0x20018000, LENGTH = 32K    /* Heap */
}

SECTIONS
{
  /* Code and read-only data */
  .text : {
    KEEP(*(.vectors*))   /* Interrupt vector table */
    *(.text*)            /* All code */
    *(.rodata*)          /* Read-only data */
    *(.got*)
  } > flash

  /* Initialized data */
  .data : {
    *(.data*)
  } > sram_data AT > flash
  /* Flash data section for .data copy */
  __flash_data_start = LOADADDR(.data);
  __flash_data_len   = SIZEOF(.data);
  
  /* Zero-initialized data */
  .bss : {
    *(.bss*)
    *(COMMON)
  } > sram_data

  .tbss : { *(.tbss*) } > sram_data

  /* Optional: discard unused sections */
  /DISCARD/ : {
    *(.swift_modhash*)
    *(.ARM.attributes*)
    *(.ARM.exidx)
    *(.comment)
  }

  /* Debug symbols (optional) */
  .symtab   : { *(.symtab) }
  .strtab   : { *(.strtab) }
  .shstrtab : { *(.shstrtab) }
  .debug    : { *(.debug*) }
}

  /* Stack symbols */
  __stack_start = ORIGIN(sram_stack);
  __stack_end   = ORIGIN(sram_stack) + LENGTH(sram_stack);

  /* Data symbols */
  __data_start  = ORIGIN(sram_data);
  __data_end    = ORIGIN(sram_data) + LENGTH(sram_data);

  /* Heap symbols */
  __heap_start  = ORIGIN(sram_heap);
  __heap_end    = ORIGIN(sram_heap) + LENGTH(sram_heap);


