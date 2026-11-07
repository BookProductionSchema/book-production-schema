#!/bin/sh
# validate.sh PACKAGE_DIR
#
# Validate a Book Production Schema package with the grammar and Schematron in this skill's
# assets/grammar/: every XHTML content document (each file whose root is html), with its
# XIncludes expanded, against base.rnc; the control file package.xml against package.rnc; and
# every content document against the Schematron. Prints every finding, from Jing as
# "file:line:column: error: what" and from the Schematron as "file: rule (severity) at where: what";
# exits 0 when there is none and 1 when there are findings.
#
# Public tools only, on the path or named by the variables:
#   jing      Jing (https://github.com/relaxng/jing-trang/releases), or JING
#   saxon     Saxon-HE 12 (https://www.saxonica.com/download/java.xml), or SAXON
#   SCHXSLT2  the directory of SchXslt2 (https://codeberg.org/SchXslt/schxslt2/releases)
#             that holds transpile.xsl
set -eu
pkg="$(cd "${1:?usage: validate.sh PACKAGE_DIR}" && pwd)"
here="$(cd "$(dirname "$0")/.." && pwd)"
g="$here/assets/grammar"
JING="${JING:-jing}"
SAXON="${SAXON:-saxon}"
: "${SCHXSLT2:?set SCHXSLT2 to the SchXslt2 directory that holds transpile.xsl}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/x" "$tmp/svrl" "$tmp/found"

# The content documents, and each one's expanded copy: one Saxon run for them all.
find "$pkg" -name '*.xhtml' | sort | while read -r f; do
  if grep -q '<html' "$f"; then echo "$f"; fi
done > "$tmp/docs"
status=0
if [ -s "$tmp/docs" ]; then
  $SAXON -xi:on -it:main -xsl:"$here/assets/expand.xsl" \
    docs="$(cat "$tmp/docs")" out="$tmp/x" -o:"$tmp/map"
  # Jing reports by the expanded copy; name the document instead.
  if ! $JING -c "$g/base.rnc" "$tmp"/x/*.xhtml > "$tmp/jing" 2>&1; then status=1; fi
  awk -F '\t' 'NR==FNR { name[$2] = $1; next }
    { for (x in name) if (index($0, x) == 1) { $0 = name[x] substr($0, length(x) + 1) } print }' \
    "$tmp/map" "$tmp/jing"
fi
if [ -f "$pkg/package.xml" ]; then
  $JING -c "$g/package.rnc" "$pkg/package.xml" || status=1
fi

if [ -s "$tmp/docs" ]; then
  $SAXON -xsl:"$SCHXSLT2/transpile.xsl" -s:"$g/schematron/house.sch" -o:"$tmp/schema.xsl"
  $SAXON -xsl:"$tmp/schema.xsl" -s:"$tmp/x" -o:"$tmp/svrl"
  $SAXON -xsl:"$here/assets/svrl-text.xsl" -s:"$tmp/svrl" -o:"$tmp/found"
  # Saxon names each report after its document, with its own extension added.
  while IFS="$(printf '\t')" read -r f x; do
    for found in "$tmp/found/$(basename "$x")"*; do
      if [ -s "$found" ]; then
        status=1
        sed -e "s|^|$f: |" "$found"
      fi
    done
  done < "$tmp/map"
fi

if [ "$status" -eq 0 ]; then echo "validate.sh: no findings"; fi
exit "$status"
