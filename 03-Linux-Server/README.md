
# Administration Linux – Projet NOVA

## Sommaire de la documentation technique

| Documentation | Contenu |
|---|---|
| [01 - Configuration réseau](./01-Configuration-Reseau.md) | Netplan, adressage IPv4 et dépannage VLAN |
| [02 - Utilisateurs et permissions](./02-Utilisateurs-Permissions.md) | Comptes, groupes et permissions Unix |
| [03 - Administration SSH](./03-SSH.md) | Accès distant et résolution d'un incident systemd |
| [04 - Serveur Samba](./04-Samba.md) | Partage de fichiers et contrôle des accès |
| [05 - Maintenance système](./05-Maintenance-Systeme.md) | Mises à jour, services et journaux système |

[Retour à la présentation générale du projet NOVA](../README.md)

---


## 1. Contexte du projet

Dans le cadre de mon laboratoire personnel NOVA,
j'ai déployé un serveur Ubuntu Server afin de développer
mes compétences en administration Linux et en
interopérabilité avec un environnement Windows.

## 2. Objectifs

- Installer et configurer un serveur Linux.
- Configurer les paramètres réseau.
- Administrer les utilisateurs et les groupes.
- Gérer les permissions sur les fichiers et dossiers.
- Configurer l'administration à distance avec SSH.
- Mettre en place un partage de fichiers avec Samba.
- Assurer la maintenance du système.
- Diagnostiquer et résoudre les incidents techniques.

## 3. Environnement technique

| Paramètre | Valeur |
|---|---|
| Nom du serveur | SRV-LNX01 |
| Système | Ubuntu Server 24.04 LTS |
| Hyperviseur | Microsoft Hyper-V |
| Adresse IPv4 | 192.168.20.20/24 |
| Passerelle | 192.168.20.254 |
| Serveur DNS | 192.168.20.10 |
| VLAN | 2 |
| Configuration IP | Statique |

## 4. Services déployés

| Service | Fonction | Port TCP |
|---|---|---|
| SSH | Administration à distance | 2222 |
| Samba | Partage de fichiers SMB | 445 |

## 5. Réalisations techniques

- Configuration réseau statique avec Netplan.
- Création des utilisateurs Alice et Bob.
- Création du groupe commercial.
- Gestion des permissions avec chmod et chown.
- Installation et configuration du service SSH.
- Modification du port SSH de 22 à 2222.
- Vérification des ports en écoute.
- Consultation des journaux système.
- Mise à jour du système Linux.
- Installation et configuration de Samba.
- Création d'un partage de fichiers accessible depuis Windows.
- Vérification des droits d'accès aux ressources.

## 6. Incidents techniques rencontrés

### Problème de connectivité réseau

Identification et correction d'une configuration VLAN
incorrecte sur la carte réseau virtuelle du serveur Linux.

### Problème de configuration SSH

Diagnostic d'un changement de port SSH non pris en compte
et résolution du problème lié à l'activation par systemd socket.

## 7. Compétences mobilisées

- Administration Linux.
- Configuration des réseaux IP.
- Gestion des utilisateurs et des permissions.
- Administration des services système.
- Interopérabilité Windows et Linux.
- Analyse des journaux.
- Diagnostic et résolution d'incidents.
- Documentation technique.

## 8. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

Les procédures détaillées et les [preuves Linux](../06-Captures/Index-Preuves.md#03-linux-server) et [MCO](../06-Captures/Index-Preuves.md#06-maintenance-mco) sont disponibles.

[Retour à la présentation générale du projet NOVA](../README.md)
