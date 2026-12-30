#!/usr/bin/env sh
# A wrapper around \wget\.
# (c) 2026, Wiley H Young, MIT License
# shellcheck disable=SC2310


# Note, the case statement expects for the name of this script to
# begin with the letter \s\, ie, \simple-download-script.sh\.


#set -x #>
set -Cue
#: "LINENO: ${LINENO:=na}" #>

base_url="https://raw.githubusercontent.com/wileyhy/Scripts/refs/heads/main/"
script_name="${0##*/}"
script_version=2026.12.29
usage=$( cat << EOF
${script_name}:
# A simple wrapper around \\wget\\; v.${script_version}.
#
#     Usage: ./${script_name}        # Prints this message.
#            ./${script_name} [FILE] # Downloads file.
#
#         Input can be just one of:
#             - README.md
#             - benchmark-hashing-programs.sh
#             - candr.sh
#             - fake-prng.bash
#             - hash_to_integer.awk
#             - ${script_name}
# Note,
#       \\wget\\ will not overwrite an existing file; it will just
#   append a digit to the end of an identical new file, eg,
#   \\candr.sh\\ would be saved as \\candr.sh.1\\.
#
EOF
)


# Function for visability in xtrace/
__negate_exit_code_of_command__ () { :; ! "$@"; }

# \wget\ must be installed.
if __negate_exit_code_of_command__ command -v wget >/dev/null
then
  #: "f:!:${LINENO}" #>
  printf '  %s: \wget\ is required.\n' "${script_name}"
  exit 1
#else : "t:!:${LINENO}" #>
fi


# Process CLI input.
if test $# -eq 1
then
  #: "t:$?:${LINENO}" #>
  case "$1" in
    README.md                         \
      | benchmark-hashing-programs.sh \
      | candr.sh                      \
      | fake-prng.bash                \
      | hash-to-integer.awk           \
      | "${script_name}"              )
      url="${base_url}/$1"
      ;;
    R* )
      aA=README.md
      url="${base_url}/${aA}"
      ;;
    b* )
      aA=benchmark-hashing-programs.sh
      url="${base_url}/${aA}"
      ;;
    c* )
      aA=candr.sh
      url="${base_url}/${aA}"
      ;;
    f* )
      aA=fake-prng.bash
      url="${base_url}/${aA}"
      ;;
    h* )
      aA=hash-to-integer.awk
      url="${base_url}/${aA}"
      ;;
    s* )
      aA=${script_name}
      url="${base_url}/${aA}"
      ;;
    --help | -h | * )
      printf '%s\n' "${usage}"
      exit 2
      ;;
  esac
else
  #: "f:$?:${LINENO}" #>
  printf '%s\n' "${usage}"
  exit 3
fi


# Run \wget\.
if __negate_exit_code_of_command__ wget "${url}"
then
  #: "f:!:${LINENO}" #>
  printf '  %s: \wget\ failed.\n' "${script_name}"
  exit 4
#else : "t:!:${LINENO}" #>
fi

exit 00

