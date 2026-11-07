# Released profiles

A release is a resolved profile with every reference pinned, written to this directory under its content address (`<sha256>.yaml`) and never edited; a house extends a release by hash (`docs/profile-format.md` §8).

The release of bps-base 0.2.0 made before the entry format was revised (7 November 2026) is withdrawn: a profile in the former format cannot be read by this version of the format or its tools, and a release no tool can read pins nothing. The first release in the revised format follows the base's next release.
