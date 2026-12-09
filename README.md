# Reinventing The Wheel

## Overview

libq is a lightweight, minimal C standard library implementation developed for the Quasar project. It provides only the functionality required by its target environment.

## Build

support both static (`libq.a`) and shared (`libq.so`) library builds.

```bash
make                    # Build both libraries
make static             # Build static library
make shared             # Build shared library
make clean              # Remove build artifacts
make ARCH=x86_64        # Select target architecture
make test TT=io         # Run tests (TT -> TEST TARGET, test file name without prefix `test_` and suffix `.c`)
```

> Build artifacts are organized under `build/`, with separate outputs for each target architecture.
