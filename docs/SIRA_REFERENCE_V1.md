# SIRA — Document de Référence du Projet (Version 1.0)

> **Statut :** Document fondateur  
> **Dernière mise à jour :** Juillet 2026  
> **Responsables :** CPO / CTO / Lead Software Architect  
> **Audience :** Développeurs, Designers, Chefs de projet, Investisseurs, Incubateurs, Jurys académiques  

---

## Table des Matières

### PARTIE I — FONDATIONS

- **1. Présentation Générale**
  - 1.1 Fiche d'identité du projet
  - 1.2 Contexte et origine
  - 1.3 Espace géographique cible
  - 1.4 Le marché adressable

- **2. Vision**
  - 2.1 La vision à 5 ans
  - 2.2 La vision à 10 ans
  - 2.3 L'écosystème SIRA à maturité
  - 2.4 Pourquoi l'Afrique
  - 2.5 Alignement avec les Objectifs de Développement Durable (ODD)

- **3. Mission**
  - 3.1 Énoncé de mission
  - 3.2 Les promesses faites aux utilisateurs
  - 3.3 Ce que SIRA ne fera pas (anti-mission)

- **4. Valeurs**
  - 4.1 Confiance — socle du produit
  - 4.2 Sécurité — avant tout
  - 4.3 Simplicité — accessible à tous
  - 4.4 Innovation — toujours en avance
  - 4.5 Efficacité — chaque clic compte
  - 4.6 Transparence — zéro zone d'ombre

- **5. Les Problèmes Actuels du Marché**
  - 5.1 Difficulté à trouver un fournisseur fiable
  - 5.2 Opacité des prix
  - 5.3 Paiements basés sur la confiance interpersonnelle
  - 5.4 Arnaques et faux bons de commande
  - 5.5 Absence de suivi logistique
  - 5.6 Dépendance aux outils non adaptés (WhatsApp, téléphone)
  - 5.7 Tableau récapitulatif : problème → solution → impact

- **6. Pourquoi SIRA Existe**
  - 6.1 Constat fondateur
  - 6.2 Notre réponse
  - 6.3 Notre avantage concurrentiel
  - 6.4 Le timing — pourquoi maintenant

- **7. Les Objectifs du Produit**
  - 7.1 Objectifs immédiats (MVP)
  - 7.2 Objectifs court terme (6 mois)
  - 7.3 Objectifs moyen terme (18 mois)
  - 7.4 Objectifs long terme (5 ans)
  - 7.5 Matrice objectifs / indicateurs de succès

### PARTIE II — UTILISATEURS & PRODUIT

- **8. Les Utilisateurs**
  - 8.1 Les 4 rôles du système
  - 8.2 Acheteur — profil, besoins, douleurs
  - 8.3 Fournisseur — profil, besoins, douleurs
  - 8.4 Transporteur — profil (vision future)
  - 8.5 Administrateur — rôle transverse
  - 8.6 Tableau de correspondance rôles ↔ fonctionnalités

- **9. Personas Détaillés**
  - 9.1 Acheteur — Amina (Gérante de restaurant, Abidjan)
  - 9.2 Acheteur — Mamadou (Commerçant de gros, Bamako)
  - 9.3 Fournisseur — Koné (Producteur agricole, Bouaké)
  - 9.4 Fournisseur — Aïcha (Distributrice textile, Lomé)
  - 9.5 Transporteur — Issa (Camionneur, Ouagadougou)
  - 9.6 Administrateur — SIRA Ops (Équipe plateforme)
  - 9.7 Cartes d'empathie pour chaque persona

- **10. Parcours Utilisateurs**
  - 10.1 Parcours Acheteur — Découverte → Commande → Réception
  - 10.2 Parcours Fournisseur — Inscription → Catalogue → Vente → Expédition
  - 10.3 Parcours Transporteur — Mission → Prise en charge → Livraison
  - 10.4 Parcours Administrateur — Supervision quotidienne
  - 10.5 Diagrammes ASCII des parcours
  - 10.6 Temps estimé par étape
  - 10.7 Points de friction identifiés et solutions

- **11. Fonctionnalités — Catalogue Complet**
  - 11.1 Authentification & Rôle
  - 11.2 Catalogue Produits
  - 11.3 Recherche
  - 11.4 Panier & Commande
  - 11.5 Suivi de Commande
  - 11.6 Dashboard Administrateur
  - 11.7 Dashboard Fournisseur
  - 11.8 Route Map
  - 11.9 Fonctionnalités Transverses

- **12. Cas d'Utilisation**
  - 12.1 Cas n°1 — Achat transfrontalier CI → Ghana
  - 12.2 Cas n°2 — Approvisionnement restaurant local
  - 12.3 Cas n°3 — Gestion catalogue fournisseur
  - 12.4 Cas n°4 — Supervision admin hebdomadaire
  - 12.5 Diagrammes de séquence pour chaque cas

- **13. Règles Métier**
  - 13.1 Cycle de vie d'une commande
  - 13.2 Cycle de vie du statut escrow
  - 13.3 Règle de commission (3% fournisseur)
  - 13.4 Règle de livraison offerte (seuil 30 000 FCFA)
  - 13.5 Règle d'affichage des badges produit (priorité)
  - 13.6 Règle de transfrontalier (50%+ des commandes)
  - 13.7 Règle de double rôle (acheteur/fournisseur)
  - 13.8 Tableau des statuts et transitions autorisées

- **14. Contraintes Métier**
  - 14.1 Contrainte offline — données JSON embarquées
  - 14.2 Contrainte de démonstration — `_useRealApi = false`
  - 14.3 Contrainte d'intégrité — toutes les clés étrangères JSON valides
  - 14.4 Contrainte de performance — `flutter analyze` zéro erreur
  - 14.5 Contrainte de design — inspirations Marco/Foodnoms/UGLYCASH
  - 14.6 Contrainte de palette — couleurs SIRA préservées
  - 14.7 Contrainte cross-border — au moins 50% des ordres

### PARTIE III — ARCHITECTURE

- **15. Architecture Générale**
  - 15.1 Vue d'ensemble (diagramme ASCII)
  - 15.2 Séparation stricte frontend / backend
  - 15.3 Principe de communication : API REST uniquement
  - 15.4 Principe offline-first (MVP)
  - 15.5 Principe d'évolutivité

- **16. Architecture Logicielle**
  - 16.1 Vue macro : Flutter ↔ Django ↔ JSON / DB
  - 16.2 Arbre du projet complet
  - 16.3 Règle de non-répétition des données JSON
  - 16.4 Synchronisation `data/` ↔ `assets/data/`

- **17. Architecture Flutter**
  - 17.1 Organisation des dossiers
  - 17.2 State management : Provider
  - 17.3 Arbre des providers (Auth, Cart, Product)
  - 17.4 Arbre des routes (`main.dart`, 13 routes)
  - 17.5 Arbre des écrans (18 écrans)
  - 17.6 Arbre des widgets (5 widgets réutilisables)
  - 17.7 Services : ApiService, MockData
  - 17.8 Modèles (6 entités)
  - 17.9 Gestion des états (loading, empty, error, data)
  - 17.10 Convention de nommage
  - 17.11 Règles de code (zéro warning, pas de `print`, const favored)

- **18. Architecture Django**
  - 18.1 Organisation des dossiers
  - 18.2 Configuration settings.py
  - 18.3 URLs (project + app)
  - 18.4 12 endpoints REST documentés
  - 18.5 Helper `_load_json()` — lecture fichier sécurisée
  - 18.6 Gestion des erreurs (404, 405)
  - 18.7 Sécurité (CSRF exempt, CORS)
  - 18.8 Dépendances (requirements.txt)
  - 18.9 Évolution vers PostgreSQL + DRF viewsets

- **19. Communication API**
  - 19.1 Contrat d'interface
  - 19.2 Formats de requête / réponse
  - 19.3 Codes HTTP utilisés
  - 19.4 Gestion des erreurs API
  - 19.5 Tableau complet des endpoints
  - 19.6 Exemples d'appels (curl / Postman)
  - 19.7 Futur : authentification JWT

- **20. Structure des Données**
  - 20.1 Format JSON (MVP)
  - 20.2 Versions Futures (PostgreSQL)
  - 20.3 Schémas détaillés de chaque entité
  - 20.4 Contraintes d'intégrité référentielle
  - 20.5 Validation des données

- **21. Entités Principales**
  - 21.1 Product (22 produits, 7 catégories)
  - 21.2 Provider (11 fournisseurs, 6 pays)
  - 21.3 Order (6 commandes, 67% transfrontalier)
  - 21.4 Carrier (3 transporteurs, routes CI → pays voisins)
  - 21.5 Subscription (2 formules transporteur)
  - 21.6 Stats (agrégats dashboard)
  - 21.7 User (modèle mocké avec rôles multiples)

- **22. Relations Entre les Entités**
  - 22.1 Diagramme relationnel ASCII
  - 22.2 Product → Provider (N:1)
  - 22.3 Order → Product (N:M via articles)
  - 22.4 Order → Carrier (N:1)
  - 22.5 Order → StatutEscrow (1:1)
  - 22.6 User → Roles (N:M via `_roles`)
  - 22.7 Tableau des cardinalités

- **23. Sécurité**
  - 23.1 Périmètre actuel (démo, pas de données réelles)
  - 23.2 Gestion des tokens (mockés)
  - 23.3 Protection CSRF
  - 23.4 CORS (configuration permissive)
  - 23.5 Sécurité des endpoints GET (méthodes restreintes)
  - 23.6 Futures couches : JWT, HTTPS, rate limiting
  - 23.7 Données sensibles : clé API, base de données

- **24. Gestion des Permissions**
  - 24.1 Rôles et accès
  - 24.2 Matrice permissions (lecture / écriture / admin)
  - 24.3 Contrôle d'accès côté Flutter
  - 24.4 Contrôle d'accès côté Django (futur)
  - 24.5 Principe du moindre privilège

### PARTIE IV — DESIGN & EXPÉRIENCE

- **25. UX/UI — Philosophie**
  - 25.1 Principes directeurs
  - 25.2 Inspirations (Stripe, Revolut, Marco, Wave)
  - 25.3 Mobile-first, puis web
  - 25.4 Accessibilité
  - 25.5 Micro-interactions et animations
  - 25.6 Ton et voix de l'interface

- **26. Design System**
  - 26.1 Palette de couleurs complète (17 couleurs)
  - 26.2 Typographie : Poppins
  - 26.3 Surface stack (3 niveaux + 2 accents)
  - 26.4 Ombres (dual-layer, 12 niveaux)
  - 26.5 Border radius (16px standard, 18px cards, 100px pills)
  - 26.6 Espacement (base 4px)
  - 26.7 Icônes (Material Design + Cupertino)
  - 26.8 Composants réutilisables

- **27. Navigation**
  - 27.1 Arbre de navigation complet
  - 27.2 Bottom navigation (4 tabs)
  - 27.3 Routes et arguments (tableau)
  - 27.4 Ordre de parcours recommandé pour la démo
  - 27.5 Gestion du bouton retour
  - 27.6 Transitions entre écrans

### PARTIE V — MARCHÉ & BUSINESS

- **28. Modèle Économique**
  - 28.1 Commission de 3% par vente (fournisseur)
  - 28.2 Abonnements transporteurs (15 000 FCFA/mois, 150 000 FCFA/an)
  - 28.3 Modèle freemium pour les acheteurs
  - 28.4 Projection de revenus à 3 ans
  - 28.5 Structure de coûts
  - 28.6 Point mort (seuil de rentabilité)

- **29. Plan de Monétisation**
  - 29.1 Phase 1 — Commission (months 1-12)
  - 29.2 Phase 2 — Abonnements premium (months 6-18)
  - 29.3 Phase 3 — Services additionnels (months 12-24)
  - 29.4 Phase 4 — Place de marché financière (months 24-36)
  - 29.5 Tarifs comparés à la concurrence

- **30. KPI**
  - 30.1 Indicateurs d'engagement (MAU, commandes/utilisateur)
  - 30.2 Indicateurs de revenus (GMV, commission nette)
  - 30.3 Indicateurs de satisfaction (NPS, délai livraison)
  - 30.4 Indicateurs techniques (uptime API, crash-free rate)
  - 30.5 Tableau de bord des KPI cibles par phase
  - 30.6 Objectifs chiffrés à 6, 12, 24 mois

### PARTIE VI — STRATÉGIE & ROADMAP

- **31. Roadmap Produit**
  - 31.1 Phase 0 — MVP validé (actuel)
  - 31.2 Phase 1 — Authentification réelle + PostgreSQL (3 mois)
  - 31.3 Phase 2 — Paiement Mobile Money + Escrow réel (6 mois)
  - 31.4 Phase 3 — Géolocalisation + Messagerie intégrée (9 mois)
  - 31.5 Phase 4 — IA recommandations + Marketplace ouverte (12 mois)
  - 31.6 Calendrier Gantt textuel
  - 31.7 Jalons clés et deliverables

- **32. Vision sur 5 Ans**
  - 32.1 Année 1 — Validation (Côte d'Ivoire)
  - 32.2 Année 2 — Expansion UEMOA (8 pays)
  - 32.3 Année 3 — Licence bancaire + Assurance
  - 32.4 Année 4 — Intelligence Artificielle embarquée
  - 32.5 Année 5 — Écosystème complet (place de marché financière)
  - 32.6 Scénarios alternatifs (pessimiste, réaliste, optimiste)

- **33. Défis Techniques**
  - 33.1 Passage de JSON à PostgreSQL (migration)
  - 33.2 Gestion des transactions escrow réelles
  - 33.3 Synchronisation offline → online
  - 33.4 Scalabilité du système de messagerie
  - 33.5 Performance des recherches et recommandations IA
  - 33.6 Sécurisation des paiements Mobile Money
  - 33.7 Complexité de la géolocalisation temps réel
  - 33.8 Multi-langue (français, anglais, langues locales)

- **34. Risques**
  - 34.1 Risques techniques
  - 34.2 Risques marché (concurrence, adoption)
  - 34.3 Risques réglementaires (licences, RGPD, protection des données)
  - 34.4 Risques financiers (trésorerie, rentabilité)
  - 34.5 Risques opérationnels (équipe, infrastructure)
  - 34.6 Matrice probabilité / impact
  - 34.7 Plans de mitigation

### PARTIE VII — OPÉRATIONS

- **35. Évolutions Futures** (focus technique)
  - 35.1 Authentification OTP réelle (Twilio / SMS local)
  - 35.2 Base de données PostgreSQL + migrations Django
  - 35.3 Paiement Mobile Money (Orange Money, MTN MoMo, Wave, FreeMoney)
  - 35.4 Système d'escrow avec API bancaire partenaire
  - 35.5 Google Maps / OSM pour tracking temps réel
  - 35.6 Notifications push (Firebase Cloud Messaging)
  - 35.7 Chat intégré (WebSockets / Firebase)
  - 35.8 IA recherche et recommandations (Embeddings + Vector DB)
  - 35.9 Système de notation et réputation fournisseurs
  - 35.10 Application Transporteur dédiée
  - 35.11 Site web vitrine / SEO
  - 35.12 Marché multi-devises (FCFA, Naira, Cedi, Franc CFA)

- **36. Questions Fréquentes**
  - 36.1 Technique
  - 36.2 Business
  - 36.3 Design
  - 36.4 Juridique
  - 36.5 Déploiement

- **37. Guide de Démonstration**
  - 37.1 Prérequis (Flutter, Python, navigateur)
  - 37.2 Installation et lancement
  - 37.3 Parcours de démonstration recommandé (15 minutes)
  - 37.4 Ce qui est mocké / ce qui est réel
  - 37.5 Points forts à démontrer
  - 37.6 Réponses aux questions probables du jury

- **38. Glossaire**
  - 38.1 Termes métier
  - 38.2 Termes techniques
  - 38.3 Sigles et abréviations
  - 38.4 Traductions (français / anglais)

- **39. Conclusion**
  - 39.1 Où nous en sommes
  - 39.2 Ce qui a été accompli
  - 39.3 Ce qui reste à faire
  - 39.4 Pourquoi SIRA va réussir
  - 39.5 Appel à action

---

## PARTIE I — FONDATIONS

---

# 1. Présentation Générale

## 1.1 Fiche d'identité du projet

| Champ | Valeur |
|---|---|
| **Nom du produit** | SIRA |
| **Nature** | Plateforme numérique B2B de mise en relation acheteurs-fournisseurs-transporteurs en Afrique |
| **Secteur** | Commerce inter-régional, Logistique, Fintech (escrow) |
| **Zone géographique cible** | Afrique de l'Ouest (Côte d'Ivoire, Ghana, Nigeria, Togo, Bénin, Sénégal, Mali, Burkina Faso) |
| **Cible utilisateur** | Commerçants, gérants de restaurants, distributeurs, producteurs, transporteurs |
| **Stack technique** | Flutter (frontend) + Django REST (backend) + JSON (MVP) / PostgreSQL (production) |
| **Devise** | FCFA uniquement (pas de support multi-devise dans le MVP) |
| **Statut** | MVP fonctionnel, 100% offline, démonstration validée |
| **Design** | Material Design 3, custom design system inspiré Stripe/Marco/Wave |
| **Équipe** | CPO, CTO, Lead Software Architect (rôles combinés) |

### Pourquoi "SIRA"

Le nom SIRA a été choisi pour sa sonorité courte, mémorisable et facilement prononçable en français, anglais et langues locales d'Afrique de l'Ouest. Il n'a pas de traduction directe, ce qui permet au produit de construire sa propre signification au fil du temps — à l'image de marques comme Kodak, Sony ou Zara.

---

## 1.2 Contexte et origine

### Le constat de départ

Le commerce inter-régional en Afrique de l'Ouest représente un volume d'échanges estimé à plusieurs milliards de dollars par an, mais il repose encore largement sur :

- Des relations interpersonnelles et la confiance verbale
- Des appels téléphoniques et des échanges WhatsApp pour passer commande
- Des paiements en espèces ou via des transferts non tracés
- Aucun suivi logistique formalisé
- Aucune protection juridique en cas de litige

Ce fonctionnement artisanal entraîne :

