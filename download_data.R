data_dir <- "data"
if (!dir.exists(data_dir)) dir.create(data_dir)

data_url <- "https://raw.githubusercontent.com/uiuc-cse/data-fa14/gh-pages/data/iris.csv"
dest_file <- file.path(data_dir, "iris.csv")

download.file(data_url, destfile = dest_file, method = "auto")

cat("Downloaded dataset to", dest_file, "\n")
