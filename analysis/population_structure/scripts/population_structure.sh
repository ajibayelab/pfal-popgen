#!/usr/bin/env bash

# define default options
ldWindowSize=50
ldStepSize=5
ldRThreshold=0.2
plinkOut=""
file=""

# setupPackages confirms if a program is installed
function setupPackages() {

  # confirm that conda is installed
  if  ! command -v conda &> /dev/null
  then
    echo "Conda not found. Please install to continue"
    exit 1
  fi

  # install STRUCTURE package with conda
  if ! command -v conda &> /dev/null
  then
    conda install bioconda::structure
  fi

  # install PLINK package with conda
  if ! command -v plink &> /dev/null
  then
    condal install bioconda::plink
  fi



}

plinkResultDir="plink"
vcfDir=""
function plinkAnalysis(){

  vcfBaseName=""

  ## convert VCF to PLINK binary format
  echo "-----------------------------------------"
  echo "Generating $vcfBaseName bed file"

  snpBedFile="$plinkResultDir/$vcfBaseName.bed"
  plink --vcf "$vcfDir" --make-bed --out $snpBedFile

  echo "$vcfBaseName bed file generated. Output in $snpBedFile"
  echo "-------------------------------------------"

  ## Linkage Disequilibrium and pruning
  ldFilterFile="$plinkResultDir/$(vcfBaseName)_ld_filtered.bed"
  echo "Executing Linkage Disequilibrium Pruning"
  plink --bfile $snpBedFile --indep-pairwise $ldWindowSize $ldStepSize $ldRThreshold --make-bed --out $ldFilterFile

  ## Do summary
  qcSummary="$plinkResultDir/$(vcfBaseName)_qc_summary"
  plink --bfile $ldFilterFile --freq --missing --out $qcSummary
  echo "Summary output in $qcSummary"
  cat $qcSummary

}

# Bayesian clustering to infer population structure
function bayesianClustering(){
  echo 'hello world!'
}

function printHelp() {
  echo 'Hello world helper'
}

function parseArg() {

  # process arguments
  while [[ "$#" -gt 0 ]]; do
    case $1 in
      -h|--help) printHelp; shift ;;
      -f | --file) file=$2; shift ;;
      -ldws | --ld-window-size) ldWindowSize=$2; shift ;;
      -ldss | --ld-step-size) ldStepSize=$2; shift ;;
      -ldrth | --ld-r-threshold) ldRThreshold=$2; shift ;;
      -po | --plink-out) plinkOut=$2; shift ;;
    esac
  done

  if [ -z $file ]; then
    echo "VCF file not provided. Please provide one to execute analysis"
    exit 1
  fi
  
  if [ -z $plinkOut ]; then # define default plink directory if not provided
      if [ -d "plink" ]; then
          echo "plink directory already exists. Using plink as output directory for plink analysis"
        else
          mkdir plink
          echo "plink directory created for output from plink analysis"
      fi
  fi
}

parseArg "$@"
setupPackages
plinkAnalysis