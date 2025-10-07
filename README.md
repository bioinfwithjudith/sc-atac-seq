# Project Summary and Analysis Workflow

This repository contains the files and results associated with the analysis described below. This project was done for a Statistical genomics class. It also includes an **HTML knitted report** of the R code used for downstream analyses.

---

## 📁 Repository Structure


---

## 🧬 1. Preprocessing

All preprocessing commands are contained in the script  
`get_bam_and_call_peaks2.sh`.

Steps performed:
1. Converted **bigBed → BED → BAM**.  
2. Sorted BAM files: `*.sorted.bam`.  
3. Indexed sorted BAM files.  
4. Resulting files are located in the `data/` folder.

---

## 🧠 2. Peak Calling (Genrich)

**Genrich** was used for peak calling.  
Commands are also provided in `get_bam_and_call_peaks2.sh`.

Steps:
1. BAM files were sorted by gene name and indexed (`*.sort.bam`).  
2. Peaks were called with Genrich.  
3. Output files (`*.narrowPeak`) are located in the `bams/` folder.

---

## 📊 3. Differential Analysis

**DESeq2** was used to perform differential expression/peak analysis.

---

## 🧪 4. Functional Enrichment

**enrichGO** was used for gene ontology enrichment analysis.

Output files are found in the `output/` folder:
- `*go_up.csv` → Upregulated gene enrichment results  
- `*go_down.csv` → Downregulated gene enrichment results  

---

## 🧾 Notes

- The provided **HTML knitted report** (`results_summary.html`) includes a full summary of the R code and results.
- All file paths referenced above correspond to folders attached in this repository/email.

---

*Date performed: [May 2021]*



<!--

Hello, I have attached files concerning the results to this email and a summary of what was done to get the results. I also included the html knit version of the R code.
 
1.	Preprocessing (commands in get_bam_and_call peaks2.sh attached to this email)
a.	bigBed to bed to bam
b.	sorted:*.sorti.bam
c.	indexed sorted bam
d.	These files are found in data folder attached to this email
2.	Used Genrich Peak caller (commands in get_bam_and_call peaks2.sh attached to this email)
a.	Bam was sorted by gene name then indexed: *sort.bam
b.	Indexed bam
c.	Output: *.narrowPeak
d.	These files are found in bams folder attached to this email
3.	Deseq2 used for differential analysis
4.	enrichGO was used for enrichment
a.	File from this analysis found in output folder (attached to this email)
b.	*go_up.csv: upregulated gene enrichment
c.	*go_down.csv downregulated gene enrichment

-->
