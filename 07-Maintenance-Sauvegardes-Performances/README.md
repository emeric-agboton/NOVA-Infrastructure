# Maintenance, sauvegardes et performances — NOVA

Interventions des 17–19 décembre 2026, laboratoire personnel Hyper-V.

## 17–18 décembre : maintenance, sauvegarde initiale et performances

| Indicateur | Résultat observé |
|---|---|
| Réservation initiale des VM | 19,91 → 10 Gio (−49,8 %) |
| vCPU alloués | 18 → 6 (−66,7 %) |
| Sauvegarde à froid | 111,8 Gio ; 21/21 fichiers conformes |
| Restauration | SRV-LNX01 importé et démarré hors réseau |
| Transferts Samba | 6/6 intègres ; 1,5 Gio copiés |
| CPU hôte lors du test | 12,82 % moyen, 43 % max observé |

- [Rapport technique intégral](Rapport-Technique-2026-12-18.md)
- [Incident DNS du 18 décembre](../05-Depannage/INC-007-DNS-SRV-LNX01.md)
- [Captures et preuves](../06-Captures/Index-Preuves.md)

## 19 décembre : sauvegardes redondantes et kit de secours

| Indicateur | Résultat observé |
|---|---|
| Export à froid avant GLPI | 4 VM ; 117,993 Gio avec les relevés réseau |
| Intégrité de la nouvelle génération | 25/25 fichiers identiques (SHA-256) sur deux disques externes |
| Intégrité de la génération du 17 décembre | 21/21 fichiers identiques sur les copies contrôlées |
| Espace libre sur C: | 416,84 → 528,44 Gio (+111,60 Gio) |
| Kit documentaire USB | 110 fichiers inventoriés ; 64,7 Mio |

- [Rapport technique — sauvegardes redondantes et kit de secours (19 décembre)](Rapport-Technique-2026-12-19.md)

Les deux générations sont conservées sur deux disques externes. Le kit USB est documentaire et ne contient pas les VM ; les exports sont complets, non incrémentiels. La nouvelle génération n'a pas encore fait l'objet d'un test de restauration.

## Données de mesure

- [Première collecte — sans transfert confirmé](Resultats/NOVA-Performances-2026-12-18_12-35-01.csv)
- [Collecte avec transferts](Resultats/NOVA-Performances-2026-12-18_12-54-34.csv)
- [Transferts CLIENT 01 — CSV communiqué](Resultats/NOVA-Transferts-2026-12-18_12-55-41.csv)

## Suites

Tester la restauration du DC, du client et de SRV-GLPI01 ainsi que les échanges applicatifs sur un réseau de restauration isolé. Planifier des sauvegardes régulières et mener une charge continue reproductible avec échantillonnage plus fréquent. Conserver les réserves existantes : version GitHub du script AD à tester, GPO invité et événements SystemLog à approfondir.

[Retour au projet](../README.md)
