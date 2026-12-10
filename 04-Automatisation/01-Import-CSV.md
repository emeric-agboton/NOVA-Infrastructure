
# Importation des données CSV avec PowerShell – Projet NOVA

## 1. Objectifs

- Exploiter un fichier CSV avec PowerShell.
- Structurer les données des futurs utilisateurs.
- Parcourir automatiquement les enregistrements.
- Préparer la création des comptes Active Directory.
- Associer chaque utilisateur à son service.

## 2. Contexte

Dans une entreprise, le service informatique peut
recevoir une liste de nouveaux collaborateurs
dont les comptes doivent être créés.

L'utilisation d'un fichier CSV permet d'automatiser
le traitement de ces informations et de limiter
les saisies manuelles.

## 3. Structure du fichier CSV

Le fichier contient quatre colonnes :

| Colonne | Description |
|---|---|
| Prenom | Prénom de l'utilisateur |
| Nom | Nom de famille |
| Login | Identifiant de connexion |
| Service | Service de rattachement |

Exemple de données fictives :

```csv
Prenom,Nom,Login,Service
Nina,Petit,npetit,Commercial
Hugo,Leroy,hleroy,RH
Emma,Moreau,emoreau,Informatique
Paul,Durand,pdurand,Direction
```

## 4. Importation du fichier

```powershell
$Utilisateurs = Import-Csv "C:\Scripts\utilisateurs.csv"
```

La commande Import-Csv transforme chaque ligne
du fichier en un objet PowerShell.

La variable $Utilisateurs contient l'ensemble
des objets importés.

## 5. Parcours des utilisateurs

La boucle foreach permet de traiter chaque
utilisateur individuellement.

```powershell
foreach ($Utilisateur in $Utilisateurs) {
    Write-Host $Utilisateur.Prenom
    Write-Host $Utilisateur.Nom
    Write-Host $Utilisateur.Login
    Write-Host $Utilisateur.Service
}
```

Les propriétés de chaque objet correspondent
aux noms des colonnes du fichier CSV.

## 6. Correspondance entre services, OU et groupes

Une table de hachage permet d'associer chaque
service à son unité d'organisation et à son
groupe Active Directory.

```powershell
$Config = @{
    "Direction" = @{
        OU = "OU=Direction,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_Direction"
    }
    "Informatique" = @{
        OU = "OU=Informatique,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_Informatique"
    }
    "Commercial" = @{
        OU = "OU=Commercial,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_Commercial"
    }
    "RH" = @{
        OU = "OU=RH,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
        Groupe = "GG_RH"
    }
}
```

Récupération des informations correspondant
au service de l'utilisateur :

```powershell
$Service = $Utilisateur.Service
$OU = $Config[$Service].OU
$Groupe = $Config[$Service].Groupe
```

## 7. Schéma de traitement des données

```mermaid
flowchart TD
    A["Fichier utilisateurs.csv"]
    B["Import-Csv"]
    C["Collection d'objets PowerShell"]
    D["Boucle foreach"]
    E["Lecture du service"]
    F["Table de hachage Config"]
    G["Unite organisationnelle"]
    H["Groupe Active Directory"]
    I["Preparation de la creation du compte"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    F --> H
    G --> I
    H --> I
```

## 8. Validation du service

Avant de récupérer les informations de configuration,
il est nécessaire de vérifier que le service existe
dans la table de hachage.

```powershell
if (-not $Config.ContainsKey($Utilisateur.Service)) {
    Write-Warning "Service inconnu : $($Utilisateur.Service)"
    continue
}
```

Cette vérification, utilisée dans la boucle foreach,
permet d'ignorer un enregistrement dont le service
n'est pas reconnu et de poursuivre le traitement.

## 9. Intérêts de cette méthode

- Centralisation des données utilisateurs.
- Traitement automatisé de plusieurs comptes.
- Réduction des erreurs de saisie.
- Standardisation des affectations.
- Simplification de la maintenance du script.
- Possibilité de traiter un grand nombre de comptes.

## 10. Compétences mobilisées

- Manipulation des fichiers CSV.
- Programmation PowerShell.
- Gestion des variables et des objets.
- Utilisation des boucles foreach.
- Utilisation des tables de hachage.
- Structures conditionnelles.
- Préparation des opérations Active Directory.

## 11. État de la documentation

Documentation issue de mes travaux pratiques
d'automatisation PowerShell.

Les adaptations apportées à la version publiée
seront validées lors de prochains tests en laboratoire.

[Retour à la documentation PowerShell](./README.md)
