#Confirm Java is installed
java -version

#Download NextFlow
curl -s https://get.nextflow.io | bash

#Make nextflow executable
chmod +x nextflow

#Move nextflow to a different directory
mv /Users/angelarasmussen-berrington/Desktop/NextFlow_Data/

#Connect to AWS
ssh -i "ange.pem" ec2-user@ec2-18-188-127-42.us-east-2.compute.amazonaws.com

#Update nextflow
bash nextflow self-update

#Activate container podman
podman start

#Change to folder with data
cd /Users/angelarasmussen-berrington/Desktop/NextFlow_Data/WWE/

#Run analysis
bash nextflow run nf-core/viralrecon --input /home/angerb/Practice.csv --outdir /home/angerb/Output --platform illumina --protocol amplicon --genome 'MN908947.3' --primer_set artic --primer_set_version 4.1 --skip_assembly -profile podman 


#Run fastp. Output is provides number of intput reads.
fastp =i <read 1> -I <read 2> -o <output 1> -O <output 2>

#Concatenate files.
cat <file 1> <file 2> > <new file>
