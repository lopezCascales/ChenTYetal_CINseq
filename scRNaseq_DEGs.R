
################################################################################
## Heatmap Lagging vs Control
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

## ---- 0b. Listas de genes especificas (NO dependen de la tabla limma) ----
# Genes elegidos a mano (vias metabolicas, receptores de glutamato, etc.),
# para los heatmaps de la seccion 9. Independientes de la lista de ncRNA
# significativos que se usa en el resto del script.
#
# OJO: corregi dos cosas respecto a lo que pasaste ->
#  - tenias "metab_down2" repetido dos veces: el segundo lo renombro "metab_down3"
#  - "glutamate" tenia un error de sintaxis (faltaba el c() y alguna comilla)
metab_down1 <- c("SCD", "FASN", "ACACA", "ACSL3", "ACSL5", "HSD17B12", "LTA4H",
                 "ABCC1", "ALDH3A2", "ACBD6", "PCCA", "CPT1A")

metab_down2 <- c("HSPA9", "SLC25A13", "GOT1", "ETFA", "COA1", "NDUFA10",
                 "CMC1", "SUCLG2", "NNT", "TUG1")

metab_down3 <- c("PKM", "HKDC1", "ENO1", "PGK1", "GPI", "NUP88", "NUP210",
                 "NUP98", "RANBP2")

glutamate <- c("SLC1A3", "GLUD1", "GLUD2", "GRIA1", "GRIA2", "GRIA3", "GRIA4",
               "GRIK1", "GRIK2", "GRIK3", "GRIK4", "GRIK5", "GRIN1", "GRIN2A",
               "GRIN2B", "GRIN2C", "GRIN2D", "GRIN3A", "GRIN3B", "GRM1", "GRM2",
               "GRM3", "GRM4", "GRM5", "GRM6", "GRM7", "GRM8", "SLC1A1",
               "SLC1A6", "SLC3A2", "SLC7A11", "SLC1A2", "SLC1A7", "GRID1", "GRID2")

immune <- c()

gene_lists <- list(
  metab_down1 = metab_down1,
  metab_down2 = metab_down2,
  metab_down3 = metab_down3,
  glutamate   = glutamate
)

## ---- 1. Directorio y carga de datos ----
directory <- "PON_AQUI_TU_RUTA"     # <-- cambia esto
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

# Orden de columnas: TODOS los Control juntos primero, luego TODOS los
# Lagging juntos (antes era por paciente: P1_control, P1_lagging, P2_control...)
patients <- sort(unique(seu$Patient))
col_order <- c(paste0(patients, "_control"), paste0(patients, "_lagging"))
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

## ---- 8b. Version 100% vectorial del single-cell (sin rasterizar) ----
## use_raster=TRUE hace que el cuerpo del heatmap sea una imagen y por eso NO
## se puede desagrupar celda a celda en Illustrator/Inkscape. Esta version
## desactiva el rasterizado para que cada celula sea un rectangulo vectorial
## independiente y editable.
## AVISO: con muchas celulas x genes esto puede generar un SVG MUY pesado
## (cientos de miles de rectangulos) y tardar bastante en abrirse/editarse.
## Si se hace inmanejable, reduce genes_of_interest o usa MAX_CELLS_PER_GROUP
## (seccion 8) en vez de Inf.
hm_cells_vector <- Heatmap(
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
  column_title = "Lagging vs Control - ncRNA (single-cell, vectorial)",
  heatmap_legend_param = list(at = c(-1, 0, 1)),
  use_raster = FALSE     # <- aqui esta la diferencia clave
)

if (requireNamespace("svglite", quietly = TRUE)) {
  svglite::svglite("heatmap_Lagging_vs_Control_ncRNA_singlecell_VECTOR.svg", width = 12, height = 12)
} else {
  svg("heatmap_Lagging_vs_Control_ncRNA_singlecell_VECTOR.svg", width = 12, height = 12)
}
draw(hm_cells_vector)
dev.off()

draw(hm_cells)

################################################################################
## ---- 9. HEATMAPS PARA LISTAS DE GENES ESPECIFICAS (no de la tabla limma) ----
## Genes elegidos a mano (vias metabolicas, glutamato, etc.), no filtrados
## por significancia. Reutiliza el mismo objeto Seurat, los mismos grupos
## Patient x Condicion (seccion 4) y la misma normalizacion (rowMeans de
## Control) que el heatmap principal.
################################################################################

