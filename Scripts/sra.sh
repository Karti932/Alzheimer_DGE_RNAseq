#!/bin/bash
# =====================================================
# Script: download_sra_organized_parallel.sh
# Purpose: Download RNA-seq FASTQs and organize into AD/CONTROL folders
# Using 10 threads for fasterq-dump
# Author: Karthik
# =====================================================

# Base project directory
BASE_DIR="$HOME/DGE"

# Create folder structure (if not already created)
mkdir -p $BASE_DIR/{AD,CONTROL,alignments,counts,qc,trimmed,scripts,results}

# Define samples
CONTROL_SAMPLES=(
SRR26254209
SRR26253911
SRR26253991
SRR26253990
)

AD_SAMPLES=(
SRR26254244
SRR26254392
SRR26253952
SRR26254116
)

# =====================================================
# Function to download and gzip FASTQs with 10 threads
# =====================================================
download_sample() {
    SAMPLE=$1
    TARGET_DIR=$2

    echo "==== Downloading $SAMPLE into $TARGET_DIR ===="
    
    # Download .sra file
    prefetch $SAMPLE

    # Convert to FASTQ using 10 threads
    fasterq-dump --split-files --threads 10 --gzip $SAMPLE -O $TARGET_DIR

    # Optional: clean up .sra cache to save space
    rm -rf ~/ncbi/public/sra/$SAMPLE.sra

    echo "---- Done $SAMPLE ----"
}

# =====================================================
# Download CONTROL samples
# =====================================================
echo "=== Downloading CONTROL samples ==="
for s in "${CONTROL_SAMPLES[@]}"; do
    download_sample $s "$BASE_DIR/CONTROL"
done

# =====================================================
# Download AD samples
# =====================================================
echo "=== Downloading AD samples ==="
for s in "${AD_SAMPLES[@]}"; do
    download_sample $s "$BASE_DIR/AD"
done

echo "✅ All downloads complete! Files organized in:"
echo "$BASE_DIR/CONTROL and $BASE_DIR/AD"

