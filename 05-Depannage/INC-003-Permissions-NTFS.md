
# INC-003 – Problème de permissions NTFS et d'héritage

## 1. Identification de l'incident

| Paramètre | Information |
|---|---|
| Référence | INC-003 |
| Catégorie | Systèmes et sécurité |
| Environnement | Laboratoire NOVA |
| Serveur concerné | SRV-DC01 |
| Technologie | NTFS / Active Directory |
| Méthode de gestion | AGDLP |
| Statut | Résolu |

## 2. Description de l'incident

Lors de la configuration des dossiers partagés
de l'entreprise fictive NOVA, un problème
de gestion des permissions a été rencontré.

Les autorisations héritées des dossiers parents
interféraient avec les permissions spécifiques
attribuées aux groupes de sécurité.

L'objectif était de garantir que chaque utilisateur
dispose uniquement des droits correspondant
à son service.

## 3. Environnement technique

| Service | Groupe global | Groupe local de domaine |
|---|---|---|
| Direction | GG_Direction | DL_Direction_Modif |
| Informatique | GG_Informatique | DL_Informatique_Modif |
| Commercial | GG_Commercial | DL_Commercial_Modif |
| RH | GG_RH | DL_RH_Modif |

Les autorisations sont administrées selon
la méthode AGDLP.

## 4. Symptômes observés

- Permissions héritées présentes sur les dossiers.
- Difficulté à obtenir les restrictions souhaitées.
- Risque d'accès à des ressources non autorisées.
- Incohérence entre les droits souhaités
  et les droits effectifs.

## 5. Impact de l'incident

Une mauvaise configuration des permissions
peut entraîner :

- Un accès non autorisé aux documents.
- Une impossibilité d'accéder aux ressources nécessaires.
- Une modification non autorisée des fichiers.
- Une atteinte à la confidentialité des données.
- Une augmentation des demandes de support.

## 6. Hypothèses de diagnostic

| Hypothèse | Vérification |
|---|---|
| Mauvaise appartenance à un groupe | Active Directory |
| Imbrication AGDLP incorrecte | Membres des groupes |
| Permissions NTFS incorrectes | Onglet Sécurité |
| Héritage non maîtrisé | Paramètres de sécurité avancés |
| Autorisations de partage incorrectes | Propriétés du partage |
| Droits effectifs incorrects | Onglet Accès effectif |

## 7. Démarche de diagnostic

### Vérification des groupes Active Directory

Commandes PowerShell utiles :

```powershell
Get-ADGroupMember -Identity "GG_Commercial"
Get-ADGroupMember -Identity "DL_Commercial_Modif"
```

Ces commandes permettent de vérifier
l'appartenance des utilisateurs aux groupes
et l'imbrication des groupes de sécurité.

### Vérification des groupes de l'utilisateur

Depuis une session utilisateur :

```cmd
whoami /groups
```

Cette commande affiche les groupes présents
dans le jeton de sécurité de l'utilisateur.

### Vérification des permissions NTFS

Depuis les propriétés du dossier :

1. Ouvrir les propriétés du dossier.
2. Sélectionner l'onglet Sécurité.
3. Ouvrir les paramètres avancés.
4. Identifier les autorisations explicites.
5. Identifier les autorisations héritées.
6. Vérifier les droits effectifs.

## 8. Cause identifiée

Le problème était lié à l'héritage des permissions
NTFS depuis les dossiers parents.

Certaines autorisations héritées ne correspondaient
pas aux restrictions souhaitées pour les ressources
de chaque service.

L'héritage devait donc être maîtrisé afin de respecter
la politique d'accès définie dans le laboratoire.

## 9. Schéma du problème

```mermaid
flowchart TD
    A["Dossier parent"]
    B["Permissions heritees"]
    C["Dossier Commercial"]
    D["Permissions AGDLP"]
    E["Droits effectifs non conformes"]

    A --> B
    B --> C
    D --> C
    C --> E

    style B fill:#fff3cd,color:#856404
    style E fill:#f8d7da,color:#721c24
```

## 10. Solution apportée

La configuration des permissions et de l'héritage
a été revue afin de limiter les accès
aux groupes de sécurité appropriés.

La démarche de correction repose sur :

- L'identification des autorisations héritées.
- La maîtrise de l'héritage sur les dossiers concernés.
- La conservation des droits administratifs nécessaires.
- La suppression des autorisations non justifiées.
- L'attribution des droits aux groupes locaux de domaine.
- La vérification des accès avec les comptes utilisateurs.

La configuration exacte des entrées de contrôle
d'accès devra être confirmée lors de la prochaine
session de laboratoire.

