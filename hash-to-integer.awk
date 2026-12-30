#! /bin/env awk
# hash-to-integer.awk

# (c) 2026, Wiley Young, MIT License
#script_version=2026.12.29

# This script is expecting as input the output of a hash digest
# command, such as \sum\. Intended to be written in POSIX-2024 \awk\,
# but written in GAWK. Due to limitations of the language, if
# duplicate outputs are to be avoided, then the script can only be
# executed once per second.
#
#                                 Program
#                                 =======
#  Usage: echo 1234567890 | sum | gawk         --posix -f ./hash-to-integer.awk  # Fedora 45
#
#  Usage: echo 1234567890 | sum | goawk        --posix -f ./hash-to-integer.awk  # Debian 13
#  
#  Usage: echo 1234567890 | sum | mawk         --posix -f ./hash-to-integer.awk  # Debian 13
#  
#  Usage: echo 1234567890 | sum | nawk                 -f ./hash-to-integer.awk  # Fedora 45
#  
#  Usage: echo 1234567890 | sum | original-awk --posix -f ./hash-to-integer.awk  # Debian 13


# Testing
#
#   Testing commands:
#
#     - Running as quickly as possible.
#
#         clear; reset; POSIXLY_CORRECT=Yes; runcom(){ echo 1234567890 | sum | awk --posix -f ./hash-to-integer.awk;}; for ((iI=1;iI<=1000000;iI++)); do printf '%-09d,  %-12d,  %-20s,  ' "${iI}" "$(date +%s)" "${EPOCHREALTIME}"; runcom; done | tee ~/log.d/log__fast__hash-to-integer.awk; echo
#
#     - Running slowly.
#
#         clear; reset; POSIXLY_CORRECT=Yes; runcom(){ echo 1234567890 | sum | awk --posix -f ./hash-to-integer.awk;}; for ((iI=1;iI<=1000000;iI++)); do printf '%-05d,  %-12d,  %-20s,  ' "${iI}" "$(date +%s)" "${EPOCHREALTIME}"; runcom; sync -f; sleep 2; done | tee ~/log.d/log__slow__hash-to-integer.awk; echo
#
#
#   Analytic commands:
#
#     - Does output contain any non-integer characters?
#
#         awk -F',' 'BEGIN{ rc = 0 }; { if($4 ~ /[~[0-9 ]]/) { rc++; print $4 } }; END{ print "rc: ", rc }' ~/log.d/log__fast__hash-to-integer.awk
#
#     - What is the ratio of duplicate outputs per total number of execution cycles?
#
#         unique_strings=$( awk -F',' '{ print $4 }' ~/log.d/log__fast__hash-to-integer.awk | sort -u | wc -l ); number_of_records=$( tail -n1 ~/log.d/log__fast__hash-to-integer.awk | awk '{ print $1}' ); declare -p unique_strings number_of_records
#
#
# Contexts:
#   2026-12-29, Fedora 45, gawk 5.4.1
#


### User defined functions.
#
# \srand()\ without arguments produces epoch seconds.
function get_pseudo_random()
{
  qQ =                 ( srand() + 1 )
  rR =  qQ *           ( srand() + 1 )
  sS =  qQ * rR *      ( srand() + 1 )
}

# Multiplication of numerous integers.
function get_value( Epoch1, Epoch2, Hash1, Random1, Random2 )
{
  return (srand()+1) * Epoch1 * Epoch2 * Hash1 * Random1 + Random2
}

###
BEGIN {
  # Define the Field Separator.
  FS = "[-/]"
    #printf("\n") #>

  # Define constants.
  if(maxLen == "") {
     maxLen =  512
  }
  if(nonRand == "") {
    cmd = "echo $(( ${PPID:-$$} * $$ * $(date +%s) ))"
    cmd | getline nonRand
    close(cmd)
  }
    #printf("nonRand:%s\n", nonRand) #>
    #exit 1 #>
}

