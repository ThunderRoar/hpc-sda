#!/bin/bash
#SBATCH --job-name=test
#SBATCH --nodes=8
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=00:05:00
#SBATCH --output=slurm-%j.out

srun bash -c 'echo "Node: $SLURM_NODEID $SLURM_LOCALID $(hostname)" && sleep 60'
