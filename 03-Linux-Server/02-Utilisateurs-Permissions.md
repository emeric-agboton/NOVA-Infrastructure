
# Gestion des utilisateurs et des permissions Linux – Projet NOVA

## 1. Objectifs

- Administrer les comptes utilisateurs Linux.
- Créer et gérer des groupes.
- Attribuer des permissions aux fichiers et dossiers.
- Contrôler les accès aux ressources.
- Vérifier l'efficacité des restrictions mises en place.

## 2. Environnement technique

- Serveur : SRV-LNX01
- Système : Ubuntu Server 24.04 LTS
- Adresse IP : 192.168.20.20/24
- Administration : ligne de commande et SSH

## 3. Création des utilisateurs

Deux comptes utilisateurs fictifs ont été créés
pour réaliser les tests de gestion des accès.

```bash
sudo adduser alice
sudo adduser bob
```

## 4. Création et administration des groupes

Création du groupe commercial :

```bash
sudo groupadd commercial
```

Ajout d'Alice au groupe commercial :

```bash
sudo usermod -aG commercial alice
```

Bob ne fait pas partie du groupe commercial.

### Vérification des appartenances

```bash
id alice
id bob
getent group commercial
```

## 5. Création d'une ressource

Création d'un dossier réservé au service Commercial :

```bash
sudo mkdir /srv/commercial
```

Attribution du dossier au propriétaire root
et au groupe commercial :

```bash
sudo chown root:commercial /srv/commercial
```

Configuration des permissions :

```bash
sudo chmod 770 /srv/commercial
```

## 6. Compréhension des permissions

| Valeur | Permission |
|---|---|
| 4 | Lecture (r) |
| 2 | Écriture (w) |
| 1 | Exécution ou traversée (x) |

Les permissions sont réparties entre trois catégories :

| Catégorie | Valeur | Droits |
|---|---|---|
| Propriétaire | 7 | rwx |
| Groupe | 7 | rwx |
| Autres | 0 | --- |

Vérification des permissions :

```bash
ls -ld /srv/commercial
```

Résultat attendu :

```text
drwxrwx--- root commercial
```

## 7. Tests de fonctionnement

### Test avec Alice

```bash
su - alice
whoami
cd /srv/commercial
touch test-alice.txt
```

Résultat : accès autorisé et création du fichier réussie.

Retour à la session précédente :

```bash
exit
```

### Test avec Bob

```bash
su - bob
cd /srv/commercial
```

Résultat : accès refusé.

```text
Permission denied
```

Les permissions mises en place fonctionnent conformément
aux objectifs du laboratoire.

## 8. Diagnostic d'un problème de permissions

En cas de refus d'accès :

1. Identifier l'utilisateur connecté avec whoami.
2. Vérifier son appartenance aux groupes avec id.
3. Vérifier le propriétaire et le groupe du dossier.
4. Contrôler les permissions avec ls -ld.
5. Identifier la cause du refus.
6. Corriger les droits si nécessaire.
7. Tester de nouveau avec le compte concerné.

### Illustration de la gestion des accès

```mermaid
flowchart TD
    A["Alice"] --> G["Groupe commercial"]
    G -->|Accès autorisé| D["/srv/commercial"]
    B["Bob - Hors du groupe"] -.->|Accès refusé| D
    D --> P["Propriétaire : root:commercial"]
    D --> M["Permissions : 770"]

    style A fill:#d4edda,color:#155724
    style G fill:#d4edda,color:#155724
    style B fill:#f8d7da,color:#721c24
```


## 9. Compétences mobilisées

- Administration des comptes utilisateurs Linux.
- Gestion des groupes.
- Gestion des permissions Unix.
- Utilisation de chmod et chown.
- Contrôle des accès aux ressources.
- Application du principe du moindre privilège.
- Diagnostic des problèmes d'autorisation.

## 10. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

Le 15 décembre 2026, les permissions 770 et le propriétaire root:commercial ont été confirmés pour /srv/commercial et /srv/partage-commercial. Alice a listé les deux dossiers et créé un fichier dans /srv/commercial. Bob a reçu Permission denied lors du listage de chaque dossier et de la tentative de création dans /srv/commercial. Les tests ont été exécutés via sudo -u, sous les identités respectives. Voir [l'index des captures](../06-Captures/README.md).

[Retour à la documentation Linux](./README.md)
