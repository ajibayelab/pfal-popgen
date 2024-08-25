## Filter Details

After generating statistics on missing site and individuals, the following commands were ran to filter out missing
individuals using missingness frequency of 30%; If a site or individual had a missing frequency of 30% or greater they
were removed.

bgzip is used for compression - leverage threads to speed up process
index output

```shell
vcftools --gzvcf fourth_filter/02_filtered_individual.vcf.gz --max-missing 0.7 --recode --stdout | bgzip --threads 5 -c > fifth_filter/01_filtered_site.vcf.gz && bcftools index --threads 5 -t fifth_filter/01_filtered_site.vcf.gz
```

```shell
./filter_sample.sh analysis/missigness/fifth_filter/individual.imiss analysis/missigness/fifth_filter/01_filtered_site.vcf.gz analysis/missigness/fifth_filter/02_filtered_individual.vcf.gz 0.30
```