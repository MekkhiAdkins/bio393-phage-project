# Comparative Genomics of Cluster A and Cluster C Mycobacteriophages

**BIO 393 — Introduction to Bioinformatics**

## Project Overview

This project compares genomic features of Cluster A and Cluster C mycobacteriophages, which are viruses that infect bacteria in the genus *Mycobacterium*.

The goal is to investigate differences in genome length, GC content, and the number of genes encoding transfer RNA (tRNA).

## Research Question

Do Cluster C mycobacteriophages contain more annotated tRNA genes relative to their genome length than Cluster A mycobacteriophages?

## Biological Significance

tRNAs are involved in protein synthesis. Some bacteriophages encode their own tRNA genes, which raises questions about how these viruses interact with their bacterial hosts.

Comparing tRNA gene content across phage clusters may help identify differences in genome organization and provide a starting point for understanding phage–host interactions.

This project identifies genomic patterns rather than experimentally testing tRNA function.

## Data and Methods

Twenty mycobacteriophages were selected for analysis: 10 from Cluster A and 10 from Cluster C. All were isolated using *Mycobacterium smegmatis* mc²155.

PhagesDB was used for cluster classification, host information, and genome metadata. NCBI GenBank provided annotated genome sequences.

The sample intentionally includes multiple subclusters. Previously examined phages were retained, and remaining selections were made using a fixed random seed.

**Python** was used to read GenBank records, calculate genome length and GC percentage, count annotated tRNA features, and calculate tRNA density per 100,000 base pairs.

**R** was used to calculate summary statistics and generate four scientific graphs.

## Results

| Genomic Feature | Cluster A | Cluster C |
|---|---:|---:|
| Mean genome length (bp) | 51,304.1 | 156,608.8 |
| Mean GC content (%) | 63.182 | 64.840 |
| Mean tRNA count | 0.6 | 33.5 |
| Mean tRNA density (per 100,000 bp) | 1.219 | 21.359 |

Cluster C phages in the selected sample had substantially larger genomes and higher tRNA gene densities than Cluster A phages.

The results suggest that tRNA gene content differs between the sampled clusters beyond what would be expected from genome length increasing proportionally.

## Limitations

The dataset contains only 20 phages and uses deliberate subcluster sampling rather than a population-representative random sample.

The analysis is based on annotated tRNA genes and does not demonstrate whether those genes are expressed or functional.

## Running the Analysis

From the main project directory, with Python and Biopython installed:

`python phage_analysis_final.py`

The Python script reads the included GenBank files, validates genome measurements, and rebuilds the analysis dataset.

With R installed:

`Rscript phage_analysis_final.R`

The R script calculates summary statistics and regenerates the PDF figures in the `figures` folder.

## Data Sources

- PhagesDB: https://phagesdb.org/
- NCBI GenBank: https://www.ncbi.nlm.nih.gov/genbank/

Scientific literature references and a more detailed biological discussion will be added before final submission.


## Data Retrieval and Reproducibility

The original `phage_analysis.ipynb` notebook documents
exploratory programmatic data retrieval from PhagesDB
and NCBI E-Utilities.

Although the PhagesDB API initially worked, later
requests returned HTTP 403 errors. As a fallback,
the public PhagesDB bulk dataset was downloaded and
saved as `data/PhagesDB_Data.txt`.

NCBI GenBank records were retrieved programmatically
and saved locally.

The final Python script reads the 20 included GenBank
files, validates genomic features, and reproduces
the analysis dataset without requiring new downloads.

The original notebook is included as a development
record and is not intended to be run from start to finish.
