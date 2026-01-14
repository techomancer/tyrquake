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


clean:
	rm -f *.o tyr-quake tyr-glquake

.PHONY: all clean