## ---- 9.1 Listas de genes ----
# Definidas al principio del script (seccion 0b), justo despues de cargar
# los paquetes -> "gene_lists" ya esta disponible aqui.

## ---- 9.2 Funcion reutilizable: pseudobulk + heatmap para una lista de genes ----
# Usa el mismo "seu", "groups", "col_order", "control_cols", "patient_colors",
# "condition_colors" y "cols" (escala de color) ya definidos en las secciones
# 1-7. Si cambias el assay o el criterio de Control mas arriba, se hereda
# automaticamente aqui tambien.
plot_gene_list_heatmap <- function(genes, list_name, assay = "SCT") {

  present <- genes %in% rownames(seu)
  cat("\n[", list_name, "] ", sum(present), " de ", length(genes),
      " genes encontrados en el objeto Seurat\n", sep = "")
  if (any(!present)) {
    cat("  No encontrados:", paste(genes[!present], collapse = ", "), "\n")
  }
  genes_present <- genes[present]
  if (length(genes_present) == 0) {
    cat("  Ningun gen de esta lista esta en el objeto Seurat, se omite.\n")
    return(invisible(NULL))
  }

  ## Pseudobulk por Patient x Condicion (mismos grupos que el heatmap principal)
  expr_gl <- GetAssayData(seu, assay = assay, layer = "data")[genes_present, , drop = FALSE]
  pb_gl <- sapply(groups, function(g) {
    cells <- colnames(seu)[seu$group == g]
    Matrix::rowMeans(expr_gl[, cells, drop = FALSE])
  })
  rownames(pb_gl) <- genes_present
  colnames(pb_gl) <- groups
  pb_gl <- pb_gl[, col_order, drop = FALSE]

  ## Log2FC centrado en Control (rowMeans de las columnas "_control", igual
  ## criterio que en el heatmap principal)
  rld_mean_gl <- rowMeans(pb_gl[, control_cols, drop = FALSE], na.rm = TRUE)
  LFC_gl <- as.matrix(pb_gl - rld_mean_gl)

  ## Anotacion de columnas (reutilizando Patient/Condition ya calculados)
  ha_gl <- HeatmapAnnotation(
    Patient   = ann_patient,
    Condition = ann_condition,
    col = list(Patient = patient_colors, Condition = condition_colors),
    annotation_name_side = "left"
  )

  hm_gl <- Heatmap(
    LFC_gl,
    name = "Log2FC",
    col = cols,
    cluster_columns = FALSE,
    cluster_rows = TRUE,
    show_row_dend = TRUE,
    show_row_names = TRUE,
    row_names_gp = gpar(fontsize = 8),
    top_annotation = ha_gl,
    column_title = paste0("Lagging vs Control - ", list_name),
    heatmap_legend_param = list(at = c(-1, 0, 1))
  )

  pdf(paste0("heatmap_", list_name, ".pdf"), width = 6, height = max(4, 0.25 * length(genes_present)))
  draw(hm_gl)
  dev.off()

  if (requireNamespace("svglite", quietly = TRUE)) {
    svglite::svglite(paste0("heatmap_", list_name, ".svg"),
                      width = 6, height = max(4, 0.25 * length(genes_present)))
  } else {
    svg(paste0("heatmap_", list_name, ".svg"),
        width = 6, height = max(4, 0.25 * length(genes_present)))
  }
  draw(hm_gl)
  dev.off()

  draw(hm_gl)   # tambien en pantalla / RStudio
  invisible(hm_gl)
}

## ---- 9.3 Funcion auxiliar: centrado por paciente (cada paciente vs SU PROPIO control) ----
# En vez de restar la media de Control de los 3 pacientes juntos (pooled),
# aqui cada paciente se centra contra la media de SUS PROPIAS celulas
# Control. Esto elimina el "ruido" de que un paciente tenga una linea base
# distinta a los otros, y deja ver mejor el efecto real Lagging vs Control
# dentro de cada paciente.
center_by_patient <- function(expr_mat, patient_vec, sample_vec) {
  out <- expr_mat
  for (p in unique(patient_vec)) {
    idx_p    <- which(patient_vec == p)
    idx_ctrl <- which(patient_vec == p & sample_vec == "control")
    if (length(idx_ctrl) == 0) next   # si un paciente no tiene control, no se puede centrar
    mean_p <- rowMeans(expr_mat[, idx_ctrl, drop = FALSE], na.rm = TRUE)
    out[, idx_p] <- expr_mat[, idx_p] - mean_p
  }
  out
}

