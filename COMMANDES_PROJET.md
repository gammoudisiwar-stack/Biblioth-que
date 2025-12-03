# Guide Complet des Commandes Django - Projet Bibliothèque

## 📋 Table des Matières
1. [Configuration Initiale](#configuration-initiale)
2. [Commandes de Base](#commandes-de-base)
3. [Gestion de la Base de Données](#gestion-de-la-base-de-données)
4. [Exécution du Serveur](#exécution-du-serveur)
5. [Administration](#administration)
6. [Commandes Avancées](#commandes-avancées)

---

## 🚀 Configuration Initiale

### 1. Installer les Dépendances
```cmd
pip install django pillow
```
**Explication:** Installe Django (framework web) et Pillow (bibliothèque pour traiter les images nécessaire pour le champ `cover` du modèle Book)

### 2. Vérifier l'Installation
```cmd
python -m django --version
```
**Explication:** Affiche la version de Django installée (devrait afficher 5.2.7)

---

## 🔧 Commandes de Base

### 3. Créer les Migrations
```cmd
python manage.py makemigrations
```
**Explication:** Génère les fichiers de migration basés sur les changements dans vos modèles (library/models.py)
**Résultat attendu:** Création d'un fichier dans `library/migrations/0001_initial.py`

### 4. Appliquer les Migrations
```cmd
python manage.py migrate
```
**Explication:** Applique les migrations à la base de données SQLite et crée la table pour le modèle Book
**Résultat:** Crée le fichier `db.sqlite3` avec toutes les tables nécessaires

---

## 🗃️ Gestion de la Base de Données

### 5. Créer un SuperUtilisateur (Admin)
```cmd
python manage.py createsuperuser
```
**Explication:** Crée un compte administrateur pour accéder à l'interface d'administration Django
**Informations demandées:**
- Username (nom d'utilisateur)
- Email (optionnel)
- Password (mot de passe, à taper 2 fois)

**Exemple:**
```
Username: admin
Email: admin@example.com
Password: admin123
Password (again): admin123
```

### 6. Vérifier la Structure de la Base de Données
```cmd
python manage.py dbshell
```
**Explication:** Ouvre un shell SQLite pour interagir directement avec la base de données
**Commandes SQLite utiles:**
- `.tables` - Liste toutes les tables
- `.schema library_book` - Affiche la structure de la table Book
- `SELECT * FROM library_book;` - Affiche tous les livres
- `.quit` - Quitter le shell

### 7. Insérer des Données de Test
```cmd
python manage.py shell
```
**Explication:** Ouvre un shell Python interactif avec Django chargé

**Exemple de code à exécuter dans le shell:**
```python
from library.models import Book

# Créer un livre
book = Book.objects.create(
    title="Le Petit Prince",
    author="Antoine de Saint-Exupéry",
    description="Un conte philosophique et poétique",
    price=12.99,
    isbn="9782070612758"
)

# Vérifier
print(Book.objects.all())

# Quitter
exit()
```

---

## 🌐 Exécution du Serveur

### 8. Démarrer le Serveur de Développement
```cmd
python manage.py runserver
```
**Explication:** Lance le serveur de développement Django
**URL par défaut:** http://127.0.0.1:8000/
**Pour arrêter:** Appuyez sur `Ctrl+C`

### 9. Démarrer sur un Port Différent
```cmd
python manage.py runserver 8080
```
**Explication:** Lance le serveur sur le port 8080
**URL:** http://127.0.0.1:8080/

### 10. Démarrer sur Toutes les Interfaces Réseau
```cmd
python manage.py runserver 0.0.0.0:8000
```
**Explication:** Permet l'accès depuis d'autres machines du réseau local
**Accès:** http://[VOTRE_IP]:8000/

---

## 👨‍💼 Administration

### 11. Accéder à l'Interface Admin
**URL:** http://127.0.0.1:8000/admin/
**Identifiants:** Utiliser le superuser créé à l'étape 5

### 12. Enregistrer le Modèle Book dans l'Admin
**Note:** Le fichier `library/admin.py` doit être modifié pour afficher Book dans l'admin:
```python
from django.contrib import admin
from .models import Book

@admin.register(Book)
class BookAdmin(admin.ModelAdmin):
    list_display = ['title', 'author', 'price', 'isbn']
    search_fields = ['title', 'author', 'isbn']
    list_filter = ['author']
```

---

## 🔍 Commandes Avancées

### 13. Vider la Base de Données
```cmd
python manage.py flush
```
**Explication:** Supprime toutes les données de la base de données (garde la structure)
**Attention:** Action irréversible !

### 14. Créer un Backup de la Base de Données
```cmd
copy db.sqlite3 db_backup.sqlite3
```
**Explication:** Crée une copie de sauvegarde de la base de données

### 15. Voir Toutes les Migrations
```cmd
python manage.py showmigrations
```
**Explication:** Liste toutes les migrations et leur statut (applied/unapplied)

### 16. Annuler une Migration
```cmd
python manage.py migrate library zero
```
**Explication:** Annule toutes les migrations de l'app library
**Usage:** Utile pour recommencer depuis le début

### 17. Vérifier le Projet pour les Erreurs
```cmd
python manage.py check
```
**Explication:** Vérifie le projet pour détecter les problèmes de configuration

### 18. Collecter les Fichiers Statiques (Production)
```cmd
python manage.py collectstatic
```
**Explication:** Rassemble tous les fichiers statiques (CSS, JS, images) dans un seul dossier
**Note:** Nécessaire en production, pas en développement

### 19. Créer un Dump des Données
```cmd
python manage.py dumpdata library > library_data.json
```
**Explication:** Exporte toutes les données de l'app library en JSON
**Restauration:**
```cmd
python manage.py loaddata library_data.json
```

### 20. Générer un Rapport de Performance
```cmd
python manage.py runserver --noreload
```
**Explication:** Lance le serveur sans le mode reload automatique (meilleure performance)

### 21. Nettoyer les Sessions Expirées
```cmd
python manage.py clearsessions
```
**Explication:** Supprime les sessions expirées de la base de données

### 22. Créer des Données Factices (Faker)
**Installer faker:**
```cmd
pip install faker
```

**Script Python (dans manage.py shell):**
```python
from library.models import Book
from faker import Faker
import random

fake = Faker('fr_FR')

for _ in range(10):
    Book.objects.create(
        title=fake.sentence(nb_words=3)[:-1],
        author=fake.name(),
        description=fake.paragraph(nb_sentences=5),
        price=random.uniform(5.99, 29.99),
        isbn=fake.isbn13()
    )

print(f"{Book.objects.count()} livres créés")
```

---

## 📊 Séquence Complète de Démarrage

### Pour démarrer le projet depuis zéro:
```cmd
# 1. Installer les dépendances
pip install django pillow

# 2. Créer les migrations
python manage.py makemigrations

# 3. Appliquer les migrations
python manage.py migrate

# 4. Créer un superuser
python manage.py createsuperuser

# 5. Démarrer le serveur
python manage.py runserver
```

### Accès:
- **Site principal:** http://127.0.0.1:8000/
- **Admin:** http://127.0.0.1:8000/admin/

---

## 🛠️ Commandes de Débogage

### 23. Afficher les Requêtes SQL Générées
```cmd
python manage.py shell
```
```python
from django.db import connection
from library.models import Book

# Activer le logging des requêtes
from django.conf import settings
settings.DEBUG = True

# Exécuter des requêtes
Book.objects.all()

# Voir les requêtes
for query in connection.queries:
    print(query)
```

### 24. Vérifier les URLs Configurées
```cmd
python manage.py show_urls
```
**Note:** Nécessite django-extensions:
```cmd
pip install django-extensions
```
Puis ajouter `'django_extensions'` dans `INSTALLED_APPS`

### 25. Mode Debug Amélioré
**Installer django-debug-toolbar:**
```cmd
pip install django-debug-toolbar
```

---

## 🔐 Commandes de Sécurité

### 26. Changer le Mot de Passe d'un Utilisateur
```cmd
python manage.py changepassword admin
```

### 27. Générer une Nouvelle SECRET_KEY
```cmd
python manage.py shell
```
```python
from django.core.management.utils import get_random_secret_key
print(get_random_secret_key())
```

---

## 📁 Structure des Dossiers Requis

### 28. Créer les Dossiers Media et Static
```cmd
mkdir media
mkdir media\book_covers
mkdir static
```
**Explication:** Crée les dossiers nécessaires pour stocker les images de couverture et fichiers statiques

---

## ⚡ Commandes Rapides Quotidiennes

```cmd
# Redémarrer après modification du code
python manage.py runserver

# Appliquer nouvelles migrations
python manage.py makemigrations && python manage.py migrate

# Accès rapide au shell Django
python manage.py shell

# Vérifier tout
python manage.py check

# Créer backup
copy db.sqlite3 db_backup_%date:~-4,4%%date:~-7,2%%date:~-10,2%.sqlite3
```

---

## 🎯 Résolution de Problèmes Courants

### Erreur: "No module named 'library'"
**Solution:**
```cmd
# Vérifier que 'library' est dans INSTALLED_APPS de settings.py
```

### Erreur: "Cannot import name 'Book'"
**Solution:**
```cmd
python manage.py makemigrations
python manage.py migrate
```

### Erreur: Port déjà utilisé
**Solution:**
```cmd
python manage.py runserver 8080
```

### Base de données corrompue
**Solution:**
```cmd
del db.sqlite3
python manage.py migrate
python manage.py createsuperuser
```

---

## 📝 Notes Importantes

1. **DEBUG = True** est activé dans settings.py - NE PAS utiliser en production
2. **SECRET_KEY** est exposée - Changer avant déploiement
3. **ALLOWED_HOSTS = []** - À configurer pour la production
4. Les fichiers **media/** doivent être servis par un serveur web en production (nginx/Apache)
5. Toujours créer un **backup** avant les migrations importantes

---

## 🌟 Workflow Recommandé

### Développement Quotidien
1. `git pull` (récupérer les changements)
2. `python manage.py migrate` (appliquer nouvelles migrations)
3. `python manage.py runserver` (lancer serveur)
4. Développer et tester
5. `python manage.py check` (vérifier erreurs)
6. `git add .` & `git commit` & `git push`

### Avant un Commit Important
```cmd
python manage.py check
python manage.py test
python manage.py makemigrations --dry-run --verbosity 3
```

---

**Bon développement ! 🚀**