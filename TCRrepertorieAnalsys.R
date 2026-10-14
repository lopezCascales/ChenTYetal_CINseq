# ==============================================================================
# TCR REPERTOIRE ANALYSIS FROM SMART-SEQ / SORT-SEQ GENE EXPRESSION DATA
# WITH INTEGRATED QUALITY CONTROL
#
# SET WORKING DIRECTORY — change this to the folder containing:
#   - TCRreceptors.txt
#   - AnnotatedDB_256_264_5p1_noERCC.csv
#   - AnnotatedDB_255_noERCC_TcellsinSORTseqplate.csv
# ==============================================================================

# !! EDIT THIS PATH before running !!
# setwd("/path/to/your/data/folder")

# Verify files are present before starting
required_files <- c(
  "TCRreceptors.txt",
  "AnnotatedDB_256_264_5p1_noERCC.csv",
  "AnnotatedDB_255_noERCC_TcellsinSORTseqplate.csv"
)

missing <- required_files[!file.exists(required_files)]
if (length(missing) > 0) {
  stop(
    "Missing required files in working directory (", getwd(), "):\n",
    paste(" -", missing, collapse = "\n"), "\n\n",
    "Run setwd('/path/to/your/files') before sourcing this script."
  )
} else {
  cat("All required input files found in:", getwd(), "\n\n")
}
# ==============================================================================
#
# PIPELINE ORDER:
#   Section QC : Load raw matrices -> Seurat QC -> filter cells -> extract clean counts
#   Section 0+ : TCR gene reference, diversity, frequency, MNT vs nMNT analyses
#
# HOW TO RUN THIS SCRIPT -- IMPORTANT:
#   Source the entire script at once. Do NOT run line by line.
#
#   In RStudio:   Click "Source" button (top right of editor), OR Ctrl+Shift+S
#   In terminal:  Rscript TCR_analysis_with_conditions_FINAL.R
#   In R console: source("TCR_analysis_with_conditions_FINAL.R")
#
#   Output files (SVG + PDF + TIFF) will appear in your working directory.
#   Check with: getwd()
# ==============================================================================
#
# STUDY DESIGN:
#   This script analyses single-cell gene expression count matrices from four
#   sequencing plates (Plate 255, 256, 264, TCRseq_5p1). Each plate contains
#   cells annotated by:
#     - Phenotype : PT (tumor phenotype), NT (non-tumor), Tcell (Plate 255)
#     - Condition : biological treatment/cell-type label (e.g. CMMNs, RDnMN)
#     - Class2    : high-level biological grouping (MN, nonMN, Tcells, etc.)
#
# IMPORTANT CAVEAT:
#   The input data are GENE EXPRESSION counts (reads per gene per cell),
#   NOT TCR sequence reads from VDJ or 10x immune profiling.
#   Therefore:
#     - Shannon diversity measures GENE-LEVEL expression diversity, not true
#       TCR clonotype diversity.
#     - "Clonotypes" in this script refer to highly expressed genes, not
#       rearranged TCR sequences.
#     - Hyperexpanded "clones" are genes with relative frequency > 1%, which
#       in this dataset turn out to be mitochondrial genes (MT-ND4, MT-ATP6…),
#       reflecting metabolic activation of T cells, not antigen-driven clonal
#       expansion.
#
# TCR GENE ANALYSIS (Section 5b):
#   A curated list of 110+ TCR gene segments (TRAV, TRAJ, TRBV, TRBJ, TRAC,
#   TRBC, TRDC, TRGC) is used to specifically quantify TCR gene expression.
#   These genes serve as a proxy for T cell presence and TCR chain usage across
#   groups, even though individual CDR3 sequences cannot be resolved from
#   bulk/Smart-seq expression data.
#
# ==============================================================================

library(dplyr)
library(tidyr)
library(ggplot2)
library(vegan)
library(stringr)
library(patchwork)
library(Matrix)
library(Seurat)
library(SeuratObject)
library(purrr)

# Explicitly prefer dplyr functions to avoid masking by Seurat/biomaRt/MASS
library(conflicted)
conflict_prefer("select",  "dplyr")
conflict_prefer("filter",  "dplyr")
conflict_prefer("rename",  "dplyr")
conflict_prefer("count",   "dplyr")
conflict_prefer("slice",   "dplyr")
conflict_prefer("mutate",  "dplyr")
conflict_prefer("arrange", "dplyr")

# ==============================================================================
# HELPER: save figures in SVG, PDF and TIFF simultaneously
# Usage: save_fig("filename", width = 10, height = 7)
# All three files are written to the working directory.
# TIFF uses 300 dpi (publication quality).
# ==============================================================================

save_fig <- function(name, width = 10, height = 7, dpi = 300) {
  ggsave(paste0(name, ".svg"),  width = width, height = height)
  ggsave(paste0(name, ".pdf"),  width = width, height = height)
  ggsave(paste0(name, ".tiff"), width = width, height = height,
         dpi = dpi, compression = "lzw")
}

# ==============================================================================
# 0. TCR GENE REFERENCE LIST
# ==============================================================================
# Curated list of human TCR gene segments from IMGT/Ensembl.
# Covers: alpha (TRA), beta (TRB), delta (TRD), gamma (TRG) chains.
# Includes: V (variable), J (joining), C (constant) segments.
# Source: IMGT database / Ensembl gene IDs provided by user.
#
# These gene symbols are used in Section 5b to subset the expression matrix
# and quantify TCR gene expression per group.
# NOTE: Gene names in the count matrix may appear as HGNC symbols (TRAV1-1,
# TRBV2…) or Ensembl IDs (ENSG…). The regex below matches both formats.
# ==============================================================================

# TCRreceptors.txt format -- one entry per line, comma-separated, NO header:
#   ENSG00000277734,TRAC,TRA
#   ENSG00000211751,TRBC1,TRB
#   ...
# Columns: EnsemblID, Symbol, Chain

tcr_genes <- read.delim(
  "TCRreceptors.txt",
  header    = FALSE,
  sep       = "\t",
  col.names = c("EnsemblID", "Symbol", "Chain"),
  strip.white = TRUE,
  stringsAsFactors = FALSE
)

# Sanity check -- print first rows and column names
cat("TCR file columns:", paste(colnames(tcr_genes), collapse = ", "), "\n")
cat("TCR reference loaded:", nrow(tcr_genes), "gene segments,",
    length(unique(tcr_genes$Chain)), "chains\n")
cat("Chains:", paste(sort(unique(tcr_genes$Chain)), collapse = ", "), "\n")
cat("First rows:\n")
print(head(tcr_genes, 3))
cat("\n")

# Validate expected columns exist
stopifnot(
  "EnsemblID" %in% colnames(tcr_genes),
  "Symbol"    %in% colnames(tcr_genes),
  "Chain"     %in% colnames(tcr_genes)
)

# Build regex matching EITHER HGNC symbols OR Ensembl IDs in the GENEID column.
# We use fixed string matching via %in% in the filter below (faster + no regex escaping issues)
tcr_all_ids <- c(tcr_genes$Symbol, tcr_genes$EnsemblID)

cat("TCR reference: ", nrow(tcr_genes), "gene segments across",
    length(unique(tcr_genes$Chain)), "chains\n")
cat("Chains:", paste(sort(unique(tcr_genes$Chain)), collapse = ", "), "\n\n")

# ==============================================================================
# QC. QUALITY CONTROL -- runs BEFORE all analyses
# ==============================================================================
# METHOD:
#   1. Load raw count matrices
#   2. Remove ERCC spike-ins and empty wells
#   3. Create Seurat objects and compute per-cell QC metrics
#   4. Plot QC distributions (nFeature, nCount, MT ratio)
#   5. Apply QC thresholds to filter low-quality cells
#   6. Extract clean count matrices for all downstream analyses
#
# THRESHOLDS (adjust after inspecting QC plots):
#   MT_CUTOFF     : max mitochondrial ratio (35%)
#   N_FEATURE_MIN : min genes detected per cell
#   N_FEATURE_MAX : max genes detected (removes doublets)
# ==============================================================================

MT_CUTOFF       <- 0.35    # max mitochondrial ratio
N_FEATURE_MIN   <- 500     # min genes per cell
N_FEATURE_MAX   <- 20000   # max genes per cell
EXPECTED_COUNTS <- 7000    # reference line for count plots

# ── QC-1. Load raw matrices ───────────────────────────────────────────────────
cat("Loading raw count matrices...\n")

counts_wide_main_raw <- read.csv("AnnotatedDB_256_264_5p1_noERCC.csv",
                                 row.names   = 1,
                                 check.names = FALSE)

counts_wide_255_raw  <- read.csv("AnnotatedDB_255_noERCC_TcellsinSORTseqplate.csv",
                                 row.names   = 1,
                                 check.names = FALSE)

cat("Raw dims - Plate 256/264/5p1:", dim(counts_wide_main_raw), "\n")
cat("Raw dims - Plate 255:        ", dim(counts_wide_255_raw),  "\n")

# ── QC-2. Clean and convert to sparse matrix ──────────────────────────────────
preprocess_matrix <- function(mat, name) {
  cat("\n--- Preprocessing:", name, "---\n")
  mat[is.na(mat)] <- 0
  mat <- as.matrix(mat)
  storage.mode(mat) <- "numeric"

  # Remove residual ERCC rows
  ercc <- grep("^ERCC[._-]", rownames(mat), value = TRUE)
  cat("  ERCC rows found:", length(ercc), "\n")
  if (length(ercc) > 0) mat <- mat[!rownames(mat) %in% ercc, ]

  # Remove empty wells
  empty <- grep("empty", colnames(mat), ignore.case = TRUE)
  cat("  Empty wells found:", length(empty), "\n")
  if (length(empty) > 0) mat <- mat[, -empty]

  cat("  Clean dims:", dim(mat), "\n")
  Matrix::Matrix(mat, sparse = TRUE)
}

mat_main <- preprocess_matrix(counts_wide_main_raw, "Plates 256/264/5p1")
mat_255  <- preprocess_matrix(counts_wide_255_raw,  "Plate 255")

# ── QC-3. Create Seurat objects ───────────────────────────────────────────────
cat("\nCreating Seurat objects...\n")

make_seurat_qc <- function(mat, project_name) {
  obj <- CreateSeuratObject(
    counts       = mat,
    min.cells    = 3,
    min.features = 20,
    project      = project_name
  )
  obj$RatioMIT <- PercentageFeatureSet(obj, pattern = "^MT-") / 100
  cat(" ", project_name, "- cells:", ncol(obj), "| genes:", nrow(obj), "\n")
  obj
}

seurat_main <- make_seurat_qc(mat_main, "TCR_256_264_5p1")
seurat_255  <- make_seurat_qc(mat_255,  "TCR_255")

# Add condition metadata to Seurat objects
add_condition_meta <- function(obj) {
  all_cond    <- c("PGMNTs","RDMNTs","PGnMNT","RDnMNT","CMCD8s",
                   "CMMNs","CMnMN","RDnMN","RDMNT","PGMNs","PGnMN","RDMNs")
  cond_regex  <- paste(all_cond, collapse = "|")
  cell_names  <- colnames(obj)

  meta <- data.frame(
    Sample = cell_names,
    row.names = cell_names,
    stringsAsFactors = FALSE
  ) %>%
    mutate(
      Plate = case_when(
        grepl("^Tcells_", Sample) ~ "Plate_255",
        grepl("^256_",    Sample) ~ "Plate_256",
        grepl("^264_",    Sample) ~ "Plate_264",
        grepl("^5p1_",    Sample) ~ "TCRseq_5p1",
        TRUE                      ~ "Plate_255"
      ),
      Phenotype = case_when(
        grepl("^Tcells_", Sample) ~ "Tcell",
        grepl("_PT_",     Sample) ~ "PT",
        grepl("_NT_",     Sample) ~ "NT",
        TRUE                      ~ "Tcell"
      ),
      Condition = {
        x <- stringr::str_extract(Sample, cond_regex)
        dplyr::case_when(
          grepl("^Tcells_", Sample) ~ "Tcell",
          is.na(x)                  ~ "Tcell",
          TRUE                      ~ x
        )
      },
      MNT_class = case_when(
        Condition %in% c("RDMNT", "PGMNTs", "RDMNTs")      ~ "MNT",
        Condition %in% c("PGnMNT", "RDnMNT")               ~ "nMNT",
        Condition %in% c("CMMNs", "PGMNs", "RDMNs")        ~ "MN",
        Condition %in% c("CMnMN", "RDnMN", "PGnMN")        ~ "nMN",
        Condition %in% c("Tcell", "CMCD8s")                 ~ "Tcell",
        TRUE                                                  ~ "other"
      ),
      Interaction = case_when(
        grepl("^PG", Condition) ~ "PG",
        grepl("^RD", Condition) ~ "RD",
        grepl("^CM", Condition) ~ "CM",
        Condition == "Tcell"    ~ "none",
        TRUE                    ~ "other"
      )
    )

  obj <- AddMetaData(obj, metadata = meta)
  obj
}

seurat_main <- add_condition_meta(seurat_main)
seurat_255  <- add_condition_meta(seurat_255)

# ── QC-4. QC PLOTS (before filtering) ────────────────────────────────────────
cat("\nGenerating QC plots (before filtering)...\n")

meta_before <- bind_rows(
  seurat_main@meta.data %>% tibble::rownames_to_column("CellID"),
  seurat_255@meta.data  %>% tibble::rownames_to_column("CellID")
)

cat("Total cells before QC:", nrow(meta_before), "\n")

# Print QC summary per group
cat("\n--- QC summary per plate (before filtering) ---\n")
meta_before %>%
  group_by(Plate, Condition) %>%
  summarise(
    N          = n(),
    Med_genes  = round(median(nFeature_RNA), 0),
    Med_counts = round(median(nCount_RNA), 0),
    Med_MT     = round(median(RatioMIT), 3),
    Pct_highMT = round(mean(RatioMIT > MT_CUTOFF) * 100, 1),
    .groups = "drop"
  ) %>%
  print(n = 20)

# Violin: nFeature, nCount, MT before QC
p_violin_before <- meta_before %>%
  tidyr::pivot_longer(cols = c(nFeature_RNA, nCount_RNA, RatioMIT),
                      names_to = "Metric", values_to = "Value") %>%
  ggplot(aes(x = Condition, y = Value, fill = MNT_class)) +
  geom_violin(scale = "width", alpha = 0.8) +
  geom_boxplot(width = 0.08, fill = "white", outlier.size = 0.3) +
  facet_grid(Metric ~ Plate, scales = "free") +
  scale_fill_manual(values = c("MNT"="#e74c3c","nMNT"="#3498db",
                                "Tcell"="#27ae60","other"="grey70")) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1, size = 7),
        strip.text  = element_text(face = "bold")) +
  labs(title = "QC metrics before filtering",
       x = NULL, y = "Value", fill = "MNT class")

save_fig("QC_violin_before_filtering", width = 18, height = 10)

# nFeature density with cutoff lines
p_feat_dens <- meta_before %>%
  ggplot(aes(x = nFeature_RNA, color = Condition, fill = Condition)) +
  geom_density(alpha = 0.15) +
  scale_x_log10() +
  geom_vline(xintercept = c(N_FEATURE_MIN, N_FEATURE_MAX),
             linetype = "dashed", color = "red") +
  facet_wrap(~Plate, scales = "free_y") +
  theme_classic() +
  theme(strip.text = element_text(face = "bold")) +
  labs(title = "Gene detection per cell",
       subtitle = paste("Cutoffs:", N_FEATURE_MIN, "-", N_FEATURE_MAX),
       x = "nFeature_RNA (log10)", y = "Density")

save_fig("QC_nFeature_density", width = 14, height = 5)

# MT ratio density with cutoff
p_mt_dens <- meta_before %>%
  ggplot(aes(x = RatioMIT, color = Condition, fill = Condition)) +
  geom_density(alpha = 0.15) +
  geom_vline(xintercept = MT_CUTOFF, linetype = "dashed", color = "red") +
  facet_wrap(~Plate, scales = "free_y") +
  theme_classic() +
  theme(strip.text = element_text(face = "bold")) +
  labs(title = "Mitochondrial ratio per cell",
       subtitle = paste("Cutoff:", MT_CUTOFF),
       x = "MT ratio", y = "Density")

save_fig("QC_MT_density", width = 14, height = 5)

# nCount vs nFeature scatter
p_scatter <- meta_before %>%
  ggplot(aes(x = nCount_RNA, y = nFeature_RNA, color = RatioMIT)) +
  geom_point(size = 0.5, alpha = 0.4) +
  scale_colour_gradient(low = "gray90", high = "black", name = "MT ratio") +
  scale_x_log10() +
  scale_y_log10() +
  geom_vline(xintercept = EXPECTED_COUNTS, linetype = "dashed", color = "red") +
  geom_hline(yintercept = N_FEATURE_MIN,   linetype = "dashed", color = "red") +
  facet_wrap(~Plate) +
  theme_classic() +
  theme(strip.text = element_text(face = "bold")) +
  labs(title = "nCount vs nFeature (darker = higher MT)",
       x = "Total counts (log10)", y = "Genes detected (log10)")

save_fig("QC_scatter_count_vs_feature", width = 14, height = 5)

