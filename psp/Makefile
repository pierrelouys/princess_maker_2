# Native PSP target. Shared game code is in ../src, PSP-only code in src/ here.
TARGET = PM2PORT
CORE = ../src
CORE_OBJS = fs gaiji dsksel savedata ending pt1 gfx font_fallback symtab calendar game bb prims pmd mmd sasb music musya loadscr mainscr pcalc items itemwin wingrp vvram anime util helpers schedule txfeed tour iconwin profwin ivent girlwin namein main
OBJS = $(addprefix $(CORE)/,$(addsuffix .o,$(CORE_OBJS))) src/platform_psp.o src/log_psp.o

INCDIR = $(CORE)
CFLAGS = -O2 -G0 -Wall -Wextra -std=c99 -DPSP=1
CXXFLAGS = $(CFLAGS) -fno-exceptions -fno-rtti
ASFLAGS = $(CFLAGS)
# PSPSDK build.mak/specs already link -lpspuser and -lpsputility.
# List only additional libraries here to avoid duplicate/out-of-order import stubs.
LIBS = -lpspgu -lpspaudio -lpspsascore -lm

BUILD_PRX = 1
PSP_FW_VERSION = 660
EXTRA_TARGETS = EBOOT.PBP
EXTRA_CLEAN = ../EBOOT.PBP
PSP_EBOOT_TITLE = Princess Maker 2 Native Port (Prototype)

PSPSDK := $(shell psp-config --pspsdk-path 2>/dev/null)
ifeq ($(strip $(PSPSDK)),)
$(error PSPSDK not found. Install the PSPDEV toolchain and ensure psp-config is on PATH.)
endif
include $(PSPSDK)/lib/build.mak

# After a successful build, put the finished EBOOT.PBP in the project root (next to data/).
all: ../EBOOT.PBP
../EBOOT.PBP: $(PSP_EBOOT)
	cp -f $(PSP_EBOOT) ../EBOOT.PBP
