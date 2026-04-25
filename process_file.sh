#!/bin/bash

INPUT_FILE="input/test.txt"
OUTPUT_DIR="output"
OUTPUT_FILE="output/processed_test.txt"

mkdir -p "$OUTPUT_DIR"



if [ ! -f "$INPUT_FILE" ]; then
    echo "Input file not found!"
    exit 1
fi

echo "Processing file: $INPUT_FILE"
while IFS= read -r line; 
do

processed_line=$(echo "$line" | tr '[:lower:]' '[:upper:]')
   

echo "$processed_line" >> "$OUTPUT_FILE"

done < "$INPUT_FILE"
echo "DONE!"
echo "Processed file saved as: $OUTPUT_FILE"