## ---- 9.4 Funcion: heatmap SINGLE-CELL para una lista de genes ----
# center_mode = "per_patient" (recomendado: cada paciente vs su propio
# control) o "pooled" (control de los 3 pacientes juntos, como el heatmap
# principal de la seccion 8).
#
# color_range = NULL -> la escala de color se auto-ajusta al rango real de
# los datos de ESTA lista de genes (evita que todo salga "lavado"/palido si
# tus log2FC reales son mucho mas pequenos que +/-1, como pasa con genes
# proteicos comparado con los ncRNA). Pon un numero fijo (p.ej. 1) si
# prefieres mantener la escala fija de siempre.
# color_range: SIEMPRE lo pones tu (numero fijo, ej. 1, 0.5, 2...). Ya NO se
# auto-ajusta al rango de los datos. Ajusta este numero segun el contraste
# que quieras: mas pequeno = mas contraste (satura antes a rojo/azul puro),
# mas grande = menos contraste (colores mas suaves).
plot_gene_list_heatmap_singlecell <- function(genes, list_name, assay = "SCT",
                                               center_mode = c("per_patient", "pooled"),
                                               color_range = 1) {
  center_mode <- match.arg(center_mode)

  present <- genes %in% rownames(seu)
  cat("\n[", list_name, " - single-cell, centrado:", center_mode, "] ",
      sum(present), " de ", length(genes),
      " genes encontrados en el objeto Seurat\n", sep = "")
  if (any(!present)) {
    cat("  No encontrados:", paste(genes[!present], collapse = ", "), "\n")
  }
  genes_present <- genes[present]
  if (length(genes_present) == 0) {
    cat("  Ningun gen de esta lista esta en el objeto Seurat, se omite.\n")
    return(invisible(NULL))
  }

  expr_gl_cells <- as.matrix(
    GetAssayData(seu, assay = assay, layer = "data")[genes_present, cells_keep, drop = FALSE]
  )

  if (center_mode == "per_patient") {
    LFC_gl_cells <- center_by_patient(expr_gl_cells, ann_patient_cell, ann_condition_cell)
  } else {
    rld_mean_gl_cells <- rowMeans(expr_gl_cells[, control_cells_all, drop = FALSE], na.rm = TRUE)
    LFC_gl_cells <- expr_gl_cells - rld_mean_gl_cells
  }

  ## Escala de color: SIEMPRE el valor que pases en color_range (sin auto-ajuste)
  max_abs <- 1.5
  cols_gl <- colorRamp2(c(-max_abs, 0, max_abs), c("blue", "white", "red"))
  cat("  Escala de color para", list_name, ": +/-", max_abs, "\n")

  hm_gl_cells <- Heatmap(
    LFC_gl_cells,
    name = "Log2FC\n(vs Control)",
    col = cols_gl,
    cluster_columns = FALSE,
    column_split = factor(paste(ann_patient_cell, ann_condition_cell, sep = "_"), levels = col_order),
    cluster_row_slices = FALSE,
    cluster_rows = TRUE,
    show_row_dend = TRUE,
    show_row_names = TRUE,
    row_names_gp = gpar(fontsize = 8),
    show_column_names = FALSE,
    top_annotation = ha_top_cells,
    column_title_gp = gpar(fontsize = 8),
    column_title = paste0("Lagging vs Control - ", list_name,
                           " (single-cell, ", center_mode, ")"),
    heatmap_legend_param = list(at = round(c(-max_abs, 0, max_abs), 2)),
    use_raster = TRUE,        # miles de celulas -> rasterizado para que el PDF no pese muchisimo
    raster_quality = 3
  )

  suffix <- paste0("_singlecell_", center_mode)
  pdf(paste0("heatmap_", list_name, suffix, ".pdf"),
      width = 10, height = max(4, 0.25 * length(genes_present)))
  draw(hm_gl_cells)
  dev.off()

  if (requireNamespace("svglite", quietly = TRUE)) {
    svglite::svglite(paste0("heatmap_", list_name, suffix, ".svg"),
                      width = 10, height = max(4, 0.25 * length(genes_present)))
  } else {
    svg(paste0("heatmap_", list_name, suffix, ".svg"),
        width = 10, height = max(4, 0.25 * length(genes_present)))
  }
  draw(hm_gl_cells)
  dev.off()

  draw(hm_gl_cells)   # tambien en pantalla / RStudio
  invisible(hm_gl_cells)
}

