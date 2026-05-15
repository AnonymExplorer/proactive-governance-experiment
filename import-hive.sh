#!/bin/bash
# =============================================================================
# Import all .hql files into Hive
# Usage: ./import_to_hive.sh
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="${SCRIPT_DIR}/data"
TMP_FILE="/tmp/hive_import_all.hql"

# Check if data directory exists
if [ ! -d "$DATA_DIR" ]; then
    echo "ERROR: Directory '$DATA_DIR' not found"
    exit 1
fi

# Count files
HQL_COUNT=$(ls -1 "$DATA_DIR"/*.hql 2>/dev/null | wc -l)
if [ "$HQL_COUNT" -eq 0 ]; then
    echo "ERROR: No .hql files found in '$DATA_DIR'"
    exit 1
fi

echo "Found $HQL_COUNT .hql files"
echo ""

# Start building the combined file
cat > "$TMP_FILE" << 'HEADER'
-- Auto-generated import file
-- Generated at:
HEADER

echo "-- $(date)" >> "$TMP_FILE"
echo "" >> "$TMP_FILE"

for hql_file in "$DATA_DIR"/*.hql; do
    if [ -f "$hql_file" ]; then
        FILENAME=$(basename "$hql_file")
        echo "-- =========================================" >> "$TMP_FILE"
        echo "-- File: $FILENAME" >> "$TMP_FILE"
        cat "$hql_file" >> "$TMP_FILE"
        echo "" >> "$TMP_FILE"
        echo "Queued: $FILENAME"
    fi
done

echo ""
echo "Running Hive..."
echo ""

# Execute with Hive
hive -f "$TMP_FILE"

# Cleanup
rm -f "$TMP_FILE"

echo ""
echo "Import complete!"