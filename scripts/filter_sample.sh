#!/bin/bash

filePath=$1
vcfFile=$2
outFile=$3
filterThreshold=$4

## run python script and store result
keepSamples=$(python ./sample_missingness.py "${filePath}" "${filterThreshold}")

## run bcftools keep sample
bcftools view -s "${keepSamples}" --threads 5 "${vcfFile}" | bgzip --threads 5 -c > "${outFile}"

## index outfile
bcftools index --threads 5 -t "${outFile}"