# Per-plate dashboard (nFeature / nCount / MT stacked)
for (plt in unique(meta_before$Plate)) {
  d <- meta_before %>% filter(Plate == plt)

  pa <- ggplot(d, aes(x = Condition, y = nFeature_RNA, fill = MNT_class)) +
    geom_boxplot(outlier.size = 0.4) +
    geom_hline(yintercept = c(N_FEATURE_MIN, N_FEATURE_MAX),
               linetype = "dashed", color = "red") +
    scale_fill_manual(values = c("MNT"="#e74c3c","nMNT"="#3498db",
                                  "Tcell"="#27ae60","other"="grey70")) +
    theme_classic() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
    labs(title = "nFeature_RNA", x = NULL)

  pb <- ggplot(d, aes(x = Condition, y = nCount_RNA, fill = MNT_class)) +
    geom_boxplot(outlier.size = 0.4) +
    geom_hline(yintercept = EXPECTED_COUNTS, linetype = "dashed", color = "red") +
    scale_fill_manual(values = c("MNT"="#e74c3c","nMNT"="#3498db",
                                  "Tcell"="#27ae60","other"="grey70")) +
    theme_classic() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
    labs(title = "nCount_RNA", x = NULL)

  pc <- ggplot(d, aes(x = Condition, y = RatioMIT, fill = MNT_class)) +
    geom_boxplot(outlier.size = 0.4) +
    geom_hline(yintercept = MT_CUTOFF, linetype = "dashed", color = "red") +
    scale_fill_manual(values = c("MNT"="#e74c3c","nMNT"="#3498db",
                                  "Tcell"="#27ae60","other"="grey70")) +
    theme_classic() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
    labs(title = "MT ratio", x = NULL)

  dashboard <- (pa / pb / pc) +
    plot_layout(guides = "collect") +
    plot_annotation(
      title   = paste("QC dashboard --", plt),
      caption = paste("Cutoffs: genes", N_FEATURE_MIN, "-", N_FEATURE_MAX,
                      "| MT <", MT_CUTOFF)
    )

  fname <- paste0("QC_dashboard_", gsub("[^A-Za-z0-9]", "_", plt))
  save_fig(fname, width = 10, height = 12)
  cat("  Saved QC dashboard:", plt, "\n")
}

# Save beforeQC objects
saveRDS(seurat_main, "beforeQC_seurat_main_256_264_5p1.rds")
saveRDS(seurat_255,  "beforeQC_seurat_255_Tcells.rds")

# ── QC-5. APPLY FILTERS ───────────────────────────────────────────────────────
cat("\n--- Applying QC filters ---\n")
cat("  MT <", MT_CUTOFF, "| genes", N_FEATURE_MIN, "-", N_FEATURE_MAX, "\n")

filter_seurat <- function(obj, label) {
  n_before <- ncol(obj)
  obj_f <- subset(
    obj,
    subset = nFeature_RNA > N_FEATURE_MIN &
             nFeature_RNA < N_FEATURE_MAX &
             RatioMIT     < MT_CUTOFF
  )
  n_after <- ncol(obj_f)
  cat(" ", label, ": kept", n_after, "/", n_before,
      "(removed", n_before - n_after, "cells,",
      round((n_before - n_after) / n_before * 100, 1), "%)\n")
  obj_f
}

afterQC_main <- filter_seurat(seurat_main, "Plates 256/264/5p1")
afterQC_255  <- filter_seurat(seurat_255,  "Plate 255")

saveRDS(afterQC_main, "afterQC_seurat_main_256_264_5p1.rds")
saveRDS(afterQC_255,  "afterQC_seurat_255_Tcells.rds")

# ── QC-6. AFTER-QC VIOLIN ─────────────────────────────────────────────────────
meta_after <- bind_rows(
  afterQC_main@meta.data %>% tibble::rownames_to_column("CellID"),
  afterQC_255@meta.data  %>% tibble::rownames_to_column("CellID")
)
cat("\nTotal cells after QC:", nrow(meta_after), "\n")

p_violin_after <- meta_after %>%
  tidyr::pivot_longer(cols = c(nFeature_RNA, nCount_RNA, RatioMIT),
                      names_to = "Metric", values_to = "Value") %>%
  ggplot(aes(x = Condition, y = Value, fill = MNT_class)) +
  geom_violin(scale = "width", alpha = 0.8) +
  geom_boxplot(width = 0.08, fill = "white", outlier.size = 0.3) +
  facet_grid(Metric ~ Plate, scales = "free") +
  scale_fill_manual(values = c("MNT"="#e74c3c","nMNT"="#3498db",
                                "Tcell"="#27ae60","other"="grey70")) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1, size = 7),
        strip.text  = element_text(face = "bold")) +
  labs(title = "QC metrics after filtering",
       x = NULL, y = "Value", fill = "MNT class")

save_fig("QC_violin_after_filtering", width = 18, height = 10)

# Before vs after cell count comparison
counts_compare <- bind_rows(
  meta_before %>% mutate(Stage = "Before QC"),
  meta_after  %>% mutate(Stage = "After QC")
) %>%
  count(Plate, Condition, MNT_class, Stage) %>%
  mutate(Stage = factor(Stage, levels = c("Before QC", "After QC")))

p_before_after <- ggplot(counts_compare,
       aes(x = Condition, y = n, fill = Stage)) +
  geom_col(position = position_dodge(0.7), width = 0.6) +
  facet_wrap(~Plate, scales = "free_x") +
  scale_fill_manual(values = c("Before QC" = "grey60", "After QC" = "#27ae60")) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        strip.text  = element_text(face = "bold")) +
  labs(title = "Cell counts before vs after QC",
       x = "Condition", y = "N cells", fill = NULL)

save_fig("QC_before_vs_after_cells", width = 14, height = 5)

# QC summary table
qc_table <- bind_rows(
  seurat_main@meta.data %>% tibble::rownames_to_column("CellID"),
  seurat_255@meta.data  %>% tibble::rownames_to_column("CellID")
) %>%
  mutate(QC_pass = nFeature_RNA > N_FEATURE_MIN &
                   nFeature_RNA < N_FEATURE_MAX &
                   RatioMIT < MT_CUTOFF) %>%
  group_by(Plate, Condition, MNT_class) %>%
  summarise(
    N_before  = n(),
    N_pass    = sum(QC_pass),
    N_removed = sum(!QC_pass),
    Pct_pass  = round(mean(QC_pass) * 100, 1),
    Med_genes = round(median(nFeature_RNA[QC_pass], na.rm = TRUE), 0),
    Med_MT    = round(median(RatioMIT[QC_pass],    na.rm = TRUE), 3),
    .groups   = "drop"
  )

cat("\n--- QC table per group ---\n")
print(qc_table)
write.csv(qc_table, "QC_summary_per_group.csv", row.names = FALSE)

# ── QC-7. EXTRACT CLEAN COUNT MATRICES FOR DOWNSTREAM ANALYSIS ───────────────
# These replace counts_wide_main / counts_wide_255 in all sections below.
# Only QC-passing cells are included.
cat("\nExtracting clean count matrices from afterQC Seurat objects...\n")

counts_wide_main <- as.data.frame(
  as.matrix(GetAssayData(afterQC_main, layer = "counts"))
)
counts_wide_255 <- as.data.frame(
  as.matrix(GetAssayData(afterQC_255, layer = "counts"))
)

cat("Clean dims - Plate 256/264/5p1:", dim(counts_wide_main), "\n")
cat("Clean dims - Plate 255:        ", dim(counts_wide_255),  "\n")

# ==============================================================================
# 1. LOAD DATA (counts_wide_main / counts_wide_255 already loaded above from QC)
# ==============================================================================
# NOTE: Data was loaded and QC-filtered in Section QC above.
# counts_wide_main = afterQC cells from Plates 256, 264, TCRseq_5p1
# counts_wide_255  = afterQC cells from Plate 255 (T cells)
# All subsequent analyses use only QC-passing cells.
# ==============================================================================

cat("\nPlate 256/264/5p1 dims:", dim(counts_wide_main), "\n")
cat("Plate 255 dims:        ", dim(counts_wide_255),  "\n")

# ==============================================================================
# 2. WIDE -> LONG FORMAT
# ==============================================================================
# METHOD: Convert wide matrices to long (tidy) format for downstream dplyr
# operations. Each row becomes one (gene, cell, count) observation.
# ==============================================================================

counts_long_main <- counts_wide_main %>%
  tibble::rownames_to_column("GENEID") %>%
  pivot_longer(cols = -GENEID, names_to = "Sample", values_to = "Counts")

counts_long_255 <- counts_wide_255 %>%
  tibble::rownames_to_column("GENEID") %>%
  pivot_longer(cols = -GENEID, names_to = "Sample", values_to = "Counts")

# ==============================================================================
# 3. ANNOTATE PLATE / PHENOTYPE / CONDITION -- done BEFORE binding
# ==============================================================================
# METHOD: Sample metadata is parsed directly from column name conventions:
#   Plates 256/264/5p1:  {plate}_{Phenotype}_{Condition}_{CellID}
#     e.g. 256_PT_CMMNs_186  -> Plate_256 | PT | CMMNs
#   Plate 255:  Tcells_{N}   -> Plate_255 | Tcell | Tcell
#
# A biological Class2 grouping collapses fine-grained conditions into
# five categories for comparative analysis:
#   MN           : myeloid-normal conditions (CMMNs, PGMNs, RDMNs)
#   nonMN        : non-myeloid-normal (CMnMN, RDnMN, PGnMN)
#   MN-Tcells    : myeloid-normal + T cell enriched (RDMNT, PGMNTs, RDMNTs)
#   nonMN-Tcells : non-myeloid-normal + T cell enriched (PGnMNT, RDnMNT)
#   Tcells       : pure T cell populations (Tcell, CMCD8s)
#
# Empty wells (256_empty_*) are removed before annotation.
# ==============================================================================

all_conditions  <- c("PGMNTs", "RDMNTs", "PGnMNT", "RDnMNT", "CMCD8s",
                     "CMMNs",  "CMnMN",  "RDnMN",  "RDMNT",
                     "PGMNs",  "PGnMN",  "RDMNs")
condition_regex <- paste(all_conditions, collapse = "|")

annotate_samples <- function(df) {
  df %>%
    filter(!grepl("empty", Sample, ignore.case = TRUE)) %>%
    mutate(
      Plate = case_when(
        grepl("^Tcells_", Sample) ~ "Plate_255",
        grepl("^256_",    Sample) ~ "Plate_256",
        grepl("^264_",    Sample) ~ "Plate_264",
        grepl("^5p1_",    Sample) ~ "TCRseq_5p1",
        TRUE                      ~ "Plate_255"
      ),
      Phenotype = case_when(
        grepl("^Tcells_", Sample) ~ "Tcell",
        grepl("_PT_",     Sample) ~ "PT",
        grepl("_NT_",     Sample) ~ "NT",
        TRUE                      ~ "Tcell"
      ),
      Condition = str_extract(Sample, condition_regex),
      Condition = case_when(
        grepl("^Tcells_", Sample) ~ "Tcell",
        is.na(Condition)          ~ "Tcell",
        TRUE                      ~ Condition
      ),
      Group = paste(Plate, Phenotype, Condition, sep = "_"),
      Class2 = case_when(
        Condition %in% c("Tcell", "CMCD8s")            ~ "Tcells",
        Condition %in% c("CMMNs", "PGMNs", "RDMNs")   ~ "MN",
        Condition %in% c("CMnMN", "RDnMN", "PGnMN")   ~ "nonMN",
        Condition %in% c("RDMNT", "PGMNTs", "RDMNTs") ~ "MN-Tcells",
        Condition %in% c("PGnMNT", "RDnMNT")          ~ "nonMN-Tcells",
        TRUE                                            ~ "Unknown"
      )
    )
}

counts_long_main <- annotate_samples(counts_long_main)
counts_long_255  <- annotate_samples(counts_long_255)

counts_long <- bind_rows(counts_long_main, counts_long_255)
cat("Total rows after merge:", nrow(counts_long), "\n")

# Verification
cat("\n--- Cross-table: Plate x Phenotype x Condition (sample counts) ---\n")
counts_long %>%
  select(Sample, Plate, Phenotype, Condition) %>%
  distinct() %>%
  count(Plate, Phenotype, Condition) %>%
  arrange(Plate, Phenotype, Condition) %>%
  print(n = 50)

# ==============================================================================
# 4. SUMMARISE COUNTS PER GENE x GROUP
# ==============================================================================
# METHOD: Sum raw counts across all cells within each Group (Plate+Phenotype+
# Condition combination). This gives one total count per gene per group,
# which is then used for diversity and frequency calculations.
# ==============================================================================

counts_summary <- counts_long %>%
  group_by(GENEID, Plate, Phenotype, Condition, Class2, Group) %>%
  summarise(TotalCounts = sum(Counts, na.rm = TRUE), .groups = "drop")

cat("\nCounts summary dims:", dim(counts_summary), "\n")

# ==============================================================================
# 5. NUMBER OF DETECTED GENES PER GROUP
# ==============================================================================
# RESULT: NumGenes reflects the transcriptional complexity per group.
# Higher values indicate more genes detected (broader expression profile).
# ==============================================================================

clone_counts <- counts_summary %>%
  group_by(Plate, Phenotype, Condition, Class2, Group) %>%
  summarise(NumGenes = sum(TotalCounts > 0), .groups = "drop")

print(clone_counts)

# ==============================================================================
# 5b. TCR GENE EXPRESSION ANALYSIS
# ==============================================================================
# METHOD: Subset the expression matrix to the 110+ curated TCR gene segments
# (TRAV, TRAJ, TRBV, TRBJ, TRAC, TRBC, TRDC, TRGC). Match by HGNC symbol
# OR Ensembl ID to handle both naming conventions.
#
# For each group, calculate:
#   - Total TCR counts (sum of all TCR gene reads)
#   - TCR frequency (TCR counts / total group counts)
#   - Per-chain breakdown (TRA, TRB, TRD, TRG)
#   - Number of detected TCR segments (segments with > 0 reads)
#
# INTERPRETATION:
#   Groups with higher TCR gene expression / more detected segments are more
#   likely to contain bona fide T cells. This is NOT equivalent to CDR3
#   clonotype analysis -- it measures TCR gene transcription, not rearrangement.
#   However, differential V-segment usage across groups can suggest distinct
#   T cell populations or activation states.
# ==============================================================================

cat("\n=== TCR GENE EXPRESSION ANALYSIS ===\n")

# Flag TCR genes in the full counts_summary
# Try matching by symbol first, fall back to Ensembl ID
# Filter to TCR genes using exact string matching (avoids regex escaping issues
# with gene names containing hyphens and dots like TRAV38-2DV8)
tcr_summary <- counts_summary %>%
  filter(GENEID %in% tcr_all_ids) %>%
  # Join chain info: try symbol match first
  left_join(
    tcr_genes %>% dplyr::select(Symbol, Chain),
    by = c("GENEID" = "Symbol")
  ) %>%
  # Then try Ensembl ID match for any still unmatched
  left_join(
    tcr_genes %>% dplyr::select(EnsemblID, Chain) %>% dplyr::rename(Chain2 = Chain),
    by = c("GENEID" = "EnsemblID")
  ) %>%
  mutate(Chain = dplyr::coalesce(Chain, Chain2)) %>%
  dplyr::select(-Chain2)

cat("TCR genes detected in dataset:", length(unique(tcr_summary$GENEID)), "\n")
cat("Detected TCR genes:\n")
print(sort(unique(tcr_summary$GENEID)))

# ── 5b-i. Total TCR expression per group ─────────────────────────────────────
tcr_by_group <- tcr_summary %>%
  filter(Phenotype != "Unknown") %>%
  group_by(Group, Plate, Phenotype, Condition, Class2) %>%
  summarise(
    TCR_TotalCounts  = sum(TotalCounts, na.rm = TRUE),
    TCR_GenesDetected = sum(TotalCounts > 0),
    .groups = "drop"
  ) %>%
  # Add total group counts to compute TCR fraction
  left_join(
    counts_summary %>%
      group_by(Group) %>%
      summarise(GroupTotalCounts = sum(TotalCounts), .groups = "drop"),
    by = "Group"
  ) %>%
  mutate(TCR_Fraction = TCR_TotalCounts / GroupTotalCounts)

cat("\n--- TCR expression summary per group ---\n")
print(tcr_by_group %>% arrange(desc(TCR_Fraction)))

# RESULT INTERPRETATION:
# Groups with the highest TCR_Fraction contain cells that are transcriptionally
# more T cell-like. Plate_255 (pure Tcells) and CMCD8s should show the highest
# TCR expression. PT groups in plates with T cell enrichment (MN-Tcells,
# nonMN-Tcells) should show intermediate TCR signal.

# ── 5b-ii. Per-chain breakdown ────────────────────────────────────────────────
tcr_by_chain <- tcr_summary %>%
  filter(Phenotype != "Unknown", !is.na(Chain)) %>%
  group_by(Group, Plate, Phenotype, Condition, Class2, Chain) %>%
  summarise(
    ChainCounts   = sum(TotalCounts, na.rm = TRUE),
    ChainDetected = sum(TotalCounts > 0),
    .groups = "drop"
  )

cat("\n--- TCR expression by chain per group ---\n")
print(tcr_by_chain %>% arrange(Group, Chain))

# ── 5b-iii. Plot: TCR fraction per group ─────────────────────────────────────
ggplot(tcr_by_group,
       aes(x = reorder(Group, TCR_Fraction), y = TCR_Fraction, fill = Class2)) +
  geom_col(width = 0.7) +
  geom_text(aes(label = paste0(TCR_GenesDetected, " seg")),
            hjust = -0.1, size = 2.8) +
  coord_flip() +
  scale_fill_manual(values = c(
    "MN"           = "#e74c3c",
    "nonMN"        = "#3498db",
    "MN-Tcells"    = "#e67e22",
    "nonMN-Tcells" = "#9b59b6",
    "Tcells"       = "#27ae60"
  )) +
  scale_x_discrete(expand = expansion(mult = c(0.05, 0.05))) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.2))) +
  theme_minimal() +
  labs(
    title    = "TCR gene expression fraction per group",
    subtitle = "Labels show number of TCR segments detected (>0 counts); fill = Class2",
    x        = NULL,
    y        = "TCR counts / total group counts"
  ) +
  theme(axis.text.y = element_text(size = 8),
        strip.text  = element_text(face = "bold"))

save_fig("TCR_fraction_by_group", width = 11, height = 7)

