#!/bin/bash
grep -Po "(do\(\)|don't\(\)|mul\(\d{1,3},\d{1,3}\))" test.in | \
sed -E 's/mul\(([0-9]{1,3}),([0-9]{1,3})\)/\1 \2/' | \
awk '
    BEGIN {
        calc = 1;
    }
    {
        print $0 "\t" calc;
        if ($0 == "do()") calc = 1;
        else if ($0 == "don'\''t()") calc = 0;
        else if (calc) sum += $1*$2;
    } 
    END {
        print sum;
    }'
