.section .text.init
.global _start
_start:
  la sp, _end + 0x2000

  .option push
  .option norelax
  la gp, __global_pointer$
  .option pop

  la t0, __bss_start
  la t1, _end
bss_clear:
  bgeu t0, t1, bss_clear_done
  sd x0, (t0)
  addi t0, t0, 8
  j bss_clear
bss_clear_done:

  call main

.extern _exit
  j _exit

