
# Projet NOVA – Infrastructure systèmes et réseaux

## Présentation du projet

NOVA est un projet personnel de mise en place d'une infrastructure informatique virtualisée, simulant l'environnement d'une petite entreprise.

Ce projet s'inscrit dans une démarche de consolidation de mes compétences de Technicien Supérieur Systèmes et Réseaux (TSSR), à travers des mises en situation pratiques.

## Objectifs du projet

- Déployer une infrastructure informatique virtualisée.
- Administrer des serveurs Windows et Linux.
- Centraliser la gestion des utilisateurs et des ressources.
- Configurer les services réseau.
- Contrôler les accès aux ressources partagées.
- Automatiser les tâches administratives.
- Diagnostiquer et résoudre les incidents techniques.
- Documenter les configurations et les interventions.

## Environnement technique

| Technologie | Utilisation |
|---|---|
| Hyper-V | Virtualisation |
| Windows Server | Administration des services Microsoft |
| Ubuntu Server | Administration Linux |
| Active Directory | Gestion centralisée des identités |
| DNS et DHCP | Services réseau |
| VLAN et NAT | Configuration réseau |
| PowerShell | Automatisation |
| SSH | Administration à distance |
| Samba | Partage de fichiers Linux / Windows |

## Réalisations techniques

- Déploiement d'un domaine Active Directory : nova.local
- Création des utilisateurs, groupes et unités organisationnelles
- Configuration des stratégies de groupe (GPO)
- Gestion des permissions NTFS et méthode AGDLP
- Configuration des services DNS et DHCP
- Automatisation de la création des comptes utilisateurs
- Configuration réseau des machines virtuelles
- Administration d'un serveur Ubuntu
- Configuration du service SSH
- Mise en place d'un serveur de fichiers Samba et validation Windows-Linux
- Diagnostic et correction d'un défaut de cloisonnement NTFS sur quatre services
- Maintenance préventive Linux : simulation APT, checkpoint Hyper-V, mise à jour du noyau, redémarrage et validation des services
- Sauvegarde à froid des trois VM, copie externe et comparaison SHA-256 (21/21 fichiers)
- Test de restauration isolé du serveur Linux
- Optimisation des ressources Hyper-V et recette fonctionnelle après intervention
- Mesure des performances de l’hôte et six copies Samba intègres
- Préparation du serveur Ubuntu SRV-GLPI01, export à froid de quatre VM sur deux disques externes, contrôle SHA-256 (25/25 fichiers) et création d'un kit documentaire USB
- Libération de 111,60 Gio sur l'hôte après vérification des copies de sauvegarde

## Documentation technique

- [01 - Architecture de l'infrastructure](01-Architecture/README.md)
- [02 - Administration Windows Server](02-Windows-Server/README.md)
- [03 - Administration Linux](03-Linux-Server/README.md)
- [04 - Automatisation PowerShell](04-Automatisation/README.md)
- [05 - Diagnostic et résolution d'incidents](05-Depannage/README.md)
- [06 - Captures et preuves de réalisation](06-Captures/README.md)
- [07 - Maintenance, sauvegardes et performances](07-Maintenance-Sauvegardes-Performances/README.md)

## État du projet

Projet évolutif. Les validations des 14–15 décembre restent documentées. Les interventions des 17–18 décembre complètent le projet : 111,8 Gio sauvegardés, 21/21 fichiers conformes, restauration Linux isolée et six transferts Samba intègres. Voir [l'index des preuves](06-Captures/Index-Preuves.md).

Le 19 décembre, une seconde génération de sauvegarde avant GLPI a été exportée et dupliquée (117,993 Gio ; 25/25 fichiers conformes). Les deux générations sont conservées sur deux disques externes. Un kit documentaire USB complète le dispositif. La restauration de cette nouvelle génération reste à tester. Voir le [rapport technique du 19 décembre](07-Maintenance-Sauvegardes-Performances/Rapport-Technique-2026-12-19.md).

## Auteur

Emeric AGBOTON  
Technicien systèmes et réseaux junior  
Contact professionnel : [emeric.agboton@outlook.fr](mailto:emeric.agboton@outlook.fr)