# ── 5b-iv. Plot: per-chain heatmap across groups ─────────────────────────────
ggplot(tcr_by_chain,
       aes(x = Chain, y = Group, fill = log1p(ChainCounts))) +
  geom_tile(color = "white", linewidth = 0.4) +
  geom_text(aes(label = ChainDetected), size = 2.8, color = "white") +
  scale_fill_gradient(low = "#f0f0f0", high = "#2c3e50",
                      name = "log1p\ncounts") +
  theme_minimal() +
  labs(
    title    = "TCR chain expression across groups",
    subtitle = "Fill = log1p(total counts); number = segments detected",
    x        = "TCR chain", y = "Group"
  ) +
  theme(axis.text.y = element_text(size = 8),
        panel.grid  = element_blank())

save_fig("TCR_chain_heatmap", width = 8, height = 8)

# ── 5b-v. Top expressed TCR V-segments per group ─────────────────────────────
# Which V-segments dominate in each group? Relevant for understanding
# potential clonal bias even without CDR3 sequence data.

topN_tcr <- 10

top_tcr_segments <- tcr_summary %>%
  filter(Phenotype != "Unknown", TotalCounts > 0) %>%
  group_by(Group, Class2) %>%
  arrange(desc(TotalCounts)) %>%
  slice_head(n = topN_tcr) %>%
  ungroup() %>%
  group_by(Group) %>%
  mutate(Freq_within_TCR = TotalCounts / sum(TotalCounts)) %>%
  ungroup()

ggplot(top_tcr_segments,
       aes(x = reorder(GENEID, Freq_within_TCR),
           y = Freq_within_TCR, fill = Chain)) +
  geom_col() +
  facet_wrap(~Group, scales = "free_y", ncol = 3) +
  coord_flip() +
  scale_fill_manual(values = c(
    "TRA" = "#3498db",
    "TRB" = "#e74c3c",
    "TRD" = "#27ae60",
    "TRG" = "#9b59b6"
  ), na.value = "grey70") +
  theme_minimal() +
  labs(
    title    = paste("Top", topN_tcr, "TCR segments per group"),
    subtitle = "Frequency within detected TCR genes; color = chain",
    x        = "TCR segment", y = "Relative frequency (within TCR)"
  ) +
  theme(strip.text  = element_text(face = "bold", size = 7),
        axis.text.y = element_text(size = 6))

save_fig("TCR_top_segments_by_group", width = 18, height = 14)

# ── 5b-vi. TCR fraction by Class2 ────────────────────────────────────────────
# RESULT: Expected ordering -- Tcells > nonMN-Tcells ~ MN-Tcells > MN ~ nonMN
# If this ordering holds, it validates the Class2 annotation biologically.

ggplot(tcr_by_group,
       aes(x = Class2, y = TCR_Fraction, color = Class2)) +
  geom_jitter(size = 3.5, width = 0.12, alpha = 0.85) +
  stat_summary(fun = mean, geom = "crossbar",
               width = 0.4, linewidth = 0.6, color = "grey30") +
  scale_color_manual(values = c(
    "MN"           = "#e74c3c",
    "nonMN"        = "#3498db",
    "MN-Tcells"    = "#e67e22",
    "nonMN-Tcells" = "#9b59b6",
    "Tcells"       = "#27ae60"
  )) +
  theme_minimal() +
  labs(
    title    = "TCR gene expression fraction by Class2",
    subtitle = "Each point = one condition group; crossbar = mean",
    x        = "Class2", y = "TCR fraction"
  ) +
  theme(axis.text.x   = element_text(angle = 30, hjust = 1),
        legend.position = "none")

save_fig("TCR_fraction_by_class2", width = 8, height = 6)

# Export TCR tables
write.csv(tcr_by_group,      "TCR_expression_by_group.csv",  row.names = FALSE)
write.csv(tcr_by_chain,      "TCR_chain_by_group.csv",       row.names = FALSE)
write.csv(top_tcr_segments,  "TCR_top_segments.csv",         row.names = FALSE)

# ==============================================================================
# 6. SHANNON DIVERSITY
# ==============================================================================
# METHOD: Shannon entropy H = -sum(p_i * log(p_i)) calculated using vegan::
# diversity() on the summed gene counts per group.
#
# INTERPRETATION:
#   Shannon index here measures GENE EXPRESSION diversity (not TCR clonotype
#   diversity). A lower Shannon value means a small number of genes dominate
#   the total expression -- consistent with clonal or activation-driven
#   transcriptional skewing.
#
#   Results:
#     - Tcells (7.68-7.84): lowest diversity -- dominated by mitochondrial
#       and housekeeping genes, reflecting activated/metabolic T cell state.
#     - MN-Tcells (7.82-8.27): intermediate -- mixed myeloid + T cell signal.
#     - nonMN (8.23-8.52): highest diversity -- broad transcriptional landscape,
#       consistent with more heterogeneous non-myeloid normal cells.
#     - Plate_256 PT (CMMNs 7.94, RDMNT 7.82): lower than NT counterparts
#       (CMnMN 8.29, RDnMN 8.23), suggesting clonal enrichment in tumor
#       phenotype cells on this plate.
# ==============================================================================

diversity_summary <- counts_summary %>%
  group_by(Plate, Phenotype, Condition, Class2, Group) %>%
  summarise(
    Shannon = diversity(TotalCounts, index = "shannon"),
    .groups = "drop"
  )

cat("\n--- Shannon diversity per group ---\n")
print(diversity_summary)

ggplot(diversity_summary %>% filter(Phenotype != "Unknown"),
       aes(x = Condition, y = Shannon, fill = Class2)) +
  geom_col(position = "dodge") +
  facet_wrap(~Plate, scales = "free_x") +
  scale_fill_manual(values = c(
    "MN"           = "#e74c3c",
    "nonMN"        = "#3498db",
    "MN-Tcells"    = "#e67e22",
    "nonMN-Tcells" = "#9b59b6",
    "Tcells"       = "#27ae60"
  )) +
  theme_minimal() +
  labs(title    = "Shannon Diversity by Plate, Phenotype and Condition",
       subtitle = "Lower values = fewer dominant genes (clonal/activated state)",
       y = "Shannon Index", x = "Condition") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        strip.text  = element_text(face = "bold"))

save_fig("diversity_by_condition", width = 14, height = 6)

# ==============================================================================
# 7. RELATIVE FREQUENCY + CLONE CATEGORIES
# ==============================================================================
# METHOD: For each group, each gene's relative frequency = gene counts /
# total group counts. Genes are then classified into frequency tiers:
#
#   none         (Freq = 0)       : undetected
#   rare         (Freq <= 1e-5)   : seen in very few cells (<0.001%)
#   low          (Freq <= 1e-4)   : low expression (0.001-0.01%)
#   medium       (Freq <= 0.001)  : moderate (0.01-0.1%)
#   high         (Freq <= 0.01)   : expanded (0.1-1%)
#   hyperexpanded(Freq > 0.01)    : dominant gene (>1% of all reads)
#
# RESULT: Hyperexpanded genes (>1%) are exclusively mitochondrial (MT-ND4,
# MT-ATP6, MT-ND2, etc.) in groups containing T cells. This reflects the
# high metabolic demand of activated T cells, NOT true TCR clonal expansion.
# The 'hyperexpanded' label is used by analogy with clonotype frequency
# classification, but the biological interpretation differs.
# ==============================================================================

counts_summary <- counts_summary %>%
  group_by(Group) %>%
  mutate(Freq = TotalCounts / sum(TotalCounts)) %>%
  ungroup() %>%
  mutate(
    Category = case_when(
      Freq == 0     ~ "none",
      Freq <= 1e-05 ~ "rare",
      Freq <= 1e-04 ~ "low",
      Freq <= 0.001 ~ "medium",
      Freq <= 0.01  ~ "high",
      Freq >  0.01  ~ "hyperexpanded"
    ),
    Category = factor(Category,
                      levels = c("none", "rare", "low",
                                 "medium", "high", "hyperexpanded"))
  )

cat("\n--- Category counts per Group ---\n")
cat("NOTE: hyperexpanded genes (Freq>1%) are exclusively MT- genes in T cell\n")
cat("      groups, reflecting metabolic activation, not TCR clonal expansion.\n\n")
print(table(counts_summary$Group, counts_summary$Category))

# ==============================================================================
# 8. CATEGORY DISTRIBUTION PLOTS
# ==============================================================================

cat_colors <- c(
  "none"          = "grey90",
  "rare"          = "#a8d8ea",
  "low"           = "#7fc97f",
  "medium"        = "#fdc086",
  "high"          = "#f0027f",
  "hyperexpanded" = "#bf5b17"
)

category_props <- counts_summary %>%
  filter(Phenotype != "Unknown") %>%
  group_by(Group, Plate, Phenotype, Condition, Class2, Category) %>%
  summarise(n = n(), .groups = "drop") %>%
  group_by(Group) %>%
  mutate(Proportion = n / sum(n) * 100) %>%
  ungroup()

ggplot(category_props %>% filter(Category != "none"),
       aes(x = Condition, y = Proportion, fill = Category)) +
  geom_bar(stat = "identity", position = "fill") +
  facet_grid(Phenotype ~ Plate, scales = "free_x", space = "free_x") +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_manual(values = cat_colors) +
  theme_minimal() +
  labs(title    = "Clone Category Proportions by Plate, Phenotype & Condition",
       subtitle = "Hyperexpanded = MT genes in T cell groups (metabolic activation marker)",
       y = "Proportion", x = "Condition") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        strip.text  = element_text(face = "bold"))

save_fig("category_proportions_by_condition", width = 16, height = 8)

ggplot(counts_summary %>% filter(Category != "none", Phenotype != "Unknown"),
       aes(x = Group, fill = Category)) +
  geom_bar() +
  scale_fill_manual(values = cat_colors) +
  theme_minimal() +
  labs(title = "Gene/Clone Count by Group (Plate + Phenotype + Condition)",
       y = "Number of Genes", x = "Group") +
  theme(axis.text.x = element_text(angle = 55, hjust = 1))

save_fig("category_counts_by_group", width = 16, height = 6)

# ==============================================================================
# 9. TOP N GENES PER GROUP
# ==============================================================================
# METHOD: For each group, rank genes by relative frequency and retain the top N.
# These represent the most abundantly expressed genes in each condition.
# RESULT: Top genes are dominated by mitochondrial (MT-*) and ribosomal
# genes across all groups. T cell groups additionally show MTRNR2L12.
# ==============================================================================

topN <- 20

top_clones <- counts_summary %>%
  filter(TotalCounts > 0, Phenotype != "Unknown") %>%
  group_by(Group) %>%
  arrange(desc(Freq)) %>%
  slice_head(n = topN) %>%
  ungroup() %>%
  mutate(GeneLabel = GENEID)

ggplot(top_clones,
       aes(x = reorder(GeneLabel, Freq), y = Freq, fill = Condition)) +
  geom_bar(stat = "identity") +
  facet_wrap(~Group, scales = "free_y", ncol = 3) +
  coord_flip() +
  theme_minimal() +
  labs(title    = paste("Top", topN, "genes per Group (Plate + Phenotype + Condition)"),
       subtitle = "Dominated by MT- genes in T cell groups; reflects metabolic state",
       x = "Gene", y = "Relative Frequency") +
  theme(strip.text  = element_text(face = "bold", size = 8),
        axis.text.y = element_text(size = 7))

save_fig("top_clones_by_condition", width = 18, height = 14)

# ==============================================================================
# 10-11. HYPEREXPANDED CLONES
# ==============================================================================
# RESULT: Only 4 groups have hyperexpanded genes (Freq > 1%):
#   Plate_255_Tcell_Tcell  : 5 MT genes  -- pure activated T cells
#   Plate_256_PT_CMMNs     : 5 MT genes  -- tumor phenotype, myeloid-normal
#   Plate_256_PT_RDMNT     : 8 MT genes  -- tumor phenotype, MN-Tcell mix
#   TCRseq_5p1_NT_CMCD8s   : 8 MT genes  -- CD8 T cells (NT, sorted)
#
# The pattern is clear: hyperexpanded genes appear specifically where T cells
# are present (Tcell phenotype, CMCD8s condition, or PT in MN-Tcell groups).
# All hyperexpanded genes are mitochondrial, confirming these reflect T cell
# metabolic activation rather than antigen-driven TCR clonal expansion.
# ==============================================================================

hyperexp <- counts_summary %>%
  filter(Category == "hyperexpanded", Phenotype != "Unknown") %>%
  arrange(desc(Freq))

cat("\nHyperexpanded clones (Freq > 1%):\n")
cat("All are MT- genes -- this is a signature of T cell metabolic activation.\n\n")
print(hyperexp %>% select(GENEID, Group, Plate, Phenotype, Condition, Freq, Category))

if (nrow(hyperexp) > 0) {
  ggplot(hyperexp,
         aes(x = reorder(GENEID, Freq), y = Freq, fill = Condition)) +
    geom_bar(stat = "identity", width = 0.7) +
    geom_text(aes(label = round(Freq, 4)), hjust = -0.1, size = 3) +
    facet_grid(Plate ~ Phenotype, scales = "free_y") +
    coord_flip() +
    scale_y_continuous(expand = expansion(mult = c(0, 0.2))) +
    theme_minimal() +
    labs(title    = "Hyperexpanded Genes (Freq > 1%)",
         subtitle = "All are mitochondrial genes -- marker of T cell metabolic activation",
         x = "Gene", y = "Relative Frequency") +
    theme(strip.text      = element_text(face = "bold"),
          axis.text.y     = element_text(size = 9),
          legend.position = "top")

  save_fig("hyperexpanded_by_condition", width = 12, height = 8)
}

# ==============================================================================
# 12. CLASS2 HYPEREXPANDED COMPARISON
# ==============================================================================
# METHOD: Pool counts across plates within each Class2 group, recalculate
# relative frequency, and apply the hyperexpanded threshold (Freq > 0.01).
#
# RESULT: Only the Tcells Class2 group shows hyperexpanded genes when pooled,
# confirming that mitochondrial gene dominance is T cell-specific.
# MN, nonMN, MN-Tcells, and nonMN-Tcells groups fall below the threshold
# when their T cell signal is diluted by non-T cell counts.
# ==============================================================================

class2_colors <- c(
  "MN"           = "#e74c3c",
  "nonMN"        = "#3498db",
  "MN-Tcells"    = "#e67e22",
  "nonMN-Tcells" = "#9b59b6",
  "Tcells"       = "#27ae60"
)

hyperexp_class2 <- counts_summary %>%
  filter(Phenotype != "Unknown") %>%
  group_by(GENEID, Class2) %>%
  summarise(TotalCounts = sum(TotalCounts, na.rm = TRUE), .groups = "drop") %>%
  group_by(Class2) %>%
  mutate(Freq = TotalCounts / sum(TotalCounts)) %>%
  ungroup() %>%
  filter(Freq > 0.01) %>%
  arrange(desc(Freq))

cat("\nHyperexpanded genes by Class2 (pooled across plates):\n")
print(hyperexp_class2)

if (nrow(hyperexp_class2) > 0) {
  ggplot(hyperexp_class2,
         aes(x = reorder(GENEID, Freq), y = Freq, color = Class2)) +
    geom_segment(aes(xend = GENEID, y = 0, yend = Freq), linewidth = 0.8) +
    geom_point(size = 3) +
    facet_wrap(~Class2, scales = "free_y", ncol = 2) +
    coord_flip() +
    scale_color_manual(values = class2_colors) +
    theme_minimal() +
    labs(title    = "Hyperexpanded Genes by Class2",
         subtitle = "Only Tcells Class2 shows MT gene dominance when pooled",
         x = "Gene", y = "Relative Frequency") +
    theme(strip.text = element_text(face = "bold"),
          legend.position = "none")

  save_fig("hyperexpanded_by_class2", width = 12, height = 8)
}

# ==============================================================================
# 13. PT vs NT SCATTER
# ==============================================================================
# METHOD: For medium/high/hyperexpanded genes, pivot to wide format (NT vs PT)
# and plot frequency in NT (x) against frequency in PT (y) per plate.
# Points above the diagonal are more expanded in PT (tumor phenotype).
#
# RESULT (Plate 256): Several MT genes cluster above the diagonal, indicating
# higher expression in PT cells -- consistent with increased metabolic activity
# in tumor-phenotype T cells compared to non-tumor cells.
# ==============================================================================

pt_nt_compare <- counts_summary %>%
  filter(Category %in% c("medium", "high", "hyperexpanded")) %>%
  filter(Phenotype %in% c("PT", "NT")) %>%
  select(GENEID, Plate, Condition, Phenotype, Freq, Category) %>%
  pivot_wider(names_from = Phenotype, values_from = Freq, values_fill = 0)

# shape = Condition removed (12 conditions exceeds ggplot2 shape limit of 6)
# color encodes category; Condition shown only in repel labels
ggplot(pt_nt_compare,
       aes(x = NT, y = PT, color = Category)) +
  geom_point(alpha = 0.6, size = 2) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "grey50") +
  facet_wrap(~Plate) +
  scale_color_manual(values = c(
    "medium"        = "#fdc086",
    "high"          = "#f0027f",
    "hyperexpanded" = "#bf5b17"
  )) +
  ggrepel::geom_text_repel(
    data = pt_nt_compare %>% filter(Category == "hyperexpanded"),
    aes(label = GENEID), size = 3, max.overlaps = 15
  ) +
  theme_minimal() +
  labs(title    = "Gene Frequency: PT vs NT (by Condition)",
       subtitle = "Above diagonal = higher in PT; MT genes dominate PT in Plate 256",
       x = "Frequency in NT", y = "Frequency in PT") +
  theme(strip.text = element_text(face = "bold"))

save_fig("PT_vs_NT_scatter_condition", width = 16, height = 6)

# ==============================================================================
# 14. HEATMAP -- top expanded genes across all groups
# ==============================================================================

topN_heat <- 40

heat_data_long <- counts_summary %>%
  filter(Category %in% c("high", "hyperexpanded"), Phenotype != "Unknown") %>%
  arrange(desc(Freq)) %>%
  slice_head(n = topN_heat) %>%
  select(GENEID, Group, Freq) %>%
  group_by(GENEID) %>%
  mutate(Freq_scaled = scale(Freq)[, 1]) %>%
  ungroup()