## 11. Exemple de configuration AGDLP

Pour le service Commercial :

| Élément | Valeur |
|---|---|
| Utilisateur | Sarah Diallo |
| Identifiant | sdiallo |
| Groupe global | GG_Commercial |
| Groupe local de domaine | DL_Commercial_Modif |
| Ressource | Dossier Commercial |
| Permission attendue | Modification |

## 12. Schéma après correction

```mermaid
flowchart TD
    A["Sarah Diallo - sdiallo"]
    G["GG_Commercial"]
    DL["DL_Commercial_Modif"]
    P["Permission NTFS - Modification"]
    R["Dossier Commercial"]
    U["Utilisateur non autorise"]
    X["Acces refuse"]

    A --> G
    G --> DL
    DL --> P
    P --> R
    U --> X

    style A fill:#d4edda,color:#155724
    style R fill:#d4edda,color:#155724
    style X fill:#f8d7da,color:#721c24
```

## 13. Autorisations de partage et permissions NTFS

Lors d'un accès distant à un dossier partagé,
les autorisations de partage et les permissions NTFS
s'appliquent conjointement.

| Autorisation de partage | Permission NTFS | Accès effectif via SMB |
|---|---|---|
| Contrôle total | Lecture | Lecture |
| Lecture | Modification | Lecture |
| Contrôle total | Modification | Modification |
| Lecture | Aucun accès | Accès refusé |

Ces exemples illustrent le principe général
de combinaison des deux niveaux d'autorisation.

Les droits réels dépendent également des appartenances
aux groupes et des entrées de contrôle d'accès.

## 14. Validation de la résolution

La configuration de l'héritage a été corrigée
afin de respecter la logique de gestion des accès.

Les tests suivants devront être documentés
lors de la prochaine session de laboratoire :

| Test | Résultat attendu |
|---|---|
| Accès d'un utilisateur Commercial | Autorisé |
| Création d'un fichier par un utilisateur autorisé | Réussie |
| Modification d'un fichier | Autorisée |
| Suppression d'un fichier | Autorisée |
| Accès d'un utilisateur sans autorisation | Refusé |
| Accès administratif | Conservé |
| Mappage du lecteur réseau par GPO | Fonctionnel |

## 15. Commandes complémentaires de diagnostic

Affichage des permissions NTFS :

```cmd
icacls "C:\Commercial"
```

Affichage des listes de contrôle d'accès
avec PowerShell :

```powershell
Get-Acl -Path "C:\Commercial" |
    Format-List
```

Affichage des autorisations d'un partage SMB :

```powershell
Get-SmbShareAccess -Name "Commercial"
```

Ces commandes constituent des outils complémentaires
de diagnostic.

Les chemins et noms de partage sont illustratifs
et doivent être adaptés à la configuration réelle.

## 16. Mesures préventives proposées

- Appliquer le principe du moindre privilège.
- Attribuer les permissions aux groupes plutôt
  qu'aux utilisateurs individuellement.
- Respecter la méthode AGDLP.
- Documenter les droits d'accès aux ressources.
- Vérifier les permissions héritées.
- Tester les accès avec des comptes standards.
- Contrôler régulièrement les appartenances aux groupes.
- Éviter les autorisations de refus explicites inutiles.
- Conserver les accès administratifs nécessaires.

## 17. Retour d'expérience

Cet incident m'a permis de comprendre
que l'appartenance à un groupe Active Directory
ne suffit pas à garantir des droits d'accès conformes.

Il est également nécessaire de maîtriser
les permissions NTFS, les autorisations de partage
et les mécanismes d'héritage.

La méthode AGDLP facilite la centralisation
et la maintenance des autorisations dans
un environnement professionnel.

## 18. Compétences mobilisées

- Administration Windows Server.
- Administration Active Directory.
- Gestion des groupes de sécurité.
- Application de la méthode AGDLP.
- Gestion des permissions NTFS.
- Gestion des partages SMB.
- Contrôle des droits d'accès.
- Sécurisation des ressources.
- Diagnostic des incidents.
- Support aux utilisateurs.
- Documentation technique.

## 19. Preuves techniques

Les captures des paramètres de sécurité avancés,
des permissions NTFS et des tests d'accès
seront ajoutées lorsque le laboratoire
sera de nouveau accessible.

## Documentation associée

- [Active Directory](../02-Windows-Server/01-Active-Directory.md)
- [Stratégies de groupe](../02-Windows-Server/03-GPO.md)
- [AGDLP et partages réseau](../02-Windows-Server/04-AGDLP-Partages.md)

[Retour au registre des incidents](./README.md)
