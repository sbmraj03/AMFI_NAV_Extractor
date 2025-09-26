#!/bin/bash

# Download AMFI NAV data
echo "Downloading AMFI NAV data..."
curl -s "https://portal.amfiindia.com/spages/NAVAll.txt" -o nav_data.txt

# Extract Scheme Name and NAV, convert to TSV
cut -d';' -f4,5 nav_data.txt | tr ';' '\t' > nav_output.tsv

echo "Data extracted to nav_output.tsv"
echo ""
echo "To view the files:"
echo "  Raw data: head nav_data.txt"
echo "  Extracted data: head nav_output.tsv"