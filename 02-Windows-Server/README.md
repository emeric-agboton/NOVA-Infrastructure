
# Administration Windows Server – Projet NOVA

## 1. Contexte et objectifs

Dans le cadre de mon laboratoire personnel NOVA, j'ai déployé un serveur Windows afin de simuler la gestion centralisée du système informatique d'une petite entreprise.

Les objectifs sont les suivants :

- Déployer un contrôleur de domaine.
- Centraliser la gestion des utilisateurs.
- Organiser les ressources informatiques.
- Configurer les services réseau.
- Appliquer des stratégies de groupe.
- Contrôler les accès aux ressources partagées.

## 2. Configuration du serveur

| Paramètre | Valeur |
|---|---|
| Nom du serveur | SRV-DC01 |
| Adresse IPv4 | 192.168.20.10 |
| Masque | 255.255.255.0 |
| Passerelle | 192.168.20.254 |
| Domaine | nova.local |
| Virtualisation | Hyper-V |
| VLAN | 2 |

## 3. Installation des services

Les rôles suivants ont été installés et configurés :

- Active Directory Domain Services (AD DS)
- DNS
- DHCP

Le serveur a été promu en contrôleur de domaine.

## 4. Configuration DHCP

Une étendue DHCP a été configurée afin d'automatiser l'attribution des adresses IP aux postes clients.

| Paramètre | Valeur |
|---|---|
| Réseau | 192.168.20.0/24 |
| Début de l'étendue | 192.168.20.100 |
| Fin de l'étendue | 192.168.20.150 |
| Passerelle | 192.168.20.254 |

Le poste client CLIENT01 a été intégré au domaine et a obtenu l'adresse IP 192.168.20.100 lors de la configuration.

## 5. Organisation Active Directory

Création d'unités organisationnelles permettant de structurer les utilisateurs selon les différents services de l'entreprise :

- Direction
- Informatique
- Commercial
- Ressources humaines

## 6. Gestion des utilisateurs et des groupes

Des comptes utilisateurs fictifs ont été créés afin de simuler les différents services de l'entreprise.

Des groupes globaux de sécurité ont également été créés :

- GG_Direction
- GG_Informatique
- GG_Commercial
- GG_RH

Des groupes de domaine local ont été configurés pour gérer les autorisations sur les ressources :

- DL_Direction_Modif
- DL_Informatique_Modif
- DL_Commercial_Modif
- DL_RH_Modif

Cette organisation repose sur le principe AGDLP.

## 7. Stratégies de groupe (GPO)

Mise en place de stratégies de groupe pour administrer les environnements utilisateurs :

- Restriction de l'accès au panneau de configuration.
- Configuration de paramètres de sécurité des postes.
- Mappage automatique d'un lecteur réseau.

## 8. Partages de fichiers

Création de dossiers partagés sur le serveur Windows.

Gestion des autorisations d'accès à l'aide des groupes de sécurité Active Directory et des permissions NTFS.

Vérification des accès aux ressources en fonction du service d'appartenance des utilisateurs.

## 9. Compétences mobilisées

- Administration Windows Server
- Administration Active Directory
- Configuration DNS et DHCP
- Gestion des identités et des autorisations
- Administration des GPO
- Gestion des partages réseau
- Diagnostic technique
- Documentation d'infrastructure

## 10. État de la documentation

Documentation réalisée à partir de mes notes de travaux pratiques.

Les validations des 14 et 15 décembre 2026 et leurs [preuves techniques](../06-Captures/Index-Preuves.md#02-windows-server) sont disponibles. Voir également les [tests de cloisonnement](../06-Captures/Index-Preuves.md#05-depannage).


## Sommaire de la documentation technique

| Documentation | Contenu |
|---|---|
| [01 - Active Directory](./01-Active-Directory.md) | Domaine, OU, utilisateurs et groupes |
| [02 - DNS et DHCP](./02-DNS-DHCP.md) | Résolution des noms et adressage automatique |
| [03 - Stratégies de groupe](./03-GPO.md) | Restrictions, sécurité et mappage réseau |
| [04 - AGDLP et partages réseau](./04-AGDLP-Partages.md) | Gestion des permissions et des ressources |
| [05 - Intégration du poste client](./05-Integration-Client.md) | Intégration au domaine et diagnostic |

[Retour à la présentation générale du projet NOVA](../README.md)

---

