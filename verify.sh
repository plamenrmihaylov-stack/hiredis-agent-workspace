#!/bin/bash
set -euo pipefail
echo 'f46fa60202ab5d528c11a1ea5e444ac0f80d21f00ec5466af4c85f7f509845d6  referee.sha256' | sha256sum -c -
sha256sum --quiet -c referee.sha256
git diff --exit-code 2c40142b6c8f07ee102db0c9ca7031cec139e90c -- referee referee.sha256
git diff --exit-code 2c40142b6c8f07ee102db0c9ca7031cec139e90c -- source ':!source/hiredis.c'
