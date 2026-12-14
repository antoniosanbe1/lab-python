#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno20/lab-python
#SBATCH -J python-reduc
#SBATCH --cpus-per-task=1
#SBATCH -o %x-%j.out

# Python con NumPy y Numba
module load anaconda/2025.06
echo "Python usado: $(which python)"
python -c "import numpy, numba; print('NumPy', numpy.__version__, '| Numba', numba.__version__)"
echo

for N in 10000000 100000000
do
    echo "==================== N = $N ===================="
    time ipython reduc-operation-alumno20.ipynb $N
    echo
done
