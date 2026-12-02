# Native PSP target. Shared game code is in ../src, PSP-only code in src/ here.
TARGET = PM2PORT
CORE = ../src
CORE_OBJS = settings perf fs gaiji dsksel savedata ending pt1 gfx font_fallback symtab calendar game bb prims pmd mmd music musya loadscr mainscr pcalc items itemwin wingrp vvram anime util helpers schedule txfeed tour iconwin profwin ivent girlwin namein pointer buildinfo main
OBJS = $(addprefix $(CORE)/,$(addsuffix .o,$(CORE_OBJS))) src/platform_psp.o src/log_psp.o src/mem_psp.o src/gfx_ge.o src/ge_texcache.o src/sas.o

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
PSP_EBOOT_ICON = ../assets/ICON0.png

PSPSDK := $(shell psp-config --pspsdk-path 2>/dev/null)
ifeq ($(strip $(PSPSDK)),)
$(error PSPSDK not found. Install the PSPDEV toolchain and ensure psp-config is on PATH.)
endif
include $(PSPSDK)/lib/build.mak

# build.mak appends "-lpspdebug -lpspdisplay -lpspge -lpspctrl -lpspnet -lpspnet_apctl" to LIBS. The port has no
# debug screen and no networking, so those two (and pspdebug) are dropped; only what is used stays. This comes after
# the include on purpose: build.mak's own assignment would otherwise win.
LIBS = -lpspgu -lpspaudio -lpspsascore -lm -lpspdisplay -lpspge -lpspctrl

# Build stamp (UTC) for the log: buildinfo.o is rebuilt on every make run (FORCE), the others are not touched.
BUILD_STAMP := $(shell date -u '+%Y-%m-%d %H:%M:%S UTC')
$(CORE)/buildinfo.o: CFLAGS += -DPM2_BUILD_STAMP='"$(BUILD_STAMP)"'
$(CORE)/buildinfo.o: FORCE
FORCE:
.PHONY: FORCE

# After a successful build, put the finished EBOOT.PBP in the project root (next to data/).
all: ../EBOOT.PBP
../EBOOT.PBP: $(PSP_EBOOT)
	cp -f $(PSP_EBOOT) ../EBOOT.PBP

# Compile every object without linking (used by tools/psplink/run.sh, which then links the PRX and a plain ELF
# from the same objects: only the link step differs).
objs: $(OBJS)
.PHONY: objs