ggplot(heat_data_long, aes(x = Group, y = GENEID, fill = Freq_scaled)) +
  geom_tile(color = "white", linewidth = 0.3) +
  scale_fill_gradient2(low = "#3498db", mid = "white", high = "#e74c3c",
                       midpoint = 0, name = "Scaled\nFrequency") +
  theme_minimal() +
  labs(title    = "Top Expanded Genes Across Groups",
       subtitle = "Red = high relative expression; blue = low. Scale is per gene (row z-score).",
       x = "Group", y = "Gene") +
  theme(axis.text.x = element_text(angle = 55, hjust = 1, size = 8),
        axis.text.y = element_text(size = 8),
        panel.grid  = element_blank())

save_fig("heatmap_expanded_by_condition", width = 14, height = 10)

# ==============================================================================
# 15. CLASS2 COMPARISONS
# ==============================================================================

# ── 15a. Shannon by Class2 -- dotplot ─────────────────────────────────────────
# RESULT: Clear stratification by Class2 -- Tcells and MN-Tcells show lower
# Shannon than nonMN groups. This is consistent with:
#   1. Clonal/activated transcriptional dominance in T cell-containing groups
#   2. More diverse transcriptional landscape in non-T, non-myeloid cells
# ==============================================================================

ggplot(diversity_summary %>% filter(Phenotype != "Unknown"),
       aes(x = Class2, y = Shannon, color = Class2, shape = Plate)) +
  geom_jitter(size = 4, width = 0.15, alpha = 0.85) +
  stat_summary(fun = mean, geom = "crossbar",
               width = 0.4, linewidth = 0.6, color = "grey30") +
  scale_color_manual(values = class2_colors) +
  scale_shape_manual(values = c(
    "Plate_255" = 16, "Plate_256" = 17,
    "Plate_264" = 15, "TCRseq_5p1" = 18
  )) +
  theme_minimal() +
  labs(title    = "Shannon Diversity by Class2",
       subtitle = "Tcells lowest (MT gene dominance); nonMN highest (broad expression)",
       x = "Class2", y = "Shannon Index") +
  theme(axis.text.x = element_text(angle = 30, hjust = 1))

save_fig("shannon_by_class2_dotplot", width = 10, height = 6)

# ── 15b. Expanded proportion by Class2 ───────────────────────────────────────
expanded_props <- counts_summary %>%
  filter(Phenotype != "Unknown") %>%
  group_by(Class2, Category) %>%
  summarise(n = n(), .groups = "drop") %>%
  group_by(Class2) %>%
  mutate(Proportion = n / sum(n) * 100) %>%
  ungroup() %>%
  filter(Category %in% c("high", "hyperexpanded")) %>%
  group_by(Class2) %>%
  summarise(ExpandedPct = sum(Proportion), .groups = "drop") %>%
  mutate(Class2 = factor(Class2,
           levels = c("Tcells", "MN-Tcells", "MN", "nonMN-Tcells", "nonMN")))

ggplot(expanded_props,
       aes(x = Class2, y = ExpandedPct, fill = Class2)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = paste0(round(ExpandedPct, 2), "%")),
            vjust = -0.4, size = 3.5) +
  scale_fill_manual(values = class2_colors) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15))) +
  theme_minimal() +
  labs(title    = "Proportion of High + Hyperexpanded Genes by Class2",
       subtitle = "Tcells Class2 has highest expanded fraction (MT gene dominance)",
       x = "Class2", y = "% Expanded") +
  theme(axis.text.x = element_text(angle = 30, hjust = 1),
        legend.position = "none")

save_fig("expanded_proportion_class2", width = 8, height = 6)

# ── 15c. MT gene dominance ────────────────────────────────────────────────────
# RESULT: MT_Freq is highest in Plate_255 (pure Tcells, 0.174) and
# TCRseq_5p1_NT_CMCD8s (sorted CD8 T cells, 0.146), confirming that
# mitochondrial gene dominance tracks with T cell content and activation.
# MN and nonMN groups without T cells show MT_Freq < 0.06.
# ==============================================================================

mt_dominance <- counts_summary %>%
  filter(Phenotype != "Unknown") %>%
  filter(grepl("^MT-|^MTRNR", GENEID)) %>%
  group_by(Group, Plate, Phenotype, Condition, Class2) %>%
  summarise(MT_Freq = sum(Freq, na.rm = TRUE), .groups = "drop") %>%
  mutate(Class2 = factor(Class2,
           levels = c("Tcells", "MN-Tcells", "MN", "nonMN-Tcells", "nonMN")))

cat("\n--- MT gene dominance per group ---\n")
cat("High MT_Freq = T cell-rich or metabolically active group\n\n")
print(mt_dominance %>% arrange(desc(MT_Freq)))

ggplot(mt_dominance,
       aes(x = reorder(Group, MT_Freq), y = MT_Freq, fill = Class2)) +
  geom_col(width = 0.7) +
  geom_hline(yintercept = mean(mt_dominance$MT_Freq),
             linetype = "dashed", color = "grey50", linewidth = 0.6) +
  annotate("text", x = 1.5, y = mean(mt_dominance$MT_Freq) + 0.002,
           label = "mean", size = 3, color = "grey50") +
  coord_flip() +
  scale_fill_manual(values = class2_colors) +
  theme_minimal() +
  labs(title    = "MT gene dominance per group",
       subtitle = "MT_Freq > 0.10 indicates T cell-rich or metabolically activated group",
       x = NULL, y = "Summed MT gene frequency")

save_fig("MT_dominance_by_group", width = 10, height = 7)

mt_by_class2 <- mt_dominance %>%
  group_by(Class2) %>%
  summarise(MT_mean = mean(MT_Freq), MT_sd = sd(MT_Freq), .groups = "drop")

ggplot(mt_by_class2,
       aes(x = Class2, y = MT_mean, fill = Class2)) +
  geom_col(width = 0.6) +
  geom_errorbar(aes(ymin = MT_mean - MT_sd, ymax = MT_mean + MT_sd),
                width = 0.2, linewidth = 0.6) +
  scale_fill_manual(values = class2_colors) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15))) +
  theme_minimal() +
  labs(title    = "MT gene dominance by Class2",
       subtitle = "Mean +/- SD; Tcells >> MN-Tcells > nonMN-Tcells > MN ~ nonMN",
       x = "Class2", y = "Mean summed MT frequency") +
  theme(axis.text.x = element_text(angle = 30, hjust = 1),
        legend.position = "none")

save_fig("MT_dominance_class2", width = 8, height = 6)

# ── 15d. Statistical tests: Shannon by Class2 ─────────────────────────────────
# CAVEAT: Only 14 data points (one per condition group) -- statistical power
# is very limited. Results should be interpreted as descriptive trends.
# For robust inference, use per-sample Shannon (see commented code below).
# ==============================================================================

cat("\n--- Statistical tests: Shannon diversity by Class2 ---\n")
cat("CAVEAT: n=14 condition groups; low statistical power.\n\n")

shannon_tests     <- diversity_summary %>% filter(Phenotype != "Unknown")
mn_shannon        <- shannon_tests %>% filter(Class2 == "MN")    %>% pull(Shannon)
nonmn_shannon     <- shannon_tests %>% filter(Class2 == "nonMN") %>% pull(Shannon)
tcell_shannon     <- shannon_tests %>% filter(Class2 == "Tcells") %>% pull(Shannon)
shannon_for_test  <- shannon_tests %>%
  filter(Class2 %in% c("MN","nonMN","MN-Tcells","nonMN-Tcells","Tcells"))

if (length(mn_shannon) >= 2 & length(nonmn_shannon) >= 2) {
  wt <- wilcox.test(mn_shannon, nonmn_shannon, exact = FALSE)
  cat("Wilcoxon MN vs nonMN:    W =", wt$statistic, " p =", round(wt$p.value, 4), "\n")
}
if (length(tcell_shannon) >= 2 & length(nonmn_shannon) >= 2) {
  wt2 <- wilcox.test(tcell_shannon, nonmn_shannon, exact = FALSE)
  cat("Wilcoxon Tcells vs nonMN: W =", wt2$statistic, " p =", round(wt2$p.value, 4), "\n")
}
if (nrow(shannon_for_test) >= 4) {
  cat("\nKruskal-Wallis across all Class2:\n")
  print(kruskal.test(Shannon ~ Class2, data = shannon_for_test))
  cat("\nPairwise Wilcoxon (Bonferroni):\n")
  print(pairwise.wilcox.test(shannon_for_test$Shannon,
                              shannon_for_test$Class2,
                              p.adjust.method = "bonferroni", exact = FALSE))
}

# For per-sample Shannon (more powerful):
# per_sample_shannon <- counts_long %>%
#   filter(Phenotype != "Unknown") %>%
#   group_by(Sample, Plate, Phenotype, Condition, Class2) %>%
#   summarise(Shannon = vegan::diversity(Counts, index = "shannon"), .groups = "drop")
# kruskal.test(Shannon ~ Class2, data = per_sample_shannon)

# ── 15e. Shannon with significance brackets (requires ggpubr) ─────────────────
if (requireNamespace("ggpubr", quietly = TRUE)) {
  library(ggpubr)
  ggplot(shannon_for_test, aes(x = Class2, y = Shannon, color = Class2)) +
    geom_jitter(size = 4, width = 0.15, alpha = 0.85) +
    stat_summary(fun = mean, geom = "crossbar",
                 width = 0.4, linewidth = 0.6, color = "grey30") +
    ggpubr::stat_compare_means(
      comparisons = list(c("MN","nonMN"), c("Tcells","nonMN"),
                         c("MN-Tcells","nonMN-Tcells")),
      method = "wilcox.test", label = "p.signif", tip.length = 0.01
    ) +
    scale_color_manual(values = class2_colors) +
    theme_minimal() +
    labs(title    = "Shannon Diversity by Class2 with significance",
         subtitle = "Wilcoxon test; ns / * / ** / ***",
         x = "Class2", y = "Shannon Index") +
    theme(axis.text.x = element_text(angle = 30, hjust = 1),
          legend.position = "none")
  save_fig("shannon_class2_significance", width = 9, height = 7)
} else {
  cat("ggpubr not installed -- install with: install.packages('ggpubr')\n")
}

# ==============================================================================
# 16. EXPORT ALL TABLES
# ==============================================================================

write.csv(diversity_summary,  "diversity_by_condition.csv",    row.names = FALSE)
write.csv(clone_counts,       "clone_counts_by_condition.csv", row.names = FALSE)
write.csv(top_clones,         "top_clones_by_condition.csv",   row.names = FALSE)
write.csv(hyperexp,           "hyperexpanded_by_condition.csv", row.names = FALSE)
write.csv(mt_dominance,       "MT_dominance_by_group.csv",     row.names = FALSE)
write.csv(mt_by_class2,       "MT_dominance_by_class2.csv",    row.names = FALSE)
write.csv(expanded_props,     "expanded_proportion_class2.csv", row.names = FALSE)
write.csv(shannon_for_test,   "shannon_by_class2.csv",         row.names = FALSE)
write.csv(tcr_by_group,       "TCR_expression_by_group.csv",   row.names = FALSE)
write.csv(tcr_by_chain,       "TCR_chain_by_group.csv",        row.names = FALSE)
write.csv(top_tcr_segments,   "TCR_top_segments.csv",          row.names = FALSE)

cat("\n All done!\n")
cat("New TCR-specific outputs:\n")
cat("  TCR_fraction_by_group.svg\n")
cat("  TCR_chain_heatmap.svg\n")
cat("  TCR_top_segments_by_group.svg\n")
cat("  TCR_fraction_by_class2.svg\n")
cat("  TCR_expression_by_group.csv\n")
cat("  TCR_chain_by_group.csv\n")
cat("  TCR_top_segments.csv\n")

# ==============================================================================
# 17. REVISED BIOLOGICAL FRAMEWORK -- CORRECTIONS FROM EMAIL
# ==============================================================================
#
# IMPORTANT REINTERPRETATION:
#   PT = "PhotoTagged"   = T cells that physically interacted with a partner cell
#   NT = "Not Tagged"    = T cells that did NOT interact
#   These labels are NOT related to tumor/non-tumor phenotype.
#
# The key biological comparison is:
#   MNT  = T cells that interacted with MicroNucleated (MN) cells
#   nMNT = T cells that interacted with Non-MicroNucleated (nMN) cells
#
# Conditions mapped to new biology:
#   MNT  (T cells -> MN cells)   : RDMNT, PGMNTs, RDMNTs
#   nMNT (T cells -> nMN cells)  : PGnMNT, RDnMNT
#   MN   (MN cells, no T)        : CMMNs, PGMNs, RDMNs
#   nMN  (nMN cells, no T)       : CMnMN, RDnMN, PGnMN
#   Tcells alone (baseline)      : Tcell (Plate_255), CMCD8s
#
# Interaction type:
#   PG = Programmed interaction  : PGMNTs, PGnMNT, PGnMN, PGMNs
#   RD = Random interaction      : RDMNT, RDMNTs, RDnMNT, RDnMN, RDMNs
#   CM = Co-culture mixed        : CMMNs, CMnMN, CMCD8s
#
# New Class3 grouping for these analyses:
#   MNT_PG   = PGMNTs  (programmed, T talking to MN)
#   MNT_RD   = RDMNT + RDMNTs (random, T talking to MN)
#   nMNT_PG  = PGnMNT + PGnMN (programmed, T talking to nMN)
#   nMNT_RD  = RDnMNT + RDnMN (random, T talking to nMN)
#   Tcell    = Plate_255 + CMCD8s (T cells alone)
# ==============================================================================

# Add Class3 (MNT vs nMNT + interaction type) to existing summary tables

counts_summary <- counts_summary %>%
  mutate(
    # Primary: MNT vs nMNT vs Tcell_alone
    MNT_class = case_when(
      Condition %in% c("RDMNT", "PGMNTs", "RDMNTs")           ~ "MNT",
      Condition %in% c("PGnMNT", "RDnMNT")                    ~ "nMNT",
      Condition %in% c("CMMNs", "PGMNs", "RDMNs")             ~ "MN",
      Condition %in% c("CMnMN", "RDnMN", "PGnMN")             ~ "nMN",
      Condition %in% c("Tcell", "CMCD8s")                      ~ "Tcell",
      TRUE                                                       ~ "other"
    ),
    # Interaction type
    Interaction = case_when(
      grepl("^PG", Condition) ~ "PG",
      grepl("^RD", Condition) ~ "RD",
      grepl("^CM", Condition) ~ "CM",
      Condition == "Tcell"    ~ "none",
      TRUE                    ~ "other"
    ),
    # Combined Class3
    Class3 = case_when(
      MNT_class == "MNT"  & Interaction == "PG" ~ "MNT_PG",
      MNT_class == "MNT"  & Interaction == "RD" ~ "MNT_RD",
      MNT_class == "nMNT" & Interaction == "PG" ~ "nMNT_PG",
      MNT_class == "nMNT" & Interaction == "RD" ~ "nMNT_RD",
      MNT_class == "MN"   & Interaction == "PG" ~ "MN_PG",
      MNT_class == "MN"   & Interaction == "RD" ~ "MN_RD",
      MNT_class == "MN"   & Interaction == "CM" ~ "MN_CM",
      MNT_class == "nMN"  & Interaction == "PG" ~ "nMN_PG",
      MNT_class == "nMN"  & Interaction == "RD" ~ "nMN_RD",
      MNT_class == "nMN"  & Interaction == "CM" ~ "nMN_CM",
      MNT_class == "Tcell"                       ~ "Tcell",
      TRUE                                        ~ "other"
    )
  )

# Apply same annotation to TCR summary
tcr_summary <- tcr_summary %>%
  mutate(
    MNT_class = case_when(
      Condition %in% c("RDMNT", "PGMNTs", "RDMNTs")           ~ "MNT",
      Condition %in% c("PGnMNT", "RDnMNT")                    ~ "nMNT",
      Condition %in% c("CMMNs", "PGMNs", "RDMNs")             ~ "MN",
      Condition %in% c("CMnMN", "RDnMN", "PGnMN")             ~ "nMN",
      Condition %in% c("Tcell", "CMCD8s")                      ~ "Tcell",
      TRUE                                                       ~ "other"
    ),
    Interaction = case_when(
      grepl("^PG", Condition) ~ "PG",
      grepl("^RD", Condition) ~ "RD",
      grepl("^CM", Condition) ~ "CM",
      Condition == "Tcell"    ~ "none",
      TRUE                    ~ "other"
    ),
    Class3 = case_when(
      MNT_class == "MNT"  & Interaction == "PG" ~ "MNT_PG",
      MNT_class == "MNT"  & Interaction == "RD" ~ "MNT_RD",
      MNT_class == "nMNT" & Interaction == "PG" ~ "nMNT_PG",
      MNT_class == "nMNT" & Interaction == "RD" ~ "nMNT_RD",
      MNT_class == "MN"   & Interaction == "PG" ~ "MN_PG",
      MNT_class == "MN"   & Interaction == "RD" ~ "MN_RD",
      MNT_class == "MN"   & Interaction == "CM" ~ "MN_CM",
      MNT_class == "nMN"  & Interaction == "PG" ~ "nMN_PG",
      MNT_class == "nMN"  & Interaction == "RD" ~ "nMN_RD",
      MNT_class == "nMN"  & Interaction == "CM" ~ "nMN_CM",
      MNT_class == "Tcell"                       ~ "Tcell",
      TRUE                                        ~ "other"
    )
  )

