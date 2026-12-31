# Makefile using GNU make

PROG = hello

# RISCV_PREFIX = riscv-none-elf-
RISCV_PREFIX ?= riscv64-unknown-elf-

CC = $(RISCV_PREFIX)gcc
RISCV_OBJCOPY ?= $(RISCV_PREFIX)objcopy
RISCV_OBJDUMP ?= $(RISCV_PREFIX)objdump

ifeq ($(RISCV_PREFIX),riscv-none-elf-)
riscv_arch += -march=rv64gc_zicsr -mabi=lp64d
endif
riscv_arch += -mcmodel=medany
CFLAGS  += $(riscv_arch)
ASFLAGS += $(riscv_arch)
LDFLAGS += $(riscv_arch)

LDFLAGS += -nostartfiles -T link.ld
# for newlib
LDFLAGS += --specs=semihost.specs
# for picolibc (cf. https://github.com/picolibc/picolibc/issues/1481)
# LDFLAGS += --specs=picolibc.specs --oslib=semihost

all: $(PROG) $(PROG).bin $(PROG).dis

$(PROG): start.o $(PROG).o

%.bin: %
	$(RISCV_OBJCOPY) -O binary $< $@

%.dis: %
	$(RISCV_OBJDUMP) -d $< > $@

clean:
	rm -f $(PROG) *.o *.bin *.dis

.PHONY: all clean
