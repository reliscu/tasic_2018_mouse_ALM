#!/usr/bin/env bash

sra="/mnt/lareaulab/reliscu/programs/sratoolkit.3.0.7-ubuntu64/bin"

# Subset metadata to ALM files

cd /mnt/lareaulab/reliscu/projects/NSF_GRFP/data/scRNA-seq/tasic_2018/ALM/raw

samples=($(awk -F',' '$(NF-1) ~ /Anterior/ {print $1}' /mnt/lareaulab/reliscu/projects/NSF_GRFP/data/scRNA-seq/tasic_2018/SraRunTable.csv))

# Prefetch (note: this takes about a day)

# "${sra}/prefetch" --max-size 30G ${samples[@]} 

# Download fastqs (note: this takes ~2 days)

nproc=4
i=0
for ea in "${samples[@]}"; do
    {
        sra_file=$(find -name "${ea}.sra*")
        
        "${sra}/fasterq-dump" "$sra_file" --split-files \
            -e 7 -b 1G -c 1G -m 3G -O "${ea}" \
            >>"${ea}/fasterq.log" 2>&1 

        for fq in "${ea}/${ea}"*fastq; do 
            pigz -p 7 "$fq" >>"${ea}/fasterq.log" 2>&1
        done
    }  &
    (( ++i % nproc == 0 )) && wait
done
wait

# Check that all fastq files are there:

for ea in "${samples[@]}"; do
    if [[ -s "${ea}/${ea}_1.fastq.gz" && -s "${ea}/${ea}_2.fastq.gz" ]]; then
        continue
    else 
        ls "$ea"
    fi
done

# find -name "*_1.fastq.gz" | wc -l
# find -name "*_2.fastq.gz" | wc -l

# # Looks good.