diversity_summary <- diversity_summary %>%
  mutate(
    MNT_class = case_when(
      Condition %in% c("RDMNT", "PGMNTs", "RDMNTs")           ~ "MNT",
      Condition %in% c("PGnMNT", "RDnMNT")                    ~ "nMNT",
      Condition %in% c("CMMNs", "PGMNs", "RDMNs")             ~ "MN",
      Condition %in% c("CMnMN", "RDnMN", "PGnMN")             ~ "nMN",
      Condition %in% c("Tcell", "CMCD8s")                      ~ "Tcell",
      TRUE                                                       ~ "other"
    ),
    Interaction = case_when(
      grepl("^PG", Condition) ~ "PG",
      grepl("^RD", Condition) ~ "RD",
      grepl("^CM", Condition) ~ "CM",
      Condition == "Tcell"    ~ "none",
      TRUE                    ~ "other"
    ),
    Class3 = case_when(
      MNT_class == "MNT"  & Interaction == "PG" ~ "MNT_PG",
      MNT_class == "MNT"  & Interaction == "RD" ~ "MNT_RD",
      MNT_class == "nMNT" & Interaction == "PG" ~ "nMNT_PG",
      MNT_class == "nMNT" & Interaction == "RD" ~ "nMNT_RD",
      MNT_class == "MN"   & Interaction == "PG" ~ "MN_PG",
      MNT_class == "MN"   & Interaction == "RD" ~ "MN_RD",
      MNT_class == "MN"   & Interaction == "CM" ~ "MN_CM",
      MNT_class == "nMN"  & Interaction == "PG" ~ "nMN_PG",
      MNT_class == "nMN"  & Interaction == "RD" ~ "nMN_RD",
      MNT_class == "nMN"  & Interaction == "CM" ~ "nMN_CM",
      MNT_class == "Tcell"                       ~ "Tcell",
      TRUE                                        ~ "other"
    )
  )

cat("\n--- MNT_class × Condition mapping ---\n")
counts_summary %>%
  dplyr::select(Condition, MNT_class, Interaction, Class3) %>%
  distinct() %>%
  arrange(MNT_class, Interaction) %>%
  print(n = 30)

# colour palettes
mnt_colors <- c(
  "MNT"   = "#e74c3c",   # T cells -> MN
  "nMNT"  = "#3498db",   # T cells -> nMN
  "MN"    = "#e67e22",   # MN cells (no T)
  "nMN"   = "#9b59b6",   # nMN cells (no T)
  "Tcell" = "#27ae60"    # T cells alone
)

class3_colors <- c(
  "MNT_PG"     = "#c0392b",
  "MNT_RD"     = "#e74c3c",
  "MNT_CM"     = "#f1948a",
  "nMNT_PG"    = "#1a5276",
  "nMNT_RD"    = "#3498db",
  "nMNT_CM"    = "#85c1e9",
  "Tcell_alone" = "#27ae60"
)

# ==============================================================================
# 17a. TCR RELATIVE ENRICHMENT -- Q1 from email
# ==============================================================================
# Requested: TCR enrichment in T cell conditions only
#   i)  MNT vs nMNT (pooled, regardless of PG/RD)
#   ii) PGMNTs vs PGnMNT  and  RDMNT/RDMNTs vs RDnMNT
#
# METHOD: Recalculate TCR fraction restricted to T cell-containing conditions
# (MNT + nMNT + Tcell_alone). Normalise within this subset so the enrichment
# is relative to the T-cell-only baseline.
# ==============================================================================

# Rebuild TCR by group with new MNT annotation
tcr_by_group_v2 <- tcr_summary %>%
  filter(MNT_class != "other") %>%
  group_by(Group, Plate, Phenotype, Condition, Class2, MNT_class,
           Interaction, Class3) %>%
  summarise(
    TCR_TotalCounts   = sum(TotalCounts, na.rm = TRUE),
    TCR_GenesDetected = sum(TotalCounts > 0),
    .groups = "drop"
  ) %>%
  left_join(
    counts_summary %>%
      group_by(Group) %>%
      summarise(GroupTotalCounts = sum(TotalCounts), .groups = "drop"),
    by = "Group"
  ) %>%
  mutate(TCR_Fraction = TCR_TotalCounts / GroupTotalCounts)

cat("\n--- TCR fraction by MNT_class ---\n")
print(tcr_by_group_v2 %>%
        dplyr::select(Group, MNT_class, Interaction, Class3,
                      TCR_Fraction, TCR_GenesDetected) %>%
        arrange(MNT_class, Interaction))

# ── Plot i: MNT vs nMNT (pooled) ─────────────────────────────────────────────
# Pool across interaction types within MNT / nMNT / Tcell_alone

tcr_pooled_mnt <- tcr_by_group_v2 %>%
  filter(MNT_class %in% c("MNT", "nMNT", "MN", "nMN", "Tcell"))

ggplot(tcr_pooled_mnt,
       aes(x = MNT_class, y = TCR_Fraction, color = MNT_class)) +
  geom_jitter(aes(shape = Interaction), size = 4, width = 0.15, alpha = 0.9) +
  stat_summary(fun = mean, geom = "crossbar",
               width = 0.4, linewidth = 0.7, color = "grey20") +
  scale_color_manual(values = mnt_colors) +
  scale_shape_manual(values = c("PG" = 17, "RD" = 16, "CM" = 15, "none" = 18)) +
  scale_x_discrete(limits = c("Tcell", "nMN", "MN", "nMNT", "MNT")) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "TCR gene expression enrichment: MNT vs nMNT vs Tcell alone",
    subtitle = "Each point = one condition group; shape = interaction type; crossbar = mean",
    x        = NULL,
    y        = "TCR fraction (TCR counts / total counts)",
    color    = "Group",
    shape    = "Interaction"
  ) +
  theme(legend.position = "right")

save_fig("TCR_enrichment_MNT_vs_nMNT", width = 9, height = 6)

# ── Plot i (bar version -- cleaner for presentation) ───────────────────────────
tcr_mean_mnt <- tcr_pooled_mnt %>%
  group_by(MNT_class) %>%
  summarise(
    mean_TCR  = mean(TCR_Fraction),
    sd_TCR    = sd(TCR_Fraction),
    n         = n(),
    .groups   = "drop"
  ) %>%
  mutate(MNT_class = factor(MNT_class,
                             levels = c("Tcell", "nMN", "MN", "nMNT", "MNT")))

ggplot(tcr_mean_mnt,
       aes(x = MNT_class, y = mean_TCR, fill = MNT_class)) +
  geom_col(width = 0.55) +
  geom_errorbar(aes(ymin = mean_TCR - sd_TCR,
                    ymax = mean_TCR + sd_TCR),
                width = 0.2, linewidth = 0.7) +
  geom_jitter(data = tcr_pooled_mnt,
              aes(x = MNT_class, y = TCR_Fraction),
              inherit.aes = FALSE,
              size = 2.5, width = 0.1, alpha = 0.7, color = "grey30") +
  scale_fill_manual(values = mnt_colors) +
  scale_x_discrete(limits = c("Tcell", "nMN", "MN", "nMNT", "MNT")) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15))) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "TCR enrichment: MNT vs nMNT (pooled)",
    subtitle = "Mean +/- SD; dots = individual condition groups",
    x        = NULL,
    y        = "TCR fraction",
    fill     = NULL
  ) +
  theme(legend.position = "none")

save_fig("TCR_enrichment_MNT_vs_nMNT_bar", width = 7, height = 6)

# ── Plot ii: by interaction type -- PGMNTs vs PGnMNT, RDMNT/RDMNTs vs RDnMNT ─
tcr_by_interaction <- tcr_by_group_v2 %>%
  filter(Interaction %in% c("PG", "RD")) %>%
  mutate(
    Comparison = paste0(Interaction, "_", MNT_class),
    Comparison = factor(Comparison,
                        levels = c("PG_nMNT", "PG_MNT",
                                   "RD_nMNT", "RD_MNT"))
  )

ggplot(tcr_by_interaction,
       aes(x = Comparison, y = TCR_Fraction, fill = MNT_class)) +
  geom_col(aes(group = Group), position = position_dodge(0.7),
           width = 0.6, alpha = 0.85) +
  geom_text(aes(label = Condition, group = Group),
            position = position_dodge(0.7),
            vjust = -0.4, size = 2.8) +
  scale_fill_manual(values = mnt_colors) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.2))) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "TCR enrichment by interaction type",
    subtitle = "PGMNTs vs PGnMNT  |  RDMNT+RDMNTs vs RDnMNT",
    x        = "Interaction × MNT class",
    y        = "TCR fraction",
    fill     = NULL
  ) +
  theme(axis.text.x = element_text(angle = 20, hjust = 1))

save_fig("TCR_enrichment_by_interaction_type", width = 9, height = 6)

# ── Plot ii (lollipop -- cleaner) ──────────────────────────────────────────────
ggplot(tcr_by_interaction,
       aes(x = reorder(Condition, TCR_Fraction),
           y = TCR_Fraction, color = MNT_class)) +
  geom_segment(aes(xend = Condition, y = 0, yend = TCR_Fraction),
               linewidth = 1) +
  geom_point(aes(shape = Interaction), size = 4) +
  facet_wrap(~Interaction, scales = "free_x") +
  coord_flip() +
  scale_color_manual(values = mnt_colors) +
  scale_shape_manual(values = c("PG" = 17, "RD" = 16)) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "TCR enrichment: PG and RD interaction types",
    subtitle = "MNT (red) vs nMNT (blue) within each interaction type",
    x        = NULL,
    y        = "TCR fraction",
    color    = "MNT class",
    shape    = "Interaction type"
  )

save_fig("TCR_enrichment_lollipop_PG_RD", width = 10, height = 5)

# ==============================================================================
# 17b. SHANNON DIVERSITY -- MNT vs nMNT -- Q2 from email
# ==============================================================================
# Requested:
#   i)  MNT vs nMNT overall (regardless of interaction type)
#   ii) PGMNT vs PGnMNT  and  RDMNT vs RDnMNT
#
# Biological expectation from email:
#   nMNT > MNT in diversity (MN cells are transcriptionally silent, so T cells
#   interacting with MN cells may be more transcriptionally skewed/constrained)
# ==============================================================================

shannon_mnt <- diversity_summary %>%
  filter(MNT_class %in% c("MNT", "nMNT", "MN", "nMN", "Tcell"))

cat("\n--- Shannon by MNT_class ---\n")
print(shannon_mnt %>%
        dplyr::select(Condition, MNT_class, Interaction, Class3, Shannon) %>%
        arrange(MNT_class, Shannon))

# ── Plot i: MNT vs nMNT pooled ────────────────────────────────────────────────
ggplot(shannon_mnt,
       aes(x = MNT_class, y = Shannon, color = MNT_class)) +
  geom_jitter(aes(shape = Interaction), size = 4.5, width = 0.15, alpha = 0.9) +
  stat_summary(fun = mean, geom = "crossbar",
               width = 0.4, linewidth = 0.7, color = "grey20") +
  scale_color_manual(values = mnt_colors) +
  scale_shape_manual(values = c("PG" = 17, "RD" = 16, "CM" = 15, "none" = 18)) +
  scale_x_discrete(limits = c("Tcell", "nMN", "MN", "nMNT", "MNT")) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "Shannon diversity: MNT vs nMNT vs Tcell alone",
    subtitle = "Expected: nMNT > MNT (MN cells transcriptionally silent in monoculture)",
    x        = NULL,
    y        = "Shannon diversity index",
    color    = "Group",
    shape    = "Interaction type"
  )

save_fig("Shannon_MNT_vs_nMNT", width = 9, height = 6)

# ── Plot i + significance brackets ────────────────────────────────────────────
if (requireNamespace("ggpubr", quietly = TRUE)) {
  library(ggpubr)

  p_shannon_mnt <- ggplot(shannon_mnt,
         aes(x = MNT_class, y = Shannon, color = MNT_class)) +
    geom_jitter(aes(shape = Interaction), size = 4.5, width = 0.15, alpha = 0.9) +
    stat_summary(fun = mean, geom = "crossbar",
                 width = 0.4, linewidth = 0.7, color = "grey20") +
    ggpubr::stat_compare_means(
      comparisons = list(c("MNT", "nMNT"),
                         c("MN",  "nMN"),
                         c("Tcell", "MNT"),
                         c("Tcell", "nMNT")),
      method  = "wilcox.test",
      label   = "p.format",
      tip.length = 0.01
    ) +
    scale_color_manual(values = mnt_colors) +
    scale_shape_manual(values = c("PG"=17,"RD"=16,"CM"=15,"none"=18)) +
    scale_x_discrete(limits = c("Tcell", "nMN", "MN", "nMNT", "MNT")) +
    theme_minimal(base_size = 13) +
    labs(
      title    = "Shannon diversity: MNT vs nMNT (with p-values)",
      subtitle = "Wilcoxon test; exact p shown",
      x        = NULL,
      y        = "Shannon diversity index",
      color    = "Group",
      shape    = "Interaction type"
    )

  save_fig("Shannon_MNT_vs_nMNT_pvalues", width = 9, height = 7)
}

# ── Plot ii: by interaction type -- PG and RD separately ──────────────────────
shannon_pg_rd <- diversity_summary %>%
  filter(Interaction %in% c("PG", "RD")) %>%
  mutate(
    Pair = case_when(
      Interaction == "PG" & MNT_class == "MNT"  ~ "PG_MNT",
      Interaction == "PG" & MNT_class == "nMNT" ~ "PG_nMNT",
      Interaction == "RD" & MNT_class == "MNT"  ~ "RD_MNT",
      Interaction == "RD" & MNT_class == "nMNT" ~ "RD_nMNT"
    ),
    Pair = factor(Pair, levels = c("PG_nMNT","PG_MNT","RD_nMNT","RD_MNT"))
  )

cat("\n--- Shannon PG and RD by MNT_class ---\n")
print(shannon_pg_rd %>%
        dplyr::select(Condition, Interaction, MNT_class, Pair, Shannon))

# Paired barplot: PG and RD side by side, MNT vs nMNT within each
# filter out rows where Pair is NA (PGMNs, RDMNs = non-T MN conditions)
ggplot(shannon_pg_rd %>% filter(!is.na(Pair)),
       aes(x = Interaction, y = Shannon,
           fill = MNT_class, group = MNT_class)) +
  geom_col(position = position_dodge(0.6), width = 0.5) +
  geom_point(position = position_dodge(0.6), size = 3,
             color = "grey20", alpha = 0.8) +
  geom_text(aes(label = Condition),
            position = position_dodge(0.6),
            vjust = -0.5, size = 2.8, color = "grey30") +
  scale_fill_manual(values = mnt_colors) +
  scale_y_continuous(limits = c(7.5, 8.8),
                     expand = expansion(mult = c(0, 0.05))) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "Shannon diversity by interaction type: MNT vs nMNT",
    subtitle = "PGMNTs vs PGnMNT  |  RDMNT+RDMNTs vs RDnMNT",
    x        = "Interaction type",
    y        = "Shannon diversity index",
    fill     = NULL
  ) +
  theme(legend.position = "top")

save_fig("Shannon_PG_RD_MNT_vs_nMNT", width = 8, height = 6)

# Individual condition labels -- clearest view for the email question
ggplot(shannon_pg_rd %>% filter(!is.na(Pair)),
       aes(x = reorder(Condition, Shannon),
           y = Shannon, fill = MNT_class)) +
  geom_col(width = 0.65) +
  geom_text(aes(label = round(Shannon, 2)),
            hjust = -0.15, size = 3.5) +
  facet_wrap(~Interaction, scales = "free_y", ncol = 1) +
  coord_flip() +
  scale_fill_manual(values = mnt_colors) +
  scale_y_continuous(limits = c(7.5, 9),
                     expand = expansion(mult = c(0, 0.1))) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "Shannon diversity per condition (PG and RD interactions)",
    subtitle = "MNT (red) vs nMNT (blue); higher = more diverse",
    x        = NULL,
    y        = "Shannon diversity index",
    fill     = NULL
  ) +
  theme(legend.position = "top",
        strip.text = element_text(face = "bold"))

save_fig("Shannon_per_condition_PG_RD", width = 8, height = 7)

# ==============================================================================
# 17c. EXPORT UPDATED TABLES
# ==============================================================================

write.csv(
  counts_summary %>%
    dplyr::select(GENEID, Group, Condition, MNT_class, Interaction,
                  Class3, TotalCounts, Freq, Category) %>%
    distinct(),
  "counts_summary_with_MNT_class.csv",
  row.names = FALSE
)

write.csv(
  diversity_summary %>%
    dplyr::select(Plate, Phenotype, Condition, Class2, MNT_class,
                  Interaction, Class3, Group, Shannon),
  "shannon_with_MNT_class.csv",
  row.names = FALSE
)

write.csv(
  tcr_by_group_v2,
  "TCR_enrichment_MNT_class.csv",
  row.names = FALSE
)

cat("\n=== Section 17 complete ===\n")
cat("New figures:\n")
cat("  TCR_enrichment_MNT_vs_nMNT.svg/pdf/tiff\n")
cat("  TCR_enrichment_MNT_vs_nMNT_bar.svg/pdf/tiff\n")
cat("  TCR_enrichment_by_interaction_type.svg/pdf/tiff\n")
cat("  TCR_enrichment_lollipop_PG_RD.svg/pdf/tiff\n")
cat("  Shannon_MNT_vs_nMNT.svg/pdf/tiff\n")
cat("  Shannon_MNT_vs_nMNT_pvalues.svg/pdf/tiff  (requires ggpubr)\n")
cat("  Shannon_PG_RD_MNT_vs_nMNT.svg/pdf/tiff\n")
cat("  Shannon_per_condition_PG_RD.svg/pdf/tiff\n")
cat("New tables:\n")
cat("  counts_summary_with_MNT_class.csv\n")
cat("  shannon_with_MNT_class.csv\n")
cat("  TCR_enrichment_MNT_class.csv\n")

