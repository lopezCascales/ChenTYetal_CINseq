---
title: "Untitled"
output: html_document
date: "2024-09-17"
author: Pin Rui Su
---

```{r setup, include=FALSE}
library(dplyr)
library(stringr)
library(ggplot2)
library(readxl)
library(writexl)
library(patchwork)
# library(rstatix)
library(ggpubr)
```

# Load files
```{r}
MNtbl <- read_excel(r"(\\store.erasmusmc.nl\department\bmw\chien_data\Lab\Data_and_Analysis\TingChun_Chou_Jason\ExperimentData\TCC309_UFO2_HNA_040_20240912_ECB1038_add_L-glutamic\MN_detection\plot_v2.xlsx)", range = "G1:I33")

```

# Plot
```{r}
ggpaired(MNtbl, x = "Time", y = "Ratio", 
         ylab = "Weight", xlab = "Groups")
  
```

```{r fig.width = 3.5, fig.height = 3}
MNtbl[MNtbl$Time %in% c("Before", "Day 1", "Day 3"), ] %>%
  ggplot(aes(x = Time, y = Ratio, fill = Time)) +
  geom_boxplot(width = 0.6, outliers = FALSE, show.legend = FALSE) +
  scale_fill_manual(values = alpha(c("grey80", "grey50", "grey30"), .8)) + 
  
  geom_line(aes(group = ROI), color = alpha("black", .2), linewidth = 1) +
  geom_jitter(, shape = 16, size = 3, alpha = 0.2, position = position_jitter(0)) +
  
  labs(x = NULL, y = "Micronuclei ratio") +
  theme_classic() +
  theme(legend.position = "none") + 
  theme(axis.text.x = element_text(size = 12),
        axis.title.y = element_text(size = 12)) +
  stat_compare_means(comparisons = list(c("Before", "Day 1"), c("Before", "Day 3")), method = "t.test", paired = TRUE, step.increase = 0.1, vjust = 0.1, tip.length = 0, label = "p.signif")

ggsave("boxplot_bf,D1,D3.svg")
```
