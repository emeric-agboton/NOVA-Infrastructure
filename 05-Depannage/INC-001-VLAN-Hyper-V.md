
# INC-001 – Défaut de connectivité réseau lié au VLAN Hyper-V

## 1. Identification de l'incident

| Paramètre | Information |
|---|---|
| Référence | INC-001 |
| Période | Novembre 2026 |
| Catégorie | Réseau et virtualisation |
| Environnement | Laboratoire NOVA |
| Équipement concerné | SRV-LNX01 |
| Hyperviseur | Microsoft Hyper-V |
| Statut | Résolu |

## 2. Description de l'incident

Lors de la configuration du serveur Linux,
un problème de connectivité réseau a été constaté.

Le serveur Linux ne parvenait pas à communiquer
avec le contrôleur de domaine Windows,
la passerelle réseau ni Internet.

Pourtant, les deux serveurs étaient configurés
dans le même sous-réseau IPv4 et connectés
au même commutateur virtuel Hyper-V.

## 3. Environnement technique

| Équipement | Adresse IP |
|---|---|
| SRV-DC01 | 192.168.20.10/24 |
| SRV-LNX01 | 192.168.20.20/24 |
| Passerelle NAT | 192.168.20.254 |
| Réseau | 192.168.20.0/24 |
| Commutateur virtuel | natexo |

## 4. Symptômes observés

- Impossible de joindre le serveur Windows.
- Impossible de joindre la passerelle.
- Absence de connectivité Internet.
- Échec de la résolution des noms externes.
- Message Destination Host Unreachable.

## 5. Impact de l'incident

Le serveur Linux ne pouvait pas communiquer
avec les autres ressources de l'infrastructure.

Cette situation empêchait notamment :

- L'accès aux services réseau.
- L'utilisation du serveur DNS interne.
- Le téléchargement des mises à jour.
- Le déploiement de services nécessitant Internet.

## 6. Hypothèses de diagnostic

Plusieurs causes possibles ont été envisagées :

| Hypothèse | Vérification |
|---|---|
| Adresse IP incorrecte | Configuration Netplan |
| Masque incorrect | Vérification de l'adressage |
| Passerelle incorrecte | Table de routage |
| Dysfonctionnement NAT | Configuration Hyper-V |
| Problème DNS | Tests de connectivité IP et de résolution |
| Incompatibilité VLAN | Configuration des cartes virtuelles |

## 7. Démarche de diagnostic

### Vérification de la configuration Linux

```bash
ip a
ip route
```

### Tests de connectivité

```bash
ping -c 4 192.168.20.10
ping -c 4 192.168.20.254
ping -c 4 google.com
```

### Vérification de l'infrastructure Hyper-V

Depuis PowerShell sur l'hôte Windows :

```powershell
Get-VMSwitch
Get-NetNat
Get-VMNetworkAdapterVlan -VMName "SRV-DC01"
Get-VMNetworkAdapterVlan -VMName "SRV-LNX01"
```

La comparaison des paramètres VLAN des deux
machines virtuelles a permis d'identifier
une différence de configuration.

## 8. Cause identifiée

| Machine virtuelle | Configuration VLAN initiale |
|---|---|
| SRV-DC01 | Access VLAN 2 |
| SRV-LNX01 | Untagged |

Les deux serveurs utilisaient le même sous-réseau IP,
mais leurs configurations VLAN étaient incompatibles.

Cette différence empêchait leur communication
au niveau de la couche liaison de données.

## 9. Schéma avant correction

```mermaid
flowchart TD
    A["SRV-DC01 - 192.168.20.10"]
    B["Access VLAN 2"]
    C["Commutateur virtuel natexo"]
    D["Mode Untagged"]
    E["SRV-LNX01 - 192.168.20.20"]

    A --> B
    B --> C
    E --> D
    D --> C
    A -.->|Communication impossible| E

    style D fill:#f8d7da,color:#721c24
    style E fill:#f8d7da,color:#721c24
```

## 10. Solution apportée

Configuration de la carte réseau virtuelle
du serveur Linux dans le VLAN 2.

Commande exécutée depuis l'hôte Hyper-V :

```powershell
Set-VMNetworkAdapterVlan -VMName "SRV-LNX01" -Access -VlanId 2
```

Vérification de la modification :

```powershell
Get-VMNetworkAdapterVlan -VMName "SRV-LNX01"
```

## 11. Schéma après correction

```mermaid
flowchart TD
    A["SRV-DC01 - 192.168.20.10"]
    B["Access VLAN 2"]
    C["Commutateur virtuel natexo"]
    D["Access VLAN 2"]
    E["SRV-LNX01 - 192.168.20.20"]

    A --> B
    B --> C
    C --> D
    D --> E
    A <-->|Communication retablie| E

    style B fill:#d4edda,color:#155724
    style D fill:#d4edda,color:#155724
    style E fill:#d4edda,color:#155724
```

## 12. Validation de la résolution

| Test | Avant correction | Après correction |
|---|---|---|
| Communication avec SRV-DC01 | Échec | Réussite |
| Communication avec la passerelle | Échec | Réussite |
| Connectivité Internet | Échec | Rétablie |
| Résolution DNS externe | Échec | Rétablie |

Le fonctionnement du réseau a été rétabli
après correction de la configuration VLAN.

## 13. Mesures préventives proposées

- Documenter les VLAN de chaque machine virtuelle.
- Vérifier les paramètres des cartes réseau virtuelles.
- Maintenir un plan d'adressage à jour.
- Contrôler la connectivité après chaque modification.
- Vérifier les couches réseau de manière méthodique.

## 14. Retour d'expérience

Cet incident m'a permis de comprendre qu'une
configuration IP correcte ne garantit pas
à elle seule la communication entre deux équipements.

Le diagnostic doit également prendre en compte
la couche liaison de données et la segmentation VLAN.

La comparaison des configurations d'un équipement
fonctionnel et d'un équipement en panne constitue
une méthode efficace de recherche d'incidents.

## 15. Compétences mobilisées

- Administration Hyper-V.
- Configuration des VLAN.
- Adressage IPv4.
- Configuration réseau Linux.
- Compréhension du modèle OSI.
- Diagnostic de connectivité.
- Utilisation de PowerShell.
- Résolution d'incidents réseau.
- Documentation technique.

## 16. Preuves techniques

La configuration VLAN actuelle est illustrée dans les [preuves d'architecture](../06-Captures/Index-Preuves.md#01-architecture). Les tests réseau après maintenance figurent dans les [preuves MCO](../06-Captures/Index-Preuves.md#06-maintenance-mco). Ces captures de décembre confirment l'état après correction, et non l'incident initial de novembre.

## Documentation associée

- [Architecture réseau](../01-Architecture/README.md)
- [Configuration réseau Linux](../03-Linux-Server/01-Configuration-Reseau.md)

[Retour au registre des incidents](./README.md)
