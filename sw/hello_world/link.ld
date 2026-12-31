OUTPUT_ARCH( "riscv" )
ENTRY( _start )

MEMORY
{
  RAM (rwx) : ORIGIN = 0x80000000, LENGTH = 8M
}

SECTIONS
{
  . = ORIGIN(RAM);

  .text : {
    *(.text.init)
    *(.text .text.*)
  }
  PROVIDE (__etext = .);
  PROVIDE (_etext = .);
  PROVIDE (etext = .);
  __DATA_BEGIN__ = .;
  .rodata : {
    *(.rodata .rodata.*)
  }
  __global_pointer$ = . + 0x800;
  .data : {
    *(.data .data.*)
  }
  _edata = .;
  PROVIDE (edata = .);
  . = ALIGN(ALIGNOF(NEXT_SECTION));
  __bss_start = .;
  .bss : {
    *(.bss .bss.*)
    *(COMMON)
    . = ALIGN(64 / 8);
    __BSS_END__ = .;
  }
  _end = .;
}
