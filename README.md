# Scripts

benchmark-hashing-programs.sh
  - Compare hash speeds at nanoseconds per byte, averaged over
    thousands of iterations. 
  - Intended to be run on Bash, Busybox \ash\\, Dash, Ksh93, Mksh,
    Oksh, POSIX 2024 \sh\\, Yash and Zsh.

candr.sh
  - Incomplete and unfinished.
  - Canonicalize directory pathnames.
  - Written in POSIX 2008 \sh\\.

fake-prng.bash
  - Generates a seven digit integer for creating unique-ish filenames.
  - Proof that writing in another language can produce shorter and
    faster scripts.
  - Written in Bash 5; ~180 lines of code; ~0.175 s.

hash-to-integer.awk
  - Generates a pseudo-random 512+ character integer from the output
    of a hash digest, eg, \sum\\.
  - Intended to be written in POSIX 2024 \awk\\; ~70 lines of code;
    ~0.007s.


Licensure is (c) Wiley Young MIT License if not otherwise marked.
