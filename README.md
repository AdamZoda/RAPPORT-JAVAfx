# 🏭 Gestion des Salaires OCP

Application professionnelle de gestion des employés et calcul de salaires pour l'OCP.
Interface moderne, gestion de base de données MySQL et calculs automatisés.

---

## 📋 Prérequis

Pour installer ce projet sur un **NOUVEAU PC**, vous avez besoin de :

1. **Java JDK 21** (ou version supérieure)
2. **XAMPP** (pour MySQL) ou MySQL Server

---

## 🛠️ Installation sur un Nouveau PC (De A à Z)

### Étape 1 : Installer les Outils
1. Installez **Java JDK 21**.
2. Installez **XAMPP** (https://www.apachefriends.org/).
3. Démarrez **MySQL** dans le panneau de contrôle XAMPP.

### Étape 2 : Récupérer le Projet
Copiez tout le dossier `gestionOCP-main` sur le nouveau PC.

### Étape 3 : Configurer la Base de Données
Double-cliquez sur le fichier :
👉 **`setup_database_xampp.bat`** (si vous utilisez XAMPP)
ou
👉 **`setup_database.bat`** (si vous avez MySQL standard)

Cela va créer la base de données `gestion_ocp` et la table `Employe`.

### Étape 4 : Télécharger les Dépendances (1 seule fois)
JavaFX est requis pour l'interface graphique. Nous avons automatisé son téléchargement.
Double-cliquez sur :
👉 **`telecharger_javafx_maven.bat`**

_Attendez que le message "SUCCES" apparaisse._

---

## 🚀 Comment Lancer l'Application

Une fois l'installation terminée, c'est très simple :

Double-cliquez sur :
👉 **`LANCER_L_APPLICATION.bat`**

L'interface graphique s'ouvrira après quelques secondes.

---

## ✨ Fonctionnalités

- **Interface Moderne** : Design professionnel, couleurs OCP.
- **Gestion Complète** :
  - Ajouter, Modifier, Supprimer des employés.
  - Lister tous les employés.
- **Calcul Automatique** :
  - **Vendeur** : 20% du Chiffre d'Affaires.
  - **Producteur** : Unités × Tarif (+ Prime risque).
  - **Manutentionnaire** : Heures × Tarif (+ Prime risque).
- **Statistiques** : Calcul du salaire moyen en temps réel.

---

## 🔧 Dépannage Rapide

**❌ L'application ne s'ouvre pas ?**
- Vérifiez que MySQL est bien démarré (XAMPP vert).
- Vérifiez que vous avez bien exécuté `telecharger_javafx_maven.bat` au moins une fois.

**❌ Erreur de base de données ?**
- Relancez `setup_database_xampp.bat`.

---

**Développé pour OCP - Gestion RH**
