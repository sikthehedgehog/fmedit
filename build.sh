#!/bin/sh
PROGNAME=fmedit
BASEDIR=$PWD
TOOLDIR=$BASEDIR/tools

asm68k() { $TOOLDIR/clownassembler -i $1 -o $2 ; }
gfx() { $TOOLDIR/mdtiler $1 ; }

gfx graphics/gfxbuild
asm68k buildme.68k $PROGNAME.bin
