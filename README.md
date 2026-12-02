# Advent of Code 2026

## Usage:

From project dir:
`./aoc.rb [day] [part] [test]`

Examples:

```
./aoc.rb 1 2 t   # day 01, part 2, with test data
./aoc.rb 1 2     # day 01, part 2, with real data
```

# Current status:

![Current status](assets/status.png)

# In command line:

Day 01, Part 1:

`cat data.txt | sort | uniq -c | sort -r | awk '{ if (NR < 4) print $2 }' | awk '{ if ( NR == 1) val = $1; else val = val * $1 }; END { print val }'`

or shorter (1 awk call):

`cat data.txt | sort | uniq -c | sort -r | awk 'NR < 4 { if (NR == 1) val = $2; else val *= $2 } END { print val }'`


Day 01, Part 2:

`cat data.txt | sort | uniq -c | sort | awk 'NR < 4 { if (NR == 1) val = $2; else val *= $2 } END { print val }'`