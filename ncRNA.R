
Author Maria Teresa Lopez Cascales

################################################################################
## Rellenar la columna "Chromosomal location" que falta en la tabla de limma,
## consultando Ensembl (via biomaRt) por el Ensemble ID de cada gen -> mismo
## resultado que buscar gen a gen en https://www.ensembl.org, pero para TODOS
## los genes que falten de una sola vez.
##
## Formato de salida identico al que ya usas: "17:72221072-72640472(-1)"
################################################################################

## ---- 0. Paquetes ----
# if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
# BiocManager::install(c("EnsDb.Hsapiens.v86", "AnnotationDbi"))
# install.packages(c("readxl","writexl"))

if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install(c("EnsDb.Hsapiens.v86"))

library(readxl)
library(writexl)
library(EnsDb.Hsapiens.v86)   # base de datos LOCAL de anotacion Ensembl (GRCh38 / release 86)
library(AnnotationDbi)

## ---- 1. Directorio y lectura de la tabla ----
directory <- "~/LABMEMBERS/TSAIYING"    # <-- cambia esto
setwd(directory)

deg_table <- read_excel(
  "Limma_LaggingvsControl_Merged3EC_Ens_Des_sga--this one_lncRNAs&miR_only.xlsx"
)
colnames(deg_table) <- trimws(colnames(deg_table))

## ---- 2. Detectar filas con localizacion vacia ----
loc_col <- trimws(as.character(deg_table$`Chromosomal location`))
missing_loc <- is.na(loc_col) | loc_col == ""
cat("Filas sin localizacion cromosomica:", sum(missing_loc), "de", nrow(deg_table), "\n")

ids_missing <- unique(trimws(as.character(deg_table$`Ensemble ID`[missing_loc])))
ids_missing <- ids_missing[!is.na(ids_missing) & ids_missing != "" & ids_missing != "None"]
cat("Ensemble IDs distintos a consultar:", length(ids_missing), "\n")

## ---- 3. Consultar EnsDb.Hsapiens.v86 (LOCAL, sin depender del servidor de Ensembl) ----
# NOTA: EnsDb.Hsapiens.v86 usa el ensamblaje GRCh38 (release 86 de Ensembl).
# Los IDs de gen (ENSG...) son estables entre releases recientes de Ensembl,
# asi que esto deberia cubrir la inmensa mayoria de tus genes sin problema.
edb <- EnsDb.Hsapiens.v86

genes_gr <- genes(edb, filter = GeneIdFilter(ids_missing))
annot <- data.frame(
  ensembl_gene_id  = genes_gr$gene_id,
  chromosome_name  = as.character(seqnames(genes_gr)),
  start_position   = start(genes_gr),
  end_position     = end(genes_gr),
  strand           = ifelse(as.character(strand(genes_gr)) == "+", 1, -1),
  stringsAsFactors = FALSE
)

## Nos quedamos solo con cromosomas "normales" (evita scaffolds raros)
standard_chr <- c(as.character(1:22), "X", "Y", "MT")
annot <- annot[annot$chromosome_name %in% standard_chr, ]
annot <- annot[!duplicated(annot$ensembl_gene_id), ]

cat("IDs encontrados:", nrow(annot), "de", length(ids_missing), "\n")
not_found <- setdiff(ids_missing, annot$ensembl_gene_id)
if (length(not_found) > 0) {
  cat("Ensemble IDs NO encontrados en EnsDb.Hsapiens.v86",
      "(pueden ser IDs retirados/fusionados, o demasiado recientes; revisar manualmente):\n")
  print(not_found)
}

## ---- 3b. (ALTERNATIVA) biomaRt, si prefieres consultar el servidor de
## Ensembl en vez de la base local. Puede fallar con "403 Forbidden" si el
## servidor esta bloqueando peticiones automatizadas (pasa a veces); si te
## pasa, usa la seccion 3 de arriba en su lugar.
#
# library(biomaRt)
# httr::set_config(httr::config(ssl_verifypeer = TRUE))
# ensembl <- tryCatch(
#   useEnsembl(biomart = "genes", dataset = "hsapiens_gene_ensembl", mirror = "useast"),
#   error = function(e) useEnsembl(biomart = "genes", dataset = "hsapiens_gene_ensembl", mirror = "uswest")
# )
# annot <- getBM(
#   attributes = c("ensembl_gene_id", "chromosome_name",
#                  "start_position", "end_position", "strand"),
#   filters = "ensembl_gene_id", values = ids_missing, mart = ensembl
# )

