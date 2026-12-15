#!/bin/bash
#
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno16/lab-git
#SBATCH -J cut_fastq_16
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1
#SBATCH -o cut_files-slurm-%j.out
#SBATCH -e error_cut_%j.err
#SBATCH --mail-type=NONE

for f in /home/alumno16/lab-git/*.fastq; do
    ./file-cut.sh "$f" &
done
wait
