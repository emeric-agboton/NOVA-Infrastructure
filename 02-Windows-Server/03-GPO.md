
# Administration des stratégies de groupe (GPO) – Projet NOVA

## 1. Objectifs

- Centraliser la configuration des environnements utilisateurs.
- Appliquer des restrictions administratives.
- Renforcer la sécurité des postes de travail.
- Automatiser l'accès aux ressources réseau.

## 2. Environnement technique

- Serveur : SRV-DC01
- Domaine : nova.local
- Service : Active Directory
- Outil : Console de gestion des stratégies de groupe (GPMC)
- Poste de test : CLIENT01

## 3. Restriction du panneau de configuration

Création d'une stratégie de groupe permettant de bloquer
l'accès au panneau de configuration et aux paramètres Windows.

### Objectifs

- Limiter les modifications non autorisées.
- Préserver la configuration des postes utilisateurs.
- Centraliser l'application des restrictions.

La stratégie a été liée à une unité organisationnelle
contenant les utilisateurs concernés.

## 4. Sécurité des postes de travail

Création d'une stratégie de groupe dédiée aux paramètres
de sécurité des postes.

Un paramètre relatif au renommage du compte invité
a notamment été manipulé pendant le laboratoire.

La configuration exacte sera vérifiée ultérieurement.

## 5. Mappage automatique d'un lecteur réseau

Configuration d'une GPO permettant aux utilisateurs
du service Commercial d'accéder automatiquement
à leur dossier partagé.

- Service concerné : Commercial
- Lettre du lecteur réseau : S:
- Ressource : dossier partagé Commercial
- Application : utilisateurs du service Commercial

Cette configuration facilite l'accès aux ressources
professionnelles sans intervention manuelle de l'utilisateur.

## 6. Vérification des stratégies de groupe

### Actualiser les stratégies

```cmd
gpupdate /force
```

### Consulter les stratégies appliquées

```cmd
gpresult /r
```

### Générer un rapport détaillé

```cmd
gpresult /h C:\rapport-gpo.html
```

Cette dernière commande constitue un outil complémentaire
pour approfondir les diagnostics.

## 7. Démarche de diagnostic

Lorsqu'une GPO ne s'applique pas :

1. Vérifier la connexion du poste au domaine.
2. Vérifier la configuration DNS.
3. Vérifier l'unité organisationnelle de l'objet concerné.
4. Vérifier la liaison et l'état de la GPO.
5. Vérifier le filtrage de sécurité.
6. Actualiser les stratégies de groupe.
7. Analyser les résultats avec gpresult.
8. Corriger la configuration et tester à nouveau.

## 8. Compétences mobilisées

- Administration des stratégies de groupe.
- Gestion centralisée des environnements utilisateurs.
- Configuration des restrictions Windows.
- Automatisation du mappage des lecteurs réseau.
- Diagnostic des problèmes d'application des GPO.

## 9. État de la documentation

Documentation établie à partir de mes travaux pratiques
et de mes notes d'entraînement.

Le 14 décembre 2026, `gpresult /r /scope user` pour NOVA\sdiallo a confirmé l'application de GPO_Blocage_Panneau_Config et GPO_Lecteur_Commercial depuis SRV-DC01. La commande `control` a été refusée et le lecteur Commercial (S:) est apparu dans l'Explorateur. La stratégie locale vide n'a pas été appliquée, ce qui ne constitue pas un échec des GPO du domaine. Le paramètre relatif au compte invité reste à vérifier. Voir [l'index des captures](../06-Captures/README.md).
