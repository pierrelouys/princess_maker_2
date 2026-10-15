TARGET = PM2PORT
OBJS = src/main.o src/game.o src/assets.o

CFLAGS = -O2 -G0 -Wall -Wextra -std=c99
CXXFLAGS = $(CFLAGS) -fno-exceptions -fno-rtti
ASFLAGS = $(CFLAGS)
# PSPSDK build.mak/specs already link -lpspuser and -lpsputility.
# List only additional libraries here to avoid duplicate/out-of-order import stubs.
LIBS = -lpspgu

BUILD_PRX = 1
PSP_FW_VERSION = 660
EXTRA_TARGETS = EBOOT.PBP
PSP_EBOOT_TITLE = Princess Maker 2 Native Port (Prototype)

PSPSDK := $(shell psp-config --pspsdk-path 2>/dev/null)
ifeq ($(strip $(PSPSDK)),)
$(error PSPSDK not found. Install the PSPDEV toolchain and ensure psp-config is on PATH.)
endif
include $(PSPSDK)/lib/build.mak
