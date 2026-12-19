# Rapport technique — Sauvegardes redondantes et kit de secours NOVA

**Date :** 19 décembre 2026  
**Environnement :** laboratoire personnel Hyper-V  
**Objectif :** protéger l'infrastructure avant le déploiement de GLPI, conserver deux générations de sauvegarde sur deux supports externes et libérer de l'espace sur l'hôte sans supprimer les VM de travail.

## 1. État initial et préparation

J'ai contrôlé l'état des volumes, leur capacité disponible et l'état des machines virtuelles avec PowerShell. Les quatre VM de travail étaient arrêtées lors de l'exportation. La VM `SRV-LNX01-RESTORE`, issue d'un exercice de restauration précédent, a été volontairement exclue du nouvel export et conservée sur l'hôte.

| Machine virtuelle | Rôle | Fichiers exportés | Taille logique |
|---|---|---:|---:|
| CLIENT 01 | Poste client Windows | 8 | 71,66 Gio |
| SRV-DC01 | Contrôleur de domaine, DNS | 4 | 32,79 Gio |
| SRV-LNX01 | Serveur Linux | 4 | 7,51 Gio |
| SRV-GLPI01 | Serveur Ubuntu préparé pour GLPI | 4 | 6,04 Gio |
| Total | | 20 | ≈ 118 Gio |

SRV-GLPI01 constitue ici un état de référence avant l'installation de GLPI. Le système Ubuntu et la résolution DNS avaient été préparés et contrôlés précédemment ; l'application GLPI elle-même n'est pas encore validée.

## 2. Export à froid et documentation du réseau

J'ai créé la génération `2026-12-19-Pre-GLPI` directement sur le support externe NTFS (E: au moment de l'intervention), afin d'éviter une copie intermédiaire sur C:.

```powershell
$BackupPath = "E:\NOVA-Backups\2026-12-19-Pre-GLPI"
New-Item -ItemType Directory -Path $BackupPath
Export-VM -Name "SRV-DC01","SRV-LNX01","CLIENT 01","SRV-GLPI01" -Path $BackupPath -ErrorAction Stop
```

J'ai également sauvegardé sous forme de fichiers texte les informations du réseau virtuel de l'hôte avec `Get-VMSwitch`, `Get-NetIPAddress`, `Get-NetNat` et `Get-VMNetworkAdapterVlan` (VM et système hôte).

| Document | Utilité pour une reconstruction |
|---|---|
| IP-Hote.txt | Adressage IPv4 de l'hôte |
| NAT.txt | Configuration NAT |
| VLAN-Hote.txt | VLAN des interfaces de gestion |
| VLAN-VM.txt | VLAN des interfaces virtuelles des VM |
| VSwitch.txt | Inventaire des commutateurs virtuels |

Ces relevés sont des aides à la reconstruction, pas un mécanisme de restauration automatique du réseau.

Le client possède un point de contrôle Hyper-V : le disque parent VHDX (environ 33,1 Gio) et le disque différentiel AVHDX (environ 36,9 Gio) font partie de la chaîne de disques exportée. Je n'ai pas supprimé manuellement le fichier AVHDX.

## 3. Duplication sur le second disque externe

J'ai répliqué la nouvelle génération depuis E: vers le support externe TRANSCEND (exFAT, D: au moment de la copie), avec Robocopy et journalisation.

```powershell
$Destination = "D:\NOVA-Backups\2026-12-19-Pre-GLPI"
robocopy $BackupPath $Destination /E /COPY:DAT /FFT /J /R:2 /W:5 /XJ /NP /TEE /LOG:D:\NOVA-Backups\2026-12-19-Robocopy.log
$LASTEXITCODE
```

| Indicateur Robocopy | Résultat |
|---|---:|
| Répertoires copiés | 18 |
| Fichiers copiés | 25 |
| Volume copié | 117,993 Gio |
| Échecs | 0 |
| Discordances | 0 |
| Éléments supplémentaires | 0 |
| Durée totale | 17 min 55 s |
| Code retour | 1 |

Le code retour 1 de Robocopy correspond ici à des fichiers copiés sans erreur signalée. La génération contient 20 fichiers liés aux VM et 5 fichiers de configuration réseau.

## 4. Contrôle d'intégrité et conservation des générations

J'ai comparé les deux copies en produisant, pour chaque fichier, un manifeste comprenant son chemin relatif, sa taille en octets et son empreinte SHA-256. La comparaison a été réalisée avec `Compare-Object`, en utilisant les propriétés `Fichier`, `Taille` et `SHA256`.

| Génération | Comparaison | Nombre de fichiers | Différences |
|---|---|---:|---:|
| 19/12 — Pre-GLPI | E: ↔ D: | 25 / 25 | 0 |
| 17/12 — Initial | C: ↔ D: | 21 / 21 | 0 |
| 17/12 — Initial | C: ↔ E: | 21 / 21 | 0 |

