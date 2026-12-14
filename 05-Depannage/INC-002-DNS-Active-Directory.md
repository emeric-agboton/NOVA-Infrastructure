
# INC-002 – Problème de résolution DNS et Active Directory

## 1. Identification de l'incident

| Paramètre | Information |
|---|---|
| Référence | INC-002 |
| Catégorie | Systèmes et réseaux |
| Environnement | Laboratoire NOVA |
| Équipement concerné | CLIENT01 |
| Serveur concerné | SRV-DC01 |
| Domaine | nova.local |
| Statut | Résolu |

## 2. Description de l'incident

Lors des travaux pratiques d'administration
Active Directory, le poste client rencontrait
des difficultés de communication avec le domaine.

Bien que la connectivité Internet soit disponible,
le poste client ne parvenait pas à localiser
correctement le contrôleur de domaine.

## 3. Environnement technique

| Équipement | Configuration |
|---|---|
| Contrôleur de domaine | SRV-DC01 |
| Adresse du serveur DNS interne | 192.168.20.10 |
| Poste client | CLIENT01 |
| Adresse IP observée du client | 192.168.20.100 |
| Passerelle | 192.168.20.254 |
| Domaine Active Directory | nova.local |
| Attribution IP du client | DHCP |

## 4. Symptômes observés

- Difficulté de communication avec le domaine.
- Impossible de localiser correctement le contrôleur de domaine.
- Connectivité Internet disponible.
- Problème de résolution des ressources internes.

## 5. Impact de l'incident

Une mauvaise résolution DNS peut empêcher :

- L'intégration des ordinateurs au domaine.
- L'authentification auprès du contrôleur de domaine.
- L'application des stratégies de groupe.
- L'accès aux ressources réseau internes.
- La localisation des services Active Directory.

## 6. Hypothèses de diagnostic

| Hypothèse | Vérification possible |
|---|---|
| Configuration IP incorrecte | ipconfig /all |
| Serveur DNS incorrect | Vérification des paramètres DNS |
| Contrôleur de domaine inaccessible | ping |
| Résolution DNS défaillante | nslookup |
| Problème de canal sécurisé | Test-ComputerSecureChannel |
| Décalage horaire | w32tm |
| Service Active Directory indisponible | nltest |

## 7. Démarche de diagnostic

### Vérification de la configuration réseau

```cmd
ipconfig /all
```

Cette commande permet de vérifier :

- L'adresse IPv4.
- Le masque de sous-réseau.
- La passerelle.
- Les serveurs DNS configurés.
- L'état de la configuration DHCP.

### Vérification de la connectivité

```cmd
ping 192.168.20.10
```

Un test de connectivité IP permet de distinguer
un problème réseau d'un problème de résolution DNS.

### Vérification de la résolution DNS

```cmd
nslookup nova.local
```

Une vérification complémentaire consiste à rechercher
les enregistrements SRV utilisés par Active Directory.

```cmd
nslookup -type=SRV _ldap._tcp.dc._msdcs.nova.local
```

### Localisation du contrôleur de domaine

```cmd
nltest /dsgetdc:nova.local
```

Cette commande permet de vérifier si le poste
est capable de localiser un contrôleur de domaine.

### Vérification du canal sécurisé

Depuis PowerShell sur le poste membre du domaine :

```powershell
Test-ComputerSecureChannel -Verbose
```

### Vérification de la synchronisation horaire

```cmd
w32tm /query /status
```

La synchronisation horaire est notamment importante
pour le fonctionnement de l'authentification Kerberos.

## 8. Cause identifiée

Le problème était lié à l'utilisation
d'un serveur DNS public à la place du serveur
DNS interne de l'infrastructure Active Directory.

Un serveur DNS public permet de résoudre
des noms de domaine Internet, mais ne dispose
pas des enregistrements privés nécessaires
à la localisation des services du domaine nova.local.

## 9. Schéma avant correction

