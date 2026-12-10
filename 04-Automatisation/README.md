
# Automatisation PowerShell – Projet NOVA

## 1. Contexte du projet

Dans le cadre de mon laboratoire personnel NOVA,
j'ai développé un script PowerShell permettant
d'automatiser la création des comptes utilisateurs
dans un environnement Active Directory.

Cette automatisation répond à un besoin courant
en entreprise : faciliter l'intégration de nouveaux
collaborateurs tout en réduisant les tâches répétitives
et les risques d'erreurs humaines.

## 2. Objectifs

- Automatiser la création des utilisateurs Active Directory.
- Importer les données depuis un fichier CSV.
- Affecter les utilisateurs aux unités d'organisation.
- Ajouter les utilisateurs aux groupes correspondants.
- Détecter les comptes existants.
- Gérer les erreurs et les exceptions.
- Journaliser les opérations effectuées.

## 3. Environnement technique

| Paramètre | Valeur |
|---|---|
| Serveur | SRV-DC01 |
| Adresse IP | 192.168.20.10 |
| Domaine | nova.local |
| Langage | PowerShell |
| Module | ActiveDirectory |
| Source des données | Fichier CSV |
| Annuaire | Active Directory Domain Services |

## 4. Technologies et fonctions utilisées

| Fonction | Utilisation |
|---|---|
| Import-Module | Chargement du module ActiveDirectory |
| Import-Csv | Importation des données utilisateurs |
| foreach | Traitement de chaque utilisateur |
| Hashtable | Correspondance entre services, OU et groupes |
| Get-ADUser | Vérification des comptes existants |
| New-ADUser | Création des comptes utilisateurs |
| Add-ADGroupMember | Affectation aux groupes |
| try/catch | Gestion des exceptions |
| Out-File | Journalisation des opérations |

## 5. Organisation des utilisateurs

| Service | Unité d'organisation | Groupe global |
|---|---|---|
| Direction | Direction | GG_Direction |
| Informatique | Informatique | GG_Informatique |
| Commercial | Commercial | GG_Commercial |
| Ressources humaines | RH | GG_RH |

## 6. Principe de fonctionnement

```mermaid
flowchart TD
    A["Fichier utilisateurs.csv"]
    B["Importation des données"]
    C["Traitement des utilisateurs"]
    D{"Service valide ?"}
    E{"Compte existant ?"}
    F["Création du compte AD"]
    G["Ajout au groupe"]
    H["Journalisation du succès"]
    I["Journalisation de l'erreur"]
    J["Compte ignoré"]
    K["Utilisateur suivant"]

    A --> B
    B --> C
    C --> D
    D -->|Non| I
    D -->|Oui| E
    E -->|Oui| J
    E -->|Non| F
    F --> G
    G --> H
    F -.->|Exception| I
    G -.->|Exception| I
    H --> K
    I --> K
    J --> K

    style H fill:#d4edda,color:#155724
    style I fill:#f8d7da,color:#721c24
    style J fill:#fff3cd,color:#856404
```

## 7. Intérêts de l'automatisation

- Réduction du temps de traitement.
- Standardisation de la création des comptes.
- Réduction des erreurs de saisie.
- Respect de l'organisation Active Directory.
- Traçabilité des opérations.
- Simplification des tâches d'administration.
- Facilitation de l'intégration des collaborateurs.

## 8. Sécurité

La version destinée à la publication est adaptée
afin de ne contenir aucun mot de passe en clair.

Les données utilisateurs employées dans ce projet
sont fictives et exclusivement destinées au laboratoire.

## 9. Compétences mobilisées

- Administration Active Directory.
- Programmation PowerShell.
- Automatisation des tâches d'administration.
- Manipulation de fichiers CSV.
- Utilisation des variables et des boucles.
- Utilisation des tables de hachage.
- Gestion des erreurs.
- Journalisation et traçabilité.
- Documentation technique.

## 10. État du projet

Le script initial a été développé dans le cadre
de travaux pratiques sur mon laboratoire NOVA.

La version destinée à GitHub intègre des adaptations
de sécurité et devra faire l'objet de nouveaux tests
lorsque le laboratoire sera de nouveau accessible.

[Retour à la présentation générale du projet NOVA](../README.md)