## ---- 4. Formatear igual que la tabla original: "chr:start-end(strand)" ----
annot$location_str <- paste0(
  annot$chromosome_name, ":", annot$start_position, "-", annot$end_position,
  "(", annot$strand, ")"
)

## ---- 5. Rellenar SOLO las filas que faltaban (no tocamos las que ya tenian) ----
match_idx <- match(deg_table$`Ensemble ID`, annot$ensembl_gene_id)
deg_table$`Chromosomal location`[missing_loc] <- ifelse(
  !is.na(match_idx[missing_loc]),
  annot$location_str[match_idx[missing_loc]],
  deg_table$`Chromosomal location`[missing_loc]   # se queda vacio si no se encontro
)

cat("Filas que SIGUEN sin localizacion tras la anotacion:",
    sum(is.na(deg_table$`Chromosomal location`) | trimws(deg_table$`Chromosomal location`) == ""),
    "\n")

## ---- 6. (Opcional) Genes con Ensemble ID = "None" (p.ej. MIR1-1HG-AS1) ----
## Estos no se pueden anotar por ID, solo se podrian intentar por nombre de
## simbolo (gene_name), que es mas propenso a ambiguedad. Descomenta si
## quieres intentarlo:
#
# no_id <- deg_table$Name[trimws(as.character(deg_table$`Ensemble ID`)) == "None"]
# genes_byname <- genes(edb, filter = GeneNameFilter(no_id))
# annot_byname <- data.frame(
#   external_gene_name = genes_byname$gene_name,
#   chromosome_name = as.character(seqnames(genes_byname)),
#   start_position = start(genes_byname),
#   end_position = end(genes_byname),
#   strand = ifelse(as.character(strand(genes_byname)) == "+", 1, -1)
# )
# annot_byname <- annot_byname[annot_byname$chromosome_name %in% standard_chr, ]
# annot_byname <- annot_byname[!duplicated(annot_byname$external_gene_name), ]
# annot_byname$location_str <- paste0(
#   annot_byname$chromosome_name, ":", annot_byname$start_position, "-",
#   annot_byname$end_position, "(", annot_byname$strand, ")"
# )
# idx_no_id <- deg_table$Name %in% annot_byname$external_gene_name &
#   trimws(as.character(deg_table$`Ensemble ID`)) == "None"
# deg_table$`Chromosomal location`[idx_no_id] <- annot_byname$location_str[
#   match(deg_table$Name[idx_no_id], annot_byname$external_gene_name)
# ]

## ---- 7. Guardar tabla anotada ----
write_xlsx(
  deg_table,
  "Limma_LaggingvsControl_Merged3EC_Ens_Des_sga--this one_lncRNAs&miR_only_ANOTADA.xlsx"
)
cat("Tabla anotada guardada.\n")

################################################################################
## Heatmap Lagging vs Control - genes ncRNA (lncRNA & miRNA)
## 3 pacientes (P1, P2, P3), pseudobulk por Patient x Condicion, centrado
## respecto a Control (igual filosofia que el heatmap RNAseq/ChIPseq: la
## media de referencia para el Log2FC sale de las columnas Control).
##
## Fuentes:
##   - Tabla limma: "Limma_LaggingvsControl_Merged3EC_Ens_Des_sga--this
##     one_lncRNAs&miR_only.xlsx" -> lista de genes de interes (columna Name)
##   - Objeto Seurat: "EC_3samples_afterNM_20250414.rds" -> metadata con
##     Patient, sample (control/lagging), Phase (G1/S/G2M), etc.
##
## Idea general:
##   1) Nos quedamos con los genes de la tabla (opcionalmente filtrados por
##      adj.P.Val).
##   2) Calculamos expresion normalizada PSEUDOBULK (media por celula dentro
##      de cada grupo Patient x Condicion) -> matriz genes x 6 columnas
##      (P1_control, P1_lagging, P2_control, P2_lagging, P3_control,
##      P3_lagging).
##   3) Centramos cada gen respecto a la media de las 3 columnas "_control"
##      (rowMeans de Control) -> Log2FC relativo a Control, igual que
##      hicimos con rldGFP como control en el script anterior.
##   4) Anotamos columnas por Patient y Condition, y opcionalmente por Phase
##      (como proporcion de celulas en G1/S/G2M en cada grupo, ya que Phase
##      es una variable por celula, no por gen).
################################################################################

