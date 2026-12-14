#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno20/lab-python
#SBATCH -J kmers
#SBATCH --cpus-per-task=1
#SBATCH -o %x-%j.out

# Python con NumPy y Numba
module load anaconda/2025.06
echo "Python usado: $(which python)"
python -c "import numpy, numba; print('NumPy', numpy.__version__, '| Numba', numba.__version__)"

# Limitar los hilos de las bibliotecas matemáticas (BLAS) a las CPUs reservadas,
# para que la comparación sea justa (todas las versiones usan 1 núcleo)
export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK
export MKL_NUM_THREADS=$SLURM_CPUS_PER_TASK
export OPENBLAS_NUM_THREADS=$SLURM_CPUS_PER_TASK
echo "Hilos BLAS/OpenMP: $OMP_NUM_THREADS"
echo

time ipython kmers-optimizado-alumno20.ipynb seq_len=1000000 k=6,10 n=1000 lengths=1000,3000