# ==============================================================================
# 18. LIMMA DIFFERENTIAL EXPRESSION ANALYSIS
# ==============================================================================
#
# METHOD:
#   Uses limma (linear models for microarray/RNA-seq data) on normalized
#   log-counts from the afterQC Seurat object. Normalization is done with
#   NormalizeData() (log1p of library-size-normalized counts).
#
# COMPARISONS PERFORMED:
#   A. MNT vs nMNT          — primary comparison (all PG + RD pooled)
#   B. MNT_PG vs nMNT_PG   — programmed interactions only
#   C. MNT_RD vs nMNT_RD   — random interactions only
#   D. PG vs RD (MNT only) — interaction type effect within MNT
#   E. PG vs RD (nMNT only)— interaction type effect within nMNT
#
# CUTOFFS:
#   P.Value  < 0.1   (unadjusted; small n warrants lenient threshold)
#   logFC    > 0.2   (up) or < -0.2 (down)
#   Adjusted p-value (BH) also reported in output tables
#
# OUTPUT PER COMPARISON:
#   - Full DEG table (.csv)
#   - UP and DOWN gene lists (.txt)
#   - Volcano plot (EnhancedVolcano)
#   - EnrichR pathway plots (WikiPathway, Hallmark, Reactome)
# ==============================================================================

library(limma)
library(EnhancedVolcano)
library(enrichR)

# ── 18-0. Normalize the afterQC Seurat objects ────────────────────────────────
# Merge both Seurat objects for joint normalization
cat("\nMerging and normalizing afterQC Seurat objects for Limma...\n")

afterQC_merged <- merge(afterQC_main, afterQC_255,
                        add.cell.ids = c("main", "p255"),
                        merge.data   = FALSE)

afterQC_merged <- NormalizeData(afterQC_merged,
                                normalization.method = "LogNormalize",
                                scale.factor = 10000,
                                verbose = FALSE)

# Re-annotate MNT_class and Interaction on merged object
all_conditions  <- c("PGMNTs","RDMNTs","PGnMNT","RDnMNT","CMCD8s",
                     "CMMNs","CMnMN","RDnMN","RDMNT","PGMNs","PGnMN","RDMNs")
condition_regex <- paste(all_conditions, collapse = "|")

afterQC_merged@meta.data <- afterQC_merged@meta.data %>%
  mutate(
    Condition = dplyr::case_when(
      is.na(Condition) | Condition == "" ~ {
        x <- stringr::str_extract(rownames(.), condition_regex)
        dplyr::if_else(is.na(x), "Tcell", x)
      },
      TRUE ~ Condition
    ),
    MNT_class = dplyr::case_when(
      Condition %in% c("RDMNT", "PGMNTs", "RDMNTs")      ~ "MNT",
      Condition %in% c("PGnMNT", "RDnMNT")               ~ "nMNT",
      Condition %in% c("CMMNs", "PGMNs", "RDMNs")        ~ "MN",
      Condition %in% c("CMnMN", "RDnMN", "PGnMN")        ~ "nMN",
      Condition %in% c("Tcell", "CMCD8s")                 ~ "Tcell",
      TRUE                                                  ~ "other"
    ),
    Interaction = dplyr::case_when(
      grepl("^PG", Condition) ~ "PG",
      grepl("^RD", Condition) ~ "RD",
      grepl("^CM", Condition) ~ "CM",
      Condition == "Tcell"    ~ "none",
      TRUE                    ~ "other"
    ),
    Class3 = dplyr::case_when(
      MNT_class == "MNT"  & Interaction == "PG" ~ "MNT_PG",
      MNT_class == "MNT"  & Interaction == "RD" ~ "MNT_RD",
      MNT_class == "nMNT" & Interaction == "PG" ~ "nMNT_PG",
      MNT_class == "nMNT" & Interaction == "RD" ~ "nMNT_RD",
      MNT_class == "nMNT" & Interaction == "CM" ~ "nMNT_CM",
      MNT_class == "Tcell"                      ~ "Tcell",
      TRUE                                       ~ "other"
    )
  )

cat("Cell counts per Class3 in merged object:\n")
print(table(afterQC_merged@meta.data$Class3))

# ── 18-1. Cutoffs and EnrichR databases ──────────────────────────────────────
CUTOFF_PVAL <- 0.1
CUTOFF_FC   <- 0.2
DBS <- c("WikiPathway_2021_Human",
         "MSigDB_Hallmark_2020",
         "WikiPathway_2023_Human",
         "Reactome_2022")

# ── 18-2. Helper functions ────────────────────────────────────────────────────

run_limma <- function(seurat_obj, group_col, group_a, group_b, label) {
  # Subset to the two groups being compared
  cells_use <- colnames(seurat_obj)[
    seurat_obj@meta.data[[group_col]] %in% c(group_a, group_b)
  ]

  if (length(cells_use) < 4) {
    cat("  Skipping", label, "- too few cells:", length(cells_use), "\n")
    return(NULL)
  }

  obj_sub  <- subset(seurat_obj, cells = cells_use)
  expr_mat <- as.matrix(GetAssayData(obj_sub, layer = "data"))

  # Remove all-zero genes
  keep <- rowSums(expr_mat) > 0
  cat(" ", label, "- cells:", ncol(expr_mat),
      "| genes after 0-filter:", sum(keep), "\n")
  expr_mat <- expr_mat[keep, ]

  # Model matrix: group_b is the reference (intercept)
  group_factor <- factor(
    obj_sub@meta.data[[group_col]],
    levels = c(group_b, group_a)  # group_b = reference
  )
  model_mat  <- model.matrix(~ group_factor)
  colnames(model_mat) <- c("Intercept", paste0(group_a, "_vs_", group_b))

  fit  <- lmFit(expr_mat, model_mat)
  fit  <- eBayes(fit)

  topTable(fit, coef = 2, p.value = 1, number = Inf, adjust.method = "BH")
}

save_deg_tables <- function(deg_table, label, cutoff_p = CUTOFF_PVAL,
                            cutoff_fc = CUTOFF_FC) {
  if (is.null(deg_table)) return(invisible(NULL))

  # Add Gene column explicitly (gene names are rownames in limma output)
  deg_table <- deg_table %>%
    tibble::rownames_to_column("Gene") %>%
    dplyr::mutate(
      Direction = dplyr::case_when(
        P.Value < cutoff_p & logFC >= cutoff_fc  ~ "UP",
        P.Value < cutoff_p & logFC <= -cutoff_fc ~ "DOWN",
        TRUE                                      ~ "NS"
      ),
      Significant = P.Value < cutoff_p & abs(logFC) >= cutoff_fc
    ) %>%
    dplyr::arrange(P.Value)

  # 1. Full table — ALL genes with all values
  write.csv(deg_table,
            paste0("Limma_", label, "_all_genes.csv"),
            row.names = FALSE)
  cat("  Saved: Limma_", label, "_all_genes.csv (",
      nrow(deg_table), "genes)\n", sep = "")

  # 2. Significant only table (UP + DOWN)
  deg_sig <- deg_table %>% dplyr::filter(Significant)
  write.csv(deg_sig,
            paste0("Limma_", label, "_significant.csv"),
            row.names = FALSE)
  cat("  Saved: Limma_", label, "_significant.csv (",
      nrow(deg_sig), "DEGs)\n", sep = "")

  # 3. UP table with full values
  deg_up <- deg_table %>%
    dplyr::filter(Direction == "UP") %>%
    dplyr::arrange(dplyr::desc(logFC))
  write.csv(deg_up,
            paste0("Limma_", label, "_UP_table.csv"),
            row.names = FALSE)

  # 4. DOWN table with full values
  deg_down <- deg_table %>%
    dplyr::filter(Direction == "DOWN") %>%
    dplyr::arrange(logFC)
  write.csv(deg_down,
            paste0("Limma_", label, "_DOWN_table.csv"),
            row.names = FALSE)

  # 5. Gene lists as .txt (for pathway tools)
  write.table(deg_up$Gene,
              paste0("Limma_", label, "_UP.txt"),
              quote = FALSE, col.names = FALSE, row.names = FALSE)
  write.table(deg_down$Gene,
              paste0("Limma_", label, "_DOWN.txt"),
              quote = FALSE, col.names = FALSE, row.names = FALSE)

  cat("  UP genes:", nrow(deg_up),
      "| DOWN genes:", nrow(deg_down), "\n")

  # Print top 20 DEGs to console
  cat("\n  Top DEGs (by P.Value):\n")
  deg_sig %>%
    dplyr::select(Gene, logFC, AveExpr, t, P.Value, adj.P.Val, Direction) %>%
    head(20) %>%
    print()

  list(up   = deg_up$Gene,
       down = deg_down$Gene,
       table = deg_table,
       sig  = deg_sig)
}

make_volcano <- function(deg_table, label, up_genes, down_genes,
                         highlight = NULL,
                         cutoff_p = CUTOFF_PVAL, cutoff_fc = CUTOFF_FC) {
  if (is.null(deg_table) || nrow(deg_table) == 0) return(invisible(NULL))

  # Default highlight: top 15 DEGs by p-value
  if (is.null(highlight)) {
    highlight <- head(
      union(
        rownames(deg_table %>% dplyr::filter(logFC >= cutoff_fc) %>%
                   dplyr::arrange(P.Value)),
        rownames(deg_table %>% dplyr::filter(logFC <= -cutoff_fc) %>%
                   dplyr::arrange(P.Value))
      ),
      15
    )
  }

  p <- EnhancedVolcano::EnhancedVolcano(
    deg_table,
    lab        = rownames(deg_table),
    x          = "logFC",
    y          = "P.Value",
    pCutoffCol = "P.Value",
    pCutoff    = cutoff_p,
    FCcutoff   = cutoff_fc,
    title      = label,
    subtitle   = paste("UP:", length(up_genes), "| DOWN:", length(down_genes)),
    caption    = paste("P <", cutoff_p, "| |logFC| >", cutoff_fc),
    selectLab  = highlight,
    col        = c("grey70", "grey70", "grey70", "#e74c3c"),
    colAlpha   = 0.7,
    legendPosition = "none",
    gridlines.major = FALSE,
    gridlines.minor = FALSE,
    drawConnectors  = TRUE,
    boxedLabels     = TRUE,
    arrowheads      = FALSE,
    max.overlaps    = 15,
    pointSize       = 1.5,
    labSize         = 3,
    axisLabSize     = 10
  )

  save_fig(paste0("Volcano_", label), width = 7, height = 7)
  invisible(p)
}

run_enrichr_plots <- function(up_genes, down_genes, label, dbs = DBS,
                               show_terms = 15) {
  if (length(up_genes) == 0 & length(down_genes) == 0) {
    cat("  No DEGs for EnrichR in", label, "\n")
    return(invisible(NULL))
  }

  for (db in dbs) {
    db_short <- gsub("[^A-Za-z0-9]", "_", db)
    fname    <- paste0("EnrichR_", label, "_", db_short)

    # UP
    if (length(up_genes) > 0) {
      tryCatch({
        res_up <- enrichr(up_genes, db)[[db]] %>%
          dplyr::filter(Adjusted.P.value < 0.05)
        if (nrow(res_up) > 0) {
          p_up <- scRUtils::plotEnrich(
            enrichr(up_genes, db),
            showTerms = show_terms, numChar = 45,
            y = "Count", orderBy = "P.value"
          )
          save_fig(paste0(fname, "_UP"), width = 10, height = 7)
          write.csv(res_up, paste0(fname, "_UP.csv"), row.names = FALSE)
        }
      }, error = function(e) cat("  EnrichR UP error:", conditionMessage(e), "\n"))
    }

    # DOWN
    if (length(down_genes) > 0) {
      tryCatch({
        res_dn <- enrichr(down_genes, db)[[db]] %>%
          dplyr::filter(Adjusted.P.value < 0.05)
        if (nrow(res_dn) > 0) {
          p_dn <- scRUtils::plotEnrich(
            enrichr(down_genes, db),
            showTerms = show_terms, numChar = 45,
            y = "Count", orderBy = "P.value"
          )
          save_fig(paste0(fname, "_DOWN"), width = 10, height = 7)
          write.csv(res_dn, paste0(fname, "_DOWN.csv"), row.names = FALSE)
        }
      }, error = function(e) cat("  EnrichR DOWN error:", conditionMessage(e), "\n"))
    }
  }
}

# ── 18-3. Run all comparisons ─────────────────────────────────────────────────

comparisons <- list(
  # Label                   group_col    group_a      group_b
  # -- T cell comparisons (phototagged) --
  list("MNT_vs_nMNT",       "MNT_class", "MNT",      "nMNT"),
  list("MNT_PG_vs_nMNT_PG", "Class3",    "MNT_PG",   "nMNT_PG"),
  list("MNT_RD_vs_nMNT_RD", "Class3",    "MNT_RD",   "nMNT_RD"),
  list("PG_vs_RD_MNT",      "Class3",    "MNT_PG",   "MNT_RD"),
  list("PG_vs_RD_nMNT",     "Class3",    "nMNT_PG",  "nMNT_RD"),
  # -- MN cell comparisons (non-T, not phototagged) --
  list("MN_vs_nMN",         "MNT_class", "MN",       "nMN"),
  list("MN_PG_vs_nMN_PG",   "Class3",    "MN_PG",    "nMN_PG"),
  list("MN_RD_vs_nMN_RD",   "Class3",    "MN_RD",    "nMN_RD"),
  # -- Cross comparisons: T cell effect of MN contact vs no T --
  list("MNT_vs_MN",         "MNT_class", "MNT",      "MN"),
  list("nMNT_vs_nMN",       "MNT_class", "nMNT",     "nMN")
)

all_results <- list()

for (comp in comparisons) {
  label   <- comp[[1]]
  g_col   <- comp[[2]]
  group_a <- comp[[3]]
  group_b <- comp[[4]]

  cat("\n==============================\n")
  cat("COMPARISON:", label, "\n")
  cat("  ", group_a, "vs", group_b, "(column:", g_col, ")\n")
  cat("==============================\n")

  deg <- run_limma(afterQC_merged, g_col, group_a, group_b, label)
  if (is.null(deg)) next

  cat("\nTop 10 DEGs:\n")
  print(head(deg %>% dplyr::arrange(P.Value), 10))

  res <- save_deg_tables(deg, label)
  make_volcano(deg, label, res$up, res$down)
  run_enrichr_plots(res$up, res$down, label)

  all_results[[label]] <- res
}

# ── 18-4. Summary DEG table across all comparisons ───────────────────────────
cat("\n--- DEG counts summary ---\n")
deg_summary <- data.frame(
  Comparison = names(all_results),
  N_UP   = sapply(all_results, function(x) length(x$up)),
  N_DOWN = sapply(all_results, function(x) length(x$down)),
  N_Total = sapply(all_results, function(x) length(x$up) + length(x$down))
)
print(deg_summary)
write.csv(deg_summary, "Limma_DEG_summary.csv", row.names = FALSE)

# ── 18-5. Overlap plot: DEGs shared across comparisons ───────────────────────
if (requireNamespace("UpSetR", quietly = TRUE)) {
  library(UpSetR)

  # UP genes overlap
  up_lists <- lapply(all_results, function(x) x$up)
  up_lists <- up_lists[sapply(up_lists, length) > 0]
  if (length(up_lists) >= 2) {
    pdf("DEG_overlap_UP_UpSet.pdf", width = 10, height = 6)
    print(upset(fromList(up_lists), order.by = "freq",
                main.bar.color = "#e74c3c",
                sets.bar.color = "#e74c3c"))
    dev.off()
    svg("DEG_overlap_UP_UpSet.svg", width = 10, height = 6)
    print(upset(fromList(up_lists), order.by = "freq",
                main.bar.color = "#e74c3c",
                sets.bar.color = "#e74c3c"))
    dev.off()
  }

  # DOWN genes overlap
  down_lists <- lapply(all_results, function(x) x$down)
  down_lists <- down_lists[sapply(down_lists, length) > 0]
  if (length(down_lists) >= 2) {
    pdf("DEG_overlap_DOWN_UpSet.pdf", width = 10, height = 6)
    print(upset(fromList(down_lists), order.by = "freq",
                main.bar.color = "#3498db",
                sets.bar.color = "#3498db"))
    dev.off()
    svg("DEG_overlap_DOWN_UpSet.svg", width = 10, height = 6)
    print(upset(fromList(down_lists), order.by = "freq",
                main.bar.color = "#3498db",
                sets.bar.color = "#3498db"))
    dev.off()
  }
} else {
  cat("UpSetR not installed - install with: install.packages('UpSetR')\n")
}

# ── 18-6. Heatmap of top DEGs across all comparisons ─────────────────────────
# Collect top 20 DEGs from each comparison and show their logFC side by side
top_degs_all <- lapply(names(all_results), function(nm) {
  tbl <- all_results[[nm]]$table
  if (is.null(tbl)) return(NULL)
  tbl %>%
    dplyr::filter(abs(logFC) >= CUTOFF_FC & P.Value < CUTOFF_PVAL) %>%
    dplyr::arrange(P.Value) %>%
    head(20) %>%
    dplyr::mutate(Gene = rownames(.), Comparison = nm) %>%
    dplyr::select(Gene, Comparison, logFC)
}) %>%
  dplyr::bind_rows()

if (nrow(top_degs_all) > 0) {
  heat_degs <- top_degs_all %>%
    tidyr::pivot_wider(names_from = Comparison,
                       values_from = logFC,
                       values_fill = 0) %>%
    tibble::column_to_rownames("Gene")

  # ggplot heatmap
  heat_long <- heat_degs %>%
    tibble::rownames_to_column("Gene") %>%
    tidyr::pivot_longer(-Gene, names_to = "Comparison", values_to = "logFC")

  ggplot(heat_long, aes(x = Comparison, y = Gene, fill = logFC)) +
    geom_tile(color = "white", linewidth = 0.3) +
    scale_fill_gradient2(low = "#3498db", mid = "white", high = "#e74c3c",
                         midpoint = 0, name = "logFC") +
    theme_minimal() +
    labs(title = "Top DEGs across comparisons (logFC)",
         subtitle = paste("P <", CUTOFF_PVAL, "| |logFC| >", CUTOFF_FC),
         x = "Comparison", y = "Gene") +
    theme(axis.text.x = element_text(angle = 45, hjust = 1, size = 9),
          axis.text.y = element_text(size = 7),
          panel.grid  = element_blank())

  save_fig("DEG_heatmap_top_across_comparisons", width = 10, height = 12)
  write.csv(heat_degs, "DEG_logFC_matrix_top_genes.csv", row.names = TRUE)
}

