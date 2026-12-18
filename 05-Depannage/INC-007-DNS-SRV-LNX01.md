# INC-007 — Résolution DNS du serveur Linux

**Date :** 18 décembre 2026. **Statut :** résolu et validé sur CLIENT 01.

Le serveur répondait par IP (192.168.20.20), mais `Resolve-DnsName srv-lnx01.nova.local` retournait DNS_ERROR_RCODE_NAME_ERROR. Le canal sécurisé AD était fonctionnel et le DC était correctement résolu.

Diagnostic sur SRV-DC01 : absence d'enregistrement A pour srv-lnx01 dans la zone Nova.local. Ajout effectué avec `Add-DnsServerResourceRecordA -Name "srv-lnx01" -ZoneName "Nova.local" -IPv4Address "192.168.20.20" -TimeToLive 01:00:00`, puis `ipconfig /flushdns` en PowerShell élevé sur CLIENT 01.

Validation : `Resolve-DnsName` et `nslookup` via 192.168.20.10 renvoient 192.168.20.20 ; ping par FQDN : 4/4, zéro perte. TCP 445 et 2222 accessibles. Prévention : contrôler les enregistrements des serveurs à IP statique et inclure une recette par nom après maintenance.

[Preuve de résolution DNS](../06-Captures/07-Sauvegardes-Performances/85-DNS-Correction.webp)

[Retour au registre des incidents](README.md)
