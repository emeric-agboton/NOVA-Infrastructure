
# Administration Active Directory – Projet NOVA

## 1. Objectif

Mettre en place un annuaire Active Directory afin de centraliser
la gestion des utilisateurs, des ordinateurs et des ressources
informatiques d'une entreprise fictive.

## 2. Environnement technique

- Serveur : SRV-DC01
- Domaine : nova.local
- Adresse IP : 192.168.20.10/24
- Hyperviseur : Microsoft Hyper-V
- Rôle : Active Directory Domain Services (AD DS)

## 3. Déploiement Active Directory

Les opérations réalisées sont les suivantes :

1. Configuration d'une adresse IP statique.
2. Installation du rôle AD DS.
3. Promotion du serveur en contrôleur de domaine.
4. Création d'une nouvelle forêt.
5. Configuration du service DNS.
6. Intégration du poste CLIENT01 au domaine.
7. Test de connexion avec des comptes utilisateurs du domaine.

## 4. Organisation des unités organisationnelles

L'annuaire Active Directory a été structuré selon
les différents services de l'entreprise.

```text
nova.local
└── NOVA
    ├── Utilisateurs
    │   ├── Direction
    │   ├── Informatique
    │   ├── Commercial
    │   └── RH
    ├── Ordinateurs
    └── Groupes
```

Cette organisation facilite l'administration des objets
Active Directory et l'application des stratégies de groupe.

## 5. Création des comptes utilisateurs

| Utilisateur fictif | Identifiant | Service |
|---|---|---|
| Claire Martin | cmartin | Direction |
| Lucas Bernard | lbernard | Informatique |
| Sarah Diallo | sdiallo | Commercial |
| Julie Robert | jrobert | RH |
| Thomas Leroy | tleroy | Commercial |
| Nina Petit | npetit | Commercial |
| Hugo Leroy | hleroy | RH |
| Paul Durand | pdurand | Direction |
| Emma Moreau | emoreau | Informatique |

## 6. Création des groupes globaux de sécurité

| Groupe | Service |
|---|---|
| GG_Direction | Direction |
| GG_Informatique | Informatique |
| GG_Commercial | Commercial |
| GG_RH | Ressources humaines |

Les utilisateurs sont intégrés aux groupes correspondant
à leur service d'appartenance.

## 7. Tests de fonctionnement

- Vérification de la présence des comptes utilisateurs.
- Vérification de l'appartenance aux groupes.
- Intégration du poste client au domaine.
- Tests de connexion avec les comptes du domaine.

## 8. Compétences mobilisées

- Déploiement d'un contrôleur de domaine.
- Administration d'un annuaire Active Directory.
- Gestion des comptes utilisateurs.
- Gestion des groupes de sécurité.
- Organisation des unités organisationnelles.
- Intégration d'un poste client au domaine.

## 9. Documentation complémentaire

Le 15 décembre 2026, `Get-ADGroup` et `Get-ADGroupMember` ont confirmé les quatre groupes globaux de sécurité, les quatre groupes locaux de domaine de sécurité, leurs imbrications et les neuf comptes listés ci-dessus. Voir [AGDLP](04-AGDLP-Partages.md) et [l'index des preuves](../06-Captures/README.md).
