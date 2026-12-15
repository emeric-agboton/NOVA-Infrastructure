# INC-006 – Synchronisation horaire du contrôleur de domaine

Date : 14 décembre 2026  
Équipement : SRV-DC01 (Hyper-V, nova.local)  
Statut : synchronisation NTP rétablie ; contrôle SystemLog à approfondir.

## Symptôme et diagnostic

La commande dcdiag /q signalait un échec Advertising et LocatorCheck : le contrôleur ne se publiait pas comme serveur de temps et le localisateur de serveur de temps retournait l'erreur 1355. La résolution DNS SRV LDAP réussissait. Le journal système contenait également des erreurs DHCP et de pré-attestation ; elles ne sont pas assimilées à un défaut NTP.

## Intervention

La configuration W32Time a été ajustée avec les pairs NTP time.windows.com et 0.fr.pool.ntp.org. Après redémarrage du service et resynchronisation, la source restait VM IC Time Synchronization Provider, avec indicateur de dérive 3 (non synchronisé).

Le service d'intégration Hyper-V de synchronisation date/heure a ensuite été désactivé sur SRV-DC01. Le service W32Time a été redémarré et la source vérifiée.

```powershell
Restart-Service W32Time
w32tm /resync /rediscover
w32tm /query /source
w32tm /query /status
```

## Validation

- Source : time.windows.com,0x8.
- Indicateur de dérive : 0 (aucun avertissement).
- Dernière synchronisation réussie : 14/12/2026 à 10:51:10.
- LocatorCheck : réussi.
- dcdiag /q : des événements du journal système étaient encore rapportés ; le test SystemLog restait en échec.
- Un bail DHCP actif de CLIENT.Nova.local (192.168.20.100) a ensuite été constaté. Cela ne démontre pas à lui seul la disparition de tous les événements DHCP.

## Retour d'expérience

Une commande de resynchronisation réussie ne suffit pas : la source effective et l'état de synchronisation doivent être contrôlés. Dans un domaine virtualisé, il faut maîtriser les sources horaires afin d'éviter les incohérences. Cette correction correspond au laboratoire et ne constitue pas une consigne générale de désactivation des services d'intégration Hyper-V en production.

Les captures 13, 18A, 20 et 21C ont été sélectionnées ; voir [l'index des preuves](../06-Captures/README.md).

[Retour au registre des incidents](README.md)
