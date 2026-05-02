#!/bin/bash
cd wiki

# Get all md files except index.md and log.md
files=$(find . -type f -name "*.md" | sed 's|^\./||' | grep -v -E "index.md|log.md|overview.md")

echo "--- 1. Missing in index.md ---"
for f in $files; do
    # Remove extension
    slug=$(echo $f | sed 's/\.md$//')
    if ! grep -q "\[\[$slug|" index.md && ! grep -q "\[\[$slug\]\]" index.md; then
        echo "Missing in index: $f"
    fi
done

echo ""
echo "--- 2. Orphan pages (no inbound links outside index/log) ---"
for f in $files; do
    slug=$(echo $f | sed 's/\.md$//')
    # Count occurrences of [[slug]] or [[slug| in all files except index, log, and the file itself
    count=0
    for other in $files; do
        if [ "$f" != "$other" ]; then
            if grep -q "\[\[$slug\]\]" "$other" || grep -q "\[\[$slug|" "$other"; then
                count=$((count+1))
            fi
        fi
    done
    if [ $count -eq 0 ]; then
        echo "Orphan: $f"
    fi
done
