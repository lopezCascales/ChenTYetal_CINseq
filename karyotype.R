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
## Ideograma / cariotipo con la localizacion cromosomica de los ncRNA
## significativos (Lagging vs Control), estilo "Sign_LncRNA_Ensembl_Karyotype":
## un triangulo por gen en su posicion cromosomica, rojo si sube en Lagging
## (logFC > 0) y azul si baja (logFC < 0).
##
## Usa el paquete karyoploteR (Bioconductor), que es el que genera este tipo
## de figura de ideograma + marcadores.
##
## Fuente: misma tabla de limma que en los scripts anteriores
## ("Limma_LaggingvsControl_Merged3EC_Ens_Des_sga--this
## one_lncRNAs&miR_only.xlsx"), usando la columna "Chromosomal location"
## (formato "17:72221072-72640472(-1)") para saber donde pintar cada gen.
################################################################################

## ---- 0. Paquetes ----
# if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
# BiocManager::install(c("karyoploteR", "regioneR"))
# install.packages("readxl")

library(readxl)
library(karyoploteR)
library(regioneR)

## ---- 1. Directorio y lectura de la tabla ----
directory <- "~/LABMEMBERS/TSAIYING"    # <-- cambia esto
setwd(directory)

deg_table <- read_excel(
  "Limma_LaggingvsControl_Merged3EC_Ens_Des_sga--this one_lncRNAs&miR_only.xlsx"
)
colnames(deg_table) <- trimws(colnames(deg_table))
deg_table$adj.P.Val <- suppressWarnings(as.numeric(deg_table$adj.P.Val))

## ---- 2. Filtrar por significancia (mismo umbral que en el heatmap) ----
SIG_THRESHOLD <- 0.1
deg_sig <- subset(deg_table, adj.P.Val < SIG_THRESHOLD)
cat("Genes significativos (adj.P.Val <", SIG_THRESHOLD, "):", nrow(deg_sig), "\n")

## ---- 3. Parsear la columna "Chromosomal location" ----
# Formato esperado: "17:72221072-72640472(-1)"  ->  chr : start - end (strand)
# Muchos genes (sobre todo miRNAs pequenos, y filas de MALAT1/NEAT1 etc. en tu
# tabla) tienen esta columna vacia -> los descartamos porque no se pueden
# ubicar en el ideograma.
loc_col <- deg_sig$`Chromosomal location`
loc_col <- trimws(as.character(loc_col))

parsed <- regmatches(
  loc_col,
  regexec("^([0-9XYMT]+):([0-9]+)-([0-9]+)\\(([+-]?1?)\\)$", loc_col)
)
has_location <- lengths(parsed) == 5

cat(sum(!has_location), "de", nrow(deg_sig),
    "genes significativos SIN localizacion cromosomica (se excluyen del ideograma)\n")

deg_loc <- deg_sig[has_location, ]
parsed  <- parsed[has_location]

chr   <- paste0("chr", sapply(parsed, `[`, 2))
start <- as.numeric(sapply(parsed, `[`, 3))
end   <- as.numeric(sapply(parsed, `[`, 4))

## ---- 4. Construir el GRanges con color segun direccion del cambio ----
gr <- GRanges(
  seqnames = chr,
  ranges   = IRanges(start = start, end = end)
)
gr$label <- deg_loc$Name
gr$logFC <- suppressWarnings(as.numeric(deg_loc$logFC))
gr$col   <- ifelse(gr$logFC > 0, "red", "blue")   # rojo = up en Lagging, azul = down

cat("NAs generados al forzar logFC a numerico:", sum(is.na(gr$logFC)), "de", length(gr), "\n")
if (any(is.na(gr$logFC))) {
  gr <- gr[!is.na(gr$logFC)]   # sin logFC numerico no se puede colorear/plotear
  cat("Genes eliminados por logFC no numerico. Quedan:", length(gr), "\n")
}

cat("Up (rojo):", sum(gr$col == "red"), " | Down (azul):", sum(gr$col == "blue"), "\n")

## ---- 5. Ideograma ----
# Cambia el genoma si tu anotacion es hg19 en vez de hg38.
GENOME <- "hg38"

## Parametros de plot con mas margen arriba, para que quepan los nombres de
## gen sin cortarse (el valor por defecto es demasiado justo con muchas
## etiquetas). Sube "topmargin" si siguen cortandose, bajalo si ves demasiado
## hueco en blanco arriba.
pp <- getDefaultPlotParams(plot.type = 2)
pp$topmargin <- 450

pdf("karyotype_ncRNA_significativos.pdf", width = 10, height = 8)
kp <- plotKaryotype(genome = GENOME, plot.type = 2, plot.params = pp)
kpPlotMarkers(
  kp,
  data = gr,
  labels = gr$label,           # <- nombres de gen (antes labels = "")
  text.orientation = "vertical",
  line.color = gr$col,
  label.color = gr$col,
  marker.parts = c(0.7, 0.1, 0.2),
  cex = 0.5
)
dev.off()

# Version SVG (editable en Illustrator/Inkscape)
if (requireNamespace("svglite", quietly = TRUE)) {
  svglite::svglite("karyotype_ncRNA_significativos.svg", width = 10, height = 8)
} else {
  svg("karyotype_ncRNA_significativos.svg", width = 10, height = 8)
}
kp <- plotKaryotype(genome = GENOME, plot.type = 2, plot.params = pp)
kpPlotMarkers(
  kp,
  data = gr,
  labels = gr$label,
  text.orientation = "vertical",
  line.color = gr$col,
  label.color = gr$col,
  marker.parts = c(0.7, 0.1, 0.2),
  cex = 0.5
)
dev.off()

