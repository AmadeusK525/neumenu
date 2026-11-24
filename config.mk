# neumenu version
VERSION = 4.6

# paths
PREFIX = /usr/local
MANPREFIX = ${PREFIX}/share/man
SWCPROTO = ${PREFIX}/share/swc/swc.xml

# includes and libs
PKG_CONFIG ?= pkg-config
PKGS = wayland-client xkbcommon fontconfig pixman-1 wld

INCS != ${PKG_CONFIG} --cflags ${PKGS}
LIBS != ${PKG_CONFIG} --libs ${PKGS}

# flags
CPPFLAGS = -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_XOPEN_SOURCE=700 -D_POSIX_C_SOURCE=200809L -DVERSION=\"${VERSION}\"
CFLAGS   = -std=c99 -pedantic -Wall -Os ${INCS} ${CPPFLAGS}
LDFLAGS  = -s ${LIBS}

# compiler and linker
CC = cc
