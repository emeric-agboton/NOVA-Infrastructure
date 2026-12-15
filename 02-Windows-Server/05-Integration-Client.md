
# Intégration d'un poste client au domaine – Projet NOVA

## 1. Objectifs

- Intégrer un poste Windows au domaine Active Directory.
- Permettre l'authentification des utilisateurs du domaine.
- Centraliser l'administration du poste de travail.
- Appliquer les stratégies de groupe.
- Permettre l'accès aux ressources réseau.

## 2. Configuration du poste client

| Paramètre | Valeur |
|---|---|
| Nom du poste | CLIENT (VM Hyper-V : CLIENT 01) |
| Système | Windows |
| Adresse IPv4 obtenue | 192.168.20.100 |
| Masque | 255.255.255.0 |
| Passerelle | 192.168.20.254 |
| Attribution IP | DHCP |
| Domaine | nova.local |
| Hyperviseur | Hyper-V |

## 3. Intégration au domaine

Les opérations réalisées sont les suivantes :

1. Configuration de la carte réseau virtuelle.
2. Configuration de l'adressage automatique par DHCP.
3. Vérification de la communication avec le serveur.
4. Intégration du poste au domaine nova.local.
5. Redémarrage du poste client.
6. Connexion avec un compte utilisateur du domaine.

## 4. Tests de fonctionnement

- Authentification avec les comptes Active Directory.
- Vérification de l'application des GPO.
- Test de la restriction du panneau de configuration.
- Accès aux dossiers partagés selon les autorisations.
- Vérification du mappage automatique du lecteur réseau.

## 5. Commandes utiles au diagnostic

| Commande | Fonction |
|---|---|
| ipconfig /all | Vérifier les paramètres réseau |
| ping 192.168.20.10 | Tester la connectivité avec le serveur |
| nslookup nova.local | Tester la résolution DNS |
| whoami | Identifier l'utilisateur connecté |
| nltest /dsgetdc:nova.local | Localiser le contrôleur de domaine |
| gpupdate /force | Actualiser les GPO |
| gpresult /r | Consulter les stratégies appliquées |
| Test-ComputerSecureChannel | Vérifier le canal sécurisé avec le domaine |

## 6. Démarche de diagnostic

En cas de problème de connexion au domaine :

1. Vérifier la configuration IP.
2. Vérifier la connectivité réseau.
3. Vérifier que le poste utilise le DNS du domaine.
4. Vérifier la résolution du nom de domaine.
5. Vérifier la disponibilité du contrôleur de domaine.
6. Vérifier le canal sécurisé et la synchronisation horaire.
7. Corriger le problème et tester à nouveau.

## 7. Compétences mobilisées

- Configuration réseau d'un poste Windows.
- Intégration d'un ordinateur à Active Directory.
- Authentification centralisée.
- Vérification des stratégies de groupe.
- Diagnostic des incidents systèmes et réseaux.
- Support aux utilisateurs.

## 8. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

Le 14 décembre 2026, `Test-ComputerSecureChannel -Verbose` a renvoyé True pour CLIENT. La source horaire affichée à ce moment était VM IC Time Synchronization Provider avec indicateur de dérive 3 (non synchronisé) : le succès du canal sécurisé ne prouve donc pas une synchronisation NTP correcte. Le compte sdiallo a obtenu un TGT Kerberos et des tickets LDAP/HOST émis par SRV-DC01. Les GPO utilisateur et le lecteur S: ont également été vérifiés. Le 15 décembre, l'adresse source 192.168.20.100 a été confirmée lors du test TCP 445 vers Linux.

Voir [l'index des preuves](../06-Captures/README.md).
