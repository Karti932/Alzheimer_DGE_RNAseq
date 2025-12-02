#!/bin/bash
# Author: Karthik
# Description: Run fastp trimming for AD and CONTROL RNA-seq samples
# Output: Results stored under results/AD/trimming and results/CONTROL/trimming

# Number of threads
THREADS=10


echo "=== Starting Trimming for AD Samples ==="
for file in AD/*_1.fastq.gz; do
    base=$(basename "$file" _1.fastq.gz)
    echo "Processing $base ..."
    fastp \
        -i AD/${base}_1.fastq.gz \
        -I AD/${base}_2.fastq.gz \
        -o results/AD/trimming/${base}_1_trimmed.fastq.gz \
        -O results/AD/trimming/${base}_2_trimmed.fastq.gz \
        -h results/AD/trimming/${base}_fastp.html \
        -j results/AD/trimming/${base}_fastp.json \
        -w $THREADS
done

echo "=== Starting Trimming for CONTROL Samples ==="
for file in CONTROL/*_1.fastq.gz; do
    base=$(basename "$file" _1.fastq.gz)
    echo "Processing $base ..."
    fastp \
        -i CONTROL/${base}_1.fastq.gz \
        -I CONTROL/${base}_2.fastq.gz \
        -o results/CONTROL/trimming/${base}_1_trimmed.fastq.gz \
        -O results/CONTROL/trimming/${base}_2_trimmed.fastq.gz \
        -h results/CONTROL/trimming/${base}_fastp.html \
        -j results/CONTROL/trimming/${base}_fastp.json \
        -w $THREADS
done

echo "✅ Trimming complete! Check reports in results/AD/trimming and results/CONTROL/trimming"
