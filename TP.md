# INF236 : Métier DevOps
## Installer son environnement et lancer ses premiers conteneurs

## Choisissez votre parcours

| Parcours | Vous travaillez dans… | Outils utilisés |
|---|---|---|
| A – Windows 11 | Votre ordinateur Windows | VS Code, PowerShell, Git, Docker Desktop |
| B – VM Ubuntu | Ubuntu dans VMware | VS Code, terminal Linux, Git, Docker Engine |

**Ne mélangez pas les commandes des deux parcours.**

---

# Parcours A : Windows 11

## Installer Visual Studio Code

Visual Studio Code vous permet d'ouvrir le dossier du TP, de lire les fichiers et d'ouvrir un terminal dans la même fenêtre.

### Étapes
1. Ouvrez la page officielle : `https://code.visualstudio.com/download`
2. Téléchargez la version **Windows x64 User Installer**.
3. Exécutez l'installateur.
4. Acceptez les options proposées ; cochez l'option permettant d'ouvrir un dossier avec Code si elle apparaît.
5. Ouvrez Visual Studio Code.

Dans VS Code, cliquez sur :
```
Terminal > Nouveau terminal
```

Une zone s'ouvre en bas de l'écran. Si vous voyez `PS`, ça indique que vous êtes dans **PowerShell**.

---

## Installer Git

Git permettra de télécharger des fichiers. L'objectif ne sera pas d'apprendre le versionnement aujourd'hui.

1. Téléchargez Git : https://git-scm.com/install/windows
1. Exécutez l'installation en conservant les choix proposés.
3. Fermez et rouvrez le terminal VS Code.
4. Tapez :
```powershell
git --version
```

---

## Installer Docker Desktop

Docker va lancer des applications dans des conteneurs, sans que vous installiez chaque application de façon classique sur Windows.

1. Ouvrez la page officielle : `https://docs.docker.com/desktop/setup/install/windows-install/`
2. Téléchargez Docker Desktop pour Windows.
3. Exécutez l'installateur.
4. Lorsque l'installation propose WSL 2, conservez cette option.
5. Redémarrez votre ordinateur si cela est demandé.
6. Ouvrez **Docker Desktop** depuis le menu Démarrer.
7. Attendez que Docker indique qu'il est prêt.

Dans le terminal VS Code, exécutez :
```powershell
docker --version
docker compose version
```



# Parcours B : VM Ubuntu 24.04

1. Ouvrez **VMware ** .

2. Ouvrez la VM Ubuntu fournie.

3. Démarrez la VM.

4. Connectez-vous avec le compte:

    `etudiant `

   `3tud1anT.`

5. Ouvrez l'application **Terminal** depuis Ubuntu.

---

## Installer Visual Studio Code

1. Dans Firefox, ouvrez : `https://code.visualstudio.com/download`
2. Téléchargez le fichier `.deb` pour Debian/Ubuntu.
3. Ouvrez le terminal Ubuntu.
4. Exécutez :
```bash
cd ~/Téléchargements 2>/dev/null || cd ~/Downloads
sudo apt install ./code_*.deb
```

Lorsque le terminal vous demande votre mot de passe, tapez-le puis validez avec Entrée. Aucun caractère ne s'affiche : c'est normal sous Linux.

Vérifiez en ouvrant Visual Studio Code depuis le menu des applications Ubuntu.

---

## Installer Git

Exécutez :
```bash
sudo apt update
sudo apt install -y git
git --version
```

---

## Installer Docker Engine et Docker Compose

Copiez et exécutez les blocs un par un :

```bash
sudo apt-get update
sudo apt-get install -y ca-certificates curl
```

```bash
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

```bash
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

