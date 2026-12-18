
# Architecture de l'infrastructure NOVA

## 1. Présentation

L'infrastructure NOVA repose sur un environnement virtualisé Microsoft Hyper-V, simulant le système informatique d'une petite entreprise.

Elle comprend un serveur Windows, un serveur Linux et un poste client Windows.

## 2. Environnement de virtualisation

- Hyperviseur : Microsoft Hyper-V
- Commutateur virtuel interne : natexo
- Réseau : 192.168.20.0/24
- Masque de sous-réseau : 255.255.255.0
- VLAN : 2
- NAT : NAT-exo
- Passerelle : 192.168.20.254

## 3. Plan d'adressage IP

| Équipement | Adresse IP | Fonction |
|---|---|---|
| Hôte Hyper-V | 192.168.20.254 | Passerelle NAT |
| SRV-DC01 | 192.168.20.10 | AD DS, DNS, DHCP |
| SRV-LNX01 | 192.168.20.20 | SSH, Samba |
| CLIENT01 (VM CLIENT 01, nom Windows CLIENT) | 192.168.20.100 (DHCP, observée) | Poste client Windows |

## 4. Domaine Active Directory

- Nom du domaine : nova.local
- Contrôleur de domaine : SRV-DC01
- Serveur DNS : 192.168.20.10

## 5. Serveur Linux

- Nom : SRV-LNX01
- Système : Ubuntu Server 24.04 LTS
- Configuration IP : statique
- Administration à distance : SSH, port TCP 2222
- Partage de fichiers : Samba, port TCP 445

## 6. Objectifs de l'architecture

- Permettre la communication entre les machines virtuelles.
- Fournir un accès à Internet via le NAT.
- Centraliser l'administration des utilisateurs Windows.
- Assurer l'interopérabilité entre Windows et Linux.
- Simuler et résoudre des incidents techniques.


## 7. Schéma logique de l'infrastructure

![Architecture réseau NOVA](../NOVA-Architecture-Reseau.png)

Le schéma représente la topologie logique de l'infrastructure,
les équipements virtualisés, le plan d'adressage IP et les
principaux services déployés.

Diagramme réalisé avec Draw.io.

[Consulter le fichier source modifiable](../NOVA-Architecture-Reseau.drawio)

### Vérification du 14 décembre 2026

Les trois VM et l'adaptateur de l'hôte `natexo` sont configurés en mode Access, VLAN 2. Un autre adaptateur hôte, distinct de `natexo`, est affiché Untagged. L'adresse du client est attribuée par DHCP et peut évoluer. Les preuves sont recensées dans [l'index des captures](../06-Captures/README.md).

### Optimisation du 17 décembre 2026

Les trois VM sont dimensionnées à 2 vCPU chacune, RAM de démarrage 4/2/4 Gio (DC/Linux/client), maxima 6/4/6 Gio. Sauvegarde préalable et recette détaillées dans [la documentation de maintenance](../07-Maintenance-Sauvegardes-Performances/README.md).
