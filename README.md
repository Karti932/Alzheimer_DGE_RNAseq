# Differential Gene Expression (DGE) Analysis in Alzheimer’s Disease (AD) vs Control

## Overview

This project performs **differential gene expression (DGE)** analysis on paired-end **RNA-seq** samples from **Alzheimer’s Disease (AD)** patients and **healthy Control** brain tissues.

The workflow identifies transcriptional differences related to:

* **Neurodegeneration**
* **Neuroinflammation**
* **Synaptic dysfunction**
* **Oxidative stress pathways**

This repository includes the full RNA-seq pipeline from raw FASTQ processing to DESeq2 differential expression and result visualization.

---

## Sample Information

### **Raw Data SRR IDs**

| Condition   | Sex    | Sample ID  | SRR Accession   |
| ----------- | ------ | ---------- | --------------- |
| **Control** | Female | Control_F1 | **SRR26254209** |
| **Control** | Female | Control_F2 | **SRR26253911** |
| **Control** | Male   | Control_M1 | **SRR26253991** |
| **Control** | Male   | Control_M2 | **SRR26253990** |
| **AD**      | Male   | AD_M1      | **SRR26254244** |
| **AD**      | Male   | AD_M2      | **SRR26254392** |
| **AD**      | Female | AD_F1      | **SRR26253952** |
| **AD**      | Female | AD_F2      | **SRR26254116** |

**Reference genome:** GRCh38 (Ensembl Release 112)
**Study type:** Paired-end RNA-seq
**Analysis:** Gene-level expression quantification and differential expression

---

## Pipeline Overview

This pipeline was executed in a **Conda environment** and includes the following steps:

1. **Quality Control**

   * FastQC & MultiQC
2. **Trimming**

   * fastp (adapter removal, quality trimming)
3. **Reference Genome Indexing**

   * HISAT2 genome index generation
4. **Alignment**

   * HISAT2 (paired-end mapping)
5. **Post-processing**

   * samtools sort & samtools index
6. **Gene Counting**

   * featureCounts (subread) for gene-level counts
7. **Count Matrix Preparation**
8. **Differential Expression**

   * DESeq2 R pipeline
9. **Visualization**

   * PCA plot
   * Volcano plot
   * DEG tables
10. **Functional Analysis**

* GO/KEGG using clusterProfiler

---

## Reproducibility

### **Environment Setup**

```bash
conda env create -f environment.yml
conda activate dge_env
```

### **Pipeline Execution (commands overview)**

```bash
# 1) Download
bash Scripts/sra.sh                  # Download FASTQ files (sra-tools)

# 2) Trimming
bash Scripts/fastp_trim.sh           # fastp trimming

# 3) HISAT2 indexing (run once)
hisat2-build reference/Homo_sapiens.GRCh38.dna.primary_assembly.fa reference/hisat2_index/grch38

# 4) Alignment (example loop)
for f in results/AD/trimming/*_1_trimmed.fastq.gz; do
  base=$(basename "$f" _1_trimmed.fastq.gz)
  hisat2 -p 8 -x reference/hisat2_index/grch38 \
    -1 results/AD/trimming/${base}_1_trimmed.fastq.gz \
    -2 results/AD/trimming/${base}_2_trimmed.fastq.gz \
    | samtools view -bS - | samtools sort -o results/AD/alignment/${base}.sorted.bam
  samtools index results/AD/alignment/${base}.sorted.bam
done

# Repeat for CONTROL samples

# 5) Gene counting with featureCounts
featureCounts -T 8 -a reference/Homo_sapiens.GRCh38.112.gtf \
  -o results/counts/combined_counts.txt results/*/alignment/*.sorted.bam

# 6) DESeq2
Rscript Scripts/deseq2_analysis.R
```

Generated outputs include:

* Trimmed FASTQs
* Sorted & indexed BAM files
* Combined count matrix
* DEG tables
* PCA & Volcano plots

---

## Tools Used

| Tool                             | Purpose                 |
| -------------------------------- | ----------------------- |
| **FastQC / MultiQC**             | Quality control         |
| **fastp**                        | Trimming & filtering    |
| **HISAT2**                       | Splice-aware alignment  |
| **Samtools**                     | Sorting & indexing      |
| **featureCounts (subread)**      | Gene-level counting     |
| **DESeq2**                       | Differential expression |
| **clusterProfiler**              | Pathway enrichment      |
| **sra-tools**                    | FASTQ download          |
| **Python (matplotlib, seaborn)** | Visualization           |

---

## Key Observations

* PCA shows strong separation between AD and Control samples.
* AD samples show **upregulation of inflammatory and microglial genes**.
* Many **synaptic and neuronal signaling genes are down-regulated**.
* Volcano plots reveal robust differentially expressed genes (padj < 0.05).
* Enrichment analysis indicates involvement of:

  * Immune activation
  * Oxidative stress response
  * Synaptic dysfunction
  * Neurodegenerative pathways

---

## Repository Structure

```
DGE_ADvsCONTROL/
├── Scripts/
│   ├── sra.sh
│   ├── fastp_trim.sh
│   ├── align_all_samples.sh   # hisat2 alignment wrapper
│   └── deseq2_analysis.R
│
├── results/
│   ├── counts/
│   │   ├── combined_counts
│   │   └── sample_info.xlsx
│   │
│   ├── deseq2/
│   │   ├── DESeq2_all_genes.xlsx
│   │   ├── significant_genes.xlsx
│   │   ├── upregulated_genes_AD.xlsx
│   │   ├── downregulated_genes_AD.xlsx
│   │   └── volcano_plot.pdf
│   │
│   └── multiqc_summary/
│       └── multiqc_report.html
│
├── environment.yml
├── .gitignore
└── README.md
```

---

## Biological Context

Alzheimer’s Disease pathology involves:

* Amyloid-β accumulation
* Tau protein aggregation
* Microglial activation & inflammation
* Synaptic loss
* Oxidative stress

The differential expression results in this analysis reflect these biological processes, highlighting key dysregulated pathways and genes linked to AD.

---

## Reproducibility Checklist

* `environment.yml` — full Conda setup
* `Scripts/` — pipeline automation
* `Significant_DEGs.xlsx` — final gene list
* `multiqc_report.html` — QC summary
* `combined_counts` — read count matrix

---

## Author

**Karthik R**
MSc Bioinformatics – Garden City University
Specialized in RNA-seq, DGE, genomics, and computational biology.
