#Genrich information:  https://github.com/jsh58/Genrich#unpaired

#HSC1
wget https://www.encodeproject.org/files/ENCFF662DYG/@@download/ENCFF662DYG.bigBed
bigBedToBed ENCFF662DYG.bigBed ENCFF662DYG.bed
bedToBam -i ENCFF662DYG.bed -g mm10.chrom.sizes > ENCFF662DYG.bam
cp ENCFF662DYG.bam HSC1.bam

#HSC2
wget https://www.encodeproject.org/files/ENCFF255IVU/@@download/ENCFF255IVU.bigBed
bigBedToBed ENCFF255IVU.bigBed ENCFF255IVU.bed
bedToBam -i ENCFF255IVU.bed -g mm10.chrom.sizes > ENCFF255IVU.bam
cp ENCFF255IVU.bam HSC2.bam

bedtools intersect -a HSC1.bam -b HSC2.bam  > HSC.bam
#sort for peak caller
samtools sort -n HSC1.bam > HSC1_sort.bam
samtools sort -n HSC2.bam > HSC2_sort.bam

#sort for index
samtools sort HSC.bam > HSC_sorti.bam
samtools index HSC_sorti.bam

#call peaks for replicates
./Genrich -t HSC1_sort.bam  -o HSC1.narrowPeak  -y -j -v 
./Genrich -t HSC2_sort.bam  -o HSC2.narrowPeak  -y -j -v

#CMP1
wget https://www.encodeproject.org/files/ENCFF832UUS/@@download/ENCFF832UUS.bigBed
bigBedToBed ENCFF832UUS.bigBed ENCFF832UUS.bed
bedToBam -i ENCFF832UUS.bed -g mm10.chrom.sizes > ENCFF832UUS.bam
cp ENCFF832UUS.bam CMP1.bam

#CMP2
wget https://www.encodeproject.org/files/ENCFF343PTQ/@@download/ENCFF343PTQ.bigBed
bigBedToBed ENCFF343PTQ.bigBed ENCFF343PTQ.bed
bedToBam -i ENCFF343PTQ.bed -g mm10.chrom.sizes > ENCFF343PTQ.bam
cp ENCFF343PTQ.bam CMP2.bam

bedtools intersect -a CMP1.bam -b CMP2.bam  > CMP.bam
#sort for peak caller
samtools sort -n CMP1.bam > CMP1_sort.bam
samtools sort -n CMP2.bam > CMP2_sort.bam

#sort for index
samtools sort CMP.bam > CMP_sorti.bam
samtools index CMP_sorti.bam

#call peaks for replicates
./Genrich -t CMP1_sort.bam -o CMP1.narrowPeak  -y -j -v 
./Genrich -t CMP2_sort.bam -o CMP2.narrowPeak  -y -j -v

#CFUE1
wget https://www.encodeproject.org/files/ENCFF796ZSB/@@download/ENCFF796ZSB.bigBed
bigBedToBed ENCFF796ZSB.bigBed ENCFF796ZSB.bed
bedToBam -i ENCFF796ZSB.bed -g mm10.chrom.sizes > ENCFF796ZSB.bam
cp ENCFF796ZSB.bam CFUE1.bam

#CFUE2
wget https://www.encodeproject.org/files/ENCFF599ZDJ/@@download/ENCFF599ZDJ.bigBed
bigBedToBed ENCFF599ZDJ.bigBed ENCFF599ZDJ.bed
bedToBam -i ENCFF599ZDJ.bed -g mm10.chrom.sizes > ENCFF599ZDJ.bam
cp ENCFF599ZDJ.bam CFUE2.bam

bedtools intersect -a CFUE1.bam -b CFUE2.bam  > CFUE.bam
#sort for peak caller
samtools sort -n CFUE1.bam > CFUE1_sort.bam
samtools sort -n CFUE2.bam > CFUE2_sort.bam

#sort for index
samtools sort CFUE.bam > CFUE_sorti.bam
samtools index CFUE_sorti.bam

#call peaks for replicates
./Genrich -t CFUE1_sort.bam -o CFUE1.narrowPeak  -y -j -v 
./Genrich -t CFUE2_sort.bam -o CFUE2.narrowPeak  -y -j -v

#ERYB1
wget https://www.encodeproject.org/files/ENCFF181AMY/@@download/ENCFF181AMY.bigBed
bigBedToBed ENCFF181AMY.bigBed ENCFF181AMY.bed
bedToBam -i ENCFF181AMY.bed -g mm10.chrom.sizes > ENCFF181AMY.bam
cp ENCFF181AMY.bam ERYB1.bam

#ERYB2
wget https://www.encodeproject.org/files/ENCFF616EWK/@@download/ENCFF616EWK.bigBed
bigBedToBed ENCFF616EWK.bigBed ENCFF616EWK.bed
bedToBam -i ENCFF616EWK.bed -g mm10.chrom.sizes > ENCFF616EWK.bam
cp ENCFF616EWK.bam ERYB2.bam

bedtools intersect -a ERYB1.bam -b ERYB2.bam  > ERYB.bam
#sort for peak caller
samtools sort -n ERYB1.bam > ERYB1_sort.bam
samtools sort -n ERYB2.bam > ERYB2_sort.bam

#sort for index
samtools sort ERYB.bam > ERYB_sorti.bam
samtools index ERYB_sorti.bam

#call peaks for replicates
./Genrich -t ERYB1_sort.bam  -o ERYB1.narrowPeak  -y -j -v 
./Genrich -t ERYB2_sort.bam  -o ERYB2.narrowPeak  -y -j -v
