# Audit et validation de l’infrastructure NOVA

Rapport d’intervention technique — laboratoire personnel Hyper-V

Emeric AGBOTON
Intervention des 17 et 18 décembre 2026

## Synthèse

J’ai réalisé un audit des ressources et une optimisation des machines virtuelles NOVA, précédés d’une sauvegarde des exports Hyper-V. Les contrôles fonctionnels des services et six transferts Samba avec vérification SHA-256 ont confirmé le fonctionnement du laboratoire dans les conditions testées.

| Indicateur | Résultat observé |
| --- | --- |
| Ressources VM au démarrage | 19,91 → 10 Gio (−49,8 %) |
| vCPU alloués | 18 → 6 (−66,7 %) |
| Sauvegarde des trois VM | 111,8 Gio ; 21 fichiers conformes |
| Restauration | Linux importé et démarré hors réseau |
| Transferts Samba | 6/6 conformes ; 1,5 Gio copiés |

## 1. Périmètre et architecture

Hôte LABORATORY : AMD Ryzen 5 7535HS (6 cœurs, 12 processeurs logiques), 32 Go DDR5 (31,29 Gio utilisables), SSD NVMe. Réseau virtuel natexo, sous-réseau 192.168.20.0/24, passerelle NAT 192.168.20.254. Domaine Nova.local.

| Machine | Adresse IPv4 | Fonction |
| --- | --- | --- |
| SRV-DC01 | 192.168.20.10 | AD DS, DNS, DHCP |
| SRV-LNX01 | 192.168.20.20 | Ubuntu 24.04.5 LTS, SSH, Samba |
| CLIENT 01 | 192.168.20.100 | Windows 11 Pro, membre du domaine |

Périmètre : environnement de formation, sans utilisateurs de production. Les mesures ne constituent ni un engagement de niveau de service ni une certification de résilience complète.

## 2. Sauvegarde préventive — 17 décembre

Les trois VM ont été arrêtées, puis exportées avec Export-VM vers C:\NOVA-Backups\2026-12-17-Initial. La configuration réseau (IP, NAT, VLAN de l’hôte et des VM, vSwitch) a également été exportée sous forme de fichiers texte.

| Export Hyper-V | Taille (Gio) |
| --- | --- |
| CLIENT 01 | 71,66 |
| SRV-DC01 | 32,79 |
| SRV-LNX01 | 7,35 |
| Total (arrondi) | 111,80 |

Une copie Robocopy vers D:\NOVA-Backups\2026-12-17-Initial (support TRANSCEND, exFAT) a transféré 21 fichiers et 14 répertoires en trois minutes, sans échec ni discordance. Le contenu a ensuite été comparé fichier par fichier par empreinte SHA-256.

La copie garantit la concordance des fichiers comparés, mais pas à elle seule une restauration applicative. Le support externe doit rester séparé de l’hôte lorsqu’il n’est pas utilisé ; une copie hors site reste recommandée.

## 3. Test de restauration isolé

L’export de SRV-LNX01 (7,35 Gio) a été recopié depuis D: vers C:\NOVA-Restore-Test. L’import en mode copie avec GenerateNewId a créé SRV-LNX01-RESTORE sur un disque VHDX distinct. La carte réseau a été déconnectée et le démarrage automatique désactivé afin de prévenir les conflits d’identité et d’adresse IP.

Après démarrage, la console Ubuntu, les volumes, SSH et smbd ont été contrôlés ; testparm a chargé la configuration Commercial. La carte eth0 était DOWN. Deux unités échouaient : systemd-networkd-wait-online (attente réseau) et nmbd (expiration du délai). Les journaux sont cohérents avec l’isolement volontaire ; une validation réseau complète nécessiterait un réseau de test séparé.

Statut : démarrage, accès console et configuration restaurée confirmés pour Linux. Tests réseau après restauration et restaurations de SRV-DC01 et CLIENT 01 non réalisés.

## 4. Optimisation et recette fonctionnelle — 18 décembre

