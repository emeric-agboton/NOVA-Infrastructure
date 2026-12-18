
# Diagnostic et résolution d'incidents – Projet NOVA

## 1. Contexte

Dans le cadre de mon laboratoire personnel NOVA,
j'ai rencontré plusieurs incidents techniques
lors du déploiement et de l'administration
de mon infrastructure systèmes et réseaux.

Cette documentation présente les dysfonctionnements
rencontrés, les méthodes de diagnostic utilisées,
les causes identifiées et les solutions apportées.

## 2. Objectifs

- Identifier les symptômes d'un incident.
- Collecter les informations techniques.
- Formuler des hypothèses.
- Identifier la cause d'un dysfonctionnement.
- Appliquer une solution adaptée.
- Vérifier le rétablissement du service.
- Documenter les interventions techniques.
- Capitaliser sur les incidents rencontrés.

## 3. Environnement technique

- Microsoft Hyper-V
- Windows Server
- Active Directory
- DNS et DHCP
- Ubuntu Server 24.04 LTS
- OpenSSH
- Samba
- PowerShell
- Réseau IPv4
- VLAN

## 4. Registre des incidents

| Référence | Incident | Domaine technique | Statut |
|---|---|---|---|
| [INC-001](INC-001-VLAN-Hyper-V.md) | Défaut de connectivité lié au VLAN | Réseau / Hyper-V | Résolu |
| [INC-002](INC-002-DNS-Active-Directory.md) | Problème de résolution DNS et de domaine | Windows / Active Directory | Résolu |
| [INC-003](INC-003-Permissions-NTFS.md) | Problème de permissions et d'héritage | Windows / NTFS | Résolu |
| [INC-004](INC-004-SSH-Systemd.md) | Modification du port SSH non appliquée | Linux / systemd | Résolu |
| INC-005 | Changement de session Samba sous Windows | Linux / SMB | Reconnexion et refus Bob validés ([Samba](../03-Linux-Server/04-Samba.md)) |
| [INC-006](INC-006-Synchronisation-NTP.md) | Synchronisation horaire AD | Windows / Hyper-V | NTP rétabli ; SystemLog à approfondir |
| [INC-007](INC-007-DNS-SRV-LNX01.md) | Enregistrement DNS du serveur Linux manquant | DNS / interopérabilité | Résolu |

## 5. Méthodologie de résolution

```mermaid
flowchart TD
    A["Detection de l'incident"]
    B["Identification des symptomes"]
    C["Collecte des informations"]
    D["Formulation des hypotheses"]
    E["Tests de diagnostic"]
    F{"Cause identifiee ?"}
    G["Application de la solution"]
    H{"Service retabli ?"}
    I["Documentation de l'intervention"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F -->|Non| D
    F -->|Oui| G
    G --> H
    H -->|Non| C
    H -->|Oui| I

    style I fill:#d4edda,color:#155724
    style F fill:#fff3cd,color:#856404
    style H fill:#fff3cd,color:#856404
```

## 6. Structure des fiches d'incidents

Chaque incident sera documenté selon la structure
suivante :

- Référence de l'incident.
- Environnement concerné.
- Description du problème.
- Symptômes observés.
- Impact sur le fonctionnement.
- Hypothèses de diagnostic.
- Vérifications techniques.
- Cause identifiée.
- Solution apportée.
- Validation du fonctionnement.
- Mesures préventives.
- Retour d'expérience.

## 7. Outils de diagnostic

| Outil ou commande | Utilisation |
|---|---|
| ping | Vérification de la connectivité |
| ipconfig | Configuration réseau Windows |
| ip a | Configuration réseau Linux |
| ip route | Vérification du routage Linux |
| nslookup | Diagnostic DNS |
| Get-VMNetworkAdapterVlan | Vérification des VLAN Hyper-V |
| gpresult | Vérification des stratégies de groupe |
| nltest | Diagnostic Active Directory |
| systemctl | Vérification des services Linux |
| ss | Vérification des ports en écoute |
| journalctl | Analyse des journaux Linux |
| testparm | Validation de la configuration Samba |
| net use | Gestion des connexions réseau Windows |

## 8. Compétences mobilisées

- Diagnostic des incidents systèmes et réseaux.
- Analyse des dysfonctionnements.
- Administration Windows et Linux.
- Support technique.
- Maintenance en condition opérationnelle.
- Analyse des journaux.
- Vérification des configurations réseau.
- Documentation des interventions.
- Capitalisation des connaissances techniques.

## 9. État de la documentation

Les incidents présentés sont issus de mes travaux
pratiques réalisés dans le laboratoire NOVA.

Les validations des 14 et 15 décembre sont documentées ; voir [l'index des preuves](../06-Captures/README.md) pour les captures publiées.

Les incidents non résolus sont identifiés comme tels.

[Retour à la présentation générale du projet NOVA](../README.md)
