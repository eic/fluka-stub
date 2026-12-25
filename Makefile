# SPDX-License-Identifier: MIT
# Copyright (c) 2026 fluka-stub contributors
#
# Stand-in for the FLUKA library: see README.md
#
#   make
#   make install PREFIX=/where/to
#
# The version is the version of FLUKA whose common blocks these are.
VERSION = 4-5.2

# make's own default for FC is f77
ifeq ($(origin FC),default)
FC = gfortran
endif
PREFIX ?= /usr/local

# -falign-commons: the layout of FLUKA, which is built with it
FFLAGS ?= -O2
STUBFLAGS = -fPIC -std=legacy -falign-commons -Iinclude

INCLUDES = $(wildcard include/*.inc)

all: libfluka.so

libfluka.so: fluka_stub.f $(INCLUDES)
	$(FC) -shared $(FFLAGS) $(STUBFLAGS) -o $@ -Wl,-soname,libfluka.so fluka_stub.f $(LDFLAGS)

install: libfluka.so
	mkdir -p $(DESTDIR)$(PREFIX)/lib $(DESTDIR)$(PREFIX)/include
	cp libfluka.so $(DESTDIR)$(PREFIX)/lib/
	cp $(INCLUDES) $(DESTDIR)$(PREFIX)/include/
	echo "Version: $(VERSION) (stand-in without FLUKA)" > $(DESTDIR)$(PREFIX)/Version.tag

clean:
	$(RM) libfluka.so

.PHONY: all install clean
