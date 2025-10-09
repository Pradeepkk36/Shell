#!/bin/bash

# Check if a file is provided as an argument
if [ $# -eq 0 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

# Read the file and process word frequencies
cat "$1" | tr -s '[:space:][:punct:]' '\n' | tr '[:upper:]' '[:lower:]' | \
    sort | uniq -c | sort -nr | head -n 5


|------------------------------------------------------------------------------------------------------------------------|
                        ############## Explanation: ###############

# cat "$1": Reads the input file provided as an argument.
# tr -s '[:space:][:punct:]' '\n': Converts spaces and punctuation into newlines, effectively splitting words.
# tr '[:upper:]' '[:lower:]': Converts all words to lowercase for case-insensitive counting.
# sort: Sorts the words alphabetically.
# uniq -c: Counts the occurrences of each unique word.
# sort -nr: Sorts the counts in descending numerical order.
# head -n 5: Displays the top 5 most frequent words.

# Save the script as word_count.sh, make it executable (chmod +x word_count.sh), and run it: ./word_count.sh filename.txt
# This will output the 5 most frequently occurring words in sample.txt along with their counts.
                        
                        
                        ################ Results: #################

# bash -x word-occurence.sh sample.txt --> ran with debug mode to see the steps
# + '[' 1 -eq 0 ']'
# + cat sample.txt
# + tr -s '[:space:][:punct:]' '\n'
# + tr '[:upper:]' '[:lower:]'
# + sort
# + uniq -c
# + sort -nr
# + head -n 5
#       7 file
#       4 this
#       3 test
#       3 in
#       2 word

|---------------------------------------------------------------------------------------------------------------------------|