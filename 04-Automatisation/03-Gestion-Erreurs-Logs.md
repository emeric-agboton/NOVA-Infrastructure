
# Gestion des erreurs et journalisation PowerShell – Projet NOVA

## 1. Objectifs

- Anticiper les erreurs lors de l'exécution du script.
- Éviter les interruptions inutiles du traitement.
- Identifier les opérations réussies et échouées.
- Assurer la traçabilité des actions.
- Faciliter le diagnostic des anomalies.
- Améliorer la fiabilité de l'automatisation.

## 2. Risques identifiés

| Situation | Conséquence possible |
|---|---|
| Compte utilisateur déjà existant | Tentative de création en double |
| Service inconnu | Affectation impossible |
| OU inexistante | Échec de la création du compte |
| Groupe inexistant | Échec de l'affectation |
| Mot de passe non conforme | Échec de la création ou de l'activation |
| Autorisations insuffisantes | Refus de l'opération |
| Active Directory indisponible | Échec du traitement |

## 3. Gestion des exceptions avec try/catch

La structure try/catch permet d'intercepter
les erreurs bloquantes et de définir
le comportement du script en cas d'échec.

```powershell
try {
    New-ADUser @Parametres -ErrorAction Stop

    Write-Host "Utilisateur cree avec succes"
}
catch {
    Write-Warning "Erreur : $($_.Exception.Message)"
}
```

Dans cet exemple, la variable $Parametres représente
une table de hachage contenant les paramètres
nécessaires à la création du compte.

## 4. Utilisation de ErrorAction Stop

```powershell
-ErrorAction Stop
```

Ce paramètre permet de transformer certaines erreurs
non bloquantes en erreurs bloquantes afin qu'elles
puissent être interceptées par le bloc catch.

Il est notamment utilisé avec :

- Get-ADUser
- New-ADUser
- Add-ADGroupMember

## 5. Vérification du service

Avant de créer un utilisateur, le script vérifie
que son service existe dans la configuration.

```powershell
if (-not $Config.ContainsKey($Utilisateur.Service)) {
    Write-Warning "Service inconnu"
    continue
}
```

L'instruction continue permet de passer directement
à l'utilisateur suivant dans la boucle foreach.

## 6. Détection des comptes existants

```powershell
$Login = $Utilisateur.Login

$CompteExistant = Get-ADUser -Filter {
    SamAccountName -eq $Login
} -ErrorAction Stop

if ($CompteExistant) {
    Write-Warning "Le compte $Login existe deja."
    continue
}
```

Cette vérification évite de tenter de recréer
un compte déjà présent dans Active Directory.

## 7. Mise en place de la journalisation

Définition du fichier de journalisation :

```powershell
$Log = "C:\Scripts\creation-utilisateurs.log"
```

Ajout de la date et de l'heure :

```powershell
$Date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
```

Enregistrement d'une opération :

```powershell
"$Date - SUCCESS - Compte cree : $Login" |
    Out-File -FilePath $Log -Append -Encoding utf8
```

Le paramètre Append permet de conserver
les événements précédemment enregistrés.

## 8. Niveaux de journalisation

| Niveau | Signification |
|---|---|
| INFO | Information générale |
| SUCCESS | Opération réussie |
| WARNING | Avertissement ou compte ignoré |
| ERROR | Échec d'une opération |

## 9. Fonction de journalisation

Pour améliorer la lisibilité et éviter
la répétition du code, une fonction de
journalisation peut être utilisée.

```powershell
function Write-Log {
    param (
        [string]$Niveau,
        [string]$Message
    )

    $Date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    "$Date - $Niveau - $Message" |
        Out-File -FilePath $Log -Append -Encoding utf8
}
```

Exemples d'utilisation :

```powershell
Write-Log -Niveau "INFO" -Message "Debut du traitement"

Write-Log -Niveau "SUCCESS" -Message "Compte cree"

Write-Log -Niveau "WARNING" -Message "Compte existant"

Write-Log -Niveau "ERROR" -Message "Service inconnu"
```

Cette fonction constitue une amélioration
proposée pour la version publiée sur GitHub.

## 10. Exemple de fichier journal

Exemple illustratif de résultats :

```text
2026-10-29 10:00:00 - INFO - Debut du traitement
2026-10-29 10:00:01 - SUCCESS - Compte cree : npetit
2026-10-29 10:00:02 - SUCCESS - Compte cree : hleroy
2026-10-29 10:00:03 - WARNING - Compte existant : emoreau
2026-10-29 10:00:04 - ERROR - Service inconnu : Marketing
2026-10-29 10:00:05 - INFO - Fin du traitement
```

Cet exemple est fictif et illustre le format
attendu du fichier de journalisation.

## 11. Schéma de gestion des erreurs

```mermaid
flowchart TD
    A["Lecture d'un utilisateur"]
    B{"Service valide ?"}
    C{"Compte existant ?"}
    D["Creation du compte AD"]
    E["Ajout au groupe"]
    F["Log SUCCESS"]
    G["Log WARNING"]
    H["Log ERROR"]
    I["Utilisateur suivant"]

    A --> B
    B -->|Non| H
    B -->|Oui| C
    C -->|Oui| G
    C -->|Non| D
    D --> E
    E --> F
    D -.->|Exception| H
    E -.->|Exception| H
    F --> I
    G --> I
    H --> I

    style F fill:#d4edda,color:#155724
    style G fill:#fff3cd,color:#856404
    style H fill:#f8d7da,color:#721c24
```

## 12. Scénarios de test

| Scénario | Résultat attendu |
|---|---|
| Nouvel utilisateur valide | SUCCESS |
| Utilisateur déjà existant | WARNING |
| Service Marketing non configuré | ERROR |
| OU inexistante | ERROR |
| Groupe inexistant | ERROR |
| Autorisations insuffisantes | ERROR |

La version adaptée du script devra être
validée à partir de ces différents scénarios.

## 13. Limites et améliorations possibles

- Détecter les créations partielles de comptes.
- Vérifier les OU et les groupes avant le traitement.
- Vérifier la disponibilité d'Active Directory.
- Générer un bilan des opérations.
- Contrôler la taille des fichiers journaux.
- Protéger les fichiers journaux contre les accès non autorisés.
- Mettre en place un mode de simulation.

Aucun mot de passe ne doit être enregistré
dans les fichiers journaux.

## 14. Intérêts pour une entreprise

- Traçabilité des opérations administratives.
- Identification rapide des anomalies.
- Facilitation du support technique.
- Réduction des interruptions de traitement.
- Amélioration de la maintenance des scripts.
- Standardisation des interventions.

## 15. Compétences mobilisées

- Programmation PowerShell.
- Gestion des exceptions.
- Structures conditionnelles.
- Création de fonctions.
- Journalisation des opérations.
- Diagnostic technique.
- Automatisation Active Directory.
- Documentation technique.

## 16. État de la documentation

La gestion des erreurs et la journalisation
ont été abordées lors de mes travaux pratiques
d'automatisation PowerShell.

La fonction Write-Log et les améliorations
proposées nécessitent une nouvelle validation
dans le laboratoire NOVA.

[Retour à la documentation PowerShell](./README.md)
