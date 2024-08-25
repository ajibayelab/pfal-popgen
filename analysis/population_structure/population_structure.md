## Population Genetic Analysis of Plasmodium Falciparum

### VCF Filtering

### Population Structure Analysis

#### Infer Population Structure using STRUCTURE(structure_threader)

- **Installation**
    ```shell 
  # create conda environment if one doesn't already exist
  conda create -n popgen python=3.7 
  # activate conda environment
  conda activate popgen
  # install `structure_threader`
  pip install structure_threader
    ```
- **Run structure_threader**
  ```shell
  # convert VCF file to PED format
  plink --vcf filtered_maf.vcf.gz --allow-extra-chr --recode --out pfal_filtered_maf --chr-set 14
  structure_threader run -i file.vcf -o output_dir 
  ```
- **Additional Information**

  [structure_threader manual](https://structure-threader.readthedocs.io/en/latest/usage/#using-a-popfile)

### Infer Population Structure using ADMIXTURE

- **Installation**
  ```shell
  conda install bioconda::admixture
  plink --vcf ../../filtered_maf.vcf.gz --allow-extra-chr --recode --out data/pfal --chr-set 14
  plink --file data/pfal --recode 12 --allow-extra-chr --chr-set 14 --out data/pfal
  
  #select K value
  for k in $(seq 1 10) 
  do
    admixture --cv data/pfal.ped $k | tee data/cv/log${k}.out
  done
  
  # view CV errors
  grep -h CV data/cv/log*.out
  ```