```mermaid
flowchart TD
    A["CLIENT01"]
    B["Serveur DNS public"]
    C["Resolution des noms Internet"]
    D["Domaine nova.local"]
    E["Controleur de domaine SRV-DC01"]

    A --> B
    B --> C
    B -.->|Resolution interne impossible| D
    D --> E

    style B fill:#fff3cd,color:#856404
    style D fill:#f8d7da,color:#721c24
```

## 10. Solution apportée

Correction de la configuration DNS du poste client
afin d'utiliser le serveur DNS interne :

| Paramètre | Valeur |
|---|---|
| Serveur DNS interne | 192.168.20.10 |
| Serveur | SRV-DC01 |
| Domaine | nova.local |

Dans une infrastructure utilisant DHCP,
il convient également de vérifier les options :

- Option 006 : serveurs DNS.
- Option 015 : nom de domaine DNS.

La configuration exacte des options DHCP
reste à vérifier dans le laboratoire.

### Commandes complémentaires après correction

```cmd
ipconfig /flushdns
ipconfig /renew
```

La première commande vide le cache DNS local.

La seconde renouvelle la configuration IP
obtenue auprès du serveur DHCP.

## 11. Schéma après correction

```mermaid
flowchart TD
    A["CLIENT01"]
    B["DNS interne - 192.168.20.10"]
    C["Zone DNS nova.local"]
    D["Enregistrements SRV"]
    E["Controleur de domaine SRV-DC01"]
    F["Services Active Directory"]
    G["Resolution des noms Internet"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    B -->|Redirection ou resolution recursive| G

    style B fill:#d4edda,color:#155724
    style E fill:#d4edda,color:#155724
    style F fill:#d4edda,color:#155724
```

## 12. Validation de la résolution

La correction de la configuration DNS
a permis de rétablir la communication
avec le domaine Active Directory.

Les vérifications complémentaires à documenter
lors de la prochaine session sont les suivantes :

| Test | Résultat attendu |
|---|---|
| Résolution de nova.local | Réussite |
| Recherche des enregistrements SRV | Réussite |
| Localisation du contrôleur de domaine | Réussite |
| Vérification du canal sécurisé | True |
| Authentification Active Directory | Réussite |
| Application des GPO | Fonctionnelle |
| Résolution des noms Internet | Réussite |

## 13. Mesures préventives proposées

- Utiliser les serveurs DNS internes sur les postes du domaine.
- Vérifier les options DNS distribuées par DHCP.
- Documenter les paramètres réseau.
- Contrôler les enregistrements DNS et SRV.
- Vérifier régulièrement la disponibilité des services DNS.
- Contrôler la synchronisation horaire.
- Tester la résolution interne et externe après modification.

## 14. Retour d'expérience

Cet incident m'a permis de comprendre
qu'une connexion Internet fonctionnelle ne garantit
pas le bon fonctionnement d'Active Directory.

Le service DNS joue un rôle essentiel
dans la localisation des contrôleurs de domaine,
l'authentification et l'accès aux ressources internes.

Il est donc nécessaire de distinguer
la connectivité IP, la résolution DNS
et le fonctionnement des services du domaine.

## 15. Compétences mobilisées

- Administration Windows Server.
- Administration Active Directory.
- Configuration DNS et DHCP.
- Diagnostic réseau.
- Résolution de noms.
- Compréhension de l'authentification Kerberos.
- Support aux utilisateurs.
- Résolution d'incidents.
- Documentation technique.

## 16. Preuves techniques

Les captures de la configuration DNS,
des commandes de diagnostic et des résultats
seront ajoutées lorsque le laboratoire
sera de nouveau accessible.

## Documentation associée

- [Active Directory](../02-Windows-Server/01-Active-Directory.md)
- [DNS et DHCP](../02-Windows-Server/02-DNS-DHCP.md)
- [Intégration du poste client](../02-Windows-Server/05-Integration-Client.md)

[Retour au registre des incidents](./README.md)