## ---- 9.5 Generar AMBAS versiones (pseudobulk + single-cell per_patient) por lista ----
# Ajusta aqui el contraste (color_range) de cada lista a mano. Prueba
# distintos valores y mira el resultado -> mas pequeno = mas contraste.
custom_contrast <- c(metab_down1 = 1.5, metab_down2 = 1.5, metab_down3 = 1.5, glutamate = 1)

for (nm in names(gene_lists)) {
  plot_gene_list_heatmap(gene_lists[[nm]], nm)
  plot_gene_list_heatmap_singlecell(gene_lists[[nm]], nm,
                                     center_mode = "per_patient",
                                     color_range = custom_contrast[[nm]])
}

################################################################################
## ---- 10. LOG2FC "REALES" (no solo el color del heatmap) para las listas ----
## El heatmap solo muestra el gen centrado respecto a la media de Control
## (util para ver el patron visual), pero eso NO es un log2FC de un test
## estadistico. Aqui se calculan los log2FC de verdad, de dos formas:
##  10a) Descriptivo/rapido: log2FC = media(Lagging) - media(Control) del
##       pseudobulk que ya tenemos calculado (sin p-valor).
##  10b) Estadistico: Seurat::FindMarkers (Lagging vs Control), con su p-valor
##       ajustado -> esta es la forma "correcta" de confirmar que un gen esta
##       significativamente down/up-regulado.
################################################################################

## ---- 10a. Log2FC descriptivo desde el pseudobulk (rapido, sin p-valor) ----
get_logFC_descriptive <- function(genes, list_name) {
  genes_present <- intersect(genes, rownames(seu))
  if (length(genes_present) == 0) return(NULL)

  expr_gl <- GetAssayData(seu, assay = "SCT", layer = "data")[genes_present, , drop = FALSE]
  pb_gl <- sapply(groups, function(g) {
    cells <- colnames(seu)[seu$group == g]
    Matrix::rowMeans(expr_gl[, cells, drop = FALSE])
  })
  rownames(pb_gl) <- genes_present
  colnames(pb_gl) <- groups

  ctrl_cols <- grep("_control$", colnames(pb_gl), value = TRUE)
  lag_cols  <- grep("_lagging$", colnames(pb_gl), value = TRUE)

  data.frame(
    gene_list = list_name,
    gene = genes_present,
    mean_control = rowMeans(pb_gl[, ctrl_cols, drop = FALSE]),
    mean_lagging = rowMeans(pb_gl[, lag_cols, drop = FALSE]),
    log2FC_descriptivo = rowMeans(pb_gl[, lag_cols, drop = FALSE]) - rowMeans(pb_gl[, ctrl_cols, drop = FALSE]),
    row.names = NULL
  )
}

logFC_descriptivo <- do.call(rbind, lapply(names(gene_lists), function(nm) {
  get_logFC_descriptive(gene_lists[[nm]], nm)
}))

write.csv(logFC_descriptivo, "logFC_descriptivo_gene_lists.csv", row.names = FALSE)
print(logFC_descriptivo[order(logFC_descriptivo$log2FC_descriptivo), ])

## ---- 10b. Log2FC estadistico (Seurat::FindMarkers, Lagging vs Control) ----
# ident.1 = "lagging" -> log2FC positivo = sube en Lagging; negativo = baja en
# Lagging (downregulado), que es justo lo que quieres confirmar.
#
# PrepSCTFindMarkers() es el paso recomendado por Seurat antes de usar
# FindMarkers sobre el assay SCT cuando los grupos vienen de muestras/objetos
# distintos (recalibra los parametros de SCT para que la comparacion sea
# valida entre pacientes).
DefaultAssay(seu) <- "SCT"
seu <- PrepSCTFindMarkers(seu)   # puede tardar un poco la primera vez

get_logFC_statistic <- function(genes, list_name) {
  genes_present <- intersect(genes, rownames(seu))
  if (length(genes_present) == 0) {
    cat("[", list_name, "] Ningun gen presente, se omite.\n")
    return(NULL)
  }
  res <- FindMarkers(
    seu,
    ident.1 = "lagging",
    ident.2 = "control",
    group.by = "sample",
    features = genes_present,
    assay = "SCT",
    logfc.threshold = 0,   # sin umbral, queremos el valor real aunque sea pequeno
    min.pct = 0
  )
  res$gene <- rownames(res)
  res$gene_list <- list_name
  res[, c("gene_list", "gene", "avg_log2FC", "pct.1", "pct.2", "p_val", "p_val_adj")]
}

