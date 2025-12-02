# Differential Gene Expression (DGE) Analysis in Alzheimer’s Disease (AD) vs Control

## Overview

This project performs **differential gene expression (DGE)** analysis on paired-end **RNA-seq** samples from **Alzheimer’s Disease (AD)** and matched **healthy Control** brain tissues. The workflow identifies transcriptional signatures associated with **neurodegeneration**, **inflammation**, **synaptic dysfunction**, and **cellular stress pathways** known to be altered in AD.

The analysis includes:

* Raw FASTQ processing
* Quality control
* Read trimming
* Genome alignment using **STAR**
* Gene quantification
* Differential expression analysis using **DESeq2**
* Visualization (PCA, Volcano plot)
* Functional interpretation (GO/KEGG)

---

## Sample Information

| Group       | Type    | Description                         |
| ----------- | ------- | ----------------------------------- |
| **AD**      | Disease | Alzheimer’s brain tissue RNA-seq    |
| **Control** | Healthy | Normal brain tissue RNA-seq samples |

**Reference genome:** GRCh38 (Ensembl Release 112)
**Study type:** Paired-end RNA-seq
**Analysis type:** Gene-level differential expression

---

## Pipeline Overview

The full pipeline was executed in a **Conda environment** using standard RNA-seq tools:

1. **Quality Control** → FastQC, MultiQC
2. **Trimming** → fastp
3. **Reference Indexing** → STAR genomeGenerate
4. **Alignment** → STAR (sorted BAM output)
5. **Gene Counting** → STAR `--quantMode GeneCounts`
6. **Count Matrix Assembly**
7. **Differential Expression** → DESeq2
8. **Visualization** → PCA & Volcano plot
9. **Functional Enrichment** → clusterProfiler (GO/KEGG)

---

## Reproducibility

### Environment Setup

```bash
conda env create -f environment.yml
conda activate dge_env
```

### Pipeline Execution

Each stage is automated through scripts in the **Scripts/** directory:

```bash
bash sra.sh                  # Download FASTQ
bash fastp_trim.sh           # Trimming
bash align_all_samples.sh    # STAR alignment
Rscript deseq2_analysis.R    # Differential expression
```

Outputs include:

* Trimmed FASTQs
* Sorted BAMs
* Combined count matrix
* Significant DEGs
* PCA & Volcano plots

---

## Tools Used

| Tool                             | Purpose                      |
| -------------------------------- | ---------------------------- |
| **FastQC / MultiQC**             | Raw & trimmed read QC        |
| **fastp**                        | Adapter trimming & filtering |
| **STAR**                         | Splice-aware alignment       |
| **Samtools**                     | Sorting & indexing           |
| **DESeq2**                       | Differential expression      |
| **clusterProfiler**              | Pathway enrichment           |
| **sra-tools**                    | FASTQ download               |
| **Python (matplotlib, seaborn)** | Visualization                |

---

## Key Observations

* PCA plot reveals clear separation between AD and Control groups.
* AD samples show increased expression of **inflammatory and microglial genes**.
* Synaptic signaling and neuronal communication genes are significantly **down-regulated**.
* Volcano plots highlight numerous significantly altered genes at padj < 0.05.
* Enrichment analysis shows involvement of:

  * Oxidative stress pathways
  * Immune activation
  * Synaptic dysfunction
  * Neuronal injury response

---

## Repository Structure

```
DGE_ADvsCONTROL/
├── Scripts/
│   ├── sra.sh
│   ├── fastp_trim.sh
│   ├── align_all_samples.sh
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

Alzheimer’s Disease involves:

* Amyloid-β accumulation
* Tau aggregation
* Neuroinflammation
* Synaptic loss
* Oxidative stress

The DGE results from this project strongly correspond with these hallmarks, providing gene-level insight into AD molecular pathology.

---

## Reproducibility Checklist

* `environment.yml` — Conda setup
* `Scripts/` — Automated pipeline
* `Significant_DEGs.csv` — Final DE genes
* `multiqc_report.html` — QC overview
* `all_samples_matrix.tsv` — Raw count matrix

---

## Author

**Karthik R**
MSc Bioinformatics – Garden City University
Specializing in RNA-seq, DGE, genomics & computational biology.
