library(sceasy)
library(reticulate)
loompy <- reticulate::import('loompy')

args = commandArgs(trailingOnly=TRUE)
data = args[1]
out = gsub(pattern = 'h5ad', replacement = 'rds', data)

sceasy::convertFormat(data, from="anndata", to="seurat",
        outFile=out)