```bash
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Première vérification :
```bash
sudo docker run --rm hello-world
sudo docker compose version
```

Pour éviter d'écrire `sudo` devant chaque commande Docker pendant le TP :
```bash
sudo usermod -aG docker $USER
sudo reboot
```

Après le redémarrage de la VM, ouvrez le terminal puis exécutez :
```bash
docker --version
docker compose version
docker run --rm hello-world
```

---

# Récupérer les fichiers git

## Parcours A 

Dans le terminal de Visual Studio Code :

```powershell
Set-Location $HOME\Documents
New-Item -ItemType Directory -Force INF236
Set-Location INF236
git clone https://github.com/lordsimcity/devops-1.git
Set-Location devops-1\mise-en-place
Get-ChildItem
```

## Parcours B

```bash
cd ~
mkdir -p INF236
cd INF236
git clone https://github.com/lordsimcity/devops-1.git 
cd devops-1/mise-en-place
ls
```

-------------

# Exercice 1 – Votre premier conteneur

Vérifier que Docker sait télécharger une petite image et exécuter un conteneur.

1) Ouvrir **Docker Desktop**.
2) Attendre que Docker affiche un état du type :

> Docker Desktop is running

ou que l’icône Docker dans la barre des tâches indique que Docker est prêt.

3) Dans le terminal de Visual Studio Code, exécuter :

```
docker run --rm hello-world
```

| Partie | Signification |
|---|---|
| `docker` | J'utilise Docker. |
| `run` | Je lance un conteneur. |
| `--rm` | Docker supprimera le conteneur quand il aura terminé. |
| `hello-world` | Nom de l'image utilisée. |

Vous devez voir un message confirmant que Docker fonctionne du style :

```
Hello from Docker!
This message shows that your installation appears to be working correctly.
```

## Questions
1. Le conteneur `hello-world` affiche-t-il une page web ?  
2. Pourquoi n'a-t-on rien à arrêter après cette commande ?  

-----

# Exercice 2 – Lancer une application web déjà prête

Objectif : Lancer un serveur web dans un conteneur, puis y accéder avec votre navigateur.

## Étape 1 : Lancer le serveur

Cette commande est identique dans les deux parcours :
```bash
docker run -d --name nginx-demo -p 8080:80 nginx:alpine
```

| Partie | Signification |
|---|---|
| `-d` | L'application reste lancée en arrière-plan. |
| `--name nginx-demo` | Nous donnons un nom au conteneur. |
| `-p 8080:80` | Le navigateur utilisera le port 8080 de votre environnement pour atteindre le port 80 du conteneur. |
| `nginx:alpine` | Image contenant un serveur web léger déjà prêt. |

## Étape 2 : Vérifier dans le navigateur

Ouvrez :
```
http://localhost:8080
```

Vous devez voir une page indiquant que Nginx fonctionne.

## Étape 3 : Observer le conteneur

```bash
docker ps
```

Puis :
```bash
docker logs nginx-demo
```



## Étape 4 : Arrêter et supprimer proprement

```bash
docker stop nginx-demo
docker rm nginx-demo
docker ps
```

### Questions

1. Quelle différence principale observez-vous entre le conteneur `hello-world` et le conteneur `nginx-demo` ?
2. Quel est le nom du conteneur ?  
3.  Pourquoi on utilise le port `8080` ?  
4. Lorsque vous ouvrez `http://localhost:8080`, où se trouve réellement le serveur Nginx qui répond à la requête ?
5. Dans `-p 8080:80`, que représente le port `8080` ? Que représente le port `80` ?
6. Que se passerait-il si un autre service utilisait déjà le port `8080` sur votre machine ?
7. Quelles informations importantes peut-on lire avec `docker ps` ?
8. À quoi servent les logs affichés par `docker logs nginx-demo` dans une démarche DevOps ?

---

# Exercice 3 : Afficher une page personnalisée

On va afficher le fichier `index.html` du dépôt git, grâce au serveur Nginx conteneurisé.

## Étape 1 : Aller dans le bon dossier

### Parcours A
```powershell
Set-Location $HOME\Documents\INF236\devops-1\mise-en-place\exercices\01-premier-site
Get-ChildItem
```

### Parcours B – Ubuntu
```bash
cd ~/INF236/devops-1/mise-en-place/exercices/01-premier-site
ls
```

Vous devez voir :
```
index.html
```

## Étape 2 : Lancer le serveur avec la page perso

### Parcours A
```powershell
docker run -d --name site-test -p 8080:80 -v "${PWD}:/usr/share/nginx/html:ro" nginx:alpine
```

### Parcours B 
```bash
docker run -d --name site-test -p 8080:80 -v "$PWD:/usr/share/nginx/html:ro" nginx:alpine
```

## Étape 3 

Dans le navigateur :
```
http://localhost:8080
```

Vous devez voir une page :
```
Première page servie depuis un conteneur
```

## Étape 4 : Nettoyer

```bash
docker stop site-test
docker rm site-test
```

---

### Questions

1. Que signifie `$PWD` dans la commande Linux ? Que représente `${PWD}` dans la commande PowerShell ?
2. Pourquoi monte-t-on le dossier local dans `/usr/share/nginx/html` précisément ?
3. Que signifie l’option `:ro` à la fin du montage de volume ?
4. Pourquoi est-il préférable que le conteneur ait seulement un accès en lecture au fichier `index.html` dans cet exercice ?
5. Le fichier `index.html` est-il copié définitivement dans l’image `nginx:alpine` ?
6. Si vous modifiez le fichier `index.html` sur votre machine puis actualisez la page dans le navigateur, que pensez-vous qu’il va se passer ? Pourquoi ?
7. Quelle différence y a-t-il entre utiliser un volume avec `-v` et créer une nouvelle image Docker contenant directement le fichier `index.html` ?
8. Que se passerait-il si vous n’étiez pas dans le bon dossier au moment de lancer la commande Docker ?
9. Quel est l’intérêt des conteneurs pour un développeur ou une équipe DevOps ?

-----------

# Comprendre une erreur de port

Vous lancez le serveur web sur le port `9090`, mais vous essayez d'ouvrir le port `8080`.

```bash
docker run -d --name diagnostic-web -p 9090:80 nginx:alpine
```

Essayez :
```
http://localhost:8080
```

La page ne s'affiche pas.



1. Observer

```bash
docker ps
```

Ou depuis docker desktop pour retrouver le port publié

3. Corriger votre action

Ouvrez :
```
http://localhost:9090
```

4. Nettoyer

```bash
docker stop diagnostic-web
docker rm diagnostic-web
```

## 
