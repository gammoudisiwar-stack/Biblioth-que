# Projet Bibliothèque Django

Un système de gestion de bibliothèque développé avec Django 5.2.7.

## 🚀 Démarrage Rapide

### Méthode 1: Script Automatique (Recommandé)
```cmd
start_project.bat
```

### Méthode 2: Commandes Manuelles

#### 1. Installer les dépendances
```cmd
pip install django pillow
```

#### 2. Configurer la base de données
```cmd
python manage.py makemigrations
python manage.py migrate
```

#### 3. Créer un compte administrateur
```cmd
python manage.py createsuperuser
```
Entrez:
- Username: `admin`
- Email: (optionnel, appuyez sur Entrée)
- Password: `admin123`

#### 4. Lancer le serveur
```cmd
python manage.py runserver
```

## 📱 Accès à l'Application

- **Site principal:** http://127.0.0.1:8000/
- **Interface Admin:** http://127.0.0.1:8000/admin/
  - Username: `admin`
  - Password: `admin123`

## 📚 Documentation Complète

Pour toutes les commandes et détails, consultez [`COMMANDES_PROJET.md`](COMMANDES_PROJET.md)

## 🔧 Structure du Projet

```
BibliothequeProjet/
├── manage.py                    # Script de gestion Django
├── BibliothequeProjet/
│   ├── settings.py              # Configuration du projet
│   ├── urls.py                  # Routes principales
│   └── wsgi.py                  # Configuration WSGI
├── library/                     # Application bibliothèque
│   ├── models.py                # Modèle Book
│   ├── admin.py                 # Configuration admin
│   ├── views.py                 # Vues (à développer)
│   └── migrations/              # Migrations de la base de données
├── media/                       # Fichiers uploadés
│   └── book_covers/             # Couvertures de livres
└── db.sqlite3                   # Base de données SQLite
```

## 📦 Modèle Book

Le modèle Book contient les champs suivants:
- `title` - Titre du livre (max 255 caractères)
- `author` - Auteur (max 255 caractères)
- `description` - Description (texte long)
- `cover` - Couverture (image, optionnel)
- `price` - Prix (décimal, 5 chiffres, 2 décimales)
- `isbn` - ISBN (13 caractères, unique)

## 🎯 Prochaines Étapes

1. ✅ Configuration de base complétée
2. ⏳ Créer des vues pour afficher les livres
3. ⏳ Créer des templates HTML
4. ⏳ Ajouter des URLs personnalisées
5. ⏳ Implémenter CRUD complet

## 🛠️ Commandes Utiles

```cmd
# Arrêter le serveur
Ctrl + C

# Créer des données de test
python manage.py shell

# Vérifier le projet
python manage.py check

# Voir toutes les commandes
python manage.py help
```

## 📝 Notes

- Le mode DEBUG est activé (développement uniquement)
- Base de données: SQLite (fichier db.sqlite3)
- Les fichiers media sont stockés dans le dossier `media/`
- L'application 'library' est configurée dans INSTALLED_APPS

## 🐛 Résolution de Problèmes

### Le serveur ne démarre pas
```cmd
# Essayer un autre port
python manage.py runserver 8080
```

### Erreur de migration
```cmd
# Réinitialiser les migrations
python manage.py migrate --run-syncdb
```

### Base de données corrompue
```cmd
# Supprimer et recréer la base
del db.sqlite3
python manage.py migrate
python manage.py createsuperuser
```

---

**Version:** 1.0.0  
**Django:** 5.2.7  
**Python:** 3.x