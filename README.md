# AMFI NAV Extractor

Shell script to extract Scheme Name and Net Asset Value from AMFI data.

## Usage
```bash
# Make the script executable (turns text file into runnable script)
chmod +x extract_nav.sh

# Run the script
./extract_nav.sh
```

## View the data
```bash
# View raw downloaded data
head nav_data.txt

# View extracted TSV data
head nav_output.tsv

# Or open in any text editor
cat nav_output.tsv
```

## What it does
- Downloads data from `https://portal.amfiindia.com/spages/NAVAll.txt`
- Extracts Scheme Name and NAV fields
- Saves as `nav_output.tsv` file

## Sample Output
```
Scheme Name                                             Net Asset Value
Aditya Birla Sun Life Banking & PSU Debt Fund - DIRECT 108.6702
SBI Small Cap Fund - Growth                             117.515
HDFC Top 100 Fund - Direct Plan                        104.2428
```

## Files Generated
- `nav_data.txt` - Raw downloaded data (semicolon-separated)
- `nav_output.tsv` - Extracted data (tab-separated)

## Why TSV instead of JSON?
For this simple two-field extraction, TSV is sufficient. JSON would be better for complex data with multiple nested fields or when building APIs.