Les deux disques externes conservent ainsi la génération initiale du 17 décembre (environ 111,8 Gio) et celle du 19 décembre (environ 118 Gio). Les manifestes de la nouvelle génération ont été exportés au format CSV sur les deux supports, en dehors du répertoire contrôlé. Les documents historiques ont également été copiés sur E:.

Le contrôle confirme la correspondance des fichiers observés entre supports ; il ne remplace pas un test de démarrage, d'intégrité applicative ou de restauration complète.

## 5. Libération de l'espace disque de l'hôte

Avant de retirer l'ancienne copie locale, j'ai vérifié les chemins des configurations Hyper-V, des points de contrôle, de pagination, des disques et de leurs parents, ainsi que des lecteurs DVD virtuels. Aucun des chemins contrôlés ne dépendait du dossier d'archive locale à supprimer.

Après validation des copies externes, j'ai simulé la suppression avec `-WhatIf`, puis confirmé la suppression du seul dossier `C:\NOVA-Backups\2026-12-17-Initial`. Les machines de travail et le laboratoire de restauration ont été conservés.

| Mesure | Espace libre sur C: |
|---|---:|
| Avant | 416,84 Gio |
| Après | 528,44 Gio |
| Gain observé | **111,60 Gio** |

Le gain correspond à la différence des mesures de l'espace libre effectuées avant et après l'opération, et non à une estimation de la capacité des VM.

## 6. Kit documentaire de secours

J'ai ensuite préparé une clé USB de 7,5 Gio, formatée en exFAT et nommée `NOVA - DOCS`. La lettre D: a été réattribuée à cette clé après le retrait du disque TRANSCEND ; j'ai identifié le support avant son formatage.

Le kit `NOVA-Secours` contient :

- `01-Configurations` : les cinq relevés réseau ;
- `02-Empreintes-SHA256` : le manifeste de la sauvegarde du 19 décembre ;
- `03-Rapports` : journal et rapport d'intégrité du 17 décembre ;
- `04-Scripts` : copie des ressources d'automatisation, dont le script de création d'utilisateurs AD ;
- `05-Documentation-GitHub` : archive ZIP et copie extraite du contenu de la branche main disponibles lors de l'intervention, sans historique Git.

| Contrôle | Résultat |
|---|---:|
| Taille logique du kit | 64,7 Mio |
| Configuration réseau : source ↔ USB | 0 différence |
| Ressources d'automatisation : archive extraite ↔ copie USB | 0 différence |
| Fichiers inventoriés dans le kit | 110 |

J'ai enregistré un manifeste SHA-256 des 110 fichiers sur la clé (hors du répertoire contrôlé) et une copie de référence sur E:. Le manifeste servira à détecter une modification ou une corruption ultérieure. Les 110 fichiers n'ont toutefois pas tous fait l'objet d'une comparaison indépendante avec leur source d'origine.

La clé est un kit de secours documentaire : elle ne contient pas les disques virtuels et ne constitue pas une troisième sauvegarde intégrale des VM. Son archive GitHub précède la publication du présent rapport.

## 7. Bilan et limites

- Deux générations complètes exportées sont conservées sur deux supports externes distincts.
- Les contrôles d'intégrité des copies complètes n'ont révélé aucune différence.
- 111,60 Gio d'espace ont été récupérés sur l'hôte.
- Une documentation de reconstruction est disponible sur un troisième support amovible.
- Il s'agit d'exports complets datés, pas de sauvegardes incrémentielles au niveau des blocs.
- Le test de restauration isolé de SRV-LNX01 effectué lors de l'intervention précédente reste documenté dans le [rapport du 18 décembre](Rapport-Technique-2026-12-18.md). Aucun nouveau test de restauration n'a été réalisé pour la génération du 19 décembre.
- La stratégie 3-2-1 complète n'est pas démontrée : une copie intégrale hors site n'est pas confirmée et le kit USB ne contient pas les VM.

## 8. Prochaines actions

1. Éjecter proprement les supports et conserver au moins une copie hors ligne ; étudier le stockage hors site et le chiffrement des supports.
2. Tester la restauration du DC, du client et du futur serveur GLPI sur un environnement isolé, en documentant le démarrage et le fonctionnement des services ; mesurer le délai de restauration.
3. Définir une fréquence de sauvegarde, une politique de rétention et étudier une solution incrémentielle compatible Hyper-V.
4. Mettre à jour la documentation du kit USB après publication, puis recalculer son manifeste de contrôle.
5. Déployer GLPI sur SRV-GLPI01, puis préparer une sauvegarde et des tests de restauration adaptés à l'application et à sa base de données.

## 9. Compétences mobilisées

Cette intervention illustre la maintenance d'une infrastructure virtualisée, la gestion des sauvegardes, l'exploitation de PowerShell, le contrôle d'intégrité et la documentation d'une procédure de reprise. Les preuves exploitées sont les résultats de commandes et les captures de l'intervention ; les journaux et manifestes contenant les détails de l'environnement restent sur les supports de sauvegarde. Les captures brutes de cette séance ne sont pas publiées avec ce rapport.

[Retour à la maintenance](README.md) · [Retour au projet](../README.md)
