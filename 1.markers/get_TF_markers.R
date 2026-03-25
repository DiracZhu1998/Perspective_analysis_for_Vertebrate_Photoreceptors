suppressMessages(suppressWarnings(library(Seurat)))
suppressMessages(suppressWarnings(library(future)))
suppressMessages(suppressWarnings(library(dplyr)))
### Get the parameters
parser = argparse::ArgumentParser(description="Find markers with Seurat")
parser$add_argument('-I','--input', help='input marker list')
parser$add_argument('-T','--tf', help='input tf prediction')
parser$add_argument('-O','--out', help='input output filename prefix')
args = parser$parse_args()

markers <- read.delim(args$input, header = T)
TFs <- read.delim(args$tf, header = T)
TFs <- TFs[TFs$prediction == 'True', 'sequence_ID']
markers <- markers[markers$gene %in% TFs, ]

write.table(x = markers, file = paste0(args$out, '.TF_markers.txt'), sep = "\t", quote = F, row.names = F, col.names = T)