# ── 18-7. MASTER TABLE: all comparisons merged ───────────────────────────────
# One table with all genes x all comparisons — logFC and P.Value per comparison
cat("\nBuilding master DEG table across all comparisons...\n")

master_logfc <- lapply(names(all_results), function(nm) {
  tbl <- all_results[[nm]]$table
  if (is.null(tbl)) return(NULL)
  tbl %>%
    dplyr::select(Gene, logFC, P.Value, adj.P.Val, Direction) %>%
    dplyr::rename(
      !!paste0(nm, "_logFC")      := logFC,
      !!paste0(nm, "_Pval")       := P.Value,
      !!paste0(nm, "_adjPval")    := adj.P.Val,
      !!paste0(nm, "_Direction")  := Direction
    )
}) %>%
  purrr::reduce(dplyr::full_join, by = "Gene")

write.csv(master_logfc,
          "Limma_MASTER_all_comparisons.csv",
          row.names = FALSE)
cat("  Saved: Limma_MASTER_all_comparisons.csv (",
    nrow(master_logfc), "genes x", ncol(master_logfc), "columns)\n")

# Significant in at least one comparison
master_sig <- master_logfc %>%
  dplyr::filter(
    dplyr::if_any(dplyr::ends_with("_Direction"),
                  ~ . %in% c("UP", "DOWN"))
  )
write.csv(master_sig,
          "Limma_MASTER_significant_any.csv",
          row.names = FALSE)
cat("  Saved: Limma_MASTER_significant_any.csv (",
    nrow(master_sig), "genes significant in >= 1 comparison)\n")

cat("\n=== Section 18 (Limma) complete ===\n")
cat("\nFiles per comparison (A=MNT_vs_nMNT, B=MNT_PG_vs_nMNT_PG, etc.):\n")
cat("  Limma_{label}_all.csv      - full DEG table with logFC, P.Value, adj.P.Val\n")
cat("  Limma_{label}_UP.txt       - upregulated gene list\n")
cat("  Limma_{label}_DOWN.txt     - downregulated gene list\n")
cat("  Volcano_{label}.svg/pdf    - volcano plot\n")
cat("  EnrichR_{label}_{db}_UP/DOWN.svg/pdf/csv - pathway enrichment\n")
cat("\nSummary files:\n")
cat("  Limma_DEG_summary.csv\n")
cat("  DEG_overlap_UP/DOWN_UpSet.pdf/svg  (requires UpSetR)\n")
cat("  DEG_heatmap_top_across_comparisons.svg/pdf\n")
cat("  DEG_logFC_matrix_top_genes.csv\n")
cat("\nInstall if needed:\n")
cat("  install.packages(c('limma','EnhancedVolcano','enrichR','UpSetR'))\n")
cat("  remotes::install_github('ycl6/scRUtils')\n")

# ==============================================================================
# 19. TCR RECEPTOR EXPRESSION + SHANNON DIVERSITY
#     Focus on 4 biological groups: Tcell, CMCD8s, MNT, nMNT
# ==============================================================================
#
# These groups represent the core T cell comparison:
#   Tcell    : Plate 255 — pure T cells, baseline (no interaction)
#   CMCD8s   : CD8 T cells from TCRseq_5p1 — pure T cells, co-culture
#   MNT      : T cells that contacted MN cells (RDMNT, PGMNTs, RDMNTs)
#   nMNT     : T cells that contacted nMN cells (PGnMNT, RDnMNT)
#
# PLOTS:
#   19a. TCR fraction bar + dotplot per condition (4 groups)
#   19b. TCR fraction per segment — which of the 108 genes are expressed?
#   19c. Heatmap of all 108 TCR segments across 4 groups
#   19d. Shannon diversity dotplot for the 4 groups
#   19e. Shannon + TCR fraction combined panel
#
# TABLES:
#   19_TCR_4groups_summary.csv   — TCR fraction + segments per group
#   19_TCR_4groups_segments.csv  — per-gene expression for all 108 segments
#   19_Shannon_4groups.csv       — Shannon values for the 4 groups
# ==============================================================================

cat("\n=== Section 19: TCR expression + Shannon for Tcell/CMCD8s/MNT/nMNT ===\n")

# ── 19-0. Define the 4 focus groups ──────────────────────────────────────────
focus_conditions <- c("Tcell", "CMCD8s", "MNT", "nMNT")

# Colours for the 4 groups
focus_colors <- c(
  "Tcell"  = "#27ae60",   # pure T cells (Plate 255)
  "CMCD8s" = "#2ecc71",   # CD8 T cells (TCRseq_5p1)
  "MNT"    = "#e74c3c",   # T cells -> MN
  "nMNT"   = "#3498db"    # T cells -> nMN
)

# Label order for plots (baseline first)
focus_levels <- c("Tcell", "CMCD8s", "nMNT", "MNT")

# Condition vectors for MNT and nMNT (used throughout section 19)
mnt_conditions  <- c("RDMNT", "PGMNTs", "RDMNTs")
nmnt_conditions <- c("PGnMNT", "RDnMNT")

# ── 19-1. Build TCR summary for the 4 groups ─────────────────────────────────
# Pool all conditions within each MNT_class to get one entry per focus group.
# For Tcell and CMCD8s we use their Condition directly.
# For MNT and nMNT we use MNT_class (pools RDMNT+PGMNTs+RDMNTs / PGnMNT+RDnMNT).

tcr_focus <- tcr_summary %>%
  dplyr::mutate(
    FocusGroup = dplyr::case_when(
      Condition == "Tcell"                    ~ "Tcell",
      Condition == "CMCD8s"                   ~ "CMCD8s",
      Condition %in% mnt_conditions           ~ "MNT",
      Condition %in% nmnt_conditions          ~ "nMNT",
      TRUE                                    ~ NA_character_
    )
  ) %>%
  dplyr::filter(!is.na(FocusGroup))

# Per-group totals
tcr_focus_group <- tcr_focus %>%
  dplyr::group_by(FocusGroup, GENEID, Chain) %>%
  dplyr::summarise(
    TCR_Counts = sum(TotalCounts, na.rm = TRUE),
    .groups = "drop"
  )

# Total counts per FocusGroup (from counts_summary)
total_counts_focus <- counts_summary %>%
  dplyr::mutate(
    FocusGroup = dplyr::case_when(
      Condition == "Tcell"                    ~ "Tcell",
      Condition == "CMCD8s"                   ~ "CMCD8s",
      Condition %in% mnt_conditions           ~ "MNT",
      Condition %in% nmnt_conditions          ~ "nMNT",
      TRUE                                    ~ NA_character_
    )
  ) %>%
  dplyr::filter(!is.na(FocusGroup)) %>%
  dplyr::group_by(FocusGroup) %>%
  dplyr::summarise(GroupTotal = sum(TotalCounts, na.rm = TRUE), .groups = "drop")

# Join and compute per-gene frequency within TCR + fraction of total
tcr_focus_group <- tcr_focus_group %>%
  dplyr::left_join(total_counts_focus, by = "FocusGroup") %>%
  dplyr::group_by(FocusGroup) %>%
  dplyr::mutate(
    TCR_GroupTotal  = sum(TCR_Counts),
    Freq_of_total   = TCR_Counts / GroupTotal,        # fraction of ALL counts
    Freq_within_TCR = TCR_Counts / TCR_GroupTotal,    # fraction within TCR genes
    Detected        = TCR_Counts > 0
  ) %>%
  dplyr::ungroup() %>%
  dplyr::mutate(FocusGroup = factor(FocusGroup, levels = focus_levels))

# Summary per FocusGroup
tcr_focus_summary <- tcr_focus_group %>%
  dplyr::group_by(FocusGroup) %>%
  dplyr::summarise(
    TCR_TotalCounts   = sum(TCR_Counts),
    TCR_Fraction      = sum(TCR_Counts) / dplyr::first(GroupTotal),
    N_segments_total  = dplyr::n(),
    N_detected        = sum(Detected),
    N_TRA_detected    = sum(Detected & Chain == "TRA"),
    N_TRB_detected    = sum(Detected & Chain == "TRB"),
    N_TRG_detected    = sum(Detected & Chain == "TRG"),
    N_TRD_detected    = sum(Detected & Chain == "TRD"),
    .groups = "drop"
  )

cat("\n--- TCR summary for 4 focus groups ---\n")
print(tcr_focus_summary)

# ── 19-2. Plot A: TCR fraction per group (bar + jitter overlay) ──────────────
ggplot(tcr_focus_summary,
       aes(x = FocusGroup, y = TCR_Fraction, fill = FocusGroup)) +
  geom_col(width = 0.6, alpha = 0.9) +
  geom_text(aes(label = paste0(N_detected, " / ", N_segments_total, " seg")),
            vjust = -0.5, size = 3.5) +
  scale_fill_manual(values = focus_colors) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.2)),
                     labels = scales::scientific) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "TCR gene expression fraction — 4 T cell groups",
    subtitle = "Labels: detected segments / 108 total",
    x        = NULL,
    y        = "TCR counts / total group counts",
    fill     = NULL
  ) +
  theme(legend.position = "none",
        axis.text.x     = element_text(size = 12, face = "bold"))

save_fig("19a_TCR_fraction_4groups", width = 7, height = 6)

# ── 19-3. Plot B: detected segments per chain per group (stacked bar) ─────────
chain_det <- tcr_focus_group %>%
  dplyr::filter(Detected, !is.na(Chain)) %>%
  dplyr::count(FocusGroup, Chain) %>%
  dplyr::mutate(Chain = factor(Chain, levels = c("TRA","TRB","TRG","TRD")))

ggplot(chain_det,
       aes(x = FocusGroup, y = n, fill = Chain)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = n), position = position_stack(vjust = 0.5),
            size = 3.5, color = "white", fontface = "bold") +
  scale_fill_manual(values = c("TRA"="#3498db","TRB"="#e74c3c",
                                "TRG"="#9b59b6","TRD"="#27ae60")) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1))) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "TCR segments detected per chain — 4 T cell groups",
    subtitle = "Number of segments with > 0 counts",
    x        = NULL,
    y        = "N segments detected",
    fill     = "Chain"
  ) +
  theme(axis.text.x = element_text(size = 12, face = "bold"))

save_fig("19b_TCR_segments_by_chain_4groups", width = 7, height = 6)

# ── 19-4. Plot C: per-segment expression — lollipop, all 108 genes ───────────
# Show all segments ordered by mean frequency across groups,
# color by chain, facet by FocusGroup

seg_order <- tcr_focus_group %>%
  dplyr::group_by(GENEID) %>%
  dplyr::summarise(mean_freq = mean(Freq_of_total), .groups = "drop") %>%
  dplyr::arrange(desc(mean_freq)) %>%
  dplyr::pull(GENEID)

tcr_focus_group <- tcr_focus_group %>%
  dplyr::mutate(GENEID = factor(GENEID, levels = rev(seg_order)))

ggplot(tcr_focus_group %>% dplyr::filter(Detected),
       aes(x = GENEID, y = Freq_of_total, color = Chain)) +
  geom_segment(aes(xend = GENEID, y = 0, yend = Freq_of_total),
               linewidth = 0.6, alpha = 0.7) +
  geom_point(size = 1.8) +
  facet_wrap(~FocusGroup, ncol = 4, scales = "free_x") +
  coord_flip() +
  scale_color_manual(values = c("TRA"="#3498db","TRB"="#e74c3c",
                                 "TRG"="#9b59b6","TRD"="#27ae60"),
                     na.value = "grey60") +
  scale_y_continuous(labels = scales::scientific) +
  theme_minimal(base_size = 10) +
  labs(
    title    = "TCR segment expression — detected segments only",
    subtitle = "Frequency = TCR gene counts / total group counts; ordered by mean across groups",
    x        = "TCR segment",
    y        = "Freq of total counts",
    color    = "Chain"
  ) +
  theme(axis.text.y  = element_text(size = 6),
        strip.text   = element_text(face = "bold", size = 11),
        panel.grid.major.y = element_blank())

save_fig("19c_TCR_lollipop_all_segments_4groups", width = 16, height = 12)

# ── 19-5. Plot D: heatmap of all 108 segments × 4 groups ─────────────────────
tcr_heat <- tcr_focus_group %>%
  dplyr::select(FocusGroup, GENEID, Freq_of_total, Chain) %>%
  dplyr::mutate(GENEID = as.character(GENEID)) %>%
  # Scale per segment (z-score across groups)
  dplyr::group_by(GENEID) %>%
  dplyr::mutate(
    Freq_scaled = if (sum(Freq_of_total) > 0)
                    as.numeric(scale(Freq_of_total))
                  else 0
  ) %>%
  dplyr::ungroup() %>%
  # Keep only detected in at least one group
  dplyr::group_by(GENEID) %>%
  dplyr::filter(any(Freq_of_total > 0)) %>%
  dplyr::ungroup()

# Order genes: TRA first then TRB then TRG/TRD, then by total expression
gene_order <- tcr_heat %>%
  dplyr::group_by(GENEID, Chain) %>%
  dplyr::summarise(tot = sum(Freq_of_total), .groups = "drop") %>%
  dplyr::arrange(Chain, desc(tot)) %>%
  dplyr::pull(GENEID)

tcr_heat <- tcr_heat %>%
  dplyr::mutate(GENEID = factor(GENEID, levels = gene_order))

ggplot(tcr_heat,
       aes(x = FocusGroup, y = GENEID, fill = Freq_scaled)) +
  geom_tile(color = "white", linewidth = 0.2) +
  # Mark detected with a dot
  geom_point(data = tcr_heat %>% dplyr::filter(Freq_of_total > 0),
             aes(x = FocusGroup, y = GENEID),
             size = 0.8, color = "grey20", inherit.aes = FALSE) +
  scale_fill_gradient2(low = "#3498db", mid = "white", high = "#e74c3c",
                       midpoint = 0, na.value = "grey95",
                       name = "Scaled\nFreq (z)") +
  facet_grid(Chain ~ ., scales = "free_y", space = "free_y") +
  theme_minimal(base_size = 10) +
  labs(
    title    = "All 108 TCR segments across 4 T cell groups",
    subtitle = "Fill = row z-score; dot = detected (>0 counts)",
    x        = NULL,
    y        = "TCR segment"
  ) +
  theme(axis.text.y  = element_text(size = 6),
        axis.text.x  = element_text(size = 11, face = "bold", angle = 0),
        strip.text.y = element_text(face = "bold", angle = 0),
        panel.grid   = element_blank())

save_fig("19d_TCR_heatmap_108segments_4groups", width = 8, height = 16)

# ── 19-6. Plot E: Shannon diversity for the 4 focus groups ───────────────────
# Recompute Shannon by pooling conditions within each FocusGroup
shannon_focus <- counts_summary %>%
  dplyr::mutate(
    FocusGroup = dplyr::case_when(
      Condition == "Tcell"                    ~ "Tcell",
      Condition == "CMCD8s"                   ~ "CMCD8s",
      Condition %in% mnt_conditions           ~ "MNT",
      Condition %in% nmnt_conditions          ~ "nMNT",
      TRUE                                    ~ NA_character_
    )
  ) %>%
  dplyr::filter(!is.na(FocusGroup)) %>%
  dplyr::group_by(FocusGroup, GENEID) %>%
  dplyr::summarise(PooledCounts = sum(TotalCounts, na.rm = TRUE),
                   .groups = "drop") %>%
  dplyr::group_by(FocusGroup) %>%
  dplyr::summarise(
    Shannon      = vegan::diversity(PooledCounts, index = "shannon"),
    N_genes      = sum(PooledCounts > 0),
    Total_counts = sum(PooledCounts),
    .groups = "drop"
  ) %>%
  dplyr::mutate(FocusGroup = factor(FocusGroup, levels = focus_levels))

cat("\n--- Shannon diversity for 4 focus groups ---\n")
print(shannon_focus)

# Also compute per-condition Shannon (individual points within each FocusGroup)
shannon_focus_indiv <- diversity_summary %>%
  dplyr::mutate(
    FocusGroup = dplyr::case_when(
      Condition == "Tcell"  ~ "Tcell",
      Condition == "CMCD8s" ~ "CMCD8s",
      MNT_class == "MNT"   ~ "MNT",
      MNT_class == "nMNT"  ~ "nMNT",
      TRUE                  ~ NA_character_
    )
  ) %>%
  dplyr::filter(!is.na(FocusGroup)) %>%
  dplyr::mutate(FocusGroup = factor(FocusGroup, levels = focus_levels))

# Plot: bars for pooled Shannon + individual condition points
ggplot() +
  geom_col(data = shannon_focus,
           aes(x = FocusGroup, y = Shannon, fill = FocusGroup),
           width = 0.55, alpha = 0.85) +
  geom_jitter(data = shannon_focus_indiv,
              aes(x = FocusGroup, y = Shannon, shape = Condition),
              width = 0.12, size = 3, color = "grey20", alpha = 0.9) +
  geom_text(data = shannon_focus,
            aes(x = FocusGroup, y = Shannon,
                label = round(Shannon, 2)),
            vjust = -0.5, size = 3.5, fontface = "bold") +
  scale_fill_manual(values = focus_colors) +
  scale_y_continuous(limits = c(7, 9),
                     expand = expansion(mult = c(0, 0.08))) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "Shannon diversity — 4 T cell groups",
    subtitle = "Bar = pooled group Shannon; dots = individual conditions",
    x        = NULL,
    y        = "Shannon diversity index",
    fill     = NULL,
    shape    = "Condition"
  ) +
  theme(legend.position = "right",
        axis.text.x     = element_text(size = 12, face = "bold"))

save_fig("19e_Shannon_4groups", width = 8, height = 6)

# ── 19-7. Plot F: combined panel — Shannon + TCR fraction side by side ────────
library(patchwork)