- Un **taux d'arnaques élevé** (fausses commandes, paiements non honorés, marchandises non livrées)
- Une **difficulté d'accès aux fournisseurs fiables** pour les acheteurs
- Une **incapacité à prouver les transactions** (absence de trace écrite)
- Un **manque de financement** pour les fournisseurs (pas d'historique de transactions vérifiable)

### La genèse du projet

SIRA est né de l'observation suivante : les outils existants (WhatsApp, téléphone, cash) ne sont pas adaptés au volume et à la complexité du commerce B2B inter-régional. Les plateformes étrangères (Amazon, Alibaba) sont :

1. **Non adaptées** au contexte africain (paiement par carte bancaire majoritaire, pas de Mobile Money)
2. **Non accessibles** (anglophone, UX occidentale, devises étrangères)
3. **Trop chères** (frais de commission élevés, logistique non optimisée)

SIRA propose une **alternative africaine, en FCFA, avec Mobile Money, adaptée aux usages locaux**.

### Pourquoi maintenant

Plusieurs facteurs convergent pour rendre SIRA pertinente en 2026 :

| Facteur | Impact |
|---|---|
| **Pénétration smartphone** | +40% en Afrique subsaharienne (2022-2026), le mobile commerce explose |
| **Zone de libre-échange africaine (ZLECAf)** | Suppression des barrières douanières, le commerce inter-africain va croître |
| **Mobile Money mature** | Orange Money, MTN MoMo, Wave comptent des centaines de millions d'utilisateurs |
| **Défiance post-COVID** | Les chaînes d'approvisionnement se digitalisent, le besoin de traçabilité est accru |
| **Génération digitale** | Les nouveaux commerçants (25-35 ans) sont nés avec le mobile et réclament des outils modernes |

---

## 1.3 Espace géographique cible

### Périmètre MVP (démo)

Le MVP de SIRA couvre **6 pays d'Afrique de l'Ouest**, avec une représentation équilibrée dans les données de démonstration :

| Pays | Code | Fournisseurs (démo) | Commandes |
|---|---|---|---|
| Côte d'Ivoire | CI | 4 | 2 |
| Ghana | GH | 2 | 1 |
| Nigeria | NG | 1 | 1 |
| Sénégal | SN | 1 | 0 |
| Togo | TG | 1 | 1 |
| Bénin | BJ | 1 | 1 |

### Logique du choix

- **Côte d'Ivoire** : marché domestique initial, hub régional, économie dynamique
- **Ghana** : voisin anglophone, corridor commercial majeur (port de Tema ↔ Abidjan)
- **Nigeria** : plus grand marché africain, hub portuaire de Lagos
- **Sénégal / Togo / Bénin** : corridors secondaires, preuve du concept multi-pays

### Expansion future (Phase 2)

Une fois le modèle validé sur ces 6 pays, l'expansion suivra les corridors économiques UEMOA + CEDEAO :

1. Mali (Bamako ↔ Abidjan corridor)
2. Burkina Faso (Ouagadougou ↔ Bobo-Dioulasso)
3. Guinée (Conakry)
4. Bénin / Togo (approfondissement)

---

## 1.4 Le marché adressable

### Taille du marché

Le commerce B2B en Afrique de l'Ouest représente un marché de **plusieurs centaines de milliards de dollars** par an. Le segment adressable par SIRA (commerce inter-régional digitalisé) est estimé à :

| Segment | Estimation |
|---|---|
| Commerce inter-régional UEMOA | ~ 15 milliards USD / an |
| Commerce informel digitalisable | ~ 30-50% du total |
| TAM (Total Addressable Market) | 5-7 milliards USD / an |
| SAM (Serviceable Addressable Market) | 500 millions - 1 milliard USD / an (Phase 1-3) |

### Concurrence

| Concurrent | Forces | Faiblesses | Position SIRA |
|---|---|---|---|
| **WhatsApp / téléphone** | Gratuit, omniprésent | Aucune sécurité, pas de traçabilité | Escrow + historique = avantage décisif |
| **Jumia** | Marque connue, logistique | B2C, paiement carte, pas adapté B2B | B2B pur, Mobile Money |
| **Marketplaces locales** | Connaissance du terrain | Petite échelle, peu de moyens | Technologie supérieure, vision plus large |
| **Alibaba / TradeKey** | Réputation internationale | Pas adapté Afrique, USD, frais élevés | Local, FCFA, Mobile Money |

### Positionnement

> **SIRA n'est pas une marketplace comme les autres.**  
> C'est une **plateforme de confiance** (trust platform) qui sécurise chaque étape de la transaction : de la recherche du fournisseur à la réception de la marchandise, en passant par le paiement séquestre (escrow).

---

#### Décisions Produit

1. **Le FCFA comme devise unique** : simplification du MVP, alignement avec la cible UEMOA prioritaire. Pas de multi-devise dans la V1 pour éviter la complexité des taux de change.
2. **B2B pur** : la plateforme exclut délibérément le B2C. Les volumes et la fréquence d'achat des professionnels justifient le modèle économique (commission 3%).
3. **6 pays dans le MVP** : suffisant pour démontrer la dimension transfrontalière sans diluer l'effort de développement.

#### Décisions Techniques

1. **Pays gérés comme données** (JSON `pays` / `ville` sur les fournisseurs et commandes) et non comme des entités codées en dur. Permet d'ajouter un nouveau pays sans recompilation (en production avec PostgreSQL, simple ligne en table).
2. **Les trajets transfrontaliers sont stockés dans le modèle `Carrier.trajet`** sous forme de chaîne `"Pays A → Pays B"`. Solution pragmatique pour le MVP, à remplacer par des clés étrangères (ville_depart / ville_arrivee) en V2.

#### Points restant à définir

- Stratégie de déploiement dans les pays hors UEMOA (Nigeria, Ghana) : licence, conformité, devise locale ?
- Partenariat Mobile Money : Orange CI, MTN CI, Wave CI ? À partir de quand ?
- Version anglaise de l'application dès la V1 ou priorité au francophone ?

#### Recommandations

1. **Commencer par un seul pays (Côte d'Ivoire)** pour la mise en production réelle, puis étendre.
2. **Négocier un partenariat Orange Money dès la Phase 1** pour intégrer le paiement réel.
3. **Documenter les exigences légales** (licence de transfert d'argent, protection des données) pays par pays avant l'expansion.

---

# 2. Vision

## 2.1 La vision à 5 ans

> **Faire de SIRA la plateforme de référence du commerce B2B sécurisé en Afrique.**

Cette phrase n'est pas un slogan vide — elle repose sur une conviction profonde : **le commerce africain a besoin d'une couche de confiance numérique** pour passer de l'informel à l'économique structuré.

Dans 5 ans, SIRA ambitionne d'être :

- Le **réseau de confiance** (trust network) qui connecte tous les acteurs du commerce B2B en Afrique de l'Ouest
- La **référence en matière d'escrow** (paiement séquestre) pour le commerce inter-régional
- Le **standard de facto** pour la traçabilité des transactions commerciales
- Un **catalyseur de croissance** pour les PME africaines qui n'ont pas accès aux marchés internationaux

### Ce que nous voulons construire

| Aujourd'hui (MVP) | Dans 5 ans |
|---|---|
| 22 produits, 6 fournisseurs | 50 000+ produits, 2 000+ fournisseurs |
| Simulation escrow | Escrow réel via API bancaire / Mobile Money |
| Données JSON embarquées | Base PostgreSQL temps réel |
| 6 pays Ouest-Africains | 15+ pays africains |
| Uniquement acheteur / fournisseur | Écosystème complet acheteur / fournisseur / transporteur / assureur |
| Commission 3% freemium | Commission + abonnements + services financiers |

---

## 2.2 La vision à 10 ans

Dans 10 ans, SIRA sera :

1. **L'infrastructure du commerce B2B africain** — au même titre que Stripe est l'infrastructure des paiements en ligne
2. Une **plateforme financière** offrant : crédit fournisseur, assurance transport, affacturage, épargne
3. Un **moteur de données** qui permet aux décideurs publics et privés de comprendre les flux commerciaux réels
4. Un **acteur de la souveraineté économique africaine** — les données du commerce inter-régional restent en Afrique

---

## 2.3 L'écosystème SIRA à maturité

```
                          ┌─────────────────────┐
                          │   SIRA Trust Core    │
                          │  (escrow + scoring)  │
                          └──────────┬──────────┘
                                     │
            ┌────────────────────────┼────────────────────────┐
            │                        │                        │
     ┌──────▼──────┐         ┌───────▼───────┐       ┌───────▼───────┐
     │   SIRA Buy   │         │  SIRA Supply   │       │  SIRA Move    │
     │ (Marketplace)│         │ (Catalogue)    │       │ (Logistique)  │
     │   B2B only   │         │   Fournisseur  │       │  Transport    │
     └──────┬──────┘         └───────┬───────┘       └───────┬───────┘
            │                        │                        │
            └────────────────────────┼────────────────────────┘
                                     │
                          ┌──────────▼──────────┐
                          │   SIRA Financials   │
                          │ (Crédit, Assurance, │
                          │   Affacturage)      │
                          └─────────────────────┘
```

Chaque brique est indépendante mais connectée via le **SIRA Trust Core** — c'est le système d'escrow et de scoring qui rend tout le reste possible.

---

## 2.4 Pourquoi l'Afrique

L'Afrique n'est pas un marché "à risques" — c'est le **dernier grand marché non structuré** du monde. Ce qui est perçu comme un manque de formalisation est en réalité une **opportunité de leapfrog** :

- Pas d'héritage bancaire lourd → Mobile Money direct
- Pas de plateforme établie → SIRA peut devenir le standard
- Population jeune et mobile-first → adoption rapide des interfaces modernes
- ZLECAf en marche → explosion annoncée du commerce inter-régional

> *"L'Afrique n'a pas besoin d'imiter les modèles occidentaux. L'Afrique a besoin de solutions africaines pour des problèmes africains."*

---

## 2.5 Alignement avec les Objectifs de Développement Durable (ODD)

SIRA contribue directement à plusieurs ODD des Nations Unies :

| ODD | Contribution SIRA |
|---|---|
| **ODD 8** — Travail décent et croissance économique | Facilite l'accès aux marchés pour les PME, crée des opportunités commerciales |
| **ODD 9** — Industrie, innovation et infrastructure | Digitalise le commerce, construit une infrastructure numérique panafricaine |
| **ODD 10** — Inégalités réduites | Donne accès aux marchés régionaux aux petits producteurs isolés |
| **ODD 12** — Consommation et production responsables | Trace les transactions, réduit les pertes liées à l'informel |
| **ODD 17** — Partenariats pour la réalisation des objectifs | Crée des ponts économiques entre les pays africains |

---

#### Décisions Produit

1. **Vision volontairement large** pour attirer les investisseurs et les talents, mais l'exécution est pragmatique et itérative.
2. **Le Trust Core (escrow + scoring) est le cœur de la proposition de valeur** — tout le reste (marketplace, logistique, finance) en découle.
3. **Souveraineté des données** positionnée comme avantage concurrentiel face aux plateformes étrangères.

#### Décisions Techniques

1. **Architecture modulaire** dès le MVP : chaque brique de l'écosystème (Buy, Supply, Move) est indépendante, ce qui permet un développement parallèle et un déploiement progressif.
2. **Le modèle de scoring fournisseur** n'est pas implémenté dans le MVP, mais la structure des données (notes, historique, nombre de commandes) a été conçue pour le supporter.

#### Points restant à définir

- Quel est le critère exact de déclenchement de chaque nouvelle brique ? (ex : "SIRA Move" est lancé quand le nombre de transporteurs atteint 200 ?)
- Partenaires institutionnels pour la licence financière : banque centrale de l'UEMOA (BCEAO) ? Banque partenaire privée ?
- Quel indicateur mesure la "souveraineté des données" ?

#### Recommandations

1. **Protéger la vision mais rester flexible** : le marché peut imposer des pivots — le Trust Core reste, le reste peut évoluer.
2. **Commencer la réflexion juridique dès maintenant** : une licence de paiement électronique prend 6 à 12 mois à obtenir.
3. **Utiliser la vision comme filtre** : une fonctionnalité qui ne sert pas la vision (ex : B2C, marketplace généraliste) est automatiquement rejetée.

---

# 3. Mission

## 3.1 Énoncé de mission

> **Mettre en relation les acheteurs, fournisseurs et transporteurs dans un environnement sécurisé afin de digitaliser le commerce et la logistique inter-régionale en Afrique de l'Ouest.**

Cette mission se décompose en trois verbes d'action :

| Verbe | Signification | Traduction produit |
|---|---|---|
| **Mettre en relation** | Créer les conditions d'une rencontre commerciale fructueuse | Catalogue, recherche, matching |
| **Sécuriser** | Éliminer les risques de la transaction | Escrow, historique tracé, processus d'acceptation |
| **Digitaliser** | Remplacer les processus informels par des outils numériques | De WhatsApp / téléphone → application structurée |

---

## 3.2 Les promesses faites aux utilisateurs

### Promesse Acheteur

> *"Vous recevrez exactement ce que vous avez commandé, dans les délais annoncés, ou vous serez remboursé."*

**Concrètement :**
- L'argent ne quitte pas le compte séquestre tant que la marchandise n'est pas réceptionnée
- Chaque commande est tracée de la passation à la livraison
- Vous pouvez contester une commande et déclencher une médiation

### Promesse Fournisseur

> *"Une fois la marchandise expédiée, vous êtes certain d'être payé dans les délais convenus."*

**Concrètement :**
- Le paiement est sécurisé par escrow — plus de faux bons de commande
- Les acheteurs arrivent qualifiés (vérifiés par la plateforme)
- Vous disposez d'un tableau de bord pour gérer vos ventes et suivre vos revenus

### Promesse Transporteur

> *"Vous recevez des missions de transport adaptées à vos itinéraires, avec un paiement garanti."*

**Concrètement :**
- Mise en relation directe avec des expéditeurs vérifiés
- Paiement automatique après confirmation de livraison
- (Fonctionnalité en développement)

### Promesse Plateforme (Administrateur)

> *"Vous disposez d'une vue complète et en temps réel de l'activité de la plateforme."*

**Concrètement :**
- Dashboard avec indicateurs clés (commandes, revenus, fournisseurs)
- Gestion centralisée des fournisseurs et abonnements
- Statistiques d'évolution

---

## 3.3 Ce que SIRA ne fera pas (anti-mission)

Il est aussi important de définir ce que SIRA ne fera **pas**. Ces limites protègent la mission et évitent la dispersion :

| SIRA ne fera pas | Raison |
|---|---|
| **B2C** (vente aux particuliers) | Le volume et la fréquence B2B justifient le modèle économique ; le B2C ajoute de la complexité sans valeur ajoutée |
| **Place de marché généraliste** | SIRA est spécialisé dans les biens du quotidien B2B (alimentaire, textile, électronique, construction, auto) |
| **Messagerie directe acheteur-fournisseur** | Pas de contact hors plateforme pour éviter les contournements et les arnaques (toutes les communications sont tracées) |
| **Support multi-devise en V1** | La complexité des taux de change et de la réglementation est différée après validation du MVP |
| **Paiement par carte bancaire** | Mobile Money est le standard africain ; la carte viendra plus tard si le besoin est avéré |

---

#### Décisions Produit

1. **Les promesses sont volontairement fortes** : elles engagent l'équipe et servent de guide pour chaque décision produit.
2. **L'absence de messagerie directe** est une décision radicale mais nécessaire. Dans le contexte africain où les relations interpersonnelles sont fortes, permettre un contact direct hors plateforme encouragerait les contournements et recréerait les problèmes que SIRA résout.
3. **La commission de 3% est transparente** et affichée dès l'inscription du fournisseur — pas de frais cachés.

#### Décisions Techniques

1. **L'anti-mission "pas de messagerie directe"** a un impact technique direct : pas de WebSocket, pas de Firebase Chat, pas de module de messagerie dans le MVP. Tout passe par le processus structuré (catalogue → commande → escrow → confirmation).
2. **L'engagement de remboursement** (promesse acheteur) nécessite un système d'escrow fonctionnel — mocké dans le MVP, réel en Phase 2.

#### Points restant à définir

- Médiation en cas de litige : comment fonctionne-t-elle ? Qui paie ? Délais ?
- Vérification des fournisseurs : quel niveau de KYC (Know Your Customer) ?
- Quelle est la politique de remboursement exacte ? (délai, conditions, frais)

#### Recommandations

1. **Formaliser les CGU** (Conditions Générales d'Utilisation) avec un avocat spécialisé dès la Phase 1.
2. **Ne pas céder à la pression des utilisateurs** qui demanderont une messagerie directe — c'est le piège classique des plateformes B2B africaines qui se transforment en répertoire WhatsApp amélioré.
3. **Tester la promesse de remboursement** avec des utilisateurs pilotes avant la Phase 2 pour calibrer les attentes.

---

# 4. Valeurs

## 4.1 Confiance — socle du produit

La confiance est le problème numéro un du commerce B2B en Afrique de l'Ouest. SIRA intègre la confiance à chaque couche :

- **Couche produit** : l'escrow est un mécanisme de confiance programmée — l'argent n'est libéré que lorsque les conditions sont remplies
- **Couche données** : chaque transaction est horodatée, tracée, et ne peut être modifiée
- **Couche interface** : transparence totale sur le statut de la commande (acheteur ET fournisseur voient la même chose)
- **Couche business** : commission transparente de 3%, pas de frais cachés

### Comment nous construisons la confiance

1. **Escrow** : le paiement n'est pas une promesse, c'est un engagement
2. **Traçabilité** : chaque étape est enregistrée et visible
3. **Processus** : les deux parties doivent confirmer (commande acceptée, expédiée, reçue, libérée)
4. **Transparence** : pas de zone d'ombre, l'état de la commande est le même pour tous

---

## 4.2 Sécurité — avant tout

La sécurité n'est pas une fonctionnalité — c'est une **condition sine qua non** de l'existence de SIRA. Sans sécurité, la plateforme n'a pas de raison d'être face à WhatsApp ou au téléphone.

### Principes de sécurité appliqués

| Niveau | Principe | Application MVP |
|---|---|---|
| **Paiement** | L'argent est séquestré | Simulation visuelle (escrow timeline) |
| **Données** | Les données financières ne sont jamais stockées en clair | Pas de données réelles dans le MVP |
| **Authentification** | Vérification de l'identité des utilisateurs | OTP simulé (login 6 chiffres) |
| **Transactions** | Traçabilité complète | Chaque commande a un statut et un historique |

### Principe de moindre privilège

Un acheteur ne voit que les fournisseurs. Un fournisseur ne voit que ses commandes. Un administrateur voit tout. Ce principe sera renforcé en production avec JWT et permissions Django.

---

## 4.3 Simplicité — accessible à tous

Le commerce B2B en Afrique de l'Ouest est pratiqué par des profils très variés : du gérant de restaurant urbain avec smartphone au producteur rural avec un téléphone d'entrée de gamme. L'application doit être utilisable par tous.

### Comment nous appliquons la simplicité

- **Pas de courbes d'apprentissage** : les actions courantes (recherche, achat, suivi) sont accessibles en 2-3 taps
- **Icônes universelles** : la loupe pour chercher, le panier pour acheter, la carte pour suivre
- **Feedback immédiat** : chaque action produit une animation ou un message de confirmation
- **États vides explicites** : "Aucune commande pour le moment" plutôt qu'un écran blanc déroutant

> *"Un bon design se remarque quand il est invisible. L'utilisateur ne se bat pas contre l'interface — il fait son travail."*

---

## 4.4 Innovation — toujours en avance

L'innovation chez SIRA n'est pas technologique pour la technologie — c'est une innovation de **résolution de problème**.

| Problème | Innovation SIRA |
|---|---|
| Arnaques aux faux bons de commande | Processus d'acceptation de commande tracé |
| Absence de traçabilité | Escrow + timeline visible des deux côtés |
| Paiement non honoré | Escrow : le fournisseur est payé automatiquement |
| Recherche difficile | Voix (simulée V1, IA V2) + image (simulée V1, IA V2) |
| Pas de dashboard | Vue fournisseur : produits, commandes, revenus |

---

## 4.5 Efficacité — chaque clic compte

Le temps c'est de l'argent, surtout pour un commerçant. SIRA optimise chaque parcours :

- **Recherche** → trouver un produit en moins de 15 secondes
- **Commande** → passer commande en moins de 3 minutes
- **Suivi** → connaître le statut en un tap
- **Dashboard** → voir ses indicateurs clés en un coup d'œil

### Anti-patrons

- Pas de formulaire à 10 champs
- Pas de confirmation inutile ("Êtes-vous sûr de vouloir ajouter au panier ?")
- Pas de navigation en escalier (3 écrans là où 1 suffit)

---

## 4.6 Transparence — zéro zone d'ombre

La transparence est le fondement de la confiance. SIRA applique la transparence à tous les niveaux :

### Transparence des prix

- Pas de surprise sur le prix total (produit + livraison + commission)
- Affichage clair de la commission SIRA (3%)
- Règle de livraison offerte connue à l'avance (seuil 30 000 FCFA)

### Transparence des statuts

- L'acheteur et le fournisseur voient exactement le même statut de commande
- Les transitions sont documentées et prévisibles
- Chaque changement de statut est horodaté

### Transparence de la plateforme

- Les CGU sont accessibles
- La politique de remboursement est claire
- Les frais sont annoncés avant toute transaction

---

#### Décisions Produit

1. **Les 6 valeurs sont classées par ordre d'importance** : la confiance est la valeur numéro 1 car c'est le problème principal résolu par SIRA.
2. **La transparence n'est pas un slogan marketing** — c'est une contrainte d'implémentation : tout statut, tout prix, toute commission doit être visible en permanence.
3. **L'innovation est dirigée par le problème** : on n'ajoute pas de l'IA parce que c'est "cool" — on l'ajoute parce que ça résout un vrai problème métier.

#### Décisions Techniques

1. **Le système d'escrow (valeur Confiance) est implémenté via un enum `StatutEscrow` avec `stepIndex`** : permet un affichage homogène et un contrôle strict des transitions.
2. **Les statuts sont synchronisés** (mêmes données pour acheteur et fournisseur) car ils lisent la même source JSON (en production : la même ligne en base de données).

#### Points restant à définir

- Faut-il un système de "badge de confiance" visible sur chaque fournisseur (ex : "Vérifié SIRA", "50+ commandes") ?
- Comment mesurer objectivement si la plateforme inspire confiance ? (NPS ? Taux de litige ?)
- La transparence s'applique-t-elle aux notes et avis laissés par les acheteurs ?

#### Recommandations

1. **Ajouter un badge "Vérifié SIRA"** aux fournisseurs ayant complété leur KYC en Phase 1 — c'est un signal fort pour les acheteurs.
2. **Publier un rapport de transparence annuel** (nombre de transactions, taux de litige, montant séquestré) — c'est un excellent outil de communication et de confiance.
3. **Préparer un "Trust Score"** (score de confiance) qui combine : vérification KYC, historique de commandes, délais respectés, notes — ce sera le Saint Graal de la plateforme en V2.

---

---

# 5. Les Problèmes Actuels du Marché

## 5.1 Difficulté à trouver un fournisseur fiable

### Le problème

Un acheteur basé à Abidjan qui veut approvisionner son restaurant en riz parfumé, en poulets congelés et en huile de palme doit actuellement :

1. Contacter ses relations personnelles (réseau, famille, amis)
2. Se rendre physiquement sur les marchés (Adjamé, Treichville)
3. Demander des recommandations à d'autres commerçants
4. Espérer que le fournisseur contacté est fiable

Ce processus est :
- **Lent** : plusieurs jours pour trouver un fournisseur de confiance
- **Limité** : l'acheteur est restreint à son réseau personnel
- **Risqué** : aucune garantie que le fournisseur tiendra ses engagements

### Ce que SIRA change

| Avant | Avec SIRA |
|---|---|
| Réseau personnel uniquement | Catalogue de fournisseurs vérifiés (en V2) |
| Déplacement physique nécessaire | Consultation en ligne |
| Aucune information sur le fournisseur | Profil, notes, historique |
| Relations orales non tracées | Tout est documenté |

---

## 5.2 Opacité des prix

### Le problème

Dans le système actuel :

- Les prix varient d'un fournisseur à l'autre sans transparence
- Les frais cachés (transport, emballage, taxes) ne sont révélés qu'au moment de la livraison
- Il est impossible de comparer objectivement les offres
- La négociation est systématique — chaque transaction est un rapport de force

### Cas concret

Un acheteur commande 50 cartons d'huile à un fournisseur à Bouaké. Le prix annoncé est 12 000 FCFA/carton. Le jour de la livraison, le fournisseur annonce 14 000 FCFA/carton "à cause du prix du transport". L'acheteur ne peut pas refuser — la marchandise est arrivée, les clients attendent.

### Ce que SIRA change

- **Prix affiché = prix payé** (hors livraison, qui est calculée et affichée avant validation)
- **Comparaison possible** : plusieurs fournisseurs pour un même produit
- **Pas de mauvaise surprise** : le total est connu avant la confirmation de commande

---

## 5.3 Paiements basés sur la confiance interpersonnelle

### Le problème

Dans le commerce B2B traditionnel :

- **Paiement à la commande** : l'acheteur envoie l'argent par Orange Money ou Wave, puis attend la marchandise. Risque : le fournisseur ne livre jamais.
- **Paiement à la livraison** : le fournisseur expédie sans être payé. Risque : l'acheteur refuse de payer ou ne paie qu'une partie.
- **Paiement différé** : "Je vous paie dans 15 jours." Risque : le fournisseur n'a aucun levier si le paiement n'arrive pas.

### Conséquences

| Scénario | Perdant | Montant moyen en jeu |
|---|---|---|
| Acheteur paie, fournisseur ne livre pas | Acheteur | 50 000 - 500 000 FCFA |
| Fournisseur livre, acheteur ne paie pas | Fournisseur | 100 000 - 1 000 000 FCFA |
| Paiement différé non honoré | Fournisseur | 200 000 - 2 000 000 FCFA |

### Ce que SIRA change

L'escrow élimine ce dilemme :

```
1. Acheteur commande
2. Acheteur verse le montant sur le compte séquestre SIRA
3. Fournisseur voit que le paiement est séquestré
4. Fournisseur expédie en confiance
5. Acheteur reçoit et confirme la réception
6. SIRA libère le paiement au fournisseur
```

Personne n'est lésé : l'acheteur est protégé (son argent est séquestré), le fournisseur est protégé (le paiement est garanti).

---

## 5.4 Arnaques et faux bons de commande

### Le problème

Une arnaque courante au B2B en Afrique de l'Ouest :

1. Un faux acheteur contacte un fournisseur
2. Il passe une commande importante (500 000 FCFA)
3. Il envoie un faux bon de commande ou une fausse preuve de virement
4. Le fournisseur expédie la marchandise
5. Le faux acheteur disparaît

**Conséquence** : le fournisseur perd sa marchandise, parfois sa trésorerie, et n'a aucun recours.

### Ce que SIRA change

- **Pas de marchandise expédiée sans preuve de paiement** : l'expédition n'est déclenchée qu'une fois l'argent séquestré
- **Traçabilité complète** : chaque action est enregistrée, horodatée, associée à un utilisateur vérifié
- **Historique consultable** : en cas de litige, tout est documenté

---

## 5.5 Absence de suivi logistique

### Le problème

Quand un fournisseur expédie de Bouaké (Côte d'Ivoire) à un acheteur à Accra (Ghana) :

- Le transporteur est un indépendant contacté par téléphone
- Aucun numéro de suivi n'existe
- L'acheteur ne sait pas où est sa marchandise
- Le délai de livraison est une estimation verbale
- En cas de perte, personne n'est responsable

### Ce que SIRA change

- **Route map** : visualisation du trajet du transporteur
- **Trajet documenté** : chaque transporteur déclare son itinéraire
- **Traçabilité** : le statut de la commande inclut l'étape logistique
- **Responsabilité** : le transporteur est identifié et rattaché à la commande

---

## 5.6 Dépendance aux outils non adaptés (WhatsApp, téléphone)

### Le problème

Les outils actuels ne sont pas conçus pour le commerce B2B :

| Outil | Utilisé pour | Limites |
|---|---|---|
| **WhatsApp** | Passer commande, envoyer des photos | Pas de catalogue structuré, pas de suivi de commande, pas de paiement intégré |
| **Téléphone** | Négocier, confirmer | Pas de trace, pas de preuve, pas de rappel |
| **Orange Money / Wave** | Payer | Pas de protection, pas de lien avec la commande |
| **Carnet papier** | Suivre les commandes | Perte, erreur, pas de synchronisation |

### Conséquence

Le processus commercial est :
- **Fragmenté** : 4 outils différents pour une seule transaction
- **Non tracé** : impossible de prouver ce qui a été convenu
- **Inefficace** : chaque commande nécessite des allers-retours constants

### Ce que SIRA change

SIRA unifie tout le processus en une seule application :
✓ Catalogue + recherche
✓ Commande + paiement
✓ Suivi + escrow
✓ Dashboard + historique

**Un seul outil, de la découverte à la livraison.**

---

## 5.7 Tableau récapitulatif : problème → solution → impact

| Problème | Solution SIRA | Impact |
|---|---|---|
| Difficulté à trouver un fournisseur fiable | Catalogue structuré + profils détaillés | Recherche en 30 secondes au lieu de 3 jours |
| Opacité des prix | Prix affichés, comparables, garantis | Pas de mauvaise surprise, confiance accrue |
| Paiement risqué | Escrow (paiement séquestre) | Acheteur ET fournisseur protégés à 100% |
| Arnaques | Paiement vérifié avant expédition | Élimination des faux bons de commande |
| Pas de suivi logistique | Route map + timeline de commande | Visibilité totale sur la livraison |
| Outils inadaptés | Application unique tout-en-un | Productivité × 4 (fin du multi-outils) |

---

#### Décisions Produit

1. **Les 6 problèmes sont présentés par ordre de gravité perçue par le marché** : la difficulté à trouver un fournisseur fiable est le problème le plus immédiat, suivi par le paiement et les arnaques.
2. **L'escrow est présenté comme LA solution au dilemme de confiance** : ni l'acheteur ni le fournisseur ne prennent de risque. C'est le cœur de la proposition de valeur.
3. **Le tableau récapitulatif (5.7) est la slide "elevator pitch"** : il doit pouvoir être présenté en 30 secondes à un investisseur.

#### Décisions Techniques

1. **L'escrow est simulé dans le MVP mais conçu comme un système en tiers de confiance** : en production, SIRA recevra les fonds sur un compte séquestre dédié (partenariat bancaire) et les libérera via une API programmatique.
2. **La route map (solution au problème 5.5) utilise FlutterMap + OSM** : choix délibéré d'OpenStreetMap plutôt que Google Maps pour éviter les coûts de licence et la dépendance API en phase MVP.

#### Points restant à définir

- Quel est le seuil minimum de commande pour déclencher l'escrow ? (Toutes ? À partir de 50 000 FCFA ?)
- Faut-il un système d'assurance transport intégré (comme solution au problème 5.5) ?
- Quel est le processus de remboursement en cas de perte de marchandise par le transporteur ?

#### Recommandations

1. **Faire valider ces 6 problèmes par des utilisateurs réels** (10 entretiens acheteurs + 10 fournisseurs) avant le développement de la V1.
2. **Préparer une version chiffrée des impacts** (ex : "les fournisseurs perdent en moyenne X FCFA par an à cause des arnaques") pour renforcer le discours commercial.
3. **Documenter des cas réels d'arnaques** (anonymisés) pour illustrer les problèmes dans les présentations — les histoires concrètes sont plus parlantes que les chiffres.

---

# 6. Pourquoi SIRA Existe

## 6.1 Constat fondateur

Le commerce inter-régional en Afrique de l'Ouest est un paradoxe :

- **Volume immense** : des milliards de dollars échangés chaque année
- **Croissance forte** : +5-7% par an, accéléré par la ZLECAf
- **Marge de progression colossale** : moins de 5% des transactions sont digitalisées

Mais ce marché est confronté à un **problème de confiance systémique** qui bloque sa transformation digitale :

```
CONSTAT
├── Les outils existants (WhatsApp/téléphone) ne résolvent pas le problème de confiance
├── Les plateformes étrangères ne sont pas adaptées au contexte africain
└── Le marché est prêt (smartphones, Mobile Money) mais il manque une couche de confiance numérique

THÈSE
└── SIRA = cette couche de confiance manquante
```

---

## 6.2 Notre réponse

SIRA répond à ce constat par une plateforme qui :

1. **Sécurise chaque transaction** via l'escrow (paiement séquestre)
2. **Structure le commerce** en remplaçant WhatsApp par un processus digital complet
3. **Trace chaque étape** pour créer un historique vérifiable
4. **Connecte les acteurs** au-delà des frontières et des réseaux personnels

### Ce qui nous rend uniques

| Caractéristique | SIRA | WhatsApp | Jumia | Alibaba |
|---|---|---|---|---|
| B2B pur | ✓ | ✗ | ✗ | ✓ |
| Escrow intégré | ✓ | ✗ | ✗ | ✓ (partiel) |
| Mobile Money | ✓ | ✗ | ✗ | ✗ |
| FCFA natif | ✓ | ✗ | ✗ | ✗ |
| Route map | ✓ | ✗ | ✓ | ✗ |
| Dashboard fournisseur | ✓ | ✗ | ✓ | ✓ |
| Offline-first | ✓ | ✓ | ✗ | ✗ |

---

## 6.3 Notre avantage concurrentiel

### Avantage n°1 : l'escrow

Aucune plateforme africaine de commerce B2B n'offre un système d'escrow intégré et visible. SIRA le fait et en fait son argument de vente principal.

### Avantage n°2 : la transparence totale

- Prix fermes et affichés (pas de négociation obligatoire)
- Commission transparente (3%, pas de frais cachés)
- Statut visible par les deux parties simultanément

### Avantage n°3 : la focalisation B2B

En ne faisant que du B2B, SIRA peut :
- Adapter son UX aux usages des professionnels (volume, fréquence, récurrence)
- Construire des fonctionnalités spécifiques (dashboard fournisseur, statistiques)
- Éviter la complexité inutile du B2C (milliers de SKUs, logistique grand public)

### Avantage n°4 : l'ancrage local

SIRA est conçue par et pour l'Afrique :
- Mobile Money natif (pas de carte bancaire)
- FCFA comme devise principale
- UX en français, adaptée aux usages locaux
- Route map centrée sur l'Afrique de l'Ouest

---

## 6.4 Le timing — pourquoi maintenant

| Facteur | 2020 | 2024 | 2026 | Impact sur SIRA |
|---|---|---|---|---|
| Pénétration smartphone (Afrique) | 30% | 42% | 55%+ | Base utilisateur critique atteinte |
| Mobile Money users (Afrique) | 350M | 650M | 850M+ | Infrastructure de paiement disponible |
| ZLECAf | Signée | Déploiement | Accélération | Marché unique africain en construction |
| Startups africaines funding | $4.3B | $2.2B | ~$3B | Écosystème mûr pour les scale-ups |
| Digitalisation post-COVID | Début | Adoption | Standard | Le "comme avant" n'existe plus |

> *"Le marché est mûr. Les outils existent. Les utilisateurs sont prêts. Il ne manquait qu'une plateforme de confiance structurée, africaine, B2B. C'est SIRA."*

---

#### Décisions Produit

1. **SIRA se positionne comme "couche de confiance"**, pas comme une marketplace — c'est un positionnement plus fort car il résout le vrai problème (la confiance) plutôt que d'ajouter une énième place de marché.
2. **Le tableau comparatif (WhatsApp, Jumia, Alibaba) est volontairement favorable à SIRA** : c'est le document fondateur, pas une étude de marché neutre — il doit convaincre.
3. **Le timing est présenté comme une opportunité unique** : la convergence de la ZLECAf, du Mobile Money et de la digitalisation post-COVID crée une fenêtre de tir.

#### Décisions Techniques

1. **L'architecture offline-first (avantage dans le tableau vs Jumia/Alibaba) est un choix délibéré** : dans un marché où la couverture 4G n'est pas parfaite (Afrique de l'Ouest), une app qui fonctionne sans réseau est un avantage concurrentiel réel.
2. **Le Mobile Money est priorisé sur la carte bancaire** : aligné avec la réalité du marché africain où 70%+ des transactions digitales passent par le Mobile Money.

#### Points restant à définir

- Faut-il une version "SIRA Lite" (PWA) pour les téléphones d'entrée de gamme avec peu de stockage ?
- Quel indicateur mesurer pour valider objectivement que le timing est bon ? (ex : nombre de téléchargements en Phase 1)
- Faut-il un partenariat avec un opérateur Mobile Money exclusif ou multi-opérateurs dès le départ ?

#### Recommandations

1. **Documenter les cas d'usage concrets** recueillis lors des entretiens utilisateurs pour renforcer chaque argument du chapitre 6.
2. **Réaliser une analyse PESTEL** (Politique, Économique, Social, Technologique, Écologique, Légal) complète pour préparer les discussions avec les investisseurs.
3. **Commander une étude de marché rapide** (ou utiliser des données publiques BCEAO / Banque Mondiale) pour chiffrer précisément le TAM/SAM/SOM.

---

# 7. Les Objectifs du Produit

## 7.1 Objectifs immédiats — MVP (atteint)

| Objectif | Statut | Indicateur de succès |
|---|---|---|
| Démonstration du concept | ✅ Atteint | Application fonctionnelle avec 13 routes |
| Preuve de l'escrow | ✅ Atteint | 6 commandes mockées avec 3 statuts escrow |
| Démonstration transfrontalier | ✅ Atteint | 67% des commandes cross-border (4/6) |
| Recherche vocale simulée | ✅ Atteint | Waveform 2s + auto-remplissage |
| Recherche par image simulée | ✅ Atteint | Image picker + 4 résultats mockés |
| Dashboard fournisseur | ✅ Atteint | 3 onglets : produits / commandes / revenus |
| Dashboard administrateur | ✅ Atteint | Statistiques, fournisseurs, abonnements |
| Route map | ✅ Atteint | FlutterMap + polylignes + pays transfrontalier |
| Design system | ✅ Atteint | Material 3 + Poppins + palette SIRA |
| Offline | ✅ Atteint | 100% JSON, 0 appel réseau |
| Qualité | ✅ Atteint | `flutter analyze` = 0 erreur, 0 warning |

---

## 7.2 Objectifs court terme — 6 mois

| # | Objectif | Priorité | Dépendances |
|---|---|---|---|
| 7.2.1 | Authentification OTP réelle (Twilio / SMS local) | Haute | Partenariat SMS, budget opérateur |
| 7.2.2 | Base PostgreSQL + migrations Django | Haute | Infrastructure, migration données |
| 7.2.3 | 20 utilisateurs pilotes (10 acheteurs + 10 fournisseurs) | Haute | Recrutement, formation, support |
| 7.2.4 | Application sur stores (Android APK, iOS TestFlight) | Moyenne | Build infra, compte développeur Apple |
| 7.2.5 | Mode online/offline (cache local + API distante) | Haute | Architecture offline-first |
| 7.2.6 | KYC de base (inscription avec pièce d'identité) | Moyenne | Conformité réglementaire |
| 7.2.7 | Dashboard admin temps réel | Moyenne | PostgreSQL + données réelles |

### Indicateurs de succès (6 mois)

- 20 utilisateurs actifs par semaine
- 50 commandes traitées
- 0 incident de sécurité
- Temps de réponse API < 500ms

---

## 7.3 Objectifs moyen terme — 18 mois

| # | Objectif | Priorité | Dépendances |
|---|---|---|---|
| 7.3.1 | Paiement Mobile Money réel (Orange Money, MTN MoMo, Wave) | Critique | Partenariat opérateurs, licence |
| 7.3.2 | Escrow réel via API bancaire | Critique | Licence de paiement, partenaire bancaire |
| 7.3.3 | Géolocalisation temps réel (tracking transport) | Haute | Intégration Google Maps / OSM |
| 7.3.4 | Système de messagerie intégré et tracé | Haute | 7.3.3, infrastructure WebSocket |
| 7.3.5 | Notifications push (Firebase Cloud Messaging) | Moyenne | Firebase |
| 7.3.6 | 500 utilisateurs actifs | Haute | Marketing, croissance |
| 7.3.7 | Extension à 3 nouveaux pays (Mali, Burkina, Guinée) | Moyenne | Logistique, conformité |

### Indicateurs de succès (18 mois)

- 500 MAU (Monthly Active Users)
- 200 commandes / mois
- GMV mensuel > 5 000 000 FCFA
- Taux de litige < 2%
- NPS > 40

---

## 7.4 Objectifs long terme — 5 ans

| # | Objectif | Horizon |
|---|---|---|
| 7.4.1 | Licence de paiement électronique (BCEAO) | Année 3 |
| 7.4.2 | Crédit fournisseur basé sur historique SIRA | Année 3 |
| 7.4.3 | Intelligence Artificielle (recherche, recommandations, scoring) | Année 3-4 |
| 7.4.4 | Assurance transport intégrée | Année 3-4 |
| 7.4.5 | Application Transporteur dédiée | Année 2-3 |
| 7.4.6 | Marché multi-devises (FCFA, Naira, Cedi) | Année 4 |
| 7.4.7 | 15+ pays africains | Année 4 |
| 7.4.8 | 10 000+ fournisseurs actifs | Année 5 |
| 7.4.9 | Rentabilité (break-even) | Année 4 |

---

## 7.5 Matrice objectifs / indicateurs de succès

| Objectif | Indicateur | Cible 6 mois | Cible 18 mois | Cible 5 ans |
|---|---|---|---|---|
| **Adoption** | MAU | 20 | 500 | 50 000 |
| **Volume** | Commandes/mois | 8 | 200 | 10 000 |
| **Volume financier** | GMV mensuel | 500 000 FCFA | 5M FCFA | 500M FCFA |
| **Revenu** | Commission nette | 15 000 FCFA | 150 000 FCFA | 15M FCFA |
| **Qualité** | Taux de litige | < 5% | < 2% | < 1% |
| **Satisfaction** | NPS | — | > 40 | > 60 |
| **Technique** | Crash-free rate | > 99% | > 99.5% | > 99.9% |
| **Sécurité** | Incidents | 0 | 0 | 0 |

---

#### Décisions Produit

1. **Le MVP est listé comme "atteint"** — ce n'est pas de l'auto-satisfaction, c'est un marqueur clair pour l'équipe : la base est validée, on peut passer à la suite.
2. **Les objectifs sont volontairement conservateurs** (20 utilisateurs à 6 mois) pour éviter la pression d'une hypercroissance irréaliste. Mieux vaut dépasser des objectifs modestes que rater des objectifs ambitieux.
3. **La matrice objectifs / KPI (7.5) est le tableau de bord du projet** — chaque décision produit doit pouvoir être justifiée par rapport à au moins un indicateur de cette matrice.

#### Décisions Techniques

1. **La priorité court terme est l'authentification OTP et le passage en PostgreSQL** (indépendants de tout partenariat externe) — on commence par ce qu'on peut contrôler.
2. **Le paiement Mobile Money et l'escrow réel sont repoussés après la phase pilote** (dépendants de partenariats externes). Le MVP sert à valider le besoin avant d'investir dans l'infrastructure.
3. **L'architecture offline-first** (objectif 7.2.5) est conçue dès le MVP : le mode offline 100% JSON est le socle sur lequel la synchronisation API sera greffée.

#### Points restant à définir

- Quel est le plan de recrutement des 20 utilisateurs pilotes ? (Bouche-à-oreille ? Partenariat association commerçants ?)
- Budget nécessaire pour la Phase 1 (hébergement, SMS OTP, infrastructure) ?
- Quel CRM ou outil de suivi utilisateur utilisé pour les indicateurs (Mixpanel, PostHog, Amplitude) ?

#### Recommandations

1. **Commencer à recruter les utilisateurs pilotes dès maintenant** même si la V1 n'est pas prête — le KYC prend du temps.
2. **Mettre en place les outils de tracking dès le premier commit** de la Phase 1 (PostHog auto-hébergé ou Firebase Analytics). On ne peut pas améliorer ce qu'on ne mesure pas.
3. **Préparer un pitch investisseur (3 slides) basé sur la matrice 7.5** : objectifs → indicateurs → cibles → traction. C'est exactement ce que cherchent les VCs.

---

---

## PARTIE II — UTILISATEURS & PRODUIT

---

# 8. Les Utilisateurs

## 8.1 Les 4 rôles du système

SIRA définit **4 rôles** qui couvrent l'ensemble des interactions sur la plateforme :

```
                    ┌─────────────────────────────────────────────────┐
                    │                 SIRA PLATEFORME                  │
                    ├─────────┬──────────┬───────────┬────────────────┤
                    │         │          │           │                │
               ┌────▼───┐ ┌──▼─────┐ ┌──▼──────┐ ┌──▼──────────┐   │
               │        │ │        │ │         │ │             │   │
               │ ACHETEUR│ │FOURNISSE│ │TRANSPORT│ │ADMINISTRATEUR │   │
               │        │ │        │ │  EUR    │ │             │   │
               └────────┘ └────────┘ └─────────┘ └──────────────┘   │
                                                                    │
   Rôle MVP     ✓ (V1)     ✓ (V1)     ✗ (V2)        ✓ (V1)        │
   Implémenté   Connexion   Dashboard   Route map    Dashboard     │
   dans MVP     Catalogue   + 3 onglets  (visible)   + statuts     │
                                                                    └
```

### Principe de conception

- Un utilisateur peut avoir **plusieurs rôles** (ex : être acheteur ET fournisseur)
- À tout moment, l'utilisateur a **un rôle actif** qui détermine ce qu'il voit et peut faire
- Le changement de rôle est instantané et ne nécessite pas de reconnexion

---

## 8.2 Acheteur — profil, besoins, douleurs

### Profil type

| Caractéristique | Valeur |
|---|---|
| **Activité** | Gérant de restaurant, commerçant de gros, distributeur, artisan |
| **Taille entreprise** | Micro-entreprise (1-10 employés) |
| **Volume d'achat** | 100 000 — 2 000 000 FCFA / mois |
| **Fréquence** | Hebdomadaire à mensuelle |
| **Technologie** | Smartphone Android, Mobile Money, WhatsApp |
| **Langue** | Français (courant ou basique) |

### Besoins

1. Trouver rapidement des fournisseurs fiables pour des produits spécifiques
2. Comparer les prix entre fournisseurs
3. Passer commande sans se déplacer
4. Suivre la livraison en temps réel
5. Être protégé en cas de problème (non-livraison, produit non conforme)
6. Avoir un historique de ses commandes

### Douleurs (pain points)

| Douleur | Fréquence | Intensité |
|---|---|---|
| Perte de temps à chercher un fournisseur | Quotidienne | Haute |
| Crainte de ne pas être livré | À chaque commande | Très haute |
| Difficulté à prouver une commande | En cas de litige | Très haute |
| Pas de visibilité sur la livraison | Pendant l'attente | Haute |
| Prix qui changent au dernier moment | Régulière | Haute |

---

## 8.3 Fournisseur — profil, besoins, douleurs

### Profil type

| Caractéristique | Valeur |
|---|---|
| **Activité** | Producteur agricole, distributeur, importateur, fabricant |
| **Taille entreprise** | Petite à moyenne (5-50 employés) |
| **Volume de vente** | 500 000 — 10 000 000 FCFA / mois |
| **Fréquence** | Plusieurs commandes par semaine |
| **Technologie** | Smartphone, WhatsApp, parfois ordinateur |
| **Langue** | Français, langue locale |

### Besoins

1. Présenter ses produits à des acheteurs qualifiés
2. Être payé à coup sûr après expédition
3. Gérer son catalogue (ajout, modification, suppression)
4. Suivre ses commandes et expéditions
5. Connaître ses revenus et sa commission
6. Éviter les faux bons de commande et les arnaques

### Douleurs

| Douleur | Fréquence | Intensité |
|---|---|---|
| Arnaques / faux bons de commande | Mensuelle | Très haute |
| Paiements non honorés | Régulière | Très haute |
| Difficulté à trouver de nouveaux clients | Quotidienne | Haute |
| Gestion manuelle du catalogue | Hebdomadaire | Moyenne |
| Aucune visibilité sur les performances | Permanente | Haute |

---

## 8.4 Transporteur — profil (vision future — non implémenté dans le MVP)

### Profil attendu

| Caractéristique | Valeur |
|---|---|
| **Activité** | Camionneur indépendant, petite flotte, agence de transport |
| **Zone** | Corridors régionaux (Abidjan ↔ Accra, Abidjan ↔ Bamako, etc.) |
| **Volume** | 1-5 missions / semaine |
| **Technologie** | Smartphone Android, WhatsApp |

### Ce qui est visible dans le MVP

Le transporteur est représenté via :
- L'entité `Carrier` dans les données JSON (3 transporteurs mockés)
- La route map (FlutterMap + polylignes de trajet)
- L'association transporteur ⇢ commande dans les commandes

### Ce qui manque pour une implémentation complète

- Application dédiée (ou onglet transporteur dans l'app existante)
- Système de mise en relation avec les expéditeurs
- Scan de documents de transport
- Géolocalisation temps réel
- Paiement automatique après livraison

---

## 8.5 Administrateur — rôle transverse

### Profil

| Caractéristique | Valeur |
|---|---|
| **Rôle** | Équipe SIRA (opérations, support, produit) |
| **Accès** | Dashboard admin, gestion des utilisateurs, statistiques |
| **Fréquence d'utilisation** | Quotidienne |
| **Outil** | Application Flutter (onglet Admin) + futur backoffice web |

### Responsabilités (dans le MVP)

| Responsabilité | Fonctionnalité |
|---|---|
| Supervision de l'activité | Dashboard (commandes, revenus, fournisseurs) |
| Gestion des fournisseurs | Liste + détail fournisseur |
| Gestion des abonnements | Liste des abonnements + formules |
| Analyse des tendances | Graphique d'évolution mensuelle |

### Responsabilités futures

- Gestion des utilisateurs (validation KYC, suspension)
- Support et médiation des litiges
- Configuration des commissions et frais
- Gestion des campagnes marketing
- Modération des contenus (catalogue)

---

## 8.6 Tableau de correspondance rôles ↔ fonctionnalités

| Fonctionnalité | Acheteur | Fournisseur | Transporteur | Admin |
|---|---|---|---|---|
| **Catalogue** | Lecture | CRUD (ses produits) | Lecture | Lecture |
| **Recherche** | ✓ | ✓ | — | ✓ |
| **Panier** | ✓ | — | — | — |
| **Commande** | Passer | Voir + accepter | Voir | Tout voir |
| **Escrow** | Payer + confirmer | Voir + expédier | — | Superviser |
| **Suivi livraison** | Voir | Voir | Voir | Voir |
| **Dashboard** | — | Produits/cmds/revenus | (V2) | Stats + gestion |
| **Route map** | ✓ | ✓ | ✓ | ✓ |
| **Abonnements** | — | — | (V2) | Gérer |
| **Gestion fournisseurs** | — | — | — | ✓ |
| **Historique** | Ses commandes | Ses ventes | (V2) | Tout |
| **Profil** | Modifier | Modifier | (V2) | Gérer |

---

#### Décisions Produit

1. **Le rôle Transporteur n'est pas implémenté dans le MVP** mais il est **visible** (via la route map et les carriers) pour montrer la direction et valider le besoin.
2. **Le double rôle acheteur/fournisseur** est une fonctionnalité clé : dans la réalité africaine, beaucoup de commerçants sont à la fois acheteurs et vendeurs.
3. **L'administrateur a une vue complète** mais les actions de modification sont limitées dans le MVP (lecture seule pour la plupart des écrans).

#### Décisions Techniques

1. **Les rôles sont gérés via une liste `_roles` dans `AuthProvider`** plutôt qu'un champ unique `role`. Permet à un utilisateur d'avoir plusieurs rôles simultanément.
2. **Le rôle actif (`_roleActif`)** est stocké dans le provider et peut être changé sans reconnexion — pas de navigation vers un écran de paramètres, un simple tap dans le header.
3. **Les fonctionnalités du transporteur (route map, carriers) sont accessibles à tous les rôles** dans le MVP — pas de verrouillage, car ce sont des données de démonstration.

#### Points restant à définir

- Faut-il un rôle "Super Admin" distinct de "Admin" (pour les opérations sensibles) ?
- Comment gérer les rôles en production (vérification documentaire pour devenir fournisseur) ?
- Le profil transporteur nécessite-t-il des vérifications spécifiques (permis, assurance, véhicule) ?

#### Recommandations

1. **Simplifier la création de compte pour les acheteurs** (email ou téléphone + OTP suffit) mais **renforcer le KYC pour les fournisseurs** (pièce d'identité, adresse, photo du stock).
2. **Permettre le passage acheteur → fournisseur sans quitter l'application** (un bouton "Je veux aussi vendre" dans les paramètres) — c'est un levier de croissance organique.
3. **Préparer un "mode transporteur" dès la V2** — pas une app séparée, mais un onglet dédié dans l'app existante.

---

# 9. Personas Détaillés

## 9.1 Acheteur — Amina (Gérante de restaurant, Abidjan)

### Carte d'identité

| Champ | Valeur |
|---|---|
| **Nom** | Amina Koné |
| **Âge** | 34 ans |
| **Ville** | Abidjan, Cocody |
| **Activité** | Gérante du restaurant "Chez Amina" (6 employés) |
| **Revenu mensuel** | 1 500 000 FCFA (chiffre d'affaires) |
| **Budget courses** | 400 000 — 600 000 FCFA / mois |
| **Smartphone** | Samsung Galaxy A14 (Android) |
| **Apps quotidiennes** | WhatsApp, Wave, Orange Money, Facebook |

### Sa journée type

```
6h00 — Réveil, check WhatsApp (commandes fournisseurs)
7h00 — Marché de gros (Adjamé) pour acheter les produits frais
9h00 — Retour au restaurant, check des stocks
10h00 — Appels fournisseurs pour commander (riz, huile, poulet)
13h00 — Service du midi
15h00 — Comptabilité : qui a payé, qui doit ?
17h00 — Nouveaux appels fournisseurs (ceux qui n'ont pas répondu le matin)
19h00 — Service du soir
22h00 — Fermeture, comptabilité de la journée
```

### Ses problèmes

- **"Perte de temps"** : elle passe 2-3 heures par jour à contacter des fournisseurs
- **"Frustration"** : les prix changent sans prévenir, les quantités ne sont jamais respectées
- **"Stress"** : elle a déjà perdu 150 000 FCFA sur une commande non livrée
- **"Inefficacité"** : elle gère ses commandes sur WhatsApp et son carnet — pas de vision globale

### Ce que SIRA lui apporte

1. Elle cherche "riz parfumé 25 kg" dans l'application → **5 fournisseurs s'affichent avec leurs prix**
2. Elle compare, choisit, commande en **3 minutes** au lieu de 2 heures
3. Elle paie via l'escrow → **plus de peur de perdre son argent**
4. Elle suit la livraison sur la carte → **plus d'appels pour demander "où est ma commande ?"**
5. Elle reçoit une notification quand la commande est livrée → **gain de temps**

---

## 9.2 Acheteur — Mamadou (Commerçant de gros, Bamako)

### Carte d'identité

| Champ | Valeur |
|---|---|
| **Nom** | Mamadou Traoré |
| **Âge** | 42 ans |
| **Ville** | Bamako, Mali |
| **Activité** | Commerçant de gros (produits secs : riz, sucre, farine, huile) |
| **Taille** | 12 employés, entrepôt de 200m² |
| **Revenu mensuel** | 5 000 000 — 8 000 000 FCFA (CA) |
| **Budget achats** | 2 000 000 — 4 000 000 FCFA / mois |
| **Fréquence** | 2-3 commandes / semaine |
| **Technologie** | Téléphone basique + tablette partagée |

### Ses problèmes spécifiques

- **Commerce transfrontalier** : il importe du riz du Ghana et du sucre de Côte d'Ivoire
- **Problème de trésorerie** : il doit souvent payer avant de recevoir
- **Logistique complexe** : organiser le transport Bamako ↔ Accra est un casse-tête
- **Stock important** : gérer les dates de péremption, les ruptures, le surstock

### Ce que SIRA lui apporte

- **Commande transfrontalière simplifiée** : il trouve un fournisseur ghanéen, commande, l'escrow sécurise le paiement
- **Route map** : il voit où est son camion entre Accra et Bamako
- **Historique** : il peut prouver ses transactions pour obtenir un crédit bancaire

---

## 9.3 Fournisseur — Koné (Producteur agricole, Bouaké)

### Carte d'identité

| Champ | Valeur |
|---|---|
| **Nom** | Koné Dramane |
| **Âge** | 38 ans |
| **Ville** | Bouaké, Côte d'Ivoire |
| **Activité** | Producteur de riz et d'igname (20 hectares) |
| **Taille** | 8 saisonniers |
| **Volume** | 5 tonnes de riz / mois (saison) |
| **Prix vente** | 15 000 FCFA / sac de 25 kg |
| **Technologie** | Smartphone Tecno entrée de gamme |

### Ses problèmes

- **"Les acheteurs ne paient pas"** : il a perdu 500 000 FCFA l'année dernière sur des commandes impayées
- **"Faux bons de commande"** : des gens passent commande, il prépare, ils ne viennent jamais
- **"Pas de visibilité"** : il ne sait pas si ses prix sont compétitifs
- **"Relation difficile"** : il doit sans cesse relancer les acheteurs par téléphone

### Ce que SIRA lui apporte

1. Il s'inscrit comme fournisseur → **son catalogue est visible par des centaines d'acheteurs**
2. Une commande arrive → **il voit que le paiement est déjà séquestré** → il peut expédier sans crainte
3. Il expédie → **le paiement est automatiquement libéré** quand l'acheteur confirme
4. Son dashboard → **il voit ses revenus, ses commandes, ses statistiques**
5. Commission 3% → **il paie 450 FCFA sur une commande de 15 000 FCFA** — acceptable pour un paiement garanti

---

## 9.4 Fournisseur — Aïcha (Distributrice textile, Lomé)

### Carte d'identité

| Champ | Valeur |
|---|---|
| **Nom** | Aïcha Mensah |
| **Âge** | 45 ans |
| **Ville** | Lomé, Togo |
| **Activité** | Importatrice et distributrice de textiles (tissus wax, pagnes) |
| **Taille** | 3 employés, boutique + entrepôt |
| **Volume** | 500 pièces / mois |
| **Clients** | Revendeurs au Togo, Bénin, Burkina Faso, Ghana |
| **Technologie** | iPhone SE, WhatsApp Business |

### Ses problèmes

- **Commerce multi-pays** : ses clients sont dans 4 pays différents, tous avec des systèmes de paiement différents
- **Fluctuation des devises** : ses fournisseurs sont en Chine (USD), ses clients en FCFA et Cedi
- **Concurrence** : les prix wax varient énormément, elle doit rester compétitive
- **Fidélisation** : elle n'a aucun outil pour suivre ses clients récurrents

### Ce que SIRA lui apporte

- **Catalogue digital** : ses 500 références de tissus sont en ligne, avec photos et prix
- **Commandes structurées** : plus d'échanges WhatsApp interminables ("je veux 5 mètres du bleu, 3 du vert...")
- **Paiement sécurisé** : elle expédie en confiance vers le Bénin ou le Ghana
- **Dashboard** : elle voit quels produits se vendent le mieux, qui sont ses meilleurs clients

---

## 9.5 Transporteur — Issa (Camionneur, Ouagadougou)

### Carte d'identité (persona V2 — non implémenté)

| Champ | Valeur |
|---|---|
| **Nom** | Issa Ouédraogo |
| **Âge** | 32 ans |
| **Ville** | Ouagadougou, Burkina Faso |
| **Activité** | Camionneur indépendant (1 camion 10 tonnes) |
| **Zone** | Burkina, Côte d'Ivoire, Ghana, Togo |
| **Revenu** | 300 000 — 500 000 FCFA / mois (brut) |
| **Technologie** | Smartphone Tecno, WhatsApp |

### Ce dont il aura besoin sur SIRA (V2)

- Recevoir des missions de transport correspondant à ses trajets
- Voir le prix de la mission avant d'accepter
- Scanner les documents de transport
- Partager sa position en temps réel
- Être payé automatiquement après livraison

---

## 9.6 Administrateur — SIRA Ops (Équipe plateforme)

### Carte d'identité

| Champ | Valeur |
|---|---|
| **Rôle** | Équipe SIRA (1-2 personnes dans les premiers mois) |
| **Missions** | Supervision, validation, support, modération |
| **Fréquence** | Quotidienne |
| **Outils** | Dashboard app + backoffice web (V2) |

### Ses tâches quotidiennes

1. Vérifier l'activité du jour (commandes, revenus, nouveaux fournisseurs)
2. Valider les nouveaux comptes fournisseurs (KYC basique)
3. Traiter les éventuels litiges (escrow bloqué, réclamation)
4. Analyser les tendances (produits populaires, zones actives)
5. Préparer les rapports d'activité

---

## 9.7 Cartes d'empathie pour chaque persona

### Carte d'empathie — Amina (Acheteur Abidjan)

```
┌──────────────────────────────────────────────────────────────────────┐
│                      CARTE D'EMPATHIE — AMINA                        │
├──────────────────────────────────────────────────────────────────────┤
│  DIT                              FAIT                               │
│  "Je perds trop de temps"         2h/jour à contacter fournisseurs   │
│  "Les prix changent sans prévenir" Appels et relances constants      │
│  "J'ai peur de me faire arnaquer"  Carnet papier pour les commandes  │
├──────────────────────────────────────────────────────────────────────┤
│  VOIT                             RESSENT                             │
│  Ses concurrents mieux organisés  Stress (perte d'argent)             │
│  WhatsApp saturé de messages      Frustration (perte de temps)        │
│  Des fournisseurs peu fiables     Espoir (veut une solution simple)   │
├──────────────────────────────────────────────────────────────────────┤
│  BESOINS DUROI (PAIN POINTS)                                         │
│  → Trouver des fournisseurs fiables rapidement                       │
│  → Commander sans se déplacer                                        │
│  → Être protégée en cas de problème                                  │
│  → Avoir une visibilité sur la livraison                             │
└──────────────────────────────────────────────────────────────────────┘
```

*(Les cartes d'empathie complètes pour les 6 personas seront développées dans le dossier de design produit)*

---

#### Décisions Produit

1. **4 personas suffisent pour le MVP** (Amina, Mamadou, Koné, Aïcha) — le transporteur (Issa) et l'admin (SIRA Ops) sont des personas secondaires.
2. **Les personas sont volontairement stéréotypés** mais réalistes : ils représentent des cas d'usage réels identifiés lors de l'étude de terrain.
3. **Amina est le persona principal** (acheteur urbain, restaurant) car c'est le cas d'usage le plus immédiat pour la démonstration.

#### Décisions Techniques

1. **Les données JSON du MVP sont alignées sur les personas** : le fournisseur "Fermes de l'Indénié" (id:1) correspond à Koné (riz, Bouaké), "TexAfrique" (id:7) correspond à Aïcha (textile, Ghana), etc.
2. **Les adresses et villes dans les JSON** permettent de simuler des commandes correspondant aux trajets des personas (ex : Mamadou à Bamako commande du riz depuis la Côte d'Ivoire).

#### Points restant à définir

- Faut-il un persona "Acheteur rural" (téléphone basique, pas de smartphone) ?
- Validation des personas par des entretiens utilisateurs réels ?
- Ajout de personas secondaires (grossiste, importateur, coopérative) ?

#### Recommandations

1. **Imprimer les fiches personas et les afficher dans l'espace de travail** — chaque décision produit doit pouvoir être validée par "Est-ce que ça aide Amina ?" ou "Est-ce que ça aide Koné ?".
2. **Réaliser des entretiens vidéo avec 5 utilisateurs réels** correspondant à chaque persona — les verbatims ("Je perds trop de temps", "J'ai peur") sont les meilleurs supports de vente.
3. **Créer un "jour dans la vie"** pour chaque persona (comme celui d'Amina §9.1) pour que toute l'équipe comprenne le contexte utilisateur.

---

# 10. Parcours Utilisateurs

## 10.1 Parcours Acheteur — Découverte → Commande → Réception

### Vue d'ensemble

```
ÉTAPE 1         ÉTAPE 2          ÉTAPE 3          ÉTAPE 4          ÉTAPE 5
DÉCOUVERTE      SÉLECTION        COMMANDE         PAIEMENT          RÉCEPTION
                                                         (ESCROW)
───────┬─────────────────────────────────────────────────────────────────
       │                    │                    │                    │
   ┌───▼───┐          ┌────▼────┐          ┌───▼───┐          ┌───▼───┐
   │Splash │          │ Fiche   │          │Panier │          │ Suivi │
   │+ Login│          │ Produit │          │+      │          │+      │
   │       │          │         │          │Confir-│          │Confir-│
   │ 5 sec │          │ 20 sec  │          │mation │          │ mation│
   └───────┘          └─────────┘          │       │          └───────┘
       │                    │              │ 40 sec│              │
       │                    │              └───────┘              │
   ┌───▼───┐          ┌────▼────┐               │            ┌───▼───┐
   │ Accueil│          │ Ajout  │               │            │Escrow │
   │+      │          │ Panier │               │            │libéré │
   │Catalogue│         └─────────┘               │            └───────┘
   │       │                                       │             │
   │ 15 sec│                                       │             │
   └───────┘                                       │             │
       │                                           │             │
   ┌───▼───┐                               ┌───────▼──────┐      │
   │Recherche│                              │  Escrow :    │      │
   │+ Filtres│                              │  paiement    │      │
   │        │                              │  séquestré   │      │
   │ 20 sec │                              │              │      │
   └────────┘                              │  20 sec      │      │
                                            └──────────────┘      │
                                                                   │
                                              TEMPS TOTAL : ~ 2 MINUTES
```

### Détail des étapes

| Étape | Écran | Actions utilisateur | Temps estimé |
|---|---|---|---|
| **1. Découverte** | Splash → Accueil → Catalogue | Lance l'app, parcourt les catégories, recherche un produit | 30 sec |
| **2. Sélection** | Fiche produit | Lit les détails, voit les badges, choisit la quantité | 20 sec |
| **3. Commande** | Panier → Confirmation | Vérifie le résumé (produits, livraison, total), confirme | 40 sec |
| **4. Paiement** | Confirmation (escrow) | Voit la confirmation animée, "paiement séquestré" affiché | 20 sec |
| **5. Réception** | Suivi livraison → Confirmation | Suit la timeline, confirme la réception, escrow libéré | 10 sec |
| **Total** | | **Parcours complet** | **~ 2 minutes** |

---

## 10.2 Parcours Fournisseur — Inscription → Catalogue → Vente → Expédition

### Vue d'ensemble

```
ÉTAPE 1         ÉTAPE 2          ÉTAPE 3          ÉTAPE 4
INSCRIPTION     CATALOGUE        COMMANDE         EXPÉDITION
                                                              

──┬─────────────────────────────────────────────────────────────
  │                  │                  │                  │
┌─▼──────────┐ ┌────▼────┐       ┌─────▼──────┐      ┌───▼───────┐
│ Connection │ │Basculer│       │ Dashboard │      │ Confirmer │
│(rôle       │ │vers     │       │ Commandes │      │ expédition│
│fournisseur)│ │fournisseur│     │ : nouvelle│      │ (escrow   │
│           │ │         │       │ commande  │      │ déclenché)│
│ 10 sec    │ │ 2 sec   │       │           │      │           │
└───────────┘ └─────────┘       │ 15 sec    │      │ 10 sec    │
                                └───────────┘      └───────────┘
                                     │                  │
                                   ┌──▼───────┐     ┌───▼────────┐
                                   │ Voir     │     │ Revenus    │
                                   │ détails  │     │ mis à jour │
                                   │ commande │     │ (dashboard)│
                                   └──────────┘     └────────────┘
```

### Détail des étapes

| Étape | Écran | Actions utilisateur | Temps |
|---|---|---|---|
| **1. Inscription** | Connexion → rôle fournisseur | Se connecte, bascule sur le rôle fournisseur | 10 sec |
| **2. Catalogue** | Onglet Produits | Consulte/gère ses produits, peut en ajouter | 30 sec |
| **3. Commande** | Onglet Commandes → Détail | Voit les nouvelles commandes, lit les détails | 20 sec |
| **4. Expédition** | Confirmation expédition | Confirme l'expédition, escrow passe à "expédié" | 10 sec |
| **Total** | | **Gestion quotidienne** | **~ 1 minute** |

---

## 10.3 Parcours Transporteur — Mission → Prise en charge → Livraison

*(Parcours V2 — non implémenté dans le MVP, présenté à titre de vision)*

| Étape | Actions | Statut |
|---|---|---|
| **1. Réception mission** | Notification d'une nouvelle mission de transport | V2 |
| **2. Acceptation** | Consultation détails (trajet, poids, prix) → Accepte/Refuse | V2 |
| **3. Prise en charge** | Arrivée au point de départ, scan documents | V2 |
| **4. En route** | Géolocalisation partagée, mise à jour statut | V2 |
| **5. Livraison** | Arrivée, confirmation du destinataire | V2 |
| **6. Paiement** | Paiement automatique libéré | V2 |

---

## 10.4 Parcours Administrateur — Supervision quotidienne

```
CONNEXION ──► DASHBOARD ADMIN
                  │
          ┌───────┼───────────┬──────────────┐
          ▼       ▼           ▼              ▼
     Cartes    Graphique    Fournisseurs   Abonnements
     stats     évolution    (liste)        (liste)
     (aperçu)  (tendance)   (détail)       (gestion)

TEMPS : ~ 5 minutes / jour
```

### Actions quotidiennes

1. **Vue d'ensemble** (30 sec) : vérifier les 3 cartes stats (commandes, revenus, fournisseurs)
2. **Tendance** (30 sec) : vérifier l'évolution par rapport à la période précédente
3. **Fournisseurs** (2 min) : valider les nouveaux inscrits, vérifier les fournisseurs actifs
4. **Abonnements** (1 min) : vérifier les renouvellements, les impayés
5. **Commandes** (1 min) : s'assurer qu'aucune commande n'est bloquée

---

## 10.5 Diagrammes ASCII des parcours

### Parcours complet Acheteur + Fournisseur (coopération)

```
ACHETEUR                           FOURNISSEUR
───────                            ──────────
    │                                    │
    │   1. Parcourt le catalogue          │
    │   2. Ajoute au panier               │
    │   3. Passe commande                 │
    │   4. Paiement séquestré (escrow)    │
    │◄──────────────────────────────────►│
    │                                    │
    │                             5. Voit la commande
    │                             6. Prépare la marchandise
    │                             7. Expédie
    │   8. Voit "expédié" sur le suivi    │
    │◄──────────────────────────────────►│
    │                                    │
    │   9. Reçoit la marchandise          │
    │  10. Confirme la réception          │
    │◄──────────────────────────────────►│
    │                             11. Escrow libéré
    │                             12. Paiement reçu
    │                                    │
```

---

## 10.6 Temps estimé par étape

| Parcours | Temps total | Dont attente (livraison) | Dont actif |
|---|---|---|---|
| Acheteur — Nouvelle commande | ~ 2 min | — | 2 min |
| Acheteur — Suivi commande | ~ 10 sec | — | 10 sec |
| Fournisseur — Gestion quotidienne | ~ 5 min | — | 5 min |
| Admin — Supervision quotidienne | ~ 5 min | — | 5 min |

### Comparaison avec le parcours traditionnel

| Action | Traditionnel | Avec SIRA | Gain |
|---|---|---|---|
| Trouver un fournisseur | 2-3 jours | 30 secondes | × 5 000 |
| Passer commande | 30 min (appels, WhatsApp) | 2 minutes | × 15 |
| Suivre livraison | 10 appels/jour | 1 tap | × 100 |
| Être payé (fournisseur) | 15-30 jours après facture | 24-72h après expédition | × 10 |

---

## 10.7 Points de friction identifiés et solutions

| Point de friction | Solution implémentée |
|---|---|
| "Je ne sais pas quel fournisseur est fiable" | Badges produit (Populaire, Stock limité) + notes |
| "Les prix ne sont pas clairs" | Prix affichés + total calculé avant validation |
| "J'ai peur de payer avant de recevoir" | Escrow : argent séquestré, libéré à la confirmation |
| "Je ne peux pas suivre ma commande" | Timeline livraison + route map |
| "Je ne sais pas combien j'ai gagné ce mois-ci" | Dashboard fournisseur (onglet Revenus) |
| "Je ne connais pas mes fournisseurs" | Profil détaillé (localisation, produits, notes) |

---

#### Décisions Produit

1. **Le parcours acheteur est optimisé pour 2 minutes** : du splash à la confirmation de commande. C'est le parcours critique qui doit être le plus fluide possible.
2. **Le temps estimé est affiché dans la doc** pour donner un ordre de grandeur aux investisseurs et à l'équipe : "Notre benchmark, c'est 2 minutes, pas 2 heures."
3. **Les gains comparatifs (10.6)** sont présentés comme des ordres de grandeur volontairement impressionnants — ils seront affinés avec les tests utilisateurs.

#### Décisions Techniques

1. **Le parcours est implémenté via 13 routes dans `main.dart`** : chaque étape correspond à un écran avec des arguments typés. Voir §17.4 pour l'arbre complet.
2. **Le temps de parcours court (2 min)** est rendu possible par l'absence d'appels API (mode offline) et la structure plate de l'application (pas de deep navigation).

#### Points restant à définir

- Combien de temps faut-il réellement à un utilisateur pour passer commande sur SIRA ? (Test utilisateur à organiser)
- Faut-il un parcours "commande rapide" (sans inscription) pour les visiteurs ?
- Quel est le taux d'abandon estimé à chaque étape du parcours ?

#### Recommandations

1. **Filmer des tests utilisateurs** (5 personnes) en leur demandant de passer commande sans instructions — identifier les blocages.
2. **Analyser les parcours réels** avec Firebase Analytics (en Phase 1) pour optimiser les étapes qui perdent le plus d'utilisateurs.
3. **Ajouter un parcours "commande express"** (sans panier, via fiche produit → "Commander maintenant") si les tests montrent que le panier est un point de friction.

---

# 11. Fonctionnalités — Catalogue Complet

## 11.1 Authentification & Rôle

### Connexion par téléphone + OTP simulé

| Fonctionnalité | Statut | Description |
|---|---|---|
| Écran de connexion | ✅ Implémenté | Champ téléphone + bouton "Se connecter" |
| OTP simulé | ✅ Implémenté | Code à 6 chiffres (simulé, pas d'envoi réel) |
| Connexion automatique | ✅ Implémenté | Session persistante (SharedPreferences en V1) |
| Déconnexion | ✅ Implémenté | Menu profil → Déconnexion |

### Gestion multi-rôles

| Fonctionnalité | Statut | Description |
|---|---|---|
| Rôles supportés | ✅ Implémenté | `['acheteur', 'fournisseur', 'admin']` |
| Utilisateur multi-rôle | ✅ Implémenté | Un utilisateur peut avoir plusieurs rôles |
| Rôle actif | ✅ Implémenté | `_roleActif` stocké dans AuthProvider |
| Basculement instantané | ✅ Implémenté | Toggle dans le header (Acheteur / Fournisseur) |

### Basculement de rôle en un clic

```
┌─────────────────────────────────────────────┐
│  Bonjour, Jean 👋                    🔔     │
│                                             │
│  ┌──────────────┐  ┌──────────────────┐    │
│  │   Acheteur   │  │ ✓ Fournisseur    │    │
│  └──────────────┘  └──────────────────┘    │
│                                             │
│  (rôle actif : Fournisseur → Dashboard)     │
└─────────────────────────────────────────────┘
```

---

## 11.2 Catalogue Produits

### Consultation par catégories

| Fonctionnalité | Statut | Description |
|---|---|---|
| 7 catégories | ✅ Implémenté | 5 non-food + 2 food |
| Icônes par catégorie | ✅ Implémenté | Mapping `_categoryIcons` |
| Couleurs par catégorie | ✅ Implémenté | Mapping `_categoryColors` |
| Fallback | ✅ Implémenté | Catégorie inconnue → icône `Inventory2` + gris |

### Fiche produit détaillée

| Champ | Présent | Type |
|---|---|---|
| Nom | ✓ | String |
| Prix | ✓ | int (FCFA, pas de décimales) |
| Quantité minimum | ✓ | `minimum` (ex: "carton de 50") |
| Origine | ✓ | String |
| Note | ✓ | double (moyenne avis) |
| Image | ✓ | String (asset path) |
| Catégorie | ✓ | String |
| Description | ✓ | String |
| Stock | ✓ | int |
| Fournisseur | ✓ | Relation (id → Provider) |

### Badges dynamiques

| Badge | Condition | Couleur | Priorité |
|---|---|---|---|
| **Stock limité** | stock < 10 | Rouge #EF4444 | 1 (haute) |
| **Populaire** | note ≥ 4.0 | Bleu royal #1A56DB | 2 (moyenne) |
| **Bio** | `est_bio: true` | Doré #F59E0B | 3 (basse) |

Les badges s'affichent dans l'ordre de priorité : si un produit remplit plusieurs conditions, seul le badge de priorité la plus haute est affiché.

---

## 11.3 Recherche

### Recherche textuelle

| Fonctionnalité | Statut | Description |
|---|---|---|
| Barre de recherche | ✅ Implémenté | En-tête de l'accueil |
| Filtre catégorie | ✅ Implémenté | Chips de catégorie sous la barre |
| Résultats temps réel | ✅ Implémenté | Filtrage local sur le catalogue |
| État vide | ✅ Implémenté | "Aucun produit trouvé" |

### Recherche vocale simulée

| Fonctionnalité | Statut | Description |
|---|---|---|
| Icône micro | ✅ Implémenté | Dans la barre de recherche |
| Animation waveform | ✅ Implémenté | 7 barres animées (Timer.periodic 150ms) |
| Micro rouge pendant écoute | ✅ Implémenté | `icon color: Colors.red` |
| Durée simulation | ✅ Implémenté | 2 secondes |
| Auto-remplissage | ✅ Implémenté | Requête aléatoire (riz, huile, etc.) |
| Badge "Nouveau" | ✅ Implémenté | Clignotant 500ms, 4s puis disparaît |

### Recherche par image simulée

| Fonctionnalité | Statut | Description |
|---|---|---|
| Icône caméra | ✅ Implémenté | Dans la barre de recherche |
| Bottom sheet | ✅ Implémenté | Galerie / Appareil photo |
| Image picker | ✅ Implémenté | `image_picker: ^1.1.2` |
| Analyse simulée | ✅ Implémenté | 1.5s loading ("Analyse de l'image...") |
| Résultats mockés | ✅ Implémenté | 4 produits aléatoires |

---

## 11.4 Panier & Commande

| Fonctionnalité | Statut | Détail |
|---|---|---|
| Ajout au panier | ✅ Implémenté | Depuis la fiche produit |
| Liste du panier | ✅ Implémenté | Scrollable, avec quantité et prix |
| Modification quantité | ✅ Implémenté | + / - dans le panier |
| Suppression | ✅ Implémenté | Icône corbeille |
| Résumé commande | ✅ Implémenté | Sous-total, livraison, total |
| Livraison offerte | ✅ Implémenté | Seuil 30 000 FCFA |
| Paiement (escrow) | ✅ Implémenté | Simulation visuelle, confirmation animée |
| Commande confirmée | ✅ Implémenté | Écran confirmation avec animation + escrow |

### Écran de confirmation

```
┌─────────────────────────────────────┐
│          ┌─────────────────┐        │
│          │    ✓ (check)    │        │
│          └─────────────────┘        │
│                                     │
│     COMMANDE CONFIRMÉE !            │
│                                     │
│     Réf : CMD-2024-003             │
│                                     │
│     Statut escrow :  Paiement       │
│     ┌──●──────────────┐             │
│     │  Bloqué          │            │
│     └─────────────────┘             │
│                                     │
│     🔒 Votre paiement de            │
│     142 500 FCFA est séquestré      │
│                                     │
│     [Suivre ma livraison]           │
│     [Retour à l'accueil]            │
└─────────────────────────────────────┘
```

---

## 11.5 Suivi de Commande

### Timeline de livraison

| Étape | Icône | Couleur | Description |
|---|---|---|---|
| Commande passée | 🛒 | Vert | Commande confirmée |
| En préparation | 📦 | Bleu royal | Fournisseur prépare |
| Expédié | 🚚 | Doré | En transit |
| Livré | ✓ | Vert | Réceptionné |

### Statut escrow (3 étapes)

| Étape | stepIndex | Couleur | Description |
|---|---|---|---|
| **Paiement bloqué** (paiementBloque) | 0 | Bleu royal | Argent séquestré, en attente d'expédition |
| **Fournisseur a expédié** (fournisseurAExpedie) | 1 | Doré | Argent bloqué, en attente de confirmation |
| **Paiement libéré** (paiementLibere) | 2 | Vert | Transaction terminée, argent transféré |

### Confirmation de réception

| Fonctionnalité | Statut | Description |
|---|---|---|
| Bouton "Confirmer la réception" | ✅ Implémenté | Visible quand escrow = `fournisseurAExpedie` |
| SnackBar de confirmation | ✅ Implémenté | "✅ Réception confirmée ! Paiement libéré au fournisseur" |
| Mise à jour statut | ✅ Implémenté | Passe à `paiementLibere` |

### Simulation de progression automatique

| Fonctionnalité | Statut | Description |
|---|---|---|
| Auto-progression | ✅ Implémenté | Le statut change automatiquement toutes les X secondes (démo) |
| Voir le temps réel | ✅ Implémenté | Synchronisé entre acheteur et fournisseur |

---

## 11.6 Dashboard Administrateur

### Cartes statistiques

| Carte | Contenu | Couleur arrière-plan |
|---|---|---|
| **Commandes** | Nombre total + sparkline | Bleu royal (icône) |
| **Revenus (FCFA)** | Montant total + sparkline | Doré (icône) |
| **Fournisseurs** | Nombre actifs | Vert (icône) |

### Graphique d'évolution mensuelle

| Propriété | Valeur |
|---|---|
| Type | BarChart (fl_chart) |
| Période | 6 mois |
| Données | Commandes par mois (mockées) |
| Lisible | Axes, barres colorées, pas de surcharge |

### Gestion des fournisseurs

| Fonctionnalité | Statut |
|---|---|
| Liste des fournisseurs | ✅ Implémenté (carte avec nom, pays, produits) |
| Détail fournisseur | ✅ Implémenté (profil, produits associés) |
| Ajout | ✅ Implémenté (depuis le dashboard) |

### Gestion des abonnements

| Fonctionnalité | Statut |
|---|---|
| Liste formules | ✅ Implémenté (2 formules transporteur) |
| Détail abonnement | ✅ Implémenté |
| Carte info commission | ✅ Implémenté "Commission fournisseur — 3% par vente" |

---

## 11.7 Dashboard Fournisseur

### Onglet Produits

| Fonctionnalité | Statut |
|---|---|
| Liste des produits du fournisseur filtré | ✅ Implémenté |
| Ajout produit (formulaire) | ✅ Implémenté (nom, prix, catégorie, stock, description) |

### Onglet Commandes

| Fonctionnalité | Statut |
|---|---|
| Liste des commandes (filtrées par fournisseur) | ✅ Implémenté |
| Détail commande avec escrow timeline | ✅ Implémenté |
| Escrow visible (même timeline que l'acheteur) | ✅ Implémenté |

### Onglet Revenus

| Champ | Formule | Exemple |
|---|---|---|
| **Ventes brutes** | Somme des montants commandés | 500 000 FCFA |
| **Commission SIRA** | 3% des ventes brutes | - 15 000 FCFA |
| **Net perçu** | Ventes brutes - commission | 485 000 FCFA |

---

## 11.8 Route Map

| Fonctionnalité | Statut |
|---|---|
| Carte OpenStreetMap (FlutterMap) | ✅ Implémenté |
| Centre sur l'Afrique de l'Ouest | ✅ Implémenté (5.9, -0.3, zoom 5.5) |
| Polylignes de trajet | ✅ Implémenté (pour chaque carrier) |
| Marqueurs de ville | ✅ Implémenté (nom de la ville affiché) |
| Badge pays transfrontalier | ✅ Implémenté (ex: "Côte d'Ivoire → Ghana") |
| Sélection du transporteur | ✅ Implémenté (bottom panel) |

---

## 11.9 Fonctionnalités Transverses

| Fonctionnalité | Statut | Détail |
|---|---|---|
| **Thème Material 3** | ✅ Implémenté | `useMaterial3: true` |
| **Poppins locale** | ✅ Implémenté | 4 fichiers .ttf, pas de Google Fonts |
| **Palette SIRA** | ✅ Implémenté | 17 couleurs définies dans AppTheme |
| **Tracking curve** | ✅ Implémenté | Ligatures adaptées (petit → large, grand → serré) |
| **Dual-layer shadow** | ✅ Implémenté | `cardShadow` getter |
| **Cream surface** | ✅ Implémenté | `#FFF9ED` pour cartes en vedette |
| **TrackedLabel** | ✅ Implémenté | Dot + label tracké |
| **Skeleton loader** | ✅ Implémenté | Shimmer animé sur chargement |
| **États vides** | ✅ Implémenté | Tous les écrans avec liste |
| **Badge Nouveau** | ✅ Implémenté | Mic + camera, 4s, clignotant |

---

#### Décisions Produit

1. **Seulement 22 produits dans le catalogue** (volontaire) : assez pour la démonstration, pas de surcharge inutile. La quantité n'est pas l'objectif du MVP — la qualité de l'expérience l'est.
2. **Les fonctionnalités vocale et image sont simulées mais présentées comme réelles** dans la démo : l'important est de montrer la vision, pas de tout avoir en production.
3. **Le dashboard fournisseur a 3 onglets et pas plus** : on évite la complexité inutile (pas de "paramètres", pas de "marketing", pas de "support"). On ajoutera au besoin.

#### Décisions Techniques

1. **Les badges produit utilisent `withValues` (pas `withOpacity`)** pour éviter les dépréciations Flutter 3.27+.
2. **La recherche fonctionne en O(n) sur la liste locale** (22 produits) — pas besoin d'indexation pour le MVP. En V2, une recherche full-text PostgreSQL ou Algolia sera nécessaire.
3. **Le dashboard admin utilise `fl_chart`** plutôt qu'une solution custom : librairie mature, maintenue, avec une API propre.

#### Points restant à définir

- Faut-il ajouter des filtres avancés (par prix, par note, par pays) dans la recherche ?
- Le suivi de commande doit-il envoyer des notifications push (Firebase) ?
- Faut-il un scan de code-barres pour la gestion de stock fournisseur ?

#### Recommandations

1. **Tester la recherche vocale et image avec des utilisateurs réels** : est-ce que les gens les utilisent ou est-ce gadget ? Si peu utilisées, les remplacer par des fonctionnalités plus utiles (filtres avancés, scan code-barres).
2. **Ajouter un système de favoris** (produits sauvegardés) — c'est la fonctionnalité la plus demandée après le catalogue.
3. **Préparer une version tablette** du dashboard fournisseur — les fournisseurs avec un stock important préféreront une tablette.

---

# 12. Cas d'Utilisation

## 12.1 Cas n°1 — Achat transfrontalier CI → Ghana

### Contexte

| Champ | Valeur |
|---|---|
| **Acheteur** | Mamadou (Bamako, Mali) |
| **Fournisseur** | Fermes de l'Indénié (Bouaké, Côte d'Ivoire) |
| **Produit** | Riz parfumé Long Grain — sac 25 kg |
| **Quantité** | 5 sacs |
| **Prix total** | 75 000 FCFA |
| **Transporteur** | Koné Transport (trajet CI → GH → ML) |
| **Frais livraison** | 12 500 FCFA (offert car > 30 000 FCFA) |
| **Total commande** | **87 500 FCFA** |
| **Commission SIRA** | 3% × 75 000 = 2 250 FCFA |

### Déroulement

```
1. RECHERCHE
   Mamadou ouvre SIRA → recherche "riz" → 3 fournisseurs
   → Sélectionne "Fermes de l'Indénié" (note 4.5, stock > 50)

2. COMMANDE
   → 5 sacs → "Ajouter au panier" → Vérifie le résumé
   → Confirme la commande

3. PAIEMENT (ESCROW)
   → Paiement de 87 500 FCFA séquestré
   → Statut : 🔒 Paiement bloqué

4. PRÉPARATION
   → Fournisseur notifié → Accepte la commande
   → Prépare les 5 sacs → Statut : 📦 En préparation

5. EXPÉDITION
   → Transporteur Koné Transport prend en charge
   → Statut : 🚚 Expédié (escrow → fournisseurAExpedie)

6. TRANSIT (3 jours)
   → Mamadou suit le camion sur la route map
   → Bouaké → Kumasi (Ghana) → Ouagadougou → Bamako

7. LIVRAISON
   → Mamadou reçoit la marchandise → Confirme la réception
   → Escrow : ✅ Paiement libéré au fournisseur

8. FIN
   → Fournisseur reçoit : 75 000 - 3% = 72 750 FCFA
   → Transporteur reçoit : 12 500 FCFA (SIRA a payé)
   → SIRA garde : 2 250 FCFA (commission)
```

### Diagramme de séquence

```
MAMADOU            SIRA            FOURNISSEUR       TRANSPORTEUR
───────            ────            ───────────       ────────────
  │                  │                  │                  │
  │   Recherche      │                  │                  │
  ├─────────────────►│                  │                  │
  │◄────────────────┤                  │                  │
  │   Résultats      │                  │                  │
  │                  │                  │                  │
  │   Passe commande │                  │                  │
  ├─────────────────►│  Escrow reçu     │                  │
  │                  ├─────────────────►│                  │
  │◄────────────────┤   Commande notifiée                 │
  │  Confirmation    │                  │                  │
  │                  │                  │                  │
  │                  │   Accepte commande                 │
  │                  │◄────────────────┤                  │
  │   Statut mis à jour               │                  │
  │◄────────────────┤                  │                  │
  │                  │                  │                  │
  │                  │   Confie transport                 │
  │                  ├────────────────────────────────────►│
  │                  │                  │                  │
  │   Route map      │                  │                  │
  │◄────────────────┤                  │                  │
  │   (en transit)   │                  │                  │
  │                  │                  │                  │
  │                  │   Livré          │                  │
  │◄────────────────┤                  │                  │
  │   Confirme       │                  │                  │
  ├─────────────────►│  Paiement libéré                   │
  │                  ├─────────────────►│                  │
  │                  │   Commission     │                  │
  │                  │   (2 250 FCFA)   │                  │
  │                  │                  │                  │
```

---

## 12.2 Cas n°2 — Approvisionnement restaurant local

### Contexte

| Champ | Valeur |
|---|---|
| **Acheteur** | Amina (Abidjan, Cocody) |
| **Fournisseur** | Distribution Koffi (Abidjan, Treichville) |
| **Produits** | Poulet congelé 10 kg, Huile Palma, Tomate concentrée |
| **Total** | 45 500 FCFA |
| **Livraison** | Offerte (> 30 000 FCFA) |
| **Particularité** | Livraison locale (même ville) |

### Points d'intérêt

- **Recherche vocale** : Amina utilise le micro → "poulet congelé" → résultat immédiat
- **Badge "Stock limité"** visible sur le poulet (stock: 8) → Amina se dépêche de commander
- **Commande en moins de 2 minutes** : recherche → ajout → confirmation
- **Livraison offerte** car total > 30 000 FCFA → Amina économise 2 500 FCFA

---

## 12.3 Cas n°3 — Gestion catalogue fournisseur

### Contexte

| Champ | Valeur |
|---|---|
| **Fournisseur** | Koné Dramane (Bouaké) |
| **Action** | Ajouter un nouveau produit à son catalogue |
| **Produit** | Igname fraîche — sac de 50 kg |
| **Prix** | 12 000 FCFA / sac |
| **Stock** | 40 sacs |

### Déroulement

```
1. Connexion → Bascule sur rôle fournisseur
2. Dashboard → Onglet "Produits"
3. Bouton "+" → Formulaire d'ajout
4. Remplit : nom, prix (12000), catégorie (alimentaire), stock (40), description
5. Valide → Le produit apparaît dans le catalogue
6. Les acheteurs peuvent maintenant commander de l'igname
```

---

## 12.4 Cas n°4 — Supervision admin hebdomadaire

### Contexte

| Champ | Valeur |
|---|---|
| **Admin** | Équipe SIRA Ops |
| **Fréquence** | Hebdomadaire (lundi matin) |
| **Actions** | Revue des indicateurs, validation fournisseurs |

### Déroulement

```
1. Connexion → Dashboard admin
2. Vérifie les 3 cartes :
   □ Commandes : 15 cette semaine (↑ 3 vs semaine dernière)
   □ Revenus : 45 000 FCFA (commission)
   □ Fournisseurs : 4 actifs (↓ 1, un a désactivé)
3. Vérifie le graphique d'évolution : tendance à la hausse
4. Liste des fournisseurs → Vérifie le nouveau qui s'est inscrit
5. Gestion abonnements → Vérifie renouvellements
```

---

## 12.5 Diagrammes de séquence pour chaque cas

(Un diagramme ASCII détaillé est fourni au §12.1 pour le cas n°1. Les diagrammes pour les cas 2, 3, 4 suivent la même logique et seront détaillés dans les spécifications techniques.)

---

#### Décisions Produit

1. **Le cas transfrontalier (12.1) est le plus détaillé** car c'est le cœur de la proposition de valeur SIRA. Il doit pouvoir être présenté en meeting investisseur sans autre support.
2. **Les 4 cas couvrent les 4 rôles** : acheteur transfrontalier (Mamadou), acheteur local (Amina), fournisseur (Koné), admin (SIRA Ops).
3. **Les prix sont réalistes** (75 000 FCFA pour 5 sacs de riz, 45 500 FCFA pour la commande restaurant) pour crédibiliser la démonstration.

#### Décisions Techniques

1. **Le diagramme de séquence (12.1) correspond exactement au flux implémenté** dans le MVP : chaque flèche correspond à une transition possible dans l'application.
2. **Les statuts escrow suivent strictement le cycle** : commande → paiement bloqué → expédié → paiement libéré. Pas de transition directe de "paiement bloqué" à "paiement libéré".

#### Points restant à définir

- Faut-il un cas "Litige et médiation" (commande non conforme, remboursement) ?
- Cas d'utilisation transporteur (V2) ?
- Cas "Inscription nouveau fournisseur avec KYC" ?

#### Recommandations

1. **Filmer une démonstration du cas n°1** (transfrontalier CI → GH) — c'est le meilleur argument commercial.
2. **Préparer une fiche "benchmark"** pour chaque cas : temps SIRA vs temps traditionnel.
3. **Ajouter un cas "Échec"** : que se passe-t-il si le fournisseur ne livre pas ? Si l'acheteur ne confirme pas ? — Ces questions reviendront systématiquement en présentation.

---

# 13. Règles Métier

## 13.1 Cycle de vie d'une commande

```
                        ┌──────────┐
                        │ COMMANDE │
                        │   PASSÉE │
                        └────┬─────┘
                             │
                        ┌────▼─────┐
                        │   EN     │
                        │PRÉPARATION│
                        └────┬─────┘
                             │
              ┌──────────────┼──────────────┐
              │              │              │
         ┌────▼────┐   ┌─────▼─────┐  ┌────▼─────┐
         │ ESCROW  │   │  ESCROW   │  │  LIVRAI- │
         │ BLOQUÉ  │   │ EXPÉDIÉ   │  │  SON     │
         └────┬────┘   └─────┬─────┘  └────┬─────┘
              │              │              │
              └──────────────┼──────────────┘
                             │
                        ┌────▼─────┐
                        │   LIVRÉ  │
                        │  (ESCROW │
                        │  LIBÉRÉ) │
                        └──────────┘
```

### Transitions autorisées

| De | Vers | Déclencheur | Responsable |
|---|---|---|---|
| Commande passée | En préparation | Fournisseur accepte | Fournisseur |
| En préparation | Expédié | Fournisseur confirme expédition | Fournisseur |
| Expédié | Livré | Acheteur confirme réception | Acheteur |

### Temps maximums (cibles — non implémentées dans le MVP)

| Transition | Délai max recommandé | Alerte |
|---|---|---|
| Commande → Acceptation | 24h | Notification fournisseur |
| Acceptation → Expédition | 48h | Notification acheteur |
| Expédition → Livraison | Variable (selon trajet) | Route map en direct |

---

## 13.2 Cycle de vie du statut escrow

### Enum `StatutEscrow`

```dart
enum StatutEscrow {
  paiementBloque(stepIndex: 0),       // Argent séquestré, attente expédition
  fournisseurAExpedie(stepIndex: 1), // Marchandise expédiée, attente confirmation
  paiementLibere(stepIndex: 2);      // Transaction terminée
}
```

### Transitions autorisées

```
paiementBloque ──► fournisseurAExpedie ──► paiementLibere
      │                    │                       │
      └─────── Uniquement par confirmation fournisseur
                           └─────── Uniquement par confirmation acheteur
```

### Règles associées à l'escrow

| Règle | Description | Implémentation |
|---|---|---|
| **Séquestre automatique** | Toute commande payée déclenche l'escrow | Simulation : statut initial `paiementBloque` |
| **Libération conditionnelle** | Le paiement n'est libéré qu'après confirmation acheteur | Bouton "Confirmer la réception" → `paiementLibere` |
| **Expédition conditionnelle** | Le fournisseur ne peut expédier que si l'escrow est actif | Non implémenté (décision produit : laisser les 2 flux parallèles) |

---

## 13.3 Règle de commission (3% fournisseur)

| Champ | Valeur |
|---|---|
| **Assiette** | Montant total des produits (hors livraison) |
| **Taux** | 3% |
| **Payeur** | Fournisseur |
| **Prélèvement** | Automatic après libération escrow |
| **Visible** | Dashboard fournisseur (onglet Revenus) |

### Exemples

| Commande (produits) | Commission (3%) | Net fournisseur |
|---|---|---|
| 50 000 FCFA | 1 500 FCFA | 48 500 FCFA |
| 150 000 FCFA | 4 500 FCFA | 145 500 FCFA |
| 1 000 000 FCFA | 30 000 FCFA | 970 000 FCFA |

---

## 13.4 Règle de livraison offerte (seuil 30 000 FCFA)

| Champ | Valeur |
|---|---|
| **Seuil** | 30 000 FCFA (total produits) |
| **Condition** | Total produits ≥ 30 000 FCFA |
| **Avantage** | Frais de livraison = 0 FCFA |
| **Sinon** | Frais de livraison = 12 500 FCFA |

### Implémentation

```dart
bool livraisonOffertee = totalProduits >= 30000;
double fraisLivraison = livraisonOffertee ? 0 : 12500;
```

---

## 13.5 Règle d'affichage des badges produit (priorité)

```
1. Stock limité (stock < 10)  → Priorité 1 (affiché si vrai)
2. Populaire (note >= 4.0)    → Priorité 2 (affiché si vrai ET stock non limité)
3. Bio (est_bio == true)      → Priorité 3 (affiché si vrai ET ni stock limité ni populaire)
```

### Justification

- **Stock limité en priorité** : c'est l'information la plus urgente pour l'acheteur ("je dois commander maintenant").
- **Populaire ensuite** : c'est un signal de confiance utile mais pas urgent.
- **Bio en dernier** : c'est une information qualitative, intéressante mais rarement urgente.

---

## 13.6 Règle de transfrontalier (50%+ des commandes)

| Règle | Valeur |
|---|---|
| **Objectif** | Au moins 50% des commandes de démonstration sont transfrontalières |
| **Définition** | Commande transfrontalière si `pays_acheteur ≠ pays_fournisseur` |
| **Réalité MVP** | 4/6 commandes = 67% |
| **Pourquoi** | Démontrer la proposition de valeur centrale de SIRA |

### Commandes MVP

| Commande | Acheteur | Fournisseur | Transfrontalier |
|---|---|---|---|
| CMD-2024-001 | Côte d'Ivoire | Côte d'Ivoire | ✗ |
| CMD-2024-002 | Ghana | Côte d'Ivoire | ✓ |
| CMD-2024-003 | Côte d'Ivoire | Ghana | ✓ |
| CMD-2024-004 | Nigeria | Côte d'Ivoire | ✓ |
| CMD-2024-005 | Togo | Nigeria | ✓ |
| CMD-2024-006 | Côte d'Ivoire | Côte d'Ivoire | ✗ |

---

## 13.7 Règle de double rôle (acheteur/fournisseur)

| Règle | Valeur |
|---|---|
| **Principe** | Un même utilisateur peut être acheteur ET fournisseur |
| **Implémentation** | Liste `_roles` dans AuthProvider |
| **Rôle actif** | Définit l'interface affichée (toggle dans le header) |
| **Basculement** | Instantané, sans reconnexion |

### Cas d'usage réel

Un commerçant à Abidjan :
- **Acheteur** : commande du riz et de l'huile pour son restaurant
- **Fournisseur** : vend ses t-shirts en gros à d'autres commerçants
- **Sur SIRA** : il bascule d'un rôle à l'autre en un clic, ses données (catalogue, commandes) sont séparées mais liées à son compte

---

## 13.8 Tableau des statuts et transitions autorisées

### Statuts commande

| Statut | Code | Escrow associé | Visible par |
|---|---|---|---|
| Commande passée | `commandePassee` | `paiementBloque` | Acheteur, Fournisseur, Admin |
| En préparation | `enPreparation` | `paiementBloque` | Acheteur, Fournisseur, Admin |
| Expédiée | `expediee` | `fournisseurAExpedie` | Acheteur, Fournisseur, Admin |
| Livrée | `livree` | `paiementLibere` | Acheteur, Fournisseur, Admin |

### Transitions autorisées (matrice)

```
                →  En préparation  Expédiée   Livrée
Commande passée     ✓               ✗         ✗
En préparation      ✗               ✓         ✗
Expédiée            ✗               ✗         ✓
Livrée              ✗               ✗         ✗
```

### Transitions escrow autorisées

```
                      →  fournisseurAExpedie  paiementLibere
paiementBloque            ✓                   ✗
fournisseurAExpedie       ✗                   ✓
paiementLibere            ✗                   ✗
```

---

#### Décisions Produit

1. **Le seuil de livraison offerte (30 000 FCFA)** est délibérément bas : dans le B2B, les commandes dépassent rarement 10 000 FCFA pour des biens de première nécessité en petite quantité. 30 000 FCFA, c'est ~2 sacs de riz — la plupart des commandes B2B dépassent ce seuil.
2. **La commission de 3%** est nettement inférieure au marché (Jumia: 10-20%, Alibaba: 5-15%). Ce choix est volontaire : on accepte une marge plus faible pour sécuriser l'adoption.
3. **La règle 50%+ transfrontalier** est une règle de démonstration uniquement — en production, le ratio suivra le marché.

#### Décisions Techniques

1. **L'enum `StatutEscrow` avec `stepIndex`** permet d'utiliser le stepIndex comme indice dans les widgets de timeline (pas de switch/case complexe).
2. **La règle de priorité des badges (13.5) est implémentée dans `ProductBadge`** via une série de conditions `if/else if` — simple, lisible, et facile à modifier.
3. **Le tableau de transitions (13.8) sert de base pour les guards** (vérifications de sécurité) en V2 : une commande ne peut pas passer de "commande passée" à "livrée" sans passer par les étapes intermédiaires.

#### Points restant à définir

- Que se passe-t-il si l'acheteur ne confirme pas la réception ? (Délai max ? Libération automatique ?)
- Que se passe-t-il si le fournisseur n'accepte pas la commande dans les 24h ? (Annulation automatique ?)
- Commission sur la livraison ? (Actuellement : SIRA ne prend pas de commission sur la livraison)
- Faut-il un délai de rétractation acheteur ?

#### Recommandations

1. **Automatiser les transitions temporelles** en V2 : si pas de confirmation acheteur après 7 jours, libération automatique de l'escrow avec notification.
2. **Prévoir un système de "médiation"** accessible depuis l'écran de commande si l'acheteur et le fournisseur ne sont pas d'accord sur la livraison.
3. **Documenter les CGU** en incluant ces règles métier — ce sont les CGU qui donnent un cadre légal aux règles.

---

# 14. Contraintes Métier

## 14.1 Contrainte offline — données JSON embarquées

### Énoncé

> L'application doit fonctionner en mode 100% offline pendant la phase démo. Aucun appel réseau n'est autorisé.

### Implications

| Niveau | Impact |
|---|---|
| **Données** | Toutes les données sont dans des fichiers JSON sous `assets/data/` |
| **API** | Le flag `_useRealApi` est `false` par défaut |
| **Images** | Pas d'`Image.network`, uniquement des assets locaux |
| **Fontes** | Poppins embarqué en .ttf (pas de Google Fonts) |
| **Django** | Le serveur peut être lancé indépendamment mais l'app ne l'appelle pas |

### Implémentation

```dart
// Dans ApiService
bool _useRealApi = false; // MVP : offline

Future<List<Product>> getProducts() async {
  if (_useRealApi) {
    // Appel HTTP vers Django (non utilisé en MVP)
  } else {
    return await MockData.loadProducts();
  }
}
```

---

## 14.2 Contrainte de démonstration — `_useRealApi = false`

### Énoncé

> Par défaut, l'application utilise les données JSON embarquées. Le passage en mode "API réelle" est un flag à basculer manuellement.

### Pourquoi

- **Démonstration fiable** : pas de dépendance réseau, pas de coupure, pas de latence
- **Présentation client** : fonctionne sur n'importe quel réseau (ou sans réseau)
- **Développement parallèle** : Flutter et Django peuvent être développés indépendamment
- **Basculement progressif** : on peut passer une fonctionnalité après l'autre en API réelle

---

## 14.3 Contrainte d'intégrité — toutes les clés étrangères JSON valides

### Énoncé

> Toute référence à un `id` dans un fichier JSON doit correspondre à un `id` existant dans le fichier référencé. Aucune référence orpheline n'est autorisée.

### Règles de validation

| Fichier | Référence | Cible |
|---|---|---|
| `produits.json` | `fournisseur_id` | `fournisseurs.json.id` |
| `commandes.json` | `articles[].produit_id` | `produits.json.id` |
| `commandes.json` | `transporteur_id` | `transporteurs.json.id` |
| `commandes.json` | `pays_acheteur` | Chaîne libre (pays) |
| `commandes.json` | `pays_fournisseur` | Chaîne libre (pays) |
| `statistiques.json` | `produits_populaires[].id` | `produits.json.id` |

### État MVP

| Vérification | Statut |
|---|---|
| `fournisseur_id` 1-11 → existent dans `fournisseurs.json` | ✅ 100% |
| `produit_id` 1-22 → existent dans `produits.json` | ✅ 100% |
| `transporteur_id` 1-3 → existent dans `transporteurs.json` | ✅ 100% |
| `produits_populaires` IDs valides | ✅ 100% |

---

## 14.4 Contrainte de performance — `flutter analyze` zéro erreur

### Énoncé

> `flutter analyze` doit passer avec 0 erreurs et 0 warnings. Seules les informations (info) sont tolérées.

### État MVP

| Niveau | Compte | Détail |
|---|---|---|
| **Erreur** | 0 | ✅ |
| **Warning** | 0 | ✅ |
| **Info** | ~3 | `withOpacity` déprécié → `withValues` (cosmétique) |

### Règles associées

- Pas de `print()` dans le code (utiliser `debugPrint` si nécessaire)
- Préférer `const` constructors
- Typage fort : éviter `dynamic` sauf cas explicites
- Pas de dépendances mortes (vérifier `flutter pub deps`)

---

## 14.5 Contrainte de design — inspirations Marco/Foodnoms/UGLYCASH

### Énoncé

> Le design de l'application s'inspire des codes visuels de Stripe (premium), Revolut (fintech), Uber (logistique), Wave (Mobile Money africain) — avec un accent particulier sur les design systems de Marco, Foodnoms et UGLYCASH.

### Éléments retenus

| Source | Élément repris | Application SIRA |
|---|---|---|
| **Marco** | Dual-layer shadow, tracking curve, cream surface | `cardShadow` getter, letter-spacing, `#FFF9ED` |
| **Foodnoms** | Tracked labels with dot, two-tone headlines | `TrackedLabel` widget, textes bicolores |
| **UGLYCASH** | Inverse tracking (small labels wide, large titles tight) | `bodySmall` → spacing 0.6, `displayLarge` → -0.4 |
| **Stripe** | Minimalisme premium, tons royaux | Palette #1A56DB, espacements généreux |
| **Wave** | Couleurs chaudes, approche mobile-first | Gold #F59E0B pour actions, B&B |

---

## 14.6 Contrainte de palette — couleurs SIRA préservées

### Énoncé

> Les 17 couleurs du design system SIRA doivent être utilisées de façon cohérente. Pas d'introduction de couleurs extérieures sans validation.

### Palette SIRA

| Rôle | Token | Hex | Usage |
|---|---|---|---|
| **Primaire** | `primary` | `#1A56DB` | Boutons, liens, sélection |
| **Secondaire (gold)** | `primaryContainer` | `#F59E0B` | Actions, badges, highlights |
| **Fond** | `surface` | `#F8FAFC` | Arrière-plan général |
| **Fond carte** | `surfaceContainerLow` | `#FFFFFF` | Cartes, conteneurs |
| **Texte** | `onSurface` | `#111827` | Titres, corps de texte |
| **Sous-texte** | `onSurfaceVariant` | `#6B7280` | Labels, secondaire |
| **Succès** | `tertiary` | `#10B981` | Confirmation, livré |
| **Erreur** | `error` | `#EF4444` | Stock limité, erreur |
| **Cream** | *custom* | `#FFF9ED` | Cartes en vedette |
| *+ 8 autres pour accents, hover, nested* | | | |

---

## 14.7 Contrainte cross-border — au moins 50% des ordres

### Énoncé

> Dans les données de démonstration, au moins 50% des commandes doivent impliquer un acheteur et un fournisseur de pays différents.

### Pourquoi

- La proposition de valeur centrale de SIRA est le commerce transfrontalier sécurisé
- La démo doit le montrer clairement
- Le chiffre "67% de commandes transfrontalières" est un argument de vente

### Vérification

```dart
// Dans les commandes MVP
int transfrontalieres = commandes.where((c) => 
  c.paysAcheteur != c.paysFournisseur
).length;
// Résultat : 4/6 = 67% ✅
```

---

#### Décisions Produit

1. **La contrainte offline (14.1) est la contrainte la plus importante** : elle conditionne tout le reste du MVP. Sans elle, la démonstration serait vulnérable aux problèmes réseau.
2. **La contrainte `flutter analyze` (14.4) garantit une base de code saine** : pas de dette technique accumulée, pas de warnings ignorés.
3. **La contrainte cross-border (14.7) est une "contrainte produit"** : elle n'est pas technique mais business. Elle garantit que la démo raconte la bonne histoire.

#### Décisions Techniques

1. **Le flag `_useRealApi` (14.2) est un champ privé** qu'on peut passer en `true` via un setter ou une config — pas de constantes en dur.
2. **La validation d'intégrité (14.3) est manuelle dans le MVP** (vérification à l'œil + script bash) mais devra être automatisée en V2 (tests unitaires sur les données JSON).
3. **Les 17 couleurs (14.6) sont définies dans `AppTheme`** avec des noms explicites — pas de valeurs hexadécimales éparpillées dans le code.

#### Points restant à définir

- Faut-il un script de vérification d'intégrité automatique pour les JSON ? (Git hook pre-commit ?)
- La contrainte offline doit-elle être levée progressivement (feature par feature) en Phase 1 ?
- Comment gérer le conflit offline/online en Phase 1 (si l'utilisateur a modifié des données hors ligne) ?

#### Recommandations

1. **Automatiser la validation d'intégrité JSON** avec un script Dart ou Python qui vérifie toutes les clés étrangères avant chaque commit.
2. **Préparer une "checklist de release"** qui inclut la vérification de chaque contrainte métier (flutter analyze, intégrité JSON, ratio cross-border, palette respectée).
3. **Documenter le passage offline → online** (Phase 1) dans une RFC technique : synchronisation, résolution de conflits, cache local.

---

---

## PARTIE III — ARCHITECTURE

---

# 15. Architecture Générale

## 15.1 Vue d'ensemble

```
                         ┌─────────────────────────────────────┐
                         │           UTILISATEURS              │
                         │  (Smartphones Android / iOS)        │
                         └────────────────┬────────────────────┘
                                          │
                          ┌───────────────▼────────────────────┐
                          │         APPLICATION FLUTTER        │
                          │                                    │
                          │  ┌──────────┐  ┌────────────────┐  │
                          │  │ Provider │  │   ApiService   │  │
                          │  │ (State)  │  │ (offline/HTTP) │  │
                          │  └──────────┘  └───────┬────────┘  │
                          │                         │           │
                          │  ┌──────────────────────▼────────┐  │
                          │  │         MockData.ts           │  │
                          │  │  (JSON → Dart Models)        │  │
                          │  └───────────────────────────────┘  │
                          └──────────────────┬──────────────────┘
                                             │
                    ┌────────────────────────┼────────────────────────┐
                    │                        │                        │
              MVP ──┤              PHASE 1+ ─┤                        │
                    │                        │                        │
          ┌─────────▼──────────┐  ┌──────────▼──────────┐           │
          │   assets/data/     │  │   API D JANGO REST   │           │
          │   (JSON bundle)    │  │   (DRF + JWT + CORS) │           │
          └────────────────────┘  └──────────┬───────────┘           │
                                             │                        │
                                    ┌────────▼───────────┐           │
                                    │    PostgreSQL      │           │
                                    │  (production)      │           │
                                    └────────────────────┘           │
```

### Principe fondateur

L'architecture de SIRA suit un principe simple : **séparation stricte des responsabilités** entre le frontend (Flutter) et le backend (Django). Chacun évolue indépendamment, communique par API REST, et peut être développé/testé/déployé séparément.

Dans le MVP, le backend Django existe et fonctionne, mais l'application Flutter n'y fait pas appel (`_useRealApi = false`). C'est un choix délibéré pour garantir la fiabilité de la démonstration.

---

## 15.2 Séparation stricte frontend / backend

| Aspect | Frontend (Flutter) | Backend (Django) |
|---|---|---|
| **Langage** | Dart 3.x | Python 3.12+ |
| **Framework** | Flutter 3.x | Django 5.x + DRF |
| **Données MVP** | JSON bundle (`assets/data/`) | Fichiers JSON (`data/`) |
| **Données production** | JSON bundle + cache local | PostgreSQL |
| **État** | Provider | Session / JWT (futur) |
| **Cible** | Android, iOS (Web futur) | Serveur (Linux, Docker) |
| **Port** | — | 8000 (Django runserver) |

### Avantages de cette séparation

- **Parallélisation** : l'équipe Flutter peut travailler sans serveur Django, et vice-versa
- **Indépendance de déploiement** : on peut mettre à jour l'application sans toucher au backend
- **Testabilité** : chaque composant est testable isolément
- **Évolutivité** : on peut scale le backend indépendamment du frontend

---

## 15.3 Principe de communication : API REST uniquement

Toute communication entre Flutter et Django se fait via des requêtes HTTP REST :

| Méthode | Usage | Exemple |
|---|---|---|
| **GET** | Lecture de données | `/api/products/`, `/api/orders/` |
| **POST** | Création | `/api/auth/login/`, `/api/orders/` |
| **PUT** | Mise à jour complète | `/api/products/1/` |
| **PATCH** | Mise à jour partielle | `/api/orders/1/` |
| **DELETE** | Suppression | `/api/products/1/` |

### Format des échanges

- **Requête** : JSON (Content-Type: application/json)
- **Réponse succès** : JSON avec les données demandées
- **Réponse erreur** : JSON avec `{"error": "message"}`
- **Authentification** : Token JWT dans le header `Authorization` (futur)

---

## 15.4 Principe offline-first (MVP)

Le MVP est conçu selon le principe **offline-first** :

1. **Par défaut** : l'application lit les données depuis les fichiers JSON embarqués
2. **S'il le faut** : l'application peut être basculée en mode API (`_useRealApi = true`)
3. **Futur** : l'application passera en mode "online-first avec cache local"

### Stratégie de migration offline → online (Phase 1)

```
Phase MVP          Phase 1                 Phase 2 (cible)
─────────          ────────                ────────────────
JSON bundle        JSON bundle + API       Cache local + API
100% offline       Hybride (lecture API,    Online-first
                   fallback JSON)           synchro différée
```

---

## 15.5 Principe d'évolutivité

L'architecture est conçue pour évoluer sans réécriture :

| Évolution | Impact architecture | Effort |
|---|---|---|
| Ajout d'une entité (ex : `Category`) | Nouveau modèle + endpoints + fichier JSON | Faible |
| Passage PostgreSQL | Nouveau backend + migration données | Moyen |
| Authentification JWT | Middleware Django + stockage token Flutter | Faible |
| Notifications push | Firebase + FCM service | Moyen |
| Paiement Mobile Money réel | API externe + webhook + escrow réel | Élevé |
| IA recommandations | Service ML séparé + API | Élevé |

---

#### Décisions Produit

1. **L'architecture offline-first** répond à une contrainte réelle du marché : la couverture réseau en Afrique de l'Ouest n'est pas homogène. Une app qui ne fonctionne que "si le réseau marche" exclurait une partie des utilisateurs.
2. **La séparation frontend/backend** permet de recruter des équipes spécialisées (Flutter devs / Django devs) sans conflit technique.

#### Décisions Techniques

1. **Le choix de Flutter plutôt que React Native** : performance proche du natif, hot reload, écosystème Material 3, et surtout une meilleure expérience offline (Skia engine, assets bundles natifs).
2. **Le choix de Django plutôt que FastAPI** : Django est plus mature, a un ORM, un panel admin (optionnel), une documentation riche, et est plus adapté aux applications qui ont besoin d'un backoffice.
3. **DRF plutôt que Django ninja** : DRF a une communauté plus large, plus de packages, et est le standard de facto pour les APIs REST Django.

#### Points restant à définir

- Faut-il un service de cache (Redis) dès la Phase 1 ou attendre le scale ?
- Stratégie de déploiement : Docker compose ? Kubernetes ? Simple VPS ?
- Monitoring : Sentry ? DataDog ? Prometheus ?

#### Recommandations

1. **Dockeriser l'application dès la Phase 1** : un `docker-compose.yml` avec Django + PostgreSQL + Redis permet un déploiement reproductible.
2. **Utiliser `flutter build apk --split-per-abi`** pour la distribution Android — les APK sont plus petits et mieux adaptés aux téléphones d'entrée de gamme.
3. **Préparer une CI/CD basique** (GitHub Actions) dès la Phase 1 : lint → test → build → déploiement.

---

# 16. Architecture Logicielle

## 16.1 Vue macro : Flutter ↔ Django ↔ JSON / DB

```
┌──────────────────────────────────────────────────────────────────┐
│                       RÉSEAU LOCAL (MVP)                          │
│                                                                   │
│   ┌───────────────────────┐      ┌──────────────────────────┐    │
│   │     Flutter App        │      │    Serveur Django        │    │
│   │                       │      │                          │    │
│   │   models/             │      │   api/                   │    │
│   │   providers/          │      │   views.py               │    │
│   │   screens/            │      │   urls.py                │    │
│   │   services/           │      │   data/ (JSON)           │    │
│   │   assets/data/ (JSON) │      │                          │    │
│   └───────────────────────┘      └──────────────────────────┘    │
│               │                              │                    │
│               │  Lecture directe (offline)    │                    │
│               │  ─────────────────────────►   │                    │
│               │                              │                    │
│               │  Appel HTTP (online, futur)   │                    │
│               │  ──────────────────────────►  │                    │
│               │                              │                    │
└──────────────────────────────────────────────────────────────────┘
```

---

## 16.2 Arbre du projet complet

```
sira_open/
│
├── sira_app/                          # Application Flutter
│   ├── lib/
│   │   ├── main.dart                  # Point d'entrée + routes
│   │   ├── theme/
│   │   │   └── app_theme.dart         # Design system (couleurs, fonts)
│   │   ├── models/
│   │   │   ├── product.dart           # Product, StatutEscrow
│   │   │   ├── order.dart             # Order
│   │   │   ├── provider.dart          # Provider
│   │   │   ├── carrier.dart           # Carrier
│   │   │   ├── subscription.dart      # Subscription
│   │   │   └── stats.dart             # Stats
│   │   ├── providers/
│   │   │   ├── auth_provider.dart     # Auth, multi-rôles
│   │   │   ├── cart_provider.dart     # Panier
│   │   │   └── product_provider.dart  # Produits, catégories
│   │   ├── services/
│   │   │   ├── api_service.dart       # Interface API / mock
│   │   │   └── mock_data.dart         # Chargement JSON
│   │   ├── screens/
│   │   │   ├── splash_screen.dart
│   │   │   ├── login_screen.dart
│   │   │   ├── home_screen.dart       # Accueil + recherche
│   │   │   ├── product_detail_screen.dart
│   │   │   ├── cart_screen.dart
│   │   │   ├── order_confirmation_screen.dart
│   │   │   ├── order_tracking_screen.dart
│   │   │   ├── providers_screen.dart
│   │   │   ├── provider_detail_screen.dart
│   │   │   ├── subscription_management_screen.dart
│   │   │   ├── supplier_dashboard_screen.dart
│   │   │   ├── admin_dashboard_screen.dart
│   │   │   ├── about_screen.dart
│   │   │   └── route_map_screen.dart
│   │   └── widgets/
│   │       ├── product_badge.dart
│   │       ├── tracked_label.dart
│   │       ├── skeleton_loader.dart
│   │       └── empty_state.dart
│   ├── assets/
│   │   ├── data/                     # JSON (copie synchro)
│   │   │   ├── produits.json
│   │   │   ├── fournisseurs.json
│   │   │   ├── commandes.json
│   │   │   ├── transporteurs.json
│   │   │   ├── abonnements.json
│   │   │   └── statistiques.json
│   │   └── fonts/
│   │       ├── Poppins-Regular.ttf
│   │       ├── Poppins-Medium.ttf
│   │       ├── Poppins-SemiBold.ttf
│   │       └── Poppins-Bold.ttf
│   ├── android/                      # Config Android (permissions)
│   │   └── app/src/main/AndroidManifest.xml
│   ├── ios/                          # Config iOS (permissions)
│   │   └── Runner/Info.plist
│   └── pubspec.yaml
│
├── sira_api/                         # Application Django
│   ├── api/
│   │   ├── views.py                  # 12 endpoints REST
│   │   └── urls.py                   # Routes API
│   ├── sira_api/
│   │   ├── settings.py               # Configuration Django
│   │   ├── urls.py                   # Routes projet
│   │   └── wsgi.py
│   ├── data/                         # JSON (source unique)
│   │   ├── produits.json
│   │   ├── fournisseurs.json
│   │   ├── commandes.json
│   │   ├── transporteurs.json
│   │   ├── abonnements.json
│   │   └── statistiques.json
│   └── requirements.txt
│
├── data/                             # JSON (source unique de référence)
│   ├── produits.json
│   ├── fournisseurs.json
│   ├── commandes.json
│   ├── transporteurs.json
│   ├── abonnements.json
│   └── statistiques.json
│
├── docs/
│   └── SIRA_REFERENCE_V1.md         # Ce document
│
└── .gitignore
```

---

## 16.3 Règle de non-répétition des données JSON

### Principe

> Les fichiers JSON sont stockés dans `data/` (racine du projet) — c'est la **source unique de vérité**. Les copies dans `sira_app/assets/data/` et `sira_api/data/` sont des **synchros** qui doivent être identiques.

### Flux de mise à jour

```
1. Modifier dans data/ (ex: ajouter un produit dans produits.json)
2. Copier vers sira_app/assets/data/  (pour que Flutter les voie)
3. Copier vers sira_api/data/         (pour que Django les voie)
4. Vérifier que les 3 copies sont identiques
```

### Script recommandé (pour Phase 1)

```bash
# sync_json.sh (à créer)
cp data/*.json sira_app/assets/data/
cp data/*.json sira_api/data/
echo "✅ JSON synchronisés"
```

---

## 16.4 Synchronisation `data/` ↔ `assets/data/`

### État MVP

Les 3 copies sont synchronisées manuellement et vérifiées avant chaque démonstration. À ce jour :

| Fichier | data/ | sira_app/assets/data/ | sira_api/data/ |
|---|---|---|---|
| `produits.json` | ✅ 22 produits | ✅ Identique | ✅ Identique |
| `fournisseurs.json` | ✅ 11 fournisseurs | ✅ Identique | ✅ Identique |
| `commandes.json` | ✅ 6 commandes | ✅ Identique | ✅ Identique |
| `transporteurs.json` | ✅ 3 transporteurs | ✅ Identique | ✅ Identique |
| `abonnements.json` | ✅ 2 formules | ✅ Identique | ✅ Identique |
| `statistiques.json` | ✅ Agrégats | ✅ Identique | ✅ Identique |

---

#### Décisions Produit

1. **La duplication des JSON est volontaire et temporaire** : c'est une solution pragmatique pour le MVP. En Phase 1, la source unique sera PostgreSQL et le JSON bundle ne servira plus que de fallback offline.
2. **Le fichier `data/` racine sert de "vérité"** : les développeurs doivent modifier les fichiers dans `data/` puis les synchroniser — c'est une règle à documenter et automatiser.

#### Décisions Techniques

1. **Les 6 fichiers JSON sont indépendants** : pas de références croisées nécessitant un ordre de chargement. Chaque fichier peut être lu et parsé indépendamment.
2. **Le chargement dans `mock_data.dart`** est séquentiel mais chaque fichier a son propre try/catch : si un fichier manque, les autres fonctionnent.

#### Points restant à définir

- Automatiser la synchro avec un Git hook (pre-commit qui copie `data/` → `assets/data/` et `api/data/`) ?
- Faut-il un script de validation JSON (schéma + clés étrangères) avant copie ?

#### Recommandations

1. **Créer un script `scripts/sync_json.sh`** et l'ajouter au `package.json` (ou Makefile) avec les commandes `make sync-json`.
2. **Ajouter un test unitaire** (Dart ou Python) qui vérifie que les 3 copies sont identiques.
3. **Passer à PostgreSQL dès la Phase 1** pour éliminer ce problème de duplication.

---

# 17. Architecture Flutter

## 17.1 Organisation des dossiers

```
lib/
├── main.dart                  # Entry point + routes
├── theme/
│   └── app_theme.dart          # Design system complet
├── models/                     # Entités métier
├── providers/                  # State management (Provider)
├── services/                   # API + Mock data
├── screens/                    # Écrans (18)
└── widgets/                    # Composants réutilisables (4+)
```

### Principe

- **`models/`** : les données brutes, sans logique métier
- **`providers/`** : l'état de l'application et la logique métier
- **`services/`** : l'accès aux données (JSON / API)
- **`screens/`** : l'UI, organisée par fonctionnalité
- **`widgets/`** : les composants réutilisables partagés entre écrans

---

## 17.2 State management : Provider

### Pourquoi Provider

| Solution | Avantages | Inconvénients | Choix |
|---|---|---|---|
| **setState** | Simple, natif | Pas scalable, prop drilling | ✗ |
| **Provider** | Standard Flutter, simple, scalable | Verbosité moyenne | ✓ **(choisi)** |
| **Riverpod** | Plus moderne, compile-safe | Courbe d'apprentissage | ✗ |
| **Bloc** | Très structuré, testable | Verbosité haute | ✗ |
| **GetX** | Performant, tout-en-un | Anti-patterns, pas idiomatique | ✗ |

### Arbre des providers

```dart
// Dans main.dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => ProductProvider()),
    ChangeNotifierProvider(create: (_) => CartProvider()),
  ],
  child: SiraApp(),
)
```

---

## 17.3 Arbre des providers (Auth, Cart, Product)

### AuthProvider

```dart
class AuthProvider extends ChangeNotifier {
  List<String> _roles = ['acheteur', 'fournisseur', 'admin'];
  String _roleActif = 'acheteur';
  int? _userId = 1;
  bool _isLoggedIn = true; // Auto-connecté pour la démo

  // Getters
  List<String> get roles => _roles;
  String get roleActif => _roleActif;
  int? get userId => _userId;
  bool get isLoggedIn => _isLoggedIn;
  bool get isAdmin => _roles.contains('admin');
  bool get hasMultipleRoles => _roles.length > 1;

  // Méthodes
  void setRoleActif(String role);   // Basculement instantané
  Future<void> login(String phone); // OTP simulé
  void logout();
}
```

### ProductProvider

```dart
class ProductProvider extends ChangeNotifier {
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  String _searchQuery = '';
  String _selectedCategory = 'Tous';
  List<String> _categories = [];

  // Chargement
  Future<void> loadProducts();     // Depuis JSON
  void filterByCategory(String cat);
  void search(String query);
}
```

### CartProvider

```dart
class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];

  // Calculs
  int get totalProduits;
  int get fraisLivraison;        // 12 500 FCFA ou 0
  bool get livraisonOffertee;    // totalProduits >= 30 000
  int get totalCommande;
  int get commissionSira;        // 3% totalProduits
}
```

---

## 17.4 Arbre des routes (`main.dart`, 13 routes)

```dart
// Dans main.dart
routes: {
  '/':                (_) => const SplashScreen(),
  '/login':           (_) => const LoginScreen(),
  '/home':            (_) => const HomeScreen(),
  '/product-detail':  (context) => ProductDetailScreen(
                          product: ModalRoute.of(context)!.settings.arguments as Product,
                        ),
  '/cart':            (_) => const CartScreen(),
  '/order-confirmation': (context) => OrderConfirmationScreen(
                            order: ModalRoute.of(context)!.settings.arguments as Order?,
                          ),
  '/order-tracking':  (context) => OrderTrackingScreen(
                          orderId: ModalRoute.of(context)!.settings.arguments as String?,
                        ),
  '/providers':       (_) => const ProvidersScreen(),
  '/provider-detail': (context) => ProviderDetailScreen(
                          provider: ModalRoute.of(context)!.settings.arguments as Provider,
                        ),
  '/supplier-dashboard': (_) => const SupplierDashboardScreen(),
  '/admin-dashboard': (_) => const AdminDashboardScreen(),
  '/subscriptions':   (_) => const SubscriptionManagementScreen(),
  '/about':           (_) => const AboutScreen(),
  '/route-map':       (_) => const RouteMapScreen(),
}
```

### Routage avec arguments

| Route | Argument | Type | Nullable |
|---|---|---|---|
| `/product-detail` | `product` | `Product` | Non |
| `/order-confirmation` | `order` | `Order?` | Oui |
| `/order-tracking` | `orderId` | `String?` | Oui |
| `/provider-detail` | `provider` | `Provider` | Non |

---

## 17.5 Arbre des écrans (18 écrans)

| # | Écran | Fichier | Provider(s) utilisé(s) |
|---|---|---|---|
| 1 | Splash | `splash_screen.dart` | — |
| 2 | Login | `login_screen.dart` | AuthProvider |
| 3 | Accueil | `home_screen.dart` | AuthProvider, ProductProvider |
| 4 | Détail produit | `product_detail_screen.dart` | ProductProvider, CartProvider |
| 5 | Panier | `cart_screen.dart` | CartProvider |
| 6 | Confirmation | `order_confirmation_screen.dart` | CartProvider |
| 7 | Suivi commande | `order_tracking_screen.dart` | ApiService |
| 8 | Fournisseurs | `providers_screen.dart` | ProductProvider |
| 9 | Détail fournisseur | `provider_detail_screen.dart` | ProductProvider |
| 10 | Dashboard fournisseur | `supplier_dashboard_screen.dart` | AuthProvider, ProductProvider |
| 11 | Dashboard admin | `admin_dashboard_screen.dart` | ApiService |
| 12 | Abonnements | `subscription_management_screen.dart` | ApiService |
| 13 | Route map | `route_map_screen.dart` | ApiService |
| 14 | À propos | `about_screen.dart` | — |
| *(3 écrans dans les widgets)* | | | |

---

## 17.6 Arbre des widgets (5 widgets réutilisables)

| Widget | Fichier | Usage | Props |
|---|---|---|---|
| `ProductBadge` | `product_badge.dart` | Badge prioritaire sur image produit | `Product` |
| `TrackedLabel` | `tracked_label.dart` | Label avec dot + tracking | `String label`, `Color dotColor` |
| `SkeletonLoader` | `skeleton_loader.dart` | État de chargement animé | `double width`, `double height` |
| `EmptyState` | `empty_state.dart` | État vide avec icône + message | `IconData icon`, `String message` |
| `EscrowStep` | *inline dans order_tracking* | Étape escrow avec cercle + icône + connecteur | `stepIndex`, `currentStep` |

---

## 17.7 Services : ApiService, MockData

### ApiService

```dart
class ApiService {
  static const String baseUrl = 'http://localhost:8000/api';
  bool _useRealApi = false; // MVP : toujours false

  // Offline
  Future<List<Product>> getProducts() async { ... }
  Future<List<Order>> getOrders() async { ... }
  Future<List<Provider>> getProviders() async { ... }
  Future<List<Carrier>> getCarriers() async { ... }
  Future<List<Subscription>> getSubscriptions() async { ... }
  Future<Stats> getStats() async { ... }

  // Online (futur)
  Future<Order> createOrder(Order order) async { ... }
  Future<void> login(String phone, String otp) async { ... }
}
```

### MockData

```dart
class MockData {
  static Future<List<Product>> loadProducts() async {
    try {
      final json = await rootBundle.loadString('assets/data/produits.json');
      final List<dynamic> data = jsonDecode(json);
      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      debugPrint('Erreur chargement produits: $e');
      return [];
    }
  }
  // ... mêmes patterns pour Orders, Providers, Carriers, Subscriptions, Stats
}
```

**Chaque fichier JSON a son propre try/catch** : un fichier corrompu ne bloque pas les autres données.

---

## 17.8 Modèles (6 entités)

| Modèle | Fichier | Champs clés |
|---|---|---|
| `Product` | `product.dart` | `id`, `nom`, `prix`, `categorie`, `stock`, `note`, `fournisseurId`, `estBio`, `image`, `description`, `minimum`, `origine` |
| `Provider` | `provider.dart` | `id`, `nom`, `pays`, `ville`, `telephone`, `note`, `categories`, `produits` (ids) |
| `Order` | `order.dart` | `id`, `reference`, `articles`, `statut`, `statutEscrow`, `total`, `paysAcheteur`, `paysFournisseur`, `transporteurId`, `dateCommande` |
| `Carrier` | `carrier.dart` | `id`, `nom`, `telephone`, `trajet`, `tarif`, `note`, `zone`, `itineraire` (coords) |
| `Subscription` | `subscription.dart` | `id`, `nom`, `prix`, `duree`, `description`, `avantages` |
| `Stats` | `stats.dart` | `totalCommandes`, `revenus`, `fournisseursActifs`, `commandesMois`, `produitsPopulaires` |

### Convention de nommage

- Champs JSON : **snake_case** (`statut_escrow`, `fournisseur_id`)
- Champs Dart : **camelCase** (`statutEscrow`, `fournisseurId`)
- Conversion via `fromJson` / `toJson`

---

## 17.9 Gestion des états (loading, empty, error, data)

Chaque écran avec liste suit le pattern suivant :

```dart
@override
Widget build(BuildContext context) {
  return FutureBuilder<List<Product>>(
    future: _loadData(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return SkeletonLoader();           // État chargement
      }
      if (snapshot.hasError) {
        return EmptyState(                  // État erreur
          icon: Icons.error_outline,
          message: 'Erreur de chargement',
        );
      }
      final data = snapshot.data ?? [];
      if (data.isEmpty) {
        return EmptyState(                  // État vide
          icon: Icons.inbox_outlined,
          message: 'Aucune donnée',
        );
      }
      return ListView.builder(              // État données
        itemCount: data.length,
        itemBuilder: (context, index) => _buildItem(data[index]),
      );
    },
  );
}
```

---

## 17.10 Convention de nommage

| Élément | Convention | Exemple |
|---|---|---|
| **Fichiers Dart** | snake_case | `product_detail_screen.dart` |
| **Classes** | PascalCase | `ProductDetailScreen` |
| **Variables** | camelCase | `totalProduits` |
| **Constantes** | camelCase | `const livraisonOffertee` |
| **Fichiers JSON** | snake_case | `produits.json` |
| **Routes** | kebab-case | `/order-tracking` |
| **Clés JSON** | snake_case | `statut_escrow` |

---

## 17.11 Règles de code (zéro warning, pas de `print`, const favored)

| Règle | Justification | Sanction |
|---|---|---|
| **Zéro erreur à l'analyse** | Qualité, prévention de bugs | Bloquant pour merge |
| **Zéro warning** | Propreté, pas de dette technique | Bloquant pour merge |
| **Pas de `print()`** | Production propre | Warning |
| **`const` favored** | Performance (moins de rebuilds) | Recommandation forte |
| **`withValues` pas `withOpacity`** | Conformité Flutter 3.27+ | Warning si `withOpacity` |
| **Typage fort** | Pas de `dynamic` sauf JSON parse | Recommandation forte |

---

#### Décisions Produit

1. **Provider choisi sur Bloc/Riverpod** : priorité à la simplicité et la vitesse de développement. Le MVP doit être livré rapidement — Provider est plus simple, plus rapide à apprendre pour un nouveau développeur.
2. **FutureBuilder pour les états de chargement** : pas de package externe (comme `cached_network_image` ou `shimmer`). Le MVP doit avoir le minimum de dépendances.

#### Décisions Techniques

1. **`MultiProvider` à la racine** : tous les providers sont accessibles partout sans prop drilling.
2. **`FutureBuilder` pour les états asynchrones** : pattern natif, pas de boilerplate. Pour les écrans avec des données synchrones (JSON bundle), le Future ne dure que quelques ms donc l'état "loading" est quasi instantané.
3. **Les routes avec arguments typés** : on utilise `ModalRoute.of(context)!.settings.arguments as Type` — simple et lisible.

#### Points restant à définir

- Passage à `go_router` ou `auto_route` en Phase 1 pour le routage déclaratif ?
- Faut-il des providers globaux ou scoped (par écran) pour les performances ?
- Ajout de `equatable` pour les modèles (comparaison d'égalité profonde) ?

#### Recommandations

1. **Migrer vers `go_router` en Phase 1** : meilleure gestion des arguments, des gardes (auth), et des transitions.
2. **Ajouter des tests unitaires pour les providers** : `provider_test.dart` pour AuthProvider, CartProvider, ProductProvider.
3. **Extraire les constantes** (frais livraison, seuil) dans un fichier `constants.dart` plutôt que de les coder en dur.

---

# 18. Architecture Django

## 18.1 Organisation des dossiers

```
sira_api/
├── api/
│   ├── __init__.py
│   ├── urls.py                 # 12 endpoints
│   └── views.py                # Fonctions vues
├── sira_api/
│   ├── __init__.py
│   ├── settings.py             # Configuration Django
│   ├── urls.py                 # Routes projet (api/ incluse)
│   └── wsgi.py                 # WSGI pour déploiement
├── data/                       # JSON (synchro depuis data/)
│   └── *.json
├── manage.py                   # CLI Django
└── requirements.txt            # Dépendances
```

---

## 18.2 Configuration settings.py

### Points clés

| Paramètre | Valeur MVP | Valeur production (Phase 1) |
|---|---|---|
| `DEBUG` | `True` | `False` |
| `ALLOWED_HOSTS` | `['*']` | `['api.sira.ci']` |
| `INSTALLED_APPS` | `corsheaders`, `api` | `+ rest_framework`, `+ django_filters` |
| `DATABASES` | Aucune (JSON) | PostgreSQL |
| `MIDDLEWARE` | `corsheaders.middleware.CorsMiddleware` | `+ auth`, `+ throttle` |
| `CORS_ORIGIN_ALLOW_ALL` | `True` | Domaines spécifiques |

### Modules retirés

- **`django.contrib.admin`** retiré de `INSTALLED_APPS` pour éviter l'erreur `admin.E403` (pas de base de données)
- **Route admin** retirée de `urls.py`

---

## 18.3 URLs (project + app)

### `sira_api/urls.py`

```python
from django.contrib import admin  # Non utilisé dans MVP
from django.urls import path, include

urlpatterns = [
    path('api/', include('api.urls')),  # Seule entrée
]
```

### `api/urls.py`

```python
from django.urls import path
from . import views

urlpatterns = [
    path('products/', views.product_list, name='product-list'),
    path('products/<int:product_id>/', views.product_detail, name='product-detail'),
    path('providers/', views.provider_list, name='provider-list'),
    path('providers/<int:provider_id>/', views.provider_detail, name='provider-detail'),
    path('orders/', views.order_list, name='order-list'),
    path('orders/<int:order_id>/', views.order_detail, name='order-detail'),
    path('carriers/', views.carrier_list, name='carrier-list'),
    path('subscriptions/', views.subscription_list, name='subscription-list'),
    path('stats/', views.stats, name='stats'),
    path('auth/login/', views.login, name='auth-login'),
    path('categories/', views.category_list, name='category-list'),
]
```

---

## 18.4 12 endpoints REST documentés

| # | Endpoint | Méthode | Description | Retour |
|---|---|---|---|---|
| 1 | `/api/products/` | GET | Liste des produits | `[Product]` |
| 2 | `/api/products/<id>/` | GET | Détail d'un produit | `Product` |
| 3 | `/api/providers/` | GET | Liste des fournisseurs | `[Provider]` |
| 4 | `/api/providers/<id>/` | GET | Détail d'un fournisseur | `Provider` |
| 5 | `/api/orders/` | GET | Liste des commandes | `[Order]` |
| 6 | `/api/orders/<id>/` | GET | Détail d'une commande | `Order` |
| 7 | `/api/carriers/` | GET | Liste des transporteurs | `[Carrier]` |
| 8 | `/api/subscriptions/` | GET | Liste des abonnements | `[Subscription]` |
| 9 | `/api/stats/` | GET | Statistiques dashboard | `Stats` |
| 10 | `/api/auth/login/` | POST | Authentification | `{token, user}` |
| 11 | `/api/categories/` | GET | Liste des catégories | `[String]` |
| 12 | *(futur)* `/api/orders/` | POST | Création commande | `Order` |

---

## 18.5 Helper `_load_json()` — lecture fichier sécurisée

```python
import json
import os
from django.http import JsonResponse

def _load_json(filename):
    """Charge un fichier JSON depuis data/ avec gestion d'erreur."""
    base_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    filepath = os.path.join(base_dir, 'data', filename)
    
    if not os.path.exists(filepath):
        return JsonResponse({'error': f'Fichier {filename} introuvable'}, status=500)
    
    try:
        with open(filepath, 'r', encoding='utf-8') as f:
            return json.load(f)
    except json.JSONDecodeError:
        return JsonResponse({'error': f'Erreur de parsing {filename}'}, status=500)
```

### Utilisation

```python
def product_list(request):
    data = _load_json('produits.json')
    if isinstance(data, JsonResponse):  # Cas d'erreur
        return data
    return JsonResponse(data, safe=False)
```

---

## 18.6 Gestion des erreurs (404, 405)

### 404 — Ressource non trouvée

```python
def product_detail(request, product_id):
    products = _load_json('produits.json')
    if isinstance(products, JsonResponse):
        return products
    
    product = next((p for p in products if p['id'] == product_id), None)
    if product is None:
        return JsonResponse({'error': 'Produit introuvable'}, status=404)
    return JsonResponse(product)
```

### 405 — Méthode non autorisée

```python
from django.views.decorators.http import require_GET

@require_GET   # Retourne 405 automatiquement pour POST/PUT/DELETE
def product_list(request):
    ...
```

### Sécurité supplémentaire

```python
from django.views.decorators.csrf import csrf_exempt

@csrf_exempt   # Nécessaire pour les appels API sans CSRF token
@require_GET
def product_list(request):
    ...
```

---

## 18.7 Sécurité (CSRF exempt, CORS)

### CSRF Exempt

Tous les endpoints GET sont `@csrf_exempt` car ils sont en lecture seule. Les endpoints POST (futurs) utiliseront des tokens CSRF ou JWT.

### CORS

```python
# settings.py
INSTALLED_APPS = [
    'corsheaders',
    'api',
]

MIDDLEWARE = [
    'corsheaders.middleware.CorsMiddleware',
    ...
]

CORS_ORIGIN_ALLOW_ALL = True  # MVP seulement
```

> **Note** : `CORS_ORIGIN_ALLOW_ALL = True` est acceptable pour le MVP de démonstration. En production, il faudra restreindre aux domaines autorisés.

---

## 18.8 Dépendances (requirements.txt)

```
django>=5.0,<6.0
django-cors-headers>=4.0,<5.0
djangorestframework>=3.15,<4.0   # Pour Phase 1
```

---

## 18.9 Évolution vers PostgreSQL + DRF viewsets

### Plan de migration

```
MVP                  Phase 1
─────────            ────────────────
JSON files           PostgreSQL
Fonctions vues       DRF ViewSets / ModelViewSets
CSRF exempt          JWT Authentication
GET only             GET + POST + PUT + PATCH + DELETE
CORS tout ouvert     CORS restreint
Pas de DB            Migration Django
```

### Architecture cible (Phase 1)

```python
# views.py → viewsets.py
class ProductViewSet(viewsets.ModelViewSet):
    queryset = Product.objects.all()
    serializer_class = ProductSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, SearchFilter]
    filterset_fields = ['category', 'provider']
    search_fields = ['name', 'description']
```

---

#### Décisions Produit

1. **Le backend Django existe mais l'application ne l'utilise pas dans le MVP** : cette décision permet de développer Flutter et Django en parallèle sans dépendance.
2. **12 endpoints en GET uniquement** : suffisant pour valider le concept et tester l'API. Les POST viendront en Phase 1.

#### Décisions Techniques

1. **`@require_GET` + `@csrf_exempt`** : solution pragmatique pour un MVP en lecture seule.
2. **`_load_json()` avec gestion d'erreur** : évite les crashs serveur sur un fichier JSON corrompu.
3. **Pas de base de données dans le MVP** : Django lit les mêmes fichiers JSON que Flutter. Élimine la complexité de la migration de schéma.
4. **Django admin retiré** : élimine l'erreur `admin.E403` qui bloquait le démarrage. L'admin sera réintégré quand PostgreSQL sera en place.

#### Points restant à définir

- Ordre de priorité des endpoints POST à implémenter en Phase 1 (commande d'abord ? login ensuite ?)
- Faut-il utiliser Django REST Framework `viewsets` dès la Phase 1 ou garder les fonctions vues ?
- Tests unitaires Django : `pytest-django` ou `unittest` ?

#### Recommandations

1. **Migrer vers DRF viewsets dès la Phase 1** : moins de code, meilleure structure, et la documentation automatique (swagger) est incluse.
2. **Ajouter `django-filter`** pour permettre aux clients Flutter de filtrer (ex: `/api/products/?category=alimentaire`).
3. **Préparer la base PostgreSQL dès le début de la Phase 1** : ne pas attendre d'avoir 100 endpoints pour migrer.

---

# 19. Communication API

## 19.1 Contrat d'interface

Le contrat d'interface entre Flutter et Django est défini par :

1. **Les endpoints** (URL + méthode HTTP)
2. **Les formats JSON** (clés, types, structure)
3. **Les codes HTTP** (200, 201, 400, 404, 405)
4. **Les formats d'erreur** (toujours `{"error": "message"}`)

### Principe

> Le contrat est établi par les modèles Dart (`models/`) et les fichiers JSON (`data/`). Django expose exactement les mêmes données que les fichiers JSON.

---

## 19.2 Formats de requête / réponse

### Requête GET

```
GET /api/products/?category=alimentaire
Accept: application/json
Authorization: Bearer <token> (futur)
```

### Réponse succès (200)

```json
[
  {
    "id": 1,
    "nom": "Riz parfumé Long Grain - sac 25 kg",
    "prix": 15000,
    "categorie": "Alimentaire & Épicerie",
    "stock": 45,
    "note": 4.5,
    "fournisseur_id": 1,
    "est_bio": false,
    "image": "assets/images/riz.jpg",
    "description": "Riz de haute qualité...",
    "minimum": "sac de 25 kg",
    "origine": "Bouaké, Côte d'Ivoire"
  }
]
```

### Réponse erreur

```json
// 404
{"error": "Produit introuvable"}

// 405
{"error": "Method Not Allowed"}

// 500
{"error": "Erreur de parsing produits.json"}
```

---

## 19.3 Codes HTTP utilisés

| Code | Signification | Usage |
|---|---|---|
| **200** | OK | GET réussi |
| **201** | Created | POST réussi (futur) |
| **400** | Bad Request | Données invalides |
| **404** | Not Found | Ressource introuvable |
| **405** | Method Not Allowed | Mauvaise méthode HTTP |
| **500** | Internal Server Error | Erreur serveur / fichier JSON |

---

## 19.4 Gestion des erreurs API

### Côté Flutter

```dart
Future<List<Product>> getProducts() async {
  try {
    final response = await http.get(Uri.parse('$baseUrl/products/'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw ApiException(response.statusCode, response.body);
    }
  } catch (e) {
    debugPrint('API Error: $e');
    return []; // Fallback silencieux
  }
}
```

### Côté Django

```python
# Toujours retourner {"error": "message"} pour les erreurs
# Utiliser le bon code HTTP
def product_detail(request, product_id):
    ...
    if product is None:
        return JsonResponse({'error': 'Produit introuvable'}, status=404)
```

---

## 19.5 Tableau complet des endpoints

| # | Endpoint | Méthode | Paramètres | Retour | Code |
|---|---|---|---|---|---|
| 1 | `/api/products/` | GET | `?category=` (opt.) | `[Product]` | 200 |
| 2 | `/api/products/<id>/` | GET | — | `Product` | 200 / 404 |
| 3 | `/api/providers/` | GET | — | `[Provider]` | 200 |
| 4 | `/api/providers/<id>/` | GET | — | `Provider` | 200 / 404 |
| 5 | `/api/orders/` | GET | — | `[Order]` | 200 |
| 6 | `/api/orders/<id>/` | GET | — | `Order` | 200 / 404 |
| 7 | `/api/carriers/` | GET | — | `[Carrier]` | 200 |
| 8 | `/api/subscriptions/` | GET | — | `[Subscription]` | 200 |
| 9 | `/api/stats/` | GET | — | `Stats` | 200 |
| 10 | `/api/auth/login/` | POST | `phone`, `otp` | `{token, user}` | 200 / 400 |
| 11 | `/api/categories/` | GET | — | `[String]` | 200 |

---

## 19.6 Exemples d'appels (curl / Postman)

```bash
# Liste des produits
curl http://localhost:8000/api/products/

# Détail d'un produit
curl http://localhost:8000/api/products/1/

# Liste des fournisseurs
curl http://localhost:8000/api/providers/

# Connexion (POST)
curl -X POST http://localhost:8000/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{"phone": "+2250101020304", "otp": "123456"}'

# Liste des commandes
curl http://localhost:8000/api/orders/

# Statistiques
curl http://localhost:8000/api/stats/
```

---

## 19.7 Futur : authentification JWT

### Architecture cible (Phase 1)

```python
# settings.py
REST_FRAMEWORK = {
    'DEFAULT_AUTHENTICATION_CLASSES': (
        'rest_framework_simplejwt.authentication.JWTAuthentication',
    ),
    'DEFAULT_PERMISSION_CLASSES': (
        'rest_framework.permissions.IsAuthenticated',
    ),
}

# URLs
from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView
urlpatterns += [
    path('api/token/', TokenObtainPairView.as_view()),
    path('api/token/refresh/', TokenRefreshView.as_view()),
]
```

### Flux JWT

```
1. POST /api/auth/login/  →  {phone, otp}
2. → Retourne {access_token, refresh_token, user}
3. GET /api/products/     →  Authorization: Bearer <access_token>
4. → Retourne les données
5. Quand le token expire (15 min) :
   POST /api/token/refresh/  →  {refresh_token}
   → Retourne un nouveau access_token
```

---

#### Décisions Produit

1. **Le contrat d'interface est défini par les données (JSON / modèles)** plutôt que par un document séparé — assure que la doc est toujours synchronisée avec le code.
2. **Les erreurs sont toujours en JSON avec une clé `error`** : standardisation qui facilite le traitement côté Flutter.

#### Décisions Techniques

1. **`http` package plutôt que `dio` dans le MVP** : plus simple, moins de dépendances, suffisant pour des GET. On passera à `dio` en Phase 1 pour les intercepteurs JWT.
2. **JWT prévu dès la Phase 1** : `simplejwt` est la lib standard pour DRF. Période de validité : 15 min pour l'access token, 7 jours pour le refresh token.

#### Points restant à définir

- Gestion du refresh token côté Flutter : stockage sécurisé (flutter_secure_storage) ?
- Doit-on implémenter un rate limiting dès la Phase 1 ?
- Faut-il une documentation Swagger/OpenAPI automatique ?

#### Recommandations

1. **Utiliser `dio` avec des intercepteurs** en Phase 1 pour gérer automatiquement le refresh token (sans devoir le faire manuellement pour chaque appel).
2. **Ajouter `drf-spectacular`** pour générer la doc OpenAPI automatiquement — utilisable par tous les développeurs et par Flutter (via `openapi_generator`).
3. **Tester tous les endpoints en échec** (404, 400, 500) en plus des succès — les cas d'erreur sont souvent oubliés.

---

# 20. Structure des Données

## 20.1 Format JSON (MVP)

Toutes les données du MVP sont stockées dans des fichiers JSON. Chaque fichier correspond à une entité principale.

### Principe

- **Un fichier = une entité**
- **Les relations se font par ID** (ex: `fournisseur_id` dans `produits.json`)
- **Extra keys ignorées** : les modèles Dart utilisent `??` pour les champs optionnels

---

## 20.2 Versions Futures (PostgreSQL)

### Schéma cible (Phase 1)

```sql
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prix INTEGER NOT NULL,  -- FCFA, pas de centimes
    categorie VARCHAR(100) NOT NULL,
    stock INTEGER DEFAULT 0,
    note DECIMAL(2,1) DEFAULT 0.0,
    fournisseur_id INTEGER REFERENCES providers(id),
    est_bio BOOLEAN DEFAULT FALSE,
    image VARCHAR(255),
    description TEXT,
    minimum VARCHAR(100),
    origine VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE providers (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    pays VARCHAR(100),
    ville VARCHAR(100),
    telephone VARCHAR(50),
    note DECIMAL(2,1) DEFAULT 0.0,
    categories JSONB,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    reference VARCHAR(20) UNIQUE NOT NULL,
    statut VARCHAR(50) NOT NULL DEFAULT 'commandePassee',
    statut_escrow VARCHAR(50) NOT NULL DEFAULT 'paiementBloque',
    total INTEGER NOT NULL,
    pays_acheteur VARCHAR(100),
    pays_fournisseur VARCHAR(100),
    transporteur_id INTEGER REFERENCES carriers(id),
    acheteur_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT NOW()
);

-- Tables de jonction
CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantite INTEGER NOT NULL,
    prix_unitaire INTEGER NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
```

---

## 20.3 Schémas détaillés de chaque entité

### Product (produits.json)

```json
{
  "id": 1,
  "nom": "Riz parfumé Long Grain - sac 25 kg",
  "prix": 15000,
  "categorie": "Alimentaire & Épicerie",
  "stock": 45,
  "note": 4.5,
  "fournisseur_id": 1,
  "est_bio": false,
  "image": "assets/images/riz.jpg",
  "description": "Riz de haute qualité...",
  "minimum": "sac de 25 kg",
  "origine": "Bouaké, Côte d'Ivoire"
}
```

### Provider (fournisseurs.json)

```json
{
  "id": 1,
  "nom": "Fermes de l'Indénié",
  "pays": "Côte d'Ivoire",
  "ville": "Bouaké",
  "telephone": "+225 07 01 02 03 04",
  "note": 4.5,
  "categories": ["Alimentaire & Épicerie"],
  "produits": [1, 2, 3]
}
```

### Order (commandes.json)

```json
{
  "id": 1,
  "reference": "CMD-2024-001",
  "articles": [
    {"produit_id": 1, "quantite": 5, "prix_unitaire": 15000},
    {"produit_id": 3, "quantite": 10, "prix_unitaire": 7500}
  ],
  "statut": "livree",
  "statut_escrow": "paiementLibere",
  "total": 142500,
  "pays_acheteur": "Côte d'Ivoire",
  "pays_fournisseur": "Côte d'Ivoire",
  "transporteur_id": 1,
  "date_commande": "2024-12-10T08:30:00"
}
```

### Carrier (transporteurs.json)

```json
{
  "id": 1,
  "nom": "Koné Transport",
  "telephone": "+225 07 00 00 00 01",
  "trajet": "Côte d'Ivoire → Ghana → Mali",
  "tarif": 12500,
  "note": 4.2,
  "zone": "CI, GH, ML",
  "itineraire": [
    {"lat": 7.6900, "lng": -5.0300, "ville": "Bouaké"},
    {"lat": 6.6500, "lng": -1.6200, "ville": "Kumasi"},
    {"lat": 5.5600, "lng": -0.2000, "ville": "Accra"},
    {"lat": 12.3700, "lng": -1.5300, "ville": "Ouagadougou"},
    {"lat": 12.6500, "lng": -8.0000, "ville": "Bamako"}
  ]
}
```

### Subscription (abonnements.json)

```json
{
  "id": 1,
  "nom": "Transporteur Mensuel",
  "prix": 15000,
  "duree": "Mensuel",
  "description": "Accès aux missions de transport",
  "avantages": ["Accès aux missions", "Paiement garanti", "Support prioritaire"]
}
```

### Stats (statistiques.json)

```json
{
  "total_commandes": 15,
  "revenus": 45000,
  "fournisseurs_actifs": 4,
  "commandes_mois": [10, 12, 8, 15, 11, 15],
  "produits_populaires": [
    {"id": 2, "nom": "Poulet congelé", "ventes": 45},
    {"id": 1, "nom": "Riz parfumé", "ventes": 38}
  ]
}
```

---

## 20.4 Contraintes d'intégrité référentielle

| Source | Champ | Cible | Type | Cardinalité |
|---|---|---|---|---|
| Product | `fournisseur_id` | Provider.id | Requis | N → 1 |
| Order | `articles[].produit_id` | Product.id | Requis | N → N |
| Order | `transporteur_id` | Carrier.id | Optionnel | N → 1 |
| Provider | `produits[]` | Product.id | Optionnel | 1 → N |
| Stats | `produits_populaires[].id` | Product.id | Requis | N → 1 |

---

## 20.5 Validation des données

### Validation Dart (dans les constructeurs)

```dart
Product({
  required this.id,
  required this.nom,
  required this.prix,
  required this.categorie,
  this.stock = 0,
  this.note = 0.0,
  required this.fournisseurId,
  this.estBio = false,
  this.image,
  this.description,
  this.minimum,
  this.origine,
}) : assert(id > 0),
     assert(prix >= 0),
     assert(stock >= 0),
     assert(note >= 0.0 && note <= 5.0);
```

### Validation JSON (future)

- **Schéma JSON** : valider la structure et les types des fichiers JSON
- **Script de validation** : vérifier les clés étrangères avant chaque démo
- **Tests automatisés** : s'assurer que les données de test sont toujours valides

---

#### Décisions Produit

1. **Les champs JSON sont volontairement plats** (pas de nested objects complexes) : facilite la lecture, le débogage, et la migration future vers PostgreSQL.
2. **`prix` en entier (pas de décimales)** : le FCFA n'a pas de centimes. Un prix en FCFA est toujours un entier.
3. **Les IDs sont des entiers séquentiels** : pas d'UUID dans le MVP. Les UUID seront introduits en Phase 1 pour éviter les collisions en environnement distribué.

#### Décisions Techniques

1. **`minimim` stocké comme string** ("sac de 25 kg", "carton de 50 pièces") plutôt qu'un entier + unité — flexible pour le MVP, mais à normaliser en V2.
2. **`itineraire` stocké comme liste d'objets `{lat, lng, ville}`** : directement utilisable par FlutterMap pour tracer les polylignes et placer les marqueurs.
3. **`statistiques.json` est un objet unique** (pas une liste) : c'est un agrégat calculé, pas une collection.

#### Points restant à définir

- Faut-il un champ `images` (plusieurs photos) au lieu de `image` (une seule) ?
- Ajouter `unite_mesure` (kg, pièce, carton, sac) comme champ séparé ?
- Les timestamps doivent-ils être en ISO 8601 ou Unix timestamp ?

#### Recommandations

1. **Normaliser l'unité de mesure** en Phase 1 : créer un champ `unite` (kg, pièce) et `quantite_par_unite` (25, 50) à côté de `minimum`.
2. **Ajouter de la documentation JSON Schema** (`schema.json`) pour chaque fichier — permettra la validation automatique.
3. **Préparer les migrations Django** dès la conception des modèles Dart (mêmes champs, mêmes types, mêmes contraintes).

---

# 21. Entités Principales

## 21.1 Product (22 produits, 7 catégories)

### Répartition par catégorie

| Catégorie | Type | Nombre | % |
|---|---|---|---|
| Alimentaire & Épicerie | Food | 6 | 27% |
| Produits Frais | Food | 2 | 9% |
| Textile & Vêtements | Non-food | 3 | 14% |
| Électronique & Électroménager | Non-food | 3 | 14% |
| Cosmétiques & Hygiène | Non-food | 3 | 14% |
| Matériaux de construction | Non-food | 3 | 14% |
| Pièces automobiles | Non-food | 2 | 9% |
| **Total** | **63% non-food** | **22** | **100%** |

### Détail des produits

| ID | Nom | Prix | Catégorie | Fournisseur |
|---|---|---|---|---|
| 1 | Riz parfumé Long Grain — sac 25 kg | 15 000 | Alimentaire | Fermes de l'Indénié |
| 2 | Poulet congelé — carton de 10 kg | 22 500 | Alimentaire | Distribution Koffi |
| 3 | Huile Palma — bidon de 20 L | 17 000 | Alimentaire | Distribution Koffi |
| 4 | Tomate concentrée — carton 24x500g | 12 000 | Alimentaire | Distribution Koffi |
| 5 | T-shirts unis coton — carton de 50 | 75 000 | Textile | TexAfrique Ghana |
| 6 | Pagne wax — rouleau de 6 yards | 9 500 | Textile | TexAfrique Ghana |
| 7 | Sacs de jute — lot de 100 | 15 000 | Textile | Distribution Koffi |
| 8 | Chargeur universel — boîte de 50 | 37 500 | Électronique | ElectroWest Nigeria |
| 9 | Câble HDMI 3m — lot de 20 | 30 000 | Électronique | ElectroWest Nigeria |
| 10 | Ventilateur sur pied — carton de 6 | 72 000 | Électronique | ElectroWest Nigeria |
| 11 | Savon liquide — carton 12x1L | 18 000 | Cosmétiques | Alizé Cosmétiques CI |
| 12 | Crème hydratante — lot de 24 | 28 800 | Cosmétiques | Alizé Cosmétiques CI |
| 13 | Gel douche — carton 12x750ml | 21 600 | Cosmétiques | Alizé Cosmétiques CI |
| 14 | Ciment — palette de 50 sacs | 175 000 | Construction | BTP Togo Supply |
| 15 | Tôle ondulée — lot de 20 plaques | 90 000 | Construction | BTP Togo Supply |
| 16 | Peinture murale — seau de 10L | 22 500 | Construction | BTP Togo Supply |
| 17 | Filtre à huile — boîte de 20 | 30 000 | Auto | AutoParts Bénin |
| 18 | Bougie d'allumage — lot de 50 | 42 500 | Auto | AutoParts Bénin |
| 19 | Igname fraîche — sac de 50 kg | 12 000 | Produits Frais | Fermes de l'Indénié |
| 20 | Banane plantain — régime de 25 kg | 8 500 | Produits Frais | Fermes de l'Indénié |
| 21 | Sucre cristallisé — sac de 50 kg | 28 000 | Alimentaire | Distribution Koffi |
| 22 | Oeufs — plateau de 30 unités | 3 500 | Alimentaire | Fermes de l'Indénié |

---

## 21.2 Provider (11 fournisseurs, 6 pays)

| ID | Nom | Pays | Ville | Catégories |
|---|---|---|---|---|
| 1 | Fermes de l'Indénié | Côte d'Ivoire | Bouaké | Alimentaire, Produits Frais |
| 2 | Distribution Koffi | Côte d'Ivoire | Abidjan | Alimentaire, Textile |
| 3 | TransLogistics CI | Côte d'Ivoire | Abidjan | Logistique |
| 4 | Le Marché du Sud | Côte d'Ivoire | Abidjan | Alimentaire |
| 5 | Ghana Fresh Distributors | Ghana | Accra | Alimentaire |
| 6 | Export Agri Ghana | Ghana | Kumasi | Alimentaire |
| 7 | TexAfrique Ghana | Ghana | Accra | Textile |
| 8 | ElectroWest Nigeria | Nigeria | Lagos | Électronique |
| 9 | Alizé Cosmétiques CI | Côte d'Ivoire | Abidjan | Cosmétiques |
| 10 | BTP Togo Supply | Togo | Lomé | Construction |
| 11 | AutoParts Bénin | Bénin | Cotonou | Pièces Auto |

---

## 21.3 Order (6 commandes, 67% transfrontalier)

| Réf | Acheteur | Fournisseur | Pays A | Pays F | Transfrontalier | Statut | Escrow |
|---|---|---|---|---|---|---|---|
| CMD-001 | Abidjan | Fermes de l'Indénié | CI | CI | ✗ | Livrée | Libéré |
| CMD-002 | Accra | Fermes de l'Indénié | GH | CI | ✓ | Expédiée | Expédié |
| CMD-003 | Abidjan | TexAfrique Ghana | CI | GH | ✓ | En prépa | Bloqué |
| CMD-004 | Lagos | Fermes de l'Indénié | NG | CI | ✓ | Passée | Bloqué |
| CMD-005 | Lomé | ElectroWest Nigeria | TG | NG | ✓ | Livrée | Libéré |
| CMD-006 | Abidjan | Distribution Koffi | CI | CI | ✗ | Livrée | Libéré |

---

## 21.4 Carrier (3 transporteurs, routes CI → pays voisins)

| ID | Nom | Trajet | Tarif | Note |
|---|---|---|---|---|
| 1 | Koné Transport | Côte d'Ivoire → Ghana → Mali | 12 500 | 4.2 |
| 2 | Express Bénin Logistic | Côte d'Ivoire → Togo → Bénin | 15 000 | 4.0 |
| 3 | TransCI | Côte d'Ivoire → Burkina → Niger | 14 000 | 4.5 |

---

## 21.5 Subscription (2 formules transporteur)

| ID | Nom | Prix | Durée |
|---|---|---|---|
| 1 | Transporteur Mensuel | 15 000 FCFA | 30 jours |
| 2 | Transporteur Annuel | 150 000 FCFA | 365 jours |

---

## 21.6 Stats (agrégats dashboard)

```json
{
  "total_commandes": 15,
  "revenus": 45000,
  "fournisseurs_actifs": 4,
  "commandes_mois": [10, 12, 8, 15, 11, 15]
}
```

---

## 21.7 User (modèle mocké avec rôles multiples)

```dart
// AuthProvider (pas de modèle User séparé dans le MVP)
class AuthProvider {
  String _phone = '+225 01 01 02 03 04';
  int? _userId = 1;
  List<String> _roles = ['acheteur', 'fournisseur', 'admin'];
  String _roleActif = 'acheteur';
}
```

---

#### Décisions Produit

1. **63% non-food** : démontre que SIRA n'est pas qu'une plateforme alimentaire. Les catégories non-food (textile, électronique, construction, auto) ont des marges plus élevées et des fréquences d'achat plus régulières.
2. **11 fournisseurs dans 6 pays** : chaque pays d'Afrique de l'Ouest francophone et anglophone est représenté, montrant la dimension régionale de la plateforme.

#### Décisions Techniques

1. **Provider 3 et 4 sont des coquilles vides** (TransLogistics CI, Le Marché du Sud) : ils existent dans les données pour la complétude mais n'ont pas de produits associés. Utiles pour démontrer la gestion des fournisseurs sans produits dans le dashboard admin.
2. **Les carriers ont des itinéraires avec coordonnées** (lat, lng) directement utilisables par FlutterMap. Pas de géocodage nécessaire.

#### Points restant à définir

- Faut-il ajouter un fournisseur au Sénégal (pour couvrir les 6 pays) ?
- Les IDs 3 et 4 (TransLogistics, Marché du Sud) : faut-il leur ajouter des produits ou les retirer ?
- Faut-il un fournisseur "SIRA Admin" (produits génériques) ?

#### Recommandations

1. **Ajouter au moins 1 produit aux fournisseurs 3 et 4** pour qu'ils aient du contenu dans le catalogue et le dashboard.
2. **Vérifier que chaque pays a au moins 1 commande** (actuellement Sénégal 0) pour une couverture démo complète.
3. **Ajouter un fournisseur malien** (corridor Bamako) en Phase 1.

---

# 22. Relations Entre les Entités

## 22.1 Diagramme relationnel ASCII

```
┌─────────────────┐       ┌──────────────────┐
│     PROVIDER    │       │      PRODUCT     │
│─────────────────│       │──────────────────│
│ id (PK)         │──┐    │ id (PK)          │
│ nom             │  │    │ nom              │
│ pays            │  │    │ prix             │
│ ville           │  │    │ categorie        │
│ telephone       │  │    │ stock            │
│ note            │  │    │ fournisseur_id ──┤ (FK → Provider.id)
│ produits[]      │  └───►│ est_bio          │
└─────────────────┘       │ image            │
         │                 │ description      │
         │                 │ minimum          │
         │                 │ origine          │
         │                 └────────┬─────────┘
         │                          │
         │    ┌─────────────────────┴──────────────────┐
         │    │               ORDER                    │
         │    │────────────────────────────────────────│
         │    │ id (PK)                                │
         │    │ reference                               │
         │    │ articles[] ──── (produit_id, quantite,  │
         │    │                 prix_unitaire)          │
         │    │ statut                                  │
         │    │ statut_escrow                           │
         │    │ total                                   │
         │    │ pays_acheteur                           │
         │    │ pays_fournisseur                        │
         │    │ transporteur_id ─┐                      │
         │    └──────────────────┼──────────────────────┘
         │                       │
         │    ┌──────────────────┴──────────┐
         │    │          CARRIER            │
         │    │────────────────────────────│
         │    │ id (PK)                     │
         │    │ nom                         │
         │    │ telephone                   │
         └────┤ trajet                      │
              │ tarif                       │
              │ itineraire[]                │
              └─────────────────────────────┘

┌──────────────────────────────────┐
│           STATS                  │
│──────────────────────────────────│
│ total_commandes                  │
│ revenus                          │
│ fournisseurs_actifs              │
│ commandes_mois[]                 │
│ produits_populaires[].id ────────┤ (FK → Product.id)
└──────────────────────────────────┘
```

---

## 22.2 Product → Provider (N:1)

| Cardinalité | Un produit appartient à **un seul** fournisseur |
|---|---|
| | Un fournisseur peut avoir **plusieurs** produits |
| **Clé étrangère** | `Product.fournisseur_id` → `Provider.id` |
| **Contrainte** | `fournisseur_id` obligatoire (pas de produit orphelin) |
| **Exemple** | Product.id=1 (`fournisseur_id=1`) → Provider.id=1 ("Fermes de l'Indénié") |

---

## 22.3 Order → Product (N:M via articles)

| Cardinalité | Une commande contient **plusieurs** produits via `articles[]` |
|---|---|
| | Un produit peut apparaître dans **plusieurs** commandes |
| **Structure** | `articles[]` contient `{produit_id, quantite, prix_unitaire}` |
| **Clé étrangère** | `Order.articles[].produit_id` → `Product.id` |
| **Exemple** | CMD-001 contient `{produit_id: 1, quantite: 5, prix: 15000}` et `{produit_id: 3, quantite: 10, prix: 7500}` |

---

## 22.4 Order → Carrier (N:1)

| Cardinalité | Une commande est associée à **un seul** transporteur |
|---|---|
| | Un transporteur peut gérer **plusieurs** commandes |
| **Clé étrangère** | `Order.transporteur_id` → `Carrier.id` |
| **Contrainte** | `transporteur_id` optionnel (null si pas encore assigné) |
| **Exemple** | CMD-002 (`transporteur_id=1`) → Carrier.id=1 ("Koné Transport") |

---

## 22.5 Order → StatutEscrow (1:1)

| Cardinalité | Une commande a **exactement un** statut escrow |
|---|---|
| **Type** | Enum `StatutEscrow` stocké comme String dans `statut_escrow` |
| **Valeurs** | `paiementBloque`, `fournisseurAExpedie`, `paiementLibere` |
| **Transition** | Séquentielle et irréversible (pas de retour en arrière) |

---

## 22.6 User → Roles (N:M via `_roles`)

| Cardinalité | Un utilisateur peut avoir **plusieurs** rôles |
|---|---|
| | Un rôle peut être attribué à **plusieurs** utilisateurs |
| **Stockage** | `AuthProvider._roles: List<String>` |
| **Rôle actif** | `AuthProvider._roleActif: String` (un seul à la fois) |
| **Valeurs** | `'acheteur'`, `'fournisseur'`, `'admin'` |

---

## 22.7 Tableau des cardinalités

| Relation | Type | Source → Cible | Nullable |
|---|---|---|---|
| Product → Provider | N:1 | `fournisseur_id` → `id` | Non |
| Order → Product | N:M | `articles[].produit_id` → `id` | Non |
| Order → Carrier | N:1 | `transporteur_id` → `id` | Oui |
| Provider → Product | 1:N | `produits[]` → `fournisseur_id` | Oui |
| Stats → Product | N:1 | `produits_populaires[].id` → `id` | Non |

---

#### Décisions Produit

1. **Les relations sont délibérément simples** (pas de tables de jonction complexes dans le MVP). La simplicité du modèle de données permet une évolution rapide.
2. **Le modèle User est minimal** (juste `_userId` et `_roles`). Pas de profil détaillé, pas d'adresse, pas de préférences — ce sera ajouté en Phase 1.

#### Décisions Techniques

1. **Articles stockés comme liste d'objets dans Order** plutôt que table de jonction séparée : pragmatique pour le JSON, et en PostgreSQL ce sera une vraie table `order_items`.
2. **Les `produits[]` dans Provider sont redondants** (on peut déduire la liste via `fournisseur_id` dans Product). C'est une dénormalisation volontaire pour faciliter les requêtes.
3. **`transporteur_id` nullable** : pragmatique, car au moment de la commande, le transporteur n'est pas toujours attribué.

#### Points restant à définir

- Faut-il une entité `Address` (adresse de livraison) distincte de `User` ?
- Faut-il une table `Category` séparée (vs champ texte dans Product) ?
- Les `articles[].prix_unitaire` gèlent le prix au moment de la commande — bonne pratique, mais quid des remises ?

#### Recommandations

1. **Ajouter une table `Category` en Phase 1** (avec `id`, `nom`, `icone`, `couleur`) pour normaliser les catégories.
2. **Ajouter `created_at` et `updated_at`** sur toutes les entités dès la Phase 1 (même en JSON) pour le suivi.
3. **Ajouter un champ `status`** (actif/inactif) sur Provider pour permettre la désactivation sans supprimer.

---

# 23. Sécurité

## 23.1 Périmètre actuel (démo, pas de données réelles)

> **Le MVP de SIRA ne contient aucune donnée réelle.** Toutes les transactions sont simulées, les utilisateurs sont mockés, et les paiements sont fictifs.

### Implications

| Risque | Niveau MVP | Niveau production |
|---|---|---|
| Vol de données | Aucun (données mockées) | Critique |
| Fraude | Aucun (pas de transactions réelles) | Critique |
| Injection | Faible (JSON en lecture seule) | Élevé |
| XSS | Faible (pas de saisie utilisateur) | Moyen |

---

## 23.2 Gestion des tokens (mockés)

### MVP

```dart
// AuthProvider MVP
Future<void> login(String phone) async {
  // OTP simulé : toujours valide
  // Token simulé : pas de vérification
  _isLoggedIn = true;
  notifyListeners();
}
```

### Production (Phase 1)

- **JWT** : access token (15 min) + refresh token (7 jours)
- **Stockage** : `flutter_secure_storage` (côté Flutter) ou `httpOnly` cookie (côté navigateur)
- **Rotation** : refresh automatique avant expiration

---

## 23.3 Protection CSRF

### MVP

```python
@csrf_exempt  # Désactivé pour le MVP
@require_GET
def product_list(request):
    ...
```

**Le CSRF est désactivé dans le MVP** car :
- Tous les endpoints sont en GET (lecture seule)
- Aucune session utilisateur n'est modifiée
- Les endpoints POST seront sécurisés en Phase 1

### Production

```python
# Phase 1 — avec JWT, plus besoin de CSRF pour l'API
REST_FRAMEWORK = {
    'DEFAULT_AUTHENTICATION_CLASSES': (
        'rest_framework_simplejwt.authentication.JWTAuthentication',
    ),
}
```

---

## 23.4 CORS (configuration permissive)

### MVP

```python
CORS_ORIGIN_ALLOW_ALL = True  # Tous les domaines acceptés
```

**CORS ouvert pour le MVP** car :
- L'application Flutter est en mode offline (`_useRealApi = false`)
- Le serveur Django est utilisé uniquement pour les tests API
- En Phase 1, on restreindra aux domaines connus

### Production (cible)

```python
CORS_ALLOWED_ORIGINS = [
    'https://app.sira.ci',
    'https://api.sira.ci',
    'capacitor://localhost',  # Pour iOS
]
```

---

## 23.5 Sécurité des endpoints GET (méthodes restreintes)

```python
from django.views.decorators.http import require_GET

@require_GET  # Bloque automatiquement POST, PUT, DELETE, PATCH
def product_list(request):
    ...
```

**Avantage** : un attaquant ne peut pas modifier les données via un endpoint GET (même en oubliant `csrf_exempt`).

---

## 23.6 Futures couches : JWT, HTTPS, rate limiting

| Couche | Phase | Protection |
|---|---|---|
| **HTTPS** | Phase 1 | Chiffrement des échanges |
| **JWT** | Phase 1 | Authentification sans état |
| **Rate limiting** | Phase 1 | Protection contre le brute-force |
| **CORS restreint** | Phase 1 | Domaines autorisés uniquement |
| **Validation entrée** | Phase 1 | Prévention injection |
| **Audit logs** | Phase 2 | Traçabilité des actions admin |
| **2FA** | Phase 3 | Sécurité des comptes fournisseurs |

---

## 23.7 Données sensibles : clé API, base de données

### Ce qui est sensible

- **SECRET_KEY** Django
- **Clé API** Mobile Money (Orange, MTN, Wave) — Phase 1
- **Clé API** SMS OTP (Twilio)
- **Mot de passe base de données** — Phase 1
- **Tokens JWT** des utilisateurs

### Gestion des secrets

```python
# Ne JAMAIS coder en dur les secrets
# Utiliser des variables d'environnement

import os

SECRET_KEY = os.environ.get('DJANGO_SECRET_KEY')
DB_PASSWORD = os.environ.get('DB_PASSWORD')
API_KEY_MOMO = os.environ.get('API_KEY_ORANGE_MONEY')
```

### Fichiers exclus du versionnement

```
# .gitignore
.env
*.env.local
*.pem
*.key
credentials.json
service-account.json
```

---

#### Décisions Produit

1. **La sécurité est volontairement minimale dans le MVP** : le produit n'est pas en production, ne contient pas de données réelles, et ne traite pas de paiements. Ajouter de la sécurité complexe maintenant ralentirait le développement sans bénéfice.
2. **Les futures couches de sécurité (23.6) sont planifiées par phase** : on ajoute la sécurité au même rythme que les fonctionnalités sensibles.

#### Décisions Techniques

1. **`@csrf_exempt` pour les endpoints GET** : pragmatique, car GET est idempotent et sans effet de bord.
2. **`@require_GET` comme bouclier** : même si CSRF est désactivé, un endpoint GET ne peut pas modifier de données.
3. **Variables d'environnement** pour tous les secrets : pas de fichier `.env` commité, pas de secrets dans le code.

#### Points restant à définir

- Procédure de rotation des clés API : fréquence ? Automatisée ?
- Qui a accès aux secrets en production ? (1 password manager d'équipe ?)
- Faut-il un Vault (HashiCorp) ou GitHub Secrets suffit pour la Phase 1 ?

#### Recommandations

1. **Mettre en place HTTPS dès le premier déploiement public** (Let's Encrypt, gratuit).
2. **Activer le rate limiting** (Django `django-ratelimit`) sur l'endpoint login dès la Phase 1.
3. **Réaliser un audit de sécurité** avant la Phase 2 (paiements réels) — faire appel à un expert.

---

# 24. Gestion des Permissions

## 24.1 Rôles et accès

Chaque rôle donne accès à un ensemble spécifique de fonctionnalités :

| Fonctionnalité | Acheteur | Fournisseur | Admin |
|---|---|---|---|
| Voir le catalogue | ✓ | ✓ | ✓ |
| Rechercher | ✓ | ✓ | ✓ |
| Ajouter au panier | ✓ | — | ✓ |
| Passer commande | ✓ | — | ✓ |
| Voir ses commandes | ✓ | ✓ | ✓ (toutes) |
| Gérer son catalogue | — | ✓ | — |
| Voir dashboard fournisseur | — | ✓ | ✓ |
| Voir dashboard admin | — | — | ✓ |
| Gérer fournisseurs | — | — | ✓ |
| Gérer abonnements | — | — | ✓ |
| Voir route map | ✓ | ✓ | ✓ |

---

## 24.2 Matrice permissions (lecture / écriture / admin)

| Ressource | Acheteur | Fournisseur | Admin |
|---|---|---|---|
| **Produits** (publics) | Lire | Lire, créer, modifier (siens) | Lire, créer, modifier, supprimer |
| **Commandes** (siennes) | Lire | Lire | Lire (toutes) |
| **Commandes** (autres) | — | — | Lire (toutes) |
| **Fournisseurs** (profil) | Lire | Lire, modifier | Lire, modifier, désactiver |
| **Abonnements** | Lire | Lire | Lire, créer, modifier, supprimer |
| **Stats** | — | Lire (siennes) | Lire (globales) |
| **Route map** | Lire | Lire | Lire |

---

## 24.3 Contrôle d'accès côté Flutter

### Vérification de rôle

```dart
// Dans le widget header
if (auth.hasMultipleRoles) ...[
  // Afficher le toggle Acheteur / Fournisseur
]

// Dans le bottom navigation (caché si pas admin)
if (auth.isAdmin) ...[
  BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings)),
]

// Route gardée
void navigateToSupplierDashboard(BuildContext context) {
  final auth = context.read<AuthProvider>();
  final id = auth.userId;
  if (id != null && auth.roles.contains('fournisseur')) {
    Navigator.pushNamed(context, '/supplier-dashboard');
  }
}
```

### Principe

- L'UI s'adapte au rôle actif (affichage conditionnel)
- Les providers vérifient les droits avant d'exécuter une action
- Les routes sont accessibles mais les données sont filtrées par le rôle

---

## 24.4 Contrôle d'accès côté Django (futur)

### Phase 1 — DRF Permissions

```python
from rest_framework.permissions import IsAuthenticated, IsAdminUser

class ProductViewSet(viewsets.ModelViewSet):
    def get_permissions(self):
        if self.action == 'list':
            return [IsAuthenticated()]
        elif self.action == 'create':
            return [IsAdminUser()]  # Seuls les admins créent des produits
        return [IsAuthenticated()]
```

### Permissions custom

```python
from rest_framework.permissions import BasePermission

class IsProviderOrAdmin(BasePermission):
    def has_object_permission(self, request, view, obj):
        return obj.provider.user == request.user or request.user.is_staff
```

---

## 24.5 Principe du moindre privilège

> Chaque utilisateur a uniquement les permissions nécessaires à son rôle. Rien de plus.

### Application MVP

| Principe | Application |
|---|---|
| **Un acheteur ne peut pas modifier le catalogue** | Pas de bouton d'édition dans l'UI acheteur |
| **Un fournisseur ne voit que ses commandes** | Filtre par `fournisseur_id` dans `SupplierDashboardScreen` |
| **Seul l'admin voit les statistiques globales** | Route `/admin-dashboard` accessible uniquement si `auth.isAdmin` |
| **Un utilisateur ne peut pas usurper un autre rôle** | Le rôle actif est contrôlé par `AuthProvider._roleActif` |

### Future

- En Phase 1, le principe sera renforcé côté API (Django permissions)
- En Phase 2, les tokens JWT embarqueront les rôles et permissions
- En Phase 3, un système d'audit tracera chaque action sensible

---

#### Décisions Produit

1. **Pas de distinction "lecture seule" vs "écriture" pour l'acheteur dans le MVP** : il peut tout faire dans son périmètre (lire, commander, confirmer). Complexifier avec des niveaux de permissions n'apporte pas de valeur en démo.
2. **Le fournisseur ne peut créer que ses propres produits** (filtré par `fournisseur_id`). Même en MVP, on respecte cette règle.
3. **L'admin peut tout voir** : nécessaire pour la supervision. Les actions destructrices (supprimer un fournisseur, annuler une commande) seront protégées en Phase 1.

#### Décisions Techniques

1. **Les permissions sont gérées côté UI dans le MVP** : pas de backend à interroger, pas de JWT. C'est pragmatique pour la démo.
2. **`auth.isAdmin` vérifie la présence de `'admin'` dans `_roles`** : simple et efficace.
3. **Le filtre fournisseur se fait via `auth.userId`** qui correspond au `fournisseur_id` dans les données JSON. Solution simple qui fonctionne sans backend.

#### Points restant à définir

- Comment gérer les permissions quand l'API sera active (Phase 1) : double vérification (Flutter + Django) ?
- Faut-il un rôle "Super Admin" distinct (avec accès à la configuration système) ?
- Gestion des sessions : combien de temps avant expiration ?

#### Recommandations

1. **Implémenter les permissions Django avant d'ouvrir l'API au public** : ne jamais faire confiance au client pour les vérifications de sécurité.
2. **Ajouter un audit log** dès la Phase 1 (qui a fait quoi, quand) — essentiel pour la confiance et la conformité.
3. **Préparer une matrice de permissions complète** (Google Sheets ou Notion) avant la Phase 2 — chaque endpoint, chaque rôle, chaque action.

---

---

## PARTIE IV — DESIGN & EXPÉRIENCE

---

# 25. UX/UI — Philosophie

## 25.1 Principes directeurs

L'UX de SIRA repose sur 5 principes fondamentaux, classés par priorité :

| # | Principe | Signification | Application |
|---|---|---|---|
| 1 | **Mobile-first** | Conçu d'abord pour un écran de 6 pouces, pas pour un desktop | Navigation pouce, boutons larges, espacements généreux |
| 2 | **Premium mais accessible** | L'application doit être belle sans être intimidante | Couleurs riches, animations subtiles, typographie élégante |
| 3 | **Confiants, pas anxieux** | L'utilisateur doit se sentir en sécurité à chaque étape | Escrow visible, statuts clairs, feedback immédiat |
| 4 | **Rapide, pas pressé** | Les actions sont instantanées mais l'utilisateur ne se sent jamais bousculé | Micro-animations, transitions fluides, pas de "loading" frustrant |
| 5 | **Clair, pas simpliste** | L'interface est épurée mais pas vide, riche mais pas surchargée | Hiérarchie visuelle forte, espaces blancs, information progressive |

---

## 25.2 Inspirations (Stripe, Revolut, Marco, Wave)

### Stripe — Excellence technique

De Stripe, SIRA reprend :
- **La clarté des actions** : chaque bouton a un seul objectif, pas de double sens
- **Les couleurs fortes** : le bleu roi comme couleur primaire, immédiatement reconnaissable
- **Les micro-typographies** : des labels précis, informatifs, jamais vagues

### Revolut — Premium Fintech

De Revolut, SIRA reprend :
- **Les cartes de statistiques** : des indicateurs clés en un coup d'œil
- **Les timelines de progression** : savoir exactement où on en est
- **Le "premium minimal"** : du blanc, du bleu, un accent doré, rien d'autre

### Marco — Design System moderne

De Marco, SIRA reprend :
- **Le dual-layer shadow** : des ombres douces qui donnent de la profondeur
- **L'inverse tracking curve** : les petits textes sont larges (letter-spacing 0.6), les grands titres sont serrés (-0.4)
- **La cream surface** : `#FFF9ED` pour les cartes en vedette, une chaleur discrète

### Wave — African Touch

De Wave, SIRA reprend :
- **Le orange / gold comme couleur d'action** : familier aux utilisateurs africains de Mobile Money
- **La simplicité radicale** : une seule action par écran, jamais de choix paralysant
- **Les feedbacks positifs** : chaque action réussie est célébrée (checkmark, animation)

---

## 25.3 Mobile-first, puis web

### Priorités

| Priorité | Cible | Rationalité |
|---|---|---|
| **1** | Android | 80%+ du marché africain |
| **2** | iOS | Marché premium, utilisateurs urbains |
| **3** | Web (PWA) | Accès depuis ordinateur, backoffice admin |

### Adaptive design

L'application s'adapte à la taille de l'écran :

```dart
// Exemple : layout adaptatif
if (MediaQuery.of(context).size.width > 600) {
  // Tablette : grille 2 colonnes
  return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2));
} else {
  // Mobile : liste verticale
  return ListView.builder();
}
```

---

## 25.4 Accessibilité

### Cibles

| Critère | Cible |
|---|---|
| **Taille minimale des boutons** | 48×48 px (Material Design guideline) |
| **Contraste texte/fond** | Ratio ≥ 4.5:1 (WCAG AA) |
| **Taille de police minimum** | 14px pour le corps de texte |
| **Support Dynamic Type** | iOS : ajustement automatique |
| **Accessibilité Android** | `contentDescription` sur toutes les images |

### Application MVP

- Tous les boutons respectent 48×48 px
- Les contrastes sont vérifiés (bleu royal #1A56DB sur blanc #FFFFFF = ratio 6.5:1)
- Les `IconButton` ont des `tooltip` en français
- Les `Image.asset` ont un `semanticLabel` (attention : pas de `Image.network`)

---

## 25.5 Micro-interactions et animations

| Élément | Animation | Durée | Déclencheur |
|---|---|---|---|
| Bouton CTA | Scale (1.0 → 1.05 → 1.0) | 200ms | Tap |
| Confirmation commande | Checkmark animé + transition | 500ms | Commande réussie |
| Escrow step | Cercle se remplit + icône change | 300ms | Changement de statut |
| Transition écran | Fade + slide (MaterialPageRoute) | 300ms | Navigation |
| ProductBadge | Fade-in subtil | 250ms | Chargement produit |
| Waveform (voice) | Barres oscillent aléatoirement | 150ms/tick | Micro activé |

### Principe

> Les animations ne sont pas décoratives — elles **informent** l'utilisateur de l'état du système. Chaque animation a un sens.

---

## 25.6 Ton et voix de l'interface

### Principes

| Principe | Application |
|---|---|
| **Vous tutoyez l'utilisateur** | "Votre commande" pas "La commande" |
| **Les messages sont positifs** | "Commande confirmée !" pas "Commande enregistrée" |
| **Les erreurs sont utiles** | "Aucun produit trouvé" pas "Erreur" |
| **Les actions sont claires** | "Confirmer la réception" pas un vague "OK" |
| **Tout est en français** | Pas d'anglais, pas de jargon |

### Exemples

| Contexte | Mauvais | Bon |
|---|---|---|
| Panier vide | "No items" | "Votre panier est vide" |
| Erreur API | "Error 500" | "Oups ! Un problème est survenu" |
| Commande réussie | "OK" | "Commande confirmée ! ✅" |
| Confirmation livraison | "Confirm" | "Confirmer la réception" |

---

#### Décisions Produit

1. **Le "premium minimal" est le positionnement visuel** : SIRA est une startup africaine, pas une marketplace low-cost. L'interface doit inspirer confiance, et le design y contribue.
2. **Les micro-interactions sont mockées mais présentes** : dans le MVP, elles sont en Flutter natif (pas de Lottie, pas de Rive). En V2, on pourra les enrichir.
3. **Le ton tutoie** : le B2B africain est relationnel — on tutoie ses partenaires commerciaux. Le "vous" serait trop distant.

#### Décisions Techniques

1. **Animations Flutter natives** (pas de package d'animation externe) : `AnimatedContainer`, `AnimatedOpacity`, `AnimationController` — suffisant pour le MVP.
2. **`MaterialPageRoute` pour les transitions** : standard, performant, accessible.
3. **Pas de Lottie/Rive dans le MVP** : les animations complexes (checkmark, loading) sont faites en Flutter custom — plus léger, pas de dépendance.

#### Points restant à définir

- Faut-il un mode sombre (dark mode) ? (Demande utilisateur fréquente)
- Faut-il réduire les animations pour les téléphones d'entrée de gamme ? (Option "Réduire les animations" dans les paramètres ?)
- Le français est la seule langue du MVP — quel est le plan pour l'anglais ?

#### Recommandations

1. **Ajouter le dark mode en Phase 1** : Material 3 le supporte nativement, c'est juste une question de thème alternatif.
2. **Proposer une option "Mode basique"** pour les appareils d'entrée de gamme (pas d'animations, moins d'images) — segment important du marché africain.
3. **Préparer les traductions anglais** dès la Phase 1 (Flutter `intl` avec ARB files) même si le déploiement est francophone — exportable plus tard.

---

# 26. Design System

## 26.1 Palette de couleurs complète (17 couleurs)

### Tokens

| Token | Hex | Rôle | Usage |
|---|---|---|---|
| `primary` | `#1A56DB` | Bleu royal SIRA | Boutons CTA, liens, sélection, icônes actives |
| `onPrimary` | `#FFFFFF` | Texte sur primaire | Labels des boutons |
| `primaryContainer` | `#F59E0B` | Doré SIRA | Badges, highlights, toggle actif, accent |
| `onPrimaryContainer` | `#FFFFFF` | Texte sur doré | Labels sur fond doré |
| `secondary` | `#10B981` | Vert succès | Confirmation, livré, escrow libéré |
| `onSecondary` | `#FFFFFF` | Texte sur succès | Labels sur vert |
| `tertiary` | `#8B5CF6` | Violet accent | Notes, favoris, badges info |
| `surface` | `#F8FAFC` | Fond général | Arrière-plan écrans |
| `surfaceContainerLow` | `#FFFFFF` | Fond cartes | Cartes, conteneurs |
| `surfaceContainerHigh` | `#F1F5F9` | Fond nested | Zones enchâssées, séparateurs |
| `cream` | `#FFF9ED` | Accent chaud | Cartes en vedette (1 par écran) |
| `ash` | `#E2E8F0` | Fond hover | État survol, champs inactifs |
| `lavender` | `#EEF2FF` | Fond info | Alertes info, badges secondaires |
| `onSurface` | `#111827` | Texte principal | Titres, corps de texte |
| `onSurfaceVariant` | `#6B7280` | Texte secondaire | Labels, sous-titres, hints |
| `error` | `#EF4444` | Rouge erreur | Stock limité, messages d'erreur |
| `onError` | `#FFFFFF` | Texte sur erreur | Badges erreur |

### Règles d'usage

- **Primary (#1A56DB)** pour les actions primaires (bouton "Ajouter au panier", "Confirmer")
- **PrimaryContainer (#F59E0B)** pour les actions secondaires importantes (toggle rôle, badge "Nouveau")
- **Secondary (#10B981)** exclusivement pour les états positifs (livré, confirmé)
- **Cream (#FFF9ED)** utilisé une fois par écran maximum (carte en vedette)
- **Surface (#F8FAFC)** pour tous les fonds d'écran

---

## 26.2 Typographie : Poppins

### Grille typographique

| Style | Size | Weight | Letter-spacing | Line-height | Usage |
|---|---|---|---|---|---|
| `displayLarge` | 32px | Bold (700) | -0.4 | 40px | Titres de page (splash, confirmation) |
| `displayMedium` | 28px | SemiBold (600) | -0.2 | 36px | Titres de section |
| `headlineMedium` | 24px | SemiBold (600) | 0 | 32px | Titres de carte |
| `titleLarge` | 20px | Medium (500) | 0.1 | 28px | Titres de liste |
| `titleMedium` | 16px | Medium (500) | 0.15 | 24px | Sous-titres, navigation |
| `bodyLarge` | 16px | Regular (400) | 0 | 24px | Corps de texte |
| `bodyMedium` | 14px | Regular (400) | 0 | 20px | Corps secondaire |
| `bodySmall` | 12px | Medium (500) | 0.6 | 16px | Labels, badges, timestamps |
| `labelLarge` | 14px | Medium (500) | 0.3 | 20px | Boutons, actions |
| `labelSmall` | 11px | SemiBold (600) | 0.5 | 14px | Badges, métadonnées |

### Tracking curve inversée

> Les textes les plus petits ont le letter-spacing le plus large, les textes les plus grands ont le letter-spacing le plus serré (parfois négatif).

```
letter-spacing
     ▲
  0.6 │     • bodySmall (12px)
  0.5 │     • labelSmall (11px)
  0.3 │     • labelLarge (14px)
  0.15│     • titleMedium (16px)
  0.1 │     • titleLarge (20px)
    0 │     • headlineMedium (24px) • bodyLarge (16px)
 -0.2 │     • displayMedium (28px)
 -0.4 │     • displayLarge (32px)
     └──────────────────────────────────────────► font-size
        11  12  14   16   20  24  28  32
```

### Fallback fonts

```yaml
# pubspec.yaml
fonts:
  - family: Poppins
    fonts:
      - asset: assets/fonts/Poppins-Regular.ttf
        weight: 400
      - asset: assets/fonts/Poppins-Medium.ttf
        weight: 500
      - asset: assets/fonts/Poppins-SemiBold.ttf
        weight: 600
      - asset: assets/fonts/Poppins-Bold.ttf
        weight: 700
```

---

## 26.3 Surface stack (3 niveaux + 2 accents)

```
Niveau 0 (Canvas)    #F8FAFC (surface)
    └── Niveau 1 (Card)    #FFFFFF (surfaceContainerLow)
        └── Niveau 2 (Nested)  #F1F5F9 (surfaceContainerHigh)

Accents :
    Cream    #FFF9ED   (carte en vedette, 1 par écran)
    Lavender #EEF2FF   (info, badge)
```

### Règle

- **Niveau 0** : fond d'écran, jamais de cartes directement dessus sans niveau 1
- **Niveau 1** : cartes, conteneurs principaux — toujours blanc
- **Niveau 2** : zones enchâssées dans une carte (input fields, listes internes)
- **Cream** : utilisé exactement une fois par écran pour attirer l'attention
- **Lavender** : badged info, notifications secondaires

---

## 26.4 Ombres (dual-layer, 12 niveaux)

```dart
// Dans AppTheme
BoxShadow get cardShadow => BoxShadow(
  color: Colors.black.withValues(alpha: 0.04),  // Ombre légère
  blurRadius: 4,
  offset: const Offset(0, 1),
);

BoxShadow get cardShadowDeep => BoxShadow(
  color: Colors.black.withValues(alpha: 0.08),  // Ombre profonde
  blurRadius: 12,
  offset: const Offset(0, 4),
);
```

| Niveau | Usage | Blur | Y offset | Opacité |
|---|---|---|---|---|
| 1 | Cartes standard | 4px | 1px | 4% |
| 2 | Cartes hover / selected | 8px | 2px | 6% |
| 3 | Modals, dialogs | 12px | 4px | 8% |
| 4 | Bottom sheet | 16px | 6px | 10% |

---

## 26.5 Border radius (16px standard, 18px cards, 100px pills)

| Élément | Border radius | Exemple |
|---|---|---|
| Bouton standard | 16px | Bouton "Ajouter au panier" |
| Carte produit | 18px | `_ProductCard` |
| Image produit | 18px (top) / 0 (bottom) | Image dans carte |
| Conteneur stats | 16px | `_StatCard` |
| Badge | 100px (pill) | `ProductBadge`, `TrackedLabel` |
| Champ input | 12px | Barre de recherche |
| Bottom sheet | 20px (top) | Feuille de sélection |

---

## 26.6 Espacement (base 4px)

| Token | Valeur | Usage |
|---|---|---|
| `spacingXs` | 4px | Icônes, gaps minimes |
| `spacingSm` | 8px | Espacement entre icône et texte |
| `spacingMd` | 12px | Padding interne des cartes |
| `spacingLg` | 16px | Espacement standard entre éléments |
| `spacingXl` | 24px | Espacement entre sections |
| `spacing2xl` | 32px | Marge de page, espacement titre/contenu |

---

## 26.7 Icônes (Material Design + Cupertino)

| Usage | Icône | Famille |
|---|---|---|
| Panier | `Icons.shopping_cart_outlined` | Material |
| Recherche | `Icons.search` | Material |
| Micro | `Icons.mic_outlined` | Material |
| Appareil photo | `Icons.camera_alt_outlined` | Material |
| Suivi | `Icons.local_shipping_outlined` | Material |
| Confirmation | `Icons.check_circle` | Material |
| Escrow bloqué | `Icons.lock_outline` | Material |
| Escrow libéré | `Icons.check_circle` | Material |
| Monnaie | `Icons.monetization_on` | Material |
| Admin | `Icons.admin_panel_settings` | Material |

---

## 26.8 Composants réutilisables

### ProductBadge

```dart
// Priorité : Stock limité > Populaire > Bio
// Position : top-left de l'image produit
// Couleurs : Rouge (#EF4444) > Bleu royal (#1A56DB) > Doré (#F59E0B)
class ProductBadge extends StatelessWidget {
  final Product product;
  // ...
}
```

### TrackedLabel

```dart
// Dot 4px + label en uppercase avec letter-spacing 0.6
// Usage : en-tête de section, catégories
class TrackedLabel extends StatelessWidget {
  final String label;
  final Color dotColor;
  // ...
}
```

### SkeletonLoader

```dart
// Shimmer animé pour l'état de chargement
// Utilise AnimatedContainer + animation de gradient
class SkeletonLoader extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  // ...
}
```

### StatCard (Dashboard)

```dart
// Carte statistique avec icône, valeur, label et sparkline optionnelle
// Usage : AdminDashboard, SupplierDashboard
class StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final List<double>? sparklineData;
  final Color? sparklineColor;
  final Color? backgroundColor;
  // ...
}
```

### RevenueRow

```dart
// Ligne de revenu avec label + montant FCFA
// Usage : SupplierDashboard (onglet Revenus)
class RevenueRow extends StatelessWidget {
  final String label;
  final int montant;
  final bool isTotal;
  // ...
}
```

### RoleOption

```dart
// Pill sélectionnable pour le toggle de rôle
// Usage : HomeScreen (header)
class RoleOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  // ...
}
```

### EscrowStep

```dart
// Étape de la timeline escrow avec cercle + icône + connecteur
// Usage : OrderTrackingScreen
class EscrowStep extends StatelessWidget {
  final int stepIndex;
  final int currentStep;
  final IconData icon;
  final String label;
  // ...
}
```

---

#### Décisions Produit

1. **17 couleurs, pas 3** : le design system doit couvrir tous les cas d'usage (hover, nested, vedette, erreur). 3 couleurs ne suffiraient pas.
2. **Le cream (#FFF9ED) est utilisé une fois par écran** : c'est un accent, pas une couleur de fond. Trop de cream tuerait l'effet.
3. **Les border radius sont volontairement grands** (16px, 18px) : le style "carré" (4px) est dépassé. Les coins arrondis sont plus modernes et plus accessibles.

#### Décisions Techniques

1. **Poppins en local .ttf** : pas de Google Fonts, pas d'appel réseau. Les 4 weights (400, 500, 600, 700) suffisent au design system.
2. **`withValues(alpha: ...)` au lieu de `withOpacity(...)`** : conforme Flutter 3.27+, pas de dépréciation.
3. **Les ombres utilisent `withValues` pour la transparence** : même raison — `withOpacity` est déprécié.

#### Points restant à définir

- Faut-il ajouter les fichiers .ttf en woff2 pour le web ? (Quand le web sera supporté)
- Les icônes : faut-il un jeu d'icônes custom (vs Material) quand l'application sera plus mature ?
- Faut-il une version "SIRA Icons" (icônes du marché, du transport, du FCFA) ?

#### Recommandations

1. **Créer un storybook des composants** (via `flutter run` sur une route dédiée `/design-system`) pour visualiser tous les composants du design system.
2. **Documenter les variantes** de chaque composant (ex: ProductBadge avec Stock limité, avec Populaire, avec Bio) dans le storybook.
3. **Préparer les tokens Figma** en miroir des tokens Dart — les designers et les développeurs parlent le même langage.

---

# 27. Navigation

## 27.1 Arbre de navigation complet

```
SplashScreen
│
├── LoginScreen
│   └── HomeScreen (BottomNavigation: Accueil | Fournisseurs | Admin | Profil)
│       │
│       ├── ProductDetailScreen → CartScreen → OrderConfirmationScreen
│       │                                               │
│       │                                               └── OrderTrackingScreen
│       │
│       ├── ProvidersScreen → ProviderDetailScreen
│       │
│       ├── AdminDashboardScreen
│       │   ├── ProviderDetailScreen (depuis liste)
│       │   └── SubscriptionManagementScreen
│       │
│       ├── SupplierDashboardScreen (3 tabs: Produits | Commandes | Revenus)
│       │
│       ├── RouteMapScreen
│       │
│       └── AboutScreen
```

---

## 27.2 Bottom navigation (4 tabs)

```dart
// Dans HomeScreen
BottomNavigationBar(
  currentIndex: _currentIndex,
  onTap: _onTabChanged,
  selectedItemColor: AppTheme.primary,
  unselectedItemColor: AppTheme.onSurfaceVariant,
  items: [
    BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Accueil'),
    BottomNavigationBarItem(icon: Icon(Icons.store_outlined), label: 'Fournisseurs'),
    if (auth.isAdmin)
      BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings), label: 'Admin'),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
  ],
)
```

---

## 27.3 Routes et arguments (tableau)

| Route | Écran | Argument | Passage |
|---|---|---|---|
| `/` | SplashScreen | — | `Navigator.pushReplacementNamed` |
| `/login` | LoginScreen | — | `Navigator.pushReplacementNamed` |
| `/home` | HomeScreen | — | `Navigator.pushReplacementNamed` |
| `/product-detail` | ProductDetailScreen | `Product` | `arguments: product` |
| `/cart` | CartScreen | — | `Navigator.pushNamed` |
| `/order-confirmation` | OrderConfirmationScreen | `Order?` | `arguments: order` |
| `/order-tracking` | OrderTrackingScreen | `String?` (orderId) | `arguments: orderId` |
| `/providers` | ProvidersScreen | — | `Navigator.pushNamed` |
| `/provider-detail` | ProviderDetailScreen | `Provider` | `arguments: provider` |
| `/supplier-dashboard` | SupplierDashboardScreen | — | `Navigator.pushNamed` |
| `/admin-dashboard` | AdminDashboardScreen | — | `Navigator.pushNamed` |
| `/subscriptions` | SubscriptionManagementScreen | — | `Navigator.pushNamed` |
| `/about` | AboutScreen | — | `Navigator.pushNamed` |
| `/route-map` | RouteMapScreen | — | `Navigator.pushNamed` |

---

## 27.4 Ordre de parcours recommandé pour la démo

Cf. §37 (Guide de Démonstration) pour le détail complet.

```
1.  Splash → Login (5 sec)
2.  Accueil → Catalogue → Recherche (30 sec)
3.  Fiche produit → Badges (20 sec)
4.  Recherche vocale + image (30 sec)
5.  Panier → Commande (40 sec)
6.  Confirmation → Escrow visible (20 sec)
7.  Suivi commande → Timeline (20 sec)
8.  Route map → Transfrontalier (30 sec)
9.  Dashboard fournisseur → 3 onglets (40 sec)
10. Dashboard admin → Stats → Fournisseurs (30 sec)
```

---

## 27.5 Gestion du bouton retour

| Écran | Action retour |
|---|---|
| SplashScreen | Quitter l'application |
| LoginScreen | Quitter l'application |
| HomeScreen | Quitter l'application (ou retour au login) |
| ProductDetailScreen | Retour au catalogue |
| CartScreen | Retour au catalogue |
| OrderConfirmationScreen | Retour à l'accueil (popUntil) |
| OrderTrackingScreen | Retour à l'accueil |
| Fournisseurs | Retour à l'accueil |
| Dashboard fournisseur | Retour à l'accueil |
| Dashboard admin | Retour à l'accueil |

---

## 27.6 Transitions entre écrans

```dart
// Dans main.dart
MaterialApp(
  theme: AppTheme.lightTheme,
  initialRoute: '/',
  routes: {
    // ...
  },
)
// La transition MaterialPageRoute est utilisée par défaut
// Slide de droite à gauche pour les pushes
// Slide de gauche à droite pour les pops
```

---

#### Décisions Produit

1. **13 routes sans bottom navigation sur les écrans intérieurs** : navigation linéaire (liste → détail), pas de bottom nav qui embrouille.
2. **Le bouton retour est cohérent** : pas de piège "retour vers un écran inattendu". Une commande confirmée → retour à l'accueil, pas retour au panier.

#### Décisions Techniques

1. **Routes simples (sans go_router)** : `routes: {}` dans `MaterialApp`. Suffisant pour le MVP. `go_router` sera ajouté en Phase 1.
2. **`Navigator.pushReplacementNamed` pour les transitions critiques** (splash → login → home) : pas d'historique inutile.
3. **`arguments` typés** : on utilise `as Product?` ou `as String?` — pas de casting aveugle.

#### Points restant à définir

- Passage à `go_router` en Phase 1 (bénéfices : paramètres dans l'URL, guards auth, deep linking) ?
- Faut-il une bottom navigation sur `AdminDashboardScreen` (stats / fournisseurs / abonnements) ?
- Gestion du retour avec confirmation ("Voulez-vous quitter la commande ?") ?

#### Recommandations

1. **Migrer vers `go_router` en Phase 1** pour la redirection automatique (login si non connecté, admin si pas admin) et le deep linking.
2. **Ajouter un `WillPopScope`** sur les écrans de saisie (panier, formulaire ajout produit) pour éviter les pertes de données accidentelles.
3. **Standardiser les transitions** : `MaterialPageRoute` partout, pas de custom transition dans le MVP.

---

## PARTIE V — MARCHÉ & BUSINESS

---

# 28. Modèle Économique

## 28.1 Commission de 3% par vente (fournisseur)

### Principe

SIRA prélève une commission de **3% sur le montant total des produits** (hors livraison) à chaque transaction réussie.

### Justification du taux

| Concurrent | Commission B2B | Notes |
|---|---|---|
| Jumia | 10-20% | Inclut logistique, B2C |
| Alibaba | 5-15% | Plateforme internationale, USD |
| Amazon | 8-20% | B2C, logistique incluse |
| **SIRA** | **3%** | **B2B pur, commission réduite** |

### Pourquoi 3% ?

1. **Volume** : le B2B a des volumes plus importants que le B2C — une commission plus faible sur un volume plus élevé est viable
2. **Adoption** : 3% est psychologiquement acceptable pour un fournisseur africain (vs 10%+ qui bloque l'adoption)
3. **Positionnement** : on se différencie par le prix ET par la sécurité (escrow) — double avantage

### Seuil de rentabilité

```python
# À 3% de commission
commande_moyenne = 100_000  # FCFA
commission = commande_moyenne * 0.03  # = 3 000 FCFA

# Nombre de commandes nécessaires pour couvrir les coûts fixes
couts_fixes_mensuels = 500_000  # FCFA (serveur, dev, support)
commandes_necessaires = couts_fixes_mensuels / commission  # ~167 commandes/mois
```

---

## 28.2 Abonnements transporteurs (15 000 FCFA/mois, 150 000 FCFA/an)

### Formules

| Formule | Prix mensuel | Prix mensualisé | Économie |
|---|---|---|---|
| Transporteur Mensuel | 15 000 FCFA | 15 000 FCFA | — |
| Transporteur Annuel | 150 000 FCFA | 12 500 FCFA | 16.7% |

### Ce que l'abonnement donne

- Accès aux missions de transport sur la plateforme
- Visibilité dans les résultats de recherche transporteur
- Paiement garanti après livraison
- Support prioritaire

### Pourquoi des abonnements transporteurs et pas acheteurs ?

La décision est stratégique :
- **Acheteurs** : accès gratuit pour maximiser le volume de commandes (effet réseau)
- **Fournisseurs** : commission à l'acte (pas d'abonnement) pour ne pas bloquer les petits fournisseurs
- **Transporteurs** : abonnement car leur revenu par mission est plus élevé et ils ont besoin de la plateforme pour trouver des missions

---

## 28.3 Modèle freemium pour les acheteurs

| Fonctionnalité | Gratuit | Premium (V2) |
|---|---|---|
| Consultation catalogue | ✓ | ✓ |
| Recherche | ✓ | ✓ |
| Passer commande | ✓ | ✓ |
| Historique commandes | ✓ | ✓ (export) |
| Support | Standard | Prioritaire |
| Notifications | ✓ | ✓ (SMS) |
| Assurance transport | — | ✓ (V2) |

---

## 28.4 Projection de revenus à 3 ans

| Année | Commandes/mois | GMV mensuel | Commission (3%) | Abonnements | Revenu total/mois | Revenu annuel |
|---|---|---|---|---|---|---|
| **1** (Phase 1) | 50 | 5 000 000 FCFA | 150 000 FCFA | 10 × 15 000 = 150 000 | 300 000 FCFA | 3 600 000 FCFA |
| **2** (Phase 2) | 500 | 50 000 000 FCFA | 1 500 000 FCFA | 50 × 15 000 = 750 000 | 2 250 000 FCFA | 27 000 000 FCFA |
| **3** (Phase 3) | 2 000 | 200 000 000 FCFA | 6 000 000 FCFA | 150 × 15 000 = 2 250 000 | 8 250 000 FCFA | 99 000 000 FCFA |

### Hypothèses

- **GMV moyen par commande** : 100 000 FCFA
- **Croissance** : ×10 entre année 1 et 2 (validation du concept), ×4 entre année 2 et 3 (scale)
- **Taux d'adoption abonnements** : 10% des transporteurs actifs

---

## 28.5 Structure de coûts

| Poste | Mensuel (Phase 1) | Mensuel (Phase 3) |
|---|---|---|
| Hébergement / Infrastructure | 50 000 FCFA | 300 000 FCFA |
| API SMS OTP | 100 000 FCFA | 500 000 FCFA |
| API Mobile Money | — | 200 000 FCFA |
| Développement (1 ETP) | 500 000 FCFA | 2 000 000 FCFA |
| Marketing / Acquisition | 100 000 FCFA | 1 000 000 FCFA |
| Support | 50 000 FCFA | 500 000 FCFA |
| Juridique / Compta | 100 000 FCFA | 300 000 FCFA |
| **Total** | **900 000 FCFA** | **4 800 000 FCFA** |

---

## 28.6 Point mort (seuil de rentabilité)

| Phase | Coûts fixes mensuels | Revenu mensuel | Résultat |
|---|---|---|---|
| Phase 1 | 900 000 FCFA | 300 000 FCFA | -600 000 FCFA |
| Phase 2 | 2 000 000 FCFA | 2 250 000 FCFA | +250 000 FCFA |
| Phase 3 | 4 800 000 FCFA | 8 250 000 FCFA | +3 450 000 FCFA |

> **Le point mort est atteint en Phase 2** (~18 mois), quand le volume de commandes atteint ~500/mois.

---

#### Décisions Produit

1. **Commission à 3%** : délibérément basse pour casser le marché et accélérer l'adoption. La rentabilité vient du volume, pas de la marge.
2. **Abonnements transporteurs plutôt qu'acheteurs** : les acheteurs sont le carburant de la plateforme — il ne faut pas les freiner. Les transporteurs, eux, tirent un bénéfice direct et mesurable de la plateforme.
3. **Freemium acheteur** : la gratuité totale pour les acheteurs est un choix stratégique pour maximiser l'effet réseau.

#### Décisions Techniques

1. **Le calcul de commission est implémenté dans `CartProvider`** : 3% du `totalProduits`. Pas de backend nécessaire dans le MVP.
2. **Les abonnements sont stockés dans `abonnements.json`** : 2 formules (mensuel/annuel). En production, la gestion des abonnements passera par un service comme Stripe/Paystack.

#### Points restant à définir

- Faut-il une commission dégressive ? (3% pour les petits volumes, 1% pour les gros ?)
- Abonnement annuel payé en une fois ou mensualisé ?
- Faut-il un compte "SIRA Premium" pour les acheteurs avec fonctionnalités supplémentaires ?

#### Recommandations

1. **Valider le taux de 3% avec des fournisseurs pilotes** : 3% est-il acceptable ? Trop ? Pas assez ?
2. **Préparer un calculateur de rentabilité** (Google Sheets) avec les vraies données utilisateurs pour ajuster les prévisions.
3. **Étudier le marché des abonnements transporteurs** : combien de missions par mois un transporteur doit-il trouver sur SIRA pour que l'abonnement soit rentable pour lui ?

---

# 29. Plan de Monétisation

## 29.1 Phase 1 — Commission (months 1-12)

### Objectif
Valider le modèle économique : les utilisateurs acceptent-ils de payer 3% ?

### Actions
- Commission de 3% sur toutes les transactions
- Abonnements transporteurs à prix réduit (10 000 FCFA/mois promo)
- Support gratuit pour tous

### KPI
| Indicateur | Cible |
|---|---|
| Commandes/mois | 50 |
| Revenu commission/mois | 150 000 FCFA |
| Taux d'acceptation de la commission | > 80% des fournisseurs |

---

## 29.2 Phase 2 — Abonnements premium (months 6-18)

### Objectif
Diversifier les revenus avec des abonnements premium.

### Nouvelles offres
| Offre | Prix | Fonctionnalités ajoutées |
|---|---|---|
| Fournisseur Pro (futur) | 10 000 FCFA/mois | Badge "Vérifié", stats avancées, support prioritaire |
| Transporteur Annuel | 150 000 FCFA/an | 2 mois offerts, missions en priorité |
| Acheteur Premium (futur) | 5 000 FCFA/mois | Assurance incluse, livraison offerte systématique |

---

## 29.3 Phase 3 — Services additionnels (months 12-24)

### Nouveaux revenus
| Service | Modèle | Prix estimé |
|---|---|---|
| Assurance transport | % de la valeur (0.5%) | 500 FCFA / 100 000 FCFA |
| Crédit fournisseur | Intérêt (2-5%) | Variable |
| Publicité fournisseur | CPM / CPC | 50 000 FCFA/mois |
| Export données | Abonnement API | 100 000 FCFA/mois |

---

## 29.4 Phase 4 — Place de marché financière (months 24-36)

### Produits financiers
- **Affacturage** : SIRA avance les fonds au fournisseur (frais 2%)
- **Épargne** : les fonds escrow non libérés rapportent des intérêts
- **Crédit** : scoring SIRA → prêt bancaire partenaire
- **Devises** : change FCFA ↔ Naira ↔ Cedi (frais 1%)

---

## 29.5 Tarifs comparés à la concurrence

| Service | SIRA | Jumia | Alibaba | Marché informel |
|---|---|---|---|---|
| Commission fournisseur | **3%** | 10-20% | 5-15% | 0% (mais risque élevé) |
| Frais acheteur | **0%** | 0% | 0% | 0% |
| Abonnement transporteur | 15 000 FCFA/mois | — | — | 0% |
| Assurance transport | 0.5% (V3) | Incluse | Option | Aucune |
| Escrow | **Inclus** | Aucun | Partiel | Aucun |

---

#### Décisions Produit

1. **La monétisation est progressive** : on ne lance pas tout en même temps. Chaque phase ajoute une source de revenu après validation de la précédente.
2. **L'assurance transport est repoussée en Phase 3** : elle nécessite un partenariat assureur et une maturité de la plateforme (volume de commandes suffisant pour mutualiser le risque).
3. **Le crédit fournisseur est le "Graal"** de la monétisation : c'est le produit le plus rentable, mais il nécessite un historique de transactions solide (min 12 mois).

#### Décisions Techniques

1. **Aucun système de paiement n'est implémenté dans le MVP** : les phases 2-4 de monétisation nécessitent des partenaires externes (Mobile Money, banques, assureurs).
2. **Les données de transaction du MVP (6 commandes) sont conçues pour simuler l'historique** nécessaire au scoring crédit en Phase 3.

#### Points restant à définir

- Partenaire de paiement : Orange Money CI, MTN MoMo, Wave, ou multi ?
- Partenaire assurance : quel assureur africain spécialisé transport ?
- Quel statut juridique pour SIRA (SARL, SAS) avant les licences financières ?

#### Recommandations

1. **Négocier les partenariats Mobile Money dès la Phase 1** (même si l'intégration est en Phase 2) — les négociations prennent 3-6 mois.
2. **Préparer un dossier de licence de paiement électronique** auprès de la BCEAO dès la Phase 2 (18 mois de délai).
3. **Recruter un responsable juridique/réglementaire** à mi-temps dès la Phase 2 pour gérer les aspects légaux.

---

# 30. KPI

## 30.1 Indicateurs d'engagement (MAU, commandes/utilisateur)

| KPI | Définition | Cible Phase 1 | Cible Phase 2 | Cible Phase 3 |
|---|---|---|---|---|
| **MAU** | Utilisateurs actifs mensuels | 20 | 500 | 5 000 |
| **Commandes/MAU** | Commandes par utilisateur actif | 2.5/mois | 5/mois | 8/mois |
| **Taux de rétention J+30** | % utilisateurs encore actifs à 30 jours | 60% | 70% | 80% |
| **Taux de rétention J+90** | % utilisateurs encore actifs à 90 jours | 40% | 55% | 70% |

---

## 30.2 Indicateurs de revenus (GMV, commission nette)

| KPI | Définition | Cible Phase 1 | Cible Phase 2 | Cible Phase 3 |
|---|---|---|---|---|
| **GMV mensuel** | Volume total des transactions | 5M FCFA | 50M FCFA | 200M FCFA |
| **Commission nette** | 3% du GMV | 150 000 FCFA | 1.5M FCFA | 6M FCFA |
| **Revenu abonnement** | Total abonnements | 150 000 FCFA | 750 000 FCFA | 2.25M FCFA |
| **ARPU** | Revenu moyen par utilisateur | 7 500 FCFA | 4 500 FCFA | 1 650 FCFA |

---

## 30.3 Indicateurs de satisfaction (NPS, délai livraison)

| KPI | Définition | Cible Phase 1 | Cible Phase 2 | Cible Phase 3 |
|---|---|---|---|---|
| **NPS** | Net Promoter Score | — | 40 | 60 |
| **Délai livraison moyen** | De la commande à la réception | 3 jours | 2 jours | 1.5 jours |
| **Taux de litige** | % commandes avec réclamation | < 5% | < 2% | < 1% |
| **Taux de réclamation** | % commandes contestées | < 3% | < 1% | < 0.5% |

---

## 30.4 Indicateurs techniques (uptime API, crash-free rate)

| KPI | Définition | Cible Phase 1 | Cible Phase 2 | Cible Phase 3 |
|---|---|---|---|---|
| **Uptime API** | Disponibilité du backend | 99% | 99.5% | 99.9% |
| **Crash-free rate** | % sessions sans crash | 99.5% | 99.8% | 99.95% |
| **Temps de réponse API** | Latence moyenne | < 500ms | < 300ms | < 200ms |
| **Taille APK** | Taille du binaire installé | < 40 MB | < 35 MB | < 30 MB |
| **Cold start** | Temps d'ouverture app | < 2s | < 1.5s | < 1s |

---

## 30.5 Tableau de bord des KPI cibles par phase

```
Phase 1           Phase 2           Phase 3
─────────         ─────────         ─────────
MAU: 20           MAU: 500          MAU: 5 000
GMV: 5M FCFA      GMV: 50M FCFA     GMV: 200M FCFA
Cmds/mois: 50     Cmds/mois: 500    Cmds/mois: 2 000
Commission:       Commission:       Commission:
150K FCFA         1.5M FCFA         6M FCFA
NPS: —            NPS: 40           NPS: 60
Uptime: 99%       Uptime: 99.5%     Uptime: 99.9%
```

---

## 30.6 Objectifs chiffrés à 6, 12, 24 mois

| Objectif | 6 mois | 12 mois | 24 mois |
|---|---|---|---|
| **MAU** | 20 | 50 | 500 |
| **Commandes/mois** | 50 | 100 | 500 |
| **GMV mensuel** | 5M FCFA | 10M FCFA | 50M FCFA |
| **Revenu mensuel** | 300 000 FCFA | 600 000 FCFA | 2.25M FCFA |
| **Fournisseurs actifs** | 10 | 25 | 100 |
| **Transporteurs abonnés** | 5 | 10 | 50 |
| **Pays couverts** | 3 | 6 | 8 |

---

#### Décisions Produit

1. **Les objectifs Phase 1 sont modestes** (20 MAU, 5M GMV) : on valide le produit avec un petit groupe d'utilisateurs avant de scale.
2. **Le NPS n'est pas mesuré en Phase 1** : avec 20 utilisateurs, la mesure n'est pas statistiquement significative.
3. **Le crash-free rate > 99% est une exigence minimale** : une app qui crashe n'inspire pas confiance.

#### Décisions Techniques

1. **Les KPI techniques seront mesurés via Firebase Crashlytics et Performance** en Phase 1.
2. **Les KPI métier nécessiteront un backend (PostgreSQL + analytics)** : impossible à mesurer avec les JSON du MVP.
3. **Le cold start < 2s** est déjà atteint dans le MVP (pas de réseau, pas d'initialisation complexe).

#### Points restant à définir

- Outil d'analytics : Firebase (gratuit, limité) ou Mixpanel/Amplitude (payant, puissant) ?
- Dashboard interne des KPI : application Flutter dédiée ou Google Data Studio ?
- Qui est responsable du suivi des KPI dans l'équipe ?

#### Recommandations

1. **Mettre en place Firebase Analytics + Crashlytics dès le premier build de Phase 1** — les données du jour 1 sont précieuses pour la baseline.
2. **Créer un dashboard interne** (page Flutter ou Notion) qui affiche les KPI en temps réel — accessible à toute l'équipe.
3. **Réviser les KPI tous les mois** pendant les 6 premiers mois, puis tous les trimestres.

---

## PARTIE VI — STRATÉGIE & ROADMAP

---

# 31. Roadmap Produit

## 31.1 Phase 0 — MVP validé (actuel)

| Période | Juillet 2026 |
|---|---|
| **Statut** | ✅ Livré |
| **Stack** | Flutter + Django REST + JSON bundle |
| **Fonctionnalités** | Voir §11 — 18 écrans, 13 routes, 6 entités JSON |
| **Qualité** | `flutter analyze` 0 erreur, 0 warning |

### Livrables
- [x] Application Flutter fonctionnelle (100% offline)
- [x] API Django REST (12 endpoints)
- [x] Design system complet (17 couleurs, Poppins, composants)
- [x] 22 produits, 11 fournisseurs, 6 commandes (67% transfrontalier)
- [x] Documentation projet (ce document)

---

## 31.2 Phase 1 — Authentification réelle + PostgreSQL (3 mois)

| Période | Mois 1-3 |
|---|---|
| **Priorité** | Haute |
| **Stack** | Flutter + Django + PostgreSQL + JWT |

### Fonctionnalités
- [ ] Authentification OTP réelle (Twilio / SMS local)
- [ ] Base PostgreSQL + migrations Django
- [ ] Mode hybride online/offline (cache local + API)
- [ ] 20 utilisateurs pilotes (10 acheteurs + 10 fournisseurs)
- [ ] Application sur stores (Android APK, iOS TestFlight)
- [ ] KYC de base (inscription avec pièce d'identité)
- [ ] Dashboard admin temps réel (PostgreSQL)

### Dépendances
| Dépendance | Statut | Effort |
|---|---|---|
| Partenaire SMS OTP | À négocier | 2 semaines |
| Infrastructure PostgreSQL (VPS/Docker) | À configurer | 1 semaine |
| Compte développeur Apple ($99/an) | À créer | 1 jour |

---

## 31.3 Phase 2 — Paiement Mobile Money + Escrow réel (6 mois)

| Période | Mois 3-9 |
|---|---|
| **Priorité** | Critique |
| **Stack** | + API Mobile Money + API Bancaire |

### Fonctionnalités
- [ ] Paiement Mobile Money réel (Orange Money, MTN MoMo, Wave)
- [ ] Escrow réel via compte séquestre partenaire
- [ ] Notifications push (Firebase Cloud Messaging)
- [ ] Commandes en temps réel (WebSocket pour les notifications)
- [ ] Suivi de commande enrichi (photos, scan documents)
- [ ] 500 utilisateurs actifs

### Dépendances
| Dépendance | Statut | Effort |
|---|---|---|
| Partenariat Orange Money / MTN / Wave | À négocier | 3-6 mois |
| Licence de paiement électronique (BCEAO) | À obtenir | 6-12 mois |
| Compte bancaire séquestre | À ouvrir | 1 mois |

---

## 31.4 Phase 3 — Géolocalisation + Messagerie intégrée (9 mois)

| Période | Mois 9-18 |
|---|---|
| **Priorité** | Haute |
| **Stack** | + Google Maps / OSM + WebSocket + Firebase |

### Fonctionnalités
- [ ] Géolocalisation temps réel (tracking transport)
- [ ] Messagerie intégrée et tracée (pas de contact hors plateforme)
- [ ] Système de notation et réputation fournisseurs
- [ ] Application Transporteur dédiée
- [ ] Extension à 3 nouveaux pays (Mali, Burkina, Guinée)

---

## 31.5 Phase 4 — IA recommandations + Marketplace ouverte (12 mois)

| Période | Mois 18-30 |
|---|---|
| **Priorité** | Moyenne |
| **Stack** | + ML/AI + Vector Database |

### Fonctionnalités
- [ ] Recherche intelligente (embeddings + similarité sémantique)
- [ ] Recommandations personnalisées (collaborative filtering)
- [ ] Recherche vocale réelle (STT, pas simulation)
- [ ] Recherche par image réelle (Computer Vision, pas mock)
- [ ] Marketplace ouverte aux API tierces

---

## 31.6 Calendrier Gantt textuel

```
Mois      1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18
───     ──────────────────────────────────────────────────────────
Phase 0  ██ (MVP validé)
Phase 1  ████████████ (Auth + PostgreSQL + Pilotes)
Phase 2         ████████████████████ (Momo + Escrow réel)
Phase 3                    ████████████████████████ (Tracking + Chat)
Phase 4                                   ████████████████████████ (IA)
```

---

## 31.7 Jalons clés et deliverables

| Jalon | Date estimée | Livrable |
|---|---|---|
| **J0** | Juillet 2026 | MVP validé ✅ |
| **J1** | Mois 3 | 20 utilisateurs pilotes actifs |
| **J2** | Mois 6 | Paiement Mobile Money intégré |
| **J3** | Mois 9 | Escrow réel fonctionnel |
| **J4** | Mois 12 | 500 utilisateurs actifs, rentabilité atteinte |
| **J5** | Mois 18 | Extension 3 nouveaux pays |
| **J6** | Mois 24 | IA recherche + recommandations |
| **J7** | Mois 30 | Licence bancaire, services financiers |

---

#### Décisions Produit

1. **La Phase 1 (Auth + PostgreSQL) est prioritaire sur tout le reste** : sans authentification réelle et sans base de données, on ne peut pas passer en production.
2. **Le paiement Mobile Money et l'escrow réel sont en Phase 2** : ils nécessitent des partenariats externes et une licence — on ne peut pas les contrôler.
3. **L'IA est repoussée en Phase 4** : c'est un investissement lourd (talents, données, infrastructure) qui n'est pas nécessaire pour la validation du concept.

#### Décisions Techniques

1. **Les phases sont indépendantes** : on peut passer en Phase 2 sans avoir fini la Phase 1 (si la Phase 1 a livré l'essentiel). Pas de dépendance bloquante entre les phases.
2. **Chaque phase a une "porte de sortie"** : si une dépendance externe (licence, partenaire) n'est pas obtenue, on peut pivoter vers une alternative.

#### Points restant à définir

- Budget nécessaire pour chaque phase (embauches, infrastructure, partenariats) ?
- Plan de financement : bootstrapping, angel, VC, subventions ?
- Si la licence BCEAO n'est pas obtenue en Phase 2 : quelle alternative pour l'escrow réel ?

#### Recommandations

1. **Commencer la Phase 1 sans attendre** : l'authentification OTP et PostgreSQL peuvent être développés immédiatement (aucune dépendance externe).
2. **Lancer les négociations partenaires Mobile Money dès le J+1** : ces négociations prennent 3-6 mois, autant les démarrer maintenant.
3. **Préparer un plan B pour l'escrow** : si la licence BCEAO est bloquée, un partenariat avec une banque commerciale (ex: Ecobank) peut être une alternative.

---

# 32. Vision sur 5 Ans

## 32.1 Année 1 — Validation (Côte d'Ivoire)

| Objectif | Statut |
|---|---|
| Valider le concept avec 20 utilisateurs pilotes | Phase 1 |
| Prouver que l'escrow est utile et utilisé | Phase 2 |
| Atteindre 50 commandes/mois | Phase 1-2 |
| Obtenir les premiers retours utilisateur qualitatifs | Phase 1-2 |

### Focus
- **Côte d'Ivoire uniquement** : marché domestique, maîtrisé
- **Apprentissage** : comprendre les vrais usages, les points de friction
- **Itération** : corriger, améliorer, adapter

---

## 32.2 Année 2 — Expansion UEMOA (8 pays)

| Pays cibles | Statut |
|---|---|
| Côte d'Ivoire 🇨🇮 | ✅ Phase 1 |
| Ghana 🇬🇭 | ✅ MVP (données) |
| Nigeria 🇳🇬 | ✅ MVP (données) |
| Sénégal 🇸🇳 | ✅ MVP (données) |
| Togo 🇹🇬 | ✅ MVP (données) |
| Bénin 🇧🇯 | ✅ MVP (données) |
| Mali 🇲🇱 | ⏳ Phase 3 |
| Burkina Faso 🇧🇫 | ⏳ Phase 3 |

### Focus
- **Corridors économiques** : Abidjan ↔ Ouagadougou ↔ Bamako, Accra ↔ Lomé ↔ Cotonou
- **Partenariats locaux** : associations de commerçants, chambres de commerce
- **Marketing ciblé** : WhatsApp, radio locale, ambassadeurs commerçants

---

## 32.3 Année 3 — Licence bancaire + Assurance

| Objectif | Impact |
|---|---|
| Licence de paiement électronique BCEAO | Permet l'escrow réel et les services financiers |
| Partenariat assurance transport | Nouvelle source de revenu (0.5% × GMV) |
| Crédit fournisseur basé sur scoring SIRA | Fidélisation fournisseur, revenu intérêts |
| 5 000 MAU | Masse critique pour l'effet réseau |

---

## 32.4 Année 4 — Intelligence Artificielle embarquée

| Application IA | Bénéfice |
|---|---|
| Recherche sémantique | Trouver un produit même sans connaître le nom exact |
| Recommandations personnalisées | Augmentation du panier moyen (+20% estimé) |
| Détection de fraude | Escrow + ML = protection renforcée |
| Pricing dynamique | Optimisation des commissions en temps réel |
| Chatbot support | Réduction du coût de support (-50% estimé) |

---

## 32.5 Année 5 — Écosystème complet (place de marché financière)

```
                      SIRA FINANCIAL SERVICES
                      ──────────────────────
    ┌─────────────────┬─────────────────┬─────────────────┐
    │                 │                 │                 │
    ▼                 ▼                 ▼                 ▼
┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐
│ Escrow + │   │ Crédit   │   │Assurance │   │ Change   │
│ Paiement │   │Fournisseur│   │Transport│   │ FCFA ↔   │
│Séquestre │   │(affacturage│  │          │   │ Naira ↔  │
│          │   │ + prêt)   │   │          │   │ Cedi     │
└──────────┘   └──────────┘   └──────────┘   └──────────┘
```

---

## 32.6 Scénarios alternatifs (pessimiste, réaliste, optimiste)

### Pessimiste
- Licence BCEAO refusée → escrow via banque partenaire (marge réduite de 1%)
- Adoption lente → seulement 1 000 MAU à 5 ans (vs 50 000 visé)
- Concurrence d'un acteur établi (Jumia, un nouvel entrant) → position de niche

### Réaliste (notre plan)
- Licence BCEAO obtenue en année 3
- Adoption progressive : 50 000 MAU à 5 ans
- Commission sur services financiers = 50% du revenu total en année 5

### Optimiste
- Licence BCEAO obtenue en année 2
- Adoption rapide (effet réseau, bouche-à-oreille viral) : 200 000 MAU à 5 ans
- Rachat par un acteur télécom (Orange, MTN) ou une banque panafricaine (Ecobank)

---

#### Décisions Produit

1. **La vision 5 ans est ambitieuse mais pas irréaliste** : chaque année est calibrée sur une étape clé (validation → expansion → licence → IA → maturité).
2. **Les scénarios alternatifs sont documentés** (32.6) pour préparer les discussions investisseurs : "Qu'est-ce qui se passe si ça marche moins bien que prévu ?"
3. **La place de marché financière (année 5) est le Graal** : c'est là que la marge est la plus forte et que la plateforme devient difficile à concurrencer.

#### Décisions Techniques

1. **L'architecture modulaire (15.5) est conçue pour supporter cette croissance** sans réécriture : chaque brique (paiement, crédit, assurance) est indépendante.
2. **Les données de transaction du MVP sont la graine du scoring** : chaque commande dans le JSON est une ligne qui sera dans PostgreSQL et qui nourrira le modèle de crédit.

#### Points restant à définir

- Plan de financement : combien d'argent à lever et à quelle phase ?
- Stratégie de sortie : IPO, rachat, ou entreprise durable (build to last) ?
- Gouvernance : constitution du board, advisory board, indépendants ?

#### Recommandations

1. **Préparer un pitch deck investisseur** (10 slides) basé sur les sections 28 (Modèle économique), 30 (KPI), 31 (Roadmap) et 32 (Vision 5 ans).
2. **Démarrer les discussions avec des Business Angels** ou des fonds early-stage africains (Partech, TLcom, 4Di Capital) dès la Phase 1.
3. **Documenter les scénarios alternatifs dans le business plan** — les investisseurs veulent voir que vous avez envisagé les risques.

---

# 33. Défis Techniques

## 33.1 Passage de JSON à PostgreSQL (migration)

### Défi
Les 6 fichiers JSON du MVP doivent être migrés vers PostgreSQL sans perte de données et sans interruption.

### Approche
```
1. Créer les modèles Django avec les mêmes champs que les modèles Dart
2. Écrire un script de migration (Python) qui lit les JSON et insère en base
3. Tester avec les données MVP (22 produits, 11 fournisseurs, etc.)
4. Basculer progressivement les endpoints : d'abord les GET, puis les POST
```

### Risques
- Incohérence entre les modèles Dart et Django
- Doublons d'IDs si les séquences PostgreSQL ne sont pas initialisées correctement
- Perte des données pendant la migration

---

## 33.2 Gestion des transactions escrow réelles

### Défi
L'escrow réel nécessite :
- Un compte bancaire séquestre dédié
- Une API pour bloquer/débloquer les fonds
- Une intégration avec les opérateurs Mobile Money
- Une licence de paiement électronique

### Architecture cible
```
SIRA Plateforme
    │
    ├── Compte séquestre (Banque partenaire)
    │   ├── API bloquer(commande_id, montant)
    │   ├── API libérer(commande_id)
    │   └── API rembourser(commande_id)
    │
    ├── API Mobile Money
    │   ├── Orange Money → Paiement entrant
    │   ├── MTN MoMo → Paiement sortant
    │   └── Wave → Paiement sortant
    │
    └── Webhook de confirmation
        └── Paiement reçu / Paiement libéré
```

---

## 33.3 Synchronisation offline → online

### Défi
Le MVP est 100% offline. La Phase 1 doit offrir un mode hybride où :
- Les données sont lues depuis l'API (si disponible) ou depuis le cache local (si offline)
- Les actions (commande, modification) sont mises en file d'attente si offline
- La synchronisation se fait automatiquement au retour du réseau

### Stratégie proposée
```
Online:   API → Provider → UI
Offline:  Cache JSON → Provider → UI
Queue:    Action offline → Stockage local → Sync au retour réseau
```

---

## 33.4 Scalabilité du système de messagerie

### Défi
La messagerie intégrée (Phase 3) doit être tracée, horodatée et non modifiable. Elle peut devenir un goulot d'étranglement si le volume de messages explose.

### Choix techniques
- **WebSocket** pour la communication temps réel
- **Firebase** pour les notifications push (et éventuellement le chat)
- **Historique en base** (PostgreSQL) avec indexation par commande

---

## 33.5 Performance des recherches et recommandations IA

### Défi
Avec 50 000+ produits, la recherche par mot-clé simple (O(n) sur liste) ne sera plus viable.

### Solutions envisagées
- **PostgreSQL full-text search** (Phase 1) : index GIN, requêtes `@@ to_tsquery`
- **Algolia / Meilisearch** (Phase 2) : recherche typo-tolérante, facettes, analytics
- **Embeddings + Vector DB** (Phase 4) : recherche sémantique, recommandations

---

## 33.6 Sécurisation des paiements Mobile Money

### Défi
Les API Mobile Money (Orange Money, MTN MoMo, Wave) sont des cibles privilégiées pour les attaques.

### Mesures
- Chiffrement HTTPS obligatoire
- Signature HMAC sur chaque requête
- IP whitelisting des serveurs SIRA
- Double validation (callback + vérification manuelle pour les montants élevés)
- Rate limiting strict sur les endpoints de paiement

---

## 33.7 Complexité de la géolocalisation temps réel

### Défi
Suivre un camion en temps réel sur un trajet Abidjan → Bamako (1 200 km, 2-3 jours de route) avec :
- Des zones sans couverture réseau
- Une batterie de téléphone limitée
- Une précision GPS variable

### Solution
- **Tracking "intelligent"** : envoi de position toutes les 5 minutes (pas en continu)
- **Détection de zone sans réseau** : mise en cache locale, envoi différé
- **Batterie** : option "mode économie" (position toutes les 15 min)

---

## 33.8 Multi-langue (français, anglais, langues locales)

### Défi
L'Afrique de l'Ouest est multilingue : français, anglais, mais aussi dioula, bambara, éwé, haoussa, wolof...

### Stratégie
- **Phase 1** : français uniquement (marché UEMOA)
- **Phase 2** : ajout de l'anglais (Ghana, Nigeria)
- **Phase 3** : audio en langues locales (messages vocaux pré-enregistrés pour les zones à faible alphabétisation)

---

#### Décisions Produit

1. **Les défis sont présentés par ordre de priorité** : la migration PostgreSQL est le défi le plus immédiat (Phase 1), l'escrow réel est le plus risqué (Phase 2).
2. **Le multi-langue est repoussé en Phase 3** : le MVP et la Phase 1 sont francophones. L'anglais et les langues locales viendront après.

#### Décisions Techniques

1. **Pour chaque défi, une solution de contournement existe si la solution idéale est bloquée** : ex: si l'escrow réel est impossible (licence refusée), on peut utiliser un partenaire bancaire avec API de virement.
2. **Les choix techniques (PostgreSQL full-text search, WebSocket, Firebase) sont des standards éprouvés** — pas de technologie expérimentale.

#### Points restant à définir

- Budget mensuel pour l'infrastructure en Phase 1 (VPS solo vs cluster) ?
- Faut-il un CTO dédié pour la Phase 1, ou le développement peut être confié à un prestataire ?
- Qui gère la relation avec les API Mobile Money (négociation contrat, suivi technique) ?

#### Recommandations

1. **Prioriser la migration PostgreSQL comme premier sprint de la Phase 1** : c'est le prérequis à tout le reste.
2. **Commencer les discussions avec Orange Money CI** dès le premier jour — leur API est la plus documentée et la plus utilisée en Côte d'Ivoire.
3. **Recruter un développeur backend Django à temps plein pour la Phase 1** : le CTO ne peut pas tout faire.

---

# 34. Risques

## 34.1 Risques techniques

| Risque | Probabilité | Impact | Mitigation |
|---|---|---|---|
| Crash de l'application Flutter | Faible | Élevé | `flutter analyze` avant chaque build, Crashlytics en Phase 1 |
| API Django indisponible | Moyen | Élevé | Mode offline avec cache local, redondance serveur |
| Données JSON corrompues | Faible | Moyen | Script validation + try/catch dans MockData |
| Performance dégradée | Faible | Moyen | Profiling Flutter, optimisation requêtes Django |
| Sécurité API (CSRF, injection) | Faible | Critique | `@require_GET`, JWT, validation entrées |

---

## 34.2 Risques marché (concurrence, adoption)

| Risque | Probabilité | Impact | Mitigation |
|---|---|---|---|
| Faible adoption par les fournisseurs | Moyen | Critique | Commission 3% (la plus basse du marché), KYC simplifié |
| Concurrence d'une plateforme existante (Jumia) | Moyen | Élevé | Positionnement B2B pur + escrow (Jumia ne fait ni l'un ni l'autre) |
| Concurrence d'un nouvel entrant | Faible | Moyen | First-mover advantage sur l'escrow B2B |
| Abandon des utilisateurs après la phase pilote | Moyen | Critique | Feedback continu, itérations rapides, amélioration UX |
| Dépendance aux opérateurs Mobile Money | Élevé | Élevé | Multi-opérateurs (Orange + MTN + Wave), pas d'exclusivité |

---

## 34.3 Risques réglementaires (licences, RGPD, protection des données)

| Risque | Probabilité | Impact | Mitigation |
|---|---|---|---|
| Licence de paiement refusée | Moyen | Critique | Plan B : partenariat banque (compte séquestre), pas de licence directe |
| Non-conformité RGPD | Moyen | Élevé | Audit conformité externe, données minimisées, consentement utilisateur |
| Changement réglementaire BCEAO | Faible | Moyen | Veille juridique, adaptation des processus |
| Litige commercial entre acheteur et fournisseur | Élevé | Moyen | Processus de médiation documenté, escrow = protection des 2 parties |

---

## 34.4 Risques financiers (trésorerie, rentabilité)

| Risque | Probabilité | Impact | Mitigation |
|---|---|---|---|
| Trésorerie insuffisante avant la rentabilité | Moyen | Critique | Lancer des levées de fonds, minimiser les coûts en Phase 1-2 |
| Fraude (remboursement indu, faux litige) | Faible | Élevé | Vérification KYC, historique tracé, seuil de déclenchement |
| Taux de change FCFA ↔ autres devises | Faible | Faible | FCFA uniquement en V1, multi-devise en V4 avec couverture |

---

## 34.5 Risques opérationnels (équipe, infrastructure)

| Risque | Probabilité | Impact | Mitigation |
|---|---|---|---|
| Départ du CTO/CPO unique | Faible | Critique | Documentation complète (ce document), transfert de compétences |
| Panne infrastructure (serveur, base de données) | Faible | Élevé | Backups quotidiens, monitoring, plan de reprise |
| Ralentissement dû à la croissance | Moyen | Moyen | Architecture scalable, recrutement anticipé |

---

## 34.6 Matrice probabilité / impact

```
Impact
  ▲
  │
  │   CRITIQUE              │   ADOPTION FOURNISSEURS
  │   Licence refusée       │   API Mobile Money
  │   Trésorerie            │
  │                         │
  │   ÉLEVÉ                 │   ABANDON PILOTE         │   CONCURRENCE
  │   Crash app             │   Performance            │   JUMIA
  │   Fraude                │                          │
  │                         │
  │   MOYEN                 │   PDS corrompues         │   CHGT RÉGLEM.
  │   Litige                │   Taux de change         │
  │                         │
  │   FAIBLE                │   Concurrence nouvel     │   Panne infra
  │                         │   entrant                │   Départ CTO
  │                         │
  └─────────────────────────────────────────────────────────────►
      Faible                Moyen                     Élevé
                                              Probabilité
```

---

## 34.7 Plans de mitigation

| Risque critique | Plan A | Plan B | Plan C |
|---|---|---|---|
| **Licence BCEAO refusée** | Partenariat banque (compte séquestre) | Utiliser un prestataire licence (ex: Yoco, Paystack) | Escrow manuel (hors ligne, basé sur la confiance) — non recommandé |
| **Abandon pilote** | Feedback, itération rapide | Changer de segment (cibler d'abord un seul type d'utilisateur) | Pivoter vers un modèle différent (ex: B2C) |
| **Trésorerie insuffisante** | Revenue généré par Phase 2 | Subvention (Afrique Créative, AFD, etc.) | Freemium partiel (commission 5% temporaire) |
| **API Mobile Money indisponible** | Multi-opérateurs (3 partenaires) | Virement bancaire (SIBS) | Portefeuille SIRA (crédit interne) |

---

#### Décisions Produit

1. **Les risques sont classés par priorité de mitigation** : la licence BCEAO et l'adoption fournisseur sont les deux risques qui peuvent tuer le projet.
2. **Chaque risque critique a un plan B et C** : on ne se repose jamais sur une seule solution.
3. **La matrice probabilité/impact (34.6) est un outil de décision** : les risques dans le quadrant supérieur droit (probabilité élevée + impact élevé) sont traités en priorité.

#### Décisions Techniques

1. **L'architecture offline-first (cache local) est la mitigation du risque technique le plus important** (API Django indisponible) : même si le serveur est down, l'application continue de fonctionner avec les données en cache.
2. **Le multi-opérateurs Mobile Money** (Orange Money + MTN + Wave) est la mitigation du risque réglementaire : si un opérateur coupe l'accès, les deux autres restent.

#### Points restant à définir

- Assurance responsabilité civile professionnelle pour la plateforme ?
- Contrat type entre acheteur et fournisseur (CGU) ?
- Procédure de gestion de crise (atteinte à la sécurité, fraude massive, bad buzz) ?

#### Recommandations

1. **Réaliser une étude de risques formelle** avec un expert juridique avant la Phase 2 (paiements réels).
2. **Souscrire une assurance cyber** dès que les paiements réels commencent.
3. **Préparer un plan de communication de crise** (réseaux sociaux, presse, utilisateurs) — si un incident arrive, la réaction doit être immédiate.

---

## PARTIE VII — OPÉRATIONS

---

# 35. Évolutions Futures (focus technique)

## 35.1 Authentification OTP réelle (Twilio / SMS local)

### Actuel (MVP)
```dart
// OTP simulé : n'importe quel code à 6 chiffres est accepté
Future<void> login(String phone, {String otp = '123456'}) async {
  _isLoggedIn = true;
}
```

### Cible (Phase 1)
```dart
// OTP réel via API SMS
Future<void> login(String phone) async {
  // 1. Appel API : POST /api/auth/send-otp/ (body: {phone})
  // 2. SMS envoyé à l'utilisateur
  // 3. Utilisateur saisit le code
  // 4. Appel API : POST /api/auth/verify-otp/ (body: {phone, otp})
  // 5. Retourne JWT token
}
```

## 35.2 Base de données PostgreSQL + migrations Django

### Actuel (MVP)
```python
# Pas de base de données — lecture depuis JSON
```

### Cible (Phase 1)
```python
# settings.py
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'sira',
        'USER': 'sira_user',
        'PASSWORD': os.environ.get('DB_PASSWORD'),
        'HOST': 'localhost',
        'PORT': '5432',
    }
}
```

## 35.3 Paiement Mobile Money (Orange Money, MTN MoMo, Wave)

### Flux cible
```
1. Acheteur valide commande → Paiement via Mobile Money
2. Appel API Mobile Money (montant, numéro téléphone)
3. Pop-up sur le téléphone de l'acheteur ("Confirmez-vous le paiement ?")
4. Acheteur confirme → Argent versé sur le compte séquestre SIRA
5. Webhook SIRA ← Confirmation de paiement
6. Escrow : paiement bloqué → fournisseur notifié
```

## 35.4 Système d'escrow avec API bancaire partenaire

### Flux cible
```
1. Paiement reçu → Argent versé sur compte séquestre
2. API banque : "bloquer(commande_id, 87 500 FCFA)"
3. Fournisseur expédie → API banque : toujours bloqué
4. Acheteur confirme → API banque : "libérer(commande_id)"
5. Fournisseur reçoit 84 875 FCFA (87 500 - 3%)
6. SIRA reçoit 2 625 FCFA
```

## 35.5 Google Maps / OSM pour tracking temps réel

### Actuel (MVP)
```dart
// FlutterMap avec OSM tiles et polylignes statiques
```

### Cible (Phase 3)
```dart
// Google Maps Flutter avec marker animé (position temps réel)
// WebSocket pour les mises à jour de position
// Polyligne dynamique qui s'allonge au fur et à mesure
```

## 35.6 Notifications push (Firebase Cloud Messaging)

### Cas d'usage
- Nouvelle commande (fournisseur)
- Commande expédiée (acheteur)
- Livraison confirmée (fournisseur)
- Paiement libéré (fournisseur)
- Nouveau message (Phase 3)

## 35.7 Chat intégré (WebSockets / Firebase)

### Contrainte
> Le chat doit être **tracé** et **non modifiable**. Chaque message doit être horodaté et associé à une commande.

### Architecture
```
Firebase Firestore (messages)
  └── Collection "messages"
       └── Document {order_id, sender_id, content, timestamp}
```

## 35.8 IA recherche et recommandations (Embeddings + Vector DB)

### Recherche sémantique
```
Input: "riz de qualité pas trop cher"
  → Embedding (BERT multilingue ou similaire)
  → Vector DB (Pinecone, Qdrant, pgvector)
  → Résultats par similarité cosinus
  → "Riz parfumé Long Grain 15 000 FCFA" (score 0.87)
  → "Riz basmati importé 22 000 FCFA" (score 0.72)
```

## 35.9 Système de notation et réputation fournisseurs

### Actuel (MVP)
- Note sur 5 sur chaque produit (statique dans le JSON)

### Cible (Phase 3)
- Note composite : qualité (40%) + délais (25%) + communication (20%) + fiabilité (15%)
- Badge "Vérifié SIRA" pour les fournisseurs KYC validés
- Badge "Top Vendeur" pour le top 10% des fournisseurs
- Badge "Nouveau" (< 30 jours) pour informer les acheteurs

## 35.10 Application Transporteur dédiée

### Actuel (MVP)
- Route map visible par tous les utilisateurs
- Carriers mockés dans les données JSON

### Cible (Phase 3)
```
Application Transporteur SIRA (Flutter)
├── Recevoir des missions
├── Accepter/Refuser
├── Scanner documents (arrivée/départ)
├── Partager position temps réel
├── Voir historique + revenus
└── Paramètres (disponibilité, zone)
```

## 35.11 Site web vitrine / SEO

### Pourquoi
- Référencement Google pour "[plateforme b2b afrique](https://www.google.com)", "[acheter riz en gros abidjan](https://www.google.com)"
- Page d'accueil pour les utilisateurs non mobiles
- Blog / ressources pour le SEO

### Timing
- Phase 2 : site vitrine statique (Next.js ou simple HTML/CSS)
- Phase 3 : blog + contenu SEO

## 35.12 Marché multi-devises (FCFA, Naira, Cedi, Franc CFA)

### Actuel (MVP)
- FCFA uniquement (UEMOA)

### Cible (Phase 4)
- FCFA (UEMOA) : CFA
- Naira (Nigeria) : NGN
- Cedi (Ghana) : GHS
- Taux de change SIRA (marge 1%)
- Conversion automatique au moment du paiement

---

#### Décisions Produit

1. **Les évolutions sont classées par phase et par priorité** : l'OTP réel est plus urgent que le chat intégré.
2. **Chaque évolution a un "bénéfice clair"** : l'IA n'est pas "parce que c'est cool" mais "parce que ça améliore la recherche".
3. **Le chat intégré est conditionné par une contrainte forte** : tracé et non modifiable. Pas de messagerie libre.

#### Décisions Techniques

1. **Firebase est choisi pour les notifications push et le chat** (Phase 2-3) : solution mature, gratuite (dans les limites), bien intégrée à Flutter.
2. **pgvector (PostgreSQL) est privilégié sur Pinecone pour les embeddings** (Phase 4) : pas de service externe supplémentaire, une seule base de données.
3. **Google Maps Flutter en Phase 3** : plus performant que FlutterMap pour le tracking temps réel (clusters, animations).

#### Points restant à définir

- Firebase ou Cloudflare pour les notifications push ? (Prix, fiabilité, zone géographique)
- Faut-il un backend dédié pour l'application Transporteur (Phase 3) ou un module dans l'app existante ?
- Partenaire API de taux de change pour le multi-devises (Phase 4) ?

#### Recommandations

1. **Commencer par les évolutions sans dépendance externe** (PostgreSQL, JWT) et reporter les évolutions avec partenariat (Mobile Money, escrow réel) après négociation.
2. **Préparer les APIs externes dès la Phase 1** (interfaces, contrats, tests mockés) pour que l'intégration soit rapide quand le partenaire sera prêt.
3. **Chaque évolution doit être testée avec les utilisateurs pilotes** avant d'être déployée à tous.

---

# 36. Questions Fréquentes

## 36.1 Technique

### Q: Pourquoi Flutter et pas React Native ?
**R:** Flutter offre de meilleures performances, un rendu plus cohérent (Skia engine), et un écosystème Material 3 plus mature. Pour une application B2B premium, l'expérience utilisateur est primordiale — Flutter la garantit sur Android et iOS.

### Q: Pourquoi Django et pas FastAPI / Node.js / Go ?
**R:** Django est mature, a un ORM puissant, un panel admin intégré (optionnel), et DRF est le standard de facto pour les APIs REST en Python. La priorité n'est pas la performance brute (le volume n'est pas encore critique) mais la maintenabilité et la rapidité de développement.

### Q: Le MVP est-il vraiment 100% offline ?
**R:** Oui. Toutes les données sont dans des fichiers JSON embarqués dans l'APK. Aucun appel réseau n'est fait. Même les images sont des assets locaux et les polices sont en .ttf. L'application fonctionne en mode avion.

### Q: Comment basculer en mode "API réelle" ?
**R:** Dans `api_service.dart`, le flag `_useRealApi` doit être passé à `true`. Chaque méthode vérifie ce flag avant de choisir entre MockData (offline) ou l'appel HTTP (online).

### Q: Le code est-il testé ?
**R:** Le MVP est testé manuellement (parcours utilisateur, `flutter analyze`). Les tests unitaires et d'intégration sont prévus pour la Phase 1.

---

## 36.2 Business

### Q: SIRA, c'est une marketplace ?
**R:** Non. SIRA n'est pas une marketplace — c'est une **plateforme de confiance** (trust platform). La différence est fondamentale : une marketplace met en relation, SIRA **sécurise** la relation. Le coeur du produit n'est pas le catalogue, c'est l'escrow.

### Q: Comment gagnez-vous de l'argent ?
**R:** Commission de 3% sur chaque transaction (payée par le fournisseur). Abonnements transporteurs (15 000 FCFA/mois). À terme : assurance, crédit, change.

### Q: Pourquoi les acheteurs ne paient rien ?
**R:** Stratégie : les acheteurs créent le volume. Plus il y a d'acheteurs, plus il y a de commandes, plus les fournisseurs vendent, plus SIRA gagne (3%). L'acheteur est le carburant de la plateforme.

### Q: Qui sont vos concurrents ?
**R:** WhatsApp (le concurrent numéro 1), Jumia (B2C, pas B2B), les marketplaces locales. Notre avantage : l'escrow, le B2B pur, le Mobile Money, le FCFA.

### Q: Pourquoi le FCFA seulement ?
**R:** Le MVP cible l'UEMOA (8 pays en zone FCFA). Le Naira et le Cedi seront ajoutés en Phase 4 après la validation du modèle.

---

## 36.3 Design

### Q: Pourquoi Material 3 et pas Material 2 ?
**R:** Material 3 est le design system moderne de Google. Il est plus épuré, plus accessible, et plus personnalisable (dynamic color). Il donne un aspect premium à l'application.

### Q: Pourquoi Poppins et pas une police africaine ?
**R:** Poppins est une police moderne, lisible, avec plusieurs weights (400, 500, 600, 700). Elle est gratuite, open source, et se marie bien avec Material 3. Une police africaine pourra être intégrée en Phase 3 ou 4.

### Q: Pourquoi le bleu roi (#1A56DB) ?
**R:** Le bleu est la couleur de la confiance et de la sécurité. Le bleu roi est utilisé par Stripe, Paystack, et de nombreuses fintechs. C'est un standard de l'industrie.

---

## 36.4 Juridique

### Q: Quelle est la protection juridique de l'acheteur ?
**R:** L'argent de l'acheteur est séquestré (escrow). Il n'est libéré au fournisseur qu'après confirmation de réception. En cas de litige, une médiation est déclenchée.

### Q: Quelle est la protection juridique du fournisseur ?
**R:** Le paiement est garanti par l'escrow. Une fois la commande expédiée et confirmée par l'acheteur, le fournisseur est payé automatiquement. Plus de faux bons de commande.

### Q: SIRA est-elle une institution financière ?
**R:** Pas encore. Le MVP est une plateforme de mise en relation. En Phase 2, SIRA demandera une licence de paiement électronique auprès de la BCEAO pour gérer les fonds séquestres.

### Q: Les CGU sont-elles disponibles ?
**R:** Pas encore. Elles seront rédigées par un avocat spécialisé avant la Phase 1.

---

## 36.5 Déploiement

### Q: Où est hébergée l'application Flutter ?
**R:** L'application Flutter est une app mobile native (Android APK, iOS IPA). Elle n'est pas hébergée — elle est installée sur le téléphone de l'utilisateur. Le backend Django sera hébergé sur un VPS (Phase 1).

### Q: Comment les utilisateurs installent-ils l'application ?
**R:** MVP : `flutter build apk` puis transfert manuel. Phase 1 : Google Play Store et Apple App Store.

### Q: Quel est le coût de déploiement ?
**R:** MVP : 0 € (tout est local). Phase 1 : ~50 000 FCFA/mois (VPS, SMS OTP, nom de domaine, comptes développeurs).

---

#### Décisions Produit

1. **Les questions sont présentées avec des réponses franches** : pas de langue de bois, pas de "nous verrons plus tard". Les investisseurs et les utilisateurs apprécient la transparence.
2. **La distinction marketplace vs trust platform (36.2) est la question la plus importante** : c'est le positionnement clé de SIRA.

#### Décisions Techniques

1. **Les réponses techniques (36.1) sont destinées aux développeurs** : elles justifient les choix techniques et aident un nouveau développeur à comprendre pourquoi ces choix ont été faits.
2. **Les réponses déploiement (36.5) sont destinées aux ops** : elles donnent les informations nécessaires pour mettre en production.

#### Points restant à définir

- Faut-il une FAQ publique (sur le site web) en plus de cette FAQ interne ?
- Les questions des utilisateurs pilotes seront intégrées à mesure qu'elles arrivent.

#### Recommandations

1. **Transformer les questions les plus fréquentes en articles de blog** pour le SEO.
2. **Préparer une version anglaise de la FAQ** pour les investisseurs internationaux.
3. **Mettre à jour la FAQ après chaque phase** : les questions évoluent avec le produit.

---

# 37. Guide de Démonstration

## 37.1 Prérequis

### Pour lancer la démo Flutter

```
Flutter 3.x installé (vérifier avec `flutter --version`)
Python 3.12+ installé (vérifier avec `python --version`)
Git

# Cloner le projet
git clone https://github.com/batisaac/PROJET-FINAL-FLUTTER.git
cd sira_open/sira_app

# Installer les dépendances Flutter
flutter pub get

# Lancer l'application
flutter run -d chrome          # Web
flutter run -d android         # Android (si émulateur)
flutter run -d windows         # Windows desktop
```

### Pour lancer le backend Django (optionnel)

```bash
cd sira_open/sira_api
python -m venv venv
.\venv\Scripts\activate      # Windows
# source venv/bin/activate   # macOS/Linux
pip install -r requirements.txt
python manage.py runserver 8000
```

## 37.2 Installation et lancement

### Dépendances Flutter
```yaml
# pubspec.yaml (extrait)
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.0
  fl_chart: ^0.69.0
  flutter_map: ^7.0.0
  latlong2: ^0.9.0
  image_picker: ^1.1.2

  # Pas de google_fonts (Poppins en local)
  # Pas de http (offline)
  # Pas de dio (offline)
```

### Démarrage rapide

```bash
cd sira_app
flutter pub get
flutter run -d chrome
```

L'application démarre sur le splash screen et passe automatiquement à l'écran de login.

## 37.3 Parcours de démonstration recommandé (15 minutes)

```
0:00 - 0:01  Splash + Login automatique
0:01 - 0:03  Navigation dans le catalogue
0:03 - 0:04  Fiche produit + badges
0:04 - 0:05  Recherche vocale et image
0:05 - 0:07  Panier + Commande
0:07 - 0:08  Confirmation avec escrow
0:08 - 0:10  Suivi commande + timeline escrow
0:10 - 0:11  Route map transfrontalier
0:11 - 0:13  Dashboard fournisseur (3 onglets)
0:13 - 0:14  Dashboard admin (stats + fournisseurs)
0:14 - 0:15  Questions / conclusion
```

### Script de démonstration

**Étape 1 — Splash + Login (1 min)**
> "Bienvenue sur SIRA. L'application s'ouvre sur un splash animé avec notre tagline 'Votre marché, livré.' La connexion se fait par téléphone avec un OTP simulé en 6 chiffres."

**Étape 2 — Catalogue (2 min)**
> "On arrive sur l'accueil avec les catégories dynamiques. 7 catégories, 22 produits. Je peux rechercher par texte, par voix ou par image. Je filtre par catégorie : textile par exemple → 3 produits."

**Étape 3 — Fiche produit (1 min)**
> "Je clique sur un produit. La fiche détaille le prix (7 500 FCFA), le stock, l'origine. Les badges sont prioritaires : ici 'Populaire' car la note est élevée. Je peux ajouter au panier."

**Étape 4 — Recherche vocale et image (1 min)**
> "Je clique sur le micro → le badge 'Nouveau' clignote. 2 secondes de waveform, puis la recherche se remplit automatiquement avec 'riz'. L'icône caméra ouvre l'appareil photo pour une recherche par image simulée."

**Étape 5 — Panier + Commande (2 min)**
> "Le panier résume la commande : sous-total, livraison (offerte car > 30 000 FCFA), total. Je confirme la commande."

**Étape 6 — Confirmation avec escrow (1 min)**
> "La confirmation affiche : 'Commande confirmée !' L'escrow est visible : 'Votre paiement de 142 500 FCFA est séquestré.' Le statut est 'Paiement bloqué'."

**Étape 7 — Suivi commande + escrow (2 min)**
> "L'écran de suivi montre la timeline livraison + la timeline escrow. L'escrow a 3 étapes : bloqué → expédié → libéré. Avec le bouton 'Confirmer la réception', l'escrow passe à libéré et le paiement est transféré au fournisseur."

**Étape 8 — Route map (1 min)**
> "La route map affiche une vraie carte OpenStreetMap centrée sur l'Afrique de l'Ouest. Les transporteurs sont visibles avec leurs trajets en polylignes et les marqueurs de ville. Le badge pays montre les pays traversés."

**Étape 9 — Dashboard fournisseur (2 min)**
> "Je bascule en mode fournisseur → le dashboard s'affiche avec 3 onglets : Produits (liste + ajout), Commandes (liste avec escrow), Revenus (brut − commission 3% = net)."

**Étape 10 — Dashboard admin (1 min)**
> "Le dashboard admin montre les cartes statistiques avec sparklines, le graphique d'évolution, la gestion des fournisseurs et des abonnements."

## 37.4 Ce qui est mocké / ce qui est réel

| Fonctionnalité | Réalité |
|---|---|
| **Données (produits, fournisseurs, commandes)** | ✅ Réelles (22 produits, 11 fournisseurs, 6 commandes) |
| **Prix et transactions** | ✅ Réels (prix du marché en FCFA, calculs exacts) |
| **Escrow** | ⚠️ Simulé (flux visuel correct, pas de vrai paiement) |
| **Recherche vocale** | ⚠️ Simulée (waveform + auto-remplissage, pas de STT) |
| **Recherche image** | ⚠️ Simulée (image picker + 4 produits mockés, pas de CV) |
| **Authentification** | ⚠️ Simulée (pas d'OTP réel, connexion automatique) |
| **Route map** | ✅ Réelle (FlutterMap + OSM tiles + polylignes) |
| **Catalogue** | ✅ Réel (22 produits, 7 catégories, données cohérentes) |
| **Multi-rôles** | ✅ Réel (toggle acheteur/fournisseur, dashboard distinct) |
| **Notifications** | ❌ Non implémenté (pas de Firebase, pas de push) |
| **Paiement Mobile Money** | ❌ Non implémenté (simulation visuelle uniquement) |

---

## 37.5 Points forts à démontrer

| Point fort | Pourquoi c'est important |
|---|---|
| **Escrow visible** | Cœur de la proposition de valeur — montrer les 3 étapes |
| **Transfrontalier (67% des commandes)** | Différenciateur clé face à la concurrence |
| **Design premium** | Inspire confiance — montrer le cream, les ombres, Poppins |
| **100% offline** | Avantage concurrentiel dans un marché à connectivité variable |
| **Double rôle acheteur/fournisseur** | Réalité du marché africain — un commerçant est souvent les deux |
| **Route map OSM** | Gratuit, pas de licence Google Maps |
| **Recherche vocale + image** | Innovation, vision vers l'IA |

---

## 37.6 Réponses aux questions probables du jury

### "Quelle est la différence avec Jumia ?"
> "Jumia fait du B2C, SIRA fait du B2B. Jumia prend 10-20% de commission, SIRA prend 3%. Jumia n'a pas d'escrow, SIRA a l'escrow. SIRA est conçue pour le Mobile Money, Jumia pour la carte bancaire. SIRA est 100% offline, Jumia nécessite une connexion."

### "Comment gérez-vous les litiges ?"
> "L'escrow protège les deux parties. L'argent est bloqué jusqu'à la confirmation de réception. Si l'acheteur ne confirme pas, une médiation est déclenchée. À terme, nous aurons un processus de résolution des litiges intégré."

### "Quel est votre plan pour gagner de l'argent ?"
> "Commission de 3% sur chaque transaction + abonnements transporteurs. À terme : assurance, crédit fournisseur, change de devises."

### "Pourquoi le FCFA uniquement ?"
> "Le MVP cible l'UEMOA (8 pays, zone FCFA). Le Naira et le Cedi seront ajoutés après validation du modèle économique."

### "Le design est très abouti — qui l'a fait ?"
> "Le design system a été conçu par notre équipe, inspiré de Stripe, Revolut, Marco et Wave. Material Design 3 + Poppins + palette personnalisée = une identité premium."

### "Est-ce que ça marche sans Internet ?"
> "100% offline dans le MVP. Toutes les données sont embarquées. Même les polices sont en local. L'application fonctionne en mode avion."

### "Quelle est votre cible prioritaire ?"
> "Les commerçants et gérants de restaurants en Côte d'Ivoire dans un premier temps. Puis toute l'Afrique de l'Ouest francophone."

---

#### Décisions Produit

1. **Le script de démonstration (37.3) est chronométré à 15 minutes** : c'est la durée d'une présentation académique ou devant un investisseur. Chaque minute compte.
2. **Les questions probables (37.6) sont préparées avec des réponses argumentées** : le jury posera ces questions, il faut être prêt.
3. **La distinction mocké/réel (37.4) est transparente** : le jury appréciera l'honnêteté.

#### Décisions Techniques

1. **Le guide de démonstration suppose que l'application tourne sur Chrome** (web) : pas besoin d'émulateur Android, pas de déploiement iOS. Chrome suffit largement.
2. **Les prérequis techniques (37.1) sont minimaux** : tout développeur peut lancer la démo en 5 minutes.

#### Points restant à définir

- Faut-il un mode "démo automatique" (slideshow) pour les salons et conférences ?
- Faut-il un jeu de données de démonstration plus volumineux (50+ produits) pour impressionner ?
- Vidéo de démonstration pré-enregistrée (pour les situations où la démo live n'est pas possible) ?

#### Recommandations

1. **Préparer une "valise de démonstration"** : APK sur clé USB, émulateur chargé, slides de backup, connexion 4G de secours.
2. **Faire 3 répétitions complètes de la démo** (chronomètre en main) avant la présentation.
3. **Préparer des versions PDF des slides** (pas de dépendance Prezi/Keynote) pour les jurys qui veulent des documents.

---

# 38. Glossaire

## 38.1 Termes métier

| Terme | Définition |
|---|---|
| **Acheteur** | Utilisateur qui achète des biens sur la plateforme |
| **Fournisseur** | Utilisateur qui vend des biens (producteur, distributeur, importateur) |
| **Transporteur** | Utilisateur qui assure la livraison des biens (non implémenté dans le MVP) |
| **Admin** | Équipe SIRA qui gère et supervise la plateforme |
| **Escrow** | Paiement séquestre : l'argent est bloqué sur un compte tiers et libéré quand les conditions sont remplies |
| **Paiement séquestre** | Synonyme français d'escrow |
| **Commande transfrontalière** | Commande où l'acheteur et le fournisseur sont dans des pays différents |
| **GMV** | Gross Merchandise Volume — volume total des transactions |
| **Commission** | Frais prélevé par SIRA (3% du montant des produits) |
| **Livraison offerte** | Livraison gratuite pour les commandes de 30 000 FCFA ou plus |
| **KYC** | Know Your Customer — vérification d'identité |
| **KPI** | Key Performance Indicator — indicateur clé de performance |

---

## 38.2 Termes techniques

| Terme | Définition |
|---|---|
| **Flutter** | Framework open source de Google pour créer des applications mobiles, web et desktop |
| **Dart** | Langage de programmation utilisé par Flutter |
| **Django** | Framework web Python pour construire des applications backend |
| **DRF (Django REST Framework)** | Extension Django pour construire des APIs REST |
| **Provider** | Solution de gestion d'état pour Flutter |
| **Material 3** | Design system de Google (Material Design 3) |
| **Poppins** | Police d'écriture open source utilisée dans l'application |
| **OpenStreetMap (OSM)** | Carte libre et ouverte, alternative à Google Maps |
| **FlutterMap** | Widget Flutter pour afficher des cartes OSM |
| **JWT** | JSON Web Token — standard d'authentification |
| **CSRF** | Cross-Site Request Forgery — attaque de sécurité |
| **CORS** | Cross-Origin Resource Sharing — politique de sécurité des APIs |
| **OTP** | One-Time Password — mot de passe à usage unique |
| **Mobile Money** | Service de paiement mobile (Orange Money, MTN MoMo, Wave) |
| **APK** | Android Package — format d'installation Android |
| **MAU** | Monthly Active Users — utilisateurs actifs mensuels |
| **NPS** | Net Promoter Score — indice de satisfaction client |

---

## 38.3 Sigles et abréviations

| Sigle | Signification |
|---|---|
| **BCEAO** | Banque Centrale des États de l'Afrique de l'Ouest |
| **UEMOA** | Union Économique et Monétaire Ouest-Africaine |
| **CEDEAO** | Communauté Économique des États de l'Afrique de l'Ouest |
| **ZLECAf** | Zone de Libre-Échange Continentale Africaine |
| **ODD** | Objectifs de Développement Durable (ONU) |
| **PESTEL** | Politique, Économique, Social, Technologique, Écologique, Légal |
| **CGU** | Conditions Générales d'Utilisation |
| **SMS** | Short Message Service |
| **APK** | Android Package Kit |
| **VPS** | Virtual Private Server |
| **PWA** | Progressive Web Application |

---

## 38.4 Traductions (français / anglais)

| Français | English |
|---|---|
| Paiement séquestre | Escrow |
| Acheteur | Buyer |
| Fournisseur | Provider / Supplier |
| Transporteur | Carrier |
| Commande | Order |
| Livraison | Delivery |
| Panier | Cart |
| Confirmation de réception | Delivery confirmation |
| Traçabilité | Traceability |
| Tableau de bord | Dashboard |
| Transfrontalier | Cross-border |
| Badge | Badge |
| Abonnement | Subscription |
| Commission | Commission / Fee |
| Statistiques | Statistics |
| Connection | Login |
| Mot de passe à usage unique | One-Time Password (OTP) |

---

#### Décisions Produit

1. **Le glossaire est bilingue (fr/en)** : essentiel pour les développeurs anglophones et les investisseurs internationaux.
2. **Les termes métier et techniques sont séparés** : un investisseur n'a pas besoin de savoir ce qu'est FlutterMap, un développeur n'a pas besoin de savoir ce qu'est le GMV.

#### Décisions Techniques

1. **Les traductions (38.4) sont importantes pour le futur développement multilingue** : le code utilisera des clés `i18n` (ex: `order.status.escrow.locked`) qui seront traduites dans chaque langue.

#### Points restant à définir

- Faut-il ajouter des termes en langues locales (dioula, bambara, wolof) ?
- Ajout d'un lexique pour les sigles juridiques (BCEAO, UEMOA) ?

#### Recommandations

1. **Maintenir le glossaire à jour** à chaque nouvelle fonctionnalité ou nouveau terme métier.
2. **Ajouter les termes en langues locales** quand l'application sera traduite (Phase 3).
3. **Créer une version PDF du glossaire** à distribuer aux nouveaux membres de l'équipe.

---

# 39. Conclusion

## 39.1 Où nous en sommes

SIRA est aujourd'hui un **MVP fonctionnel, 100% offline, prêt à être démontré**.

Ce qui a été construit :
- Une **application Flutter** avec 18 écrans, 13 routes, un design system premium
- Une **API Django REST** avec 12 endpoints
- **6 fichiers JSON** de données cohérentes (22 produits, 11 fournisseurs, 6 commandes — 67% transfrontalier)
- Une **documentation complète** (ce document — 39 chapitres)

## 39.2 Ce qui a été accompli

| Domaine | Accomplissement |
|---|---|
| **Produit** | Concept validé : escrow + transfrontalier + double rôle |
| **Design** | Design system complet, premium, inspiré des meilleures fintechs |
| **Technique** | Architecture modulaire, offline-first, code zéro warning |
| **Données** | Catalogue réaliste, données cohérentes, 6 pays africains |
| **Documentation** | 39 chapitres couvrant produit, technique, business, design |

## 39.3 Ce qui reste à faire

| Phase | Priorité | Effort estimé |
|---|---|---|
| **Phase 1** — Auth réelle + PostgreSQL | Critique | 3 mois |
| **Phase 2** — Mobile Money + Escrow réel | Critique | 6 mois |
| **Phase 3** — Tracking + Messagerie | Haute | 9 mois |
| **Phase 4** — IA + Marketplace | Moyenne | 12 mois |

## 39.4 Pourquoi SIRA va réussir

1. **Le problème est réel** : le commerce B2B africain souffre d'un manque structurel de confiance
2. **La solution est unique** : escrow intégré + Mobile Money + transfrontalier
3. **Le timing est parfait** : ZLECAf, Mobile Money mature, digitalisation post-COVID
4. **L'équipe est alignée** : vision claire, exécution pragmatique, documentation complète
5. **La concurrence est absente** : aucune plateforme africaine ne propose de B2B sécurisé avec escrow

## 39.5 Appel à action

> **SIRA n'est pas un projet académique. C'est un produit qui répond à un besoin réel du marché africain.**
>
> Le MVP est validé. La vision est claire. La route est tracée.
>
> **Prochaine étape :** Phase 1 — Authentification réelle, PostgreSQL, utilisateurs pilotes.
>
> *Le commerce africain a besoin de confiance numérique. SIRA est cette confiance.*

---

> **Fin du Document de Référence SIRA V1.0** — Juillet 2026

