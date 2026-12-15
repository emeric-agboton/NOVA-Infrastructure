
# Serveur de fichiers Samba – Projet NOVA

## 1. Objectifs

- Installer et configurer un serveur Samba.
- Assurer l'interopérabilité entre Windows et Linux.
- Créer une ressource réseau partagée.
- Contrôler les accès à l'aide des groupes Linux.
- Configurer l'authentification Samba.
- Vérifier les accès et les permissions.

## 2. Environnement technique

| Paramètre | Valeur |
|---|---|
| Serveur | SRV-LNX01 |
| Système | Ubuntu Server 24.04 LTS |
| Adresse IP | 192.168.20.20/24 |
| Service | Samba |
| Protocole | SMB |
| Port principal | TCP 445 |
| Groupe autorisé | commercial |
| Utilisateur autorisé | alice |
| Utilisateur non autorisé | bob |

## 3. Installation de Samba

Mise à jour du système :

```bash
sudo apt update
sudo apt upgrade -y
```

Installation du paquet Samba :

```bash
sudo apt install samba -y
```

Vérification de la version et du service :

```bash
smbd --version
systemctl status smbd
```

Version utilisée lors du laboratoire : Samba 4.19.5-Ubuntu.

Le fonctionnement et le démarrage automatique du service
ont également été vérifiés après redémarrage du serveur.

## 4. Création du dossier partagé

```bash
sudo mkdir -p /srv/partage-commercial
```

Vérification du groupe commercial existant :

```bash
getent group commercial
```

Attribution du propriétaire et du groupe :

```bash
sudo chown root:commercial /srv/partage-commercial
```

Configuration des permissions :

```bash
sudo chmod 770 /srv/partage-commercial
```

Vérification :

```bash
ls -ld /srv/partage-commercial
```

Les permissions obtenues permettent au propriétaire
et aux membres du groupe commercial d'accéder au dossier.

Les autres utilisateurs ne disposent d'aucun droit.

## 5. Configuration du partage Samba

Modification du fichier de configuration :

```bash
sudo nano /etc/samba/smb.conf
```

Ajout du bloc suivant :

```ini
[Commercial]
    path = /srv/partage-commercial
    browseable = yes
    read only = no
    valid users = @commercial
```

### Explication des paramètres

| Paramètre | Fonction |
|---|---|
| path | Chemin du dossier partagé |
| browseable | Rend le partage visible lors de la navigation SMB |
| read only | Autorise l'écriture lorsqu'il est défini sur no |
| valid users | Limite l'accès aux membres du groupe commercial |

## 6. Validation de la configuration

Vérification de la syntaxe du fichier :

```bash
testparm
```

Résultat obtenu :

```text
Loaded services file OK.
```

Cette vérification permet de détecter les erreurs
de configuration avant le redémarrage du service.

## 7. Authentification Samba

Ajout du compte Linux Alice à la base des utilisateurs Samba :

```bash
sudo smbpasswd -a alice
```

L'authentification Samba utilise une base de comptes
distincte de l'authentification locale Linux.

Redémarrage et vérification du service :

```bash
sudo systemctl restart smbd
systemctl status smbd
```

## 8. Accès depuis Windows

Depuis l'Explorateur de fichiers Windows,
utilisation du chemin UNC suivant :

```text
\\192.168.20.20\Commercial
```

Authentification avec le compte Samba Alice.

Un fichier texte a été créé depuis Windows
afin de vérifier les droits d'écriture.

Vérification depuis le serveur Linux :

```bash
su - alice
ls -l /srv/partage-commercial
```

Le fichier créé depuis Windows était bien présent
dans le dossier partagé Linux.

## 9. Contrôle des accès

Les accès reposent sur deux niveaux de contrôle :

- Les autorisations définies dans Samba.
- Les permissions du système de fichiers Linux.

