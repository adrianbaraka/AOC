#!/usr/bin/env bash

# https://github.com/bahamas10/bash-vardump [ysap]
source /home/abc/Projects/bash-vardump/vardump.bash
declare -A ref
    ref[r]=1
    ref[o]=2
    ref[y]=3
    ref[g]=4
    ref[b]=5
    ref[v]=6

count() {
    local val=$1
    local steps current len i char dest diff

    steps=0
    current=1

    len=${#val}
    for (( i=0; i <len; i++ )); do
        char="${val:$i:1}"
        dest="${ref[$char]}"
        (( diff = dest - current ))
        if (( diff > 0 )); then
            (( steps += diff ))
        else 
            (( steps = steps + (6+diff) ))
        fi
        ((current = dest))
    done

    echo $steps
}

part2() {
    local val=$1
    local len i char j totalJ k newLine
    declare -A arr
    local order=(r v b g y o)
    local newLineArr=()

    len=${#val}
    for (( i=0; i<len; i++ )); do
        char="${val:$i:1}"
        (( arr[$char]++ ))
    done

    for j in "${order[@]}"; do
        totalJ="${arr[$j]}"
        for (( k=0; k<totalJ; k++ )); do
            newLineArr+=("$j")
        done
    done
    printf -v newLine "%s" "${newLineArr[@]}"
    printf "Part 2: "
    count "$newLine"
}

main() {
    read -r line
    printf "Part 1: "
    count "$line"

    part2 "$line"
}

main