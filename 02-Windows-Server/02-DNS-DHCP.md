
# Configuration des services DNS et DHCP – Projet NOVA

## 1. Objectifs

- Assurer la résolution des noms au sein du réseau.
- Permettre le fonctionnement du domaine Active Directory.
- Automatiser l'attribution des adresses IP aux postes clients.
- Centraliser la distribution des paramètres réseau.

## 2. Environnement technique

| Paramètre | Valeur |
|---|---|
| Serveur | SRV-DC01 |
| Adresse IP | 192.168.20.10/24 |
| Domaine | nova.local |
| Réseau | 192.168.20.0/24 |
| Passerelle | 192.168.20.254 |
| VLAN | 2 |

## 3. Configuration du service DNS

Le service DNS a été configuré sur le contrôleur de domaine
afin de permettre la résolution des noms et la localisation
des services Active Directory.

Le serveur Linux SRV-LNX01 utilise également ce serveur DNS.

### Commandes de vérification

- ipconfig /all : consulter la configuration réseau.
- nslookup : tester la résolution DNS.
- ipconfig /flushdns : vider le cache DNS.
- nltest /dsgetdc:nova.local : localiser un contrôleur de domaine.

## 4. Configuration du service DHCP

Installation du rôle DHCP sur SRV-DC01 et création
d'une étendue pour les postes clients.

### Paramètres de l'étendue

| Paramètre | Valeur |
|---|---|
| Adresse réseau | 192.168.20.0 |
| Masque | 255.255.255.0 |
| Première adresse distribuable | 192.168.20.100 |
| Dernière adresse distribuable | 192.168.20.150 |
| Nombre d'adresses dans la plage | 51 |
| Passerelle | 192.168.20.254 |

Les serveurs disposent d'adresses IP statiques situées
en dehors de cette plage.

## 5. Configuration du poste client

Le poste CLIENT01 a été configuré pour obtenir
automatiquement son adresse IP via DHCP.

Adresse obtenue lors du laboratoire : 192.168.20.100.

### Commandes utiles

- ipconfig /all
- ipconfig /release
- ipconfig /renew

## 6. Diagnostic des incidents

En cas de dysfonctionnement réseau :

1. Vérifier la configuration IP du poste.
2. Vérifier la connectivité avec le serveur.
3. Vérifier les paramètres DNS.
4. Tester la résolution des noms.
5. Vérifier l'état des services concernés.
6. Corriger la configuration et tester à nouveau.

## 7. Compétences mobilisées

- Administration des services DNS et DHCP.
- Configuration de l'adressage IPv4.
- Gestion d'une étendue DHCP.
- Configuration réseau des postes clients.
- Diagnostic des incidents réseau.
- Documentation technique.

## 8. État de la documentation

Documentation établie à partir de mes notes
d'entraînement et de mes travaux pratiques.

Contrôles du 14 décembre 2026 : `Get-DhcpServerv4Scope` confirme l'étendue active Etendue1, de 192.168.20.100 à 192.168.20.150. Les options de l'étendue ont été contrôlées :

| Option | Valeur |
|---|---|
| 003 Routeur | 192.168.20.254 |
| 006 Serveurs DNS | 192.168.20.10 |
| 015 Nom de domaine DNS | nova.local |
| 051 Durée du bail | 432000 secondes (5 jours) |

Voir [les preuves recensées](../06-Captures/README.md).

### Revalidation du 18 décembre 2026

Étendue, routeur, DNS, suffixe et bail revalidés. L’enregistrement A `srv-lnx01.nova.local` → `192.168.20.20` a été ajouté après constat de son absence ; résolution validée depuis CLIENT 01. Voir [INC-007](../05-Depannage/INC-007-DNS-SRV-LNX01.md).
