eval "$(conda shell.bash hook)"
conda activate kb 

cd /mnt/lareaulab/reliscu/projects/NSF_GRFP/data/scRNA-seq/tasic_2018/ALM/trimmed

# Make batch file

# ls | awk '{print $0, $0"/"$0"_R1_trimmed.fastq.gz", $0"/"$0"_R2_trimmed.fastq.gz"}' OFS="\t" > "../batch.txt"

# Run alignment and read quantification to get gene-level counts:

index_dir=/mnt/lareaulab/reliscu/data/GENCODE/GRCm39/kallisto_index

kb count \
    -t 15 -m 30G \
    -x SMARTSEQ2 \
    --parity paired \
    -w NONE \
    -i "${index_dir}/index.idx" \
    -g "${index_dir}/t2g.txt" \
    -o "../processed/kallisto" \
    --batch "../batch.txt"