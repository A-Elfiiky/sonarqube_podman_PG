mkdir -p backup
tar -zcvf ./backup/sonarqube_data.$(date  +%Y-%m-%d_%H%M%S).tar.gz ./volume/sonarqube_data
ls -lh ./backup/sonarqube_data.$(date  +%Y-%m-%d)*.tar.gz 

tar -zcvf ./backup/sonarqube_extensions.$(date  +%Y-%m-%d_%H%M%S).tar.gz ./volume/sonarqube_extensions
ls -lh ./backup/sonarqube_extensions.$(date  +%Y-%m-%d)*.tar.gz 