#### \Main\
{
  ### Process the hash digest string.
  #
  # Remove spaces and letters from the input.
  gsub( /[[:space:]]|[[:alpha:]]/, "", $1 )
  tT = $1

  # Remove leading zeroes.
  gsub( /^0*/, "", tT )
  uU = tT


  ### Generate a lengthy pseudo-random number.
  #
  ## Round 1.

  # Get pseudo-random numbers based on seconds since the epoch.
  get_pseudo_random()
  # ^Note, no input; produces \qQ\, \rR\ and \sS\ as output.

  # Generate some pseudo-random numbers.
  vV =  (  (srand( maxLen  % 2147483647 ) + 1 ) *  maxLen   + sS ) * \
        (  (srand( nonRand % 2147483647 ) + 1 )  + nonRand *  sS ) * \
        (  (srand( uU      % 2147483647 ) + 1 ) *  uU       + sS )
  wW =  (  (srand( maxLen  % 2147483647 ) + 1 )  + maxLen  *  sS ) * \
        (  (srand( nonRand % 2147483647 ) + 1 ) *  nonRand  + sS ) * \
        (  (srand( uU      % 2147483647 ) + 1 )  + uU      *  sS )

  # Caclulate values.
  xX_0 = get_value( rR, sS, uU, 1,  1   )
  xX_1 = get_value( rR, sS, 1,  vV, 1   )
  xX_2 = get_value( rR, sS, 1,  1,  wW  )

  # Use concatenation to construct a string of mostly integers.
  xX_3 = 1
  xX_3 = xX_3 xX_2 xX_0 xX_1


  ## Round 2.
  get_pseudo_random()

  # Generate some more pseudo-random numbers.
  aA =  (  (srand( maxLen  % 2147483647 ) + 1 )  + maxLen  *  sS ) * \
        (  (srand( nonRand % 2147483647 ) + 1 ) *  nonRand  + sS ) * \
        (  (srand( uU      % 2147483647 ) + 1 )  + uU      *  sS )
  bB =  (  (srand( maxLen  % 2147483647 ) + 1 ) *  maxLen   + sS ) * \
        (  (srand( nonRand % 2147483647 ) + 1 )  + nonRand *  sS ) * \
        (  (srand( uU      % 2147483647 ) + 1 ) *  uU       + sS )
  cC =  (  (srand( maxLen  % 2147483647 ) + 1 )  + maxLen  *  sS ) * \
        (  (srand( nonRand % 2147483647 ) + 1 ) *  nonRand  + sS ) * \
        (  (srand( uU      % 2147483647 ) + 1 )  + uU      *  sS )

  # Calculate values.
  xX_4 = get_value( rR, sS, aA, 1,  1   )
  xX_5 = get_value( rR, sS, 1,  bB, 1   )
  xX_6 = get_value( rR, sS, 1,  1,  cC  )

  # Use concatenation to construct a string of mostly integers.
  xX_7 = xX_5 xX_4 xX_6 xX_3


  ### Massage the output.
  #
  # Remove trailing zeroes.
  gsub( /0*$/, "", xX_7 )
  yY = xX_7
  #printf("yY:%s\n\n", yY) #>
  #printf("%s\n", yY) #>

  # Remove hyphens, possibly from negative numbers due to integer
  # overflow; also remove \.\, \e\, and \+\ due to \\nawk\\
  # printing numbers in scientific notation.
  gsub( /[-.e+]/, "", yY )
  #printf("yY:%s\n\n", yY) #>
  #printf("%s\n", yY) #>

  # Truncate the integer to \maxLen\ and print.
  len = length(yY)
  if(len > maxLen) {
    diff = len - maxLen
    zZ = substr( yY, diff)
  } else {
    zZ = yY
  }
  
  #printf("zZ:%s\n\n", zZ) #>
  printf("%s\n", zZ)
}
