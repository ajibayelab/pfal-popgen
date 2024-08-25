## Filter Details

After generating statistics on missing site and individuals, the following commands were ran to filter out missing
individuals using missingness frequency of 40%; If a site or individual had a missing frequency of 40% or greater they
were removed.

bgzip is used for compression - leverage threads to speed up process
index output

```shell
vcftools --gzvcf third_filter/02_filtered_individual.vcf.gz --max-missing 0.6 --recode --stdout | bgzip --threads 5 -c > fourth_filter/01_filtered_site.vcf.gz && bcftools index --threads 5 -t fourth_filter/01_filtered_site.vcf.gz
```

```shell
./filter_sample.sh analysis/missigness/fourth_filter/individual.imiss analysis/missigness/fourth_filter/01_filtered_site.vcf.gz analysis/missigness/fourth_filter/02_filtered_individual.vcf.gz 0.40
```