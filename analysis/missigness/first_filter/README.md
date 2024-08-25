## Filter Details

After generating statistics on missing site and individuals, the following commands were ran to filter out missing
individuals using missingness frequency of 75%; If a site or individual had a missing frequency of 75% or greater they
were removed.

bgzip is used for compression - leverage threads to speed up process
index output

vcftools --gzvcf filtered_missing_samp_site.vcf.gz --maf 0.08 --recode --stdout | bgzip --threads 5 -c > filtered_samp_site_maf.vcf.gz
