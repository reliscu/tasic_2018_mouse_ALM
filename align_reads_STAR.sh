#!/usr/bin/env bash

eval "$(conda shell.bash hook)"
conda activate star

cd /mnt/lareaulab/reliscu/no_backup/NSF_GRFP/data/scRNA-seq/tasic_2018/ALM/trimmed

index_dir="/mnt/lareaulab/reliscu/data/GENCODE/GRCm39/STAR_50_index"
gtf="/mnt/lareaulab/reliscu/data/GENCODE/GRCm39/gencode.vM35.annotation.gtf"

# Make manifest file

# ls ../raw | awk '{print $0"/"$0"_R1_trimmed.fastq.gz", $0"/"$0"_R2_trimmed.fastq.gz", "SM:"$0}' OFS="\t" > ../manifest.txt

# Run STAR to get gene and splice junction counts:

STAR \
    --runThreadN 20 \
    --genomeDir $index_dir \
    --sjdbGTFfile $gtf \
    --sjdbOverhang 49 \
    --readFilesCommand zcat \
    --readFilesManifest ../manifest.txt \
    --soloType SmartSeq \
    --soloUMIdedup NoDedup \
    --soloFeatures Gene SJ \
    --outSAMtype BAM Unsorted \
    --outFileNamePrefix ../processed/STAR/

# samples=($(find -type d ! -name "." -printf '%f\n'))

# for ea in "${samples[@]}"; do

#     if [[ ! -d "../processed/STAR/${ea}/" ]]; then
#         echo "$ea"

#         STAR \
#             --runThreadN 25 \
#             --genomeDir "$index_dir" \
#             --readFilesCommand zcat \
#             --readFilesIn "${ea}/${ea}_R1_trimmed.fastq.gz" "${ea}/${ea}_R2_trimmed.fastq.gz" \
#             --outFileNamePrefix "../processed/STAR/${ea}/"
#     fi
# done

