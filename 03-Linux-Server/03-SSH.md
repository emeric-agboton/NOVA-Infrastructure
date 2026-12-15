
# Administration à distance avec SSH – Projet NOVA

## 1. Objectifs

- Administrer un serveur Linux à distance.
- Configurer le service OpenSSH.
- Personnaliser le port de connexion.
- Vérifier les services et les ports en écoute.
- Consulter les journaux système.
- Diagnostiquer et résoudre les incidents SSH.

## 2. Environnement technique

| Paramètre | Valeur |
|---|---|
| Serveur | SRV-LNX01 |
| Système | Ubuntu Server 24.04 LTS |
| Adresse IP | 192.168.20.20 |
| Service | OpenSSH |
| Port initial | TCP 22 |
| Port final | TCP 2222 |
| Client SSH | PuTTY / Terminal |

## 3. Activation du service SSH

Vérification de l'état du service :

```bash
systemctl status ssh
```

Démarrage du service :

```bash
sudo systemctl start ssh
```

Activation du démarrage automatique :

```bash
sudo systemctl enable ssh
```

Vérification du port en écoute :

```bash
ss -tlnp | grep :22
```

Une première connexion distante a été réalisée
avec succès depuis PuTTY sur le port 22.

## 4. Modification du port SSH

Modification du fichier de configuration :

```bash
sudo nano /etc/ssh/sshd_config
```

Modification de la directive :

```text
Port 2222
```

Vérification de la syntaxe avant redémarrage :

```bash
sudo sshd -t
```

L'absence de message indique qu'aucune erreur
de syntaxe n'a été détectée.

Redémarrage du service :

```bash
sudo systemctl restart ssh
```

## 5. Incident technique rencontré

### Symptôme

Après modification du port et redémarrage du service,
le port TCP 2222 n'apparaissait pas dans la liste
des ports en écoute.

### Vérifications effectuées

```bash
systemctl status ssh
ss -tlnp
ss -tlnp | grep :2222
```

### Cause identifiée

Le serveur Ubuntu utilise un mécanisme d'activation
par socket avec systemd.

Le simple redémarrage du service SSH ne suffisait
pas à appliquer la modification du port d'écoute.

### Solution apportée

```bash
sudo systemctl daemon-reload
sudo systemctl restart ssh.socket
```

Vérification du nouveau port :

```bash
ss -tlnp | grep :2222
```

Le port TCP 2222 était désormais en écoute.

## 6. Validation de la connexion distante

Une nouvelle connexion a été réalisée depuis PuTTY
avec les paramètres suivants :

- Adresse : 192.168.20.20
- Port : 2222
- Protocole : SSH

Équivalent depuis un terminal :

```bash
ssh -p 2222 emeric@192.168.20.20
```

La nouvelle connexion a été établie avec succès.

## 7. Schéma de fonctionnement

```mermaid
flowchart TD
    A["Poste administrateur Windows"]
    B["Client SSH - PuTTY"]
    C["Commutateur virtuel Hyper-V"]
    D["SRV-LNX01 - 192.168.20.20"]
    E["OpenSSH - TCP 2222"]
    F["Session Linux distante"]

    A --> B
    B -->|Connexion SSH| C
    C --> D
    D --> E
    E --> F
```

## 8. Consultation des journaux

Afficher les derniers événements SSH :

```bash
journalctl -u ssh -n 20
```

Afficher les journaux du service :

```bash
journalctl -u ssh
```

Consulter les erreurs système :

```bash
journalctl -p err
```

## 9. Méthode de diagnostic SSH

En cas d'impossibilité de connexion :

```mermaid
flowchart TD
    A["Incident de connexion SSH"]
    B["Vérifier la connectivité réseau"]
    C["Vérifier le service et ssh.socket"]
    D["Contrôler les ports en écoute"]
    E["Vérifier la configuration SSH"]
    F["Analyser les journaux"]
    G["Corriger la configuration"]
    H["Tester une nouvelle connexion"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
```

## 10. Bonnes pratiques

- Vérifier la syntaxe avant tout redémarrage.
- Conserver une session SSH ouverte pendant
  la modification de la configuration.
- Tester une nouvelle connexion avant de fermer
  la session initiale.
- Consulter les journaux en cas de dysfonctionnement.
- Documenter les modifications effectuées.
- Ne jamais publier de mots de passe ou de clés privées.

Le changement du port SSH ne constitue pas à lui seul
une mesure de sécurisation suffisante.

## 11. Compétences mobilisées

- Administration Linux à distance.
- Configuration du service OpenSSH.
- Administration des services systemd.
- Vérification des ports réseau.
- Analyse des journaux système.
- Diagnostic et résolution d'incidents.
- Documentation technique.

## 12. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

Le 15 décembre 2026, ssh.service et ssh.socket étaient actifs et activés ; le port 2222 était en écoute IPv4 et IPv6, sans écoute du port 22 dans le résultat filtré. La configuration effective indiquait PasswordAuthentication yes, PubkeyAuthentication yes et PermitRootLogin without-password (accès root par mot de passe interdit, pas une interdiction totale de connexion root). Les contrôles après maintenance ont confirmé le fonctionnement de SSH. Une authentification exclusivement par clé reste une amélioration possible, non réalisée ici. Voir [l'index des captures](../06-Captures/README.md).

[Retour à la documentation Linux](./README.md)