## ---- 0. Paquetes ----
# install.packages(c("readxl","RColorBrewer"))
# if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
# BiocManager::install(c("ComplexHeatmap","circlize"))
# Seurat: install.packages("Seurat")

library(Seurat)
library(readxl)
library(ComplexHeatmap)
library(circlize)
library(RColorBrewer)

## ---- 1. Directorio y carga de datos ----
directory <- "~/LABMEMBERS/TSAIYING"      # <-- cambia esto
setwd(directory)

seu <- readRDS("EC_3samples_afterNM_20250414.rds")

deg_table <- read_excel(
  "Limma_LaggingvsControl_Merged3EC_Ens_Des_sga--this one_lncRNAs&miR_only.xlsx"
)

## ---- 2. Lista de genes de interes ----
# Limpieza defensiva: a veces read_excel arrastra espacios en los nombres de
# columna, o adj.P.Val se importa como texto (p.ej. si hay alguna celda
# vacia o con formato raro) y entonces "< 0.05" compara mal y te deja 0 filas.
colnames(deg_table) <- trimws(colnames(deg_table))
cat("Columnas de la tabla:", paste(colnames(deg_table), collapse = ", "), "\n")
cat("Filas totales en la tabla:", nrow(deg_table), "\n")

deg_table$adj.P.Val <- suppressWarnings(as.numeric(deg_table$adj.P.Val))
cat("NAs generados al forzar adj.P.Val a numerico:",
    sum(is.na(deg_table$adj.P.Val)), "de", nrow(deg_table), "\n")

# Nos quedamos SOLO con los genes significativos (adj.P.Val < 0.1). Ajusta
# el umbral aqui si quieres otro.
SIG_THRESHOLD <- 0.1
sig_lookup <- tapply(deg_table$adj.P.Val, deg_table$Name,
                      function(x) any(x < SIG_THRESHOLD, na.rm = TRUE))
genes_of_interest <- names(sig_lookup)[sig_lookup]
cat("Genes significativos (adj.P.Val <", SIG_THRESHOLD, "):",
    length(genes_of_interest), "\n")

## ---- 3. Comprobar que los genes estan en el objeto Seurat ----
# Revisa que assay tienes disponible y cual es el normalizado. Segun tu
# metadata (nCount_SCT/nFeature_SCT) parece que tienes SCTransform corrido;
# si tu assay normalizado se llama distinto, cambialo aqui.
# Assays(seu)   # <- descomenta para verlo en tu consola
DefaultAssay(seu) <- "SCT"

present <- genes_of_interest %in% rownames(seu)
cat(sum(present), "de", length(genes_of_interest),
    "genes de la tabla encontrados en el objeto Seurat\n")
if (any(!present)) {
  cat("No encontrados (revisa nombres/alias):\n")
  print(genes_of_interest[!present])
}
genes_of_interest <- genes_of_interest[present]

## ---- 4. Pseudobulk por Patient x Condicion ----
# Comprueba que las columnas de metadata se llaman igual que en tu head():
# seu$Patient (P1/P2/P3), seu$sample (control/lagging)
seu$group <- paste(seu$Patient, seu$sample, sep = "_")   # p.ej. "P1_control"

expr <- GetAssayData(seu, assay = "SCT", layer = "data")[genes_of_interest, , drop = FALSE]

groups <- sort(unique(seu$group))
pseudobulk <- sapply(groups, function(g) {
  cells <- colnames(seu)[seu$group == g]
  Matrix::rowMeans(expr[, cells, drop = FALSE])
})
rownames(pseudobulk) <- genes_of_interest
colnames(pseudobulk) <- groups

# Orden de columnas: por paciente, Control antes que Lagging
patients <- sort(unique(seu$Patient))
col_order <- as.vector(t(outer(patients, c("control", "lagging"), paste, sep = "_")))
col_order <- intersect(col_order, colnames(pseudobulk))
pseudobulk <- pseudobulk[, col_order, drop = FALSE]

