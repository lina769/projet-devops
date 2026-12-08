# Documentation - Jenkins et infrastructure

## 1. Objectif

Mettre en place Jenkins avec Docker afin d'automatiser l'execution du pipeline du projet DevOps.

## 2. Lancement de Jenkins avec Docker Compose

Jenkins est execute dans un conteneur Docker.

- Image de base : `jenkins/jenkins:lts`
- Port Jenkins : `8081`
- Port agent Jenkins : `50000`
- Volume persistant : `jenkins_home`

URL d'acces : `http://localhost:8081`

Commande de lancement :

```bash
docker compose -f jenkins/docker-compose.yml up -d --build
```

## 3. Integration de Docker avec Jenkins

Docker est connecte a Jenkins a travers le socket :

`/var/run/docker.sock`

Le client Docker est installe dans le conteneur Jenkins pour executer les commandes Docker depuis le pipeline.

docker, make et curl sont installes dans l'image grace a `jenkins/Dockerfile`.

Verifications :

```bash
docker exec jenkins docker version
docker exec jenkins make --version
docker exec jenkins curl --version
```

## 4. Pipeline Jenkins

Le fichier `Jenkinsfile` contient trois etapes :

1. Test du fonctionnement de Jenkins.
2. Construction de l'image Docker.
3. Execution du conteneur Docker.

Commandes utilisees :

```bash
docker build -f jenkins/test/Dockerfile -t test-jenkins .
docker run --rm test-jenkins
```

## 5. Resultat des tests

Les tests ont confirme que :

- Jenkins recupere le code depuis GitHub.
- Le pipeline s'execute correctement.
- L'image Docker est construite avec succes.
- Le conteneur Docker fonctionne depuis Jenkins.

Resultat final : `Finished: SUCCESS`

## 6. Conclusion

L'integration entre GitHub, Jenkins et Docker a ete realisee et testee avec succes.
