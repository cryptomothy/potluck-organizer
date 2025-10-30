# Migrations Supabase - Potluck App

## Tables créées

### 1. `participants`

Table pour stocker les participants et leurs plats au potluck.

**Colonnes :**

- `id` : Identifiant unique (auto-incrémenté)
- `name` : Nom du participant
- `dish` : Nom du plat apporté
- `type` : Type de plat ('Entrée', 'Plat principal', 'Dessert')
- `created_at` : Date de création (timestamp)

### 2. `dietary_restrictions`

Table pour stocker les restrictions alimentaires des participants.

**Colonnes :**

- `id` : Identifiant unique (auto-incrémenté)
- `participant_id` : Référence au participant (clé étrangère)
- `restriction` : Description de la restriction
- `type` : Type de restriction ('Allergie', 'Intolérance', 'Régime', 'Préférence')
- `details` : Détails supplémentaires
- `created_at` : Date de création (timestamp)

## Comment exécuter les migrations

### Option 1 : Via le Dashboard Supabase (Recommandé)

1. Connectez-vous à votre [tableau de bord Supabase](https://app.supabase.com)
2. Sélectionnez votre projet
3. Allez dans **SQL Editor**
4. Créez une nouvelle requête
5. Copiez-collez le contenu du fichier `20241030000001_create_participants_table.sql`
6. Exécutez la requête
7. Répétez pour `20241030000002_create_dietary_restrictions_table.sql`

### Option 2 : Via le CLI Supabase (si vous avez un projet local)

```bash
# Si vous utilisez Supabase en local
supabase migration up

# Pour pousser vers production
supabase db push
```

### Option 3 : Via un client SQL

Utilisez votre client SQL préféré (psql, pgAdmin, etc.) et exécutez les fichiers dans l'ordre.

## Fonctionnalités ajoutées

✅ Row Level Security (RLS) activé sur les deux tables  
✅ Policies permettant l'accès public (lecture et écriture)  
✅ Realtime activé pour les mises à jour en temps réel  
✅ Contraintes CHECK pour valider les types de plats et restrictions  
✅ Cascade DELETE pour supprimer les restrictions quand un participant est supprimé
