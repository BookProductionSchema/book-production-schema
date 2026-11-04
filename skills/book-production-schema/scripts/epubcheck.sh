#!/bin/sh
# epubcheck.sh BOOK.epub
#
# EPUBCheck over an EPUB: the W3C's conformance checker for EPUB 3.3. Public tool, as
# `epubcheck` on the path, EPUBCHECK naming the command, or EPUBCHECK_JAR naming the jar from
# a release (https://github.com/w3c/epubcheck/releases), with Java 11 or later.
set -eu
epub="${1:?usage: epubcheck.sh BOOK.epub}"
if [ -n "${EPUBCHECK_JAR:-}" ]; then
  exec java -jar "$EPUBCHECK_JAR" "$epub"
fi
exec "${EPUBCHECK:-epubcheck}" "$epub"
