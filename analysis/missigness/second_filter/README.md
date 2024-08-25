## Filter Details

After generating statistics on missing site and individuals, the following commands were ran to filter out missing
individuals using missingness frequency of 60%; If a site or individual had a missing frequency of 60% or greater they
were removed.

bgzip is used for compression - leverage threads to speed up process
index output

```shell
vcftools --gzvcf first_filter/02_filtered_individual.vcf.gz --max-missing 0.4 --recode --stdout | bgzip --threads 5 -c > second_filter/01_filtered_site.vcf.gz
```

```shell
./filter_sample.sh analysis/missigness/second_filter/individual.imiss analysis/missigness/second_filter/01_filtered_site.vcf.gz analysis/missigness/second_filter/02_filtered_individual.vcf.gz 0.60
```