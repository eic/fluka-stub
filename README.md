<!-- SPDX-License-Identifier: MIT -->
<!-- Copyright (c) 2026 fluka-stub contributors -->

# fluka-stub

A stand-in for the [FLUKA](https://fluka.cern) library, to build programs
that call FLUKA in places where FLUKA cannot be installed or distributed,
such as public container images and binary caches.

**This is not FLUKA, and contains none of it.** A program that runs with
this library stops with a message at its first call to FLUKA.

## What it is for

FLUKA is distributed under a licence that does not allow it to be passed
on. Generators such as [BeAGLE](https://github.com/eic/BeAGLE) call a few
FLUKA routines and share a few common blocks with it. To distribute such
a generator without FLUKA:

1. Build the generator against `fluka-stub`: its include files to compile,
   its `libfluka.so` to link.
2. Distribute the generator, not `fluka-stub` and not FLUKA.
3. Users register at <https://fluka.cern>, download FLUKA themselves, and
   make a `libfluka.so` from its static libraries. The generator runs
   with that library in place of this one: the two have the same name,
   the same symbols and the same common blocks.

The [eic-spack](https://github.com/eic/eic-spack) packages `fluka-stub`,
`fluka +shared` and `beagle` do this.

## Contents

- `include/*.inc`: declarations with the layout of nine FLUKA include
  files (`dimpar`, `evaflg`, `fheavy`, `frbkcm`, `genstk`, `nucdat`,
  `parevt`, `part`, `resnuc`): parameters, types and common blocks only.
- `fluka_stub.f`: the routines `FLMALC`, `NCDTRD`, `INCINI`, `EVEVAP`,
  `EXPLOD`, `RNINIT`, `EXMSAZ`, `FLRNDM` and `AMNAMA`, which stop with a
  message, and a `BLOCK DATA` for the common blocks that FLUKA
  initializes. Those have to be data of the library, so that a program
  takes them from the library it runs with.

## Build

```bash
make
make install PREFIX=/where/to
```

Needs gfortran on x86_64 GNU/Linux, like FLUKA. This installs
`lib/libfluka.so`, `include/*.inc`, and a `Version.tag` that says it is a
stand-in.

## Versions

Tags are FLUKA versions: tag `4-5.2` has the common blocks of FLUKA
4-5.2. The layout of the common blocks changes between FLUKA versions,
and the sizes of some of them are fixed in a program when it is linked.
**Run a program only with the FLUKA version of the stub it was built
with**: with another version it may give wrong results without an error.

## License

MIT, see [LICENSE](LICENSE), for everything except `include/`. No license
is granted on the files in `include/`: see [include/NOTICE](include/NOTICE)
and below.

## Origin of the include files

The files in `include/` are derived from the include files of FLUKA
(copyright CERN and INFN): the declarations that fix the memory layout,
without comments or code. They are here only so that code that calls
FLUKA can be compiled, and they do not replace a FLUKA licence. FLUKA
itself is available only from <https://fluka.cern>.
