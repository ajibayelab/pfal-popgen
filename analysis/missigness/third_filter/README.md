## Filter Details

After generating statistics on missing site and individuals, the following commands were ran to filter out missing
individuals using missingness frequency of 50%; If a site or individual had a missing frequency of 50% or greater they
were removed.

bgzip is used for compression - leverage threads to speed up process
index output

```shell
vcftools --gzvcf second_filter/02_filtered_individual.vcf.gz --max-missing 0.5 --recode --stdout | bgzip --threads 5 -c > third_filter/01_filtered_site.vcf.gz && bcftools index --threads 5 -t third_filter/01_filtered_site.vcf.gz
```

```shell
./filter_sample.sh analysis/missigness/third_filter/individual.imiss analysis/missigness/third_filter/01_filtered_site.vcf.gz analysis/missigness/third_filter/02_filtered_individual.vcf.gz 0.50
```