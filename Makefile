# neumenu - ein neues dynamic menu
# See LICENSE file for copyright and license details.

include config.mk

SRC = drw.c neumenu.c stest.c panel-protocol.c util.c
OBJ = ${SRC:.c=.o}

all: options neumenu stest

options:
	@echo neumenu build options:
	@echo "CFLAGS   = ${CFLAGS}"
	@echo "LDFLAGS  = ${LDFLAGS}"
	@echo "CC       = ${CC}"

.c.o:
	@echo CC $<
	@${CC} -c ${CFLAGS} $<

config.h:
	@echo creating $@ from config.def.h
	@cp config.def.h $@

swc-protocol.c: $(SWCPROTO)
	@echo GEN $@
	@wayland-scanner code $(SWCPROTO) $@

swc-client-protocol.h: $(SWCPROTO)
	@echo GEN $@
	@wayland-scanner client-header $(SWCPROTO) $@

${OBJ}: arg.h config.h config.mk drw.h swc-client-protocol.h

neumenu: neumenu.o drw.o swc-protocol.o util.o
	@echo CC -o $@
	@${CC} -o $@ neumenu.o drw.o swc-protocol.o util.o ${LDFLAGS}

stest: stest.o
	@echo CC -o $@
	@${CC} -o $@ stest.o ${LDFLAGS}

clean:
	@echo cleaning
	@rm -f neumenu stest ${OBJ} neumenu-${VERSION}.tar.gz

dist: clean
	@echo creating dist tarball
	@mkdir -p neumenu-${VERSION}
	@cp LICENSE Makefile README arg.h config.def.h config.mk neumenu.1 \
		drw.h util.h neumenu_path neumenu_run stest.1 ${SRC} \
		neumenu-${VERSION}
	@tar -cf neumenu-${VERSION}.tar neumenu-${VERSION}
	@gzip neumenu-${VERSION}.tar
	@rm -rf neumenu-${VERSION}

install: all
	@echo installing executables to ${DESTDIR}${PREFIX}/bin
	@mkdir -p ${DESTDIR}${PREFIX}/bin
	@cp -f neumenu neumenu_path neumenu_run stest ${DESTDIR}${PREFIX}/bin
	@chmod 755 ${DESTDIR}${PREFIX}/bin/neumenu
	@chmod 755 ${DESTDIR}${PREFIX}/bin/neumenu_path
	@chmod 755 ${DESTDIR}${PREFIX}/bin/neumenu_run
	@chmod 755 ${DESTDIR}${PREFIX}/bin/stest
	@echo installing manual pages to ${DESTDIR}${MANPREFIX}/man1
	@mkdir -p ${DESTDIR}${MANPREFIX}/man1
	@sed "s/VERSION/${VERSION}/g" < neumenu.1 > ${DESTDIR}${MANPREFIX}/man1/neumenu.1
	@sed "s/VERSION/${VERSION}/g" < stest.1 > ${DESTDIR}${MANPREFIX}/man1/stest.1
	@chmod 644 ${DESTDIR}${MANPREFIX}/man1/neumenu.1
	@chmod 644 ${DESTDIR}${MANPREFIX}/man1/stest.1

uninstall:
	@echo removing executables from ${DESTDIR}${PREFIX}/bin
	@rm -f ${DESTDIR}${PREFIX}/bin/neumenu
	@rm -f ${DESTDIR}${PREFIX}/bin/neumenu_path
	@rm -f ${DESTDIR}${PREFIX}/bin/neumenu_run
	@rm -f ${DESTDIR}${PREFIX}/bin/stest
	@echo removing manual page from ${DESTDIR}${MANPREFIX}/man1
	@rm -f ${DESTDIR}${MANPREFIX}/man1/neumenu.1
	@rm -f ${DESTDIR}${MANPREFIX}/man1/stest.1

.PHONY: all options clean dist install uninstall
