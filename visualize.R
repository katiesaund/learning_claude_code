data_file <- file.path("data", "iris.csv")
iris_data <- read.csv(data_file)

output_dir <- "output"
if (!dir.exists(output_dir)) dir.create(output_dir)

species_colors <- c(setosa = "#1b9e77", versicolor = "#d95f02", virginica = "#7570b3")

png(file.path(output_dir, "iris_scatterplot.png"), width = 800, height = 600)

plot(
  iris_data$sepal_length, iris_data$petal_length,
  col = species_colors[iris_data$species],
  pch = 19,
  xlab = "Sepal Length (cm)",
  ylab = "Petal Length (cm)",
  main = "Iris: Sepal Length vs Petal Length"
)
legend("topleft", legend = names(species_colors), col = species_colors, pch = 19)

dev.off()

cat("Plot saved to", file.path(output_dir, "iris_scatterplot.png"), "\n")
