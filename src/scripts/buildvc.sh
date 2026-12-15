#!/bin/bash
if [ ../videocore.s -nt ../videocore.c ]; then {
    ../../tools/vasm/vasmvidcore_std  -Fbin -L ../videocore.lst -o ../videocore.asm ../videocore.s
    rm -f ../videocore.c
    xxd -i ../videocore.asm >> ../videocore.c
} else {
    echo "videocore.c is up to date"
}
fi
