#!/usr/bin/env bash

eval "$(conda shell.bash hook)"
conda activate star

cd /mnt/lareaulab/reliscu/projects/NSF_GRFP/data/scRNA-seq/tasic_2018/ALM/raw

# Run fastqc on test sample to see if trimming needs to be:

test="SRR7312694"

fastqc "${test}/"*fastq.gz

# Need to trim extra base (read length should be 50, not 51)

# Run trimming (note: this takes a day+)

samples=($(find -type d ! -name "." -printf '%P\n'))

for ea in "${samples[@]}"; do
    outdir="../trimmed/${ea}"
    in1="${ea}/${ea}_1.fastq.gz"
    in2="${ea}/${ea}_2.fastq.gz"
    out1="${outdir}/${ea}_R1_trimmed.fastq.gz"
    out2="${outdir}/${ea}_R2_trimmed.fastq.gz"

    mkdir -p "${outdir}"

    /mnt/lareaulab/reliscu/programs/bbmap/bbduk.sh -Xmx3g \
        t=6 \
        in1="$in1" in2="$in2" \
        out1="$out1" out2="$out2" \
        ftr=49
done

# Confirm all trimmed files are there:

find ../trimmed/ -name "*R2*fastq.gz" | wc -l

# Looks good.
