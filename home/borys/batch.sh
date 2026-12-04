#!/bin/bash -l
#SBATCH --job-name=lobster
#SBATCH --nodes=8
#SBATCH --ntasks-per-node=4
#SBATCH --time=04:00:00
#SBATCH --exclusive --mem=0
#SBATCH --output=foam-%j.out

set -e
module load openfoam/1912

rm -rf ~/foam/lobster
cp -r $FOAM_TUTORIALS/incompressible/simpleFoam/motorBike ~/foam/lobster
mkdir -p ~/foam/lobster/constant/triSurface
cp ~/foam/models/lobster.obj ~/foam/lobster/constant/triSurface/motorBike.obj
cd ~/foam/lobster

cp system/decomposeParDict.6 system/decomposeParDict
foamDictionary -entry numberOfSubdomains -set $SLURM_NTASKS system/decomposeParDict
foamDictionary -entry method -set simple system/decomposeParDict
foamDictionary -entry coeffs/n -set "($((SLURM_NTASKS/4)) 2 2)" system/decomposeParDict

surfaceFeatureExtract
blockMesh
decomposePar
srun snappyHexMesh -parallel -overwrite

ls -d processor* | xargs -I {} rm -rf ./{}/0
ls -d processor* | xargs -I {} cp -r 0.orig ./{}/0

srun potentialFoam -parallel -noFunctionObjects
srun simpleFoam -parallel -noFunctionObjects

reconstructParMesh -constant
reconstructPar -latestTime

touch lobster.foam
echo "done $(date +%T)"
