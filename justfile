# A maintainer's convenience (D44): regenerate the files Kruxia generates from profiles/base/base.yaml,
# with the generators in kruxia-production checked out beside this repository (or at $KP_DIR).
# Nothing here is needed to read, use or fork the standard; the generated files are committed.
set shell := ["bash", "-euo", "pipefail", "-c"]

kp := env_var_or_default("KP_DIR", "../kruxia-production")

default:
    @just --list

# Regenerate the stylesheet and its hashes, the Word manifest and template, the grammar's class
# lists and Schematron, and the documentation.
regenerate:
    cd "{{kp}}" && BPS_DIR="{{justfile_directory()}}" just standard

# Report any generated file that differs from what the profile generates today.
check:
    cd "{{kp}}" && BPS_DIR="{{justfile_directory()}}" cargo run -q -p pubstandard -- profile-check "{{justfile_directory()}}/profiles/base/base.yaml"
    cd "{{kp}}" && BPS_DIR="{{justfile_directory()}}" cargo nextest run -p pubstandard -p pubprofile -E 'binary(drift) | binary(base) | binary(metadata) | binary(word) | binary(release)'
