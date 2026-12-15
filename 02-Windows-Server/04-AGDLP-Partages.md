
# Gestion des partages réseau et méthode AGDLP – Projet NOVA

## 1. Objectifs

- Centraliser le stockage des fichiers de l'entreprise.
- Organiser les accès selon les services.
- Attribuer les permissions à travers les groupes de sécurité.
- Empêcher les accès non autorisés.
- Faciliter l'administration des droits d'accès.

## 2. Environnement technique

- Serveur : SRV-DC01
- Domaine : nova.local
- Annuaire : Active Directory
- Protocole de partage : SMB
- Système de fichiers : NTFS
- Méthode de gestion des permissions : AGDLP

## 3. Principe de la méthode AGDLP

La méthode AGDLP permet de structurer l'attribution
des permissions dans un environnement Active Directory.

- A : Accounts (comptes utilisateurs)
- G : Global Groups (groupes globaux)
- DL : Domain Local Groups (groupes de domaine local)
- P : Permissions (autorisations)

Les comptes utilisateurs sont intégrés aux groupes globaux.
Les groupes globaux sont intégrés aux groupes de domaine local.
Les permissions sont attribuées aux groupes de domaine local.

## 4. Groupes de sécurité

| Service | Groupe global | Groupe de domaine local |
|---|---|---|
| Direction | GG_Direction | DL_Direction_Modif |
| Informatique | GG_Informatique | DL_Informatique_Modif |
| Commercial | GG_Commercial | DL_Commercial_Modif |
| RH | GG_RH | DL_RH_Modif |

## 5. Création des dossiers partagés

Des dossiers partagés ont été créés sur SRV-DC01
pour les différents services de l'entreprise :

- Direction
- Informatique
- Commercial
- RH

Chaque service dispose de sa propre ressource.

## 6. Gestion des permissions

Les autorisations NTFS sont attribuées aux groupes
de domaine local correspondants.

| Ressource | Groupe autorisé | Permission |
|---|---|---|
| Direction | DL_Direction_Modif | Modification |
| Informatique | DL_Informatique_Modif | Modification |
| Commercial | DL_Commercial_Modif | Modification |
| RH | DL_RH_Modif | Modification |

L'attribution des droits par groupe facilite
l'intégration de nouveaux utilisateurs et la gestion
des changements de service.

## 7. Schéma de fonctionnement AGDLP

```mermaid
flowchart TD
    A["A - Sarah Diallo (sdiallo)"]
    G["G - GG_Commercial"]
    DL["DL - DL_Commercial_Modif"]
    P["P - Permission NTFS : Modification"]
    R["Dossier partagé Commercial"]

    A --> G
    G --> DL
    DL --> P
    P --> R
```

## 8. Mappage automatique du lecteur réseau

Une stratégie de groupe a été configurée afin
de connecter automatiquement le lecteur réseau S:
pour les utilisateurs du service Commercial.

## 9. Diagnostic des problèmes d'accès

En cas de refus d'accès à un dossier partagé :

1. Vérifier la connectivité réseau.
2. Vérifier l'accessibilité du serveur.
3. Vérifier l'appartenance de l'utilisateur aux groupes.
4. Vérifier l'imbrication des groupes AGDLP.
5. Contrôler les permissions de partage.
6. Contrôler les permissions NTFS et leur héritage.
7. Corriger les autorisations si nécessaire.
8. Tester de nouveau l'accès avec le compte utilisateur.

## 10. Compétences mobilisées

- Administration des groupes Active Directory.
- Application de la méthode AGDLP.
- Configuration des partages SMB.
- Gestion des permissions NTFS.
- Contrôle des accès aux ressources.
- Application du principe du moindre privilège.
- Diagnostic des incidents liés aux autorisations.

## 11. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

### Validation du 14–15 décembre 2026

Les quatre partages SMB pointent vers `C:\Partages\<Service>`. Les utilisateurs authentifiés disposent du contrôle total au niveau SMB ; la restriction est appliquée au niveau NTFS. Les entrées explicites BUILTIN\\Utilisateurs donnaient initialement des droits trop larges. Après sauvegarde des DACL avec icacls, elles ont été supprimées sur les quatre dossiers de service.

Les ACL finales conservent Administrateurs et Système (contrôle total), le groupe DL du service (modification), et Créateur propriétaire (contrôle total héritable, sans application au dossier lui-même).

| Compte testé | Commercial | RH | Direction | Informatique |
|---|---|---|---|---|
| sdiallo | Autorisé | Refusé | Refusé | Refusé |
| jrobert | Refusé | Autorisé | Refusé | Refusé |
| cmartin | Refusé | Refusé | Autorisé | Refusé |
| lbernard | Refusé | Refusé | Refusé | Autorisé |

Les 16 tests de listage sont conformes. La création, la lecture, la modification et la suppression de fichiers de test ont été validées pour les quatre comptes dans leur service, dont Sarah via S:. Les huit groupes de sécurité et leur imbrication ont été contrôlés.

Voir [INC-003](../05-Depannage/INC-003-Permissions-NTFS.md) pour le diagnostic. Les captures de validation sont disponibles dans [l'index des preuves](../06-Captures/Index-Preuves.md#05-depannage). Ces tests portent sur les comptes et fichiers de test, non sur toutes les ressources possibles.