logFC_estadistico <- do.call(rbind, lapply(names(gene_lists), function(nm) {
  get_logFC_statistic(gene_lists[[nm]], nm)
}))
rownames(logFC_estadistico) <- NULL

write.csv(logFC_estadistico, "logFC_estadistico_gene_lists.csv", row.names = FALSE)
print(logFC_estadistico[order(logFC_estadistico$avg_log2FC), ])



#############################################################################
## ---- 11. HEATMAP SINGLE-CELL: IFN signaling / MHCI reactome / Both --------
## Genes de interes clasificados por via:
##   - IFN signaling (21 genes)
##   - MHCI reactome (21 genes)
##   - Both (1 gen: UBE2N)
##
## Misma logica que seccion 8/9: single-cell, centrado per_patient,
## column_split por Patient x Condition, use_raster=TRUE.
## Salida: PDF + SVG
################################################################################

## ---- 11.1 Definir genes y categorias ----------------------------------------
ifn_mhci_genes <- data.frame(
  gene = c(
    # IFN signaling
    "HUWE1","NEDD4L","CUL3","ZNRF2","SH3RF1","ANAPC5","HECTD1",
    "SMURF1","BTBD1","HERC1","FBXO21","SMURF2","UBE2E3","TAPBP",
    "WWP1","FBXW8","CUL5","KLHL42","UBE2K","FBXW4","UBA6",
    # Both
    "UBE2N",
    # MHCI reactome
    "JAK1","PTPN11","EIF4G3","FLNB","NUP88","NUP210","NUP35",
    "NUP155","NUP98","RPS3","RPS4X","RPSA","EIF3H","EIF3A",
    "MAVS","PTPN2","FANCL","ILF3","NPM1","DHX9","CD44"
  ),
  pathway = c(
    rep("IFN signaling", 21),
    "Both",
    rep("MHCI reactome", 21)
  ),
  stringsAsFactors = FALSE
)

cat("Total genes section 11:", nrow(ifn_mhci_genes), "\n")
cat("IFN signaling:", sum(ifn_mhci_genes$pathway=="IFN signaling"), "\n")
cat("MHCI reactome:", sum(ifn_mhci_genes$pathway=="MHCI reactome"), "\n")
cat("Both:         ", sum(ifn_mhci_genes$pathway=="Both"), "\n")
# Total genes section 11: 43 
# IFN signaling: 21 
# MHCI reactome: 21 
# Both:          1 


## ---- 11.2 Verificar presencia en objeto Seurat ------------------------------
DefaultAssay(seu) <- "SCT"

present_11 <- ifn_mhci_genes$gene %in% rownames(seu)
cat(sum(present_11), "de", nrow(ifn_mhci_genes), "genes encontrados en el objeto Seurat\n")
if (any(!present_11)) {
  cat("No encontrados:\n")
  print(ifn_mhci_genes$gene[!present_11])
}

ifn_mhci_filt <- ifn_mhci_genes[present_11, ]
genes_11 <- ifn_mhci_filt$gene

## ---- 11.3 Extraer expresion y centrar per_patient ---------------------------
# Reutiliza cells_keep, ann_patient_cell, ann_condition_cell, ha_top_cells,
# col_order definidos en la seccion 8. Si has reiniciado la sesion tendras
# que correr el bloque de la seccion 8 primero (hasta cells_keep incluido).

expr_11 <- as.matrix(
  GetAssayData(seu, assay="SCT", layer="data")[genes_11, cells_keep, drop=FALSE]
)

# centrado per_patient (cada paciente vs su propio control)
LFC_11 <- center_by_patient(expr_11, ann_patient_cell, ann_condition_cell)

cat("Rango LFC_11:", round(min(LFC_11, na.rm=TRUE), 3),
    "-", round(max(LFC_11, na.rm=TRUE), 3), "\n")

## ---- 11.4 Anotacion de filas por via ----------------------------------------
pathway_colors <- c(
  "IFN signaling" = "#E41A1C",
  "MHCI reactome" = "#377EB8",
  "Both"          = "#4DAF4A"
)

# orden de filas: IFN signaling primero, Both, MHCI reactome
row_split_11 <- factor(ifn_mhci_filt$pathway,
                       levels=c("IFN signaling","Both","MHCI reactome"))

ha_row_11 <- rowAnnotation(
  Pathway = row_split_11,
  col = list(Pathway = pathway_colors),
  show_annotation_name = TRUE,
  annotation_name_side = "top",
  width = unit(3, "mm")
)