p_shannon <- ggplot(shannon_focus,
       aes(x = FocusGroup, y = Shannon, fill = FocusGroup)) +
  geom_col(width = 0.55, alpha = 0.85) +
  geom_jitter(data = shannon_focus_indiv,
              aes(x = FocusGroup, y = Shannon),
              width = 0.1, size = 2.5, color = "grey20", alpha = 0.8,
              inherit.aes = FALSE) +
  geom_text(aes(label = round(Shannon, 2)),
            vjust = -0.5, size = 3.2, fontface = "bold") +
  scale_fill_manual(values = focus_colors) +
  scale_y_continuous(limits = c(7, 9),
                     expand = expansion(mult = c(0, 0.1))) +
  theme_minimal(base_size = 12) +
  labs(title = "Shannon diversity", x = NULL,
       y = "Shannon index", fill = NULL) +
  theme(legend.position = "none",
        axis.text.x = element_text(size = 11, face = "bold"))

p_tcr <- ggplot(tcr_focus_summary,
       aes(x = FocusGroup, y = TCR_Fraction, fill = FocusGroup)) +
  geom_col(width = 0.55, alpha = 0.85) +
  geom_text(aes(label = paste0(N_detected, " seg")),
            vjust = -0.5, size = 3.2, fontface = "bold") +
  scale_fill_manual(values = focus_colors) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.2)),
                     labels = scales::scientific) +
  theme_minimal(base_size = 12) +
  labs(title = "TCR expression fraction", x = NULL,
       y = "TCR / total counts", fill = NULL) +
  theme(legend.position = "none",
        axis.text.x = element_text(size = 11, face = "bold"))

combined_panel <- p_shannon + p_tcr +
  plot_layout(ncol = 2) +
  plot_annotation(
    title   = "T cell transcriptional diversity and TCR expression",
    subtitle = "Tcell (Plate 255) | CMCD8s | MNT (T->MN) | nMNT (T->nMN)",
    theme   = theme(plot.title    = element_text(face = "bold", size = 14),
                    plot.subtitle = element_text(size = 11))
  )

save_fig("19f_Shannon_TCR_combined_panel", width = 12, height = 6)

# ── 19-8. Export tables ───────────────────────────────────────────────────────
write.csv(tcr_focus_summary,
          "19_TCR_4groups_summary.csv", row.names = FALSE)

write.csv(
  tcr_focus_group %>%
    dplyr::mutate(GENEID = as.character(GENEID)) %>%
    dplyr::select(FocusGroup, GENEID, Chain, TCR_Counts, GroupTotal,
                  Freq_of_total, Freq_within_TCR, Detected) %>%
    dplyr::arrange(FocusGroup, Chain, dplyr::desc(Freq_of_total)),
  "19_TCR_4groups_per_segment.csv", row.names = FALSE)

write.csv(shannon_focus,
          "19_Shannon_4groups_pooled.csv", row.names = FALSE)

write.csv(
  shannon_focus_indiv %>%
    dplyr::select(Condition, FocusGroup, MNT_class, Interaction, Shannon),
  "19_Shannon_4groups_individual_conditions.csv", row.names = FALSE)

cat("\n=== Section 19 complete ===\n")
cat("Figures (SVG + PDF + TIFF):\n")
cat("  19a_TCR_fraction_4groups\n")
cat("  19b_TCR_segments_by_chain_4groups\n")
cat("  19c_TCR_lollipop_all_segments_4groups\n")
cat("  19d_TCR_heatmap_108segments_4groups\n")
cat("  19e_Shannon_4groups\n")
cat("  19f_Shannon_TCR_combined_panel\n")
cat("Tables:\n")
cat("  19_TCR_4groups_summary.csv\n")
cat("  19_TCR_4groups_per_segment.csv\n")
cat("  19_Shannon_4groups_pooled.csv\n")
cat("  19_Shannon_4groups_individual_conditions.csv\n")

# ==============================================================================
# 19g. PER-CELL TCR DETECTION — how many cells express each TCR gene?
# ==============================================================================
# METHOD:
#   Go back to counts_long (individual cell level) to count:
#   - How many cells per group have > 0 counts for each TCR segment
#   - What % of cells in each group express at least one TCR gene
#   - Distribution of number of TCR segments per cell
#
# This is the correct way to answer "how many cells express TCR genes"
# rather than looking at pooled group counts.
# ==============================================================================

cat("\n=== Section 19g: Per-cell TCR detection ===\n")

# Assign FocusGroup to counts_long
# NOTE: counts_long has Condition but not MNT_class — use Condition directly
# (mnt_conditions and nmnt_conditions defined at start of Section 19)

counts_long_focus <- counts_long %>%
  dplyr::mutate(
    FocusGroup = dplyr::case_when(
      Condition == "Tcell"                    ~ "Tcell",
      Condition == "CMCD8s"                   ~ "CMCD8s",
      Condition %in% mnt_conditions           ~ "MNT",
      Condition %in% nmnt_conditions          ~ "nMNT",
      TRUE                                    ~ NA_character_
    )
  ) %>%
  dplyr::filter(!is.na(FocusGroup)) %>%
  dplyr::mutate(FocusGroup = factor(FocusGroup, levels = focus_levels))

# Total cells per FocusGroup
cells_per_group <- counts_long_focus %>%
  dplyr::select(Sample, FocusGroup) %>%
  dplyr::distinct() %>%
  dplyr::count(FocusGroup, name = "N_cells_total")

cat("\n--- Cells per FocusGroup ---\n")
print(cells_per_group)

# ── 19g-i. Per-segment: how many cells express each TCR gene? ─────────────────
tcr_per_cell <- counts_long_focus %>%
  dplyr::filter(GENEID %in% tcr_all_ids, Counts > 0) %>%
  dplyr::left_join(
    tcr_genes %>% dplyr::select(Symbol, Chain),
    by = c("GENEID" = "Symbol")
  ) %>%
  dplyr::group_by(FocusGroup, GENEID, Chain) %>%
  dplyr::summarise(
    N_cells_expressing = dplyr::n_distinct(Sample),
    Mean_counts_expr   = mean(Counts[Counts > 0]),
    .groups = "drop"
  ) %>%
  dplyr::left_join(cells_per_group, by = "FocusGroup") %>%
  dplyr::mutate(
    Pct_cells = N_cells_expressing / N_cells_total * 100,
    FocusGroup = factor(FocusGroup, levels = focus_levels)
  ) %>%
  dplyr::arrange(FocusGroup, dplyr::desc(Pct_cells))

cat("\n--- Top 10 TCR segments by % cells expressing (per group) ---\n")
tcr_per_cell %>%
  dplyr::group_by(FocusGroup) %>%
  dplyr::slice_max(Pct_cells, n = 10) %>%
  dplyr::select(FocusGroup, GENEID, Chain, N_cells_expressing,
                N_cells_total, Pct_cells) %>%
  print(n = 40)

# ── 19g-ii. Per-cell: how many TCR segments does each cell express? ────────────
tcr_segments_per_cell <- counts_long_focus %>%
  dplyr::filter(GENEID %in% tcr_all_ids, Counts > 0) %>%
  dplyr::group_by(Sample, FocusGroup) %>%
  dplyr::summarise(
    N_TCR_segments = dplyr::n_distinct(GENEID),
    Total_TCR_counts = sum(Counts),
    .groups = "drop"
  )

# Add cells with 0 TCR expression
all_cells <- counts_long_focus %>%
  dplyr::select(Sample, FocusGroup) %>%
  dplyr::distinct()

tcr_segments_per_cell <- all_cells %>%
  dplyr::left_join(tcr_segments_per_cell, by = c("Sample","FocusGroup")) %>%
  dplyr::mutate(
    N_TCR_segments   = tidyr::replace_na(N_TCR_segments, 0),
    Total_TCR_counts = tidyr::replace_na(Total_TCR_counts, 0),
    Expresses_TCR    = N_TCR_segments > 0
  )

cat("\n--- % cells expressing at least 1 TCR segment per group ---\n")
tcr_segments_per_cell %>%
  dplyr::group_by(FocusGroup) %>%
  dplyr::summarise(
    N_total         = n(),
    N_TCR_positive  = sum(Expresses_TCR),
    Pct_TCR_pos     = round(mean(Expresses_TCR) * 100, 1),
    Median_segments = median(N_TCR_segments[Expresses_TCR]),
    Mean_segments   = round(mean(N_TCR_segments[Expresses_TCR]), 2),
    .groups = "drop"
  ) %>%
  print()

# ── 19g-iii. Plot: % cells expressing each TCR segment ───────────────────────
# Segment order by mean % across groups
seg_pct_order <- tcr_per_cell %>%
  dplyr::group_by(GENEID) %>%
  dplyr::summarise(mean_pct = mean(Pct_cells), .groups = "drop") %>%
  dplyr::arrange(dplyr::desc(mean_pct)) %>%
  dplyr::pull(GENEID)

tcr_per_cell <- tcr_per_cell %>%
  dplyr::mutate(GENEID = factor(GENEID, levels = rev(seg_pct_order)))

ggplot(tcr_per_cell,
       aes(x = GENEID, y = Pct_cells, color = FocusGroup)) +
  geom_point(aes(size = N_cells_expressing), alpha = 0.8) +
  facet_wrap(~FocusGroup, ncol = 4) +
  coord_flip() +
  scale_color_manual(values = focus_colors) +
  scale_size_continuous(range = c(0.5, 5), name = "N cells") +
  theme_minimal(base_size = 9) +
  labs(
    title    = "% cells expressing each TCR segment",
    subtitle = "Point size = number of cells expressing the segment",
    x        = "TCR segment",
    y        = "% cells expressing",
    color    = "Group"
  ) +
  theme(axis.text.y  = element_text(size = 5.5),
        strip.text   = element_text(face = "bold", size = 10),
        legend.position = "bottom",
        panel.grid.major.y = element_blank())

save_fig("19g_TCR_pct_cells_per_segment", width = 16, height = 14)

# ── 19g-iv. Plot: heatmap % cells per segment × group ────────────────────────
tcr_heat_pct <- tcr_per_cell %>%
  dplyr::mutate(GENEID = as.character(GENEID)) %>%
  dplyr::left_join(
    tcr_genes %>% dplyr::select(Symbol, Chain) %>%
      dplyr::rename(GENEID = Symbol),
    by = "GENEID"
  ) %>%
  dplyr::mutate(
    Chain  = dplyr::coalesce(Chain.x, Chain.y),
    GENEID = factor(GENEID, levels = rev(seg_pct_order))
  ) %>%
  dplyr::select(FocusGroup, GENEID, Chain, Pct_cells)

# Add zeros for not-detected
all_combos <- tidyr::expand_grid(
  FocusGroup = factor(focus_levels, levels = focus_levels),
  GENEID     = factor(seg_pct_order, levels = rev(seg_pct_order))
) %>%
  dplyr::left_join(
    tcr_heat_pct %>% dplyr::mutate(GENEID = as.character(GENEID)),
    by = c("FocusGroup", "GENEID" = "GENEID")
  ) %>%
  dplyr::mutate(Pct_cells = tidyr::replace_na(Pct_cells, 0))

# Re-join Chain info
all_combos <- all_combos %>%
  dplyr::left_join(
    tcr_genes %>% dplyr::select(Symbol, Chain),
    by = c("GENEID" = "Symbol")
  ) %>%
  dplyr::mutate(Chain = dplyr::coalesce(Chain.x, Chain.y)) %>%
  dplyr::select(FocusGroup, GENEID, Chain, Pct_cells)

ggplot(all_combos,
       aes(x = FocusGroup, y = GENEID, fill = Pct_cells)) +
  geom_tile(color = "white", linewidth = 0.2) +
  scale_fill_gradient(low = "white", high = "#e74c3c",
                      name = "% cells\nexpressing",
                      limits = c(0, NA)) +
  facet_grid(Chain ~ ., scales = "free_y", space = "free_y") +
  theme_minimal(base_size = 9) +
  labs(
    title    = "% cells expressing each TCR segment — 4 groups",
    subtitle = "White = 0 cells; red = high % of cells expressing",
    x        = NULL,
    y        = "TCR segment"
  ) +
  theme(axis.text.y  = element_text(size = 5.5),
        axis.text.x  = element_text(size = 11, face = "bold"),
        strip.text.y = element_text(face = "bold", angle = 0),
        panel.grid   = element_blank())

save_fig("19h_TCR_pct_cells_heatmap", width = 8, height = 16)

# ── 19g-v. Plot: violin/boxplot of N TCR segments per cell ────────────────────
ggplot(tcr_segments_per_cell,
       aes(x = FocusGroup, y = N_TCR_segments, fill = FocusGroup)) +
  geom_violin(scale = "width", alpha = 0.8, trim = TRUE) +
  geom_boxplot(width = 0.1, fill = "white", outlier.size = 0.5,
               coef = 0) +
  geom_text(
    data = tcr_segments_per_cell %>%
      dplyr::group_by(FocusGroup) %>%
      dplyr::summarise(
        y_pos  = max(N_TCR_segments) + 0.5,
        label  = paste0(sum(Expresses_TCR), "/", n(),
                        " cells\n(", round(mean(Expresses_TCR)*100,1), "%)"),
        .groups = "drop"
      ),
    aes(x = FocusGroup, y = y_pos, label = label),
    inherit.aes = FALSE, size = 3, vjust = 0
  ) +
  scale_fill_manual(values = focus_colors) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.25))) +
  theme_minimal(base_size = 13) +
  labs(
    title    = "TCR segments expressed per cell — 4 groups",
    subtitle = "Labels: N cells expressing >= 1 TCR segment / total cells (%)",
    x        = NULL,
    y        = "N TCR segments per cell",
    fill     = NULL
  ) +
  theme(legend.position = "none",
        axis.text.x     = element_text(size = 12, face = "bold"))

save_fig("19i_TCR_segments_per_cell_violin", width = 8, height = 7)

# ── 19g-vi. Export per-cell tables ────────────────────────────────────────────
write.csv(
  tcr_per_cell %>%
    dplyr::mutate(GENEID = as.character(GENEID)) %>%
    dplyr::arrange(FocusGroup, dplyr::desc(Pct_cells)),
  "19_TCR_pct_cells_per_segment.csv",
  row.names = FALSE
)

write.csv(
  tcr_segments_per_cell %>%
    dplyr::arrange(FocusGroup, dplyr::desc(N_TCR_segments)),
  "19_TCR_segments_per_cell.csv",
  row.names = FALSE
)

write.csv(
  tcr_segments_per_cell %>%
    dplyr::group_by(FocusGroup) %>%
    dplyr::summarise(
      N_cells_total    = n(),
      N_TCR_positive   = sum(Expresses_TCR),
      Pct_TCR_positive = round(mean(Expresses_TCR) * 100, 1),
      Median_segments  = median(N_TCR_segments),
      Mean_segments    = round(mean(N_TCR_segments), 3),
      Max_segments     = max(N_TCR_segments),
      .groups = "drop"
    ),
  "19_TCR_percell_summary.csv",
  row.names = FALSE
)

cat("\n=== Section 19g complete ===\n")
cat("New figures:\n")
cat("  19g_TCR_pct_cells_per_segment  — dot plot: % cells per segment\n")
cat("  19h_TCR_pct_cells_heatmap      — heatmap: % cells per segment x group\n")
cat("  19i_TCR_segments_per_cell_violin — violin: N TCR segments per cell\n")
cat("New tables:\n")
cat("  19_TCR_pct_cells_per_segment.csv — % cells expressing each segment\n")
cat("  19_TCR_segments_per_cell.csv     — per-cell N segments + total TCR counts\n")
cat("  19_TCR_percell_summary.csv       — summary: N/% TCR+ cells per group\n")

# ==============================================================================
# 19j. REPLICATE FIGURE G STYLE
#      3 groups (None / MN / non-MN), stacked by chain (TRA / TRB / TRG)
# ==============================================================================

cat("\n=== Section 19j: Replicate Figure G style ===\n")

tcr_fig_g <- tcr_focus_group %>%
  dplyr::filter(Detected, Chain %in% c("TRA", "TRB", "TRG")) %>%
  dplyr::mutate(
    Group3 = dplyr::case_when(
      FocusGroup %in% c("Tcell", "CMCD8s") ~ "None",
      FocusGroup == "MNT"                   ~ "MN",
      FocusGroup == "nMNT"                  ~ "non-MN"
    ),
    Group3 = factor(Group3, levels = c("None", "MN", "non-MN")),
    Chain  = factor(Chain,  levels = c("TRA", "TRB", "TRG"))
  ) %>%
  dplyr::group_by(Group3, Chain) %>%
  dplyr::summarise(n = dplyr::n_distinct(as.character(GENEID)),
                   .groups = "drop")

cat("\n--- Segment counts per group and chain (Figure G style) ---\n")
print(tcr_fig_g)

ggplot(tcr_fig_g, aes(x = Group3, y = n, fill = Chain)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = n),
            position = position_stack(vjust = 0.5),
            size = 3.5, color = "white", fontface = "bold") +
  scale_fill_manual(values = c("TRA" = "#7fc8e8",
                               "TRB" = "#9b59b6",
                               "TRG" = "#f48fb1")) +
  scale_y_continuous(limits = c(0, 11),
                     breaks = seq(0, 10, 2),
                     expand = expansion(mult = c(0, 0.05))) +
  theme_classic(base_size = 12) +
  labs(
    title = "Expression in CD8T cells",
    x     = "T cell interaction partner",
    y     = "TCR segments per chain",
    fill  = NULL
  ) +
  theme(
    plot.title      = element_text(hjust = 0.5, face = "bold"),
    legend.position = "right",
    axis.text.x     = element_text(size = 11)
  )

save_fig("19j_TCR_segments_replicate_figG", width = 5, height = 5)

# Also export the underlying table
write.csv(tcr_fig_g,
          "19j_TCR_segments_figG_table.csv",
          row.names = FALSE)

cat("Saved: 19j_TCR_segments_replicate_figG.svg/pdf/tiff\n")
cat("Saved: 19j_TCR_segments_figG_table.csv\n")
