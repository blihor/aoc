grep -Po "mul\((\d{1,3}),(\d{1,3})\)" test.in | \
sed -E 's/mul\(([0-9]{1,3}),([0-9]{1,3})\)/\1 \2/' | \
awk '{sum += $1*$2} END {print sum}'
