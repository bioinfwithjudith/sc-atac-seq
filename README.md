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

