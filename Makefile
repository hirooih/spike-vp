OS = $(shell uname -s)

# set $(SPIKE_HOME), $(VCML_HOME), $(SYSTEMC_HOME), and $(config)
-include .config.mk

spike-vp-args += -f $(config)

all: spike-vp

VPATH = ./spikevp/src:./spikevp/src/spikevp

CXX ?= g++

INCLUDE = -Ispikevp/include -I$(SPIKE_HOME)/include -I$(VCML_HOME)/include -I$(SYSTEMC_HOME)/include

CXXFLAGS ?= -g
CXXFLAGS += -std=c++17 $(INCLUDE) -Wno-ignored-attributes
CXXFLAGS += -Wall -Wno-overloaded-virtual
# CXXFLAGS += -Wextra -Wno-unused-parameter
ifeq ($(OS),Darwin)
CXXFLAGS += -Wno-format -Wno-unused-but-set-variable
endif

SPIKEVP_INCS = $(addprefix spikevp/include/spikevp/,config.h cpu.h system.h)
OBJS = main.o system.o cpu.o

LDFLAGS += -L $(SPIKE_HOME)/lib -L $(VCML_HOME)/lib
ifeq ($(OS),Linux)
LDFLAGS += -L $(SYSTEMC_HOME)/lib-linux64
else ifeq ($(OS),Darwin)
LDFLAGS += -L $(SYSTEMC_HOME)/lib -L /opt/homebrew/lib
endif

LIBS += -lriscv -lvcml-main -lvcmld -lmwrd -lsystemc
LIBS += -lpthread -lelf
ifeq ($(OS),Darwin)
LIBS += -lslirp
endif
# LIBS += -lstdc++fs -ldl -lrt

$(OBJS): $(SPIKEVP_INCS)

spike-vp: $(OBJS)
	$(CXX) $(CXXFLAGS) $^ $(LDFLAGS) $(LIBS) -o $@

ifeq ($(OS),Linux)
export LD_LIBRARY_PATH=$(SPIKE_HOME)/lib:$(VCML_HOME)/lib:$(SYSTEMC_HOME)/lib-linux64
else ifeq ($(OS),Darwin)
export LD_LIBRARY_PATH=$(SPIKE_HOME)/lib:$(VCML_HOME)/lib:$(SYSTEMC_HOME)/lib
endif

run: spike-vp
	./spike-vp $(spike-vp-args)

clean:
	rm -f spike-vp $(OBJS)

.PHONY: all run clean