## ---- 5. Log2FC centrado en Control ----
# La media de referencia sale de las 3 columnas "_control" (una por
# paciente), igual que antes usabamos rldGFP como control.
control_cols <- grep("_control$", colnames(pseudobulk), value = TRUE)
stopifnot(length(control_cols) > 0)

rld_mean <- rowMeans(pseudobulk[, control_cols, drop = FALSE], na.rm = TRUE)
LFC <- pseudobulk - rld_mean
LFCmatrix <- as.matrix(LFC)

cat("Rango Log2FC:", min(LFCmatrix, na.rm = TRUE), "-",
    max(LFCmatrix, na.rm = TRUE), "\n")

## ---- 6. Anotaciones de columna: Patient y Condition ----
ann_patient   <- sub("_(control|lagging)$", "", colnames(LFCmatrix))
ann_condition <- sub("^P[0-9]+_", "", colnames(LFCmatrix))

patient_colors <- setNames(
  brewer.pal(max(3, length(unique(ann_patient))), "Set2")[seq_along(unique(ann_patient))],
  sort(unique(ann_patient))
)
condition_colors <- c(control = "grey70", lagging = "firebrick")

ha_top <- HeatmapAnnotation(
  Patient   = ann_patient,
  Condition = ann_condition,
  col = list(Patient = patient_colors, Condition = condition_colors),
  annotation_name_side = "left"
)

## ---- 6b. (Opcional) Anotacion de Phase como proporcion de celulas por grupo ----
# Phase es una variable POR CELULA, no por gen, asi que no tiene sentido
# centrarla/promediarla como si fuese expresion. En su lugar, mostramos la
# proporcion de celulas en G1/S/G2M dentro de cada grupo Patient x Condicion
# como un barplot apilado debajo del heatmap. Comenta este bloque entero (y
# quita "bottom_annotation = ha_phase" en el Heatmap) si no lo quieres.
phase_levels <- c("G1", "S", "G2M")
phase_prop <- t(sapply(groups, function(g) {
  ph <- seu$Phase[seu$group == g]
  prop.table(table(factor(ph, levels = phase_levels)))
}))
phase_prop <- phase_prop[col_order, , drop = FALSE]

ha_phase <- HeatmapAnnotation(
  Phase = anno_barplot(
    phase_prop,
    gp = gpar(fill = c("#66c2a5", "#fc8d62", "#8da0cb")),
    bar_width = 0.8,
    height = unit(1.5, "cm")
  ),
  annotation_name_side = "left"
)

phase_legend <- Legend(
  labels = phase_levels,
  legend_gp = gpar(fill = c("#66c2a5", "#fc8d62", "#8da0cb")),
  title = "Phase"
)

## ---- 7. Heatmap ----
cols <- colorRamp2(c(-1, 0, 1), c("blue", "white", "red"))

hm <- Heatmap(
  LFCmatrix,
  name = "Log2FC\n(vs Control)",
  col = cols,
  cluster_columns = FALSE,     # mantenemos el orden Patient/Condition definido arriba
  cluster_rows = TRUE,
  show_row_dend = TRUE,
  show_row_names = TRUE,
  row_names_gp = gpar(fontsize = 6),
  top_annotation = ha_top,
  bottom_annotation = ha_phase,   # <- quita esta linea si no usas la anotacion de Phase
  column_title = "Lagging vs Control - ncRNA (lncRNA & miRNA)",
  heatmap_legend_param = list(at = c(-1, 0, 1))
)

pdf("heatmap_Lagging_vs_Control_ncRNA.pdf", width = 7, height = 12)
draw(hm, annotation_legend_list = list(phase_legend))
dev.off()

# SVG para poder editar la figura luego (Illustrator/Inkscape/etc.)
# Si tienes el paquete svglite instalado da mejor renderizado de texto que
# el svg() base; si no lo tienes, cae automaticamente al svg() de grDevices.
if (requireNamespace("svglite", quietly = TRUE)) {
  svglite::svglite("heatmap_Lagging_vs_Control_ncRNA.svg", width = 7, height = 12)
} else {
  svg("heatmap_Lagging_vs_Control_ncRNA.svg", width = 7, height = 12)
}
draw(hm, annotation_legend_list = list(phase_legend))
dev.off()

draw(hm, annotation_legend_list = list(phase_legend))   # tambien en pantalla / RStudio

