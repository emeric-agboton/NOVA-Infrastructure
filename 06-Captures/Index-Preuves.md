# Index des preuves techniques — NOVA

Sélection de captures des validations des 14 et 15 décembre 2026. Les fichiers PNG sont conservés sans modification du contenu ; seuls les noms sont normalisés. Les captures non retenues restent dans l’archive originale.

Les captures comportant une erreur de diagnostic ou de saisie sont conservées lorsqu’elles documentent une étape utile ; une erreur de connexion n’est pas assimilée à un refus d’autorisation.

## 01 Architecture

| Capture | Preuve |
|---|---|
| [04-Configuration-NAT.png](01-Architecture/04-Configuration-NAT.png) | NAT actif et réseau interne |
| [05-Configuration-Passerelle.png](01-Architecture/05-Configuration-Passerelle.png) | Passerelle virtuelle |
| [07-VLAN-Hote-Hyper-V.png](01-Architecture/07-VLAN-Hote-Hyper-V.png) | VLAN des VM et de l’hôte |
| [08-Rattachement-Cartes-Reseau.png](01-Architecture/08-Rattachement-Cartes-Reseau.png) | Rattachement au commutateur |

## 02 Windows-Server

| Capture | Preuve |
|---|---|
| [10-Services-SRV-DC01.png](02-Windows-Server/10-Services-SRV-DC01.png) | Services Windows Server |
| [23-Options-DHCP.png](02-Windows-Server/23-Options-DHCP.png) | Étendue et options DHCP |
| [28-Verification-Bail-DHCP-Serveur.png](02-Windows-Server/28-Verification-Bail-DHCP-Serveur.png) | Bail DHCP actif et journal antérieur |
| [31-Canal-Securise-Synchronisation-CLIENT.png](02-Windows-Server/31-Canal-Securise-Synchronisation-CLIENT.png) | Canal sécurisé et état horaire initial |
| [38A-Tickets-Kerberos.png](02-Windows-Server/38A-Tickets-Kerberos.png) | Tickets Kerberos : TGT et LDAP |
| [39A-Verification-des-GPO.png](02-Windows-Server/39A-Verification-des-GPO.png) | GPO utilisateur appliquées |
| [40-Blocage-du-panneau-de-configuration.png](02-Windows-Server/40-Blocage-du-panneau-de-configuration.png) | Restriction du panneau de configuration |
| [41-Validation-Mappage-Lecteur-Commercial.png](02-Windows-Server/41-Validation-Mappage-Lecteur-Commercial.png) | Lecteur réseau S: |
| [65B-Imbrication-des-groupes-AGDLP.png](02-Windows-Server/65B-Imbrication-des-groupes-AGDLP.png) | Groupes et membres du service Commercial |
| [65E-Imbrication-des-groupes-AGDLP.png](02-Windows-Server/65E-Imbrication-des-groupes-AGDLP.png) | Groupes et membres du service Informatique |

## 03 Linux-Server

| Capture | Preuve |
|---|---|
| [69-Verification-Configuration-Netplan.png](03-Linux-Server/69-Verification-Configuration-Netplan.png) | Configuration Netplan et DNS interne |
| [71-Verification-Service-SSH.png](03-Linux-Server/71-Verification-Service-SSH.png) | État du service SSH et port 2222 |
| [72-Verification-Utilisateurs-Groupes-Linux.png](03-Linux-Server/72-Verification-Utilisateurs-Groupes-Linux.png) | Comptes et groupes locaux |
| [74B-Validation-Cloisonnement-Linux-Bob.png](03-Linux-Server/74B-Validation-Cloisonnement-Linux-Bob.png) | Tests Linux : Alice et Bob |
| [75B-Verification-Configuration-Samba.png](03-Linux-Server/75B-Verification-Configuration-Samba.png) | Partage Samba, comptes et ports |
| [77B-Validation-Authentification-Samba-Windows.png](03-Linux-Server/77B-Validation-Authentification-Samba-Windows.png) | Authentification Samba depuis Windows |
| [77B-2-Verification-Dialecte-SMB.png](03-Linux-Server/77B-2-Verification-Dialecte-SMB.png) | Dialecte SMB et signature côté serveur |
| [77D-Validation-Fichier-Windows-Depuis-Linux.png](03-Linux-Server/77D-Validation-Fichier-Windows-Depuis-Linux.png) | Vérification Linux du fichier créé sous Windows |
| [77E-Validation-Suppression-Samba-Windows.png](03-Linux-Server/77E-Validation-Suppression-Samba-Windows.png) | Suppression du fichier depuis Windows |
| [77F-Validation-Cloisonnement-Samba-Bob-Windows.png](03-Linux-Server/77F-Validation-Cloisonnement-Samba-Bob-Windows.png) | Refus d’accès de Bob depuis Windows |

## 05 Depannage

