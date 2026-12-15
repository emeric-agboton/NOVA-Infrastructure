
# Configuration réseau Linux – Projet NOVA

## 1. Objectifs

- Configurer une adresse IPv4 statique.
- Assurer la communication entre les serveurs.
- Permettre l'accès à Internet via le NAT.
- Utiliser le serveur DNS de l'infrastructure NOVA.
- Diagnostiquer les problèmes de connectivité réseau.

## 2. Environnement technique

| Paramètre | Valeur |
|---|---|
| Serveur | SRV-LNX01 |
| Système | Ubuntu Server 24.04 LTS |
| Interface réseau | eth0 |
| Adresse IPv4 | 192.168.20.20/24 |
| Masque | 255.255.255.0 |
| Passerelle | 192.168.20.254 |
| Serveur DNS | 192.168.20.10 |
| Domaine de recherche DNS | nova.local |
| Commutateur virtuel | natexo |
| VLAN | 2 |

## 3. Configuration avec Netplan

Netplan permet de configurer les paramètres réseau
du serveur Ubuntu à partir d'un fichier YAML.

Répertoire de configuration :

`/etc/netplan/`

Configuration réalisée :

```yaml
network:
  version: 2
  ethernets:
    eth0:
      dhcp4: false
      addresses:
        - 192.168.20.20/24
      routes:
        - to: default
          via: 192.168.20.254
      nameservers:
        addresses:
          - 192.168.20.10
        search:
          - nova.local
```

### Commandes utiles

```bash
sudo netplan generate
sudo netplan try
sudo netplan apply
```

Ces commandes permettent de générer, tester
et appliquer la configuration réseau.

## 4. Vérification du fonctionnement

```bash
ip a
ip route
ping -c 4 192.168.20.10
ping -c 4 192.168.20.254
ping -c 4 google.com
```

Ces vérifications permettent de contrôler :

- L'adresse IP du serveur.
- La table de routage.
- La communication avec le contrôleur de domaine.
- L'accessibilité de la passerelle.
- La résolution DNS et la connectivité externe.

## 5. Incident technique rencontré

### Symptômes

Le serveur Linux ne parvenait pas à communiquer
avec le serveur Windows ni avec la passerelle.

Message rencontré :

Destination Host Unreachable

### Diagnostic

- Vérification de l'adresse IP.
- Vérification de la passerelle.
- Vérification du commutateur virtuel.
- Contrôle de la configuration NAT.
- Vérification des VLAN des cartes réseau virtuelles.

### Cause identifiée

La carte réseau virtuelle du serveur Windows
était configurée dans le VLAN 2, tandis que
celle du serveur Linux était en mode Untagged.

### Solution apportée

Depuis PowerShell sur l'hôte Hyper-V :

```powershell
Set-VMNetworkAdapterVlan -VMName "SRV-LNX01" -Access -VlanId 2
```

### Résultat

Après correction du VLAN, la communication
avec le serveur Windows, la passerelle et
Internet a été rétablie.

## 6. Retour d'expérience

Deux machines appartenant au même sous-réseau IP
et connectées au même commutateur virtuel ne peuvent
pas nécessairement communiquer si leurs configurations
VLAN sont incompatibles.

Cet incident a démontré l'importance de vérifier
les différentes couches réseau lors d'un diagnostic.

## 7. Compétences mobilisées

- Configuration réseau Linux.
- Administration de Netplan.
- Adressage IPv4.
- Configuration des VLAN sous Hyper-V.
- Diagnostic réseau.
- Résolution d'incidents.
- Documentation technique.

## 8. État de la documentation

Documentation établie à partir de mes travaux
pratiques et de mes notes d'entraînement.

Contrôles du 15 décembre 2026 : Ubuntu 24.04.5 LTS, configuration Netplan confirmée par `sudo netplan get`, DNS 192.168.20.10, domaine de recherche nova.local. La passerelle et SRV-DC01 répondent aux tests ICMP ; la résolution du domaine, du contrôleur et de l'enregistrement SRV LDAP (port 389) est validée. Le test initial vers 192.168.20.100 a échoué car la VM cliente était éteinte selon le compte rendu. Une fois rallumée, la connexion TCP 445 depuis le client vers Linux a réussi. Le VLAN 2 des trois VM et de l'adaptateur hôte natexo est confirmé. Voir [l'index des captures](../06-Captures/README.md).

[Retour à la documentation Linux](./README.md)