```mermaid
flowchart TD
    A["Poste Windows"]
    B["Connexion SMB - TCP 445"]
    C["Authentification Samba"]
    D{"Autorisé par Samba ?"}
    E{"Permissions Linux suffisantes ?"}
    F["Accès au partage Commercial"]
    G["Accès refusé"]

    A --> B
    B --> C
    C --> D
    D -->|Oui| E
    D -->|Non| G
    E -->|Oui| F
    E -->|Non| G

    style F fill:#d4edda,color:#155724
    style G fill:#f8d7da,color:#721c24
```

## 10. Résultats des tests

| Test | Résultat |
|---|---|
| Démarrage du service Samba | Réussi |
| Validation avec testparm | Réussi |
| Connexion Windows avec Alice | Réussi |
| Création d'un fichier depuis Windows | Réussi |
| Vérification du fichier sous Linux | Réussi |
| Accès local Linux avec Alice | Autorisé |
| Accès local Linux avec Bob | Refusé |
| Accès SMB avec Bob depuis Windows | Refusé (erreur système 5) |
| Accès SMB avec Bob via smbclient | Refusé (NT_STATUS_ACCESS_DENIED) |
| Création, lecture, modification, suppression avec Alice | Réussies depuis Windows et smbclient |

Le refus d'accès local de Bob confirme le bon
fonctionnement des permissions Linux.

### Validation du 15 décembre 2026

Bob a été ajouté à la base Samba sans être ajouté au groupe commercial. Les tests avec smbclient ont confirmé le refus au niveau du partage. Les erreurs NT_STATUS_LOGON_FAILURE rencontrées lors d'autres essais relèvent de l'authentification, et non de la validation des autorisations ; après réinitialisation du mot de passe Samba, le refus NT_STATUS_ACCESS_DENIED a été obtenu de nouveau après maintenance.

Depuis CLIENT01 (192.168.20.100), le port TCP 445 a répondu. Le lecteur Z: a été connecté temporairement avec `net use Z: \\192.168.20.20\Commercial * /user:alice /persistent:no`. Création, écriture, ajout de contenu, lecture et suppression d'un fichier de test ont réussi. Le contenu a été vérifié côté Linux avant suppression. Après déconnexion de Z:, Bob a reçu l'erreur système 5 ; les erreurs 1326 précédentes ne prouvaient pas le cloisonnement.

La commande Get-SmbConnection a été refusée dans la session Windows utilisée. Le contrôle côté serveur avec `sudo smbstatus` a confirmé Alice, l'adresse du client, le partage Commercial, SMB 3.1.1 et la signature AES-128-GMAC (chiffrement non indiqué).

Samba fonctionne en mode autonome, avec des comptes locaux Samba, et non avec une authentification Active Directory. Le fichier créé depuis Windows avait le propriétaire alice:alice et le mode 0744. L'héritage du groupe commercial et les droits d'écriture entre plusieurs membres restent des pistes d'amélioration.

## 11. Méthode de diagnostic

En cas de problème d'accès au partage :

```mermaid
flowchart TD
    A["Incident Samba"]
    B["Vérifier la connectivité réseau"]
    C["Vérifier le service smbd"]
    D["Contrôler le port TCP 445"]
    E["Vérifier smb.conf avec testparm"]
    F["Contrôler les comptes et groupes"]
    G["Vérifier les permissions Linux"]
    H["Analyser les journaux"]
    I["Corriger et tester de nouveau"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
    H --> I
```

Commandes utiles au diagnostic :

```bash
systemctl status smbd
sudo ss -tlnp | grep :445
testparm
getent group commercial
id alice
ls -ld /srv/partage-commercial
sudo pdbedit -L
sudo journalctl -u smbd -n 20
```

## 12. Compétences mobilisées

- Administration Linux.
- Installation et configuration de Samba.
- Interopérabilité Windows et Linux.
- Gestion des partages SMB.
- Gestion des utilisateurs et des groupes.
- Contrôle des permissions Unix.
- Authentification réseau.
- Diagnostic des incidents.
- Documentation technique.

## 13. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

[Preuves Samba et interopérabilité](../06-Captures/Index-Preuves.md#03-linux-server).

[Retour à la documentation Linux](./README.md)