| VM | vCPU après | RAM allouée lors du test |
| --- | --- | --- |
| SRV-DC01 | 2 | 4 Gio |
| SRV-LNX01 | 2 | 2 Gio |
| CLIENT 01 | 2 | 4 Gio |
| Total | 6 | 10 Gio |

Les ressources initiales totalisaient 18 vCPU et 19,91 Gio au démarrage. Le redimensionnement réduit la réservation initiale ; ce n’est pas une mesure de gain de débit ou de temps de réponse avant/après.

| Contrôle | Résultat |
| --- | --- |
| AD DS / DNS / DHCP | Services NTDS, DNS, DHCPServer, Netlogon, KDC actifs. DCDIAG : Connectivity, Advertising, Services et DNS de base réussis. |
| DHCP et domaine | Étendue .100–.150, bail 5 jours ; client .100, DNS .10, passerelle .254 ; canal sécurisé True. |
| Linux et réseau | SSH 2222 et Samba 445 accessibles ; aucun service en échec sur le serveur actif ; ping vers DC et passerelle sans perte sur 4 paquets. |
| Accès Commercial | Alice autorisée, Bob refusé (erreur système 5) ; dossier root:commercial, mode 770. Samba autonome, comptes locaux distincts du domaine. |

### Incident DNS : résolution du serveur Linux

Le client atteignait 192.168.20.20 par IP mais ne résolvait pas srv-lnx01.nova.local. La recherche dans la zone Nova.local n’a retourné aucun enregistrement. L’ajout d’un A vers 192.168.20.20 puis ipconfig /flushdns avec élévation a rétabli la résolution ; Resolve-DnsName, nslookup et ping par nom l’ont confirmée.

## 5. Mesure des performances de LABORATORY

Collecte PowerShell ISE le 18/12/2026, de 12:54:35 à 12:57:33 (60 échantillons, environ 3 secondes d’intervalle). Les trois VM sont restées Running et MemoryStatus OK à chaque relevé.

| Indicateur | Moyenne | Maximum |
| --- | --- | --- |
| CPU hôte | 12,82 % | 43 % |
| RAM utilisée | 19,66 Gio | 20,00 Gio |
| Activité disque C: | 1,38 % | 12 % |
| Latence disque | 0,151 ms | 1,557 ms |
| Écriture disque | 6,33 Mio/s | 366,53 Mio/s |

![CPU hôte et repères des transferts](Resultats/CPU-Hote.png)

Le pic CPU à 126,7 secondes (43 %) coïncide avec le quatrième transfert et un pic d’écriture de 366,53 Mio/s. La mémoire disponible est restée au moins à 11,29 Gio.

| VM | Demande RAM max. | RAM allouée | CPU max. relevé |
| --- | --- | --- | --- |
| SRV-DC01 | 2,60 Gio | 4 Gio | 0 % |
| SRV-LNX01 | 0,74 Gio | 2 Gio | 4 % |
| CLIENT 01 | 2,76 Gio | 4 Gio | 9 % |

Source : NOVA-Performances-2026-12-18_12-54-34.csv ; moyennes arithmétiques des échantillons.

## 6. Transferts Samba et intégrité

Le premier essai a échoué faute d’authentification Samba dans la session PowerShell utilisée. La connexion explicite avec le compte local Alice (net use), puis Get-ChildItem, ont permis de rétablir l’accès sans désactiver le blocage des invités de Windows.

Une fonction PowerShell a copié six fois un fichier de 256 Mio, mesuré chaque copie, comparé l’empreinte SHA-256 source/destination, puis supprimé les copies de test. Chaque résultat a été enregistré dans le CSV.

| Test | Début (heure Paris) | Durée (s) | Débit (Mio/s) | SHA-256 |
| --- | --- | --- | --- | --- |
| 1 | 12:55:41 | 0,527 | 485,86 | OK |
| 2 | 12:56:00 | 0,426 | 601,62 | OK |
| 3 | 12:56:21 | 0,417 | 613,74 | OK |
| 4 | 12:56:41 | 0,432 | 592,91 | OK |
| 5 | 12:57:00 | 0,411 | 622,71 | OK |
| 6 | 12:57:21 | 0,417 | 613,80 | OK |

