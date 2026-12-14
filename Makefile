#======================================================================
# PACKTRACK - Makefile
# Autor: Boris Janjetovic
#----------------------------------------------------------------------
# Potprogrami PKTDATE i PKTSTAT se statički povezuju u svaki glavni
# program. (Dinamičko povezivanje: cobc -m src/PKTDATE.cbl i
# COB_LIBRARY_PATH=bin - CALL 'PKTDATE' radi bez izmjene koda.)
#======================================================================
COBC      ?= cobc
COBFLAGS  ?= -x -Wall -Wno-obsolete -I copy
PROGRAMS  := PKTREG PKTIMP PKTUPD PKTRPT
SUBPROGS  := src/PKTDATE.cbl src/PKTSTAT.cbl
BINARIES  := $(addprefix bin/,$(PROGRAMS))
COPYBOOKS := $(wildcard copy/*.cpy)

.PHONY: all run test clean

all: $(BINARIES)

bin/%: src/%.cbl $(SUBPROGS) $(COPYBOOKS)
	@mkdir -p bin
	$(COBC) $(COBFLAGS) -o $@ $< $(SUBPROGS)

run: all
	PKT_FRESH=Y ./jcl/PKTDNEV.sh || [ $$? -le 8 ]

test: all
	./tests/run_tests.sh

clean:
	rm -rf bin work