################################################################################
## ---- 8. ALTERNATIVA: heatmap a nivel de CELULA INDIVIDUAL (single-cell) ----
## en vez de pseudobulk. Cada columna es una celula (no una media por grupo).
## Descomenta/ejecuta este bloque en vez del anterior si quieres esta version.
################################################################################

## Numero maximo de celulas por grupo Patient x Condicion a mostrar.
## Puesto a Inf -> se usan TODAS las celulas (sin submuestrear).
MAX_CELLS_PER_GROUP <- Inf

set.seed(1)
cells_keep <- unlist(lapply(groups, function(g) {
  cells_g <- colnames(seu)[seu$group == g]
  if (length(cells_g) > MAX_CELLS_PER_GROUP) {
    sample(cells_g, MAX_CELLS_PER_GROUP)
  } else {
    cells_g
  }
}))

expr_cells <- as.matrix(
  GetAssayData(seu, assay = "SCT", layer = "data")[genes_of_interest, cells_keep, drop = FALSE]
)

## Centrado: media por gen usando SOLO las celulas de Control.
## - Opcion A (control conjunto de los 3 pacientes, igual que en el pseudobulk):
control_cells_all <- colnames(seu)[seu$sample == "control" & colnames(seu) %in% cells_keep]
rld_mean_cells <- rowMeans(expr_cells[, control_cells_all, drop = FALSE], na.rm = TRUE)
## - Opcion B (cada paciente centrado contra SU PROPIO control): descomenta
##   esto en vez de lo de arriba si lo prefieres asi.
# rld_mean_cells <- sapply(seu$Patient[cells_keep], function(p) {
#   ctrl_p <- colnames(seu)[seu$Patient == p & seu$sample == "control" & colnames(seu) %in% cells_keep]
#   NA  # placeholder: para esta opcion habria que centrar columna a columna, no fila a fila -> pedir si se quiere
# })

LFC_cells <- expr_cells - rld_mean_cells

## Anotaciones por celula
ann_patient_cell   <- seu$Patient[cells_keep]
ann_condition_cell <- seu$sample[cells_keep]
ann_phase_cell     <- seu$Phase[cells_keep]

phase_colors <- c(G1 = "#66c2a5", S = "#fc8d62", G2M = "#8da0cb")

ha_top_cells <- HeatmapAnnotation(
  Patient   = ann_patient_cell,
  Condition = ann_condition_cell,
  Phase     = ann_phase_cell,
  col = list(Patient = patient_colors, Condition = condition_colors, Phase = phase_colors),
  annotation_name_side = "left"
)

hm_cells <- Heatmap(
  LFC_cells,
  name = "Log2FC\n(vs Control)",
  col = cols,
  cluster_columns = FALSE,
  column_split = factor(paste(ann_patient_cell, ann_condition_cell, sep = "_"), levels = col_order),
  cluster_row_slices = FALSE,
  cluster_rows = TRUE,
  show_row_dend = TRUE,
  show_row_names = TRUE,
  row_names_gp = gpar(fontsize = 6),
  show_column_names = FALSE,
  top_annotation = ha_top_cells,
  column_title_gp = gpar(fontsize = 8),
  column_title = "Lagging vs Control - ncRNA (single-cell, todas las celulas)",
  heatmap_legend_param = list(at = c(-1, 0, 1)),
  use_raster = TRUE,          # con miles de celulas, sin esto el PDF pesa muchisimo / tarda mucho
  raster_quality = 3
)

pdf("heatmap_Lagging_vs_Control_ncRNA_singlecell.pdf", width = 12, height = 12)
draw(hm_cells)
dev.off()

# SVG del single-cell. OJO: al llevar use_raster=TRUE el heatmap en si se
# incrusta como imagen rasterizada dentro del SVG (miles de celdas en SVG
# vectorial puro serian enormes e inmanejables); las anotaciones, dendrograma,
# textos y leyendas si quedan como elementos vectoriales editables.
if (requireNamespace("svglite", quietly = TRUE)) {
  svglite::svglite("heatmap_Lagging_vs_Control_ncRNA_singlecell.svg", width = 12, height = 12)
} else {
  svg("heatmap_Lagging_vs_Control_ncRNA_singlecell.svg", width = 12, height = 12)
}
draw(hm_cells)
dev.off()

draw(hm_cells)


###########################################################################################
## Author Maria Teresa Lopez Cascales
###########################################################################################
