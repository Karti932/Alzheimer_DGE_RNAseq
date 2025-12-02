#!/bin/bash

# Set paths
INDEX="reference/hisat2_index/grch38_snp_tran/genome_snp_tran"
GTF="reference/Homo_sapiens.GRCh38.112.gtf"
THREADS=10  # Changed to 10 as you requested

# Create output directories
mkdir -p results/AD/alignment
mkdir -p results/CONTROL/alignment

echo "Starting alignment with direct BAM output (no SAM files)..."

# Align AD samples
for sample in SRR26253952 SRR26254116 SRR26254244 SRR26254392
do
    echo "Aligning AD sample: $sample"
    
    hisat2 -p $THREADS --dta \
        -x $INDEX \
        -1 AD/${sample}_1.fastq.gz \
        -2 AD/${sample}_2.fastq.gz \
        --summary-file results/AD/alignment/${sample}_summary.txt \
        | samtools sort -@ $THREADS -o results/AD/alignment/${sample}.bam -
    
    samtools index results/AD/alignment/${sample}.bam
    
    echo "Completed: $sample"
done

# Align CONTROL samples
for sample in SRR26253911 SRR26253990 SRR26253991 SRR26254209
do
    echo "Aligning CONTROL sample: $sample"
    
    hisat2 -p $THREADS --dta \
        -x $INDEX \
        -1 CONTROL/${sample}_1.fastq.gz \
        -2 CONTROL/${sample}_2.fastq.gz \
        --summary-file results/CONTROL/alignment/${sample}_summary.txt \
        | samtools sort -@ $THREADS -o results/CONTROL/alignment/${sample}.bam -
    
    samtools index results/CONTROL/alignment/${sample}.bam
    
    echo "Completed: $sample"
done

echo "All alignments complete!"

