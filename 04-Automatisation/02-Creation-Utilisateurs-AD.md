
# Création automatisée des utilisateurs Active Directory – Projet NOVA

## 1. Objectifs

- Automatiser la création des comptes Active Directory.
- Vérifier l'existence des comptes avant leur création.
- Affecter les utilisateurs aux unités d'organisation.
- Ajouter automatiquement les utilisateurs aux groupes.
- Réduire les interventions manuelles.
- Standardiser l'intégration des nouveaux collaborateurs.

## 2. Prérequis

- Un domaine Active Directory opérationnel.
- Le module PowerShell ActiveDirectory.
- Les unités d'organisation existantes.
- Les groupes de sécurité existants.
- Un fichier CSV contenant les utilisateurs.
- Un compte disposant des autorisations nécessaires.

## 3. Chargement du module Active Directory

```powershell
Import-Module ActiveDirectory
```

Ce module permet d'utiliser les commandes PowerShell
nécessaires à l'administration d'Active Directory.

## 4. Importation des utilisateurs

```powershell
$Utilisateurs = Import-Csv "C:\Scripts\utilisateurs.csv"
```

Chaque utilisateur est ensuite traité individuellement
à l'aide d'une boucle foreach.

## 5. Vérification des comptes existants

Avant de créer un utilisateur, il est nécessaire
de vérifier si son identifiant existe déjà.

```powershell
$Login = $Utilisateur.Login

$CompteExistant = Get-ADUser -Filter {
    SamAccountName -eq $Login
}

if ($CompteExistant) {
    Write-Warning "Le compte $Login existe deja."
    continue
}
```

Cette vérification permet d'éviter la création
de comptes en double.

Elle doit être utilisée dans la boucle foreach.

## 6. Gestion du mot de passe

Pour la version destinée à GitHub, le mot de passe
initial est saisi de manière interactive.

```powershell
$MotDePasse = Read-Host "Mot de passe initial" -AsSecureString
```

Cette méthode évite de stocker un mot de passe
en clair dans le code source.

Dans un environnement de production, il est préférable
de prévoir un mot de passe initial unique par utilisateur
et une procédure sécurisée de transmission.

## 7. Création du compte Active Directory

```powershell
New-ADUser `
    -Name "$($Utilisateur.Prenom) $($Utilisateur.Nom)" `
    -GivenName $Utilisateur.Prenom `
    -Surname $Utilisateur.Nom `
    -SamAccountName $Utilisateur.Login `
    -UserPrincipalName "$($Utilisateur.Login)@nova.local" `
    -Path $OU `
    -AccountPassword $MotDePasse `
    -Enabled $false `
    -ChangePasswordAtLogon $true `
    -ErrorAction Stop
```

### Explication des paramètres

| Paramètre | Fonction |
|---|---|
| Name | Nom complet de l'utilisateur |
| GivenName | Prénom |
| Surname | Nom de famille |
| SamAccountName | Identifiant de connexion |
| UserPrincipalName | Identifiant au format utilisateur@domaine |
| Path | Unité d'organisation de destination |
| AccountPassword | Mot de passe initial |
| Enabled | Activation du compte |
| ChangePasswordAtLogon | Changement du mot de passe à la première connexion |
| ErrorAction Stop | Interruption de la commande en cas d'erreur |

## 8. Affectation au groupe Active Directory

Après la création du compte, l'utilisateur est ajouté
au groupe correspondant à son service.

```powershell
Add-ADGroupMember `
    -Identity $Groupe `
    -Members $Utilisateur.Login `
    -ErrorAction Stop
```

Une fois l'affectation réussie, activer le compte :

```powershell
Enable-ADAccount -Identity $Utilisateur.Login -ErrorAction Stop
```

Les variables $OU et $Groupe sont récupérées
depuis la table de hachage de configuration.

## 9. Exemple de traitement

| Utilisateur | Identifiant | OU | Groupe |
|---|---|---|---|
| Nina Petit | npetit | Commercial | GG_Commercial |
| Hugo Leroy | hleroy | RH | GG_RH |
| Emma Moreau | emoreau | Informatique | GG_Informatique |
| Paul Durand | pdurand | Direction | GG_Direction |

## 10. Schéma de fonctionnement

```mermaid
flowchart TD
    A["Utilisateur issu du CSV"]
    B{"Service reconnu ?"}
    C{"Compte existant ?"}
    D["Recuperation de l'OU et du groupe"]
    E["New-ADUser"]
    F["Add-ADGroupMember"]
    G["Compte cree et affecte"]
    H["Compte ignore"]
    I["Erreur journalisee"]

    A --> B
    B -->|Non| I
    B -->|Oui| C
    C -->|Oui| H
    C -->|Non| D
    D --> E
    E --> F
    F --> G
    E -.->|Exception| I
    F -.->|Exception| I

    style G fill:#d4edda,color:#155724
    style H fill:#fff3cd,color:#856404
    style I fill:#f8d7da,color:#721c24
```

## 11. Vérification des comptes créés

Commandes utiles pour vérifier les informations
d'un utilisateur :

```powershell
Get-ADUser -Identity npetit -Properties Enabled,MemberOf
```

Vérification des membres du groupe Commercial :

```powershell
Get-ADGroupMember -Identity "GG_Commercial"
```

Vérification des utilisateurs présents dans l'OU Commercial :

```powershell
Get-ADUser -Filter * `
    -SearchBase "OU=Commercial,OU=Utilisateurs,OU=NOVA,DC=nova,DC=local"
```

## 12. Intérêts pour une entreprise

- Automatisation de l'intégration des collaborateurs.
- Réduction des tâches administratives répétitives.
- Standardisation des comptes utilisateurs.
- Respect de l'organisation Active Directory.
- Réduction des erreurs d'affectation.
- Facilitation de la gestion des autorisations.

## 13. Limites et améliorations possibles

Si la création du compte réussit mais que son ajout
au groupe échoue, le compte existe malgré l'erreur et reste désactivé si l'affectation échoue avant activation. La reprise nécessite une vérification manuelle.

Une amélioration future consistera à détecter
et corriger ces créations partielles.

La génération de mots de passe individuels sécurisés
constitue également une piste d'amélioration.

## 14. Compétences mobilisées

- Administration Active Directory.
- Programmation PowerShell.
- Automatisation des tâches d'administration.
- Gestion des comptes utilisateurs.
- Gestion des groupes de sécurité.
- Manipulation des unités d'organisation.
- Vérification des opérations automatisées.
- Sécurisation des scripts.

## 15. État de la documentation

Documentation issue de mes travaux pratiques
d'automatisation PowerShell.

Les adaptations de sécurité apportées à la version
publiée nécessitent une nouvelle validation en laboratoire.

[Retour à la documentation PowerShell](./README.md)
