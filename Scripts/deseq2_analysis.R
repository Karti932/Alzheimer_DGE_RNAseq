# Load required libraries
library(DESeq2)
library(ggplot2)

# ===== STEP 1: Load and Prepare Count Data =====
cat("Loading count data...\n")
counts_data <- read.table("counts/combined_counts.txt", 
                         header=TRUE, 
                         row.names=1, 
                         skip=1)

# Extract only count columns (columns 6 onwards contain actual counts)
count_matrix <- counts_data[, 6:ncol(counts_data)]

# Clean up column names - FIXED VERSION
colnames(count_matrix) <- gsub("results.AD.alignment.", "", colnames(count_matrix))
colnames(count_matrix) <- gsub("results.CONTROL.alignment.", "", colnames(count_matrix))
colnames(count_matrix) <- gsub(".bam", "", colnames(count_matrix))

cat("Count matrix dimensions:", nrow(count_matrix), "genes x", ncol(count_matrix), "samples\n")
cat("Cleaned column names:", colnames(count_matrix), "\n")

# ===== STEP 2: Load Sample Information =====
cat("\nLoading sample information...\n")
sample_info <- read.csv("counts/sample_info.csv", row.names=1)
sample_info$condition <- factor(sample_info$condition, levels=c("CONTROL", "AD"))

# VERIFY NAMES MATCH
cat("Samples in count matrix:", colnames(count_matrix), "\n")
cat("Samples in metadata:", rownames(sample_info), "\n")

# Reorder sample_info to match count_matrix order
sample_info <- sample_info[colnames(count_matrix), , drop=FALSE]

cat("\nAfter reordering - checking match:\n")
cat("All names match:", all(colnames(count_matrix) == rownames(sample_info)), "\n")

# ===== STEP 3: Create DESeq2 Dataset =====
cat("\nCreating DESeq2 dataset...\n")
dds <- DESeqDataSetFromMatrix(
    countData = count_matrix,
    colData = sample_info,
    design = ~ condition
)

# Filter low-count genes
cat("Filtering low-count genes...\n")
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep, ]
cat("Retained", sum(keep), "genes after filtering\n")

# ===== STEP 4: Run DESeq2 Analysis =====
cat("\nRunning DESeq2 differential expression analysis...\n")
dds <- DESeq(dds)

# Extract results (AD vs CONTROL)
res <- results(dds, contrast=c("condition", "AD", "CONTROL"))

# Order by adjusted p-value
res_ordered <- res[order(res$padj), ]

# ===== STEP 5: Summarize Results =====
cat("\n===== DIFFERENTIAL EXPRESSION SUMMARY =====\n")
print(summary(res))

# ===== STEP 6: Extract Significant Genes =====
sig_genes <- subset(res_ordered, padj < 0.05)
up_genes <- subset(res_ordered, padj < 0.05 & log2FoldChange > 1)
down_genes <- subset(res_ordered, padj < 0.05 & log2FoldChange < -1)

cat("\n===== GENE COUNTS =====\n")
cat("Total genes analyzed:", nrow(res), "\n")
cat("Significant genes (padj < 0.05):", nrow(sig_genes), "\n")
cat("Upregulated in AD (log2FC > 1):", nrow(up_genes), "\n")
cat("Downregulated in AD (log2FC < -1):", nrow(down_genes), "\n")

# ===== STEP 7: Save Results =====
cat("\nSaving results to files...\n")
dir.create("results/deseq2", showWarnings = FALSE, recursive = TRUE)

write.csv(as.data.frame(res_ordered), "results/deseq2/DESeq2_all_genes.csv")
write.csv(as.data.frame(sig_genes), "results/deseq2/significant_genes.csv")
write.csv(as.data.frame(up_genes), "results/deseq2/upregulated_genes_AD.csv")
write.csv(as.data.frame(down_genes), "results/deseq2/downregulated_genes_AD.csv")

# ===== STEP 8: Create Volcano Plot =====
cat("Creating volcano plot...\n")
pdf("results/deseq2/volcano_plot.pdf", width=10, height=8)

with(res, plot(log2FoldChange, -log10(padj),
               pch=20, 
               main="Volcano Plot: AD vs CONTROL",
               xlab="log2 Fold Change", 
               ylab="-log10(adjusted p-value)",
               col=ifelse(padj < 0.05 & abs(log2FoldChange) > 1, "red", 
                         ifelse(padj < 0.05, "orange", "gray"))))

abline(h=-log10(0.05), col="blue", lty=2, lwd=2)
abline(v=c(-1, 1), col="blue", lty=2, lwd=2)

legend("topright", 
       legend=c("Significant (|log2FC| > 1)", "Significant (|log2FC| < 1)", "Not significant"),
       col=c("red", "orange", "gray"), 
       pch=20, 
       bty="n")

dev.off()

# ===== STEP 9: Print Top Genes =====
cat("\n===== TOP 10 UPREGULATED GENES IN AD =====\n")
print(head(up_genes[, c("log2FoldChange", "padj")], 10))

cat("\n===== TOP 10 DOWNREGULATED GENES IN AD =====\n")
print(head(down_genes[, c("log2FoldChange", "padj")], 10))

cat("\n===== ANALYSIS COMPLETE! =====\n")
cat("Results saved in: results/deseq2/\n")

