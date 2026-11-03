# The Book Production Schema: regenerate and check the files generated from the base profile.
# The generators are `pubstandard` in kruxia-production, checked out beside this repository
# (or at $KP_DIR).
set shell := ["bash", "-euo", "pipefail", "-c"]

kp := env_var_or_default("KP_DIR", "../kruxia-production")

default:
    @just --list

# Regenerate everything generated from profiles/base/base.yaml: the stylesheet and its hashes,
# the Word manifest and template, the grammar's class lists and Schematron, the documentation.
contracts:
    cd "{{kp}}" && BPS_DIR="{{justfile_directory()}}" just standard

# Fail if a generated file is out of date with the profile, or the profile does not resolve.
check:
    cd "{{kp}}" && BPS_DIR="{{justfile_directory()}}" cargo run -q -p pubstandard -- profile-check "{{justfile_directory()}}/profiles/base/base.yaml"
    cd "{{kp}}" && BPS_DIR="{{justfile_directory()}}" cargo nextest run -p pubstandard -p pubprofile -E 'binary(drift) | binary(base) | binary(metadata) | binary(word) | binary(release)'
