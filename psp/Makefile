TARGET = PM2PORT
OBJS = src/fs.o src/pt1.o src/gfx.o src/font_fallback.o src/log.o src/platform.o src/symtab.o src/calendar.o src/game.o src/bb.o src/prims.o src/pmd.o src/loadscr.o src/main.o

CFLAGS = -O2 -G0 -Wall -Wextra -std=c99
CXXFLAGS = $(CFLAGS) -fno-exceptions -fno-rtti
ASFLAGS = $(CFLAGS)
# PSPSDK build.mak/specs already link -lpspuser and -lpsputility.
# List only additional libraries here to avoid duplicate/out-of-order import stubs.
LIBS = -lpspgu -lpspaudio -lm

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
