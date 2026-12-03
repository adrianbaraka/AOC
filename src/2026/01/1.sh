#!/usr/bin/env bash

# absolutely diabolical sln cry I've forgotten bash

# https://github.com/bahamas10/bash-vardump [ysap]
source /home/abc/Projects/bash-vardump/vardump.bash


sortArr() {
    local reverse=$1
    if [[ $reverse = "true" ]]; then
        mapfile -t arr3 < <(echo "${arr[@]}" | tr ' ' '\n' | sort -nr)
    else
        mapfile -t arr3 < <(echo "${arr[@]}" | tr ' ' '\n' | sort -n)
    fi
}


main() {
    declare -A arr

    while read -r line; do
        # see if we have a value if not assign one
        if [[ -z "${arr[$line]}" ]]; then
            arr[$line]=1
        else
            (( arr[$line] += 1 ))
        fi
    done



    declare -A arr2

    for key in "${!arr[@]}"; do
        val=${arr[$key]}
        if [[ -z "${arr2[$val]}" ]]; then
            arr2[$val]="$key"
        else 
            arr2[$val]="${arr2[$val]},$key"
        fi
        
    done
    for i in {1..2}; do
        if (( i == 1)); then
            sortArr true
        else
            sortArr
            #exit
        fi 

        ops=0
        declare -a arr4
        while true; do
            val="${arr2["${arr3[$ops]}"]}"
            mapfile -t -d ',' -O "${#arr4[@]}" arr4 < <(printf "%s" "$val")
            len=${#arr4[@]}
            if ((len >= 3)); then
                break
            fi
            (( ops += len ))
        done

        ans=1
        for j in {0..2}; do
            val=${arr4[$j]}
            ((ans*=val))
        done

        echo "Part $i: '$ans'"
        unset arr4
    done
    
}

main