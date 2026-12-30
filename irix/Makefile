#!smake
# Makefile for TyrQuake on IRIX 6.5 using MIPSpro compiler
GLQUAKE = 1
CC      = cc

# Optimization and Architecture flags
# -O2 is standard. -OPT:Olimit=0 prevents "optimization limit reached" warnings.
# -c99 enables C99 support.
CFLAGS  = -n32 -mips3 -O2 -OPT:Olimit=0 -c99 -I. -I../common -I../NQ -I../include -I../external -I../../SDL/include -D_SGI_MP_SOURCE -woff 1185,1209,3968,3970
CPPFLAGS = -DTYR_VERSION=0.71 -DTYR_VERSION_TIME=0 -DQBASEDIR=. -DNQ_HACK -DELF -D'__attribute__(x)='

LIBS    = ../../SDL/irix/libSDL2.a -lpthread -laudio -lX11 -lXext -lm

OBJS_SW = $(COMMON_OBJS) $(CL_OBJS) $(SV_OBJS) $(NQCL_OBJS) $(SW_OBJS)
OBJS_GL = $(COMMON_OBJS) $(CL_OBJS) $(SV_OBJS) $(NQCL_OBJS) $(GL_OBJS)

#if $(GLQUAKE) == "1"
TARGET = tyr-glquake
OBJS = $(OBJS_GL)
CPPFLAGS += -DGLQUAKE -DUSE_SDL_GL
LIBS += -lGL
#else
TARGET = tyr-quake
OBJS = $(OBJS_SW)
#endif

all: $(TARGET)

include objs.mk

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS) $(LIBS)

dist: $(TARGET)
	rm -rf dist
	mkdir -p dist/usr/games/tyrquake
	mkdir -p dist/usr/games/tyrquake/id1
	mkdir -p dist/usr/lib/filetype/install
	mkdir -p dist/usr/lib/filetype/install/iconlib
	mkdir -p dist/tardist
	cp $(TARGET) dist/usr/games/tyrquake
	strip dist/usr/games/tyrquake/$(TARGET)
	tag 0x54514B31 dist/usr/games/tyrquake/$(TARGET)
	cp tyrquake.sh dist/usr/games/tyrquake
	tag 0x54514B31 dist/usr/games/tyrquake/tyrquake.sh
	cp autoexec.cfg dist/usr/games/tyrquake/id1
	cp tyrquake.ftr dist/usr/lib/filetype/install
	cp quake1.fti dist/usr/lib/filetype/install/iconlib
	cp id1/pak0.pak dist/usr/games/tyrquake/id1
	cp id1/pak1.pak dist/usr/games/tyrquake/id1
	sort -k 5,6 tyrquake.idb -o dist/tyrquake.idb
	gendist -sbase dist -idb dist/tyrquake.idb -spec tyrquake.spec -dist dist/tardist -v
	cd dist/tardist && tar cvf ../../tyrquake-0.71-72.tardist *

clean:
	rm -f *.o tyr-quake tyr-glquake
	rm -rf dist
	rm -f *.tardist

.PHONY: all clean