Rango LFC_11: -3.029 - 2.139 


## ---- 11.5 Escala de color ---------------------------------------------------
max_abs_11 <- 1
cols_11 <- colorRamp2(c(-max_abs_11, 0, max_abs_11), c("blue","white","red"))

## ---- 11.6 Heatmap -----------------------------------------------------------
hm_11 <- Heatmap(
  LFC_11,
  name = "Log2FC\n(vs Control)",
  col  = cols_11,
  
  # columnas
  cluster_columns  = FALSE,
  column_split     = factor(
    paste(ann_patient_cell, ann_condition_cell, sep="_"),
    levels = col_order
  ),
  show_column_names = FALSE,
  column_title_gp   = gpar(fontsize=8),
  
  # filas
  cluster_rows       = TRUE,
  cluster_row_slices = FALSE,   # respeta el orden IFN / Both / MHCI
  row_split          = row_split_11,
  show_row_dend      = TRUE,
  show_row_names     = TRUE,
  row_names_gp       = gpar(fontsize=7),
  row_title_gp       = gpar(fontsize=9, fontface="bold"),
  
  # anotaciones
  top_annotation   = ha_top_cells,   # Patient / Condition / Phase (de seccion 8)
  right_annotation = ha_row_11,
  
  column_title = "Lagging vs Control - IFN signaling & MHCI reactome (single-cell, per-patient)",
  heatmap_legend_param = list(at=c(-max_abs_11, 0, max_abs_11)),
  use_raster    = TRUE,
  raster_quality = 3
)

## ---- 11.7 Guardar PDF + SVG -------------------------------------------------
pdf("heatmap_IFN_MHCI_singlecell_per_patient.pdf", width=12, height=7)
draw(hm_11)
dev.off()
cat("Saved: heatmap_IFN_MHCI_singlecell_per_patient.pdf\n")

if (requireNamespace("svglite", quietly=TRUE)) {
  svglite::svglite("heatmap_IFN_MHCI_singlecell_per_patient.svg", width=12, height=7)
} else {
  svg("heatmap_IFN_MHCI_singlecell_per_patient.svg", width=12, height=7)
}
draw(hm_11)
dev.off()
cat("Saved: heatmap_IFN_MHCI_singlecell_per_patient.svg\n")

draw(hm_11)   # en pantalla / RStudio

## ---- 11.8 (Opcional) version 100% vectorial ---------------------------------
# Util si quieres editar celda a celda en Illustrator/Inkscape.
# Con ~43 genes x n_celulas puede ser manejable, pero revisa el tamano del SVG.
hm_11_vector <- Heatmap(
  LFC_11,
  name = "Log2FC\n(vs Control)",
  col  = cols_11,
  cluster_columns   = FALSE,
  column_split      = factor(
    paste(ann_patient_cell, ann_condition_cell, sep="_"),
    levels = col_order
  ),
  show_column_names = FALSE,
  column_title_gp   = gpar(fontsize=8),
  cluster_rows       = TRUE,
  cluster_row_slices = FALSE,
  row_split          = row_split_11,
  show_row_dend      = TRUE,
  show_row_names     = TRUE,
  row_names_gp       = gpar(fontsize=7),
  row_title_gp       = gpar(fontsize=9, fontface="bold"),
  top_annotation     = ha_top_cells,
  right_annotation   = ha_row_11,
  column_title = "Lagging vs Control - IFN signaling & MHCI reactome (vectorial)",
  heatmap_legend_param = list(at=c(-max_abs_11, 0, max_abs_11)),
  use_raster = FALSE   # vectorial: cada celda es un rectangulo editable
)

if (requireNamespace("svglite", quietly=TRUE)) {
  svglite::svglite("heatmap_IFN_MHCI_singlecell_per_patient_VECTOR.svg", width=12, height=7)
} else {
  svg("heatmap_IFN_MHCI_singlecell_per_patient_VECTOR.svg", width=12, height=7)
}
draw(hm_11_vector)
dev.off()
cat("Saved: heatmap_IFN_MHCI_singlecell_per_patient_VECTOR.svg\n")

tiff("heatmap_IFN_MHCI_singlecell_per_patient.tiff",
     width=12, height=7, units="in", res=300, compression="lzw")
draw(hm_11)
dev.off()
cat("Saved: heatmap_IFN_MHCI_singlecell_per_patient.tiff\n")
