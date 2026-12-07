\# Documentation — Jenkins et infrastructure



\## 1. Objectif



Mettre en place Jenkins avec Docker afin d'automatiser l'exécution du pipeline du projet DevOps.



\## 2. Lancement de Jenkins avec Docker Compose



Jenkins est exécuté dans un conteneur Docker.



\- Image : `jenkins/jenkins:lts`

\- Port Jenkins : `8081`

\- Port agent Jenkins : `50000`

\- Volume persistant : `jenkins\_home`



URL d'accès : `http://localhost:8081`



Commande de lancement :



```bash

docker compose -f jenkins/docker-compose.yml up -d

```



\## 3. Intégration de Docker avec Jenkins



Docker est connecté à Jenkins à travers le socket :



`/var/run/docker.sock`



Le client Docker a été installé dans le conteneur Jenkins pour exécuter les commandes Docker depuis le pipeline.



Vérification :



```bash

docker exec jenkins docker version

```



\## 4. Pipeline Jenkins



Le fichier `Jenkinsfile` contient trois étapes :



1\. Test du fonctionnement de Jenkins.

2\. Construction de l'image Docker.

3\. Exécution du conteneur Docker.



Commandes utilisées :



```bash

docker build -t test-jenkins .

docker run --rm test-jenkins

```



\## 5. Résultat des tests



Les tests ont confirmé que :



\- Jenkins récupère le code depuis GitHub.

\- Le pipeline s'exécute correctement.

\- L'image Docker est construite avec succès.

\- Le conteneur Docker fonctionne depuis Jenkins.



Résultat final : `Finished: SUCCESS`



\## 6. Conclusion



L'intégration entre GitHub, Jenkins et Docker a été réalisée et testée avec succès.

