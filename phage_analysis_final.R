
# BIO 393 Final Project
# Comparing Cluster A and Cluster C Mycobacteriophages
# R Analysis and Visualization

# STEP 1: Import the dataset created using Python
phages <- read.csv("data/phage_analysis_20.csv")

# STEP 2: Verify the dataset
print("Number of phages:")
print(nrow(phages))

print("Phages in each cluster:")
print(table(phages$cluster))

# Stop the script if the dataset is incomplete
stopifnot(nrow(phages) == 20)
stopifnot(all(table(phages$cluster) == 10))

# STEP 3: Create a folder for our graphs
dir.create("figures", showWarnings = FALSE)

print("Dataset verified successfully!")


# STEP 4: Calculate average genomic features by cluster

cluster_means <- aggregate(
  cbind(genome_length, gc_percent, trna_count, trna_density) ~ cluster,
  data = phages,
  FUN = mean
)

print("Average genomic features:")
print(cluster_means)


# STEP 5: Calculate median tRNA density by cluster

cluster_medians <- aggregate(
  trna_density ~ cluster,
  data = phages,
  FUN = median
)

print("Median tRNA density:")
print(cluster_medians)


# STEP 6: Save our summary statistics as CSV files

write.csv(
  cluster_means,
  "data/cluster_means.csv",
  row.names = FALSE
)

write.csv(
  cluster_medians,
  "data/cluster_medians.csv",
  row.names = FALSE
)

print("Summary statistics saved successfully!")


# STEP 7: Create a reusable function for boxplots

save_boxplot <- function(feature, title, y_label, filename) {
  
  # Open a PDF file
  pdf(file.path("figures", filename), width = 8, height = 6)
  
  # Select the genomic measurement
  values <- phages[[feature]]
  
  # Create the boxplot
  boxplot(
    values ~ phages$cluster,
    main = title,
    xlab = "Phage Cluster",
    ylab = y_label,
    outline = FALSE
  )
  
  # Add individual phage measurements
  set.seed(393)
  
  stripchart(
    values ~ phages$cluster,
    vertical = TRUE,
    method = "jitter",
    pch = 16,
    add = TRUE
  )
  
  # Close and save the PDF
  dev.off()
}


# STEP 8: Generate three boxplots

save_boxplot(
  "trna_density",
  "tRNA Density in Mycobacteriophages",
  "tRNA Genes per 100,000 bp",
  "trna_density_boxplot.pdf"
)

save_boxplot(
  "genome_length",
  "Genome Length in Mycobacteriophages",
  "Genome Length (base pairs)",
  "genome_length_boxplot.pdf"
)

save_boxplot(
  "gc_percent",
  "GC Content in Mycobacteriophages",
  "GC Content (%)",
  "gc_content_boxplot.pdf"
)


# STEP 9: Generate the scatterplot

pdf(
  "figures/genome_trna_scatterplot.pdf",
  width = 8,
  height = 6
)

# Assign a color to each cluster
point_colors <- ifelse(
  phages$cluster == "A",
  "steelblue",
  "darkorange"
)

plot(
  phages$genome_length,
  phages$trna_count,
  col = point_colors,
  pch = 19,
  main = "Genome Length vs. tRNA Gene Count",
  xlab = "Genome Length (base pairs)",
  ylab = "Number of tRNA Genes"
)

legend(
  "topleft",
  legend = c("Cluster A", "Cluster C"),
  col = c("steelblue", "darkorange"),
  pch = 19
)

dev.off()


# STEP 10: Verify that all figures were created

figure_files <- c(
  "trna_density_boxplot.pdf",
  "genome_length_boxplot.pdf",
  "gc_content_boxplot.pdf",
  "genome_trna_scatterplot.pdf"
)

stopifnot(
  all(file.exists(file.path("figures", figure_files)))
)

print("All four figures generated successfully!")
