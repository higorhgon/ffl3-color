#!/bin/bash
set -e

ROM="src/Final Fantasy Legend III (USA).gb"
ASM="src/FFL3.asm"
OUT="FFL3.gbc"

REV=$(python3 -c "f=open('$ROM','rb').read(); print(f[332])")
ENG=$(python3 -c "f=open('$ROM','rb').read(); print(0 if f[330]==1 else 1)")
echo "ROM revision: v1.$REV - $([ "$ENG" -eq 0 ] && echo 'English' || echo 'Japanese')"

cd src
printf "[objects]\noutput.o\n" > temp.prj
wla-gb -D REV=$REV -D ENG=$ENG -o output.o FFL3.asm
wlalink -s temp.prj "../$OUT"
rm -f temp.prj output.o
cd ..

[ -f "$OUT" ] && echo "Success!" || echo "Something went wrong."
