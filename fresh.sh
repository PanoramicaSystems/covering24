#!/bin/bash
set -euo pipefail
bash iso --ro-bind "$PWD/deps/lean" /lean --ro-bind "$PWD/deps/lib" /libm --ro-bind "$PWD/obj" /obj --setenv LEAN_PATH /obj:/libm --setenv LEAN_NUM_THREADS 1 leanchecker --fresh -v "$1"
