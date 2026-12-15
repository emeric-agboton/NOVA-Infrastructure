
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

Le dossier parent contenait des autorisations héritées pour BUILTIN\\Utilisateurs. Sur les quatre dossiers de service, les entrées équivalentes étaient explicites (absence du marqueur (I) dans icacls), avec des droits RX et de création. Elles permettaient notamment à Sarah de lister les quatre partages avant correction. Le contrôle total SMB accordé aux utilisateurs authentifiés laissait les ACL NTFS déterminer les restrictions effectives.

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

Le 14 décembre 2026, sauvegarde préalable des DACL (5 objets, 0 échec) :

```powershell
icacls "C:\Partages" /save "C:\Sauvegardes\Permissions-NTFS-Avant-Correction.txt" /T
```

Correction pilote sur RH, puis extension le 15 décembre à Direction, Informatique et Commercial :

```powershell
icacls "C:\Partages\RH" /remove:g "*S-1-5-32-545"
icacls "C:\Partages\Direction" /remove:g "*S-1-5-32-545"
icacls "C:\Partages\Informatique" /remove:g "*S-1-5-32-545"
icacls "C:\Partages\Commercial" /remove:g "*S-1-5-32-545"
```

Le SID désigne BUILTIN\\Utilisateurs, indépendamment de la langue. Les quatre commandes ont réussi. Les ACL finales ont été vérifiées avec icacls : groupe DL correspondant (M), Administrateurs et Système (F), Créateur propriétaire (OI)(CI)(IO)(F). Aucun test de restauration de la sauvegarde n'a été réalisé.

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

Tests du 14–15 décembre 2026 :

| Compte | Commercial | RH | Direction | Informatique |
|---|---|---|---|---|
| Sarah Diallo | Autorisé | Refusé | Refusé | Refusé |
| Julie Robert | Refusé | Autorisé | Refusé | Refusé |
| Claire Martin | Refusé | Refusé | Autorisé | Refusé |
| Lucas Bernard | Refusé | Refusé | Refusé | Autorisé |

Les quatre comptes ont réalisé avec succès la création, la lecture, la modification et la suppression de leur fichier de test. Test-Path a renvoyé False après suppression. Sarah a utilisé le lecteur S:. Les ACL administratives sont conservées ; un test fonctionnel administratif distinct n'est pas documenté.

La vérification du listage a été automatisée avec Get-ChildItem -ErrorAction Stop et try/catch. Les refus d'accès ont été distingués des autres erreurs.

## 15. Commandes complémentaires de diagnostic

Affichage des permissions NTFS :

```cmd
icacls "C:\Partages\Commercial"
```

Affichage des listes de contrôle d'accès
avec PowerShell :

```powershell
Get-Acl -Path "C:\Partages\Commercial" |
    Format-List
```

Affichage des autorisations d'un partage SMB :

```powershell
Get-SmbShareAccess -Name "Commercial"
```

Ces commandes constituent des outils complémentaires
de diagnostic.

Les chemins correspondent au laboratoire NOVA.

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

Les preuves ont été collectées les 14 et 15 décembre 2026. Consulter [les preuves du diagnostic NTFS](../06-Captures/Index-Preuves.md#05-depannage).

## Documentation associée

- [Active Directory](../02-Windows-Server/01-Active-Directory.md)
- [Stratégies de groupe](../02-Windows-Server/03-GPO.md)
- [AGDLP et partages réseau](../02-Windows-Server/04-AGDLP-Partages.md)

[Retour au registre des incidents](./README.md)
