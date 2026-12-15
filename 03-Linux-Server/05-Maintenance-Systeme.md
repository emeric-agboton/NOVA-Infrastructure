
# Maintenance du système Linux – Projet NOVA

## 1. Objectifs

- Maintenir le système Linux à jour.
- Administrer les services système.
- Vérifier la disponibilité des services.
- Consulter les journaux système.
- Identifier les dysfonctionnements.
- Vérifier le fonctionnement après une intervention.

## 2. Environnement technique

| Paramètre | Valeur |
|---|---|
| Serveur | SRV-LNX01 |
| Système | Ubuntu Server 24.04 LTS |
| Adresse IP | 192.168.20.20/24 |
| Gestionnaire de paquets | APT |
| Gestionnaire de services | systemd |
| Gestion des journaux | journalctl |

## 3. Mise à jour du système

Actualisation de la liste des paquets disponibles :

```bash
sudo apt update
```

Installation des mises à jour :

```bash
sudo apt upgrade -y
```

Lors du laboratoire, une mise à jour du noyau Linux
a nécessité un redémarrage du serveur.

```bash
sudo reboot
```

Après le redémarrage, la disponibilité du service
Samba a été vérifiée.

## 4. Administration des services

Affichage des services en cours d'exécution :

```bash
systemctl --type=service --state=running
```

### Commandes de gestion

| Commande | Fonction |
|---|---|
| systemctl status | Vérifier l'état d'un service |
| systemctl start | Démarrer un service |
| systemctl stop | Arrêter un service |
| systemctl restart | Redémarrer un service |
| systemctl enable | Activer le démarrage automatique |
| systemctl disable | Désactiver le démarrage automatique |

### Services administrés pendant le laboratoire

```bash
systemctl status ssh
systemctl status smbd
```

Les services SSH et Samba ont été configurés
et leur fonctionnement a été vérifié.

## 5. Vérification des ports réseau

Afficher les ports TCP en écoute :

```bash
sudo ss -tlnp
```

Vérifier le port SSH :

```bash
sudo ss -tlnp | grep :2222
```

Vérifier le port SMB :

```bash
sudo ss -tlnp | grep :445
```

Ces commandes permettent de vérifier qu'un service
écoute sur le port attendu.

## 6. Consultation des journaux système

Afficher les derniers événements SSH :

```bash
journalctl -u ssh -n 20
```

Consulter les journaux SSH :

```bash
journalctl -u ssh
```

Afficher les erreurs système :

```bash
journalctl -p err
```

Commande complémentaire pour Samba :

```bash
sudo journalctl -u smbd -n 20
```

L'analyse des journaux permet de recueillir
des informations utiles lors d'un diagnostic.

## 7. Procédure de maintenance

```mermaid
flowchart TD
    A["Préparer l'intervention"]
    B["Vérifier l'état initial du système"]
    C["Effectuer les mises à jour"]
    D{"Redémarrage nécessaire ?"}
    E["Redémarrer le serveur"]
    F["Vérifier les services"]
    G{"Services opérationnels ?"}
    H["Analyser les journaux et corriger"]
    I["Valider et documenter l'intervention"]

    A --> B
    B --> C
    C --> D
    D -->|Oui| E
    D -->|Non| F
    E --> F
    F --> G
    G -->|Non| H
    H --> F
    G -->|Oui| I

    style I fill:#d4edda,color:#155724
    style H fill:#fff3cd,color:#856404
```

Cette procédure représente une méthode générale
de maintenance et de validation des interventions.

## 8. Outils complémentaires de surveillance

Les commandes free -h, df -h, uptime et uname -r ont été utilisées le 15 décembre 2026. top et lsblk restent des pistes complémentaires.

| Commande | Fonction |
|---|---|
| top | Surveillance des processus |
| free -h | Utilisation de la mémoire |
| df -h | Utilisation des systèmes de fichiers |
| lsblk | Identification des périphériques de stockage |
| uptime | Durée de fonctionnement et charge système |
| uname -r | Version du noyau Linux |

Ces outils permettront de compléter les activités
de surveillance et de maintenance du serveur.

## Intervention du 15 décembre 2026

| Contrôle | Avant | Après |
|---|---|---|
| Noyau | 6.8.0-151-generic | 6.8.0-155-generic |
| Paquets à mettre à jour | 106 | Aucun listé |
| Redémarrage | Requis après installation | Non requis |
| Services en échec | Non relevé | 0 |

Préparation : contrôle de l'espace disque (11 Gio libres sur /, 1,6 Gio sur /boot), de la mémoire, puis simulation APT (106 mises à jour, 7 installations, aucune suppression, 91 mises à jour de sécurité standard LTS).

Sur l'hôte Hyper-V, création et vérification d'un checkpoint standard nommé Avant-Maintenance-2026-12-15. Ce point de retour temporaire ne constitue pas une sauvegarde indépendante.

Installation des mises à jour, vérification de /var/run/reboot-required, redémarrage puis reconnexion SSH.

Contrôles après intervention :

- uname -r, uptime, dpkg --audit (aucune anomalie affichée), apt list --upgradable et systemctl --failed.
- ssh.service, ssh.socket et smbd.service actifs et activés ; ports TCP 2222, 139 et 445 en écoute.
- sshd -t et testparm -s : configuration valide.
- Samba : Alice peut lister Commercial ; Bob reçoit NT_STATUS_ACCESS_DENIED après réinitialisation de son mot de passe Samba.
- Passerelle, contrôleur de domaine, 8.8.8.8 et google.com : quatre réponses sur quatre pour chaque destination.
- Résolution DNS interne de srv-dc01.nova.local et synchronisation NTP confirmées.
- Suppression du checkpoint après validation ; absence de checkpoint confirmée par Get-VMSnapshot et, selon le compte rendu de l'opérateur, dans le gestionnaire Hyper-V.

Aucune restauration du checkpoint n'a été effectuée. L'intervention concerne les mises à jour de la version Ubuntu installée, pas une migration de version majeure.

## 9. Bonnes pratiques

- Préparer les interventions avant leur réalisation.
- Évaluer les conséquences d'un redémarrage.
- Vérifier les configurations avant modification.
- Contrôler les services après une intervention.
- Consulter les journaux en cas de dysfonctionnement.
- Documenter les modifications réalisées.
- Respecter les procédures de maintenance.

## 10. Compétences mobilisées

- Administration Linux.
- Gestion des paquets avec APT.
- Administration des services systemd.
- Analyse des journaux système.
- Maintenance en condition opérationnelle.
- Diagnostic technique.
- Validation des interventions.
- Documentation technique.

## 11. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

Les ressources ont été contrôlées avant la maintenance du 15 décembre 2026.

[Preuves de maintenance du 15 décembre](../06-Captures/Index-Preuves.md#06-maintenance-mco).

[Retour à la documentation Linux](./README.md)
