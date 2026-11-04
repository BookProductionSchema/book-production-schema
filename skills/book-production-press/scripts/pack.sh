#!/bin/sh
# pack.sh DIRECTORY BOOK.epub
#
# Pack an unpacked EPUB (a directory holding mimetype, META-INF/ and the publication) into
# BOOK.epub: the mimetype entry first and stored uncompressed, as EPUB 3.3 requires, and the
# rest compressed, with no extra file attributes. Public tool: zip (Info-ZIP).
set -eu
dir="${1:?usage: pack.sh DIRECTORY BOOK.epub}"
out="${2:?usage: pack.sh DIRECTORY BOOK.epub}"
case "$out" in /*) ;; *) out="$(pwd)/$out" ;; esac
rm -f "$out"
cd "$dir"
zip -X0q "$out" mimetype
find . -type f ! -name mimetype ! -name '.DS_Store' | sed 's|^\./||' | sort | zip -X9q "$out" -@
echo "pack.sh: $out"
