#!/usr/bin/env bash
# Gera as figuras dos resultados (secao completa e difracoes separadas) com supsimage.
#
# Uso: ./figs_resultados.sh CKPT_DIR
#   CKPT_DIR: diretorio do checkpoint com os <nome>_difracoes_cddpm.su gerados por make cddpm-test
#
# Para cada dado em DADOS: <nome>.su (em SU_DIR) gera figs/resultado_<nome>_completo.png e
# <nome>_difracoes_cddpm.su (em CKPT_DIR) gera figs/resultado_<nome>_difracoes.png

set -eu
CKPT=${1:?uso: $0 CKPT_DIR}
SU_DIR=${SU_DIR:-/petrogeo/home/raphaelrds/Documentos/SISMICA/SU}
FIGS=$(cd "$(dirname "$0")" && pwd)/figs
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# nome do arquivo SU de entrada (sem .su)
DADOS="marine-geom-co100 dadoBP_offset_100 pluto viking"

png() {  # png entrada.su saida.png
    supsimage < "$1" perc=99 f2=1 d2=1 label1="tempo (s)" label2="traco" \
        width=6 height=5 labelsize=14 > "$TMP/fig.ps" 2>/dev/null
    gs -q -dSAFER -dBATCH -dNOPAUSE -sDEVICE=png16m -r250 -dEPSCrop \
        -sOutputFile="$2" "$TMP/fig.ps"
    python3 -c "
import sys
from PIL import Image, ImageChops
im = Image.open(sys.argv[1]).convert('RGB')
b = ImageChops.difference(im, Image.new('RGB', im.size, 'white')).getbbox()
p = 15
im.crop((max(b[0]-p, 0), max(b[1]-p, 0), min(b[2]+p, im.size[0]), min(b[3]+p, im.size[1]))).save(sys.argv[1])
" "$2"
}

for nome in $DADOS; do
    entrada=$SU_DIR/$nome.su
    saida=$CKPT/${nome}_difracoes_cddpm.su
    if [ -f "$entrada" ]; then
        png "$entrada" "$FIGS/resultado_${nome}_completo.png"; echo "$nome: secao completa ok"
    else
        echo "$nome: faltando $entrada"
    fi
    if [ -f "$saida" ]; then
        png "$saida" "$FIGS/resultado_${nome}_difracoes.png"; echo "$nome: difracoes ok"
    else
        echo "$nome: faltando $saida"
    fi
done
