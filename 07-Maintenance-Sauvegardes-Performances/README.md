# Maintenance, sauvegardes et performances — NOVA

Interventions des 17–18 décembre 2026, laboratoire personnel Hyper-V.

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

## Données de mesure

- [Première collecte — sans transfert confirmé](Resultats/NOVA-Performances-2026-12-18_12-35-01.csv)
- [Collecte avec transferts](Resultats/NOVA-Performances-2026-12-18_12-54-34.csv)
- [Transferts CLIENT 01 — CSV communiqué](Resultats/NOVA-Transferts-2026-12-18_12-55-41.csv)

## Suites

Tester la restauration du DC et du client ainsi que les échanges applicatifs sur un réseau de restauration isolé. Planifier des sauvegardes régulières et mener une charge continue reproductible avec échantillonnage plus fréquent. Conserver les réserves existantes : version GitHub du script AD à tester, GPO invité et événements SystemLog à approfondir.

[Retour au projet](../README.md)
