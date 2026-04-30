#!/bin/bash

#Taken from stackoverflow question 1527049
# Answer from user Nicholas Sushkin


#Given a delimeter of arbitrary length, concats the arguments into a delimited string
#Inputs - An arbitrary length delimiter
#		- An arbitraty number of arguments
#       - Can alternatively accept arbitary arguments from stdin
#Output - A delimited string
function JoinBy {
    #Run in a subshell to prevent variable leakage
    (
        #execDir=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")");
	    local d=${1-} f=${2-}
        if ! shift 1; then return 1; fi
	    if shift 1; then
	    	printf %s "$f" "${@/#/$d}";
        elif test ! -t 0; then #Check if input is piped in
            readarray -t a < "/dev/stdin"
            f="${a[0]}"
            a=("${a[@]:1}")
            printf %s "$f" "${a[@]/#/$d}"
	    fi
    )
    return $?
}

if [ "${BASH_SOURCE[0]}" == "${0}" ]; then
	JoinBy "$@"
fi