Volume total : 1,5 Gio. Débit moyen arithmétique : 588,44 Mio/s ; débit global calculé sur les seules durées de copie arrondies : environ 584 Mio/s. Intégrité : 6/6.

Les débits concernent des copies intra-hôte et peuvent bénéficier du cache ; ils ne représentent pas un débit physique garanti. Cinq transferts ont eu lieu dans la fenêtre planifiée, le sixième dans la fenêtre de retour au repos. Tous sont inclus dans la collecte.

## 7. Conclusion, réserves et suites

Je recommande de conserver le dimensionnement actuel dans ce laboratoire : aucun engorgement durable n’a été observé, les services testés répondaient et les transferts étaient intègres. Le test correspond à une charge ponctuelle et non à un stress test continu ; les pics inférieurs à trois secondes peuvent être manqués.

| Priorité | Action recommandée |
| --- | --- |
| Haute | Tester les restaurations du contrôleur de domaine et du client dans un périmètre séparé ; valider ensuite les accès applicatifs et mesurer le temps de reprise. |
| Haute | Conserver une copie de sauvegarde déconnectée et une copie hors site ; planifier des sauvegardes régulières et vérifier leur intégrité. |
| Moyenne | Réaliser une charge continue de plusieurs minutes avec échantillonnage plus fréquent et charge reproductible avant/après. |
| Moyenne | Examiner les paramètres Samba de compatibilité et accès invité ; conserver un partage authentifié et documenter les droits. |

## 8. Compétences mobilisées — référentiel TSSR

| CP (REAC 2023) | Mise en pratique dans NOVA |
| --- | --- |
| CP 2 — Serveurs Windows / AD | Contrôles du domaine, DNS, DHCP et résolution de l’incident. |
| CP 3 — Serveurs Linux | Services, permissions Linux et Samba, SSH, journaux. |
| CP 4 — Réseau IP | Adressage, DNS, ping, vérification des ports. |
| CP 5 — Infrastructure virtualisée | Inventaire Hyper-V, vCPU, RAM, mesures de performance. |
| CP 6 — Automatisation par scripts | Collecte CSV, copies chronométrées, contrôle SHA-256. |
| CP 8 — Sauvegardes / restaurations | Exports, Robocopy, contrôle des 21 fichiers, restauration Linux isolée. |

Référence : REAC Technicien supérieur systèmes et réseaux, TP-01351, millésime 02, validation 24/05/2023, p. 8/42 (document fourni). Il s’agit d’exemples de mise en pratique, et non d’une validation officielle de toutes les compétences.


## Pièces de référence

[CSV et synthèse](README.md) · [Index des preuves](../06-Captures/Index-Preuves.md).

- [Exports des VM et tailles.](../06-Captures/07-Sauvegardes-Performances/79-Export-VM.webp)
- [Copie Robocopy, zéro échec.](../06-Captures/07-Sauvegardes-Performances/80-Copie-Externe.png)
- [21 empreintes concordantes.](../06-Captures/07-Sauvegardes-Performances/81-Integrite-SHA256.png)
- [Clonage isolé, disque indépendant, état Running.](../06-Captures/07-Sauvegardes-Performances/82-Restauration-Demarrage.webp)
- [SSH et smbd actifs, eth0 DOWN.](../06-Captures/07-Sauvegardes-Performances/83-Restauration-Services.webp)
- [Délais d’attente réseau et nmbd sur la VM isolée.](../06-Captures/07-Sauvegardes-Performances/84-Restauration-Journaux.png)
- [Résolution DNS rétablie.](../06-Captures/07-Sauvegardes-Performances/85-DNS-Correction.webp)
- [Collecte de trois minutes terminée.](../06-Captures/07-Sauvegardes-Performances/87-Collecte-Hote.webp)
- [Copies 4 à 6 intègres.](../06-Captures/07-Sauvegardes-Performances/88-Transferts-Client.webp)
- [Ports TCP accessibles et refus de Bob](../06-Captures/07-Sauvegardes-Performances/86-Ports-Bob-Refus.webp)