| Capture | Preuve |
|---|---|
| [13-Diagnostic-Active-Directory-Avant-Correction.png](05-Depannage/13-Diagnostic-Active-Directory-Avant-Correction.png) | Diagnostic AD avant correction horaire |
| [18A-Correction-Configuration-NTP.png](05-Depannage/18A-Correction-Configuration-NTP.png) | Configuration NTP et source Hyper-V persistante |
| [20-Validation-Synchronisation-NTP.png](05-Depannage/20-Validation-Synchronisation-NTP.png) | Synchronisation horaire corrigée |
| [21C-Diagnostic-AD-Apres-Correction.png](05-Depannage/21C-Diagnostic-AD-Apres-Correction.png) | LocatorCheck réussi, SystemLog encore en échec |
| [48-Permissions-NTFS-Dossiers-Services.png](05-Depannage/48-Permissions-NTFS-Dossiers-Services.png) | Permissions NTFS initiales des services |
| [49-Sauvegarde-Permissions-NTFS.png](05-Depannage/49-Sauvegarde-Permissions-NTFS.png) | Sauvegarde des DACL avant correction |
| [56-Permissions-NTFS-Apres-Correction.png](05-Depannage/56-Permissions-NTFS-Apres-Correction.png) | ACL après correction Commercial et RH |
| [56B-Permissions-NTFS-Direction-Informatique.png](05-Depannage/56B-Permissions-NTFS-Direction-Informatique.png) | ACL après correction Direction et Informatique |
| [57-Validation-Cloisonnement-Julie-Robert.png](05-Depannage/57-Validation-Cloisonnement-Julie-Robert.png) | Cloisonnement de Julie Robert |
| [58-Validation-Cloisonnement-Sarah-Diallo.png](05-Depannage/58-Validation-Cloisonnement-Sarah-Diallo.png) | Cloisonnement de Sarah Diallo |
| [61-Validation-Cloisonnement-Claire-Martin.png](05-Depannage/61-Validation-Cloisonnement-Claire-Martin.png) | Cloisonnement de Claire Martin |
| [63-Validation-Cloisonnement-Lucas-Bernard.png](05-Depannage/63-Validation-Cloisonnement-Lucas-Bernard.png) | Cloisonnement de Lucas Bernard |
| [54-Validation-Permissions-Modification-RH.png](05-Depannage/54-Validation-Permissions-Modification-RH.png) | Modification et suppression dans RH |
| [59B-Validation-Modification-Commercial-Apres-Correction.png](05-Depannage/59B-Validation-Modification-Commercial-Apres-Correction.png) | Modification et suppression dans Commercial |
| [62-Validation-Permissions-Modification-Direction.png](05-Depannage/62-Validation-Permissions-Modification-Direction.png) | Modification et suppression dans Direction |
| [64B-Validation-Permissions-Suppression-Informatique.png](05-Depannage/64B-Validation-Permissions-Suppression-Informatique.png) | Modification et suppression dans Informatique |

## 06 Maintenance-MCO

| Capture | Preuve |
|---|---|
| [78B-Verifications-Avant-Mise-A-Jour-Linux.png](06-Maintenance-MCO/78B-Verifications-Avant-Mise-A-Jour-Linux.png) | Simulation APT et contrôle des ressources |
| [78C-Checkpoint-Avant-Maintenance-Linux.png](06-Maintenance-MCO/78C-Checkpoint-Avant-Maintenance-Linux.png) | Checkpoint avant intervention |
| [78E-Validation-Systeme-Apres-Redemarrage.png](06-Maintenance-MCO/78E-Validation-Systeme-Apres-Redemarrage.png) | Nouveau noyau et état système après redémarrage |
| [78F-Validation-Services-Apres-Maintenance.png](06-Maintenance-MCO/78F-Validation-Services-Apres-Maintenance.png) | Services et ports après maintenance |
| [78F2-Validation-Cloisonnement-Samba-Apres-Maintenance.png](06-Maintenance-MCO/78F2-Validation-Cloisonnement-Samba-Apres-Maintenance.png) | Tests Samba après maintenance et diagnostic authentification |
| [78G-Validation-Reseau-Apres-Maintenance.png](06-Maintenance-MCO/78G-Validation-Reseau-Apres-Maintenance.png) | Connectivité et synchronisation après maintenance |
| [78H-Suppression-Checkpoint-Apres-Maintenance.png](06-Maintenance-MCO/78H-Suppression-Checkpoint-Apres-Maintenance.png) | Suppression du checkpoint |

## 07 Sauvegardes-Performances (17–18 décembre)

| Capture | Preuve |
|---|---|
| [79-Export-VM.webp](07-Sauvegardes-Performances/79-Export-VM.webp) | Exports des VM et tailles. |
| [80-Copie-Externe.png](07-Sauvegardes-Performances/80-Copie-Externe.png) | Copie Robocopy, zéro échec. |
| [81-Integrite-SHA256.png](07-Sauvegardes-Performances/81-Integrite-SHA256.png) | 21 empreintes concordantes. |
| [82-Restauration-Demarrage.webp](07-Sauvegardes-Performances/82-Restauration-Demarrage.webp) | Clonage isolé, disque indépendant, état Running. |
| [83-Restauration-Services.webp](07-Sauvegardes-Performances/83-Restauration-Services.webp) | SSH et smbd actifs, eth0 DOWN. |
| [84-Restauration-Journaux.png](07-Sauvegardes-Performances/84-Restauration-Journaux.png) | Délais d’attente réseau et nmbd sur la VM isolée. |
| [85-DNS-Correction.webp](07-Sauvegardes-Performances/85-DNS-Correction.webp) | Résolution DNS rétablie. |
| [86-Ports-Bob-Refus.webp](07-Sauvegardes-Performances/86-Ports-Bob-Refus.webp) | TCP 445/2222 accessibles, refus d'accès Bob. |
| [87-Collecte-Hote.webp](07-Sauvegardes-Performances/87-Collecte-Hote.webp) | Collecte de trois minutes terminée. |
| [88-Transferts-Client.webp](07-Sauvegardes-Performances/88-Transferts-Client.webp) | Copies 4 à 6 intègres. |

## Automatisation

Les membres des groupes AD sont visibles dans les preuves Windows, mais aucune capture dédiée à l’exécution de la version GitHub du script PowerShell n’est retenue : cette version reste à tester.

[Retour au projet](../README.md)
