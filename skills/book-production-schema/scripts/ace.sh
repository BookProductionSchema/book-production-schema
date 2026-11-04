#!/bin/sh
# ace.sh BOOK.epub [REPORT_DIR]
#
# DAISY Ace over an EPUB: the accessibility checker, writing its report (report.json and
# report.html) to REPORT_DIR (default ./ace-report). Public tool, as `ace` on the path (npm
# install -g @daisy/ace; https://daisy.github.io/ace/) or ACE naming the command, such as
# "npx @daisy/ace".
set -eu
epub="${1:?usage: ace.sh BOOK.epub [REPORT_DIR]}"
out="${2:-ace-report}"
# shellcheck disable=SC2086
exec ${ACE:-ace} --force --outdir "$out" "$epub"
