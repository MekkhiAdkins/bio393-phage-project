
# BIO 393 Final Project
# Comparing Cluster A and Cluster C Mycobacteriophages
# Reproducible Python Genome Analysis

import csv
from pathlib import Path
from Bio import SeqIO

# STEP 1: Locate our project files
project_dir = Path(__file__).resolve().parent
data_dir = project_dir / "data"

# STEP 2: Load our selected phage list
with open(data_dir / "selected_phages.csv", newline="") as file:
    selected_phages = list(csv.DictReader(file))

results = []

# STEP 3: Analyze each GenBank file
for phage in selected_phages:

    name = phage["Phage Name"]
    file_path = data_dir / f"{name}.gb"

    record = SeqIO.read(file_path, "genbank")
    sequence = str(record.seq).upper()

    # Calculate genomic features
    length = len(sequence)
    gc = (sequence.count("G") + sequence.count("C")) / length * 100

    trna_count = sum(
        1 for feature in record.features
        if feature.type == "tRNA"
    )

    density = trna_count / length * 100000

    # Validate the genome against PhagesDB metadata
    assert record.id.split(".")[0] == phage["Accession #"]
    assert length == int(phage["Genome Length(bp)"])
    assert trna_count == int(phage["# tRNAs"])

    # Store measurements
    results.append({
        "phage": name,
        "cluster": phage["Cluster"],
        "subcluster": phage["Subcluster"],
        "accession": record.id,
        "genome_length": length,
        "gc_percent": round(gc, 2),
        "trna_count": trna_count,
        "trna_density": round(density, 2)
    })

# STEP 4: Verify the sample size
assert len(results) == 20
assert sum(p["cluster"] == "A" for p in results) == 10
assert sum(p["cluster"] == "C" for p in results) == 10

# STEP 5: Export a new dataset for comparison
output = data_dir / "phage_analysis_20_rebuilt.csv"

with open(output, "w", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=results[0].keys())
    writer.writeheader()
    writer.writerows(results)

# STEP 6: Compare against the original dataset
with open(data_dir / "phage_analysis_20.csv", newline="") as file:
    original = list(csv.DictReader(file))

with open(output, newline="") as file:
    rebuilt = list(csv.DictReader(file))

assert original == rebuilt

print("Python analysis completed successfully!")
print("Genomes verified:", len(results))
print("Rebuilt dataset matches original: True")
