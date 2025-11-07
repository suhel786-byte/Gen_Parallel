#!/bin/bash
# Ultra-fast parallel random 3-digit number generator (fixed version)

read -p "Enter file size limit (in MB): " size_mb
output_file="numbers_parallel.txt"

if ! [[ "$size_mb" =~ ^[0-9]+$ ]] || [ "$size_mb" -le 0 ]; then
  echo "❌ Invalid input. Please enter a positive integer (MB)."
  exit 1
fi

limit=$(( size_mb * 1024 * 1024 ))
cores=$(nproc 2>/dev/null || echo 4)

echo "Using $cores cores"
echo "Generating ~${size_mb}MB (${limit} bytes) of random 3-digit numbers → $output_file"

start_time=$(date +%s.%N)

# Generate raw bytes and split across cores using parallel --pipe
dd if=/dev/urandom bs=$((limit / cores)) count=$cores 2>/dev/null |
parallel --pipe -j"$cores" \
    "od -An -tu2 | awk '{for(i=1;i<=NF;i++) printf \"%d\n\", 100 + (\$i % 900)}'" \
    | head -c "$limit" > "$output_file"

end_time=$(date +%s.%N)
elapsed=$(echo "$end_time - $start_time" | bc)

echo "--------------------------------------"
echo "✅ Parallel random file generation completed!"
echo "📦 Target size: ${size_mb}MB"
echo "📏 Final file size: $(stat -c%s "$output_file") bytes"
echo "⏱️ Time taken: $elapsed seconds"
echo "🧠 CPU cores used: $cores"
echo "📁 Output written to: $output_file"
