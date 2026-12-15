
# INC-004 – Modification du port SSH non appliquée avec systemd

## 1. Identification de l'incident

| Paramètre | Information |
|---|---|
| Référence | INC-004 |
| Période | Novembre 2026 |
| Catégorie | Administration Linux |
| Environnement | Laboratoire NOVA |
| Serveur concerné | SRV-LNX01 |
| Système | Ubuntu Server 24.04 LTS |
| Service | OpenSSH |
| Statut | Résolu |

## 2. Description de l'incident

Dans le cadre de mes travaux pratiques
d'administration Linux, j'ai souhaité modifier
le port d'écoute du service SSH.

Le port TCP 22 devait être remplacé
par le port TCP 2222.

Malgré la modification du fichier de configuration
et le redémarrage du service SSH, le nouveau port
n'apparaissait pas dans les ports en écoute.

## 3. Environnement technique

| Paramètre | Valeur |
|---|---|
| Serveur | SRV-LNX01 |
| Adresse IP | 192.168.20.20 |
| Port initial | TCP 22 |
| Port souhaité | TCP 2222 |
| Client SSH | PuTTY |
| Gestionnaire de services | systemd |
| Fichier de configuration | /etc/ssh/sshd_config |

## 4. Symptômes observés

- Modification du port dans sshd_config.
- Redémarrage du service SSH effectué.
- Nouveau port absent des ports en écoute.
- Nouvelle connexion sur le port 2222 impossible.

## 5. Impact de l'incident

La nouvelle configuration SSH n'était pas appliquée.

Une mauvaise manipulation pouvait également
entraîner une perte de l'accès distant au serveur.

## 6. Hypothèses de diagnostic

| Hypothèse | Vérification |
|---|---|
| Erreur de syntaxe | sshd -t |
| Service SSH arrêté | systemctl status ssh |
| Port non disponible | ss -tlnp |
| Configuration contradictoire | Fichiers sshd_config et sshd_config.d |
| Activation par socket | systemctl status ssh.socket |
| Filtrage réseau | Vérification du pare-feu |

## 7. Démarche de diagnostic

### Vérification du fichier de configuration

```bash
sudo nano /etc/ssh/sshd_config
```

Directive configurée :

```text
Port 2222
```

### Vérification de la syntaxe

```bash
sudo sshd -t
```

Aucune erreur de syntaxe n'a été détectée.

### Redémarrage du service

```bash
sudo systemctl restart ssh
```

### Vérification des ports en écoute

```bash
ss -tlnp
ss -tlnp | grep :2222
```

Le port TCP 2222 n'apparaissait toujours pas.

## 8. Cause identifiée

Ubuntu utilise un mécanisme d'activation
par socket avec systemd.

Dans cette configuration, ssh.socket participe
à la gestion du port d'écoute du service SSH.

Le simple redémarrage du service ssh
ne suffisait pas à actualiser le socket d'écoute.

## 9. Schéma avant correction

```mermaid
flowchart TD
    A["Modification de sshd_config"]
    B["Port 2222 configure"]
    C["Redemarrage de ssh.service"]
    D["Socket non actualise"]
    E["Port 2222 indisponible"]
    F["Connexion distante impossible"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F

    style D fill:#fff3cd,color:#856404
    style E fill:#f8d7da,color:#721c24
    style F fill:#f8d7da,color:#721c24
```

## 10. Solution apportée

Rechargement de la configuration systemd :

```bash
sudo systemctl daemon-reload
```

Redémarrage du socket SSH :

```bash
sudo systemctl restart ssh.socket
```

Redémarrage du service SSH :

```bash
sudo systemctl restart ssh
```

Vérification du nouveau port :

```bash
sudo ss -tlnp | grep :2222
```

Le port TCP 2222 était désormais en écoute.

## 11. Schéma après correction

```mermaid
flowchart TD
    A["sshd_config - Port 2222"]
    B["systemctl daemon-reload"]
    C["Redemarrage de ssh.socket"]
    D["Port TCP 2222 en ecoute"]
    E["Nouvelle connexion PuTTY"]
    F["Acces distant retabli"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F

    style D fill:#d4edda,color:#155724
    style F fill:#d4edda,color:#155724
```

## 12. Validation de la résolution

Une nouvelle connexion SSH a été réalisée
avec succès depuis PuTTY.

Paramètres de connexion :

- Adresse IP : 192.168.20.20
- Port : 2222
- Protocole : SSH

Commande équivalente depuis un terminal :

```bash
ssh -p 2222 emeric@192.168.20.20
```

La session SSH initiale a été conservée ouverte
pendant la modification afin de limiter
le risque de perte d'accès au serveur.

| Test | Résultat |
|---|---|
| Validation de la syntaxe SSH | Réussie |
| Application du nouveau port | Réussie |
| Port TCP 2222 en écoute | Confirmé |
| Nouvelle connexion PuTTY | Réussie |

## 13. Commandes complémentaires de diagnostic

```bash
systemctl status ssh
systemctl status ssh.socket
systemctl cat ssh.socket
sudo sshd -T
sudo journalctl -u ssh -n 20
sudo journalctl -u ssh.socket -n 20
sudo ss -tlnp
```

Ces commandes permettent d'approfondir
le diagnostic du service, du socket
et de la configuration SSH effective.

## 14. Mesures préventives proposées

- Vérifier la syntaxe avant chaque modification.
- Identifier le mode de démarrage du service.
- Contrôler les sockets systemd.
- Conserver une session distante active.
- Tester une nouvelle connexion avant déconnexion.
- Vérifier les règles du pare-feu.
- Consulter les journaux système.
- Documenter les modifications réalisées.

Le changement du port SSH ne constitue pas
à lui seul une sécurisation suffisante du service.

## 15. Retour d'expérience

Cet incident m'a permis de mieux comprendre
le fonctionnement de systemd et la différence
entre un service et un socket.

J'ai également appris qu'une configuration
syntaxiquement correcte ne garantit pas
son application effective.

La vérification des ports en écoute et
des mécanismes d'activation des services
constitue une étape essentielle du diagnostic.

## 16. Compétences mobilisées

- Administration Linux.
- Configuration OpenSSH.
- Gestion des services systemd.
- Compréhension de l'activation par socket.
- Analyse des ports réseau.
- Consultation des journaux.
- Administration à distance.
- Diagnostic et résolution d'incidents.
- Documentation technique.

## 17. Preuves techniques

Les [preuves Linux](../06-Captures/Index-Preuves.md#03-linux-server) et [MCO](../06-Captures/Index-Preuves.md#06-maintenance-mco) confirment le service et le port d'écoute après correction. Elles ne constituent pas des captures de l'incident initial de novembre.

## Documentation associée

- [Configuration réseau Linux](../03-Linux-Server/01-Configuration-Reseau.md)
- [Administration SSH](../03-Linux-Server/03-SSH.md)
- [Maintenance système](../03-Linux-Server/05-Maintenance-Systeme.md)

[Retour au registre des incidents](./README.md)