## Tambien en pantalla / RStudio
kp <- plotKaryotype(genome = GENOME, plot.type = 2, plot.params = pp)
kpPlotMarkers(
  kp,
  data = gr,
  labels = gr$label,
  text.orientation = "vertical",
  line.color = gr$col,
  label.color = gr$col,
  marker.parts = c(0.7, 0.1, 0.2),
  cex = 0.5
)

################################################################################
## ---- 7. FIGURA ALTERNATIVA: log2FC por posicion, un panel por cromosoma ----
## Estilo "Manhattan" -> arriba de cada ideograma, un scatter de log2FC segun
## la posicion del gen en el cromosoma. El tamano del punto es proporcional
## a |logFC| (los cambios mas grandes se ven mas gordos), como en tu imagen
## de referencia.
################################################################################

## Usamos TODOS los cromosomas que tengan al menos un gen significativo
chrs_to_plot <- sort(unique(as.character(seqnames(gr))))
# Orden "natural" (chr1, chr2, ..., chrX, chrY) en vez de alfabetico:
chr_num <- suppressWarnings(as.numeric(sub("^chr", "", chrs_to_plot)))
chrs_to_plot <- chrs_to_plot[order(ifelse(is.na(chr_num), Inf, chr_num), chrs_to_plot)]

fc.ymax <- ceiling(max(abs(gr$logFC), na.rm = TRUE))
fc.ymin <- -fc.ymax

## Tamano de punto proporcional a |logFC| (ajusta el rango 0.4-2 a tu gusto)
cex_range <- c(0.4, 2)
pt_cex <- scales_rescale <- function(x, to = cex_range) {
  rng <- range(x, na.rm = TRUE)
  if (diff(rng) == 0) return(rep(mean(to), length(x)))
  to[1] + (x - rng[1]) * diff(to) / diff(rng)
}
gr$cex <- pt_cex(abs(gr$logFC))

n_chr <- length(chrs_to_plot)

pdf("logFC_por_cromosoma_ncRNA_significativos.pdf", width = 10, height = 1.6 * n_chr)
par(mfrow = c(n_chr, 1), mar = c(0.5, 4, 1, 1))
for (chr_i in chrs_to_plot) {
  gr_chr <- gr[seqnames(gr) == chr_i]
  kp <- plotKaryotype(genome = GENOME, chromosomes = chr_i, plot.type = 1,
                       cex = 0.7, main = NULL)
  kpDataBackground(kp, data.panel = 1, r0 = 0, r1 = 1)
  kpAxis(kp, ymin = fc.ymin, ymax = fc.ymax, r0 = 0, r1 = 1, cex = 0.5)
  kpAbline(kp, h = 0, ymin = fc.ymin, ymax = fc.ymax, r0 = 0, r1 = 1,
            col = "grey70", lty = 2)
  kpPoints(
    kp, data = gr_chr, y = gr_chr$logFC,
    ymin = fc.ymin, ymax = fc.ymax, r0 = 0, r1 = 1,
    col = gr_chr$col, cex = gr_chr$cex, pch = 16
  )
  kpAddLabels(kp, labels = "log2FC", srt = 90, pos = 1, label.margin = 0.04,
              ymax = fc.ymax, ymin = fc.ymin, cex = 0.6)
}
dev.off()

# Version SVG
if (requireNamespace("svglite", quietly = TRUE)) {
  svglite::svglite("logFC_por_cromosoma_ncRNA_significativos.svg", width = 10, height = 1.6 * n_chr)
} else {
  svg("logFC_por_cromosoma_ncRNA_significativos.svg", width = 10, height = 1.6 * n_chr)
}
par(mfrow = c(n_chr, 1), mar = c(0.5, 4, 1, 1))
for (chr_i in chrs_to_plot) {
  gr_chr <- gr[seqnames(gr) == chr_i]
  kp <- plotKaryotype(genome = GENOME, chromosomes = chr_i, plot.type = 1,
                       cex = 0.7, main = NULL)
  kpDataBackground(kp, data.panel = 1, r0 = 0, r1 = 1)
  kpAxis(kp, ymin = fc.ymin, ymax = fc.ymax, r0 = 0, r1 = 1, cex = 0.5)
  kpAbline(kp, h = 0, ymin = fc.ymin, ymax = fc.ymax, r0 = 0, r1 = 1,
            col = "grey70", lty = 2)
  kpPoints(
    kp, data = gr_chr, y = gr_chr$logFC,
    ymin = fc.ymin, ymax = fc.ymax, r0 = 0, r1 = 1,
    col = gr_chr$col, cex = gr_chr$cex, pch = 16
  )
  kpAddLabels(kp, labels = "log2FC", srt = 90, pos = 1, label.margin = 0.04,
              ymax = fc.ymax, ymin = fc.ymin, cex = 0.6)
}
dev.off()
par(mfrow = c(1, 1))   # restaurar layout normal

## ---- 8. (Opcional) Ideograma principal SIN etiquetas, solo triangulos ----
# Si con muchos genes las etiquetas del ideograma (seccion 5) se amontonan
# demasiado y prefieres la version limpia de antes (solo marcas de color,
# sin texto), usa esto en vez de esa seccion:
#
# kp <- plotKaryotype(genome = GENOME, plot.type = 2)
# kpPlotMarkers(
#   kp, data = gr, labels = "",
#   line.color = gr$col, label.color = gr$col,
#   marker.parts = c(0.8, 0.1, 0.1), cex = 0.6
# )
